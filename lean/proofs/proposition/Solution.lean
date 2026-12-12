-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Invariants.MbirikaAssociatedPellGcdEntryPointRefutation

open D5.S1.Recurrence.PellCompanionGcd (Q)
open D5.S1.Recurrence.Invariants.MbirikaAssociatedPellGcdEntryPointRefutation (claim result)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  first
  | -- Transfer the upstream result by proving equality of the two sequences.
    have consecutive (n : ℕ) :
        mbirikaAssociatedPell n = Q n ∧ mbirikaAssociatedPell (n + 1) = Q (n + 1) := by
      induction n with
      | zero => exact ⟨by decide, by decide⟩
      | succ n ih =>
        refine ⟨ih.2, ?_⟩
        calc
          mbirikaAssociatedPell (n + 2) =
              2 * mbirikaAssociatedPell (n + 1) + mbirikaAssociatedPell n := by
            simp only [mbirikaAssociatedPell]
          _ = 2 * Q (n + 1) + Q n := by rw [ih.1, ih.2]
          _ = Q (n + 2) := by simp only [Q] <;> ring
    have sequenceEq (n : ℕ) : mbirikaAssociatedPell n = Q n := (consecutive n).1
    simpa only [wishpool_target_prop, claim, sequenceEq] using result
  | -- Transfer the values used in the upstream counterexample at k = 12.
    intro h
    have valueOne : mbirikaAssociatedPell 1 = Q 1 := by decide
    have valueTwo : mbirikaAssociatedPell 2 = Q 2 := by decide
    have valueTwelve : mbirikaAssociatedPell 12 = Q 12 := by decide
    have hiff := h 12 (by decide)
    have hgcd : 1 < Nat.gcd (mbirikaAssociatedPell 12) 12 := by
      apply hiff.mpr
      refine ⟨3, by decide, by decide, 2, by decide, ?_, ?_, by decide⟩
      · simpa only [valueTwo] using (by decide : 3 ∣ Q 2)
      · intro s hs hlt
        have hs_one : s = 1 := by omega
        subst s
        simpa only [valueOne] using (by decide : ¬ (3 ∣ Q 1))
    exact (by decide : ¬ (1 < Nat.gcd (Q 12) 12)) (by simpa only [valueTwelve] using hgcd)
