import Mathlib

open Matrix
open scoped BigOperators ComplexOrder Kronecker

abbrev FThreeQubit := Matrix (Fin 2) (Fin 2) ℂ
abbrev FThreeTwoQubit := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ
abbrev FThreeDirection := Fin 3 → ℝ

/-- The Pauli matrices in X, Y, Z order. -/
noncomputable def fThreePauli (i : Fin 3) : FThreeQubit :=
  let X : FThreeQubit := !![0, 1; 1, 0]
  let Z : FThreeQubit := !![1, 0; 0, -1]
  ![X, Complex.I • (X * Z), Z] i

noncomputable def fThreeLength (v : FThreeDirection) : ℝ :=
  Real.sqrt (∑ i, v i ^ 2)

noncomputable def fThreeBlochA (ρ : FThreeTwoQubit) (i : Fin 3) : ℝ :=
  (trace (ρ * (fThreePauli i ⊗ₖ (1 : FThreeQubit)))).re

noncomputable def fThreeBlochB (ρ : FThreeTwoQubit) (j : Fin 3) : ℝ :=
  (trace (ρ * ((1 : FThreeQubit) ⊗ₖ fThreePauli j))).re

noncomputable def fThreeCorrelation (ρ : FThreeTwoQubit) (i j : Fin 3) : ℝ :=
  (trace (ρ * (fThreePauli i ⊗ₖ fThreePauli j))).re

/-- Bob's centre is his marginal Bloch vector when Alice's marginal is pure. -/
noncomputable def fThreeCentreB (ρ : FThreeTwoQubit) : FThreeDirection :=
  if fThreeLength (fThreeBlochA ρ) = 1 then fThreeBlochB ρ
  else fun j => (fThreeBlochB ρ j - ∑ i, fThreeCorrelation ρ i j * fThreeBlochA ρ i) /
    (1 - fThreeLength (fThreeBlochA ρ) ^ 2)

noncomputable def fThreeSpin (v : FThreeDirection) : FThreeQubit :=
  ∑ i, (v i : ℂ) • fThreePauli i

/-- Optimize over three unit Alice directions and an orthonormal Bob frame. -/
noncomputable def fThreeSteeringValue (ρ : FThreeTwoQubit) : ℝ :=
  sSup {r : ℝ | ∃ α β : Fin 3 → FThreeDirection,
    (∀ i, fThreeLength (α i) = 1) ∧
    (∀ i j, β i ⬝ᵥ β j = if i = j then 1 else 0) ∧
    r = ‖∑ i, trace (ρ * (fThreeSpin (α i) ⊗ₖ fThreeSpin (β i)))‖ / Real.sqrt 3}

/-- The F₃ part of the QSE conjecture, with sharpness of the violation cutoff. -/
def wishpool_target_prop : Prop :=
  (∀ ρ : FThreeTwoQubit, ρ.PosSemidef → trace ρ = 1 →
    fThreeSteeringValue ρ ≤ max (Real.sqrt (3 * (1 - fThreeLength (fThreeCentreB ρ)))) 1) ∧
  (∀ t : ℝ, 0 ≤ t → t < 2 / 3 → ∃ ρ : FThreeTwoQubit,
    ρ.PosSemidef ∧ trace ρ = 1 ∧ fThreeLength (fThreeCentreB ρ) = t ∧ 1 < fThreeSteeringValue ρ)
