// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Fri Feb 27 16:17:40 2026
// Host        : richardraffanti running 64-bit Ubuntu 24.04.3 LTS
// Command     : write_verilog -force -mode funcsim -rename_top bd_929b_c_counter_binary_0_0 -prefix
//               bd_929b_c_counter_binary_0_0_ bd_929b_c_counter_binary_0_0_sim_netlist.v
// Design      : bd_929b_c_counter_binary_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcvu37p-fsvh2892-2L-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_929b_c_counter_binary_0_0,c_counter_binary_v12_0_22,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_counter_binary_v12_0_22,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module bd_929b_c_counter_binary_0_0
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
  bd_929b_c_counter_binary_0_0_c_counter_binary_v12_0_22 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2384)
`pragma protect data_block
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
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 11504)
`pragma protect data_block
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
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
