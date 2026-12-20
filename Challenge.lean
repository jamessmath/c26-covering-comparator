import Init

/- Comparator specification only. This file is never imported by the proof.
   A block is a Boolean membership predicate on the 26 points. -/
namespace Review26

def CoversWith (b : Nat) : Prop :=
  ∃ blocks : Fin b → Fin 26 → Bool,
    (∀ i, ((List.finRange 26).filter (blocks i)).length = 9) ∧
    (∀ x y z : Fin 26, x ≠ y → x ≠ z → y ≠ z →
      ∃ i, blocks i x = true ∧ blocks i y = true ∧ blocks i z = true)

-- The placeholder is the challenge posed to the separate solution.
theorem exactCover : CoversWith 39 ∧ ∀ b : Nat, b ≤ 38 → ¬ CoversWith b := by
  sorry

end Review26
