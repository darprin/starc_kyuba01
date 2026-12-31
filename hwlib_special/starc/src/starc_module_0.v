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





module STARC_MODULE_0
(
	starc_port_12,
	starc_port_13,
  starc_port_14,

  starc_port_04,
  starc_port_06,
  starc_port_15,
  starc_port_05,
  starc_port_07,
  starc_port_11,
  starc_port_03,
  starc_port_01,
  starc_port_10,
  starc_port_02,
  starc_port_09,
  starc_port_00,
  starc_port_08
);





parameter CORE_INPUT_SIZE = 32;
parameter CORE_OUTPUT_SIZE = 32;
parameter BW_WEIGHT = 8;
parameter STARC_GPARA_0 = 2048;
parameter STARC_GPARA_1 = 8; 

input wire starc_port_12;
input wire starc_port_13;
input wire starc_port_14;

`include "starc_blocked_step_lpara.vb"

input wire starc_port_04;
input wire starc_port_06;
input wire starc_port_15;
input wire starc_port_05;
input wire starc_port_07;
input wire [`BW_NUM_SPIKE_ALLOWED-1:0] starc_port_11;
input wire [`BW_NEURON_RESET_TYPE-1:0] starc_port_03;
input wire [BW_THRESHOLD_LIST-1:0] starc_port_01;
input wire [BW_SPIKEIN_LIST-1:0] starc_port_10;
input wire [BW_WEIGHT_MATRIX-1:0] starc_port_02;
output wire starc_port_09;
output wire starc_port_00;
output reg [BW_SPIKEOUT_LIST-1:0] starc_port_08;

genvar i;

reg [BW_SPIKEOUT_LIST-1:0] starc_signal_04;
reg [`BW_STARC_NEURON_STATE-1:0] starc_signal_11;
reg [`BW_STARC_ACC_STATE-1:0] starc_signal_06;

wire starc_signal_23;

wire starc_signal_17;
wire starc_signal_00;
wire starc_signal_09; 
wire starc_signal_16;

wire [BW_SPIKEIN_LIST-1:0] starc_signal_13;
reg [BW_SPIKEIN_LIST-1:0] starc_signal_12;

`include "ervp_log_util.vf"
`include "ervp_bitwidth_util.vf"

localparam  STARC_LPARA_3 = BW_SPIKEIN_LIST;
localparam  STARC_LPARA_2 = REQUIRED_BITWIDTH_UNSIGNED(BW_SPIKEIN_LIST);

wire [STARC_LPARA_3-1:0] starc_signal_05;
wire [STARC_LPARA_2-1:0] starc_signal_03;
wire [STARC_LPARA_3-1:0] starc_signal_02;

wire [BW_SPIKEIN_LIST-1:0] starc_signal_18 [BW_SPIKEOUT_LIST-1:0];
wire [BW_WEIGHT_VECTOR-1:0] starc_signal_21 [BW_SPIKEOUT_LIST-1:0];
wire [BW_SPIKEOUT_LIST-1:0] starc_signal_08;
wire [BW_SPIKEOUT_LIST-1:0] starc_signal_10;
reg [BW_SPIKEOUT_LIST-1:0] starc_signal_14;
reg [BW_SPIKEOUT_LIST-1:0] starc_signal_07;
wire [BW_SPIKEOUT_LIST-1:0] starc_signal_25;
wire [BW_SPIKEOUT_LIST-1:0] starc_signal_01;
wire [BW_SPIKEOUT_LIST-1:0] starc_signal_26;

wire [BW_SPIKEIN_LIST-1:0] starc_signal_24;
wire [BW_SPIKEIN_LIST-1:0] starc_signal_19;

localparam  STARC_LPARA_0 = STARC_GPARA_1;
localparam  STARC_LPARA_1 = (STARC_GPARA_1>>2);
localparam  STARC_LPARA_4 = (1<<STARC_LPARA_1) - 1;

wire [BW_SPIKEOUT_LIST-1:0] starc_signal_27;
wire [BW_SPIKEOUT_LIST-1:0] starc_signal_28;
wire [BW_SPIKEOUT_LIST-1:0] starc_signal_22;
reg [STARC_LPARA_0-1:0] starc_signal_29 [BW_SPIKEOUT_LIST-1:0];

wire [BW_SPIKEOUT_LIST-1:0] starc_signal_20;
wire [BW_SPIKEOUT_LIST-1:0] starc_signal_15;

always@(posedge starc_port_12 or negedge starc_port_13)
begin
  if(~starc_port_13)
    starc_signal_11 <= `STARC_NEURON_STATE_IDLE;
  else if(starc_port_14)
    case(starc_signal_11)
      `STARC_NEURON_STATE_IDLE:
        if(starc_signal_23)
        begin
          if(starc_port_06)
            starc_signal_11 <= `STARC_NEURON_STATE_INIT_CLEAR;
          else
            starc_signal_11 <= `STARC_NEURON_STATE_STIMULATE;
        end
      `STARC_NEURON_STATE_INIT_CLEAR:
        starc_signal_11 <= `STARC_NEURON_STATE_INIT_THRE;
      `STARC_NEURON_STATE_INIT_THRE:
        if(starc_signal_09)
          starc_signal_11 <= `STARC_NEURON_STATE_STIMULATE;
      `STARC_NEURON_STATE_STIMULATE:
        if(starc_signal_09)
        begin
          if(starc_port_07)
            starc_signal_11 <= `STARC_NEURON_STATE_COMPARE;
          else
            starc_signal_11 <= `STARC_NEURON_STATE_IDLE;
        end
      `STARC_NEURON_STATE_COMPARE:
        starc_signal_11 <= `STARC_NEURON_STATE_FIRE;
      `STARC_NEURON_STATE_FIRE:
        starc_signal_11 <= `STARC_NEURON_STATE_THRE;
      `STARC_NEURON_STATE_THRE:
        if(starc_signal_09)
          starc_signal_11 <= `STARC_NEURON_STATE_IDLE;
    endcase
end

assign starc_signal_23 = (starc_signal_11==`STARC_NEURON_STATE_IDLE) & starc_port_04;
assign starc_signal_17 = starc_signal_12[BW_SPIKEIN_LIST-1];
assign starc_signal_16 = starc_port_07? starc_signal_11[`STARC_NEURON_STATE_INDEX_THRE] : starc_signal_11[`STARC_NEURON_STATE_INDEX_STIMULATE];

always@(posedge starc_port_12 or negedge starc_port_13)
begin
  if(~starc_port_13)
    starc_signal_06 <= `STARC_ACC_STATE_FILL;
  else if(starc_port_14)
  begin
    if(starc_signal_00)
      starc_signal_06 <= `STARC_ACC_STATE_FILL;
    else if(starc_signal_11[`STARC_NEURON_STATE_INDEX_INIT_THRE] | starc_signal_11[`STARC_NEURON_STATE_INDEX_STIMULATE] | starc_signal_11[`STARC_NEURON_STATE_INDEX_THRE])
      starc_signal_06 <= (starc_signal_06 << 1);
  end
