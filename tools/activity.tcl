#!/usr/bin/env tclsh
# Render a read-only HTML view of recorded work: session-log.md grouped by
# project, plus live session starts from state/sessions/. Output goes to the
# disposable cache namespace activity/v1; nothing else is written.
namespace eval activity {
    variable root [file dirname [file dirname [file normalize [info script]]]]
}
source [file join $activity::root tools resources.tcl]

proc activity::inventoryHtml {} {
    set rows {}
    foreach kind {skills commands hooks tools agents} {
        set records [hub::catalog $kind]
        set byPackage [dict create]
        foreach r $records {
            set path [dict get $r path]
            # Package = library/extensions/<name> or the top-level directory.
            set parts [file split $path]
            if {[lindex $parts 0] eq "library" && [lindex $parts 1] eq "extensions"} {
                set package [lindex $parts 2]
            } else {
                set package [lindex $parts 0]
            }
            dict incr byPackage $package
        }
        set items {}
        foreach package [lsort [dict keys $byPackage]] {
            lappend items "[activity::escape $package] ([dict get $byPackage $package])"
        }
        lappend rows "<tr><td>[activity::escape $kind]</td><td>[llength $records]</td><td>[join $items {, }]</td></tr>"
    }
    return "<table><tr><th>kind</th><th>count</th><th>by package</th></tr>\n[join $rows \n]\n</table>"
}

proc activity::usageHtml {root} {
    set path [file join $root state usage hermes-skills.tsv]
    if {![file exists $path]} {
        return "<p>No usage snapshot. Hermes counters are copied to state/usage/hermes-skills.tsv.</p>"
    }
    set rows {}
    set used 0
    set total 0
    foreach line [split [activity::readFile $path] \n] {
        if {[string match "#*" $line] || [string trim $line] eq ""} {continue}
        lassign [split $line \t] name uses views last state
        incr total
        if {$uses > 0} {incr used}
        lappend rows [list $uses "<tr><td>[activity::escape $name]</td><td>$uses</td><td>$views</td><td>[activity::escape $last]</td><td>[activity::escape $state]</td></tr>"]
    }
    set body {}
    foreach row [lsort -integer -decreasing -index 0 $rows] {
        lappend body [lindex $row 1]
    }
    return "<p>$used of $total Hermes skills have any recorded use.</p>
<table><tr><th>skill</th><th>uses</th><th>views</th><th>last used</th><th>state</th></tr>
[join $body \n]
</table>"
}

