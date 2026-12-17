v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -510 -190 -470 -190 {lab=#net1}
N -510 -190 -510 -110 {lab=#net1}
N -600 -190 -510 -190 {lab=#net1}
N -320 -190 -280 -190 {lab=#net2}
N -320 -190 -320 -110 {lab=#net2}
N -410 -190 -320 -190 {lab=#net2}
N -410 -80 -360 -80 {lab=#net3}
N -590 -80 -550 -80 {lab=#net4}
N -750 -190 -660 -190 {lab=Vin}
N -750 -190 -750 -150 {lab=Vin}
N 110 -180 260 -180 {lab=#net5}
N 40 -280 110 -280 {lab=#net5}
N 110 -280 110 -180 {lab=#net5}
N 60 -180 110 -180 {lab=#net5}
N -120 -190 -90 -190 {lab=0}
N -160 -280 -20 -280 {lab=#net6}
N -160 -190 -160 -170 {lab=#net6}
N -160 -170 -90 -170 {lab=#net6}
N -220 -190 -160 -190 {lab=#net6}
N -160 -280 -160 -190 {lab=#net6}
N 440 -150 570 -150 {lab=#net7}
N 740 -150 810 -150 {lab=out}
N 740 -150 740 60 {lab=out}
N 700 -150 740 -150 {lab=out}
N -20 60 740 60 {lab=out}
N -510 -50 -510 60 {lab=#net8}
N -510 60 -150 60 {lab=#net8}
N -790 -190 -750 -190 {lab=Vin}
N 610 -260 630 -260 {lab=Vdd}
N 630 -260 630 -210 {lab=Vdd}
N 630 -50 640 -50 {lab=vss}
N 630 -90 630 -50 {lab=vss}
N -90 180 -80 180 {lab=vss}
N -90 120 -90 180 {lab=vss}
N -90 -30 -80 -30 {lab=Vdd}
N -80 -30 -80 -0 {lab=Vdd}
C {ideal_opamp.sym} 60 -180 0 0 {name=x2}
C {capa.sym} 10 -280 3 0 {name=C3
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -440 -190 3 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {switch_ngspice.sym} -630 -190 3 0 {name=S1 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} -510 -80 0 0 {name=S2 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} -250 -190 3 0 {name=S3 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} -320 -80 0 0 {name=S4 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {gnd.sym} -120 -190 0 0 {name=l2 lab=0}
C {vsource.sym} -630 -120 0 0 {name=V1 value="PULSE(0 1.8 0 1n 1n 0.49u 1u)" savecurrent=false}
C {gnd.sym} -610 -150 0 0 {name=l4 lab=0}
C {gnd.sym} -630 -90 0 0 {name=l6 lab=0}
C {vsource.sym} -410 -50 0 0 {name=V2 value="PULSE(0 1.8 0 1n 1n 0.49u 1u)" savecurrent=false}
C {gnd.sym} -410 -20 0 0 {name=l7 lab=0}
C {gnd.sym} -360 -60 0 0 {name=l8 lab=0}
C {gnd.sym} -550 -60 0 0 {name=l9 lab=0}
C {gnd.sym} -230 -150 0 0 {name=l10 lab=0}
C {vsource.sym} -250 -120 0 0 {name=V3 value="pulse(0 1.8 0.5u 1n 1n 0.49u 1u)" savecurrent=false}
C {vsource.sym} -590 -50 0 0 {name=V4 value="pulse(0 1.8 0.5u 1n 1n 0.49u 1u)" savecurrent=false}
C {gnd.sym} -590 -20 0 0 {name=l11 lab=0}
C {gnd.sym} -250 -90 0 0 {name=l12 lab=0}
C {vsource.sym} -750 -120 0 0 {name=Vin value=0.2 savecurrent=false}
C {gnd.sym} -750 -90 0 0 {name=l13 lab=0}
C {gnd.sym} -320 -50 0 0 {name=l3 lab=0}
C {ota-5t.sym} 340 -150 0 0 {name=x1}
C {inverter.sym} 650 -150 0 0 {name=x3}
C {inverter.sym} -100 60 2 0 {name=x4}
C {ipin.sym} -790 -190 0 0 {name=p30 lab=Vin}
C {opin.sym} 810 -150 0 0 {name=p29 lab=out}
C {ipin.sym} 610 -260 0 0 {name=p28 lab=Vdd}
C {iopin.sym} 640 -50 0 0 {name=p8 lab=vss}
C {iopin.sym} -80 180 0 0 {name=p1 lab=vss}
C {ipin.sym} -90 -30 0 0 {name=p2 lab=Vdd}
