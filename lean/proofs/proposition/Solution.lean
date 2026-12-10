-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Contextuality.SteeringEllipsoidFThreeThreshold

open D5.S3.Quantum.Contextuality.SteeringEllipsoidFThreeThreshold
  (centreB fThreeValues fThree claim result)
open D5.S3.Quantum.Entanglement.SteeringEllipsoidFullyEntangledFraction
  (pauli blochA blochB corr vlen)
open D5.S3.QuantumChannels.PauliThreeWeightBayesianInverseUniqueness (spin)

private theorem fThreePauli_eq (i : Fin 3) : pauli i = fThreePauli i := by
  fin_cases i <;> rfl

private theorem fThreeSpin_eq (v : FThreeDirection) : spin v = fThreeSpin v := by
  unfold spin fThreeSpin
  apply Finset.sum_congr rfl
  intro i _
  fin_cases i <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, fThreeSteeringValue, fThreeCentreB, fThreeLength,
    fThreeBlochA, fThreeBlochB, fThreeCorrelation, claim, fThree, fThreeValues,
    centreB, vlen, blochA, blochB, corr, fThreePauli_eq, fThreeSpin_eq] using result
