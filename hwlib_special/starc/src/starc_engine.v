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
`include "ervp_endian.vh"
`include "starc_memorymap_offset.vh"

`include "dca_matrix_info.vh"
`include "dca_module_memorymap_offset.vh"



module STARC_ENGINE
(
  clk,
  rstnn,

  control_rmx_core_config,
  control_rmx_core_status,
  control_rmx_clear_request,
  control_rmx_clear_finish,
  control_rmx_log_fifo_wready,
  control_rmx_log_fifo_wrequest,
  control_rmx_log_fifo_wdata,
  control_rmx_inst_fifo_rready,
  control_rmx_inst_fifo_rdata,
  control_rmx_inst_fifo_rrequest,
  control_rmx_operation_finish,
  control_rmx_input_fifo_rready,
  control_rmx_input_fifo_rdata,
  control_rmx_input_fifo_rrequest,
  control_rmx_output_fifo_wready,
  control_rmx_output_fifo_wrequest,
  control_rmx_output_fifo_wdata,

  lsu0_sinst_wvalid,
  lsu0_sinst_wdata,
  lsu0_sinst_wready,
  lsu0_sinst_decode_finish,
  lsu0_sinst_execute_finish,
  lsu0_sinst_busy,
  lsu0_scache_flush,
  lsu0_sload_tensor_row_wvalid,
  lsu0_sload_tensor_row_wlast,
  lsu0_sload_tensor_row_wdata,
  lsu0_sload_tensor_row_wready,
  lsu0_sstore_tensor_row_rvalid,
  lsu0_sstore_tensor_row_rlast,
  lsu0_sstore_tensor_row_rready,
  lsu0_sstore_tensor_row_rdata,

  lsu1_sinst_wvalid,
  lsu1_sinst_wdata,
  lsu1_sinst_wready,
  lsu1_sinst_decode_finish,
  lsu1_sinst_execute_finish,
  lsu1_sinst_busy,
  lsu1_scache_flush,
  lsu1_sload_tensor_row_wvalid,
  lsu1_sload_tensor_row_wlast,
  lsu1_sload_tensor_row_wdata,
  lsu1_sload_tensor_row_wready,
  lsu1_sstore_tensor_row_rvalid,
  lsu1_sstore_tensor_row_rlast,
  lsu1_sstore_tensor_row_rready,
  lsu1_sstore_tensor_row_rdata,

  lsu2_sinst_wvalid,
  lsu2_sinst_wdata,
  lsu2_sinst_wready,
  lsu2_sinst_decode_finish,
  lsu2_sinst_execute_finish,
  lsu2_sinst_busy,
  lsu2_scache_flush,
  lsu2_sload_tensor_row_wvalid,
  lsu2_sload_tensor_row_wlast,
  lsu2_sload_tensor_row_wdata,
  lsu2_sload_tensor_row_wready,
  lsu2_sstore_tensor_row_rvalid,
  lsu2_sstore_tensor_row_rlast,
  lsu2_sstore_tensor_row_rready,
  lsu2_sstore_tensor_row_rdata
);



parameter BW_ADDR = 32;
parameter SPIKEIN_BW_DATA = 32;
parameter WEIGHT_BW_DATA = 32;
parameter SPIKEOUT_BW_DATA = 32;

parameter CORE_INPUT_SIZE = 32;
parameter CORE_OUTPUT_SIZE = CORE_INPUT_SIZE;
parameter BW_WEIGHT = 8;
parameter CAPACITANCE = 2048;
parameter BW_CAP_COUNTER = 16;

localparam  STARC_LPARA_4 = 1;
localparam  STARC_LPARA_5 = `BW_STARC_STATUS;
localparam  STARC_LPARA_0 = `BW_STARC_LOG;
localparam  STARC_LPARA_3 = `BW_STARC_INST;
localparam  STARC_LPARA_1 = CORE_INPUT_SIZE*32;
localparam  STARC_LPARA_2 = 32;

`include "dca_matrix_dim_util.vb"
`include "dca_matrix_lsu_inst_lpara.vb"
`include "starc_lsu_lpara.vb"

input wire clk;
input wire rstnn;

