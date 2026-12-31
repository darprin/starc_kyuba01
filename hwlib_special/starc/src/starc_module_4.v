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




module STARC_MODULE_4
(
	starc_port_10,
	starc_port_11,
  starc_port_18,
  starc_port_15,
  starc_port_12,

  starc_port_02,
  starc_port_04,
  starc_port_08,

  starc_port_20,

  starc_port_09,
  starc_port_01,
  starc_port_14,
  starc_port_00,
  starc_port_06,
  starc_port_17,
  starc_port_19,
  starc_port_07,
  starc_port_05,
  starc_port_03,
  starc_port_16,
  starc_port_13
);




parameter CORE_INPUT_SIZE = 32;
parameter CORE_OUTPUT_SIZE = 32;
parameter BW_WEIGHT = 8;

`include "dca_matrix_dim_util.vb"
`include "dca_matrix_lsu_inst_lpara.vb"
`include "starc_lsu_lpara.vb"
`include "starc_blocked_step_lpara.vb"

input wire starc_port_10;
input wire starc_port_11;
input wire starc_port_18;
input wire starc_port_15;
output wire starc_port_12;

localparam  STARC_LPARA_3 = `BW_STARC_INST;

input wire starc_port_02;
input wire [STARC_LPARA_3-1:0] starc_port_04;
output wire starc_port_08;

input wire starc_port_20;

localparam  STARC_LPARA_2 = BW_BLOCKED_STEP_INST;

input wire starc_port_09;
output wire starc_port_01;
output wire [STARC_LPARA_2-1:0] starc_port_14;

input wire starc_port_00;
output wire starc_port_06;
output wire [BW_LSU_INST-1:0] starc_port_17;

input wire starc_port_19;
output wire starc_port_07;
output wire [BW_LSU_INST-1:0] starc_port_05;

input wire starc_port_03;
output wire starc_port_16;
output wire [BW_LSU_INST-1:0] starc_port_13;

wire [`BW_DCA_MATRIX_INFO_ALIGNED-1:0] starc_signal_31;
wire [`BW_DCA_MATRIX_INFO_ALIGNED-1:0] starc_signal_53;
wire [`BW_DCA_MATRIX_INFO_ALIGNED-1:0] starc_signal_18;
wire [`BW_NUM_STEP_MERGED-1:0] starc_signal_11;
wire [`BW_NUM_SPIKE_ALLOWED-1:0] starc_signal_07;
wire [`BW_NEURON_RESET_TYPE-1:0] starc_signal_47;
wire [`BW_STARC_INST_OPCODE-1:0] starc_signal_12;

