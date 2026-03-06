// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Fri Feb 27 16:17:37 2026
// Host        : richardraffanti running 64-bit Ubuntu 24.04.3 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_929b_c_shift_ram_0_0_sim_netlist.v
// Design      : bd_929b_c_shift_ram_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcvu37p-fsvh2892-2L-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_929b_c_shift_ram_0_0,c_shift_ram_v12_0_20,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_shift_ram_v12_0_20,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_c_shift_ram_v12_0_20 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2128)
`pragma protect data_block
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
wblbleJu+Z640TUP/OY3pXC0dQ==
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 4112)
`pragma protect data_block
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
3+KTjcsm9SE=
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 720)
`pragma protect data_block
DxKPJn9EEjgmboT6kfZ3GQ46XkQJecCkpjMjfx2yZ7MbUJeHSyV+54T8kEuYiLq6bNMMByUdOdB5
L2IZTJch763eTbi6jRU4YS6iRBTSRRd5fYLbZtjCiDaq8BxBEsodN/C28rihuvWFxB0i9tPr6LMr
Dl/jdTrp59UXrYVtuFyCNQcuCWB9/nL7bk8pt6I+dKb3vjocprC24W2ZnRgnQs0pDwj9fCIOqTTJ
Wtq+Q6FDGzfBy8DrL0B/AebSLqWWu7m4UkX3QUyD9sN9CKDYdYdgXx5P9ZxttGZ4LUaTdANWbgIz
FNoQFhDDFUHjsWyFbt29PeCSyvQP3VVgiFVyrDJjwKH24Ign37JtXO59pC3f5FHOMr5jsvclTieK
QuQj3eBbl2lxW+reRAAYf9LvqQsFp1h7Wy325bqCQkWiCeSS51RafSFFF0U0oeLB0Y0HsNP+O9zD
NbOM10tUCYO6bgf0PWwggh3Ry06DgXJw8k7NGNPcuCWqgXDMiFJM9LsVac4ss4xvPOMX7nG0zo9y
Gb7GWWd6duQfEpigyG85FOxkaJYoR94JGC5aNAMjm4eqxmbuErFiNMZm7TFd7blF8jQdcqmx9Qli
Z7WOiN8POyB/jBy1cwLr8Z6j4x4btAvfXFJrhRqqMQS1EnAuF8ByT5u/OwodN0NzoN6wZU3qa5Kg
ZWG/KvfLH2ZdGeht25BC5Q8JYBCeAjg/2ahKv0oYmooQbw4uipGLoEN6rH4JOQGOZTUP6ac33lmd
NwIYJTiFDJVHsNfH4enka+pK6WWpSAqdsQ+WrV3ng68QILj7ipf1oqFevkzVoFczd28hTeOHx/Bb
Xzu3vhzj8FAGT/wIqQ6wQIz8OojPQ0Y/rjKX3vMmLzfQaUEgtB9VhOBKSV9EdCcxjfK0ATCUFkm3
zb+kOoGVXwt0wZzp21JblJeHW4l+ncyk2S9Y+aKi5BP9+rio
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