input wire [(STARC_LPARA_4)-1:0] control_rmx_core_config;
output wire [(STARC_LPARA_5)-1:0] control_rmx_core_status;
input wire control_rmx_clear_request;
output wire control_rmx_clear_finish;
input wire control_rmx_log_fifo_wready;
output wire control_rmx_log_fifo_wrequest;
output wire [(STARC_LPARA_0)-1:0] control_rmx_log_fifo_wdata;
input wire control_rmx_inst_fifo_rready;
input wire [(STARC_LPARA_3)-1:0] control_rmx_inst_fifo_rdata;
output wire control_rmx_inst_fifo_rrequest;
output wire control_rmx_operation_finish;
input wire control_rmx_input_fifo_rready;
input wire [(STARC_LPARA_1)-1:0] control_rmx_input_fifo_rdata;
output wire control_rmx_input_fifo_rrequest;
input wire control_rmx_output_fifo_wready;
output wire control_rmx_output_fifo_wrequest;
output wire [(STARC_LPARA_2)-1:0] control_rmx_output_fifo_wdata;

output wire lsu0_sinst_wvalid;
output wire [BW_LSU_INST-1:0] lsu0_sinst_wdata;
input wire lsu0_sinst_wready;
input wire lsu0_sinst_decode_finish;
input wire lsu0_sinst_execute_finish;
input wire lsu0_sinst_busy;
output wire lsu0_scache_flush;
input wire lsu0_sload_tensor_row_wvalid;
input wire lsu0_sload_tensor_row_wlast;
input wire [I_LSU0_BW_TENSOR_ROW-1:0] lsu0_sload_tensor_row_wdata;
output wire lsu0_sload_tensor_row_wready;
input wire lsu0_sstore_tensor_row_rvalid;
input wire lsu0_sstore_tensor_row_rlast;
output wire lsu0_sstore_tensor_row_rready;
output wire [I_LSU0_BW_TENSOR_ROW-1:0] lsu0_sstore_tensor_row_rdata;

output wire lsu1_sinst_wvalid;
output wire [BW_LSU_INST-1:0] lsu1_sinst_wdata;
input wire lsu1_sinst_wready;
input wire lsu1_sinst_decode_finish;
input wire lsu1_sinst_execute_finish;
input wire lsu1_sinst_busy;
output wire lsu1_scache_flush;
input wire lsu1_sload_tensor_row_wvalid;
input wire lsu1_sload_tensor_row_wlast;
input wire [I_LSU1_BW_TENSOR_ROW-1:0] lsu1_sload_tensor_row_wdata;
output wire lsu1_sload_tensor_row_wready;
input wire lsu1_sstore_tensor_row_rvalid;
input wire lsu1_sstore_tensor_row_rlast;
output wire lsu1_sstore_tensor_row_rready;
output wire [I_LSU1_BW_TENSOR_ROW-1:0] lsu1_sstore_tensor_row_rdata;

output wire lsu2_sinst_wvalid;
output wire [BW_LSU_INST-1:0] lsu2_sinst_wdata;
input wire lsu2_sinst_wready;
input wire lsu2_sinst_decode_finish;
input wire lsu2_sinst_execute_finish;
input wire lsu2_sinst_busy;
output wire lsu2_scache_flush;
input wire lsu2_sload_tensor_row_wvalid;
input wire lsu2_sload_tensor_row_wlast;
input wire [I_LSU2_BW_TENSOR_ROW-1:0] lsu2_sload_tensor_row_wdata;
output wire lsu2_sload_tensor_row_wready;
input wire lsu2_sstore_tensor_row_rvalid;
input wire lsu2_sstore_tensor_row_rlast;
output wire lsu2_sstore_tensor_row_rready;
output wire [I_LSU2_BW_TENSOR_ROW-1:0] lsu2_sstore_tensor_row_rdata;

wire starc_signal_6;
wire [STARC_LPARA_3-1:0] starc_signal_0;
wire starc_signal_4;
wire starc_signal_1;
wire [STARC_LPARA_1-1:0] starc_signal_3;
wire starc_signal_8;
wire starc_signal_7;
wire [STARC_LPARA_0-1:0] starc_signal_2;
wire [STARC_LPARA_5-1:0] starc_signal_5;

