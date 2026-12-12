-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.QuantumBounds.EnergyConstrainedDeterministicViolation

open scoped BigOperators
open D5.S3.QuantumBounds.EnergyConstrainedDeterministicViolation (claim probability result)
open D5.S3.Quantum.Information.PartialTraceMutualInformation (partialTraceRight)

set_option maxRecDepth 4096 in
theorem wishpool_solution : wishpool_target_prop := by
  intro ω hω hω'
  have witness := result
  unfold claim at witness
  obtain ⟨dp, ds, dm, shared, channel, ham, g, effect, hshared, htrace, hchannel,
    hham, hg, hground, hgap, heffect, hsum, henergy, hdet, hviol⟩ := witness ω hω hω'
  refine ⟨dp, ds, dm, shared, channel, ham, g, effect, hshared, htrace, ?_,
    hham, hg, hground, hgap, heffect, hsum, ?_, ?_, ?_⟩
  · intro x
    refine ⟨?_, (hchannel x).2⟩
    exact (hchannel x).1
  · intro x
    have hpartial : partialTraceRight shared =
        (fun i j => ∑ k : Fin dm, shared (i, k) (j, k)) := by
      ext i j
      simp [partialTraceRight, Matrix.sum_apply]
    change (Matrix.trace (ham * channel x
      (fun i j => ∑ k : Fin dm, shared (i, k) (j, k)))).re ≤ ω
    rw [← hpartial]
    exact henergy x
  · unfold probability D5.S3.Quantum.FiniteDimensional.bornProbability at hdet
    exact hdet
  · unfold probability D5.S3.Quantum.FiniteDimensional.bornProbability at hviol
    exact hviol
