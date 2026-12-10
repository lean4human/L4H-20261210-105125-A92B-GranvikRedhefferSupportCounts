import Mathlib

open Finset

abbrev granvikIndex (n : ℕ) := ↥(Icc 1 n)

def granvikB (n : ℕ) : Matrix (granvikIndex n) (granvikIndex n) ℕ := fun i j =>
  if (j.1 = 1 ∨ i.1 ∣ j.1) ∧ ¬(i.1 = n ∧ j.1 = n) then 1 else 0

noncomputable def granvikContributingPositions (n : ℕ) : Finset (granvikIndex n × granvikIndex n) := by
  classical
  exact univ.filter fun p => ∃ σ : Equiv.Perm (granvikIndex n),
    σ p.1 = p.2 ∧ ∀ k, granvikB n k (σ k) = 1

noncomputable def granvikA (n : ℕ) : ℕ := (granvikContributingPositions n).card

def wishpool_target_prop : Prop :=
  granvikA 11 = 11 ∧ granvikA 12 = 23 ∧ granvikA 13 = 13 ∧ granvikA 14 = 18 ∧
  granvikA 15 = 19 ∧ granvikA 16 = 25 ∧ granvikA 17 = 17 ∧ granvikA 18 = 29 ∧
  granvikA 19 = 19 ∧ granvikA 20 = 30 ∧ granvikA 21 = 26 ∧ granvikA 22 = 26 ∧
  granvikA 23 = 23 ∧ granvikA 24 = 45 ∧ granvikA 25 = 27 ∧ granvikA 26 = 30 ∧
  granvikA 27 = 32 ∧ granvikA 28 = 39 ∧ granvikA 29 = 29 ∧ granvikA 30 = 48
