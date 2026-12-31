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
`include "starc_memorymap_offset.vh"





module STARC_MODULE_2
(
	starc_port_10,
	starc_port_04,
  starc_port_12,
  starc_port_13,
  starc_port_06,

  starc_port_08,
  starc_port_17,
  starc_port_18,

  starc_port_16,
  starc_port_20,
  starc_port_11,
  starc_port_01,
  starc_port_02,
  starc_port_09,
  starc_port_15,
  starc_port_03,
  starc_port_14,
  starc_port_07,

  starc_port_05,
  starc_port_00,
  starc_port_19
);





parameter CORE_INPUT_SIZE = 32;
parameter CORE_OUTPUT_SIZE = 32;
parameter BW_WEIGHT = 8;
parameter STARC_GPARA_0 = 2048;
parameter STARC_GPARA_1 = 8;

input wire starc_port_10;
input wire starc_port_04;
input wire starc_port_12;
input wire starc_port_13;
output wire starc_port_06;

`include "starc_blocked_step_lpara.vb"

input wire starc_port_08;
input wire [BW_BLOCKED_STEP_INST-1:0] starc_port_17;
output wire starc_port_18;

input wire [BW_THRESHOLD_LIST-1:0] starc_port_16;
input wire starc_port_20;
input wire [BW_SPIKEIN_LIST-1:0] starc_port_11;
output wire starc_port_01;
input wire starc_port_02;
input wire [BW_WEIGHT_MATRIX-1:0] starc_port_09;
output wire starc_port_15;
output wire starc_port_03;
output wire [BW_SPIKEOUT_LIST-1:0] starc_port_14;
input wire starc_port_07;

output wire starc_port_05;
input wire starc_port_00;
output wire starc_port_19;

wire [BW_SPIKEIN_LIST-1:0] starc_signal_21;
wire [`BW_NUM_SPIKE_ALLOWED-1:0] starc_signal_25;
wire [`BW_NEURON_RESET_TYPE-1:0] starc_signal_23;
wire [`BW_STARC_BLOCKED_STEP_INST_OPCODE-1:0] starc_signal_09;

wire starc_signal_19;
wire starc_signal_07;
wire starc_signal_11;
wire starc_signal_16;
wire starc_signal_02;

localparam  STARC_LPARA_4 = 4;
reg [STARC_LPARA_4-1:0] starc_signal_24;
wire starc_signal_15;

localparam  STARC_LPARA_0 = 2;
localparam  STARC_LPARA_1 = 0;
localparam  STARC_LPARA_2 = 1;
localparam  STARC_LPARA_3 = 2;

reg [STARC_LPARA_0-1:0] starc_signal_01;
wire starc_signal_00;
wire starc_signal_04;
wire starc_signal_20;
wire starc_signal_05;

wire starc_signal_10;
wire starc_signal_18;
wire starc_signal_06;
wire starc_signal_13;
wire starc_signal_12;
wire [BW_SPIKEIN_LIST-1:0] starc_signal_22;
wire [BW_WEIGHT_MATRIX-1:0] starc_signal_08;
wire starc_signal_14;
wire starc_signal_17;
wire [BW_SPIKEOUT_LIST-1:0] starc_signal_03;

assign {starc_signal_21, starc_signal_25, starc_signal_23, starc_signal_09} = starc_port_17;

assign starc_signal_19 = starc_signal_09[`STARC_BLOCKED_STEP_INST_OPCODE_INDEX_IS_LAST_BLOCK_OF_SINGLE_STEP];
assign starc_signal_07 = starc_signal_09[`STARC_BLOCKED_STEP_INST_OPCODE_INDEX_IS_LAST_BLOCK_OF_MERGED_STEP];
assign starc_signal_11 = starc_signal_09[`STARC_BLOCKED_STEP_INST_OPCODE_INDEX_IS_FIRST_ACC];
assign starc_signal_16 = starc_signal_09[`STARC_BLOCKED_STEP_INST_OPCODE_INDEX_IS_FIRST_BLOCK_OF_ALL_STEPS];
assign starc_signal_02 = starc_signal_09[`STARC_BLOCKED_STEP_INST_OPCODE_INDEX_IS_LAST_BLOCK_OF_ALL_STEPS];