assign control_rmx_core_status = starc_signal_5;
assign control_rmx_clear_finish = 0;
assign starc_signal_8 = control_rmx_log_fifo_wready;
assign control_rmx_log_fifo_wrequest = starc_signal_7;
assign control_rmx_log_fifo_wdata = starc_signal_2;
assign starc_signal_6 = control_rmx_inst_fifo_rready & control_rmx_input_fifo_rready;
assign starc_signal_0 = control_rmx_inst_fifo_rdata;
assign control_rmx_inst_fifo_rrequest = starc_signal_4;
assign control_rmx_operation_finish = starc_signal_1;
assign starc_signal_3 = control_rmx_input_fifo_rdata;
assign control_rmx_input_fifo_rrequest = starc_signal_1;
assign control_rmx_output_fifo_wrequest = 0;
assign control_rmx_output_fifo_wdata = 0;

STARC_MODULE_1
#(
  .CORE_INPUT_SIZE(CORE_INPUT_SIZE),
  .CORE_OUTPUT_SIZE(CORE_OUTPUT_SIZE),
  .BW_WEIGHT(BW_WEIGHT),
  .STARC_GPARA_0(CAPACITANCE),
  .STARC_GPARA_1(BW_CAP_COUNTER)
)
i_starc_instance_0
(
  .starc_port_33(clk),
  .starc_port_24(rstnn),
  .starc_port_27(1'b 0),
  .starc_port_29(1'b 1),
  .starc_port_15(),

  .starc_port_04(starc_signal_6),
  .starc_port_40(starc_signal_0),
  .starc_port_07(starc_signal_4),
  .starc_port_21(starc_signal_1),
  .starc_port_34(starc_signal_3),
  .starc_port_37(starc_signal_8),
  .starc_port_12(starc_signal_7),
  .starc_port_14(starc_signal_2),
  .starc_port_00(starc_signal_5),

  .starc_port_20(lsu0_sinst_busy),
  .starc_port_17(lsu0_sinst_wvalid),
  .starc_port_19(lsu0_sinst_wdata),
  .starc_port_43(lsu0_sinst_wready),
  .starc_port_32(lsu0_sinst_decode_finish),
  .starc_port_38(lsu0_sinst_execute_finish),
  .starc_port_09(lsu0_sload_tensor_row_wvalid),
  .starc_port_11(lsu0_sload_tensor_row_wlast),
  .starc_port_22(lsu0_sload_tensor_row_wdata),
  .starc_port_28(lsu0_sload_tensor_row_wready),

  .starc_port_23(lsu1_sinst_busy),
  .starc_port_10(lsu1_sinst_wvalid),
  .starc_port_42(lsu1_sinst_wdata),
  .starc_port_25(lsu1_sinst_wready),
  .starc_port_41(lsu1_sinst_decode_finish),
  .starc_port_08(lsu1_sinst_execute_finish),
  .starc_port_05(lsu1_sload_tensor_row_wvalid),
  .starc_port_16(lsu1_sload_tensor_row_wlast),
  .starc_port_13(lsu1_sload_tensor_row_wdata),
  .starc_port_39(lsu1_sload_tensor_row_wready),

  .starc_port_02(lsu2_sinst_busy),
  .starc_port_18(lsu2_sinst_wvalid),
  .starc_port_36(lsu2_sinst_wdata),
  .starc_port_03(lsu2_sinst_wready),
  .starc_port_30(lsu2_sinst_decode_finish),
  .starc_port_35(lsu2_sinst_execute_finish),
  .starc_port_06(lsu2_sstore_tensor_row_rvalid),
  .starc_port_01(lsu2_sstore_tensor_row_rlast),
  .starc_port_31(lsu2_sstore_tensor_row_rready),
  .starc_port_26(lsu2_sstore_tensor_row_rdata)
);

assign lsu0_sstore_tensor_row_rready = 0;
assign lsu0_sstore_tensor_row_rdata = 0;

assign lsu1_sstore_tensor_row_rready = 0;
assign lsu1_sstore_tensor_row_rdata = 0;

assign lsu2_sload_tensor_row_wready = 0;

assign lsu0_scache_flush = starc_signal_1;
assign lsu1_scache_flush = starc_signal_1;
assign lsu2_scache_flush = starc_signal_1;

endmodule
