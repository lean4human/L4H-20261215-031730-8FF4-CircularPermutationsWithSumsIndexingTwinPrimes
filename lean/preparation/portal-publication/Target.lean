import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    ∃ perm : Equiv.Perm (Fin (n + 1)),
      ∀ i : Fin (n + 1),
        let next : Fin (n + 1) := ⟨(i.val + 1) % (n + 1), Nat.mod_lt _ (Nat.succ_pos n)⟩
        let k : ℕ := (perm i).val + (perm next).val
        0 < k ∧ Nat.Prime (6 * k - 1) ∧ Nat.Prime (6 * k + 1)