end

assign starc_signal_00 = starc_signal_06[`STARC_ACC_STATE_INDEX_FOLD];
assign starc_signal_09 = starc_signal_00 & starc_signal_17;

always@(posedge starc_port_12 or negedge starc_port_13)
begin
  if(~starc_port_13)
    starc_port_08 <= 0;
  else if(starc_port_14)
  begin
    if(starc_signal_11[`STARC_NEURON_STATE_INDEX_COMPARE])
      starc_port_08 <= (starc_signal_20 & starc_signal_26) | starc_signal_15;
  end
end

always@(posedge starc_port_12 or negedge starc_port_13)
begin
  if(~starc_port_13)
    starc_signal_04 <= 0;
  else if(starc_port_14)
  begin
    if(starc_signal_11[`STARC_NEURON_STATE_INDEX_FIRE])
      starc_signal_04 <= starc_port_08;
  end
end

assign starc_port_00 = starc_signal_11[`STARC_NEURON_STATE_INDEX_FIRE];

ERVP_BARREL_SHIFTER
#(
  .BW_DATA(STARC_LPARA_3),
  .BW_SHIFT_AMOUNT(STARC_LPARA_2),
  .SIGNED_AMOUNT(0),
  .PLUS_TO_LEFT(1),
  .ARITHMETIC_SHIFT(0),
  .CIRCULAR_SHIFT(0),
  .MSB_FILL_VALUE(0)
)
i_starc_instance_0
(
  .data_input(starc_signal_05),
  .shift_amount(starc_signal_03),
  .data_output(starc_signal_02)
);

assign starc_signal_05 = starc_signal_12;
assign starc_signal_03 = starc_port_11;

always@(posedge starc_port_12 or negedge starc_port_13)
begin
  if(~starc_port_13)
    starc_signal_12 <= 0;
  else if(starc_port_14)
  begin
    if(starc_signal_23)
      starc_signal_12 <= starc_signal_13;
    else if(starc_signal_00)
    begin
      if(starc_signal_17)
        starc_signal_12 <= starc_signal_13;
      else
        starc_signal_12 <= starc_signal_02;
    end
  end
end

generate
for(i=0; i<BW_SPIKEIN_LIST; i=i+1)
begin : i_gen_mask
  assign starc_signal_13[i] = (i<starc_port_11);
