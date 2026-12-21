onbreak {quit -f}
onerror {quit -f}

vsim  -lib xil_defaultlib transformer_system_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {transformer_system.udo}

run 1000ns

quit -force