always@(posedge starc_port_10, negedge starc_port_04)
begin
  if(starc_port_04==0)
    starc_signal_24 <= 1;
  else
  begin
    if(starc_signal_15 & starc_port_00)
      ;
    else if(starc_port_00)
      starc_signal_24 <= starc_signal_24>>1;
    else if(starc_signal_15)
      starc_signal_24 <= starc_signal_24<<1;
  end
end

assign starc_signal_15 = starc_port_03; 

always@(posedge starc_port_10 or negedge starc_port_04)
begin
  if(~starc_port_04)
    starc_signal_01 <= STARC_LPARA_1;
  else if(starc_port_12)
    starc_signal_01 <= STARC_LPARA_1;
  else if(starc_port_13)
    case(starc_signal_01)
      STARC_LPARA_1:
        if(starc_signal_00)
          starc_signal_01 <= STARC_LPARA_2;
      STARC_LPARA_2:
        if(starc_signal_20)
          starc_signal_01 <= STARC_LPARA_3;
        else if(starc_signal_04)
          starc_signal_01 <= STARC_LPARA_1;
      STARC_LPARA_3:
        if(starc_port_19)
          starc_signal_01 <= STARC_LPARA_1;
    endcase
end

assign starc_signal_00 = (starc_signal_01==STARC_LPARA_1) & starc_port_08 & (starc_signal_07? (starc_port_07 & (~starc_signal_24[STARC_LPARA_4-1])) : 1) & starc_port_20 & starc_port_02;
assign starc_signal_04 = (starc_signal_01==STARC_LPARA_2) & starc_signal_05 & (~starc_signal_02);
assign starc_signal_20 = (starc_signal_01==STARC_LPARA_2) & starc_signal_05 & starc_signal_02;
assign starc_signal_05 = starc_signal_14;

STARC_MODULE_0
#(
  .CORE_INPUT_SIZE(CORE_INPUT_SIZE),
  .CORE_OUTPUT_SIZE(CORE_OUTPUT_SIZE),
  .BW_WEIGHT(BW_WEIGHT),
  .STARC_GPARA_0(STARC_GPARA_0),
  .STARC_GPARA_1(STARC_GPARA_1)
)
i_starc_instance_0
(
	.starc_port_12(starc_port_10),
	.starc_port_13(starc_port_04),
  .starc_port_14(starc_port_13),

  .starc_port_04(starc_signal_10),
  .starc_port_06(starc_signal_18),
  .starc_port_15(starc_signal_06),
  .starc_port_05(starc_signal_13),
  .starc_port_07(starc_signal_12),
  .starc_port_11(starc_signal_25),
  .starc_port_03(starc_signal_23),
  .starc_port_01(starc_port_16),
  .starc_port_10(starc_signal_22),
  .starc_port_02(starc_signal_08),
  .starc_port_09(starc_signal_14),
  .starc_port_00(starc_signal_17),
  .starc_port_08(starc_signal_03)
);

assign starc_signal_10 = starc_signal_00;
assign starc_signal_18 = starc_signal_11;
assign starc_signal_06 = starc_signal_16;
assign starc_signal_13 = starc_signal_19;
assign starc_signal_12 = starc_signal_07;
assign starc_signal_22 = starc_port_11 & starc_signal_21;
assign starc_signal_08 = starc_port_09;

assign starc_port_18 = starc_signal_05;
assign starc_port_01 = starc_signal_05;
assign starc_port_15 = starc_signal_05;

assign starc_port_03 = starc_signal_17;
assign starc_port_14 = starc_signal_03;

assign starc_port_05 = starc_signal_00;
assign starc_port_19 = (starc_signal_01==STARC_LPARA_3) & (starc_signal_24[0] | (starc_signal_24[1] & starc_port_00));

assign starc_port_06 = (starc_signal_01!=STARC_LPARA_1);

endmodule
