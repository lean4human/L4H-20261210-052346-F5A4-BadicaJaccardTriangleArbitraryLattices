import Mathlib

universe u

/-- The generalized Jaccard distance in equation (17). -/
noncomputable def BadicaJaccard.distance {L : Type u} [Lattice L]
    (f : L → ℝ) (A B : L) : ℝ :=
  1 - f (A ⊓ B) / f (A ⊔ B)

/-- Strict positivity and submodularity of the logarithm, as in Definition 3(iv). -/
def BadicaJaccard.logSubmodular {L : Type u} [Lattice L] (f : L → ℝ) : Prop :=
  (∀ X : L, 0 < f X) ∧
    ∀ X Y : L, Real.log (f (X ⊔ Y)) + Real.log (f (X ⊓ Y)) ≤
      Real.log (f X) + Real.log (f Y)

/-- The triangle inequality on arbitrary lattices asked in the second bullet of §8. -/
def wishpool_target_prop : Prop :=
  ∀ (L : Type u) [Lattice L] (f : L → ℝ),
    (∀ X : L, 0 < f X) →
    Monotone f →
    (∀ X Y : L, f X + f Y ≤ f (X ⊔ Y) + f (X ⊓ Y)) →
    BadicaJaccard.logSubmodular f →
    ∀ A B C : L,
      BadicaJaccard.distance f A C ≤ BadicaJaccard.distance f A B + BadicaJaccard.distance f B C
