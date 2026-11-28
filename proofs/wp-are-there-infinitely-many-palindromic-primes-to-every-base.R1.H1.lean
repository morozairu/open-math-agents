import OMAReductions.R_wp_are_there_infinitely_many_palindromic_primes_to_every_base_R1

-- Step wp-are-there-infinitely-many-palindromic-primes-to-every-base.R1.H1: hypothesis H1 of reduction wp-are-there-infinitely-many-palindromic-primes-to-every-base.R1
-- Credit: @morozairu
theorem OMA.solution : OMA.R_wp_are_there_infinitely_many_palindromic_primes_to_every_base_R1.H1 := by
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
