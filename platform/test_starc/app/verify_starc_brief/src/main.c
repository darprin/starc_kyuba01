#include "platform_info.h"
#include "ip_instance_info.h"
#include "ervp_printf.h"
#include "ervp_multicore_synch.h"
#include "ervp_platform_controller_api.h"

#include "ervp_misc_util.h"
#include "ervp_matrix.h"
#include "ervp_matrix_op_sw.h"
#include "ervp_matrix_element.h"
#include "ervp_special_matrix_op.h"
#include "starc.h"
#include "starc_support.h"

#include "test_matrix.h"
#include "ervp_assert.h"

// #define TEST1
#define TEST2
// #define TEST3
// #define TEST4

#ifdef TEST1
#define NUM_TEST 1
#define NUM_LAYER_INPUT 4
#define NUM_LAYER_OUTPUT 4
#define NUM_STEP 4
#define THRESHOLD 60
#endif

#ifdef TEST2
#define NUM_TEST 3
#define NUM_LAYER_INPUT 20
#define NUM_LAYER_OUTPUT 9
#define NUM_STEP 9
#define THRESHOLD 100
#endif

#ifdef TEST3
#define NUM_TEST 10
#define NUM_LAYER_INPUT 30
#define NUM_LAYER_OUTPUT 9
#define NUM_STEP 2
#define THRESHOLD 300
#endif

#ifdef TEST4
#define NUM_TEST 10
#define NUM_LAYER_INPUT 230
#define NUM_LAYER_OUTPUT 19
#define NUM_STEP 10
#define THRESHOLD 300
#endif

int PRINT_MATRIX = 0;

ErvpMatrixInfo *spikein_info = NULL;
ErvpMatrixInfo *weight_info = NULL;
ErvpMatrixInfo *spikeout_info = NULL;
ErvpMatrixInfo *ref_potential_info = NULL;
ErvpMatrixInfo *ref_spikeout_info = NULL;

void starc_forward_ref(const starc_hwinfo_t *hwinfo, const ervp_starc_option_t *options, const ErvpMatrixInfo *spikein_info, const ErvpMatrixInfo *weight_info, ErvpMatrixInfo *spikeout_info, unsigned int option_value)
{
  static ErvpMatrixInfo *temp_info = NULL;
  if (temp_info == NULL)
    temp_info = matrix_alloc(MATRIX_DATATYPE_SINT08, NUM_LAYER_INPUT, NUM_LAYER_OUTPUT);
  if (PRINT_MATRIX)
  {
    matrix_print(spikein_info);
    matrix_print(weight_info);
  }

  assert(spikein_info->num_row == spikeout_info->num_row);
  assert(spikein_info->num_col == weight_info->num_col);
  assert(weight_info->num_row == spikeout_info->num_col);

  matrix_transpose_sw(weight_info, temp_info, 0);
  matrix_mult_sw(spikein_info, temp_info, ref_potential_info, 0);
  if (PRINT_MATRIX)
    matrix_print(ref_potential_info);

  int num_step = spikeout_info->num_row;
  int num_output = spikeout_info->num_col;
  int cap_half = hwinfo->capacitance >> 1;
  for (int i = 0; i < num_step; i++)
    for (int j = 0; j < num_output; j++)
    {
      int potential = matrix_read_fixed_element(ref_potential_info, i, j);
      int spike = 0;
      if (potential >= options->threshold)
      {
        spike = 1;
        if (options->neuron_reset_type == NEURON_RESET_TYPE_SOFT)
          potential -= options->threshold;
        else
          potential = 0;
        matrix_write_fixed_element(ref_potential_info, i, j, potential);
      }
      matrix_write_fixed_element(spikeout_info, i, j, spike);
      if (i != (num_step - 1))
      {
        int acc = matrix_read_fixed_element(ref_potential_info, i + 1, j);
        potential += acc;
        matrix_write_fixed_element(ref_potential_info, i + 1, j, potential);
      }
    }
  if (PRINT_MATRIX)
  {
    matrix_print(ref_potential_info);
    matrix_print(spikeout_info);
  }
}

void clip_weight(const starc_hwinfo_t *hwinfo, ErvpMatrixInfo *weight_info)
{
  int max_value = (1 << (hwinfo->bw_weight - 1)) - 1;
  int min_value = -max_value;
  for (int i = 0; i < weight_info->num_row; i++)
    for (int j = 0; j < weight_info->num_col; j++)
    {
      int weight = matrix_read_fixed_element(weight_info, i, j);
      weight = CLIP(weight, min_value, max_value);
      matrix_write_fixed_element(weight_info, i, j, weight);
    }
}

int main()
{
  if (EXCLUSIVE_ID == 0)
  {
    if (is_sim())
      PRINT_MATRIX = 0;
    spikein_info = matrix_alloc(MATRIX_DATATYPE_UINT01, NUM_STEP, NUM_LAYER_INPUT);
    weight_info = matrix_alloc(MATRIX_DATATYPE_SINT08, NUM_LAYER_OUTPUT, NUM_LAYER_INPUT);
    spikeout_info = matrix_alloc(MATRIX_DATATYPE_SINT08, NUM_STEP, NUM_LAYER_OUTPUT);
    ref_potential_info = matrix_alloc(MATRIX_DATATYPE_SINT32, NUM_STEP, NUM_LAYER_OUTPUT);
    ref_spikeout_info = matrix_alloc(MATRIX_DATATYPE_SINT08, NUM_STEP, NUM_LAYER_OUTPUT);

    //
    ervp_starc_option_t starc_options;
    starc_supply_t *starc_supply;

    starc_options.num_step_merged_m1 = 0;
    starc_options.neuron_reset_type = NEURON_RESET_TYPE_SOFT;
    starc_options.opcode = 0;
    starc_options.threshold = THRESHOLD;

    for (int i = 0; i < NUM_TEST; i = i + 1)
    {
      generate_test_matrix(spikein_info, i);
      spikein_info->is_binary = 1;
      generate_test_matrix(weight_info, i + 1);
      clip_weight(i_neumix00_info, weight_info);
      starc_forward_ref(i_neumix00_info, &starc_options, spikein_info, weight_info, ref_spikeout_info, 0);
      starc_supply = starc_supply_generate(i_neumix00_info, weight_info, &starc_options);
      ervp_hwtask_busy_fx_t hwtask_busy_fx;
      hwtask_busy_fx = starc_start(NULL, i_neumix00_info, &starc_options, starc_supply, spikein_info, spikeout_info, 0);
      hwtask_wait_complete(hwtask_busy_fx);
      if (PRINT_MATRIX)
        matrix_print(spikeout_info);
      require_pass_fail(matrix_compare_one_by_one(spikeout_info, ref_spikeout_info, 0, 1));
    }
  }

  return 0;
}
