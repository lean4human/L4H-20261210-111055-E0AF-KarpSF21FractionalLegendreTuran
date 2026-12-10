import Mathlib.Analysis.SpecialFunctions.OrdinaryHypergeometric

/-- Karp's SF21 Conjecture 4 on the real Gauss hypergeometric function. -/
def wishpool_target_prop : Prop :=
  ∀ (μ δ y : ℝ), 0 < μ → 0 < δ → δ < 1 → 0 < y → y < 1 →
    ordinaryHypergeometric (𝔸 := ℝ) (-μ) (1 + μ) 1 y ^ 2 >
      ordinaryHypergeometric (𝔸 := ℝ) (-μ - δ) (1 + μ + δ) 1 y *
        ordinaryHypergeometric (𝔸 := ℝ) (-μ + δ) (1 + μ - δ) 1 y
