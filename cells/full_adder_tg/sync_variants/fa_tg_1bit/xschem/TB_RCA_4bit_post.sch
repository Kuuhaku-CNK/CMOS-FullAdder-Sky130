v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.include /foss/designs/FA_postlayout_v2/FA_LPE.spice
.global VDD
.temp 27
.control
save all
tran 5p 40n 0 5p

meas tran r1 TRIG v(cin) VAL=0.9 RISE=1 TARG v(c1) VAL=0.9 RISE=LAST
meas tran f1 TRIG v(cin) VAL=0.9 FALL=1 TARG v(c1) VAL=0.9 FALL=LAST

meas tran r2 TRIG v(c1) VAL=0.9 RISE=1 TARG v(c2) VAL=0.9 RISE=LAST
meas tran f2 TRIG v(c1) VAL=0.9 FALL=1 TARG v(c2) VAL=0.9 FALL=LAST

meas tran r3 TRIG v(c2) VAL=0.9 RISE=1 TARG v(c3) VAL=0.9 RISE=LAST
meas tran f3 TRIG v(c2) VAL=0.9 FALL=1 TARG v(c3) VAL=0.9 FALL=LAST

meas tran r4 TRIG v(c3) VAL=0.9 RISE=1 TARG v(cout) VAL=0.9 RISE=LAST
meas tran f4 TRIG v(c3) VAL=0.9 FALL=1 TARG v(cout) VAL=0.9 FALL=LAST

meas tran rt TRIG v(cin) VAL=0.9 RISE=1 TARG v(cout) VAL=0.9 RISE=LAST
meas tran ft TRIG v(cin) VAL=0.9 FALL=1 TARG v(cout) VAL=0.9 FALL=LAST

let avg1 = (r1+f1)*1e12/2
let avg2 = (r2+f2)*1e12/2
let avg3 = (r3+f3)*1e12/2
let avg4 = (r4+f4)*1e12/2

let rise_ps = rt*1e12
let fall_ps = ft*1e12
let avg_total = (rt+ft)*1e12/2
let worst_total = (rt+ft+abs(rt-ft))*1e12/2

echo --- RCA 4-BIT POST-LAYOUT ---

print avg1 avg2 avg3 avg4
print rise_ps fall_ps avg_total worst_total

echo FA0_AVG_ps FA1_AVG_ps FA2_AVG_ps FA3_AVG_ps TOTAL_PLH_ps TOTAL_PHL_ps TOTAL_AVG_ps TOTAL_WORST_ps > /foss/designs/FA_postlayout_v2/RCA_post_full_delay.txt
echo $&avg1 $&avg2 $&avg3 $&avg4 $&rise_ps $&fall_ps $&avg_total $&worst_total >> /foss/designs/FA_postlayout_v2/RCA_post_full_delay.txt

write /foss/designs/FA_postlayout_v2/RCA_post.raw

let Cin_input = v(cin)+8
let Carry_1 = v(c1)+6
let Carry_2 = v(c2)+4
let Carry_3 = v(c3)+2
let Cout_final = v(cout)

plot Cin_input Carry_1 Carry_2 Carry_3 Cout_final title "RCA 4-bit Post-layout"
plot v(cin) v(cout) xlimit 4.8n 7n title "Critical Carry Path Rising - Post"
plot v(cin) v(cout) xlimit 24.8n 27n title "Critical Carry Path Falling - Post"

