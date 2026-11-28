import OMAReductions.R_arxiv_2009_03418_R1

-- Step arxiv-2009.03418.R1.H2: hypothesis H2 of reduction arxiv-2009.03418.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_arxiv_2009_03418_R1.H2 := by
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
