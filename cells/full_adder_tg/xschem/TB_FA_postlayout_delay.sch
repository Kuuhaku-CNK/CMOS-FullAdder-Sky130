v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.include /foss/designs/FA_postlayout_v2/Full_adder_1bit_LPE_sim.spice

XFA 0 VDD A B Abar PbarX PbarM Cin Sum Cout P Full_adder_1bit

.param alo=0 ahi=1.8
.param blo=0 bhi=0
.param clo=0 chi=0

.temp 27

.control

echo SUM_AVG_ps SUM_WORST_ps COUT_AVG_ps COUT_WORST_ps ALL_AVG_ps ALL_WORST_ps > /foss/designs/FA_postlayout_v2/tpd_postlayout.txt

echo Input Fixed1 Fixed2 Sum_tPLH_ps Sum_tPHL_ps Cout_tPLH_ps Cout_tPHL_ps > /foss/designs/FA_postlayout_v2/tpd_postlayout_detail.txt

setplot const

let sum_s = 0
let sum_co = 0
let worst_s = 0
let worst_co = 0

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

            echo $pin $u $v $ds_lh $ds_hl $dc_lh $dc_hl >> /foss/designs/FA_postlayout_v2/tpd_postlayout_detail.txt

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

echo $&avg_s $&worst_s $&avg_co $&worst_co $&avg_all $&worst_all >> /foss/designs/FA_postlayout_v2/tpd_postlayout.txt

echo --- HOAN THANH DO DELAY POST-LAYOUT ---

.endc}
F {}
E {}
N -20 -80 -20 -60 {lab=0}
N -20 -60 260 -60 {lab=0}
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
N 140 -50 140 140 {lab=0}
N 190 120 190 140 {lab=0}
N 80 120 80 140 {lab=0}
N 140 140 190 140 {lab=0}
N 80 140 140 140 {lab=0}
N 140 -60 140 -50 {lab=0}
C {vsource.sym} -20 -110 0 0 {name=VPOWER value=1.8 savecurrent=false}
C {vsource.sym} 80 -110 0 0 {name=VA value="PULSE(\{alo\} \{ahi\} 5n 100p 100p 20n 40n)" savecurrent=false}
C {vsource.sym} 180 -110 0 0 {name=VB value="PULSE(\{blo\} \{bhi\} 5n 100p 100p 20n 40n)" savecurrent=false}
C {vsource.sym} 260 -110 0 0 {name=VC value="PULSE(\{clo\} \{chi\} 5n 100p 100p 20n 40n)" savecurrent=false}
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
