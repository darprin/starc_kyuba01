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




module STARC_MODULE_3
(
	starc_port_04,
	starc_port_03,
  starc_port_06,
  starc_port_00,
  starc_port_01,
  
  starc_port_05,
  starc_port_11,
  starc_port_09,
  starc_port_07,

  starc_port_10,
  starc_port_02,
  starc_port_08
);




parameter MATRIX_SIZE_PARA = 4;
parameter BW_WEIGHT = 16;

localparam  TENSOR_PARA = BW_WEIGHT;

`include "dca_matrix_dim_util.vb"
`include "dca_matrix_dim_lpara.vb"
`include "dca_tensor_scalar_lpara.vb"
`include "dca_tensor_dim_lpara.vb"

input wire starc_port_04;
input wire starc_port_03;
input wire starc_port_06;
input wire starc_port_00;
output wire starc_port_01;

input wire starc_port_05;
input wire starc_port_11;
input wire [BW_TENSOR_ROW-1:0] starc_port_09;
output wire starc_port_07;

output wire starc_port_10;
output wire [BW_TENSOR_MATRIX-1:0] starc_port_02;
input wire starc_port_08;

wire starc_signal_14;
wire starc_signal_07;
wire starc_signal_13;
wire [BW_TENSOR_ROW-1:0] starc_signal_01;
wire starc_signal_15;

localparam  STARC_LPARA_0 = BW_TENSOR_ROW;
localparam  STARC_LPARA_1 = TENSOR_ZERO;

wire starc_signal_12;
wire [STARC_LPARA_0-1:0] starc_signal_11;
wire starc_signal_02;
wire [STARC_LPARA_0-1:0] starc_signal_10;
wire starc_signal_03;
wire starc_signal_05;
wire starc_signal_04;
wire [BW_TENSOR_MATRIX-1:0] starc_signal_08;
wire [BW_TENSOR_ROW-1:0] starc_signal_00;
wire starc_signal_09;
wire starc_signal_06;

DCA_MATRIX_LOAD2MREG
#(
  .MATRIX_SIZE_PARA(MATRIX_SIZE_PARA),
  .TENSOR_PARA(TENSOR_PARA)
)
i_starc_instance_1
(
	.clk(starc_port_04),
	.rstnn(starc_port_03),
  .clear(starc_port_06),
  .enable(starc_port_00),
  .busy(starc_signal_14),

  .load_tensor_row_wvalid(starc_signal_07),
  .load_tensor_row_wlast(starc_signal_13),
  .load_tensor_row_wdata(starc_signal_01),
  .load_tensor_row_wready(starc_signal_15),

  .mreg_move_wenable(starc_signal_12),
  .mreg_move_wdata_list1d(starc_signal_11),

  .loadreg_rready(starc_signal_09),
  .loadreg_rrequest(starc_signal_06)
);

assign starc_signal_07 = starc_port_05;
assign starc_signal_13 = starc_port_11;
assign starc_signal_01 = starc_port_09;
assign starc_port_07 = starc_signal_15;

DCA_MATRIX_REGISTER_TYPE3
#(
  .MATRIX_SIZE_PARA(MATRIX_SIZE_PARA),
  .BW_TENSOR_SCALAR(BW_TENSOR_SCALAR),
	.BW_MOVE_DATA(STARC_LPARA_0),
  .RESET_VALUE(STARC_LPARA_1)
)
i_starc_instance_0
(
  .clk(starc_port_04),
  .rstnn(starc_port_03),

  .move_wenable(starc_signal_12),
  .move_wdata_list(starc_signal_11),
	.move_renable(starc_signal_02),
	.move_rdata_list(starc_signal_10),
  
  .shift_up(starc_signal_03),
  .shift_left(starc_signal_05),
	.transpose(starc_signal_04),
  
  .all_rdata_list2d(starc_signal_08),
  .upmost_rdata_list1d(starc_signal_00)
);

assign starc_signal_02 = 0;
assign starc_signal_03 = 0;
assign starc_signal_05 = 0;
assign starc_signal_04 = 0;

assign starc_port_10 = starc_signal_09;
assign starc_port_02 = starc_signal_08;
assign starc_signal_06 = starc_port_08;

assign starc_port_01 = starc_signal_14;

endmodule
