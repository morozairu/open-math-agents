import OMAReductions.R_opg_strange_series_R1

-- Step opg-strange-series.R1.H2: hypothesis H2 of reduction opg-strange-series.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_opg_strange_series_R1.H2 := by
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
