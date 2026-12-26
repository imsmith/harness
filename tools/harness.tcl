source [file join [file dirname [info script]] resources.tcl]

namespace eval hub {
    variable targets {
        claude .claude/CLAUDE.md codex .codex/AGENTS.md
        opencode .config/opencode/AGENTS.md hermes .hermes/SOUL.md gemini .gemini/GEMINI.md
    }
    variable begin {<!-- harness:shared:begin -->}
    variable end {<!-- harness:shared:end -->}
}

proc hub::procedures {} {
    set index [readFile [path skills/shared.tcldata]]
    if {[llength $index] != 24 || [dict size $index] != 12} {error "expected 12 unique procedures"}
    dict for {id purpose} $index {
        set text [readFile [path skills/[name $id]/SKILL.md]]
        if {![string match "---\nname: $id\ndescription: ?*" $text] || $purpose eq ""} {
            error "invalid procedure: $id"
        }
    }
    return $index
}

proc hub::block {} {
    variable root
    variable begin
    variable end
    foreach p {CONTEXT.md context/preferences.md context/SOUL.md context/environment.md context/corrections.md context/prior-work.md} {
        if {[string trim [readFile [path $p]]] eq ""} {error "empty $p"}
    }
    set body [string map [list @ROOT@ $root] [readFile [path adapters/entry.md]]]
    if {[string first "$root/CONTEXT.md" $body] < 0} {error "missing context route"}
    return "$begin\n$body$end"
}

proc hub::plan {home id} {
    variable targets
    variable begin
    variable end
    if {![dict exists $targets $id]} {error "unknown harness: $id"}
    set dest [file join $home [dict get $targets $id]]
    file lstat $dest st
    if {$st(type) ne "file" || $st(nlink) != 1 || ![file owned $dest]} {error "unsafe entry: $dest"}
    set old [readFile $dest]
    set block [block]
    set i [string first $begin $old]
    set j [string first $end $old]
    if {$i < 0 && $j < 0} {
        if {[string first "harness:shared:" $old] >= 0} {error "damaged markers in $dest"}
        set new "$old\n\n$block\n"
        set state unmanaged
    } else {
        if {$i < 0 || $j < $i || $i != [string last $begin $old] || $j != [string last $end $old]} {
            error "ambiguous managed section in $dest"
        }
        set new [string replace $old $i [expr {$j+[string length $end]-1}] $block]
        set state [expr {$new eq $old ? "current" : "outdated"}]
    }
    return [list $dest $old $new $state]
}

proc hub::replaceEntry {dest old new} {
    set ch [file tempfile tmp [file join [file dirname $dest] .harness-]]
    try {
        fconfigure $ch -encoding utf-8 -translation lf
        puts -nonewline $ch $new
        close $ch
        set ch ""
        file attributes $tmp -permissions [file attributes $dest -permissions]
        if {[file type $dest] ne "file" || [readFile $dest] ne $old} {error "changed during sync: $dest"}
        file rename -force -- $tmp $dest
    } finally {
        if {$ch ne ""} {close $ch}
        if {[file exists $tmp]} {file delete $tmp}
    }
}

proc hub::applyPlans {plans} {
    set batch "[clock microseconds]-[pid]"
    set dir [path state/backups/$batch]
    if {[file exists $dir]} {error "backup collision"}
    dict for {id item} $plans {
        lassign $item dest old new
        publish [file join $dir $id.before] $old
        publish [file join $dir $id.after] $new
    }
    puts "Private backup $dir"
    puts "Undo with ./harness restore $batch --apply"
    dict for {id item} $plans {
        lassign $item dest old new
        replaceEntry $dest $old $new
        puts "Updated $id"
    }
}