proc activity::describe {kind path} {
    set text [activity::readFile [hub::path $path]]
    if {$kind eq "skills"} {
        if {![regexp {^---\n(.*?)\n---} $text -> front]} {return ""}
        set lines [split $front \n]
        set out ""
        for {set i 0} {$i < [llength $lines]} {incr i} {
            set line [lindex $lines $i]
            if {[regexp {^description:\s*(.*)$} $line -> value]} {
                set value [string trim $value]
                # Folded or literal block: gather indented continuation lines.
                while {$i + 1 < [llength $lines] && [regexp {^\s+\S} [lindex $lines [expr {$i + 1}]]]} {
                    incr i
                    append value " [string trim [lindex $lines $i]]"
                }
                set out [string trim $value {\" '}]
                break
            }
        }
        return [string trim $out " >|"]
    }
    # Commands, hooks, tools: first heading or comment line.
    foreach line [split $text \n] {
        set line [string trim $line]
        if {[regexp {^#+\s*(.+)$} $line -> body] || [regexp {^//\s*(.+)$} $line -> body]} {
            return [string trim $body]
        }
    }
    return ""
}

proc activity::catalogHtml {root} {
    set rows {}
    set tagCounts [dict create]
    foreach kind {skills commands hooks tools agents} {
        foreach record [hub::catalog $kind] {
            set path [dict get $record path]
            set name [file rootname [file tail $path]]
            if {[file tail $path] eq "SKILL.md"} {set name [file tail [file dirname $path]]}
            # Tags: kind, then the package the item came from.
            set parts [file split $path]
            if {[lindex $parts 0] eq "library" && [lindex $parts 1] eq "extensions"} {
                set package [lindex $parts 2]
            } elseif {[lindex $parts 0] eq "library" && [lindex $parts 1] eq "skills"} {
                set package "library"
            } else {
                # Authored items live directly under their kind directory.
                set package "local"
            }
            set tags [lsort -unique [list $kind $package]]
            foreach tag $tags {dict incr tagCounts $tag}
            set href "file://[file join $root $path]"
            set text [activity::describe $kind $path]
            lappend rows "<li data-tags=\"[activity::escape [join $tags {,}]]\"><a href=\"[activity::escape $href]\">[activity::escape $name]</a> <span class=\"desc\">[activity::escape $text]</span> <span class=\"tags\">[join [lmap t $tags {string cat "<a href=\"#\" class=\"tag\" data-tag=\"[activity::escape $t]\">$t</a>"}] { }]</span></li>"
        }
    }
    set cloud {}
    foreach tag [lsort [dict keys $tagCounts]] {
        set n [dict get $tagCounts $tag]
        set size [expr {min(2.0, 0.8 + $n / 40.0)}]
        lappend cloud "<a href=\"#\" class=\"tag\" data-tag=\"[activity::escape $tag]\" style=\"font-size:${size}em\">[activity::escape $tag] <sup>$n</sup></a>"
    }
    return "<div class=\"layout\">
<main>
<input id=\"q\" type=\"search\" placeholder=\"filter by name, description, or tag\">
<ol id=\"catalog\">
[join $rows \n]
</ol>
</main>
<aside>
<h3>tags</h3>
<p class=\"cloud\">[join $cloud \n]</p>
</aside>
</div>
<script>
(function () {
  var rows = Array.prototype.slice.call(document.querySelectorAll('#catalog li'));
  var box = document.getElementById('q');
  function apply() {
    var needle = box.value.toLowerCase();
    rows.forEach(function (row) {
      var ok = row.textContent.toLowerCase().indexOf(needle) !== -1;
      row.style.display = ok ? '' : 'none';
    });
  }
  box.addEventListener('input', apply);
  document.querySelectorAll('a.tag').forEach(function (a) {
    a.addEventListener('click', function (e) {
      e.preventDefault();
      box.value = a.getAttribute('data-tag');
      apply();
    });
  });
})();
</script>"
}

proc activity::adaptersHtml {root} {
    set rows {}
    foreach dir [lsort [glob -nocomplain -directory [file join $root adapters] *]] {
        lappend rows "<li>[activity::escape [file tail $dir]] <span class=\"hours\">inactive entry template</span></li>"
    }
    return "<ul>[join $rows \n]</ul>"
}

proc activity::readFile {path} {
    set channel [open $path r]
    try {
        return [read $channel]
    } finally {
        close $channel
    }
}

proc activity::escape {text} {
    string map {& &amp; < &lt; > &gt; \" &quot;} $text
}

# Log lines: "<stamp> <tz> <project> <duration> <summary...>"
# Returns a list of dicts for lines that match; others are kept as unparsed.
proc activity::parseLog {text} {
    set entries {}
    set unparsed {}
    foreach line [split $text \n] {
        if {[string trim $line] eq ""} {continue}
        if {[regexp {^(\d{8}T\d{2}:\d{2}) (\S+) (\S+) (\S+) (.+)$} $line -> stamp tz project duration summary]} {
            set hours 0.0
            regexp {([0-9]+(?:\.[0-9]+)?)h} $duration -> hours
            lappend entries [dict create stamp $stamp tz $tz project $project hours $hours summary $summary]
        } else {
            lappend unparsed $line
        }
    }
    return [dict create entries $entries unparsed $unparsed]
}

proc activity::sessionStarts {root} {
    set rows {}
    foreach file [lsort [glob -nocomplain -directory [file join $root state sessions] */*.tcldata]] {
        set producer [file tail [file dirname $file]]
        set session [file rootname [file tail $file]]
        lappend rows [list $producer $session [string trim [activity::readFile $file]]]
    }
    return $rows
}

proc activity::projectSection {project entries} {
    set total 0.0
    set items {}
    foreach e [lsort -command {apply {{a b} {
        expr {[dict get $a stamp] < [dict get $b stamp] ? 1 : [dict get $a stamp] > [dict get $b stamp] ? -1 : 0}
    }}} $entries] {
        set total [expr {$total + [dict get $e hours]}]
        lappend items "<li><time>[activity::escape [dict get $e stamp]] [activity::escape [dict get $e tz]]</time> [activity::escape [dict get $e summary]] <span class=\"hours\">[format %.1f [dict get $e hours]]h</span></li>"
    }
    return "<section><h2>[activity::escape $project] <span class=\"hours\">[format %.1f $total]h across [llength $entries] [expr {[llength $entries] == 1 ? "entry" : "entries"}]</span></h2>\n<ul>\n[join $items \n]\n</ul></section>"
}

proc activity::render {root} {
    set parsed [activity::parseLog [activity::readFile [file join $root session-log.md]]]
    set byProject [dict create]
    foreach e [dict get $parsed entries] {
        dict lappend byProject [dict get $e project] $e
    }
    set sections {}
    foreach project [lsort [dict keys $byProject]] {
        lappend sections [activity::projectSection $project [dict get $byProject $project]]
    }
    set live {}
    foreach row [activity::sessionStarts $root] {
        lassign $row producer session body
        lappend live "<tr><td>[activity::escape $producer]</td><td>[activity::escape $session]</td><td><pre>[activity::escape $body]</pre></td></tr>"
    }
    if {[llength $live] == 0} {
        set liveHtml "<p>No live session starts recorded.</p>"
    } else {
        set liveHtml "<table><tr><th>producer</th><th>session</th><th>record</th></tr>\n[join $live \n]\n</table>"
    }
    set unparsed {}
    foreach line [dict get $parsed unparsed] {
        lappend unparsed "<li>[activity::escape $line]</li>"
    }
    return "<!doctype html>
<html lang=\"en\">
<head>
<meta charset=\"utf-8\">
<title>Work activity</title>
<style>
.layout {display: flex; gap: 2rem;} .layout main {flex: 1;} .layout aside {width: 14rem;}
#catalog {list-style: none; padding: 0;} #catalog li {padding: .35rem 0; border-bottom: 1px solid #eee;}
#catalog .desc {color: #555; font-size: .9rem;} .tags {font-size: .8rem;} .tags a {margin-right: .3rem;}
a.tag {color: #2a6; text-decoration: none;} .cloud a {margin-right: .4rem; line-height: 1.9;}
input\[type=search\] {width: 100%; padding: .4rem; margin: .5rem 0; font: inherit;}
body {font: 15px/1.5 system-ui, sans-serif; max-width: 56rem; margin: 2rem auto; padding: 0 1rem; color: #1b1b1b;}
h1 {font-size: 1.6rem;} h2 {font-size: 1.15rem; border-bottom: 1px solid #ccc; padding-bottom: .2rem;}
li {margin: .25rem 0;} time {font-family: ui-monospace, monospace; color: #555; margin-right: .5rem;}
.hours {color: #666; font-weight: normal; font-size: .9rem;}
table {border-collapse: collapse; width: 100%;} th, td {text-align: left; padding: .3rem .5rem; border-bottom: 1px solid #eee; vertical-align: top;}
pre {margin: 0; white-space: pre-wrap;}
</style>
</head>
<body>
<h1>Work activity</h1>
<p>Read-only view generated from session-log.md and state/sessions/. Regenerate with <code>tclsh tools/activity.tcl</code>.</p>
<h2>Live sessions</h2>
$liveHtml
<h2>Catalog</h2>
[activity::catalogHtml $root]
<h2>Adapters</h2>
[activity::adaptersHtml $root]
<h2>Projects</h2>
[join $sections \n]
<h2>Unparsed log lines</h2>
<ul>[join $unparsed \n]</ul>
</body>
</html>
"
}

proc activity::main {root} {
    set destination [file join $root cache activity v1]
    file mkdir $destination
    set path [file join $destination index.html]
    set channel [open $path w]
    puts -nonewline $channel [activity::render $root]
    close $channel
    return $path
}

if {[file normalize [info script]] eq [file normalize $::argv0]} {
    try {
        puts [activity::main $activity::root]
    } on error {message} {
        puts stderr $message
        exit 1
    }
}
