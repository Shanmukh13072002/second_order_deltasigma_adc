v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 190 -40 230 -40 {lab=0}
N 190 -40 190 -20 {lab=0}
N -690 -20 -670 -20 {lab=vinn}
N -690 -60 -670 -60 {lab=Vinp}
N 520 -70 590 -70 {lab=#net1}
N -130 -190 -20 -190 {lab=#net2}
N -130 -190 -130 -100 {lab=#net2}
N -300 -100 -250 -100 {lab=#net3}
N -300 -100 -300 -60 {lab=#net3}
N -630 -100 -530 -100 {lab=#net4}
N -630 -100 -630 -70 {lab=#net4}
N -500 -60 -500 40 {lab=#net5}
N -500 40 -360 40 {lab=#net5}
N -360 -30 -360 40 {lab=#net5}
N -360 -30 -340 -30 {lab=#net5}
N -470 -100 -360 -100 {lab=#net6}
N -370 -60 -360 -100 {lab=#net6}
N -220 -60 -220 80 {lab=#net7}
N -430 -30 -410 -30 {lab=#net7}
N -430 -30 -430 80 {lab=#net7}
N -430 80 -220 80 {lab=#net7}
N -130 -100 -90 -100 {lab=#net2}
N -190 -100 -130 -100 {lab=#net2}
N 160 -100 230 -100 {lab=#net8}
N 40 -190 160 -190 {lab=#net8}
N 160 -190 160 -100 {lab=#net8}
N 120 -100 160 -100 {lab=#net8}
N 310 -200 310 -150 {lab=#net9}
N 310 10 310 40 {lab=0}
N -370 170 -30 170 {lab=#net10}
N -370 -0 -370 170 {lab=#net10}
N 520 -70 520 170 {lab=#net1}
N 410 -70 520 -70 {lab=#net1}
N 100 170 520 170 {lab=#net1}
C {capa.sym} -330 -100 3 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {switch_ngspice.sym} -500 -100 3 0 {name=S1 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} -300 -30 0 0 {name=S3 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} -220 -100 3 0 {name=S4 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} -370 -30 0 0 {name=S2 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {ota-5t.sym} 310 -70 0 0 {name=x1}
C {gnd.sym} 190 -20 0 0 {name=l1 lab=0}
C {vcvs_limit.sym} -630 -40 0 0 {name=alimit1 gain=3 lower_limit=-5.0 upper_limit=5.0}
C {ipin.sym} -690 -60 0 0 {name=p1 lab=Vinp
}
C {ipin.sym} -690 -20 0 0 {name=p2 lab=vinn}
C {gnd.sym} -630 -10 0 0 {name=l6 lab=0}
C {vsource.sym} -470 -210 0 0 {name=Vin value="pulse(0 1.8 1ns 1ns 4ns 10ns)"}
C {vdd.sym} -680 -230 0 0 {name=l7 lab=VDD}
C {vsource.sym} -680 -200 0 0 {name=Vdd value=1.8 savecurrent=false}
C {gnd.sym} -680 -170 0 0 {name=l8 lab=0}
C {gnd.sym} -620 -240 0 0 {name=l9 lab=0}
C {vsource.sym} -500 70 0 0 {name=Vphil1 value="Pulse(0 1.8 0 100p 100p 8n 20n)"}
C {vsource.sym} -220 110 0 0 {name=Vphil2 value="Pulse(0 1.8 10 100p 100p 8n 20n)"}
C {gnd.sym} -500 100 0 0 {name=l10 lab=0}
C {/foss/designs/drms/2_ideal_circuit/ideal_opamp.sym} 60 -90 0 0 {name=x2}
C {/foss/designs/drms/2_ideal_circuit/inverter.sym} 670 -70 0 0 {name=x3}
C {capa.sym} 10 -190 3 0 {name=C3
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} -300 0 0 0 {name=l2 lab=0}
C {vsource.sym} 310 -230 0 0 {name=Vdd1 value=1.8 savecurrent=false}
C {vdd.sym} 310 -260 0 0 {name=l3 lab=VDD}
C {gnd.sym} -220 140 0 0 {name=l4 lab=0}
C {gnd.sym} 310 40 0 0 {name=l5 lab=0}
C {/foss/designs/drms/2_ideal_circuit/inverter.sym} 20 170 2 0 {name=x4}
C {opin.sym} 720 -70 0 0 {name=p3 lab=out}
