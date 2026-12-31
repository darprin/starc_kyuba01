// ****************************************************************************
// ****************************************************************************
// Copyright SoC Design Research Group, All rights reservxd.
// Electronics and Telecommunications Research Institute (ETRI)
// 
// THESE DOCUMENTS CONTAIN CONFIDENTIAL INFORMATION AND KNOWLEDGE
// WHICH IS THE PROPERTY OF ETRI. NO PART OF THIS PUBLICATION IS
// TO BE USED FOR ANY OTHER PURPOSE, AND THESE ARE NOT TO BE
// REPRODUCED, COPIED, DISCLOSED, TRANSMITTED, STORED IN A RETRIEVAL
// SYSTEM OR TRANSLATED INTO ANY OTHER HUMAN OR COMPUTER LANGUAGE,
// IN ANY FORM, BY ANY MEANS, IN WHOLE OR IN PART, WITHOUT THE
// COMPLETE PRIOR WRITTEN PERMISSION OF ETRI.
// ****************************************************************************
// 2026-10-29
// Kyuseung Han (han@etri.re.kr)
// ****************************************************************************
// ****************************************************************************

`include "ervp_global.vh"

`include "dca_matrix_info.vh"
`include "dca_module_memorymap_offset.vh"
`include "starc_memorymap_offset.vh"





module STARC_MODULE_1
(
	starc_port_33,
	starc_port_24,
  starc_port_27,
  starc_port_29,
  starc_port_15,

  starc_port_04,
  starc_port_40,
  starc_port_07,
  starc_port_21,
  starc_port_34,
  starc_port_37,
  starc_port_12,
  starc_port_14,
  starc_port_00,

  starc_port_20,
  starc_port_17,
  starc_port_19,
  starc_port_43,
  starc_port_32,
  starc_port_38,
  starc_port_09,
  starc_port_11,
  starc_port_22,
  starc_port_28,

  starc_port_23,
  starc_port_10,
  starc_port_42,
  starc_port_25,
  starc_port_41,
  starc_port_08,
  starc_port_05,
  starc_port_16,
  starc_port_13,
  starc_port_39,

  starc_port_02,
  starc_port_18,
  starc_port_36,
  starc_port_03,
  starc_port_30,
  starc_port_35,
  starc_port_06,
  starc_port_01,
  starc_port_31,
  starc_port_26
);





parameter CORE_INPUT_SIZE = 32;
parameter CORE_OUTPUT_SIZE = 32;
parameter BW_WEIGHT = 8;
parameter STARC_GPARA_0 = 2048;
parameter STARC_GPARA_1 = 8;

input wire starc_port_33;
input wire starc_port_24;
input wire starc_port_27;
input wire starc_port_29;
output wire starc_port_15;

localparam  STARC_LPARA_2 = 1;
localparam  STARC_LPARA_0 = `BW_STARC_STATUS;
localparam  STARC_LPARA_5 = `BW_STARC_INST;
localparam  STARC_LPARA_4 = CORE_INPUT_SIZE*32;
localparam  STARC_LPARA_3 = `BW_STARC_LOG;

input wire starc_port_04;
input wire [STARC_LPARA_5-1:0] starc_port_40;
output wire starc_port_07;
output wire starc_port_21;
input wire [STARC_LPARA_4-1:0] starc_port_34;
input wire starc_port_37;
output wire starc_port_12;
output wire [STARC_LPARA_3-1:0] starc_port_14;
output wire [STARC_LPARA_0-1:0] starc_port_00;

`include "dca_matrix_dim_util.vb"
`include "dca_matrix_lsu_inst_lpara.vb"
`include "starc_lsu_lpara.vb"

input wire starc_port_20;
output wire starc_port_17;
output wire [BW_LSU_INST-1:0] starc_port_19;
input wire starc_port_43;
input wire starc_port_32;
input wire starc_port_38;

input wire starc_port_09;
input wire starc_port_11;
input wire [I_LSU0_BW_TENSOR_ROW-1:0] starc_port_22;
output wire starc_port_28;

input wire starc_port_23;
output wire starc_port_10;
output wire [BW_LSU_INST-1:0] starc_port_42;
input wire starc_port_25;
input wire starc_port_41;
input wire starc_port_08;

input wire starc_port_05;
input wire starc_port_16;
input wire [I_LSU1_BW_TENSOR_ROW-1:0] starc_port_13;
output wire starc_port_39;

input wire starc_port_02;
output wire starc_port_18;
output wire [BW_LSU_INST-1:0] starc_port_36;
input wire starc_port_03;
input wire starc_port_30;
input wire starc_port_35;

input wire starc_port_06;
input wire starc_port_01;
output wire starc_port_31;
output wire [I_LSU2_BW_TENSOR_ROW-1:0] starc_port_26;

genvar i;

