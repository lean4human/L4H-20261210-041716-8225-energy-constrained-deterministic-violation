import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder Matrix

private abbrev DavinoMatrixMap (A B : Type) :=
  Matrix A A ℂ →ₗ[ℂ] Matrix B B ℂ

/-- Tensoring a channel with the identity on the memory.
    Adapted from Alex Meiburg's Physlib MatrixMap.kron (Apache-2.0). -/
private noncomputable def davinoAmplify {A B C : Type}
    [Fintype A] [DecidableEq A] [Fintype B] [Fintype C] [DecidableEq C]
    (channel : DavinoMatrixMap A B) : DavinoMatrixMap (A × C) (B × C) :=
  let inputBasis := Matrix.stdBasis ℂ A A
  let outputBasis := Matrix.stdBasis ℂ B B
  let memoryBasis := Matrix.stdBasis ℂ C C
  let coefficients := LinearMap.toMatrix
    (Module.Basis.tensorProduct inputBasis memoryBasis) (Module.Basis.tensorProduct outputBasis memoryBasis)
    (TensorProduct.map channel (LinearMap.id : DavinoMatrixMap C C))
  let entries := Matrix.reindex
    (Equiv.prodProdProdComm B B C C) (Equiv.prodProdProdComm A A C C) coefficients
  Matrix.toLin (Matrix.stdBasis ℂ (A × C) (A × C))
    (Matrix.stdBasis ℂ (B × C) (B × C)) entries

private def davinoCompletelyPositive {dp ds : ℕ}
    (channel : DavinoMatrixMap (Fin dp) (Fin ds)) : Prop :=
  ∀ (n : ℕ) ⦃joint : Matrix (Fin dp × Fin n) (Fin dp × Fin n) ℂ⦄,
    joint.PosSemidef → (davinoAmplify (C := Fin n) channel joint).PosSemidef

private noncomputable def davinoPartialTrace {dp dm : ℕ}
    (shared : Matrix (Fin dp × Fin dm) (Fin dp × Fin dm) ℂ) :
    Matrix (Fin dp) (Fin dp) ℂ :=
  fun i j => ∑ k : Fin dm, shared (i, k) (j, k)

private noncomputable def davinoProbability {dp ds dm : ℕ}
    (shared : Matrix (Fin dp × Fin dm) (Fin dp × Fin dm) ℂ)
    (channel : Fin 2 → DavinoMatrixMap (Fin dp) (Fin ds))
    (effect : Fin 2 → Matrix (Fin ds × Fin dm) (Fin ds × Fin dm) ℂ)
    (b x : Fin 2) : ℝ :=
  (Matrix.trace (effect b * davinoAmplify (C := Fin dm) (channel x) shared)).re

def wishpool_target_prop : Prop :=
  ∀ ω : ℝ, 0 < ω → ω < 1 / 2 →
    ∃ (dp ds dm : ℕ) (shared : Matrix (Fin dp × Fin dm) (Fin dp × Fin dm) ℂ)
      (channel : Fin 2 → DavinoMatrixMap (Fin dp) (Fin ds))
      (ham : Matrix (Fin ds) (Fin ds) ℂ) (g : Fin ds → ℂ)
      (effect : Fin 2 → Matrix (Fin ds × Fin dm) (Fin ds × Fin dm) ℂ),
      shared.PosSemidef ∧ shared.trace = 1 ∧
      (∀ x, davinoCompletelyPositive (channel x) ∧
        ∀ rho, (channel x rho).trace = rho.trace) ∧
      ham.IsHermitian ∧ star g ⬝ᵥ g = 1 ∧ ham *ᵥ g = 0 ∧
      (ham - (1 - Matrix.vecMulVec g (star g))).PosSemidef ∧
      (∀ b, (effect b).PosSemidef) ∧ effect 0 + effect 1 = 1 ∧
      (∀ x, (Matrix.trace (ham * channel x (davinoPartialTrace shared))).re ≤ ω) ∧
      davinoProbability shared channel effect 0 0 = 1 ∧
      davinoProbability shared channel effect 0 1 - davinoProbability shared channel effect 1 1 <
        2 * (1 - 2 * ω) ^ 2 - 1
