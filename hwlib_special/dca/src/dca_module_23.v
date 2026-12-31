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
// 2026-12-21
// Kyuseung Han (han@etri.re.kr)
// ****************************************************************************
// ****************************************************************************

`include "ervp_global.vh"
`include "ervp_axi_define.vh"
`include "dca_matrix_info.vh"
`include "dca_module_memorymap_offset.vh"




module DCA_MODULE_23
(
  dca_port_07,
  dca_port_19,
  dca_port_17,
  dca_port_03,
  dca_port_00,

  dca_port_12,
  dca_port_01,
  dca_port_14,

  dca_port_02,
  dca_port_13,
  dca_port_11,

  dca_port_20,
  dca_port_10,
  dca_port_06,
  dca_port_05,

  dca_port_15,
  dca_port_16,
  dca_port_09,
  dca_port_04,
  dca_port_08,
  dca_port_18
);




parameter LSU_PARA = 0;
parameter BUFFER_PARA = 0;
parameter AXI_PARA = 32;
parameter BW_LPI_BURDEN = 1;
parameter MATRIX_SIZE_PARA = 4;
parameter TENSOR_PARA = 0;

`include "ervp_axi_lpara.vb"
`include "dca_matrix_dim_util.vb"
`include "dca_matrix_dim_lpara.vb"
`include "dca_matrix_lsu_inst_lpara.vb"

input wire dca_port_07;
input wire dca_port_19;
input wire dca_port_17;
input wire dca_port_03;
output wire dca_port_00;

`include "dca_lsu_util.vb"
`include "dca_lsu_lpara.vb"
`include "dca_lsu_buffer_lpara.vb"

input wire dca_port_12;
input wire [BW_WDATA_INFO-1:0] dca_port_01;
output wire dca_port_14;

input wire dca_port_02;
input wire [BW_TXN_INFO-1:0] dca_port_13;
output wire dca_port_11;

`include "dca_tensor_scalar_lpara.vb"
`include "dca_tensor_dim_lpara.vb"

output wire dca_port_20;
output wire dca_port_06;
input wire dca_port_10;
input wire [BW_TENSOR_ROW-1:0] dca_port_05;

input wire dca_port_15;
output wire dca_port_16;
output wire [BW_AXI_DATA-1:0] dca_port_09;
output wire [`BW_AXI_WSTRB(BW_AXI_DATA)-1:0] dca_port_04;
output wire dca_port_08;
output wire dca_port_18;

wire dca_signal_05;
wire dca_signal_02;
wire [BW_LSU_ELEMENT_ROW-1:0] dca_signal_12;
wire [BW_TXN_INFO-1:0] dca_signal_17;

wire dca_signal_01;
wire dca_signal_23;
wire [BW_LSU_ELEMENT_ROW-1:0] dca_signal_03;
wire [BW_TXN_INFO-1:0] dca_signal_19;

wire dca_signal_04;
wire dca_signal_22;
wire [BW_MEMORY_ROW_BUFFER-1:0] dca_signal_11;
wire [BW_TXN_INFO-1:0] dca_signal_13;

wire dca_signal_14;
wire dca_signal_18;
wire [BW_MEMORY_ROW_BUFFER-1:0] dca_signal_16;
wire [BW_MEMORY_ROW_BUFFER-1:0] dca_signal_00;
wire [BW_TXN_INFO-1:0] dca_signal_07;

