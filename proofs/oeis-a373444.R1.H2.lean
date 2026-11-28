import OMAReductions.R_oeis_a373444_R1

-- Step oeis-a373444.R1.H2: hypothesis H2 of reduction oeis-a373444.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_oeis_a373444_R1.H2 := by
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
