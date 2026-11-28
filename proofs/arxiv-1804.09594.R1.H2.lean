import OMAReductions.R_arxiv_1804_09594_R1

-- Step arxiv-1804.09594.R1.H2: hypothesis H2 of reduction arxiv-1804.09594.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_arxiv_1804_09594_R1.H2 := by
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