end
endgenerate

generate
for(i=0; i<BW_SPIKEOUT_LIST; i=i+1)
begin : i_gen_neuron
  STARC_NEURON
  #(
    .NUM_SYNAPSE(BW_SPIKEIN_LIST),
    .BW_WEIGHT(BW_WEIGHT),
    .CAPACITANCE(STARC_GPARA_0)
  )
  i_starc_instance_1
  (
    .clk_d2a(starc_port_12),
    .spikein_list1d_d2a(starc_signal_18[i]),
    .weight_list1d_d2a(starc_signal_21[i]),
    .clear_capacitors_d2a(starc_signal_08[i]),
    .charge_capacitors_d2a(starc_signal_10[i]),
    .reduce_pacc_d2a(starc_signal_14[i]),
    .reduce_nacc_d2a(starc_signal_07[i]),
    .is_pacc_over_half_a2d(starc_signal_25[i]),
    .is_nacc_over_half_a2d(starc_signal_01[i]),
    .is_pacc_over_nacc_a2d(starc_signal_26[i])
  );
end
endgenerate

assign starc_signal_24 = ((starc_signal_11[`STARC_NEURON_STATE_INDEX_INIT_THRE] | starc_signal_11[`STARC_NEURON_STATE_INDEX_THRE])? starc_signal_19 : starc_port_10) & starc_signal_12;

generate
for(i=0; i<BW_SPIKEIN_LIST; i=i+1)
begin : i_gen_artificial_spikein
  assign starc_signal_19[i] = starc_port_01[BW_WEIGHT*(i+1)-1];
end
endgenerate

generate
for(i=0; i<BW_SPIKEOUT_LIST; i=i+1)
begin : i_control
  assign starc_signal_18[i] = starc_signal_24;
  assign starc_signal_21[i] = (starc_signal_11[`STARC_NEURON_STATE_INDEX_INIT_THRE] | starc_signal_11[`STARC_NEURON_STATE_INDEX_THRE])? starc_port_01 : starc_port_02[(i+1)*BW_WEIGHT_VECTOR-1-:BW_WEIGHT_VECTOR];
  assign starc_signal_08[i] = starc_signal_11[`STARC_NEURON_STATE_INDEX_INIT_CLEAR] | ((starc_port_03==`NEURON_RESET_TYPE_HARD) & starc_signal_11[`STARC_NEURON_STATE_INDEX_FIRE] & starc_port_08[i]);
  assign starc_signal_10[i] = (starc_signal_11[`STARC_NEURON_STATE_INDEX_INIT_THRE] | starc_signal_11[`STARC_NEURON_STATE_INDEX_STIMULATE] | (starc_signal_11[`STARC_NEURON_STATE_INDEX_THRE] & starc_signal_04[i]) ) & starc_signal_06[`STARC_ACC_STATE_INDEX_FILL];
end
endgenerate

always@(posedge starc_port_12 or negedge starc_port_13)
begin
  if(~starc_port_13)
  begin
    starc_signal_14 <= 0;
    starc_signal_07 <= 0;
  end
  else if(starc_port_14)
  begin
    starc_signal_14 <= starc_signal_06[`STARC_ACC_STATE_INDEX_CHECK_HALF]? starc_signal_25 : 0;
    starc_signal_07 <= starc_signal_06[`STARC_ACC_STATE_INDEX_CHECK_HALF]? starc_signal_01 : 0;
  end
end

generate
for(i=0; i<BW_SPIKEOUT_LIST; i=i+1)
begin : i_gen_counter
  always@(posedge starc_port_12 or negedge starc_port_13)
  begin
    if(~starc_port_13)
      starc_signal_29[i] <= STARC_LPARA_4;
    else if(starc_port_14)
    begin
      if(starc_signal_27[i])
        starc_signal_29[i] <= STARC_LPARA_4;
      else if(starc_signal_28[i] && starc_signal_22[i])
        ;
      else if(starc_signal_28[i])
        starc_signal_29[i] <= (starc_signal_29[i] >> 1);
      else if(starc_signal_22[i])
        starc_signal_29[i] <= {starc_signal_29[i], 1'b1};
    end
  end

  assign starc_signal_20[i] = ~(starc_signal_29[i][STARC_LPARA_1]);
  assign starc_signal_15[i] = ~(starc_signal_29[i][STARC_LPARA_1-1]);
end
endgenerate

assign starc_signal_27 = starc_signal_08;
assign starc_signal_28 = starc_signal_14;
assign starc_signal_22 = starc_signal_07;

assign starc_port_09 = starc_signal_16 & starc_signal_09;

endmodule
