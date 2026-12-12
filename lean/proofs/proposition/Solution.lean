-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Contextuality.SteeringEllipsoidFThreeThreshold

open Matrix
open scoped BigOperators ComplexOrder Kronecker

open D5.S3.Quantum.Contextuality.SteeringEllipsoidFThreeThreshold
  (centreB fThreeValues fThree claim result)
open D5.S3.Quantum.Entanglement.SteeringEllipsoidFullyEntangledFraction
  (pauli blochA blochB corr vlen vlen_nonneg)
open D5.S3.Quantum.Entanglement.SteeringEllipsoidCHSH (vlen_sq)
open D5.S3.QuantumChannels.PauliThreeWeightBayesianInverseUniqueness (spin)

private theorem fThreePauli_eq (i : Fin 3) : pauli i = fThreePauli i := by
  fin_cases i <;> rfl

private theorem fThreeSpin_eq (v : FThreeDirection) : spin v = fThreeSpin v := by
  unfold spin fThreeSpin
  apply Finset.sum_congr rfl
  intro i _
  fin_cases i <;> rfl

private theorem fThreeLength_eq (v : FThreeDirection) : vlen v = fThreeLength v := by
  unfold fThreeLength
  calc
    vlen v = Real.sqrt (vlen v ^ 2) := (Real.sqrt_sq (vlen_nonneg v)).symm
    _ = Real.sqrt (∑ i, v i ^ 2) := by
      simp only [vlen_sq, dotProduct, ← pow_two]

private theorem fThreeBlochA_eq (ρ : FThreeTwoQubit) : blochA ρ = fThreeBlochA ρ := by
  funext i
  exact congrArg (fun P : FThreeQubit => (trace (ρ * (P ⊗ₖ (1 : FThreeQubit)))).re)
    (fThreePauli_eq i)

private theorem fThreeBlochB_eq (ρ : FThreeTwoQubit) : blochB ρ = fThreeBlochB ρ := by
  funext j
  exact congrArg (fun P : FThreeQubit => (trace (ρ * ((1 : FThreeQubit) ⊗ₖ P))).re)
    (fThreePauli_eq j)

private theorem fThreeCorrelation_eq (ρ : FThreeTwoQubit) : corr ρ = fThreeCorrelation ρ := by
  funext i j
  exact congrArg₂ (fun P Q : FThreeQubit => (trace (ρ * (P ⊗ₖ Q))).re)
    (fThreePauli_eq i) (fThreePauli_eq j)

private theorem fThreeCentreB_eq (ρ : FThreeTwoQubit) : centreB ρ = fThreeCentreB ρ := by
  simp only [centreB, fThreeCentreB, fThreeLength_eq, fThreeBlochA_eq, fThreeBlochB_eq,
    fThreeCorrelation_eq]

private theorem fThreeSteeringValue_eq (ρ : FThreeTwoQubit) : fThree ρ = fThreeSteeringValue ρ := by
  simp only [fThree, fThreeValues, fThreeSteeringValue, fThreeLength_eq, fThreeSpin_eq]

theorem wishpool_solution : wishpool_target_prop := by
  have upstreamProof := result
  unfold claim at upstreamProof
  obtain ⟨upperBound, sharpness⟩ := upstreamProof
  unfold wishpool_target_prop
  constructor
  · intro ρ hρ htrace
    simpa only [fThreeSteeringValue_eq, fThreeLength_eq, fThreeCentreB_eq] using
      upperBound ρ hρ htrace
  · intro t ht₀ ht₁
    obtain ⟨ρ, hρ, htrace, hcentre, hviolation⟩ := sharpness t ht₀ ht₁
    exact ⟨ρ, hρ, htrace,
      by simpa only [fThreeLength_eq, fThreeCentreB_eq] using hcentre,
      by simpa only [fThreeSteeringValue_eq] using hviolation⟩
