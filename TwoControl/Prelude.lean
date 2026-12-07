module

public import Mathlib.Basic.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Data.Matrix.Basic
public import Mathlib.LinearAlgebra.Matrix.Kronecker
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.LinearAlgebra.Matrix.Hadamard
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle

@[expose] public section

attribute [simp] Matrix.star_eq_conjTranspose Matrix.vecHead Matrix.vecTail

open scoped ComplexOrder

namespace TwoControl

/-! ## Type aliases for fixed-size complex matrices -/

abbrev Mat (n m : ℕ) := Matrix (Fin n) (Fin m) ℂ
abbrev Square (n : ℕ) := Mat n n
abbrev Vec (n : ℕ) := Fin n → ℂ

/-! ## Notation for conjugate transpose -/

scoped postfix:max "†" => Matrix.conjTranspose

/-! ## Kronecker product -/

/-- Kronecker product of square matrices, reindexed from `Fin m × Fin n` to `Fin (m * n)`. -/
noncomputable def kron (A : Square m) (B : Square n) : Square (m * n) :=
  Matrix.reindex finProdFinEquiv finProdFinEquiv
    (Matrix.kroneckerMap (· * ·) A B)

scoped infixl:71 " ⊗ₖ " => kron

end TwoControl
