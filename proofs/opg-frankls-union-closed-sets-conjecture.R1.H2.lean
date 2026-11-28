import OMAReductions.R_opg_frankls_union_closed_sets_conjecture_R1

-- Step opg-frankls-union-closed-sets-conjecture.R1.H2: hypothesis H2 of reduction opg-frankls-union-closed-sets-conjecture.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_opg_frankls_union_closed_sets_conjecture_R1.H2 := by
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
