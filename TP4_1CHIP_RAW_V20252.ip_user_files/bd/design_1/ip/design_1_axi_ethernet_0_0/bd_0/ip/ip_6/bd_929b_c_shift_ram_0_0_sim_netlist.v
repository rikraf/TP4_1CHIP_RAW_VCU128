// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Fri Feb 27 16:17:37 2026
// Host        : richardraffanti running 64-bit Ubuntu 24.04.3 LTS
// Command     : write_verilog -force -mode funcsim -rename_top bd_929b_c_shift_ram_0_0 -prefix
//               bd_929b_c_shift_ram_0_0_ bd_929b_c_shift_ram_0_0_sim_netlist.v
// Design      : bd_929b_c_shift_ram_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcvu37p-fsvh2892-2L-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_929b_c_shift_ram_0_0,c_shift_ram_v12_0_20,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_shift_ram_v12_0_20,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module bd_929b_c_shift_ram_0_0
   (D,
    CLK,
    CE,
    SCLR,
    Q);
  (* x_interface_info = "xilinx.com:signal:data:1.0 d_intf DATA" *) (* x_interface_mode = "slave d_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME d_intf, LAYERED_METADATA undef" *) input [0:0]D;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_mode = "slave clk_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:sinit_intf:sset_intf:d_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_clk_wiz_1_0_clk_100, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_mode = "slave ce_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 sclr_intf RST" *) (* x_interface_mode = "slave sclr_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input SCLR;
  (* x_interface_info = "xilinx.com:signal:data:1.0 q_intf DATA" *) (* x_interface_mode = "master q_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME q_intf, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency data_bitwidth format long minimum {} maximum {}} value 1} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0}}} DATA_WIDTH 1}" *) output [0:0]Q;

  wire CE;
  wire CLK;
  wire [0:0]D;
  wire [0:0]Q;
  wire SCLR;

  (* C_AINIT_VAL = "0" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_SCLR = "1" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_SYNC_ENABLE = "0" *) 
  (* C_SYNC_PRIORITY = "1" *) 
  (* C_WIDTH = "1" *) 
  (* c_addr_width = "4" *) 
  (* c_default_data = "0" *) 
  (* c_depth = "1" *) 
  (* c_elaboration_dir = "./" *) 
  (* c_has_a = "0" *) 
  (* c_mem_init_file = "no_coe_file_loaded" *) 
  (* c_opt_goal = "0" *) 
  (* c_parser_type = "0" *) 
  (* c_read_mif = "0" *) 
  (* c_reg_last_bit = "1" *) 
  (* c_shift_type = "0" *) 
  (* c_verbosity = "0" *) 
  (* c_xdevicefamily = "virtexuplusHBM" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  bd_929b_c_shift_ram_0_0_c_shift_ram_v12_0_20 U0
       (.A({1'b0,1'b0,1'b0,1'b0}),
        .CE(CE),
        .CLK(CLK),
        .D(D),
        .Q(Q),
        .SCLR(SCLR),
        .SINIT(1'b0),
        .SSET(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
CLe4hIBuPoGhpVl7WcpdPrkOqRB4Jx17xO25OhKMzcudPtO7fyzQcLT1Hwfd0j30ICv/93MrjmYk
VkhpZR9EpEAjIIkPAj6Uz1DaF5W+ZmnNsekRAyk+3Lm7DCkEdldRunmAMklLXDYSE0BHPyNZb6/O
1fVccxPwFw6jSpxzyJ8=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ACw/whBd4sJPjEXsPWy+A9hsrulOjhl03yGnO0wIJb/8lOFB6tmCM94OcdNwiMaV6kg8YzX1Zq7/
NE2RxoRW0a7WAr7xvZPy265UGSafgRDCpO1KBNNkYutsmHT7D2OLTvT4FaHp5hZFRk+z43Ve8ygQ
YJTKyx5ivjb/80JLBvE8hnVCpYkZN6VnhMHuf1XLNa0oxWLQ2z+ODAbTE0KVd6D6DWycqrbcGtw9
RfO96KL4+hS2NraPUOWRVGCJvHh+C9oFURQ8sSL1vIHuy9U+A+C/triRYJ4Yl8X5mPDgDSLb9GaP
flIuoeMAprVt1E/Bi7vgnF6kuuRtRrRwCbGG1A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
WhGTCsy16/t+nTOk+CGv7tpQem4v8f0JcfhtmHJKBQmUKRgMWECn1vAxv7cTlF5fBXBuNPE5ekvE
eE5xvFBz6Hn8xUu09f8xFM1K5WhbovRkMP3+0G0ookHnjX6DsYKCCqav35emaqOkBS5JhVj2EBPk
XLtGUbRCypldy9j1hdo=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
HTqbg+eKkopQi5dj/L+szqmPwRpBkCcaMjACO+UpXthtee/no4xSMcGn8abIY3SPv4TzrnuqqXPm
0AF2N3wLbDTLOGfRyerYPQtOSICnY0YK1FpPbRpt8J37qRX06v29OCgAKQCRzqcyktN979XHA61i
y9kXKs0ecYFb/aEJn+r/Ms4/zkik5QDSibn9rXgrCIaAq3oV/qy4/eOC1I7HxFJ7pQLvD6TaOwrX
4JOp3lWwPc+YVayAWfwfSM8th7MZKBhpSD1StLeBRJc4CJ5oDLwaMgHEFCXxx3pyxq8QdKSuHOu3
Wi8mjTwcR+O/8mCaI/EQL04GZntygGZa6NRnQQ==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
o91QaUL83RhelLkEm4+751/SyYIekusmli7rQ/VnKAUITjkJaEGeiMiekUqrom206GlehlLCRUuJ
Qk6ai4cQrpKj2AErAd0Y5kUpeM5RS+aWpFjtOYrSHMdr4rMfgbsw35qJ6v9hjgJLVLLd2hyabIYi
/IO+Syqy221cIW0MUUpzoOJ9CjxdiirdkOfTk4p5NvXD0hVLjTWo5izC8MmrhTohoXTCLeDPBtni
h9yjKz34xbfDJ73edDWDKZuzkcksNcD8JDufI8TXjti6zIBBimw59rFhS2J51ljYPnYfZPiVePJ5
N7uOtLgm5YB9EYVkYBImzlegfvfeWKMlMPTN2Q==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lJKy9Zjha63A0h02ApuEz30etxi10kyaT0MM37kT8C079RoQxr/jzSdPRVB6DZEoEoxq3B3ZtFpY
YjPONLB3n6tCjDMSDQ3C1I1mBthQK6OvvTRuHUxb1l9/aLvQKKbftHNrYBApn8VpMjP6CLucAxZp
+odccI1IV35j33TcUjek8yCrtxEmdzWv0t5wOEQA4WTFVG1fU6/a+jfGVGHnhJhasL7Jl0YilFPM
HWd3rJlyr2xUSar0v6pd0AVRt6yFuPoCpA/gavX0kZRv+AugezxEfo89yWvJY2XTRZkZi3hMrZuv
vLK4usOzcbsPeMWzlO01N6DMHirnppE7yicsAA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qZguQpkzQaubvif4ozJshLhSpVr4NjQRAvIToSXk4wKAhLoTGGfhff6h7uytylGeHmy/9jn719Sv
HAjAigAvx8FgkAdQ9HshMaw6B/CLhf7qqwtfgiEb8k4WEUmEBTliot58LPV7jCEMD1VBzZWYR4K/
F/3P7X3moGjkrFh9KcmMY5GwF7k9LuqZmEI6DK0O8ZCX0hTQnQ2olSPRWHDbVMSNk21ob6q2E7m5
xpDVITSJEGo0sugVShTUXPzIS2aLKbIkU7M7Hafar7cSxwCvM01LmXbK2kk/TJ1BnxjpTLKgqxru
qHGOZsfM5HZn/M3rQKeaLTsgoxJg0TzUyDcG2Q==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
hKe8IASictRpxK+UNDyBjdExv+cunUPc6ZpI+7czTzAehV4HfB+YDHOd05j6V2WSrIfjaa5Yc1RS
G3r38XeIaYh1ZL1ZSXdIVLclvWkAD0ZTUVklwYY6ca20tDHHAciXUrro3jg9kGe8H2Gojjw+VQZC
vGGdV4/DF3pjMdpz4nyJJWNfnYLPmx19+G3AsjJsk77LkeQJ3ac7KA942yZdeDmv4Gv409a95Tsb
ybgnN5fxmPfJ1KacG4k/Zu07i7vPA7/85FRrgptHJL0ytlZgmOydqGwz345i+KR6+tR6P3ZfO0s6
zos96acnjsr2RnP6pIJ30EKJj+IMY98YqW+6wBHZ1tOwA0LCIHrVhIyGe0B5IXV4RAxNY/K/8cZ4
j/W2apPE52Pk/hvYFtfyEVf1mS/lGq/t2LznNsZMt82q93Jb8hxwC6Zd8lrmm2hfqYfOAmlZmf6O
EfYHOP1GurKAmfr07eaBzMSZGJa/fC0AncpmpYD7OL9jcP2lP5UBi+qa

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
HO+y/HjEaXV9is2kIeddm5ja325WYl9z3UGUIfNECIbhm1CsOvhNxo06AGFh3AtmMj1fkyl7FpO4
5p6qJPGuMnf7KaoL2lbPdT1FmXinUUneD7TyneDl5s/cvecL9iNEtBuembSpR8uFQlqW3j5MnIU0
UISBysTQ8EGO9RDHkRKXJVBUPunFpCoxViEHDwuLeOfZnsSUNCm1TQkVN6lCJVpqMXGrell2v+/D
+BJWT6gUeDiXDTY/zYKkdaf1QckERhcVJjNORVmQDjxTeDa6GJ1AmksSzrK2M3vTp9axAcWS5ak3
FP7Oo1kxa1CXdzBltgltp8wxugADWHbPbfb6Kw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2080)
`pragma protect data_block
Y2EWVapmQ/delsPeafLRckjzP8cuntqdgvSk2MRwdsfRHZHzPLuwFj+HRRj+iMTyfsUuGuqx3tCR
1wLQ7TkCdpLezHQCBmip6APJItuZ+fftXHUtCx5o7accwzAf7H3QusM6+KQoe98Tmj7NQ4CBiEIH
9sh2zbQ/b96kjqjyip9ZN2AtSHKOrlRFTgNCH0CAEhA9l37Hzdidr02dRaU6FIatdYC1sFYSJq80
fza7wnFmyUJ/OQdDSiAHWZp/QlvbKoU23Ko4O0WyLzLPRwcEWvXEFu20gu3GfKfJMtBogsbRsWJM
ypPucwCn6oYCXqji4c3A82O97ofybkuegAP7AoANQ/H7zua5W9ARM0mNmpS3hP5w/l/JC3PgZGT+
WV1DeGcX+0rXf9ynepHliOSx10QjB7Z5vqMk8CbjLozXwpomrb2g+gNvQXPmqR4DMflioKPiLBMt
whlySSHUjzifWzjigWl7t7XakaWk8/+pJtzLFz+XldFlHT7/9FGrSq+6z5MnDVQUOdKKi75t7wl0
iDY9MWADtcN4vGqP1c5YeQwJvzisiQidPGo7fHJzi2DE2xB/T+gkXpoQE1qnMLAva7qIUuy5WTfC
x8gucuWxOzMNLvsZ9s7MbIVXFQENhpWRKBuUMn87iFPyyL7RKluFnmaPBZdsG/SwpftkEdN4hP8/
VDZP4fGAielqv3x+BH0n/ab8y2LnemzVakP6iD6r7U5J10ikn2IeaPyk7SZfXG98jVktzjmzA95h
lsDf/MDSbig8DAvy4tFSU/gMlvzzng4v+BvbsOUUS0cgiNjUB/ERFtWUMBHMqA/MbC2wlNlSrT8V
RNwDURsxV0Q70kUXMK9Vhzv0Z6+mALq4RAoDcLJK9yRvGLngkiVeQnelsog66T2hahoovQhpzyzr
CIK14vF0l7RR6UCEcf1P1YjNxVssf3+hty1jo+X/pgdVuTfoJEZN7+wd34XxSYgW4Xa+UxIX37MX
gRG6yqrjAKyJNowa+u2M/EC6dsS0wlPiGTy+eS99V7uxZa6JRakyuwwWe+rcfHeZ1K9USvvnjjts
MtJdu+emlr0u+iXl6ryt9W2wgljEaeIy13z8XSZVRkDR4b47kNmvzxP7hOPCmF27GQNnmOBl/oZD
2nRNz6n+dirQ0udGkEvxTu2y80IodJmEoGDbUdSKu7ZtnIJyUq0j2HrnjpMFFn8KwiNOnlosCyuA
+xDXxoKAd1e+CcmLn64i9/jbsmELX6a8C4lgBEBhRVkukHN8XK4zfc2uhaVRvcncuiGPjnCpqYoc
xQYfQjg761ZHWw06b0sJeP0yGmLEcPLUYJhXorRmQ7c4bzmwPRZglg1cvhyu2RIVx82i+fNx6//K
GX2SPep7wYoOctLVM66dxSqje3HVskwAan7IelqM55tZLCUDrx5dG+DX7VqUHKdUG4GrH73oLsZT
UC96VHjH887MJdBCTp06WBCbu67ia/vJRgavmRm7KsDQe59iTLCv8OcSovWMijHUHhLkysM5MQUH
CdUdNIbsFJuuTCSfsfUxio/hpauS1oMxP0xwwM1oJ9R/Wmipr9XDxmXZxrxE1HELiG+vMMl3Saoe
dYTxBmJjvnhm++wuiQ0aWG7Mw8WW2duQWzTEoWljhpR9lY8rjwrg3A0+MZg9jbbxu+uhNNOMQMOK
BC2xIzzGhcZbd1FiqaqHdsDUH8Y+RPtXqhVqNNXOEs1nv5Tu7Q5vFCWi/d/uh0L1C/1HQq11KFvg
yOaGsTlaXTohV/ITuG+fBiDBEhnFMFqaPHHwDSqL0LHkYnT2ni0leugVDD1kVCPHvWPbiP5o8y+T
BNsIUGESg9htCC14rmNpstdiDNNeSPOTFWED55gXsrr0ItnmCkm+//4iic222wELNMBSOeXsJmKl
nYIS1wu2pFLLWhEaewnDiHrpITewxQBop1BbKdo4wI3tJKMqsRB3Sldgy+XfiaBhwqIBEnDkZR70
qyDS+8NfC3X6fyAzYEwJOHRtreKUPwEqDttPrebJRD3oalWfA971ncDq8tgd9iFLCX9WSfm981PQ
EO60Ze2VHxAc2/ozPu1k/p2rOGStzZ0PLiDzLmeBTB/HxUjKYJV2m1L3xAV7AlbtoGbpdOXRRPTC
mKZCYCI2RPHU8h/p0ZaSI+QTzLDhbqBu1iyweSHzMBI+eSs7k9Qyk0WNEHFBQL3IpKadGF5sf73T
yyzwB781t47Z8hUNdTgmakgWXen0nPL2oRztLqkqHrjacr01X6jirkW+dFzyMjw9K1OXNBv7CQ1w
4aweP4gQPFBDQ9GOAakqvww2bCMIJ2Ez+1srVTF5QrZpMLhiy3I3/KAxEWgYxTZNOZuCTmJrjLfr
ZAecr6i7yZTvRv/+UDGQ0Abn0JBvowWpqUsS0HIUqoxLmk4l57tOsQW0SMaFbrQl6X5j486zS1pF
x13DsZI7ujfTMCGUyjDWxkxT+g0zFgzpKTy20RAv8S4bET/Chyx4YUlI0llZpw9EzMEMs8pug7te
TgiBCm+9UgOWzalpTvftF6Ih0O+E3x18IbmJGuTemOsGL/RGHlifN0OGgRREvpCgAApdWw0llDt8
ACLoC/C8jbJbOjYtCyoHFERvNXBeztrQ30oU05homduotjzSzGPTvL/3gMX9MrL2bRNPufePKLVc
FiBJk+6yHMKg45TLmWlvQNdTm3LlwS/bgG48oW6mCfi3xdBD5LkSHrFftrIXalTpcX+syHs5XPF5
keq0YNcsYXc74m71nlmiggU1KMoaRuaxl3/6DA==
`pragma protect end_protected
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
CLe4hIBuPoGhpVl7WcpdPrkOqRB4Jx17xO25OhKMzcudPtO7fyzQcLT1Hwfd0j30ICv/93MrjmYk
VkhpZR9EpEAjIIkPAj6Uz1DaF5W+ZmnNsekRAyk+3Lm7DCkEdldRunmAMklLXDYSE0BHPyNZb6/O
1fVccxPwFw6jSpxzyJ8=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ACw/whBd4sJPjEXsPWy+A9hsrulOjhl03yGnO0wIJb/8lOFB6tmCM94OcdNwiMaV6kg8YzX1Zq7/
NE2RxoRW0a7WAr7xvZPy265UGSafgRDCpO1KBNNkYutsmHT7D2OLTvT4FaHp5hZFRk+z43Ve8ygQ
YJTKyx5ivjb/80JLBvE8hnVCpYkZN6VnhMHuf1XLNa0oxWLQ2z+ODAbTE0KVd6D6DWycqrbcGtw9
RfO96KL4+hS2NraPUOWRVGCJvHh+C9oFURQ8sSL1vIHuy9U+A+C/triRYJ4Yl8X5mPDgDSLb9GaP
flIuoeMAprVt1E/Bi7vgnF6kuuRtRrRwCbGG1A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
WhGTCsy16/t+nTOk+CGv7tpQem4v8f0JcfhtmHJKBQmUKRgMWECn1vAxv7cTlF5fBXBuNPE5ekvE
eE5xvFBz6Hn8xUu09f8xFM1K5WhbovRkMP3+0G0ookHnjX6DsYKCCqav35emaqOkBS5JhVj2EBPk
XLtGUbRCypldy9j1hdo=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
HTqbg+eKkopQi5dj/L+szqmPwRpBkCcaMjACO+UpXthtee/no4xSMcGn8abIY3SPv4TzrnuqqXPm
0AF2N3wLbDTLOGfRyerYPQtOSICnY0YK1FpPbRpt8J37qRX06v29OCgAKQCRzqcyktN979XHA61i
y9kXKs0ecYFb/aEJn+r/Ms4/zkik5QDSibn9rXgrCIaAq3oV/qy4/eOC1I7HxFJ7pQLvD6TaOwrX
4JOp3lWwPc+YVayAWfwfSM8th7MZKBhpSD1StLeBRJc4CJ5oDLwaMgHEFCXxx3pyxq8QdKSuHOu3
Wi8mjTwcR+O/8mCaI/EQL04GZntygGZa6NRnQQ==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
o91QaUL83RhelLkEm4+751/SyYIekusmli7rQ/VnKAUITjkJaEGeiMiekUqrom206GlehlLCRUuJ
Qk6ai4cQrpKj2AErAd0Y5kUpeM5RS+aWpFjtOYrSHMdr4rMfgbsw35qJ6v9hjgJLVLLd2hyabIYi
/IO+Syqy221cIW0MUUpzoOJ9CjxdiirdkOfTk4p5NvXD0hVLjTWo5izC8MmrhTohoXTCLeDPBtni
h9yjKz34xbfDJ73edDWDKZuzkcksNcD8JDufI8TXjti6zIBBimw59rFhS2J51ljYPnYfZPiVePJ5
N7uOtLgm5YB9EYVkYBImzlegfvfeWKMlMPTN2Q==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lJKy9Zjha63A0h02ApuEz30etxi10kyaT0MM37kT8C079RoQxr/jzSdPRVB6DZEoEoxq3B3ZtFpY
YjPONLB3n6tCjDMSDQ3C1I1mBthQK6OvvTRuHUxb1l9/aLvQKKbftHNrYBApn8VpMjP6CLucAxZp
+odccI1IV35j33TcUjek8yCrtxEmdzWv0t5wOEQA4WTFVG1fU6/a+jfGVGHnhJhasL7Jl0YilFPM
HWd3rJlyr2xUSar0v6pd0AVRt6yFuPoCpA/gavX0kZRv+AugezxEfo89yWvJY2XTRZkZi3hMrZuv
vLK4usOzcbsPeMWzlO01N6DMHirnppE7yicsAA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qZguQpkzQaubvif4ozJshLhSpVr4NjQRAvIToSXk4wKAhLoTGGfhff6h7uytylGeHmy/9jn719Sv
HAjAigAvx8FgkAdQ9HshMaw6B/CLhf7qqwtfgiEb8k4WEUmEBTliot58LPV7jCEMD1VBzZWYR4K/
F/3P7X3moGjkrFh9KcmMY5GwF7k9LuqZmEI6DK0O8ZCX0hTQnQ2olSPRWHDbVMSNk21ob6q2E7m5
xpDVITSJEGo0sugVShTUXPzIS2aLKbIkU7M7Hafar7cSxwCvM01LmXbK2kk/TJ1BnxjpTLKgqxru
qHGOZsfM5HZn/M3rQKeaLTsgoxJg0TzUyDcG2Q==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
hKe8IASictRpxK+UNDyBjdExv+cunUPc6ZpI+7czTzAehV4HfB+YDHOd05j6V2WSrIfjaa5Yc1RS
G3r38XeIaYh1ZL1ZSXdIVLclvWkAD0ZTUVklwYY6ca20tDHHAciXUrro3jg9kGe8H2Gojjw+VQZC
vGGdV4/DF3pjMdpz4nyJJWNfnYLPmx19+G3AsjJsk77LkeQJ3ac7KA942yZdeDmv4Gv409a95Tsb
ybgnN5fxmPfJ1KacG4k/Zu07i7vPA7/85FRrgptHJL0ytlZgmOydqGwz345i+KR6+tR6P3ZfO0s6
zos96acnjsr2RnP6pIJ30EKJj+IMY98YqW+6wBHZ1tOwA0LCIHrVhIyGe0B5IXV4RAxNY/K/8cZ4
j/W2apPE52Pk/hvYFtfyEVf1mS/lGq/t2LznNsZMt82q93Jb8hxwC6Zd8lrmm2hfqYfOAmlZmf6O
EfYHOP1GurKAmfr07eaBzMSZGJa/fC0AncpmpYD7OL9jcP2lP5UBi+qa

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
HO+y/HjEaXV9is2kIeddm5ja325WYl9z3UGUIfNECIbhm1CsOvhNxo06AGFh3AtmMj1fkyl7FpO4
5p6qJPGuMnf7KaoL2lbPdT1FmXinUUneD7TyneDl5s/cvecL9iNEtBuembSpR8uFQlqW3j5MnIU0
UISBysTQ8EGO9RDHkRKXJVBUPunFpCoxViEHDwuLeOfZnsSUNCm1TQkVN6lCJVpqMXGrell2v+/D
+BJWT6gUeDiXDTY/zYKkdaf1QckERhcVJjNORVmQDjxTeDa6GJ1AmksSzrK2M3vTp9axAcWS5ak3
FP7Oo1kxa1CXdzBltgltp8wxugADWHbPbfb6Kw==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
HmcVLR26e7h0jDAlJ/misJU/FDpaaTMFat659RExWRZdvyUJTgBOYRSuwOftxFmNlHKAiQmujqqM
NqvFTNwR1Cv6Lt/guXuIQZbOEtD8pNT0dY/ufXOHfpJ6uVKSODkYZ73jlp4b/QJuf5jOpI1u+i/r
YqwoNV15+qpDO5/cP8F15rlrqQYmON5GX0sYkxIqKlCKJegKY4nSdWdDxp6x30ELn+Dc+fVkrmUq
a+BZnd3FTlQC3kDAMA+bX/DX5ZWYdec4rQvuEQIgyWqWhOwZt5IgUNln8SOr2/UD4dSeDuMINHHx
kpB4Mu67ZFgV6pB3Lj+01I/14nGXXOjWjnxP3g==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
suH6sYt6sI5lDjJI97godwQQ0FYXXQSoUsu0PhdcudSg0deiGsDTB6hMTHLJ+dXPaStbe2iOc4fR
5Xk5Btx62CN3a0Hl+SZA9jaDP1SdhSgsOyKb917jQ9goVf1wg13alqkhYUxz++vWwuY3ATGJ05Oc
/vVfRWtE1jCX+yoa/yZYExECYiXTiRxWi/XmGUn+q7Qf44OmbKiFb0xSC03XbVfOhuwQYGbG4BfD
0ZkTtW+RnxiQg+LOhXBTtyPHRr6taUlZqDD+YWbHI3MQjHtqhw6PmwccTknwHvuBVZfhnL3L/OMU
lAlZaxD5ZEt2FjxjZFrk3GZVfTyVKvTaqWcsmA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 4048)
`pragma protect data_block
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
8g==
`pragma protect end_protected
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
kHy+Y47DINMZBhGNJbO0iBu5fVXE7Bat9jgQLXk3ApvDPiebCpuM+E5t4isjIrxk2pED5TFqGGjD
mw0Zl0QfJTPovzyVpseGM40QVknZr+EDIrYMj7MVpgkj2ATuN1iy+Nvz6YtW2/re2ZVUKd6KZ9d8
ZtkYbqnhbmtJvfKBuWs=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
oLBB7WjlXxTNC/15uVtlqQWkjFXnw2HhPVZvddpi3xRaQMsDccDqLfppjYQKjAIcwmx7UL8nX9jY
IuK3hz1RJf4dbfla93PDLCBX0aBk1An/KOdlF5Y2TESp6lKREaIJfFXCI97OHpK8TjQwYuZoQV99
GsFHmrMDivoRCnKLjoigNPr7kEh5GqRxEv0UVBK8WHXxTGiQ1CyZlbP20JQAlu+UoIyMH8ApnVoz
DVwsg03AShhecQZUG5iRxEWHDVHs5fb3KKizCDD3/EfafrHbHtMnAqPgH2nN1s+BFXtP7TF5/hFD
qU1Ymhv29UtMA60XTB8yHMh1NgXgIXuHufwL5w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
GEDYfV71I6d6lkWSPwWnwRMFU08ya6DZkuVnXtOutPMhJChntd1/vc9kECfYi2KBvIBB0KY9mK0F
VVb7ncucTInd+CA0EOHy4byn8cmzcH5ZZ51CtQ7HTAaQB3qezzk7OVsf32GI4pmISA9nMv9Ei1/N
Op2zFMirBwUmtO4zOXE=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
J2XHxL/aNfHVxeXSGgWDhegnTdxNShyVq/iRBtxw3hm6pL7DKSyIHRbUPprtmrPtX2nXp7yTakn4
BCxiPJBw+X46vD4bsAXhGnCruqz3KEdSiN4+FDm7mJv/I4sWq5OTTfqlwQUek+Anzt6HVF6ckXBb
y5MccqJ5DVzQqWOzY2wwG5+TlfQNx2e2JM2deG7oLmYp3DELNQ3RryYN7nuBCCnWwHc4KWsc1906
UzkhU7SsF8ytKjcYN6AMxPy4bVVCvUiWR5YFpfw5l2kiBh49qYby9jxAoxBMwFYMC+ccRsEQ03lu
UnQcBduhh6L/VMKwKw2qCM0TCvJIkVGHPHR/kQ==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
fS9WCZa9K50yTZTU6ExyBapRGcZ0+zmberI1FYlt/fgkAL7pNM2/Go4tFAaupyQPgNn22v1mgjJV
CPKy62gJu1efpHSSdAwUcDPojjg0YkFXp3DDReKmcBNxpzbRGtVTTm3IZMDr4EHOUe3Pb6CAGNJR
cxo5je2OB9ZUaCESQRtOrpc2zfvgYffOqApZFokARfrSLkRUC2IzACR2WgKQWmzUqVvOm9XmZTDj
H5i/etuHde70aAvE6YUXgdGXnFJ9FR6gXZNdzlVhVyMBiNZwuSATaqZsVrgubBVUpP1gxrNpwGkV
GDFWHKcVdIUHe7BMy9IM1ng0XMymvhkVELF9sQ==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ml7FaGUhDI/BqFBOFzOS6wgTc7xx7F6mWr1x5/CWragDKjkxHDbnJVKM/Ydf+IB8pSXvXZklVaaQ
q3kxNA17gYDRWk0FmI9tWH1fiRNGiBXnKQeYpM4HfEbT8NB1//lJha92YwoKmWh6Y3RWx8JhIsCi
+4X1I54kJ4D1xB6KFvJ4D7xycdimb/o66RhypZ+WMbYahY0/xydPHW3mk0zh6mZ83yM8L9Xjdkjw
bWtG1WslwgKBzlBrfiHcncf9zMmfvnveJVr+Wv/kBYvy5NGpgqdBdiawQtfUbHJwzBdFK3wxNG2E
xmHQ5xv7aQ2Nyw8nNkxkT3m4vU2C7TZ6qRyjjw==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ELO0ctDLZ0o98clSrqFoG1nFfVGMDJ3FREqOInAEP7ODoIivkTOcRLPCHmSCxeiAf7B+QgXjJuuM
faX6xG5bccwKm9a1pAchSX/uUHgdUeHJH44Zn9Jg/JAyEnq1vpmj2oL0Lq62HcqcBfAhAtbBs8zy
QAVQOl3nJXmk0xYVtXsUEVed9dGAdJum3ysmH7s+YgmKrTgSDPOba4CHeu3h5QcqsTya2jV96rE4
+o1LyVig1eweAr5FlV8aexfmhQgkqeR7uPVfMuYq//zp59F6b9AaRLxJ1fO2iM6NiIj7BXr4wPRO
64PoDvI9VzJkyQbbwBqs8gF6eFpQyW9mHrw4pA==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
cPihq6JpepZTejaIN4Cird0q6KMxN96pxR9FpKYeg77sMgppvqi2iMYVMGL4QqW4xYjHhFWOX4rv
IcfbuSEQOaeIEA208PxDDa1RrQyIuFjq56SwtmTZK9c3jNBQYqnHSki2OQ1DXTLL3VUtIyi7kVHO
AlekEP8VaWmKQ0s5ywnst0V+b2iNwQMnin0oFY+z51vVg+olzOxEUJlxFWO7QTtdIZS7PuTvSv2O
p4WLhDmEheW7uPlh4H3VzvQJPqPTEqDArPU9t3nSIpdxBq/ZNx5QDqSPD0gbFIQCdmsKjJwKXAd7
jvlB25+m2TdkZMAIbYyoBJzKF4Wm11Ahde2iMp1E6f5A+bzSZN89umBbvS525wGBpzFKJRyHYK/R
IbuMOP0NVM4mM2csrfERqG2lyTkxs0p5RaUmguXT1XzhSIk0On8TtbcxkmQOgaaNImM0+WEqo0vs
YAwh+bb7iNwtJdtYXjYn50wyodKtl2I3s4B8pQY0EsYsaISHiC5y6P4R

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
m3x5WuABRT/NmnZ2viwwkr3V40yMnUOKtg3OI3r9/YQ2HTRCvD1ljzo0Wv9JF3DUSG1QgzT98R3c
tg0essbW899h1QMI/ytrpWA3AFGmKKUjHm6wP8MFp9hPjb8niaVAagToGm8M+GJ/IriyvIIH/HQf
59wnTZsXfG+YoX8UoH0ypVGELCGHEbVHj5QA8scWWDSxt80Wql6+brc90u6QtjoX0seTGtx3VM6K
7J5amowIujwCVkTO5jEhVWcBAtO44GJdkBzoAcVokIXoJp367RP3sN0NIyXCNe1g7gUI5oMeTNX8
s5diylN/nTYboy5B4LStwAHIWtMExnjNY/hFnw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
TfOoUYxi/XxlfrXW2akpmf1EH4g8XYaU6GynvHek7xPy8RiV4aGIQ773tGHMP65O3RYycKUlYXg1
Fa6/SN0yKIYNEKhYBJmbFHbMU4SpIxnaZWTZa9mBF62WaybG3U6dlRlh2Gfkuidp/zLYfAynknof
Ngj0UTBnzoWW3JLbT3XT0eYY5/pnJJq/m08boxB3bC+F44Q8XvOR1Hi1tpKOF3jm54pQ28KXvjK+
SZWdX84vYwetgrpQBbxEUIfmy4nISyWwSwtMIRIcWgJMUY0R11HDkKc68vUcIxiO9s343ArSdXjQ
tyyEkkeeLuytSyMNC7TG95B18++RFYqo7YIM7g==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
gelvD9OuDLeuKDiEVGVyMb6/8XPutjmyrxdteHV3WsIUSh54NoD2y/q2HQkLEGlRnp4Gqw4DoKN7
pjf9IdBLYZHDR8ZEE+wORlm8apGgDlupWV+qNlgrco4rnUXT0AXX8dJpPxkRZUpZRE0IzoHgWAyc
+Cp/MBX+UQJZSf8+QSZ7xA4ZoON0HofM1Cy6Yjt8nrZD0Bn/J2YutQiu4B+liv/48wr+DWB8puBN
8YPrIGY67jvbXPyWMclsTHeXpRIFVffd/xBKmLCyb5M6xvLsoyXxCcWBu2ZfCuzRF5mJdN5jabiv
j42PmKBoWi6SNs3QQp0KWw01Ost4beeWb1T0NA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 704)
`pragma protect data_block
TyU627gVZwm1g7iPlJzHf309bVxkf76Tdh2KafNJOITKLJX6+DDavLEV/tzNUbWi8ouKoZf4zfky
Iv8ELvfMV6xwdC2/bWnOFR8vVIDz/UJpWAQ2QxWRfh8E9DrtTdhaJdYzT51bchjnVRlqkM+MFEZO
0p07FJQIdSMsULk5inDTmWDZqX3Cp74ibUVU7Re0vVsOePwituiFaBBgB+hS8OUS0BtqxahlF9qr
XYv52kz15CFEVZR15Y0+0l61T5IPnhx+ho2qQAQvYsKnuySf0TPDYyTcw03Fz+IXOvk0qyqd9MuJ
qp5+y41HCAeb4E+3zTM8H8WvyoUYyXoaGbX6aQG6MmFPlUVD3pexG/3AM2dtvR4UMK2+aUchml5x
9vpGkcp6I8VA7gh1gB3N4l+0vp2zrU5yLmaUzGp/hyb03D7jaWuB6luYIGXo3DTNhzu3Fi00KS2G
ecDZNw1eCc9rJ1cPyHhsdGLeJvmHyEmNGJsoysWFOO3qv8vZaAfkUAP8bciRiHRxxW0MzZVOpotT
PQvNOLwA6z8MfeK3dE8YkxDA3ba7cLltPwMMopVIYwop6ZmXawPXFKv2sGZ8cN6HP0+74drg4gpS
8ISiJCXDRNOKSv2do3AghZIKhtd+WKX+em3q5mixDFbMievm3Qr9DOsOe6WdwsgGKbPmY2aJr0BU
kZppp0agiPCTFKcjwcb5gxcSk9/Pf82k5LDPTUFNVczPZqPG0pl7yAwGBDECQUPi6Uj6c7HhmBeG
/jnblhX5t3uYYU4Yomid0QnMyWs6SIMrTiRbJkdaNDL9X9fhy8E7+RGqfF1yT/M1kn2tquPeR9WV
8CLepsh+GbaPiJMA8qz1harSKMv4/E3lhfn6zfaszrf+jLYfDIgPRKTxXqF5QsgCE83cAAPJsyqE
BHiBhPMz8iuP8Kz2++8Q/OveDp4=
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
