v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -360 -100 -260 -100 {lab=B_0}
N -360 -60 -260 -60 {lab=GND}
N 40 -190 40 -100 {lab=Sum_0}
N 40 -80 90 -80 {lab=#net1}
N -380 -80 -260 -80 {lab=A_0}
N -380 -190 -380 -80 {lab=A_0}
N -360 -190 -360 -100 {lab=B_0}
N 90 -70 130 -70 {lab=#net1}
N 90 -80 90 -70 {lab=#net1}
N 70 -90 130 -90 {lab=A_1}
N 90 -110 130 -110 {lab=B_1}
N 70 -190 70 -90 {lab=A_1}
N 90 -190 90 -110 {lab=B_1}
N 430 -200 430 -110 {lab=Sum_1}
N 430 -90 480 -90 {lab=#net2}
N 480 -80 520 -80 {lab=#net2}
N 480 -90 480 -80 {lab=#net2}
N 460 -100 520 -100 {lab=A_2}
N 480 -120 520 -120 {lab=B_2}
N 460 -200 460 -100 {lab=A_2}
N 480 -200 480 -120 {lab=B_2}
N 820 -210 820 -120 {lab=Sum_2}
N 820 -100 870 -100 {lab=#net3}
N 870 -90 910 -90 {lab=#net3}
N 870 -100 870 -90 {lab=#net3}
N 850 -110 910 -110 {lab=A_3}
N 870 -130 910 -130 {lab=B_3}
N 850 -210 850 -110 {lab=A_3}
N 870 -210 870 -130 {lab=B_3}
N 1210 -130 1280 -130 {lab=Sum_3}
N 1210 -110 1280 -110 {lab=Cout}
C {/foss/designs/fa_tg_1bit/xschem/Full_adder_1bit.sym} -110 -80 0 0 {name=x1}
C {/foss/designs/fa_tg_1bit/xschem/Full_adder_1bit.sym} 280 -90 0 0 {name=x2}
C {/foss/designs/fa_tg_1bit/xschem/Full_adder_1bit.sym} 670 -100 0 0 {name=x3}
C {/foss/designs/fa_tg_1bit/xschem/Full_adder_1bit.sym} 1060 -110 0 0 {name=x4}
C {ipin.sym} -380 -190 1 0 {name=p1 lab=A_0}
C {ipin.sym} -360 -190 1 0 {name=p2 lab=B_0}
C {ipin.sym} 70 -190 1 0 {name=p3 lab=A_1}
C {ipin.sym} 90 -190 1 0 {name=p4 lab=B_1}
C {ipin.sym} 460 -200 1 0 {name=p5 lab=A_2}
C {ipin.sym} 480 -200 1 0 {name=p6 lab=B_2}
C {ipin.sym} 850 -210 1 0 {name=p7 lab=A_3}
C {ipin.sym} 870 -210 1 0 {name=p8 lab=B_3}
C {opin.sym} 1280 -130 0 0 {name=p9 lab=Sum_3}
C {opin.sym} 1280 -110 0 0 {name=p10 lab=Cout}
C {opin.sym} 820 -210 3 0 {name=p11 lab=Sum_2}
C {opin.sym} 430 -200 3 0 {name=p12 lab=Sum_1}
C {opin.sym} 40 -190 3 0 {name=p13 lab=Sum_0}
C {ipin.sym} -360 -60 0 0 {name=p14 lab=Cin}
