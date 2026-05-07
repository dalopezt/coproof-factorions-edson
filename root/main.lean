import «solutions_bounded».«main»
import «exhaustive_verification».«main»
import Definitions
theorem root : {n : ℕ | digitFactorialSum n = n} = {1, 2, 145, 40585} := by
  ext n
  simp only [Set.mem_setOf_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · intro h
    have hbound := solutions_bounded n h
    exact (exhaustive_verification n hbound).mp h
  · intro h
    have hbound : n ≤ 7 * Nat.factorial 9 := by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at *
      rcases h with rfl | rfl | rfl | rfl <;> norm_num [Nat.factorial]
    exact (exhaustive_verification n hbound).mpr h
