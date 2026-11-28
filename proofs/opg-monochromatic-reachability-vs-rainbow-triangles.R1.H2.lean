import OMAReductions.R_opg_monochromatic_reachability_vs_rainbow_triangles_R1

-- Step opg-monochromatic-reachability-vs-rainbow-triangles.R1.H2: hypothesis H2 of reduction opg-monochromatic-reachability-vs-rainbow-triangles.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_opg_monochromatic_reachability_vs_rainbow_triangles_R1.H2 := by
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
