// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Fri Feb 27 16:17:40 2026
// Host        : richardraffanti running 64-bit Ubuntu 24.04.3 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_929b_c_counter_binary_0_0_sim_netlist.v
// Design      : bd_929b_c_counter_binary_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcvu37p-fsvh2892-2L-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_929b_c_counter_binary_0_0,c_counter_binary_v12_0_22,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_counter_binary_v12_0_22,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (CLK,
    SCLR,
    THRESH0,
    Q);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_mode = "slave clk_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:thresh0_intf:l_intf:load_intf:up_intf:sinit_intf:sset_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_clk_wiz_1_0_clk_100, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 sclr_intf RST" *) (* x_interface_mode = "slave sclr_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input SCLR;
  (* x_interface_info = "xilinx.com:signal:data:1.0 thresh0_intf DATA" *) (* x_interface_mode = "master thresh0_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME thresh0_intf, LAYERED_METADATA undef" *) output THRESH0;
  (* x_interface_info = "xilinx.com:signal:data:1.0 q_intf DATA" *) (* x_interface_mode = "master q_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME q_intf, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 24} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} DATA_WIDTH 24}" *) output [23:0]Q;

  wire CLK;
  wire [23:0]Q;
  wire SCLR;
  wire THRESH0;

  (* C_AINIT_VAL = "0" *) 
  (* C_CE_OVERRIDES_SYNC = "0" *) 
  (* C_FB_LATENCY = "0" *) 
  (* C_HAS_CE = "0" *) 
  (* C_HAS_SCLR = "1" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "0" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_WIDTH = "24" *) 
  (* C_XDEVICEFAMILY = "virtexuplusHBM" *) 
  (* c_count_by = "1" *) 
  (* c_count_mode = "0" *) 
  (* c_count_to = "1100000000000000000000" *) 
  (* c_has_load = "0" *) 
  (* c_has_thresh0 = "1" *) 
  (* c_latency = "1" *) 
  (* c_load_low = "0" *) 
  (* c_restrict_count = "1" *) 
  (* c_thresh0_value = "1100000000000000000000" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_c_counter_binary_v12_0_22 U0
       (.CE(1'b1),
        .CLK(CLK),
        .L({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .LOAD(1'b0),
        .Q(Q),
        .SCLR(SCLR),
        .SINIT(1'b0),
        .SSET(1'b0),
        .THRESH0(THRESH0),
        .UP(1'b1));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
RBTstJ7XWxZjQjwGcU/JJ2RAGa5J326RJh7NxA5qgBfK8BeXJA8bc+WOsvdknG8/riv7QAgHCnpv
7p09aXC2G7icYav/fCTOhzyvJZ1HWj3IGddakdkXukJqFtmZGxR24k14s0BkSIPogeAfNyaHKePA
r2D3JzayR7arvFzOmjk=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Y7nsQqW9jRG/Ue1k55uCDPMbrsfZ0FDCdbInxNxFZ2qJhs0eVmjuSFiOrx2L8Ppd1Db4WerjLrUL
/iwyDc1UXIidgvRE/MKTHWyywfLOtUV7mBiFvKnSmjLLV1JI+wvvHfZpT1pG4dVKUQ4JjjooL8+F
CtCw2W5CaNK7GJ49445TfQInznm91k9rGaSiMBkfiqF9GF7491ShVSMjntMj9WpVpaD7px52cIFj
sE/ncmfiBaB1LClBL7mcG84IZvgyIuYO6x8rHP3ynVAhTZ6V1tQLQaoBvhLd+AMSR4lfmJfE4Wdp
DNJ9mvI4vGVFl6t0vVkac37JxdYKkcgnygEJTQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
Vd8aib4ocNr7cl0xSwF63dKh44QCVdZr3BSRdYiod7MHgBmVMG71W6L0XJAsunnj8RlqylbNzuzj
MnpBkN+GopNfpF5qqgMfv0RCnuqnpb0Odat04JqFpXqHs7MChKYMiCgwfIO3d1tXgJeYa84KjG1V
nNjxsnrBYlaAkUVii78=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ANlFU/8fd6EknBXiroECf69h9cF5DTbM3V1TQV1mxRmxWYsbe6eoUF55OsWlmj93ySuMZIDEcLOq
s2KHP7T40A9qfJf77P3L9AR62AKFt/6JujXquNDMl6Cw+lgNmvhsBpbirEZKiy1Wi8rT30Hf70pD
Y9SVh6Q9QVKaquH0ETustnEPFSJaWFMn4D39aBjMBuzxNaw5lwIOSJYxOdqrtO8ehAapdUn+gGqd
6pSgPXxyi4lk/YYp53LMJ10LiHON9fzzWGz5TQ3N56E97Fdt7OB1EZuuoFhd31YidRNfkHiFy5nf
4w4lIxGVIqjotV6EgFmhPIi6uEjbl7+qYUKzEg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ipVsCss9z/m2osfru3/H0vmygcHYzfd+o8Hf1Vkzz5dVaO0libemiiZALSdKT4ZlW9JmexafIicl
tQIBcuQGIHD6EORT/Hs5f8qV/JzKcmVLfmbp1a4DVOIw9LiHeBYn4FC2kcqugvDUNUW8OoTNkZgu
zIcasKPrreubU9tLrEhh8JnV2i3DZmzs5dh24yg16MjNncMHbIzzCLRoej1uVksKuKxVeiBbcbMy
zvnpJ0BBQiwmjhC3ch9ILVRQTUrYXM5ph034H15Gr7xaP2iviEdkouYSLjml/MLVu5dn4W6CHVT4
xU8aushvCJ7tFbhTk8Z3+eISN41ItvUteAMW8g==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
djPXjFANy4PV94UZvyALTuKASFkkNI1pN6NVy51W/G82pM+x0GE8eHMmIrvM+QEzW2TFMYB9Dg41
huQCivdNy19rhr7IQkJ8EdT26yJpp1/JQLMOxuV0ExLvzBc5+KgkcGGnQHi8OzkrJxSJ8s+aduIE
cqPETnCWwCwpg9jrMXHQfdG1lechwExg7q/FBeCc2aa3y95y2vb9NQgV/S1XyeZi0vb5x3YqTJCy
amDeqrtKyCjYbo3/uu8WudcY3tF7mVk+Q4Eyy7At1JSFNQ46szdIOgZnfdZIufGJdYSzRVjFIEnQ
Gni0uUxQpiaXucXBzTBQ+OwZpl4F5JKHKj8VZg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
WH7GziurDhUnenCg89cHfpFX8Jcxd+rWEPO/1/FCZItpiQ8gdJL3VcY/hPTS6f0nJGwGh//ljWC7
e7JYozerXnZ3/SeL2g4dDdO1PbsNpFp3vIW3Rt60muxtkcGMrQA/W45g/heHztPuq1KBOlfwqwlj
mohwFcuFV3TsYcRpFIVN8WXH6alITwAX/alkf00l0AEdabMBUPPONAXgmGglvePrQE2cti2F/iDZ
uZghRKFiJILy1zf3NAaLFoSd677m9NlDe9t3nJnPFn7upedW4dLIe6dywS2NQuX9mi8ew68urtQL
w6hOX8cGzZGP9BBsxhrUNnPSyFNy6aGKh5pv8Q==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
FVDqjRs9iZJWCTbX/pW565JM41qoQ9wn6l4s51L4T/zQsIvUAEHqYYYGnmJf81hCdQ5953xq0HUh
gatOmd3EyfPKFvHnwyCdW+QGbtigkSc2O3f44PTpzp09VRfEVhLIa/3FcMyPwD+3ZzUvMG+Mrlgc
zUuTtOYF0U7vmi29KLJfxO9Qg/7jqbxYadj3CDFpavYFVUuSERgj84+IyX4TMa9HK4V74vfrTcse
N3Cx2hGPpvvb6W/twbYkFK0aeikVT1JRA35izGFjcLMdKy+eQBVSR49wimCcDbe82riHRhodFTM9
lk7RvCbCktXU+8hjpjZWPIzByBLeqLVtdkRgl3iQb+kmmCiJGjc/ipHfQV1dcbvwoJQzj12ohrn4
9sInz+dNnCAMUK2VZuDkjhJl3iyocscyfkIKicZDeJKxBHAHoqZsi3DXVYXtbv7JthD6XHUFGSaI
0S1NxYGwGEdXpbJlkLxcDtk1gJx3k8xXtoDCBjXt5tjSRtgWV/qkyPmp

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
W/9CoopYBhSc0VJur0ZkfBasc7PqUWj5h8OyxAFdhG5S8p1/zIOPtqnzupthgCFiVZZ0mJ6mPo08
yhAbUShntZWeFNPStaIbB/9xlXn6xWhK2UUxhS3DxpZAG0Ur1jiL1ctxoPYKx46vTRYBHZSzF71Z
IN++zvuC6j27ccU3SyvPIAqC95gfw49eeGimTtEDh5m/BnVTyQ3ydd2vfZFiIp+JTfWKczg9fPdZ
bUsWHRk74SAICMg3xqzHioz2b3MIXFd5ApTUXLdBos3DXu5wCiXrmvtJbXqdZx3Xgv0KgkMmCRjp
FXi6pKifZjNO0Zu1c4IPP/dxTRxZ3i4zDrPTQg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
VmFr7ml3aTDhuAUltvySdW+AOvXGZwGrAOwSAPiLsY2Wh+hbNXyuPlrq5yQ+4h3D3gnwkOGNEzpI
05pupfvWO5lLJdKGPQykorw/xi0avCiH51IpHLJtCnSOc1qE6161TBs+UHMUL7IOrG+uxrMJ6lG3
AxXRxUBg/1PqlpVi3idXIkWY4j12WJJjVbChhv7SCjE+SSaoW/d1WQlf4s79WBmb0WL1Pw13Hqzd
eh136M++u8fBcz8//+cChjMfpBQ/TeiE1TWXM+tPgHJyl2JNV/c3yk7D+VTIbAzNLltbCULCVLYr
WFMn8JvedBVGocxoIukg9s+anFuOys0zFzxXhg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
gpRm1tF66XoNeGB3TB7tL9wN0Vpiv9KAdNjce+TzohDQBpJvwplFymIlVItkzxz3LZwolSChxnL/
YDix+hT2tSVPv1Mz0BeURiCcCfix6dCwyezkEtLLdCFXKohjTJNWqnT8rSPBUUygK4udh/Wscf7D
qs8/A6KWA98PtglmTX4UhmYi2+4fc1GYEX4CDzDFK2MzMNmOLF9L6RSPa1NcxExLyAQgMPb9hQ5J
NsBFRxyTMN6Ekbo55kenWG6b6LF2A0Iw7jMPouIeXN83ySf6fyxlL9r6VatqkC69BKAjdyj50Fvr
APvoU3mPhM5kosLIfNng2VJu118Zp1bOe4RkMg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2400)
`pragma protect data_block
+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
vEV4xGkr
`pragma protect end_protected
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
iAcC0jwWy9Z5+wl+B8MhHqxxL5TfadxgWGZ+9slm8BFFTgz/icCG22xcVWRmDuK3N9Rb/B5NiGwN
e/xgYClcjFKLFKF6obpmTy3RQlN7DScdrXr2QPScDw/WCtjYdj9MXrrsTWVQwdcVB9Y8aCZ9hPfz
DJKtmoIuwh46MnjDL78=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
U/zku1ffpc6imSyt/Wbh/wmt3ZQgYvnE2OQTi42Jd8LcGOrhT9PAdtwSQdTSCH1dxjktZRV+QtvX
8A4bc4cWoFA/p1DWMlh6rWbKmGKWlYaZWym65dURxZuhDRjCpUhGkTx09hzOAo4rS/y5qBVT0XM+
chpLC4mb8yrj9h9eIo0+QwmXPTyVq9UwMd8Uw7pzoUr1HZEoR73gGH3BCtAKbRQcU0RH03UzLnf7
qNxZVR3943pSRYhj4ZU3ACas36w9K8itP5nYl7hsMlDumjQrrXyzDC9maknE3klhemcvOpkd59zw
cw/o4zuOPBecIZRMu2V7hDGgqHe4jLQHnlbpig==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
SWFvi0bYUA0VvwnOjVGnOuCVpr45WDSNZC6FHRlU2Pb6y7bUQB4QXLRpCrMe9fVqN/aig/5T/xu2
qyygh05r+nkKin8SM+PyK9x7oVaFGtQe2XZ1Yt1pHtev9TRVuDTX344eBL1SzvU6VlmiM8y3i/yc
mO7Wkl5Zkq7T+cTNuCk=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
E1brfDHDtCUmBjWNysgUzttlnzXf+4/bkYl5Jm5ar5ZmwHNiefxalW+NIno0w0UgPyY1g8FwagIf
OTUvGsmmvU5SQUnE3xfIjHV4X6MRb4wDHxQQrWW/PzC1ilb+efMt8vNanP7YSsnW44o3L4LbnoWR
toWSG2PdT8djxmp2lAIwLAZM7HPSNbv1AjNlZQiS/ogXl9pXdCKzCc6lrk8daEjoFGCInCVSSamq
/NvzxtTj2Lxi99fW/ZYnu6qbM7mn9RzAo1s/4ePEOMn77xYEdG2q93oL6WjdmK3ArXFoo0uq09VE
ZCpBgpDg+/NYnz+k/MeL8pl0avq3E1SX/7OFbQ==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QUq9iWMx9C09gSO7bXme3TQAT+KpWBDIgwuc5mquAxoXBxbjrXkAOyUlFPDvAR8zUigyn48IFmVM
R1ZXi89FZ/93iIMKDEzJsMwNO20nnmtgBhV7wdmZYED778+HpTDaOd48EEZFa13zrADED27mGYPQ
K7yigaVTlUFFr4LOdtvf4os7kjEmAl5h6/eTZYs9d6+ec/BJcAsfvRMqmY/fiPN1UszYmMy14wg/
/QG4nKULNjCxDHD18hFkLHixX0kiaC/KXUJZHxCJG+wNP1g7zwbL73MklY+QgJuzeT1jUBOr7Lz8
Q3+dk4nPKP6Z6uRU3TSVCW4kzGF/wAlkyhcJgw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
KR91xvxUjHsIQTi6U9bSVmI7HXoSYi4F+/eG3Fx9n+MbrXO3Z0W5QX2Jsh503RAANZJ3jzcoQz8v
kZ6cc7DolfEItw3LQPZ7IllnHRl/mM9pdjaXUMmHXpm9SRepU+5DDmaVSlGI6ctxxuU5Z1QorU7S
JQf5p8ub+IfjMCa/cS4+xo76OOvbW0ddoLtGS43DYJq5tCXsiZFNF540pTZeqwuLkTjn13yPIxxn
zR9EpMicO506i84arUwjcV1ox750MgDJCa01vAFg33ZXr88tziMxFid5Fe6qO6xbAir+13+6CUO1
7IRSgtROityJcgEFBV/fVaax+NCLv6TZxtwyJw==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
E3dWRjbWg0PDvbIA3yDMBfgzFLFLB4qRDkWJ7V0l/03Ki/NR4OKM2fTjDrLuZFI12IXFFTF+I+Zv
Zw4B8GGzhipssnWs5DSTGjkWe12/kifre/tY812o1q1FXFv9RrBmBYZrBqcPz1kbbhmfYE7Y1Taq
e8yz1FRCjMagQBkCD1zMWjdWBH+3x+RUrjp7OQOuSbwgl1v7UiTl9vdSrzm/aSIbwTT2tmgEABi5
Sdn47hIlyOQ1A9x6RdTw98rq2pQSKIgxj45/IRkT+sn6zkRRQH9UlZESNYNsi6j5mGxWFPwV/b6V
3e6wLofc4TTgJvHClOH1UDi0WlkTLmu8E7cGPg==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
ptQEntk2x7+Sf12mvNf1M4bwjBbWFpn2H2nhu45YXH4flC5Odk/MFv8wE0eXI73i/5lE2adRAawy
9Qx94hmQl4+g+9lEgLxvBJk34bePr/0WoUQY9p8Xd/vuOwjJXfzcy2LWwtadlxVGrGFSxkRuL9GW
EAzu92F+K4kagkji1XFzF/3VvOtewrkHF9xStIVAcIm8WClqFGPLQJhjrPvYZdCKP89sNwZLJWSU
yVG3Ajs58ZDGHX9wUsWpEtbQ49GfOuFJnzuBj3jE5fgTi8NGWmrmfhnWu/9wd7sbTLNIC1Ucdfln
Y/AFxtyWCOTrMD5SSRB7EhdyyjbTJMQ1EJWBKgv8TqELPQm2W97zh85j7IYkMZu27T62r/qyucC6
tKcQo8CcNVak9JL9ExK9WwccDSrCCVDnHP/F4qTbIWZgTQEHsUEjU77n0rgUEAbj/yzQjYkSGBZ2
BAi/4CaLcePuTIpZaSs7aWaGyxSa5YpUQdtnrd3t4vZaG1PagLLtpgaz

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
hYEN7fufkwYhPajcK3XG6QEkCkax//hsK8UridEWhrru5vrLFKuh9saq486oIXVtuNSBATbtQWM0
//V1rspp1F1YO8fClxg2LQ4dOh1lC2dgWcAiagLUrL5gsKw0OKIyRn+jArLBMH5/LgeDMCN/X+zQ
kN+B3g6bDkotuK75mvLjgn5SkfuHUAfXPWkydI2lQtJW/waiIe5O6jNsm+mx0Rv7590wXcWy96fs
1bYIQFY/osRx0LYzTB7I+YNu6UzDCPEZyEY/bUvUoNAB0BE3ZVwAZW4wjCuTffptQ01KOSVJbIZ1
HNvUm2nr5OtDbCukrf9WO53B+POoCLRu+1rFwA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
nZRDmSuplPRp+nSH093UkX36t0J50lUM89z5TQhEEeyDrgGSNUCTzgIkUg5nORT3IBT6dlmV4cth
DlemVZEoQqRZvClVJ2V68X8gY7QrordhXb8iEFuy0Z8qrSDn44Osc3QhXFfxMeic6g4Pcs+4mC7a
rk8djdWqEuagMnFE4atFEuNn2kRUcr7D32RqXvgGRpdYE1Z0QROp57Byikd8ubR2fBLSj5DTE3Qh
cz1tVqKY549SXyIICxJ1aofHpkHa0wnbdmQplykNKvCtbAefEhQcDIufbMjn2rk2aMopzH5lP4wq
hx53Ry5/WinyZ6nSamAYTAXby87gUUB5mV8w/w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
N3P1AaatxnvHBvBt79NHHEwck4dlI5+VqsiRplzpymTzSe3l4Q4xxXzWQJHzu8zEEzAVdXBh6rPs
CMT4OBE6wxotpmQ5g5xzKhE89KG1egIZhpqDuwILmEGJakXONjKMwoOqRNEnD4HIapHmUD16DW+8
LcRX/B0ItP1MBZw5Q4DLI8SQoXo7hCZB8moOl2SoUK8u0kbtrL2/nUaeHPZG8lKHjDK2jWE7y91v
95iaAwaOvg7JTpOt5Kqy5isEWWe+nfi8HI+H3nOtIJk7nxacWYeZpVT+f7IEPTEq2NlkmdQtuRKi
/6+lYWvg4nxrOY0b+AsBI43zlbp5PW/ZWAzKSw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 11648)
`pragma protect data_block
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
7NUQiYiEmKXXi3gwsk9oV1qQFrs=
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
