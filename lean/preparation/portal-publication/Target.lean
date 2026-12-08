import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Algebra.Polynomial.Div

/-- The Mittag–Leffler polynomials from (12.4) and (12.5). -/
noncomputable def DencilEndpointCoefficients.g : ℕ → Polynomial ℚ
  | 0 => 1
  | 1 => 2 * Polynomial.X
  | n + 2 =>
      Polynomial.C (1 / ((n : ℚ) + 2)) *
        (2 * Polynomial.X * g (n + 1) + Polynomial.C (n : ℚ) * g n)

/-- The rising factorial divided by its index factorial, from (12.4). -/
noncomputable def DencilEndpointCoefficients.h : ℕ → Polynomial ℚ
  | 0 => 1
  | n + 1 =>
      Polynomial.C (1 / ((n : ℚ) + 1)) *
        (Polynomial.X + Polynomial.C (n : ℚ)) * h n

/-- The right-hand side of (12.10), in the parameter a. -/
noncomputable def DencilEndpointCoefficients.B (n : ℕ) : Polynomial ℚ :=
  let a := Polynomial.X
  let u := g n
  let v := Polynomial.C ((n : ℚ) - 1) * g (n - 1)
  let nPoly := Polynomial.C (n : ℚ)
  nPoly ^ 2 * u ^ 2 - 2 * a * u * v - v ^ 2 -
    2 * h n * (nPoly ^ 2 * u - (a + nPoly) * v)

/-- Proposition 12.5 shows that this monic division is exact for odd n at least three. -/
noncomputable def DencilEndpointCoefficients.C (n : ℕ) : Polynomial ℚ :=
  let t := Polynomial.X
  ((B n).comp (1 + t)).divByMonic (t * (1 + t) ^ 3)

/-- Dencil, arXiv:2612.04540v1, Section 24, the question following Conjecture 24.1. -/
def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ), Odd n → 3 ≤ n → 1 ≤ k → k ≤ 2 * n - 4 →
    0 < (DencilEndpointCoefficients.C n).coeff k