wire [BW_SPIKEIN_LIST-1:0] starc_signal_01;
wire [`BW_STARC_BLOCKED_STEP_INST_OPCODE-1:0] starc_signal_43;

wire [`BW_DCA_MATRIX_INFO_ALIGNED-1:0] starc_signal_55;
wire starc_signal_40;
wire starc_signal_00;
wire starc_signal_50;
wire starc_signal_03;
wire [`BW_DCA_MATRIX_INFO_ALIGNED-1:0] starc_signal_19;
wire starc_signal_22;
wire starc_signal_57;
wire starc_signal_41;
wire starc_signal_23;
wire starc_signal_15;
wire starc_signal_34;

wire [`BW_DCA_MATRIX_INFO_ALIGNED-1:0] starc_signal_42;
wire starc_signal_33;
wire starc_signal_30;
wire starc_signal_08;
wire starc_signal_46;
wire [`BW_DCA_MATRIX_INFO_ALIGNED-1:0] starc_signal_38;
wire starc_signal_62;
wire starc_signal_05;
wire starc_signal_37;
wire starc_signal_02;
wire starc_signal_24;
wire starc_signal_58;

wire [`BW_DCA_MATRIX_INFO_ALIGNED-1:0] starc_signal_48;
wire starc_signal_52;
wire starc_signal_54;
wire starc_signal_09;
wire starc_signal_49;
wire [`BW_DCA_MATRIX_INFO_ALIGNED-1:0] starc_signal_56;
wire starc_signal_04;
wire starc_signal_39;
wire starc_signal_60;
wire starc_signal_13;
wire starc_signal_32;
wire starc_signal_59;

wire starc_signal_28;
wire starc_signal_25;
wire starc_signal_44;
wire starc_signal_27;
wire starc_signal_61;
wire starc_signal_17;

localparam  STARC_LPARA_5 = 2;

reg [STARC_LPARA_5-1:0] starc_signal_21;
wire starc_signal_51;
wire starc_signal_14;

localparam  STARC_LPARA_0 = 1;
localparam  STARC_LPARA_6 = 0;
localparam  STARC_LPARA_4 = 1;

reg [STARC_LPARA_0-1:0] starc_signal_45;
wire starc_signal_63;
wire starc_signal_26;
wire starc_signal_35;

localparam  STARC_LPARA_1 = `BW_NUM_STEP_MERGED;

wire starc_signal_06;
wire starc_signal_16;
wire [STARC_LPARA_1-1:0] starc_signal_10;

wire [`BW_DCA_MATRIX_LSU_INST_OPCODE-1:0] starc_signal_20;
wire [`BW_DCA_MATRIX_LSU_INST_OPCODE-1:0] starc_signal_36;
wire [`BW_DCA_MATRIX_LSU_INST_OPCODE-1:0] starc_signal_29;

assign {starc_signal_12,starc_signal_47,starc_signal_07,starc_signal_11,starc_signal_18,starc_signal_53,starc_signal_31} = starc_port_04;

DCA_MATRIX_SPLITER
#(
  .MATRIX_SIZE_PARA(I_LSU0_MATRIX_SIZE_PARA)
)
i_starc_instance_1
(
	.clk(starc_port_10),
	.rstnn(starc_port_11),
  .clear(starc_port_18),
  .enable(starc_port_15),

  .matrix_info(starc_signal_55),
  .init(starc_signal_40),
  .is_col_first(starc_signal_00),
  .iterate(starc_signal_50),
  .go_next_base(starc_signal_03),

  .block_info(starc_signal_19),
  .is_first_x(starc_signal_22),
  .is_last_x(starc_signal_57),
  .is_first_y(starc_signal_41),
  .is_last_y(starc_signal_23),
  .is_first_element(starc_signal_15),
  .is_last_element(starc_signal_34),
  .valid_row_list(),
  .valid_col_list(starc_signal_01)

);

assign starc_signal_55 = starc_signal_31;
assign starc_signal_40 = starc_signal_63;
assign starc_signal_00 = 1;
assign starc_signal_50 = starc_signal_35;
assign starc_signal_03 = starc_signal_35 & starc_signal_57;

DCA_MATRIX_SPLITER
#(
  .MATRIX_SIZE_PARA(I_LSU1_MATRIX_SIZE_PARA)
)
i_starc_instance_3
(
	.clk(starc_port_10),
	.rstnn(starc_port_11),
  .clear(starc_port_18),
  .enable(starc_port_15),

  .matrix_info(starc_signal_42),
  .init(starc_signal_33),
  .is_col_first(starc_signal_30),
  .iterate(starc_signal_08),
  .go_next_base(starc_signal_46),

  .block_info(starc_signal_38),
  .is_first_x(starc_signal_62),
  .is_last_x(starc_signal_05),
  .is_first_y(starc_signal_37),
  .is_last_y(starc_signal_02),
  .is_first_element(starc_signal_24),
  .is_last_element(starc_signal_58),
  .valid_row_list(),
  .valid_col_list()
);

assign starc_signal_42 = starc_signal_53;
assign starc_signal_33 = starc_signal_63;
assign starc_signal_30 = 1;
assign starc_signal_08 = starc_signal_35;
assign starc_signal_46 = starc_signal_35 & starc_signal_34;

DCA_MATRIX_SPLITER
#(
  .MATRIX_SIZE_PARA(I_LSU2_MATRIX_SIZE_PARA)
)
i_starc_instance_0
(
	.clk(starc_port_10),
	.rstnn(starc_port_11),
  .clear(starc_port_18),
  .enable(starc_port_15),

  .matrix_info(starc_signal_48),
  .init(starc_signal_52),
  .is_col_first(starc_signal_54),
  .iterate(starc_signal_09),
  .go_next_base(starc_signal_49),

  .block_info(starc_signal_56),
  .is_first_x(starc_signal_04),
  .is_last_x(starc_signal_39),
  .is_first_y(starc_signal_60),
  .is_last_y(starc_signal_13),
  .is_first_element(starc_signal_32),
  .is_last_element(starc_signal_59),
  .valid_row_list(),
  .valid_col_list()
);

assign starc_signal_48 = starc_signal_18;
assign starc_signal_52 = starc_signal_63;
assign starc_signal_54 = 0;
assign starc_signal_09 = starc_signal_35 & starc_signal_05;
assign starc_signal_49 = starc_signal_35 & starc_signal_34;

assign starc_signal_28 = (starc_signal_10==starc_signal_11);
assign starc_signal_25 = starc_signal_05;
assign starc_signal_44 = starc_signal_25 & starc_signal_28;
assign starc_signal_27 = starc_signal_15;
assign starc_signal_61 = starc_signal_15 & starc_signal_32;
assign starc_signal_17 = starc_signal_34 & starc_signal_59;

ERVP_COUNTER
#(
  .BW_COUNTER(STARC_LPARA_1),
  .CIRCULAR(0)
)
i_starc_instance_2
(
	.clk(starc_port_10),
  .rstnn(starc_port_11),
	.enable(starc_port_15),
	.init(starc_signal_06),
  .count(starc_signal_16),
	.value(starc_signal_10),
	.is_first_count(),
	.is_last_count()
);

assign starc_signal_06 = starc_signal_35 & starc_signal_44;
assign starc_signal_16 = starc_signal_35 & starc_signal_25;

always@(posedge starc_port_10, negedge starc_port_11)
begin
  if(starc_port_11==0)
    starc_signal_21 <= 1;
  else
  begin
    if(starc_signal_14 & starc_port_20)
      ;
    else if(starc_port_20)
      starc_signal_21 <= starc_signal_21>>1;
    else if(starc_signal_14)
      starc_signal_21 <= starc_signal_21<<1;
  end
end

assign starc_signal_51 = 1;
assign starc_signal_14 = starc_signal_35 & starc_signal_51;

always@(posedge starc_port_10, negedge starc_port_11)
begin
  if(starc_port_11==0)
    starc_signal_45 <= STARC_LPARA_6;
  else if(starc_port_15)
    case(starc_signal_45)
      STARC_LPARA_6:
        if(starc_signal_63)
          starc_signal_45 <= STARC_LPARA_4;
      STARC_LPARA_4:
        if(starc_signal_26)
          starc_signal_45 <= STARC_LPARA_6;
    endcase
end

assign starc_signal_63 = (starc_signal_45==STARC_LPARA_6) & starc_port_02;
assign starc_signal_35 = starc_port_09 & starc_port_01;
assign starc_signal_26 = starc_signal_35 & starc_signal_17;

assign starc_port_08 = starc_signal_26;

assign starc_port_01 = (starc_signal_45==STARC_LPARA_4) & starc_port_09 & starc_port_00 & starc_port_19 & starc_port_03 & ((starc_signal_51)? (~starc_signal_21[STARC_LPARA_5-1]) : 1);
assign starc_port_14 = {starc_signal_01, starc_signal_07, starc_signal_47, starc_signal_43};
assign starc_signal_43[`STARC_BLOCKED_STEP_INST_OPCODE_INDEX_IS_LAST_BLOCK_OF_SINGLE_STEP] = starc_signal_25;
assign starc_signal_43[`STARC_BLOCKED_STEP_INST_OPCODE_INDEX_IS_LAST_BLOCK_OF_MERGED_STEP] = starc_signal_44;
assign starc_signal_43[`STARC_BLOCKED_STEP_INST_OPCODE_INDEX_IS_FIRST_ACC] = starc_signal_27;
assign starc_signal_43[`STARC_BLOCKED_STEP_INST_OPCODE_INDEX_IS_FIRST_BLOCK_OF_ALL_STEPS] = starc_signal_61;
assign starc_signal_43[`STARC_BLOCKED_STEP_INST_OPCODE_INDEX_IS_LAST_BLOCK_OF_ALL_STEPS] = starc_signal_17;

assign starc_signal_20 = LSU_INST_OPCODE_READ;
assign starc_signal_36 = LSU_INST_OPCODE_READ;
assign starc_signal_29 = LSU_INST_OPCODE_WRITE;

assign starc_port_06 = starc_port_01;
assign starc_port_17 = {starc_signal_19,starc_signal_20};
assign starc_port_07 = starc_port_01;
assign starc_port_05 = {starc_signal_38,starc_signal_36};
assign starc_port_16 = starc_port_01 & starc_signal_44;
assign starc_port_13 = {starc_signal_56,starc_signal_29};

assign starc_port_12 = (starc_signal_45==STARC_LPARA_4);

endmodule
