v {xschem version=3.4.8RC file_version=1.2}
G {}
K {}
V {}
S {}
F {}
E {}
N 50 -50 50 10 {lab=inv_out}
N 10 -80 10 40 {lab=inv_in}
N 50 -20 150 -20 {lab=inv_out}
N -40 -20 10 -20 {lab=inv_in}
N 160 -20 190 -20 {lab=inv_out}
N 150 -20 160 -20 {lab=inv_out}
N 50 -140 50 -110 {lab=VDD}
N 50 -110 50 -80 {lab=VDD}
N 50 40 50 70 {lab=VSS}
N 50 70 50 100 {lab=VSS}
C {iopin.sym} 50 -140 0 0 {name=p1 lab=VDD}
C {ipin.sym} -40 -20 0 0 {name=p3 lab=inv_in}
C {opin.sym} 190 -20 0 0 {name=p4 lab=inv_out}
C {iopin.sym} 50 100 0 0 {name=p5 lab=VSS}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 30 -80 0 0 {name=M1
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 30 40 0 0 {name=M2
W=1
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
