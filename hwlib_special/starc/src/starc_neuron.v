// ****************************************************************************
// ****************************************************************************
// Copyright SoC Design Research Group, All rights reserved.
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
// 2024-08-06
// Kyuseung Han (han@etri.re.kr)
// ****************************************************************************
// ****************************************************************************

`include "ervp_global.vh"

module STARC_NEURON
(
	clk_d2a,

  spikein_list1d_d2a,
  weight_list1d_d2a,
  clear_capacitors_d2a,
  charge_capacitors_d2a,
  reduce_pacc_d2a,
  reduce_nacc_d2a,

  is_pacc_over_half_a2d,
  is_nacc_over_half_a2d,
  is_pacc_over_nacc_a2d
);

////////////////////////////
/* parameter input output */
////////////////////////////

parameter NUM_SYNAPSE = 32;
parameter BW_WEIGHT = 8;
parameter CAPACITANCE = (1<<BW_WEIGHT)*NUM_SYNAPSE;

input wire clk_d2a;
input wire [NUM_SYNAPSE-1:0] spikein_list1d_d2a;
input wire [BW_WEIGHT*NUM_SYNAPSE-1:0] weight_list1d_d2a;
input wire clear_capacitors_d2a;
input wire charge_capacitors_d2a;
input wire reduce_pacc_d2a;
input wire reduce_nacc_d2a;

output wire is_pacc_over_half_a2d;
output wire is_nacc_over_half_a2d;
output wire is_pacc_over_nacc_a2d;

/////////////
/* signals */
/////////////

`include "ervp_log_util.vf"
`include "ervp_bitwidth_util.vf"

localparam BW_POTENTIAL = REQUIRED_BITWIDTH_UNSIGNED(CAPACITANCE);

genvar i;
integer j;

wire [BW_WEIGHT-1:0] weight [NUM_SYNAPSE-1:0];
wire [NUM_SYNAPSE-1:0] weight_sign;
wire [BW_WEIGHT-2:0] weight_magnitude [NUM_SYNAPSE-1:0];

reg [BW_POTENTIAL-1:0] weight_positive_sum, weight_negative_sum;

`ifdef SIM_ENV

localparam BW_UNBOUNDED_POTENTIAL = 32;

reg [BW_UNBOUNDED_POTENTIAL-1:0] virtual_potential, virtual_potential_next;
wire virtual_spike_output;

reg [BW_UNBOUNDED_POTENTIAL-1:0] unbounded_pacc, unbounded_pacc_next;
reg [BW_UNBOUNDED_POTENTIAL-1:0] unbounded_nacc, unbounded_nacc_next;
wire [BW_UNBOUNDED_POTENTIAL-1:0] unbounded_diff;
wire unbounded_spike_output;

`endif

reg [BW_POTENTIAL-1:0] residue_pacc, residue_pacc_next;
reg [BW_POTENTIAL-1:0] residue_nacc, residue_nacc_next;
wire [BW_POTENTIAL-1:0] half_vdd;
wire [BW_POTENTIAL-1:0] pacc_diff, nacc_diff, residue_diff;

////////////
/* logics */
////////////

assign half_vdd = CAPACITANCE >> 1;

for(i=0; i<NUM_SYNAPSE; i=i+1)
begin : i_split_weight
  assign weight[i] = weight_list1d_d2a[BW_WEIGHT*(i+1)-1-:BW_WEIGHT];
  assign {weight_sign[i],weight_magnitude[i]} = weight[i];
end

always@(*)
begin
  weight_positive_sum = 0;
  for(j=0; j<NUM_SYNAPSE; j=j+1)
  begin
    if(spikein_list1d_d2a[j] && (~weight_sign[j]))
      weight_positive_sum = weight_positive_sum + $unsigned(weight_magnitude[j]);
  end
end

always@(*)
begin
  weight_negative_sum = 0;
  for(j=0; j<NUM_SYNAPSE; j=j+1)
  begin
    if(spikein_list1d_d2a[j] && weight_sign[j])
      weight_negative_sum = weight_negative_sum + $unsigned(weight_magnitude[j]);
  end
end

`ifdef SIM_ENV

always@(negedge clk_d2a)
begin
  virtual_potential <= virtual_potential_next;
  unbounded_pacc <= unbounded_pacc_next;
  unbounded_nacc <= unbounded_nacc_next;
end

always@(*)
begin
  virtual_potential_next = virtual_potential;
  if(clear_capacitors_d2a)
    virtual_potential_next = 0;
  else if(charge_capacitors_d2a)
  begin
    virtual_potential_next = virtual_potential_next + weight_positive_sum;
    virtual_potential_next = virtual_potential_next - weight_negative_sum;
  end
end

// valid only when substep_state[`STARC_NEURON_STATE_INDEX_FIRE]
assign virtual_spike_output = ($signed(virtual_potential)>=0);

always@(*)
begin
  unbounded_pacc_next = unbounded_pacc;
  if(clear_capacitors_d2a)
    unbounded_pacc_next = 0;
  else if(charge_capacitors_d2a)
    unbounded_pacc_next = unbounded_pacc_next + weight_positive_sum;
end

always@(*)
begin
  unbounded_nacc_next = unbounded_nacc;
  if(clear_capacitors_d2a)
    unbounded_nacc_next = 0;
  else if(charge_capacitors_d2a)
    unbounded_nacc_next = unbounded_nacc_next + weight_negative_sum;
end

// valid only when substep_state[`STARC_NEURON_STATE_INDEX_FIRE]
assign unbounded_diff = unbounded_pacc - unbounded_nacc;
assign unbounded_spike_output = ($signed(unbounded_diff)>=0);

`endif

always@(negedge clk_d2a)
begin
  residue_pacc <= residue_pacc_next;
  residue_nacc <= residue_nacc_next;
end

always@(*)
begin
  residue_pacc_next = residue_pacc;
  if(clear_capacitors_d2a)
    residue_pacc_next = 0;
  else if(charge_capacitors_d2a)
    residue_pacc_next = residue_pacc_next + weight_positive_sum;
  else if(reduce_pacc_d2a)
    residue_pacc_next = pacc_diff;
end

always@(*)
begin
  residue_nacc_next = residue_nacc;
  if(clear_capacitors_d2a)
    residue_nacc_next = 0;
  else if(charge_capacitors_d2a)
    residue_nacc_next = residue_nacc_next + weight_negative_sum;
  else if(reduce_nacc_d2a)
    residue_nacc_next = nacc_diff;
end

assign pacc_diff = residue_pacc - half_vdd;
assign nacc_diff = residue_nacc - half_vdd;
assign residue_diff = residue_pacc - residue_nacc;

assign is_pacc_over_half_a2d = ($signed(pacc_diff)>=0);
assign is_nacc_over_half_a2d = ($signed(nacc_diff)>=0);
assign is_pacc_over_nacc_a2d = ($signed(residue_diff)>=0);

endmodule
