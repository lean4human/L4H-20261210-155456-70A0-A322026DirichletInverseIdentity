import Mathlib

open scoped BigOperators

/-- Count pairs of exponents whose corresponding 3-smooth number is at most the bound. -/
private def A322026.latticeCount (bound : ℕ) : ℤ :=
  ((Finset.filter (fun ij : ℕ × ℕ => 2 ^ ij.1 * 3 ^ ij.2 ≤ bound)
    (Finset.Icc 0 bound ×ˢ Finset.Icc 0 bound)).card : ℤ)

private def A322026.aValue (n : ℕ) : ℤ :=
  if n = 0 then 0 else
    A322026.latticeCount (2 ^ n.factorization 2 * 3 ^ n.factorization 3)

/-- The A071521 count at the A065331 divisor of a positive index. -/
def A322026.a : ArithmeticFunction ℤ :=
  { toFun := A322026.aValue
    map_zero' := by simp [A322026.aValue] }

private theorem A322026.a_one : A322026.a 1 = 1 := by
  change A322026.aValue 1 = 1
  have hCount : A322026.latticeCount 1 = 1 := by decide
  norm_num [A322026.aValue, hCount]

private noncomputable def A322026.aInv : Invertible (A322026.a 1) :=
  A322026.a_one ▸ invertibleOne

/-- The integer Dirichlet inverse of A322026. -/
noncomputable def A322026.b : ArithmeticFunction ℤ :=
  ArithmeticFunction.dirichletInverse A322026.a A322026.aInv

/-- The OEIS identity at every positive index. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    A322026.a n = A322026.a (25 * n) + A322026.b (25 * n)
