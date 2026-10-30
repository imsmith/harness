#!/usr/bin/env tclsh
# Stamp an ICM project area using the Johnny Decimal roles used in the vault.
# Refuses to write into a non-empty destination; writes only files it creates.
namespace eval icm {}

# Fixed category roles, numbered as in 099 Katachora in the vault.
set icm::roles {
    {00 Inbox {Raw inputs. Never edited in place.}}
    {10 Context {Shared SOUL, preferences, environment, and corrections.}}
    {20 Stages {ICM stages, one numbered category per stage.}}
    {30 Outputs {Deliverables produced by the stages.}}
    {90 Provenance {Imports, checksums, and superseded versions.}}
    {99 Log {Session log and conversations.}}
}

proc icm::stageName {value} {
    if {![regexp {^[A-Za-z][A-Za-z0-9 _-]{0,63}$} $value]} {
        error "invalid stage name: $value"
    }
    return $value
}

proc icm::write {path content} {
    set channel [open $path w]
    puts -nonewline $channel $content
    close $channel
}

proc icm::stamp {destination stages} {
    if {[file exists $destination] && [llength [glob -nocomplain -directory $destination *]] > 0} {
        error "destination exists and is not empty: $destination"
    }
    file mkdir $destination
    set name [file tail [file normalize $destination]]
    icm::write [file join $destination CONTEXT.md] "# $name\n\nProject area stamped from the ICM template. Read the category READMEs in order.\n"
    foreach role $::icm::roles {
        lassign $role number title purpose
        set dir [file join $destination "$number $title"]
        file mkdir $dir
        icm::write [file join $dir README.md] "# $number $title\n\n$purpose\n"
    }
    set n 21
    foreach stage $stages {
        set dir [file join $destination "20 Stages" "$n [icm::stageName $stage]"]
        file mkdir $dir
        icm::write [file join $dir README.md] "# $n [icm::stageName $stage]\n\nStage $n of the workflow. Inputs and outputs are listed here.\n"
        incr n
    }
    icm::write [file join $destination "99 Log" session-log.md] "# Session log\n"
    return $destination
}

if {[file normalize [info script]] eq [file normalize $::argv0]} {
    set args $::argv
    if {[llength $args] < 2 || [lindex $args 0] ne "stamp"} {
        puts stderr "usage: icm.tcl stamp DESTINATION \[STAGE ...\]"
        exit 1
    }
    try {
        puts [icm::stamp [lindex $args 1] [lrange $args 2 end]]
    } on error {message} {
        puts stderr $message
        exit 1
    }
}
