import Mathlib

open Filter MeasureTheory
open scoped BigOperators ENNReal

private abbrev Erdos1144Prime := {p : ℕ // p.Prime}
private abbrev Erdos1144Sample := Erdos1144Prime → Bool

private noncomputable def erdos1144FairCoin : Measure Bool :=
  (1 / 2 : ℝ≥0∞) • Measure.dirac false + (1 / 2 : ℝ≥0∞) • Measure.dirac true

private noncomputable def erdos1144ProductLaw : Measure Erdos1144Sample :=
  Measure.infinitePi fun _ : Erdos1144Prime => erdos1144FairCoin

private noncomputable def erdos1144Value (ω : Erdos1144Sample) (n : ℕ) : ℝ :=
  ∏ p ∈ n.primeFactors.attach,
    (if ω ⟨p.val, Nat.prime_of_mem_primeFactors p.property⟩ then (1 : ℝ) else -1) ^
      n.factorization p.val

private noncomputable def erdos1144NormalizedSum (ω : Erdos1144Sample) (N : ℕ) : ℝ :=
  (∑ k ∈ Finset.range N, erdos1144Value ω (k + 1)) / Real.sqrt (N : ℝ)

def wishpool_target_prop : Prop :=
  ∀ᵐ ω ∂erdos1144ProductLaw,
    limsup (fun N : ℕ => (|erdos1144NormalizedSum ω N| : EReal)) atTop = ⊤
