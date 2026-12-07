# Requires the or_gate project to be open
# and synth_1 to have completed successfully.

open_run synth_1

set report_dir [file join [get_property DIRECTORY [current_project]] reports]
file mkdir $report_dir

report_utilization -file [file join $report_dir utilization.rpt]

report_timing -from [get_ports a] -to [get_ports y] \
    -file [file join $report_dir timing_a_to_y.rpt]

report_timing -from [get_ports b] -to [get_ports y] \
    -file [file join $report_dir timing_b_to_y.rpt]

report_power -file [file join $report_dir power.rpt]

report_methodology -file [file join $report_dir methodology.rpt]

puts "Reports saved in: $report_dir"