#!/usr/bin/env tclsh
# Local resource interface. Data returned by this program is not Tcl code.
namespace eval hub {
    variable root [file dirname [file dirname [file normalize [info script]]]]
}

proc hub::name {value} {
    if {![regexp {^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$} $value]} {
        error "invalid namespace: $value"
    }
    return $value
}

proc hub::sessionId {value} {
    set bytes [string length [encoding convertto utf-8 $value]]
    if {$bytes < 1 || $bytes > 100 || [regexp {[\x00-\x1f\x7f]} $value]} {
        error "session identifier must contain 1 to 100 UTF-8 bytes and no control characters"
    }
    return $value
}

proc hub::path {relative} {
    variable root
    if {[file pathtype $relative] ne "relative" || $relative eq ""} {
        error "expected a collection-relative path"
    }
    set current $root
    foreach part [file split $relative] {
        if {$part in {. ..} || $part eq ""} {error "path traversal is not allowed"}
        set current [file join $current $part]
        if {![catch {file lstat $current st}] && $st(type) eq "link"} {
            error "symlink traversal is not allowed: $relative"
        }
    }
    return $current
}

proc hub::readFile {path} {
    set channel [open $path r]
    try {
        fconfigure $channel -encoding utf-8 -translation lf
        return [read $channel]
    } finally {close $channel}
}

proc hub::walk {relative} {
    set directory [path $relative]
    set result {}
    foreach p [lsort [glob -nocomplain -directory $directory *]] {
        file lstat $p st
        if {$st(type) eq "link"} {continue}
        set child [file join $relative [file tail $p]]
        if {$st(type) eq "directory"} {
            lappend result {*}[walk $child]
        } elseif {$st(type) eq "file"} {
            lappend result $child
        }
    }
    return $result
}

