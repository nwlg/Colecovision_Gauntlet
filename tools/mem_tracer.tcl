array set mem_location {}
set wp_handler 0
set previous_pc 0

puts "Traces where code was executed"
puts "Commands available:"
puts "start_tracer"
puts "stop_tracer <filename>"

proc start_tracer {} {
	global mem_location
	global wp_handler
	
	for {set i 0} {$i<65536} {incr i} {
		set mem_location($i) 0
	}

	set wp_handler [debug set_condition {[reg pc] != $previous_pc} { set mem_location([reg pc]) 1 ; set previous_pc [reg pc]}]
}

proc stop_tracer {filename} {
	global mem_location
	global wp_handler

	debug remove_condition $wp_handler	
	set fileid [open $filename "w"]
	for {set i 0} {$i<65536} {incr i} {
		puts -nonewline $fileid $mem_location($i)		
	}
	close $fileid
	
}
