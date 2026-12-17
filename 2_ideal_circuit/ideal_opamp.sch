v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -530 -100 -490 -100 {lab=inp}
N -530 -60 -490 -60 {lab=inn}
N -450 -140 -450 -110 {lab=out}
N -450 -140 -380 -140 {lab=out}
N -450 -50 -380 -50 {lab=0}
N -380 -60 -380 -50 {lab=0}
N -380 -140 -380 -120 {lab=out}
C {vcvs_limit.sym} -450 -80 0 0 {name=alimit1 gain=1e4 lower_limit=0.1 upper_limit=1.7}
C {ipin.sym} -530 -100 0 0 {name=p1 lab=inp}
C {ipin.sym} -530 -60 0 0 {name=p2 lab=inn
}
C {opin.sym} -380 -140 0 0 {name=p3 lab=out
}
C {gnd.sym} -450 -50 0 0 {name=l1 lab=0}
C {res.sym} -380 -90 0 0 {name=R1
value=1oomeg
footprint=1206
device=resistor
m=1}
