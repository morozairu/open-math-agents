import OMAReductions.R_mo_280192_R1

-- Step mo-280192.R1.H2: hypothesis H2 of reduction mo-280192.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_mo_280192_R1.H2 := by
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