.endc}
F {}
E {}
N -360 -100 -260 -100 {lab=VDD}
N 40 -80 90 -80 {lab=C1}
N -430 -150 -430 -80 {lab=0}
N 90 -70 130 -70 {lab=C1}
N 90 -80 90 -70 {lab=C1}
N 70 -90 130 -90 {lab=0}
N 90 -110 130 -110 {lab=VDD}
N 70 -150 70 -90 {lab=0}
N 90 -180 90 -110 {lab=VDD}
N 430 -90 480 -90 {lab=C2}
N 480 -80 520 -80 {lab=C2}
N 480 -90 480 -80 {lab=C2}
N 460 -100 520 -100 {lab=0}
N 480 -120 520 -120 {lab=VDD}
N 460 -150 460 -100 {lab=0}
N 820 -100 870 -100 {lab=C3}
N 870 -90 910 -90 {lab=C3}
N 870 -100 870 -90 {lab=C3}
N 900 -110 910 -110 {lab=0}
N 870 -130 910 -130 {lab=VDD}
N 850 -150 850 -110 {lab=0}
N 870 -180 870 -130 {lab=VDD}
N 1210 -130 1280 -130 {lab=Sum_3}
N 1210 -110 1280 -110 {lab=Cout}
N -430 40 -430 70 {lab=0}
N -730 -270 -730 -180 {lab=VDD}
N -730 -60 -430 -60 {lab=0}
N -730 -120 -730 -60 {lab=0}
N -330 -60 -260 -60 {lab=Cin}
N -330 -60 -330 -40 {lab=Cin}
N -330 40 1250 40 {lab=0}
N -430 -60 -430 40 {lab=0}
N -430 -80 -260 -80 {lab=0}
N -430 -80 -430 -60 {lab=0}
N 40 -210 40 -100 {lab=Sum_0}
N -230 -150 70 -150 {lab=0}
N 160 -150 460 -150 {lab=0}
N 550 -150 850 -150 {lab=0}
N 480 -180 480 -120 {lab=VDD}
N 480 -180 870 -180 {lab=VDD}
N 90 -180 480 -180 {lab=VDD}
N -360 -180 90 -180 {lab=VDD}
N -360 -180 -360 -100 {lab=VDD}
N -730 -180 -360 -180 {lab=VDD}
N 430 -210 430 -110 {lab=Sum_1}
N 820 -210 820 -120 {lab=Sum_2}
N 1280 -210 1280 -130 {lab=Sum_3}
N 40 -230 40 -210 {lab=Sum_0}
N -120 -210 40 -210 {lab=Sum_0}
N -230 -210 -180 -210 {lab=0}
N -230 -210 -230 -150 {lab=0}
N -430 -150 -230 -150 {lab=0}
N 270 -210 430 -210 {lab=Sum_1}
N 160 -210 210 -210 {lab=0}
N 160 -210 160 -150 {lab=0}
N 430 -230 430 -210 {lab=Sum_1}
N 70 -150 160 -150 {lab=0}
N 660 -210 820 -210 {lab=Sum_2}
N 550 -210 600 -210 {lab=0}
N 550 -210 550 -150 {lab=0}
N 820 -230 820 -210 {lab=Sum_2}
N 460 -150 550 -150 {lab=0}
N 1120 -210 1280 -210 {lab=Sum_3}
N 1280 -230 1280 -210 {lab=Sum_3}
N 900 -210 1060 -210 {lab=0}
N 900 -210 900 -110 {lab=0}
N 850 -110 900 -110 {lab=0}
N 1250 -50 1250 40 {lab=0}
N -330 20 -330 40 {lab=0}
N -430 40 -330 40 {lab=0}
C {opin.sym} 1280 -230 3 0 {name=p9 lab=Sum_3}
C {opin.sym} 1280 -110 0 0 {name=p10 lab=Cout}
C {opin.sym} 820 -230 3 0 {name=p11 lab=Sum_2}
C {opin.sym} 430 -230 3 0 {name=p12 lab=Sum_1}
C {opin.sym} 40 -230 3 0 {name=p13 lab=Sum_0}
C {gnd.sym} -430 70 0 0 {name=l1 lab=0}
C {vsource.sym} -730 -150 0 0 {name=V1 value=1.8 savecurrent=false}
C {vdd.sym} -730 -270 0 0 {name=l2 lab=VDD}
C {vsource.sym} -330 -10 0 0 {name=V2 value="PULSE(0 1.8 5n 100p 100p 20n 40n)" savecurrent=false}
C {capa.sym} -150 -210 1 0 {name=C1
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 240 -210 1 0 {name=C2
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 630 -210 1 0 {name=C3
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 1090 -210 1 0 {name=C4
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} -280 -60 3 0 {name=p1 sig_type=std_logic lab=Cin}
C {lab_pin.sym} 90 -70 3 0 {name=p3 sig_type=std_logic lab=C1}
C {lab_pin.sym} 480 -80 3 0 {name=p4 sig_type=std_logic lab=C2}
C {lab_pin.sym} 870 -90 3 0 {name=p5 sig_type=std_logic lab=C3}
C {capa.sym} 1250 -80 0 0 {name=C5
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {/foss/designs/fa_tg_1bit/xschem/FA_LPE.sym} -110 -80 0 0 {name=x1}
C {/foss/designs/fa_tg_1bit/xschem/FA_LPE.sym} 280 -90 0 0 {name=x2}
C {/foss/designs/fa_tg_1bit/xschem/FA_LPE.sym} 670 -100 0 0 {name=x3}
C {/foss/designs/fa_tg_1bit/xschem/FA_LPE.sym} 1060 -110 0 0 {name=x4}