`include "starc_blocked_step_lpara.vb"

localparam  STARC_LPARA_1 = BW_BLOCKED_STEP_INST;
localparam  STARC_LPARA_6 = 4;

wire starc_signal_17;
wire starc_signal_23;
wire [STARC_LPARA_1-1:0] starc_signal_02;
wire starc_signal_16;
wire starc_signal_20;
wire [STARC_LPARA_1-1:0] starc_signal_05;

wire starc_signal_07;
wire starc_signal_24;
wire [BW_LSU_INST-1:0] starc_signal_22;
wire starc_signal_12;
wire starc_signal_09;
wire [BW_LSU_INST-1:0] starc_signal_06;
wire starc_signal_18;
wire starc_signal_00;
wire [BW_LSU_INST-1:0] starc_signal_15;

wire starc_signal_25;
wire [BW_THRESHOLD_LIST-1:0] starc_signal_10;
wire starc_signal_01;
wire [BW_SPIKEIN_LIST-1:0] starc_signal_19;
wire starc_signal_03;
wire starc_signal_08;
wire [BW_WEIGHT_MATRIX-1:0] starc_signal_11;
wire starc_signal_21;
wire starc_signal_13;
wire [BW_SPIKEOUT_LIST-1:0] starc_signal_04;
wire starc_signal_14;

ERVP_FIFO
#(
  .BW_DATA(STARC_LPARA_1),
  .DEPTH(STARC_LPARA_6)
)
i_starc_instance_3
(
	.clk(starc_port_33),
  .rstnn(starc_port_24),
	.enable(starc_port_29),
  .clear(starc_port_27),
	.wready(starc_signal_17),
	.wfull(),
	.wrequest(starc_signal_23),
	.wdata(starc_signal_02),
	.wnum(),
	.rready(starc_signal_16),
	.rempty(),
	.rrequest(starc_signal_20),
	.rdata(starc_signal_05),
	.rnum()
);

STARC_MODULE_4
#(
  .CORE_INPUT_SIZE(CORE_INPUT_SIZE),
  .CORE_OUTPUT_SIZE(CORE_OUTPUT_SIZE),
  .BW_WEIGHT(BW_WEIGHT)
)
i_starc_instance_0
(
	.starc_port_10(starc_port_33),
	.starc_port_11(starc_port_24),
  .starc_port_18(starc_port_27),
  .starc_port_15(starc_port_29),
  .starc_port_12(),

  .starc_port_02(starc_port_04),
  .starc_port_04(starc_port_40),
  .starc_port_08(starc_port_07),

  .starc_port_20(lsu_load_release),

  .starc_port_09(starc_signal_17),
  .starc_port_01(starc_signal_23),
  .starc_port_14(starc_signal_02),
  .starc_port_00(starc_signal_07),
  .starc_port_06(starc_signal_24),
  .starc_port_17(starc_signal_22),
  .starc_port_19(starc_signal_12),
  .starc_port_07(starc_signal_09),
  .starc_port_05(starc_signal_06),
  .starc_port_03(starc_signal_18),
  .starc_port_16(starc_signal_00),
  .starc_port_13(starc_signal_15)
);

assign starc_port_17 = starc_signal_24;
assign starc_port_19 = starc_signal_22;
assign starc_signal_07 = starc_port_43;

assign starc_port_10 = starc_signal_09;
assign starc_port_42 = starc_signal_06;
assign starc_signal_12 = starc_port_25;

assign starc_port_18 = starc_signal_00;
assign starc_port_36 = starc_signal_15;
assign starc_signal_18 = starc_port_03;

STARC_MODULE_3
#(
  .MATRIX_SIZE_PARA(I_LSU1_MATRIX_SIZE_PARA),
  .BW_WEIGHT(BW_WEIGHT)
)
i_starc_instance_2
(
	.starc_port_04(starc_port_33),
	.starc_port_03(starc_port_24),
  .starc_port_06(starc_port_27),
  .starc_port_00(starc_port_29),
  .starc_port_01(),

  .starc_port_05(starc_port_05),
  .starc_port_11(starc_port_16),
  .starc_port_09(starc_port_13),
  .starc_port_07(starc_port_39),

  .starc_port_10(starc_signal_08),
  .starc_port_02(starc_signal_11),
  .starc_port_08(starc_signal_21)
);

STARC_MODULE_2
#(
  .CORE_INPUT_SIZE(CORE_INPUT_SIZE),
  .CORE_OUTPUT_SIZE(CORE_OUTPUT_SIZE),
  .BW_WEIGHT(BW_WEIGHT),
  .STARC_GPARA_0(STARC_GPARA_0),
  .STARC_GPARA_1(STARC_GPARA_1)
)
i_starc_instance_1
(
	.starc_port_10(starc_port_33),
	.starc_port_04(starc_port_24),
  .starc_port_12(starc_port_27),
  .starc_port_13(starc_port_29),
  .starc_port_06(starc_signal_25),

  .starc_port_08(starc_signal_16),
  .starc_port_17(starc_signal_05),
  .starc_port_18(starc_signal_20),

  .starc_port_16(starc_signal_10),
  .starc_port_20(starc_signal_01),
  .starc_port_11(starc_signal_19),
  .starc_port_01(starc_signal_03),
  .starc_port_02(starc_signal_08),
  .starc_port_09(starc_signal_11),
  .starc_port_15(starc_signal_21),
  .starc_port_03(starc_signal_13),
  .starc_port_14(starc_signal_04),
  .starc_port_07(starc_signal_14),

  .starc_port_05(lsu_load_release),
  .starc_port_00(starc_port_35),
  .starc_port_19(starc_port_21)
);

generate
for(i=0; i<CORE_INPUT_SIZE; i=i+1)
begin : gen_threshold_list
  assign starc_signal_10[BW_WEIGHT*(i+1)-1-:BW_WEIGHT] = starc_port_34[32*(i+1)-1-:32];
end
endgenerate

assign starc_signal_01 = starc_port_09;
assign starc_signal_19 = starc_port_22;
assign starc_port_28 = starc_signal_03;

assign starc_port_31 = starc_signal_13;
assign starc_port_26 = starc_signal_04;
assign starc_signal_14 = starc_port_06;

assign starc_port_15 = starc_port_04 | starc_signal_25 | starc_port_02;
assign starc_port_12 = 0;
assign starc_port_14 = 0;
assign starc_port_00 = 0;

endmodule