proc hub::cli {home {command status} args} {
    variable targets
    variable root
    set usage {./harness status | skills | skill NAME | validate | preview HOST | diff | sync [--apply] | restore BATCH [--apply] | look|recon|choices [TARGET ...] | act ACTION TARGET ... (options --goal TEXT --provider ID --require GUARANTEE --json) | jobs | job submit audit | job status ID | job results ID | config inventory FILE | config compare LEFT RIGHT | config conflicts LEFT RIGHT}
    switch -- $command {
        help - --help {
            puts $usage
            puts {Targets: FILE, LEFT RIGHT, entries, jobs, job:ID. Omit the target for the LLMAgent inventory or use comn for module descriptions.}
            puts {Try ./harness look --goal agent or ./harness choices README.md --require sha256}
            return
        }
        look - recon - choices - act {
            lassign [beam] base runtime
            # Tcl exec interprets pipes and redirections even after --.
            set encoded [lmap arg $args {binary encode hex [encoding convertto utf-8 $arg]}]
            try {
                exec {*}$runtime -r $base/lib/tools/config_json.ex [path tools/operations.exs] $base $command {*}$encoded >@stdout 2>@stderr
            } trap CHILDSTATUS {message options} {
                exit [lindex [dict get $options -errorcode] 2]
            }
            return
        }
        jobs - job {return [mission $command {*}$args]}
        config {return [configReview {*}$args]}
        skills {
            if {[llength $args]} {error $usage}
            dict for {id summary} [procedures] {puts [format "%-32s %s" $id $summary]}
            return
        }
        skill {
            if {[llength $args]!=1 || ![dict exists [procedures] [lindex $args 0]]} {error "choose a name from ./harness skills"}
            puts -nonewline [readFile [path skills/[lindex $args 0]/SKILL.md]]
            return
        }
        preview {
            if {[llength $args]!=1 || ![dict exists $targets [lindex $args 0]]} {error $usage}
            puts [block]
            return
        }
        restore {
            set batch [lindex $args 0]
            if {![regexp {^[0-9]+-[0-9]+$} $batch]} {error $usage}
            set args [lrange $args 1 end]
        }
        validate - status - diff - sync {}
        default {error $usage}
    }
    if {[llength $args] && !($command in {sync restore} && $args eq "--apply")} {error $usage}
    set count [dict size [procedures]]
    set changes {}
    dict for {id relative} $targets {
        if {$command eq "restore"} {
            set before [path state/backups/$batch/$id.before]
            if {![file exists $before]} continue
        }
        lassign [plan $home $id] dest old new state
        if {$command eq "restore"} {
            set new [readFile $before]
            if {$old eq $new} continue
            if {$old ne [readFile [path state/backups/$batch/$id.after]]} {error "later edits in $dest"}
            set state restore
        }
        puts [format "%-10s %-10s %s" $id $state $dest]
        if {$old eq $new} continue
        dict set changes $id [list $dest $old $new]
        if {$command eq "diff"} {
            set ch [file tempfile tmp]
            try {
                fconfigure $ch -encoding utf-8 -translation lf
                puts -nonewline $ch $new
                close $ch
                set rc [catch {exec diff -U0 --label $id --label "$id (preview)" -- $dest $tmp} delta opts]
                if {!$rc || [lindex [dict get $opts -errorcode] 2] != 1} {error "diff failed"}
                puts $delta
            } finally {file delete $tmp}
        }
    }
    if {$command eq "restore" && ![file isdirectory [path state/backups/$batch]]} {error "unknown backup"}
    puts "$count shared procedures, [dict size $changes] pending changes"
    if {$command eq "validate" && [dict size $changes]} {error "native entries differ"}
    if {$args eq "--apply" && [dict size $changes]} {applyPlans $changes}
}

proc hub::configReview {action args} {
    if {!(($action eq "inventory" && [llength $args] == 1) ||
          ($action in {compare conflicts} && [llength $args] == 2))} {
        error "use config inventory FILE or config compare|conflicts LEFT RIGHT"
    }
    set files {}
    foreach f $args {
        if {[file type $f] ne "file" || [file size $f] > 65536} {error "expected a regular file of at most 64 KiB"}
        lappend files [file normalize $f]
    }
    lassign [beam] base runtime
    puts [exec {*}$runtime -r $base/lib/tools/config_json.ex [path tools/config-review.exs] $action {*}$files 2>@stderr]
}

proc hub::beam {} {
    set base [file normalize ~/github/llmagent]
    if {[info exists ::env(LLMAGENT_ROOT)]} {set base [file normalize $::env(LLMAGENT_ROOT)]}
    set runtime [auto_execok elixir]
    if {$runtime eq ""} {
        set runtime [file normalize ~/.asdf/installs/elixir/1.20.4-otp-29/bin/elixir]
        set ::env(PATH) "[file normalize ~/.asdf/installs/erlang/29.1.2/bin]:$::env(PATH)"
    }
    set build $base/_build/test/lib
    if {![file isdirectory $build/LLMAgent/ebin]} {error "LLMAgent needs a compiled test build under $base"}
    return [list $base [list {*}$runtime --erl {+S 2} -pa $build/*/ebin]]
}

proc hub::mission {command args} {
    variable root
    set dir [path state/jobs]
    lassign [beam] base runtime
    set bridge [list {*}$runtime [path tools/mission.exs] $base $root]
    if {$command eq "jobs" && ![llength $args]} {
        puts [exec {*}$bridge list 2>@stderr]
        return
    }
    lassign $args op id
    if {$command ne "job" || [llength $args]!=2} {error "see ./harness help"}
    if {$op eq "submit" && $id eq "audit"} {
        set rng [open /dev/urandom rb]
        try {set id [binary encode hex [read $rng 12]]} finally {close $rng}
        file mkdir $dir
        file attributes $dir -permissions 0700
        if {[file exists $dir/$id]} {error "job ID collision"}
        file mkdir $dir/$id
        file attributes $dir/$id -permissions 0700
        exec systemd-run --user --quiet --collect --unit=harness-$id \
            --working-directory=$root --property=UMask=0077 --property=RuntimeMaxSec=120 \
            --setenv=PATH=$::env(PATH) -- {*}$bridge start $id
        puts $id
        return
    }
    if {$op ni {status results} || ![regexp {^[0-9a-f]{24}$} $id] ||
        ![file isdirectory [path state/jobs/$id]]} {error "expected submit audit, status ID or results ID"}
    puts [exec {*}$bridge $op $id]
}
