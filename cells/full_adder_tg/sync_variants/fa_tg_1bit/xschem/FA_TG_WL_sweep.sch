v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.param wp=5 wn=2 lch=0.15
.param alo=0 ahi=1.8
.param blo=0 bhi=0
.param clo=0 chi=0

.temp 27

.control

echo Ratio SUM_AVG_ps SUM_WORST_ps COUT_AVG_ps COUT_WORST_ps ALL_AVG_ps ALL_WORST_ps > /foss/designs/FA_postlayout_v2/WL_sweep/tpd_spice.txt

echo Ratio Input Fixed1 Fixed2 Sum_tPLH_ps Sum_tPHL_ps Cout_tPLH_ps Cout_tPHL_ps > /foss/designs/FA_postlayout_v2/WL_sweep/tpd_spice_detail.txt

foreach ratio 2 2.25 2.5 2.75 3

    setplot const

    let wpval = $ratio * 2
    let sum_s = 0
    let sum_co = 0
    let worst_s = 0
    let worst_co = 0

    alterparam wp = $&wpval

    foreach sel 1 2 3
        foreach u 0 1.8
            foreach v 0 1.8

                if $sel = 1
                    set pin = a

                    alterparam alo = 0
                    alterparam ahi = 1.8
                    alterparam blo = $u
                    alterparam bhi = $u
                    alterparam clo = $v
                    alterparam chi = $v
                end

                if $sel = 2
                    set pin = b

                    alterparam alo = $u
                    alterparam ahi = $u
                    alterparam blo = 0
                    alterparam bhi = 1.8
                    alterparam clo = $v
                    alterparam chi = $v
                end

                if $sel = 3
                    set pin = cin

                    alterparam alo = $u
                    alterparam ahi = $u
                    alterparam blo = $v
                    alterparam bhi = $v
                    alterparam clo = 0
                    alterparam chi = 1.8
                end

                reset
                tran 5p 40n 0 5p

                if $u = $v

                    meas tran slh TRIG v($pin) VAL=0.9 RISE=1 TARG v(sum) VAL=0.9 TD=5n RISE=LAST

                    meas tran shl TRIG v($pin) VAL=0.9 FALL=1 TARG v(sum) VAL=0.9 TD=25n FALL=LAST

                else

                    meas tran shl TRIG v($pin) VAL=0.9 RISE=1 TARG v(sum) VAL=0.9 TD=5n FALL=LAST

                    meas tran slh TRIG v($pin) VAL=0.9 FALL=1 TARG v(sum) VAL=0.9 TD=25n RISE=LAST

                end

                let slh_ps = slh*1e12
                let shl_ps = shl*1e12

                set ds_lh = $&slh_ps
                set ds_hl = $&shl_ps

                set dc_lh = NA
                set dc_hl = NA

                if $u <> $v

                    meas tran clh TRIG v($pin) VAL=0.9 RISE=1 TARG v(cout) VAL=0.9 TD=5n RISE=LAST

                    meas tran chl TRIG v($pin) VAL=0.9 FALL=1 TARG v(cout) VAL=0.9 TD=25n FALL=LAST

                    let clh_ps = clh*1e12
                    let chl_ps = chl*1e12

                    set dc_lh = $&clh_ps
                    set dc_hl = $&chl_ps

                end

                echo $ratio $pin $u $v $ds_lh $ds_hl $dc_lh $dc_hl >> /foss/designs/FA_postlayout_v2/WL_sweep/tpd_spice_detail.txt

                setplot const

                let sum_s = sum_s+$ds_lh+$ds_hl

                let worst_s = (worst_s+$ds_lh+abs(worst_s-$ds_lh))/2

                let worst_s = (worst_s+$ds_hl+abs(worst_s-$ds_hl))/2

                if $u <> $v

                    let sum_co = sum_co+$dc_lh+$dc_hl

                    let worst_co = (worst_co+$dc_lh+abs(worst_co-$dc_lh))/2

                    let worst_co = (worst_co+$dc_hl+abs(worst_co-$dc_hl))/2

                end

            end
        end
    end

    let avg_s = sum_s/24
    let avg_co = sum_co/12
    let avg_all = (sum_s+sum_co)/36

    let worst_all = (worst_s+worst_co+abs(worst_s-worst_co))/2

    echo $ratio $&avg_s $&worst_s $&avg_co $&worst_co $&avg_all $&worst_all >> /foss/designs/FA_postlayout_v2/WL_sweep/tpd_spice.txt

end

echo --- HOAN THANH KHAO SAT DELAY ---

