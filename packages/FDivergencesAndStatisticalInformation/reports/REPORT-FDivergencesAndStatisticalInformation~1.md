Triage (claude) of REPORT-FDivergencesAndStatisticalInformation~1 at bd30daf
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/FDivergencesAndStatisticalInformation/README.md`, Layer 1,
§1.1, target 7 (unchanged on main at `bd30daf`): for `φ : ℝ → ℝ` convex on `(0, ∞)` with `φ 1 = 0`,
`DivFunction.ofReal φ` is `ENNReal.ofReal ∘ φ` on `(0, ∞)`, extended to `0` and `∞` by its limits;
and, for nonnegative `φ` and a pair with `μ ≪ ν`, `∫⁻ (ofReal φ)(dμ/dν) dν` is finite exactly when
`x ↦ φ((dμ/dν x).toReal)` is `ν`-integrable, and is then its Bochner integral. The Conventions state
theorems for finite measures. `TauCetiRoadmap/FDivergencesAndStatisticalInformation/Suggested.lean`
pins the definition of `DivFunction.ofReal` (value at `0` the `limsup` of `ENNReal.ofReal (φ y)` along
`𝓝[>] 0`) and does not pin the comparison with the Bochner integral. No hypothesis in the README or
in the Conventions relates `φ 0` to the limit of `φ` at `0⁺`, and none makes the density positive.

**Counterexample, checked by hand.** Take `φ x = (x − 1)² / x`, with Lean's value `φ 0 = 0`.

- On `(0, ∞)`, `φ x = x + 1/x − 2`, a sum of convex functions, so `φ` is convex there; `φ 1 = 0`;
  `φ ≥ 0` on all of `ℝ≥0` (and `φ 0 = 0`), so the hypothesis "nonnegative `φ`" holds in any reading.
- `φ x → +∞` as `x → 0⁺`, so `(ofReal φ) 0 = ∞`.
- Let `ν` be a probability measure and `μ = 0`. Then `μ ≪ ν`, both are finite, and `dμ/dν = 0`
  `ν`-a.e. Hence `∫⁻ (ofReal φ)(dμ/dν) dν = ∞ · ν(X) = ∞`, while `φ((dμ/dν).toReal) = φ 0 = 0`
  `ν`-a.e., which is integrable with Bochner integral `0`.

So the lower integral is infinite and the real function along the density is integrable: both the
equivalence and the equality of target 7 fail. The zero measure is not essential: for `ν` Lebesgue
measure on `[0, 1]` and `μ` its restriction to `[0, 1/2]`, the density is the indicator of
`[0, 1/2]`, the lower integral is `∞ · 1/2 = ∞`, and `φ` along the density is `0` a.e. The failure
occurs whenever `ν{dμ/dν = 0} > 0` and `φ 0` is not the limit of `φ` at `0⁺`; since only `(0, ∞)` is
constrained, `φ 0` is arbitrary (it could also be negative or a finite value different from a finite
limit, which breaks the equality of the integrals even when both are finite).

**Why the stated correction suffices, checked by hand.** Let `g : X → ℝ≥0∞` be a.e. finite. At a
point with `0 < g x < ∞`, `(ofReal φ)(g x) = ENNReal.ofReal (φ (g x).toReal)` by definition. At a
point with `g x = 0`, the same equality holds if `φ` is right-continuous at `0` (then the limit
defining `(ofReal φ) 0` is `ENNReal.ofReal (φ 0)`). So if, a.e., `g x = 0` implies right-continuity
of `φ` at `0` (in particular if `g > 0` a.e.), then `(ofReal φ) ∘ g = ENNReal.ofReal ∘ φ ∘ toReal ∘ g`
a.e.; with `φ ∘ toReal ∘ g ≥ 0` a.e. and `g` a.e. measurable, finiteness of the lower integral is
integrability of `φ ∘ toReal ∘ g`, and the lower integral is `ENNReal.ofReal` of the Bochner
integral. For `g = dμ/dν` with `μ` σ-finite, `g < ∞` a.e.; if also `ν` is σ-finite and `ν ≪ μ`,
then `g > 0` `ν`-a.e. Absolute continuity `μ ≪ ν` plays no part in the comparison.

**Read in the linked pull request (data; the declarations are newer than the pinned Tau Ceti, which
has no `DivFunction`).** TauCeti#73953, merged, file `TauCeti/InformationTheory/DivFunction/OfReal.lean`:
`TauCeti.DivFunction.ofReal_comp_ae_eq`, `lintegral_ofReal_ne_top_iff_integrable` and
`lintegral_ofReal_eq_ennrealOfReal_integral` have exactly the hypotheses above
(`∀ᵐ x ∂ν, 0 ≤ φ (g x).toReal`, `AEMeasurable g ν` for the equivalence, `∀ᵐ x ∂ν, g x ≠ ∞`,
`∀ᵐ x ∂ν, g x = 0 → ContinuousWithinAt φ (Ioi 0) 0`), for an arbitrary `g`. The file
`TauCeti/Examples/InformationTheory/DivFunction.lean` of the same pull request contains the
counterexample above as an `example` for `μ = 0` and a probability measure `ν`. I read these
statements in the diff; I did not elaborate them. The verdict rests on the hand computation, not on
them.

**Scope of the defect.** Only the last sentence of target 7 is affected. The other use of target 7
in the README (§3.4, `deGrootInfoDivFun β γ` as the divergence function of `deGrootInfoFun β γ`)
uses the construction only. The functions of Layer 4 built with `ofReal` (`|1 − x|`, `klFun`, and
`hellingerFun a` of §4.3 for `a > 0`, where `x^a → 0 = 0^a` at `0`) are right-continuous at `0`, so
they satisfy the added hypothesis and nothing downstream in the README changes.

## Correction

`TauCetiRoadmap/FDivergencesAndStatisticalInformation/README.md`, Layer 1, §1.1, target 7
(*Construction from a real function*): keep the first sentence and the statement on the real
function, and restate the comparison with the Bochner integral as follows.

> For `φ` nonnegative on `(0, ∞)`, its real function is `φ` on `(0, ∞)`. Let `g : X → ℝ≥0∞` be
> a.e. measurable and a.e. finite, with `φ ∘ toReal ∘ g ≥ 0` a.e., and suppose that `φ` is
> right-continuous at `0` or that `g > 0` a.e. (`(ofReal φ) 0` is a limit, unrelated to `φ 0` in
> general). Then `∫⁻ (ofReal φ) ∘ g dν` is finite exactly when `φ ∘ toReal ∘ g` is `ν`-integrable,
> and is then `ENNReal.ofReal` of its Bochner integral
> (`DivFunction.lintegral_ofReal_ne_top_iff_integrable`,
> `DivFunction.lintegral_ofReal_eq_ennrealOfReal_integral`). This applies to `g = dμ/dν` for `μ`
> σ-finite; the density is positive `ν`-a.e. when moreover `ν` is σ-finite and `ν ≪ μ`.

The words "for an absolutely continuous pair" are dropped: `μ ≪ ν` is not used and does not supply
the missing hypothesis.

Add to the **Checks** of §1.1:

> - `φ x = (x − 1)² / x` (value `0` at `0` in Lean) tends to `∞` at `0`. For `μ = 0` and a
>   probability measure `ν`, the lower integral of `ofReal φ` along `dμ/dν = 0` is `∞`, while `φ`
>   along the density is `0`, hence integrable: the hypothesis at the zeros of the density cannot be
>   omitted.

No change to `TauCetiRoadmap/FDivergencesAndStatisticalInformation/Suggested.lean` is needed: it
pins the definition of `ofReal`, which is right, and not the comparison.