proc hub::catalog {kind} {
    switch -- $kind {
        skills {set roots {skills library/skills library/extensions}; set pattern SKILL.md}
        commands {set roots {commands library/extensions}; set pattern *.md}
        agents {set roots {agents}; set pattern *.md}
        hooks {set roots {hooks library/extensions}; set pattern *}
        tools {set roots {tools library/extensions}; set pattern *}
        default {error "catalog kind must be skills, commands, agents, hooks, or tools"}
    }
    set records {}
    foreach directory $roots {
        foreach relative [walk $directory] {
            set tail [file tail $relative]
            if {$tail eq "CONTEXT.md" || ![string match $pattern $tail]} {continue}
            if {[string match *.test.sh $tail]} {continue}
            if {$kind eq "tools" && [file extension $tail] ni {.sh .tcl .py .js}} {continue}
            if {[string match library/extensions/* $relative]} {
                set parts [file split $relative]
                if {$kind eq "commands" && "commands" ni $parts} {continue}
                if {$kind eq "hooks" && "hooks" ni $parts} {continue}
                if {$kind eq "tools" && "scripts" ni $parts} {continue}
            } elseif {$kind in {hooks tools} && [file extension $tail] ni {.sh .tcl .py .js}} {
                continue
            }
            lappend records [dict create kind $kind path $relative]
        }
    }
    return $records
}

# Publish completed content with a hard link: exclusive destination creation,
# atomic visibility, and no partially written final record for concurrent readers.
proc hub::publish {destination content} {
    set directory [file dirname $destination]
    file mkdir $directory
    file attributes $directory -permissions 0700
    set channel [file tempfile temporary [file join $directory .pending-]]
    try {
        fconfigure $channel -encoding utf-8 -translation lf
        puts -nonewline $channel $content
        close $channel
        set channel ""
        file link -hard $destination $temporary
    } finally {
        if {$channel ne ""} {close $channel}
        file delete $temporary
    }
    return $destination
}

proc hub::record {scope producer session body} {
    name $scope
    name $producer
    sessionId $session
    if {[string trim $body] eq ""} {error "memory body must not be empty"}
    set directory [path memory/entries/$scope]
    set id "[clock microseconds]-[pid]"
    set destination [file join $directory $id.md]
    set metadata [dict create recorded_at [clock format [clock seconds] -gmt 1 \
        -format %Y-%m-%dT%H:%M:%SZ] scope $scope producer $producer session $session]
    # Metadata is one Tcl dictionary line; arbitrary body content stays verbatim.
    set text "[list metadata $metadata]\n\n$body"
    if {![string match *\n $text]} {append text \n}
    # A process can create multiple records within one microsecond on some hosts.
    for {set suffix 0} {1} {incr suffix} {
        set candidate [file rootname $destination]-$suffix.md
        if {[catch {publish $candidate $text} result opts]} {
            if {[dict exists $opts -errorcode] &&
                [lrange [dict get $opts -errorcode] 0 1] eq {POSIX EEXIST}} {continue}
            return -options $opts $result
        }
        return $result
    }
}

proc hub::sessionStart {producer session cwd source} {
    name $producer
    sessionId $session
    # Compact events never manufacture a replacement start time.
    if {$source eq "compact"} {return ""}
    set encoded [binary encode hex [encoding convertto utf-8 $session]]
    set destination [path state/sessions/$producer/$encoded.tcldata]
    set value [dict create producer $producer session $session cwd $cwd \
        started_at [clock seconds]]
    if {[catch {publish $destination "$value\n"} result opts]} {
        if {[dict exists $opts -errorcode] &&
            [lrange [dict get $opts -errorcode] 0 1] eq {POSIX EEXIST}} {
            return $destination
        }
        return -options $opts $result
    }
    return $result
}

proc hub::main {args} {
    variable root
    set command [lindex $args 0]
    switch -- $command {
        adapter {
            if {[llength $args] != 2 || [lindex $args 1] ni {claude codex opencode hermes}} {
                error "usage: adapter claude|codex|opencode|hermes"
            }
            set document [readFile [path adapters/[lindex $args 1]/entry.md]]
            puts -nonewline [string map [list @ROOT@ $root] $document]
        }
        catalog {
            if {[llength $args] != 2} {error "usage: catalog KIND"}
            foreach record [catalog [lindex $args 1]] {puts $record}
        }
        read {
            if {[llength $args] != 2} {error "usage: read RELATIVE-PATH"}
            set relative [lindex $args 1]
            set base [lindex [file split $relative] 0]
            if {$base ni {context skills library commands hooks tools agents memory workspaces adapters} &&
                $relative ni {CONTEXT.md README.md session-log.md}} {
                error "path is not a readable shared resource"
            }
            puts -nonewline [readFile [path $relative]]
        }
        memory {
            set action [lindex $args 1]
            if {$action eq "record" && [llength $args] == 5} {
                puts [record {*}[lrange $args 2 4] [read stdin]]
            } elseif {$action eq "list" && [llength $args] == 3} {
                set scope [name [lindex $args 2]]
                foreach p [lsort [glob -nocomplain -directory [path memory/entries/$scope] *.md]] {
                    puts $p
                }
            } else {error "usage: memory record SCOPE PRODUCER SESSION | memory list SCOPE"}
        }
        session {
            if {[llength $args] != 6 || [lindex $args 1] ne "start"} {
                error "usage: session start PRODUCER SESSION CWD SOURCE"
            }
            puts [sessionStart {*}[lrange $args 2 end]]
        }
        cache {
            if {[llength $args] != 4 || [lindex $args 1] ne "path"} {
                error "usage: cache path PRODUCER VERSION"
            }
            set producer [name [lindex $args 2]]
            set version [name [lindex $args 3]]
            set destination [path cache/$producer/$version]
            file mkdir $destination
            puts $destination
        }
        default {error "usage: resources.tcl catalog|read|memory|session|cache|adapter ..."}
    }
}

if {[file normalize [info script]] eq [file normalize $::argv0]} {
    if {[catch {hub::main {*}$::argv} message]} {
        puts stderr $message
        exit 1
    }
}
