import C26Lean.Theorem2

namespace Review26

def CoversWith (b : Nat) : Prop :=
  ∃ blocks : Fin b → Fin 26 → Bool,
    (∀ i, ((List.finRange 26).filter (blocks i)).length = 9) ∧
    (∀ x y z : Fin 26, x ≠ y → x ≠ z → y ≠ z →
      ∃ i, blocks i x = true ∧ blocks i y = true ∧ blocks i z = true)

theorem exactCover : CoversWith 39 ∧ ∀ b : Nat, b ≤ 38 → ¬ CoversWith b := by
  obtain ⟨hex, hno⟩ := C26.C26_9_3_eq_39
  constructor
  · obtain ⟨C⟩ := hex
    exact ⟨C.blocks, C.card_eq, C.covers⟩
  · intro b hb h
    obtain ⟨blocks, hcard, hcov⟩ := h
    exact hno b hb ⟨⟨blocks, hcard, hcov⟩⟩

end Review26
#print axioms Review26.exactCover
