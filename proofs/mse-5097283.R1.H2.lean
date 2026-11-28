import OMAReductions.R_mse_5097283_R1

-- Step mse-5097283.R1.H2: hypothesis H2 of reduction mse-5097283.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_mse_5097283_R1.H2 := by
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
