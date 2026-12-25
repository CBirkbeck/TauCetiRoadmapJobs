Triage (claude) of REPORT-GeneralTheoryOfProcesses~6 at d92c37e
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, Layer 0, §0.3,
target 6 ("Vector measures with density (any measurable space, `B : E →L[ℝ] F →L[ℝ] G`)"). The
associativity clause carries one hypothesis only, the identity of pairings
`B₁ x (B₂ y z) = B₄ (B₃ x y) z`, and concludes
`∫ B₁(w, d(μ.withDensity v B₂)) = ∫ B₄(B₃ (w, v), dμ)`, named
`VectorMeasure.integral_withDensity_eq_integral`. Nothing in the target says that `v` is integrable
against `μ`, that `w` is integrable or measurable, or that a space is complete ("finite for
integrable `v`" qualifies the variation clause, not this one). The README is unchanged between the
reporter's commit `e671cef` and main `d92c37e` (only `PROGRESS.md` and `STATUS.md` differ).
`Suggested.lean` does not pin this statement; it pins the consumer
`stieltjesMeasureIic_stieltjesIntegral` with `[CompleteSpace G]` and integrability of `v`.

**Is completeness covered by the Conventions?** The "Values" convention says real Banach spaces
"elsewhere", but the same Conventions say a statement holding with fewer assumptions is made with
fewer, the target's own header gives the generality as bare pairings, and the roadmap writes
completeness where it is needed (§0.3 definition of `BoundedVariationOn.stieltjesMeasure`:
"complete normed additive group"; §4.1 target 7: "complete `G`"; §4.1 target 12: "`G`, `H`, `I`
complete"). So completeness is at best ambiguous here. The integrability hypotheses are missing
under every reading, and they decide the verdict.

**The pinned definitions, read.** In the pinned Mathlib,
`Mathlib/MeasureTheory/VectorMeasure/WithDensityVec.lean`: `μ.withDensity f B` is
`s ↦ ∫ᵛ x in s, f x ∂[B; μ]` if `μ.Integrable f` and the zero measure otherwise.
`Mathlib/MeasureTheory/VectorMeasure/Integral.lean`: `μ.Integrable f` is integrability against
`μ.variation`; the integral is `0` when the target space is not complete
(`integral_of_not_completeSpace`) and when the integrand is not integrable (`integral_undef`).

**Counterexamples, worked by hand against these definitions.**

1. *`v` not integrable against `μ`.* `μ` Lebesgue measure on `[0, 1]` as a signed measure, all
   spaces `ℝ`, all four pairings the product (the identity of pairings is associativity of the
   product), `v(x) = 1/x`, `w(x) = x`. `v` is not integrable, so `μ.withDensity v B₂ = 0` and the
   left side is `0`. The right side is `∫ w v dμ = ∫ 1 dμ = 1`.
2. *`v` integrable, `w` integrable against `μ.withDensity v B₂`, but not against
   `|μ|.withDensity ‖v‖ₑ`.* Same `μ`; `E = G = H = I = ℝ`, `F = J = ℝ²`;
   `B₂ y z = y₁ z`, `B₃ x y = x • y`, `B₄ y z = y₁ z`, `B₁` the product. Then
   `B₁ x (B₂ y z) = x y₁ z = B₄ (B₃ x y) z`. Take `v(x) = (x, 1)` (bounded, integrable) and
   `w(x) = 1/x`. `μ.withDensity v B₂` is the measure with density `x`, against which `w` is
   integrable, and the left side is `∫ (1/x) x dx = 1`. On the right the integrand is
   `B₃(w, v) = (1, 1/x)`, not integrable against `μ`, so the right side is `0`. This is the
   reporter's docstring example made explicit; it shows that the natural-looking hypothesis
   "`w` integrable against `μ.withDensity v B₂`" is not enough.
3. *Codomain `H` of `B₂` not complete.* `I` a Banach space, `H` a proper dense subspace, `h ≠ 0`
   in `H`; `μ` a signed measure with `μ univ ≠ 0`; `E = G = ℝ`, `F = H`, `J = I`;
   `B₂ y z = z • y`, `B₁ x y = x • y` (into `I`), `B₃ x y = x • y` (into `I`), `B₄ y z = z • y`.
   Then `B₁ x (B₂ y z) = x • z • y = B₄ (B₃ x y) z`. With `v ≡ h` (integrable, `μ` has finite
   variation) and `w ≡ 1`: every value `∫ᵛ x in s, v x ∂[B₂; μ]` is an integral with values in the
   non-complete `H`, hence `0`, so `μ.withDensity v B₂ = 0` and the left side is `0`. The right
   side is `∫ h dμ = μ univ • h ≠ 0` in the complete space `I`. I checked the reporter's example
   and it is correct.

Completeness of `I` is not needed (both sides are `0` otherwise), and completeness of `G` plays no
role.

**From the reporter (read as data in TauCeti pull request 66060, merged).** The theorem
`MeasureTheory.VectorMeasure.integral_withDensity_eq_integral` there is stated with
`[CompleteSpace H]`, `hB : ∀ x y z, B₁ x (B₂ y z) = B₄ (B₃ x y) z`, `hg : μ.Integrable g` and
`hf : Integrable f (μ.variation.withDensity fun x => ‖g x‖ₑ)`, concluding
`∫ᵛ x, f x ∂[B₁; μ.withDensity g B₂] = ∫ᵛ x, B₃ (f x) (g x) ∂[B₄; μ]`. I read the statement and the
proof (indicators, additivity, closedness in `L¹(|μ|.withDensity ‖g‖ₑ)` by two Lipschitz bounds,
a.e. congruence); I did not re-elaborate it. Its hypotheses are exactly the three that the
counterexamples above show to be needed, and the hypothesis on `f` follows from "`f` a.e. strongly
measurable and `‖f‖ ‖g‖` integrable against `|μ|`", which is how the roadmap's own consumer states
it.

**Consumers in the roadmap.** §4.1 target 12 (`stieltjesIntegral_assoc`) already states its
hypotheses (`G`, `H`, `I` complete, `v` integrable up to every time, `w` strongly measurable with
`‖w‖ ‖v‖` integrable against `|df|`), and these imply those of the corrected lemma. §4.3 target 9
and §1.12 target 6 refer to it or are separate statements. So only §0.3 target 6 changes.

The two other statements of the reporter's account (the integrability clause of target 6 without
measurability of `g`, and `μ.restrict s = μ` without measurability of `s`) are outside this job's
anchor and are not triaged here.

## Correction

`TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, Layer 0, §0.3, target 6, the associativity
clause (name `VectorMeasure.integral_withDensity_eq_integral` unchanged). Restate it with its
hypotheses:

> and the integral is associative: let `B₁ : E →L H →L I`, `B₂ : F →L G →L H`,
> `B₃ : E →L F →L J`, `B₄ : J →L G →L I` with `B₁ x (B₂ y z) = B₄ (B₃ x y) z`, `H` complete, `μ`
> a `G`-valued vector measure, `v` integrable against `μ`, and `w` integrable against the measure
> with density `‖v‖ₑ` with respect to the variation of `μ` (for instance `w` a.e. strongly
> measurable for the variation of `μ` with `‖w‖ ‖v‖` integrable against it). Then
> `∫ B₁(w, d(μ.withDensity v B₂)) = ∫ B₄(B₃ (w, v), dμ)`. Integrability of `w` against
> `μ.withDensity v B₂` alone does not suffice, and neither side is meaningful without
> integrability of `v` (the measure `μ.withDensity v B₂` is then `0` by convention).

No other item changes: §4.1 target 12 and §4.3 target 9 already carry hypotheses that imply these,
and `Suggested.lean` does not state this lemma.