.endc"}
F {}
E {}
P 4 1 1950 950 {}
N 1390 -140 1450 -140 {lab=A}
N 1450 -250 1450 -140 {lab=A}
N 1450 -250 1520 -250 {lab=A}
N 1450 -140 1450 20 {lab=A}
N 1450 20 1520 20 {lab=A}
N 1800 -360 1910 -360 {lab=B}
N 1910 -410 1910 -360 {lab=B}
N 1910 -410 1990 -410 {lab=B}
N 1910 -360 1910 -300 {lab=B}
N 1910 -300 1990 -300 {lab=B}
N 2030 -470 2030 -440 {lab=VDD}
N 2030 -350 2030 -330 {lab=#net1}
N 2030 -240 2030 -230 {lab=0}
N 1800 -280 1800 -260 {lab=B}
N 1560 -280 1800 -280 {lab=B}
N 1800 -360 1800 -280 {lab=B}
N 1560 -140 1560 -10 {lab=#net2}
N 1800 50 2150 50 {lab=#net1}
N 2150 -350 2150 50 {lab=#net1}
N 2030 -350 2150 -350 {lab=#net1}
N 2030 -380 2030 -350 {lab=#net1}
N 1830 -220 1880 -220 {lab=A}
N 1880 -150 1880 -50 {lab=A}
N 1830 -50 1880 -50 {lab=A}
N 1710 -50 1770 -50 {lab=#net2}
N 1710 -140 1710 -50 {lab=#net2}
N 1710 -220 1770 -220 {lab=#net2}
N 1710 -220 1710 -140 {lab=#net2}
N 1560 -220 1560 -140 {lab=#net2}
N 1800 -10 1800 50 {lab=#net1}
N 1560 50 1800 50 {lab=#net1}
N 1390 -140 1390 140 {lab=A}
N 1390 140 1950 140 {lab=A}
N 1950 -150 1950 140 {lab=A}
N 1880 -150 1950 -150 {lab=A}
N 1880 -220 1880 -150 {lab=A}
N 1660 -140 1710 -140 {lab=#net2}
N 1560 -140 1660 -140 {lab=#net2}
N 2030 -300 2110 -300 {lab=0}
N 2110 -300 2110 -240 {lab=0}
N 2030 -240 2110 -240 {lab=0}
N 2030 -270 2030 -240 {lab=0}
N 2030 -410 2110 -410 {lab=VDD}
N 2110 -470 2110 -410 {lab=VDD}
N 2030 -470 2110 -470 {lab=VDD}
N 2030 -480 2030 -470 {lab=VDD}
N 1670 -470 2030 -470 {lab=VDD}
N 1670 -250 1670 -190 {lab=VDD}
N 1670 -190 1800 -190 {lab=VDD}
N 1800 -220 1800 -190 {lab=VDD}
N 1560 -250 1670 -250 {lab=VDD}
N 1670 -470 1670 -250 {lab=VDD}
N 2110 -240 2110 -120 {lab=0}
N 1800 -120 2110 -120 {lab=0}
N 1800 -120 1800 -50 {lab=0}
N 1580 -120 1800 -120 {lab=0}
N 1580 -120 1580 20 {lab=0}
N 1560 20 1580 20 {lab=0}
N 1660 -140 1660 190 {lab=#net2}
N 2640 300 2640 410 {lab=Cin}
N 2640 300 2710 300 {lab=Cin}
N 2640 410 2640 570 {lab=Cin}
N 2640 570 2710 570 {lab=Cin}
N 2990 190 3100 190 {lab=#net2}
N 3100 140 3100 190 {lab=#net2}
N 3100 140 3180 140 {lab=#net2}
N 3100 190 3100 250 {lab=#net2}
N 3100 250 3180 250 {lab=#net2}
N 3220 80 3220 110 {lab=VDD}
N 3220 200 3220 220 {lab=#net3}
N 3220 310 3220 320 {lab=0}
N 2990 270 2990 290 {lab=#net2}
N 2750 270 2990 270 {lab=#net2}
N 2990 190 2990 270 {lab=#net2}
N 2750 410 2750 540 {lab=Sum}
N 2990 600 3340 600 {lab=#net3}
N 3340 200 3340 600 {lab=#net3}
N 3220 200 3340 200 {lab=#net3}
N 3220 170 3220 200 {lab=#net3}
N 3020 330 3070 330 {lab=Cin}
N 3070 400 3070 500 {lab=Cin}
N 3020 500 3070 500 {lab=Cin}
N 2900 500 2960 500 {lab=Sum}
N 2900 410 2900 500 {lab=Sum}
N 2900 330 2960 330 {lab=Sum}
N 2900 330 2900 410 {lab=Sum}
N 2750 330 2750 410 {lab=Sum}
N 2990 540 2990 600 {lab=#net3}
N 2750 600 2990 600 {lab=#net3}
N 2580 410 2580 690 {lab=Cin}
N 2580 690 3140 690 {lab=Cin}
N 3140 400 3140 690 {lab=Cin}
N 3070 400 3140 400 {lab=Cin}
N 3070 330 3070 400 {lab=Cin}
N 2850 410 2900 410 {lab=Sum}
N 2750 410 2850 410 {lab=Sum}
N 2850 740 2850 790 {lab=Sum}
N 3220 250 3300 250 {lab=0}
N 3300 250 3300 310 {lab=0}
N 3220 310 3300 310 {lab=0}
N 3220 280 3220 310 {lab=0}
N 3220 140 3300 140 {lab=VDD}
N 3300 80 3300 140 {lab=VDD}
N 3220 80 3300 80 {lab=VDD}
N 3220 70 3220 80 {lab=VDD}
N 2860 80 3220 80 {lab=VDD}
N 2860 300 2860 360 {lab=VDD}
N 2860 360 2990 360 {lab=VDD}
N 2990 330 2990 360 {lab=VDD}
N 2750 300 2860 300 {lab=VDD}
N 2860 80 2860 300 {lab=VDD}
N 3300 310 3300 430 {lab=0}
N 2990 430 3300 430 {lab=0}
N 2990 430 2990 500 {lab=0}
N 2770 430 2990 430 {lab=0}
N 2770 430 2770 570 {lab=0}
N 2750 570 2770 570 {lab=0}
N 2580 410 2640 410 {lab=Cin}
N 2850 740 2910 740 {lab=Sum}
N 2850 410 2850 740 {lab=Sum}
N 2260 680 2310 680 {lab=Cin}
N 2260 760 2260 850 {lab=Cin}
N 2260 850 2310 850 {lab=Cin}
N 2370 680 2420 680 {lab=Cout}
N 2420 760 2420 850 {lab=Cout}
N 2370 850 2420 850 {lab=Cout}
N 2260 1030 2310 1030 {lab=A}
N 2260 1110 2260 1200 {lab=A}
N 2260 1200 2310 1200 {lab=A}
N 2370 1030 2420 1030 {lab=Cout}
N 2420 1120 2420 1200 {lab=Cout}
N 2370 1200 2420 1200 {lab=Cout}
N 2590 940 2670 940 {lab=Cout}
N 2590 760 2590 940 {lab=Cout}
N 2420 760 2590 760 {lab=Cout}
N 2420 680 2420 760 {lab=Cout}
N 2590 940 2590 1120 {lab=Cout}
N 2420 1120 2590 1120 {lab=Cout}
N 2420 1030 2420 1120 {lab=Cout}
N 2260 680 2260 760 {lab=Cin}
N 2260 1030 2260 1110 {lab=A}
N 2340 950 2340 990 {lab=#net4}
N 2340 890 2340 950 {lab=#net4}
N 1930 640 1930 950 {lab=#net2}
N 1930 950 2040 950 {lab=#net2}
N 1930 950 1930 1240 {lab=#net2}
N 2340 1150 2340 1200 {lab=VDD}
N 2340 810 2340 850 {lab=VDD}
N 2340 680 2340 720 {lab=0}
N 2340 1060 2340 1070 {lab=0}
N 2120 950 2120 980 {lab=#net4}
N 2040 890 2080 890 {lab=#net2}
N 2040 1010 2080 1010 {lab=#net2}
N 2040 950 2040 1010 {lab=#net2}
N 2120 950 2340 950 {lab=#net4}
N 2120 830 2120 860 {lab=VDD}
N 2040 890 2040 950 {lab=#net2}
N 2120 920 2120 950 {lab=#net4}
N 2120 890 2210 890 {lab=VDD}
N 2210 830 2210 890 {lab=VDD}
N 2120 830 2210 830 {lab=VDD}
N 2120 810 2120 830 {lab=VDD}
N 2120 1010 2220 1010 {lab=0}
N 2220 1010 2220 1060 {lab=0}
N 2120 1060 2220 1060 {lab=0}
N 2120 1040 2120 1060 {lab=0}
N 1930 640 2340 640 {lab=#net2}
N 1930 1240 2340 1240 {lab=#net2}
N 1830 760 2260 760 {lab=Cin}
N 2120 810 2340 810 {lab=VDD}
N 2340 800 2340 810 {lab=VDD}
N 2220 1060 2340 1060 {lab=0}
N 2340 1030 2340 1060 {lab=0}
N 1830 410 1830 760 {lab=Cin}
N 1660 190 2990 190 {lab=#net2}
N 1830 410 2580 410 {lab=Cin}
N 1390 140 1390 1110 {lab=A}
N 1390 1110 2260 1110 {lab=A}
N 1660 190 1660 950 {lab=#net2}
N 1660 950 1930 950 {lab=#net2}
N 2850 850 2850 1060 {lab=0}
N 2630 1060 2850 1060 {lab=0}
N 2630 1000 2630 1060 {lab=0}
N 2340 1060 2630 1060 {lab=0}
N 510 -470 510 -220 {lab=VDD}
N 510 -470 1670 -470 {lab=VDD}
N 670 -360 1800 -360 {lab=B}
N 670 -360 670 -340 {lab=B}
N 870 -140 1390 -140 {lab=A}
N 870 -140 870 -120 {lab=A}
N 990 410 1830 410 {lab=Cin}
N 990 410 990 420 {lab=Cin}
N 510 520 510 590 {lab=0}
N 990 480 990 520 {lab=0}
N 870 520 990 520 {lab=0}
N 870 -60 870 520 {lab=0}
N 510 -160 510 520 {lab=0}
N 510 520 670 520 {lab=0}
N 670 520 870 520 {lab=0}
N 670 -280 670 520 {lab=0}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 2010 -410 0 0 {name=Pmos_inv_1
W=\{wp\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 2010 -300 0 0 {name=Nmos_inv_1
W=\{wn\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 1800 -240 1 0 {name=Pmos_xor_4
W=\{wp\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 1800 -30 3 0 {name=Nmos_xor_1
W=\{wn\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 1540 -250 0 0 {name=Pmos_xor_2
W=\{wp\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 1540 20 0 0 {name=Nmos_xor_2
W=\{wn\}
L=\{lch\}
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
C {gnd.sym} 2030 -230 0 0 {name=l1 lab=0}
C {vdd.sym} 2030 -480 0 0 {name=l2 lab=VDD}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 3200 140 0 0 {name=Pmos_inv_2
W=\{wp\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 3200 250 0 0 {name=Nmos_inv_2
W=\{wn\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 2990 310 1 0 {name=Pmos_xor_3
W=\{wp\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 2990 520 3 0 {name=Nmos_xor_3
W=\{wn\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 2730 300 0 0 {name=Pmos_xor_1
W=\{wp\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 2730 570 0 0 {name=Nmos_xor_4
W=\{wn\}
L=\{lch\}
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
C {gnd.sym} 3220 320 0 0 {name=l3 lab=0}
C {vdd.sym} 3220 70 0 0 {name=l4 lab=VDD}
C {capa.sym} 2850 820 0 0 {name=C2
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {opin.sym} 2910 740 0 0 {name=p4 lab=Sum}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 2340 660 1 0 {name=Nmos_1
W=\{wn\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 2340 870 3 0 {name=Pmos_1
W=\{wp\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 2340 1010 1 0 {name= Nmos_2
W=\{wn\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 2340 1220 3 0 {name=Pmos_2
W=\{wp\}
L=\{lch\}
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
C {opin.sym} 2670 940 0 0 {name=p7 lab=Cout}
C {vdd.sym} 2340 1150 0 0 {name=l5 lab=VDD}
C {vdd.sym} 2340 800 0 0 {name=l6 lab=VDD}
C {gnd.sym} 2340 720 0 0 {name=l7 lab=0}
C {gnd.sym} 2340 1070 0 0 {name=l8 lab=0}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 2100 1010 0 0 {name=NMOS
W=\{wn\}
L=\{lch\}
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 2100 890 0 0 {name=PMOS
W=\{wp\}
L=\{lch\}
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
C {capa.sym} 2630 970 0 0 {name=C1
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 1220 -360 1 0 {name=p1 sig_type=std_logic lab=B}
C {lab_pin.sym} 1230 -140 1 0 {name=p2 sig_type=std_logic lab=A}
C {lab_pin.sym} 1230 410 1 0 {name=p3 sig_type=std_logic lab=Cin}
C {vsource.sym} 510 -190 0 0 {name=VPOWER value=1.8 savecurrent=false}
C {vsource.sym} 670 -310 0 0 {name=VB value="PULSE(\{blo\} \{bhi\} 5n 100p 100p 20n 40n)" savecurrent=false}
C {vsource.sym} 870 -90 0 0 {name=VA value="PULSE(\{alo\} \{ahi\} 5n 100p 100p 20n 40n)" savecurrent=false}
C {vsource.sym} 990 450 0 0 {name=VC value= "PULSE(\{clo\} \{chi\} 5n 100p 100p 20n 40n)" savecurrent=false}
C {gnd.sym} 510 590 0 0 {name=l9 lab=0}
C {code_shown.sym} 3430 150 0 0 {name=SIMULATION
only_toplevel=true
value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.param wp=5 wn=2 lch=0.15
.param alo=0 ahi=1.8
.param blo=0 bhi=0
.param clo=0 chi=0

.temp 27

.control

echo Ratio SUM_AVG_ps SUM_WORST_ps COUT_AVG_ps COUT_WORST_ps ALL_AVG_ps ALL_WORST_ps > /foss/designs/FA_postlayout_v2/WL_sweep/tpd_spice.txt

echo Ratio Input Fixed1 Fixed2 Sum_tPLH_ps Sum_tPHL_ps Cout_tPLH_ps Cout_tPHL_ps > /foss/designs/FA_postlayout_v2/WL_sweep/tpd_spice_detail.txt

foreach ratio 2 2.25 2.5 2.75 3

    setplot const

    let wpval = $ratio*2
    let sum_s = 0
    let sum_co = 0
    let worst_s = 0
    let worst_co = 0

    alterparam wp = $&wpval

    foreach sel 1 2 3
        foreach u 0 1.8
            foreach v 0 1.8

                if $sel = 1
                    set pin = a
                    alterparam alo = 0
                    alterparam ahi = 1.8
                    alterparam blo = $u
                    alterparam bhi = $u
                    alterparam clo = $v
                    alterparam chi = $v
                end

                if $sel = 2
                    set pin = b
                    alterparam alo = $u
                    alterparam ahi = $u
                    alterparam blo = 0
                    alterparam bhi = 1.8
                    alterparam clo = $v
                    alterparam chi = $v
                end

                if $sel = 3
                    set pin = cin
                    alterparam alo = $u
                    alterparam ahi = $u
                    alterparam blo = $v
                    alterparam bhi = $v
                    alterparam clo = 0
                    alterparam chi = 1.8
                end

                reset
                tran 5p 40n 0 5p

                if $u = $v

                    meas tran slh TRIG v($pin) VAL=0.9 RISE=1 TARG v(sum) VAL=0.9 TD=5n RISE=LAST

                    meas tran shl TRIG v($pin) VAL=0.9 FALL=1 TARG v(sum) VAL=0.9 TD=25n FALL=LAST

                else

                    meas tran shl TRIG v($pin) VAL=0.9 RISE=1 TARG v(sum) VAL=0.9 TD=5n FALL=LAST

                    meas tran slh TRIG v($pin) VAL=0.9 FALL=1 TARG v(sum) VAL=0.9 TD=25n RISE=LAST

                end

                let slh_ps = slh*1e12
                let shl_ps = shl*1e12

                set ds_lh = $&slh_ps
                set ds_hl = $&shl_ps

                set dc_lh = NA
                set dc_hl = NA

                if $u <> $v

                    meas tran clh TRIG v($pin) VAL=0.9 RISE=1 TARG v(cout) VAL=0.9 TD=5n RISE=LAST

                    meas tran chl TRIG v($pin) VAL=0.9 FALL=1 TARG v(cout) VAL=0.9 TD=25n FALL=LAST

                    let clh_ps = clh*1e12
                    let chl_ps = chl*1e12

                    set dc_lh = $&clh_ps
                    set dc_hl = $&chl_ps

                end

                echo $ratio $pin $u $v $ds_lh $ds_hl $dc_lh $dc_hl >> /foss/designs/FA_postlayout_v2/WL_sweep/tpd_spice_detail.txt

                setplot const

                let sum_s = sum_s+$ds_lh+$ds_hl

                let worst_s = (worst_s+$ds_lh+abs(worst_s-$ds_lh))/2

                let worst_s = (worst_s+$ds_hl+abs(worst_s-$ds_hl))/2

                if $u <> $v

                    let sum_co = sum_co+$dc_lh+$dc_hl

                    let worst_co = (worst_co+$dc_lh+abs(worst_co-$dc_lh))/2

                    let worst_co = (worst_co+$dc_hl+abs(worst_co-$dc_hl))/2

                end

            end
        end
    end

    let avg_s = sum_s/24
    let avg_co = sum_co/12
    let avg_all = (sum_s+sum_co)/36

    let worst_all = (worst_s+worst_co+abs(worst_s-worst_co))/2

    echo $ratio $&avg_s $&worst_s $&avg_co $&worst_co $&avg_all $&worst_all >> /foss/designs/FA_postlayout_v2/WL_sweep/tpd_spice.txt

end

echo --- HOAN THANH KHAO SAT Wp/Wn ---

.endc"}
