import OMAReductions.R_opg_directed_cycle_of_length_twice_the_minimum_outdegree_R1

-- Step opg-directed-cycle-of-length-twice-the-minimum-outdegree.R1.H2: hypothesis H2 of reduction opg-directed-cycle-of-length-twice-the-minimum-outdegree.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_opg_directed_cycle_of_length_twice_the_minimum_outdegree_R1.H2 := by
  first
  | decide
  | simp
  | norm_num
  | linarith
  | positivity
  | ring
  | norm_num; simp
  | linarith; norm_num
  | simp; linarith
  | ring_nf; norm_num
