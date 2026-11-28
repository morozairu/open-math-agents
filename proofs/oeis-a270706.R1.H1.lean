import OMAReductions.R_oeis_a270706_R1

-- Step oeis-a270706.R1.H1: hypothesis H1 of reduction oeis-a270706.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_oeis_a270706_R1.H1 := by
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
