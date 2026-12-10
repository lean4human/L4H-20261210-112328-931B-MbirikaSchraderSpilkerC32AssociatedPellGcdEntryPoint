import Mathlib

/-- The associated Pell sequence in Definition 3. -/
def mbirikaAssociatedPell : Nat -> Nat
  | 0 => 1
  | 1 => 1
  | n + 2 => 2 * mbirikaAssociatedPell (n + 1) + mbirikaAssociatedPell n

/-- Conjecture 32 with the entry point expressed as a least positive index. -/
def wishpool_target_prop : Prop := ∀ k : ℕ, 1 ≤ k →
  (1 < Nat.gcd (mbirikaAssociatedPell k) k ↔
    ∃ p : ℕ, p.Prime ∧ p ∣ k ∧ ∃ r : ℕ,
      0 < r ∧ p ∣ mbirikaAssociatedPell r ∧
        (∀ s : ℕ, 0 < s → s < r → ¬ p ∣ mbirikaAssociatedPell s) ∧ r ∣ k)
