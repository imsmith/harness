#!/usr/bin/env tclsh
# Inspect Markdown only. The native files are data, never sourced.
source [file join [file dirname [info script]] resources.tcl]

proc hub::blob {path} {
    if {![file isfile $path]} {return missing}
    return [exec git hash-object --no-filters -- $path]
}

proc hub::compare {base shared native} {
    if {$shared eq "missing"} {return missing-shared}
    if {$native eq "missing"} {return missing-native}
    if {$shared eq $native} {return identical}
    if {$native eq $base} {return native-at-base}
    if {$shared eq $base} {return shared-at-base}
    return both-changed
}

proc hub::audit {home} {
    variable root
    set rows {}
    foreach p {CONTEXT.md context/SOUL.md context/preferences.md context/environment.md
               context/prior-work.md context/corrections.md adapters/entry.md} {
        if {![file isfile [path $p]]} {lappend rows [list missing-shared $p]}
    }
    foreach p {.claude/CLAUDE.md .codex/AGENTS.md .config/opencode/AGENTS.md
               .hermes/SOUL.md .gemini/GEMINI.md} {
        set native [file join $home $p]
        if {![file isfile $native]} {
            lappend rows [list missing-native $p]
            continue
        }
        set text [readFile $native]
        set route no-route
        if {[string first "$root/CONTEXT.md" $text] >= 0} {
            set route shared-route
        } elseif {[string first "$root/context/prior-work.md" $text] >= 0} {
            set route prior-work-only
        } elseif {[regexp {/(CONTEXT|context/prior-work)\.md} $text]} {
            set route check-path
        }
        lappend rows [list $route $p]
        foreach heading {{CodeGraph} {GitHub Stars} {Standards corpus}} {
            if {[lsearch -exact [split $text \n] "## $heading"] >= 0} {
                lappend rows [list inline-rule $p $heading]
            }
        }
    }

    # Restrict native comparisons to the authored skills with a common ancestor.
    set bases [readFile [path provenance/claude/skill-base.tcldata]]
    dict for {p base} $bases {
        if {![regexp {^skills/[a-zA-Z0-9_-]+/SKILL\.md$} $p]} {error "invalid skill path"}
        set status [compare $base [blob [path $p]] [blob [file join $home .claude $p]]]
        lappend rows [list $status $p]
    }
    set groups {}
    foreach entry [catalog skills] {
        set p [dict get $entry path]
        if {[string match skills/* $p] && ![dict exists $bases $p]} {
            lappend rows [list unbaselined $p]
        }
        dict lappend groups [file tail [file dirname $p]] $p
    }
    dict for {name paths} $groups {
        if {[llength $paths] < 2} continue
        set seen {}
        foreach p $paths {
            set id [blob [path $p]]
            if {[dict exists $seen $id]} {
                lappend rows [list duplicate-entry [dict get $seen $id] $p]
            } else {
                dict set seen $id $p
            }
        }
        if {[dict size $seen] > 1} {lappend rows [list variants $name {*}[dict values $seen]]}
    }
    return $rows
}

if {[file normalize [info script]] eq [file normalize $::argv0]} {
    foreach row [hub::audit [file normalize ~]] {puts $row}
}
