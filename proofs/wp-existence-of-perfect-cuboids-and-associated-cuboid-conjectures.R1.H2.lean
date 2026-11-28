import OMAReductions.R_wp_existence_of_perfect_cuboids_and_associated_cuboid_conjectures_R1

-- Step wp-existence-of-perfect-cuboids-and-associated-cuboid-conjectures.R1.H2: hypothesis H2 of reduction wp-existence-of-perfect-cuboids-and-associated-cuboid-conjectures.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_wp_existence_of_perfect_cuboids_and_associated_cuboid_conjectures_R1.H2 := by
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
