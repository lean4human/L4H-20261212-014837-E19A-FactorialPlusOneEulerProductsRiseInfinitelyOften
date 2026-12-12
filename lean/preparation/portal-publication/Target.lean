import Mathlib

def wishpool_target_prop : Prop :=
  let H (m : ℕ) : ℝ :=
    Finset.prod m.primeFactors (fun p => (p : ℝ) / ((p : ℝ) - 1))
  ∀ N : ℕ, ∃ n : ℕ, N < n ∧
    H (n.factorial + 1) < H ((n + 1).factorial + 1)
