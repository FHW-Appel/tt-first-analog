v {xschem version=3.4.8RC file_version=1.2}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 20 -720 820 -320 {flags=graph
y1=0
y2=2
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=-4.0928907e-08
x2=2.1381241e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color="4 5 6"
node="inv_in
inv_out
inv_out_pin"}
N 770 -210 880 -210 {lab=inv_out}
N 880 -210 880 -180 {lab=inv_out}
N 780 -190 780 -120 {lab=VSS}
N 940 -210 990 -210 {lab=inv_out_pin}
N 780 -120 880 -120 {lab=VSS}
N 770 -190 790 -190 {lab=VSS}
N 770 -250 770 -230 {lab=VDD}
N 460 -230 470 -230 {lab=inv_in}
C {first_analog.sym} 620 -210 0 0 {name=x1}
C {devices/code.sym} 430 -110 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {devices/launcher.sym} 620 -30 0 0 {name=h17 
descr="Load waves" 
tclcommand="
xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw tran
"
}
C {devices/iopin.sym} 770 -250 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} 460 -230 0 0 {name=p3 lab=inv_in}
C {devices/iopin.sym} 790 -190 0 0 {name=p2 lab=VSS}
C {devices/res.sym} 910 -210 3 0 {name=R1
value=500
footprint=1206
device=resistor
m=1}
C {devices/capa.sym} 880 -150 0 0 {name=C1
m=1
value=5p
footprint=1206
device="ceramic capacitor"}
C {devices/lab_wire.sym} 840 -210 0 0 {name=p4 sig_type=std_logic lab=inv_out}
C {devices/lab_wire.sym} 990 -210 0 0 {name=p5 sig_type=std_logic lab=inv_out_pin}
C {devices/simulator_commands_shown.sym} 0 -250 0 0 {name=COMMANDS1
simulator=ngspice
only_toplevel=false 
value="
* ngspice commands
vin inv_in 0 pulse 0 1.8 5n 1n 1n 50n 100n
Vvdd VDD 0 1.8
Vvss VSS 0 0
.control

tran 10p 200n

write testbench.raw

.endc
"
}
