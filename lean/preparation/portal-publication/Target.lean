import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.ExpLog.Basic

open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

def wishpool_target_prop : Prop :=
  let qubitIdentity : Matrix (Fin 2) (Fin 2) ℂ := 1
  let jointMatrix (dimension : ℕ) :=
    Matrix (Fin (dimension + 1) × Fin 2) (Fin (dimension + 1) × Fin 2) ℂ
  let isDensity {n : Type} [Fintype n] (ρ : Matrix n n ℂ) : Prop :=
    ρ.PosSemidef ∧ Matrix.trace ρ = 1
  let auxiliaryMarginal {n : Type} (ρ : Matrix (n × Fin 2) (n × Fin 2) ℂ) :
      Matrix n n ℂ :=
    fun i j => ∑ a : Fin 2, ρ (i, a) (j, a)
  let qubitMarginal {n : Type} [Fintype n] (ρ : Matrix (n × Fin 2) (n × Fin 2) ℂ) :
      Matrix (Fin 2) (Fin 2) ℂ :=
    fun a b => ∑ i : n, ρ (i, a) (i, b)
  let productWithQubit {n : Type} (X : Matrix n n ℂ) (Y : Matrix (Fin 2) (Fin 2) ℂ) :
      Matrix (n × Fin 2) (n × Fin 2) ℂ :=
    fun i j => X i.1 j.1 * Y i.2 j.2
  let depolarized {n : Type} (ρ : Matrix (n × Fin 2) (n × Fin 2) ℂ) :
      Matrix (n × Fin 2) (n × Fin 2) ℂ :=
    (1 / 2 : ℂ) • ρ +
      (1 / 2 : ℂ) • productWithQubit (auxiliaryMarginal ρ) ((1 / 2 : ℂ) • qubitIdentity)
  let supportContained {n : Type} [Fintype n] (ρ σ : Matrix n n ℂ) : Prop :=
    ∀ v : n → ℂ, Matrix.mulVec σ v = 0 → Matrix.mulVec ρ v = 0
  let finiteRelativeEntropy {n : Type} [Fintype n] [DecidableEq n]
      (ρ σ : Matrix n n ℂ) : ℝ :=
    let X := CStarMatrix.ofMatrix ρ
    let Y := CStarMatrix.ofMatrix σ
    (Matrix.trace (X * (CFC.log X - CFC.log Y))).re
  let mutualInformation {n : Type} [Fintype n] [DecidableEq n]
      (ρ : Matrix (n × Fin 2) (n × Fin 2) ℂ) : ℝ :=
    finiteRelativeEntropy ρ (productWithQubit (auxiliaryMarginal ρ) (qubitMarginal ρ))
  let completeRatios : Set ℝ :=
    {ratio | ∃ (dimension : ℕ) (ρ σ : jointMatrix dimension),
      isDensity ρ ∧ isDensity σ ∧ auxiliaryMarginal ρ = auxiliaryMarginal σ ∧
      supportContained ρ σ ∧ 0 < finiteRelativeEntropy ρ σ ∧
      ratio = finiteRelativeEntropy (depolarized ρ) (depolarized σ) /
        finiteRelativeEntropy ρ σ}
  let mutualInformationRatios : Set ℝ :=
    {ratio | ∃ (dimension : ℕ) (ρ : jointMatrix dimension),
      isDensity ρ ∧ 0 < mutualInformation ρ ∧
      ratio = mutualInformation (depolarized ρ) / mutualInformation ρ}
  sSup (insert 0 mutualInformationRatios) < sSup (insert 0 completeRatios)
