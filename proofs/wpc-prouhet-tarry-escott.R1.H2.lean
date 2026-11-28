import OMAReductions.R_wpc_prouhet_tarry_escott_R1

-- Step wpc-prouhet-tarry-escott.R1.H2: hypothesis H2 of reduction wpc-prouhet-tarry-escott.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_wpc_prouhet_tarry_escott_R1.H2 := by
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