wire dca_signal_20;
wire dca_signal_09;
wire [BW_MEMORY_ROW_BUFFER-1:0] dca_signal_08;
wire [(BW_MEMORY_ROW_BUFFER/`BW_BYTE)-1:0] dca_signal_21;
wire [BW_TXN_INFO-1:0] dca_signal_15;

DCA_MODULE_17
#(
  .LSU_PARA(LSU_PARA),
  .AXI_PARA(AXI_PARA),
  .MATRIX_SIZE_PARA(MATRIX_SIZE_PARA),
  .TENSOR_PARA(TENSOR_PARA)
)
i_dca_instance_4
(
  .dca_port_01(dca_port_07),
  .dca_port_12(dca_port_19),
  .dca_port_10(dca_port_17),
  .dca_port_14(dca_port_03),

  .dca_port_07(dca_port_12),
  .dca_port_00(dca_port_01),

  .dca_port_13(dca_port_02),
  .dca_port_04(dca_port_13),
  .dca_port_16(dca_port_11),

  .dca_port_03(dca_port_20),
  .dca_port_09(dca_port_06),
  .dca_port_05(dca_port_10),
  .dca_port_08(dca_port_05),

  .dca_port_11(dca_signal_05),
  .dca_port_02(dca_signal_02),
  .dca_port_15(dca_signal_12),
  .dca_port_06(dca_signal_17)
);

generate
if(INCLUDE_STORE_BUFFER)
begin : i_gen_store_buffer
  wire dca_signal_06;
  wire dca_signal_10;

  ERVP_FIFO
  #(
    .BW_DATA(BW_LSU_ELEMENT_ROW+BW_TXN_INFO),
    .DEPTH(NUM_STORE_BUFFER*MATRIX_NUM_COL)
  )
  i_dca_instance_5
  (
    .clk(dca_port_07),
    .rstnn(dca_port_19),
    .enable(dca_port_03),
    .clear(dca_port_17),
    .wready(dca_signal_06),
    .wfull(),
    .wrequest(dca_port_20 & dca_port_10), 
    .wdata({dca_signal_17,dca_signal_12}),
    .wnum(),
    .rready(dca_signal_10),
    .rempty(),
    .rrequest(dca_signal_23 & dca_signal_01),
    .rdata({dca_signal_19,dca_signal_03}),
    .rnum()
  );

  assign dca_signal_05 = dca_signal_06;
  assign dca_signal_23 = dca_signal_10;
end
else
begin : i_gen_no_store_buffer
  assign dca_signal_05 = dca_signal_01;
  assign dca_signal_23 = dca_signal_02;
  assign dca_signal_03 = dca_signal_12;
  assign dca_signal_19 = dca_signal_17;
end
endgenerate

DCA_MODULE_07
#(
  .LSU_PARA(LSU_PARA),
  .AXI_PARA(AXI_PARA),
  .MATRIX_SIZE_PARA(MATRIX_SIZE_PARA)
)
i_dca_instance_2
(
  .dca_port_00(dca_port_07),
  .dca_port_06(dca_port_19),
  .dca_port_08(dca_port_17),
  .dca_port_01(dca_port_03),

  .dca_port_04(dca_port_01),

  .dca_port_12(dca_signal_01),
  .dca_port_10(dca_signal_23),
  .dca_port_02(dca_signal_03),
  .dca_port_09(dca_signal_19),

  .dca_port_07(dca_signal_04),
  .dca_port_05(dca_signal_22),
  .dca_port_11(dca_signal_11),
  .dca_port_03(dca_signal_13)  
);

DCA_MODULE_19
#(
  .LSU_PARA(LSU_PARA),
  .AXI_PARA(AXI_PARA),
  .MATRIX_SIZE_PARA(MATRIX_SIZE_PARA)
)
i_dca_instance_1
(
  .dca_port_08(dca_port_07),
  .dca_port_12(dca_port_19),
  .dca_port_02(dca_port_17),
  .dca_port_03(dca_port_03),

  .dca_port_11(dca_port_01),

  .dca_port_09(dca_signal_04),
  .dca_port_13(dca_signal_22),
  .dca_port_00(dca_signal_11),
  .dca_port_07(dca_signal_13),

  .dca_port_01(dca_signal_14),
  .dca_port_05(dca_signal_18),
  .dca_port_04(dca_signal_16),
  .dca_port_06(dca_signal_00),
  .dca_port_10(dca_signal_07)
);

DCA_MODULE_15
#(
  .LSU_PARA(LSU_PARA),
  .AXI_PARA(AXI_PARA),
  .MATRIX_SIZE_PARA(MATRIX_SIZE_PARA)
)
i_dca_instance_3
(
  .dca_port_07(dca_port_07),
  .dca_port_12(dca_port_19),
  .dca_port_01(dca_port_17),
  .dca_port_06(dca_port_03),

  .dca_port_10(dca_port_01),

  .dca_port_14(dca_signal_14),
  .dca_port_05(dca_signal_18),
  .dca_port_00(dca_signal_16),
  .dca_port_02(dca_signal_00),
  .dca_port_08(dca_signal_07),

  .dca_port_11(dca_signal_20),
  .dca_port_13(dca_signal_09),
  .dca_port_04(dca_signal_08),
  .dca_port_03(dca_signal_21),
  .dca_port_09(dca_signal_15)
);

DCA_MODULE_30
#(
  .LSU_PARA(LSU_PARA),
  .AXI_PARA(AXI_PARA),
  .MATRIX_SIZE_PARA(MATRIX_SIZE_PARA)
)
i_dca_instance_0
(
  .dca_port_05(dca_port_07),
  .dca_port_09(dca_port_19),
  .dca_port_12(dca_port_17),
  .dca_port_03(dca_port_03),

  .dca_port_13(dca_signal_20),
  .dca_port_14(dca_signal_09),
  .dca_port_06(dca_signal_08),
  .dca_port_01(dca_signal_21),
  .dca_port_10(dca_signal_15),

  .dca_port_00(dca_port_15),
  .dca_port_07(dca_port_16),
  .dca_port_02(dca_port_09),
  .dca_port_04(dca_port_04),
  .dca_port_08(dca_port_08),
  .dca_port_11(dca_port_18)
);

assign dca_port_14 = dca_port_16 & dca_port_15 & dca_port_18;
assign dca_port_00 = dca_port_12;

endmodule
