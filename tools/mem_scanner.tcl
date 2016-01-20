array set mem_location {}
set wp_handler 0



puts "writes down where memory was written"
puts "Commands available:"
puts "start_scanner"
puts "stop_scanner <filename>"

proc start_scanner {} {
	global mem_location
	global wp_handler
	
	for {set i 0} {$i<65536} {incr i} {
		set mem_location($i) 0
	}

	set wp_handler [debug set_watchpoint write_mem  {0x0000 0xffff} {} {set mem_location($::wp_last_address) 1}]
}

proc stop_scanner {filename} {
	global mem_location
	global wp_handler

	debug remove_watchpoint $wp_handler	
	set fileid [open $filename "w"]
	for {set i 0} {$i<65536} {incr i} {
		puts -nonewline $fileid $mem_location($i)		
	}
	close $fileid
	
}
