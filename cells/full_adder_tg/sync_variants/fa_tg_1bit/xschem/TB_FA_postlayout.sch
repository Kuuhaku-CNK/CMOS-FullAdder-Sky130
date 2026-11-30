v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.include /foss/designs/FA_postlayout_v2/Full_adder_1bit_LPE_sim.spice

XFA 0 VDD A B Abar PbarX PbarM Cin Sum Cout P Full_adder_1bit

.temp 27

.control
save all
tran 10p 80n 0 10p

write /foss/designs/FA_postlayout_v2/fa_post_report.raw

plot v(Cin)+8 v(A)+6 v(B)+4 v(Sum)+2 v(Cout) title "Full Adder 18T - Post-layout Simulation"

.endc}
F {}
E {}
N -20 -80 -20 -60 {lab=0}
N 180 -60 260 -60 {lab=0}
N 260 -80 260 -60 {lab=0}
N 180 -80 180 -60 {lab=0}
N 80 -80 80 -60 {lab=0}
N 140 140 140 170 {lab=0}
N -20 -180 -20 -140 {lab=VDD}
N 80 -180 80 -140 {lab=A}
N 180 -180 180 -140 {lab=B}
N 260 -180 260 -140 {lab=Cin}
N 80 20 80 60 {lab=Sum}
N 190 20 190 60 {lab=Cout}
N 190 120 190 140 {lab=0}
N 80 120 80 140 {lab=0}
N 140 140 190 140 {lab=0}
N 80 140 140 140 {lab=0}
N 140 -60 140 140 {lab=0}
N 140 -60 180 -60 {lab=0}
N -20 -60 80 -60 {lab=0}
N 80 -60 140 -60 {lab=0}
C {vsource.sym} -20 -110 0 0 {name=VPOWER value=1.8 savecurrent=false}
C {vsource.sym} 80 -110 0 0 {name=VA value="PULSE(0 1.8 20n 100p 100p 19.9n 40n)" savecurrent=false}
C {vsource.sym} 180 -110 0 0 {name=VB value="PULSE(0 1.8 10n 100p 100p 9.9n 20n)" savecurrent=false}
C {vsource.sym} 260 -110 0 0 {name=VC value="PULSE(0 1.8 40n 100p 100p 39.9n 80n)" savecurrent=false}
C {gnd.sym} 140 170 0 0 {name=l1 lab=0}
C {lab_pin.sym} -20 -180 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {capa.sym} 80 90 0 0 {name=C1
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 190 90 0 0 {name=C2
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 80 -180 1 0 {name=p2 sig_type=std_logic lab=A}
C {lab_pin.sym} 180 -180 1 0 {name=p3 sig_type=std_logic lab=B}
C {lab_pin.sym} 260 -180 1 0 {name=p4 sig_type=std_logic lab=Cin}
C {lab_pin.sym} 80 20 1 0 {name=p5 sig_type=std_logic lab=Sum
}
C {lab_pin.sym} 190 20 1 0 {name=p6 sig_type=std_logic lab=Cout}
