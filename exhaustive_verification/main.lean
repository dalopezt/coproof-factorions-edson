import Definitions

theorem exhaustive_verification : ∀ n : ℕ, n ≤ 7 * Nat.factorial 9 →
    (digitFactorialSum n = n ↔ n ∈ ({1, 2, 145, 40585} : Set ℕ)) := by
  sorry
