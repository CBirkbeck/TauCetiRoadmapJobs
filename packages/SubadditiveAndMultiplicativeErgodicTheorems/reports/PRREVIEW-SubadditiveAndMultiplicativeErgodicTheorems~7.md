# Review of SubadditiveAndMultiplicativeErgodicTheorems (pull request #6303 at ca3a4ca)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 778 changed lines since `c5d46a6`. Two
findings block. The changed 4.1 defines `cocycle` for every monoid and later sections apply it to
complex matrices, but the roadmap's Lean `cocycle` is typed only for real operators, while Tau Ceti
already has the monoid version. Section 5.6 restates the exponential stable set that
HyperbolicDynamicsAndThermodynamicFormalism §6.9, added in this same pull request, owns. The new
mathematics checked out on computed instances and against Avila's paper. The corrections concern
missing sources, one Check hypothesis, the placement of one target and the pull request text.

## R01 (P2) — 4.1 defines `cocycle` for every monoid, but its Lean declaration takes only `E →L[ℝ] E`

The backticked name in a README has to denote a declaration that covers what the sentence states.
Here the generality of 4.1 belongs to no declaration of the roadmap. The changed 4.1
(`README.md` lines 315–320) defines `cocycle A T n x` for a generator with values in any monoid,
and says that 4.4, 4.5 and 4.6 use it for complex square matrices. Line 478 writes
`A_n = cocycle A R_α n` for `A : 𝕋 → Matrix (Fin k) (Fin k) ℂ`, and lines 446 and 566 cite 4.1 for
matrix products. But `cocycle` in `Suggested.lean` lines 162–164 takes `A : Ω → E →L[ℝ] E`, so
`cocycle A R_α n` does not typecheck for a matrix-valued `A`.

The pinned Tau Ceti already has the monoid version in `TauCeti/Dynamics/Cocycle/Basic.lean`:
- `TauCeti.cocycle` over `[Monoid M]`, with `cocycle A T 0 x = 1` and step
  `A (T^[n] x) * cocycle A T n x`;
- `TauCeti.cocycle_add`, `cocycle_zero`, `cocycle_succ`, `cocycle_one` and `cocycle_const`.

So 4.1's definition and its cocycle identity are already done. The `sorry` on `cocycle_add` at
`Suggested.lean` line 167 restates a statement that is already proved.

Smallest repair:
1. Add an `*In Tau Ceti:*` line to 4.1 naming `TauCeti.cocycle` and `TauCeti.cocycle_add`.
2. In `Suggested.lean`, use `TauCeti.cocycle` (composition is the multiplication of `E →L[ℝ] E`)
   and delete the local `cocycle` and `cocycle_add`.

The alternative is to generalise the local `cocycle` to `[Monoid M]`. A copy of `Suggested.lean`
with that change:
- elaborates with the same 33 `sorry` warnings and no error;
- needs one type ascription, `(cocycle A T n x : E →L[ℝ] E)`, before the coercion to
  `E →ₗ[ℝ] E` in `tendsto_log_singularValues_cocycle`;
- makes the matrix cocycle of 4.5 typecheck.

The pull request description leaves the generality of `cocycle` as an open point; this answers
it.

## R02 (P2) — 5.6 defines a second exponential stable set beside HyperbolicDynamicsAndThermodynamicFormalism §6.9

Each object should have one owner. Two definitions of one set mean two APIs to keep in step, and a
bridge between them wherever both are used.

5.6 (`README.md` lines 890–897) defines `W^s_a(x)` as the points `y` with
`limsup n⁻¹ log dist((n a)·x, (n a)·y) < 0`, calls it "the exponential stable set of the map
`y ↦ a · y`", and proves again that it is an equivalence relation. The Scope (line 1315) claims
"the stable sets of the elements of an action".

HyperbolicDynamicsAndThermodynamicFormalism §6.9, which this pull request adds, defines
`W^s_exp(x) = W^s_(<0)(x)` for any continuous map of a metric space. Its API includes the
equivalence relation and the invariance. That roadmap's distance is `min(1, ρ)` with
`ρ = Manifold.riemannianEDist`, and truncation does not change an exponential stable set:
- the orbit distances are eventually below 1 on either side;
- `limsup n⁻¹ log` only sees the tail.

So 5.6's set is §6.9's set for `T = (y ↦ a · y)`. 5.7 (lines 978–980) already passes from §8.9's
`W^s_exp(x)` to 5.6's `W^s_a(x)`.

Smallest repair:
1. In 5.6, define `W^s_a(x)` as the `W^s_exp(x)` of §6.9 for `y ↦ a · y`, and note in one clause
   that `riemannianEDist` gives the same set.
2. Delete the restated equivalence-relation argument and cite §6.9 for it.
3. Add §6.9 to the *Needs* line and to the HyperbolicDynamicsAndThermodynamicFormalism contract.
4. Change the Scope entry to the coarse leaves, which are built from these sets.

## C01 — The new sections cite no source

Without a source, a reader cannot check the new definitions and Checks against the literature.
The older targets carry locators in listed sources, for example 4.1 at lines 324–328 (Viana, p. 21;
Barreira, (10.6)). Sections 4.4–4.6a, 5.4–5.7, 6.2a and 6.2b carry none, and the diff adds no
locator and no References entry.

4.6a (`README.md` lines 618–631) and the Beyond bullet (lines 1493–1500) attribute the following
to Avila and to Johnson by name only:
- convexity of `ε ↦ L(α, A_ε)`;
- quantization of the acceleration;
- the regularity criterion;
- "`E ∉ Σ` iff uniformly hyperbolic".

These are the locators in the arXiv version of Avila, *Global theory of one-frequency Schrödinger
operators* (arXiv:0905.3902v1; Acta Math. 215 (2015)); I read v1:

| claim | locator in v1 |
| --- | --- |
| `A_ε` and convexity; acceleration, formula (6) | §1.3, p. 7 |
| quantization (Theorem 5); its failure at rational `α` (Remark 1) | p. 7 |
| regularity (Definition 2) | p. 7 |
| evenness for `SL(2, ℝ)` (Remark 3) | p. 7 |
| `L > 0`: regular iff uniformly hyperbolic (Theorem 6) | p. 7 |
| critical means `L = 0` and not regular | §1.4, p. 8 |
| the spectral characterisation by uniform hyperbolicity | §1.3, p. 6 (stated, not attributed there) |

If the Acta version is the one cited, its numbering should be checked against this. Johnson's
theorem needs its own entry.

The sources of 4.4, 5.4–5.7 and 6.2b are also needed: Lyapunov regularity for `ℤ^k × ℝ^ℓ`,
coarse Lyapunov exponents and leaves, and stationary measures. The pull request description names
Aoun–Sert and Spatzier–Vinhage; if those are the sources, add them with locators.

## C02 — The associativity Check of 6.2a needs measurable multiplication on `G`

6.2a defines `μ ∗ ν` only for an action with measurable action map, which is `MeasurableSMul₂` for
`G` acting on `X`. The Check at `README.md` lines 1074–1075 forms `μ₁ ∗ μ₂` for measures on `G`.
That requires `G` acting on itself measurably, `MeasurableMul₂ G`, and it is also the hypothesis
of `Measure.mconv_assoc`.

The section's own last example shows the gap. For a group of C¹ diffeomorphisms whose σ-algebra
only makes evaluation `(g, p) ↦ g(p)` measurable, `μ₁ ∗ μ₂` is not defined by 6.2a.

Repair: begin the Check with "When multiplication `G × G → G` is measurable (`MeasurableMul₂ G`)".

## C03 — The 5.7 target "Uniqueness of the splitting" is about one diffeomorphism

The target (`README.md` lines 965–966, proof route 970–975) states that a partially hyperbolic
splitting of a single diffeomorphism `y ↦ a · y` is determined by its centre bundle. The statement
uses nothing about the action. It sits naturally beside HyperbolicDynamicsAndThermodynamicFormalism
§7.12, which this pull request adds and whose API does not state it, by analogy with that roadmap's
§7.4 for hyperbolic sets.

Moving it there and citing it from 5.7 would put it with its owner. Keeping it here is defensible if
5.7 is its only consumer.

## C04 — Pull request text: the new supplier is not mentioned

The description does not say that this roadmap gains HyperbolicDynamicsAndThermodynamicFormalism
as a supplier. It is cited for §§7.8, 7.12 and 8.9 in 5.7, with a new contract subsection at
`README.md` lines 1441–1456, and §6.9 will join them if R02 is taken. One sentence in the
description would let reviewers of either roadmap see the new edge.

## C05 — Untouched text: Layer 3 and the 4.1 subadditivity are in Tau Ceti and are restated with `sorry`

The pinned Tau Ceti proves the following.

Layer 3 (3.1–3.2), in `TauCeti/Analysis/InnerProductSpace/ExteriorPower/WedgeNorm.lean`:
- `ContinuousLinearMap.wedgeNorm`, with the same body as `Suggested.lean` line 130;
- `wedgeNorm_one`, `wedgeNorm_finrank`, `wedgeNorm_mul_wedgeNorm_le_sq`, `wedgeNorm_pos`,
  `wedgeNorm_pos_iff`, `wedgeNorm_comp_le` and `log_wedgeNorm_comp_le`.

The two fields of the 4.1 subadditivity target, in `TauCeti/Dynamics/Cocycle/VolumeGrowth.lean`:
- `MeasureTheory.AEStronglyMeasurable.log_wedgeNorm_cocycle`;
- `MeasureTheory.QuasiMeasurePreserving.ae_log_wedgeNorm_cocycle_add_le`.

`Suggested.lean` lines 130–150 and 173 restate these with `sorry`, and no `*In Tau Ceti:*` line
names them.

In a separate pull request:
1. add `*In Tau Ceti:*` lines to 3.2 and 4.1;
2. replace the local `wedgeNorm` by the Tau Ceti one;
3. derive `isSubadditiveProcess_log_wedgeNorm` from the two Tau Ceti lemmas, or drop it.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.1 monoid cocycle, `cocycle A T 0 x = 1` | constant generator `a`; `n = 0, 1, 2` | `1, a, a²` | holds | none |
| 4.1 cocycle identity | `m = 0`; `m = n = 1` | `A_n(x)`; `A(Tx) A(x)` | holds | none |
| 4.4 exponent of a vector, `log 0 = −∞` | constant `diag(2, 1/3)`; nilpotent `[[0,1],[0,0]]` | `log 2`, `log(1/3)`, `log 2` for `e₁+e₂`; nilpotent: `−∞` for all `v` | holds | none |
| 4.4 sublevel sets are subspaces | `diag(2, 1/3)`, threshold `log(1/3)` | `span e₂` | holds | none |
| 4.4 maximal exponent = largest vector exponent | `diag(2, 1/3)` | both `log 2` | holds | none |
| 4.4 derivative cocycle of a map | cat map `[[2,1],[1,1]]` | `log((3+√5)/2) = 0.9624` | holds | none |
| 4.4 integrated exponent ≠ integrated norm growth | circle map `h(z) = (2z+1)/(z+2)`, `μ = (δ₁+δ₋₁)/2` | `|h′| = 1/3, 3`; `∫χ dμ = 0`; sup-norm rate `log 3` | Check correct | none |
| 4.4 flows, derivative cocycle | linear flow `e^{tB}`, `B = diag(1, −1)` | exponents `±1` | holds | none |
| 4.5 skew product iterate | `A_n = cocycle A R_α n` | `(x + nα, A_n(x) w)` | holds; Lean type mismatch | R01 |
| 4.5 `L_j` via singular values, non-invertible | `diag(1, 0)` | `L_1 = 0`, `L_2 = −∞` | holds | none |
| 4.5 `L^j` sums | constant `diag(2, 1/3)` | `L^1 = log 2`, `L^2 = log(2/3)` | holds | none |
| 4.5 phase complexification, uniqueness of extension | `diag(e^{2πimx}, e^{−2πimx})` | `L(A_ε) = 2π|m||ε|` | holds | none |
| 4.5a acceleration (right derivative ÷ 2π) | same cocycle | `ω = |m|` at `0`; `−|m|` for `ε < 0` | matches Avila2015 line 316 | none |
| 4.5a Checks (evenness for real cocycles) | real `SL(2, ℝ)` generator | `A_{−ε} = conj A_ε`, equal norms | matches Avila2015 line 334 | none |
| 4.6 Schrödinger cocycle convention | `[[E − v, −1], [1, 0]]` | matches Avila2015 lines 292–297 | holds | none |
| 4.6 exponent, free case | `v = 0`, `E = 3`; `E = 1` | `log((3+√5)/2)`; `0` | holds | none |
| 4.6 spectrum, free case | `v = 0` | `Σ = [−2, 2]` | holds | none |
| 4.6 `ℓ²(ℤ)` operator self-adjoint | real bounded `v` | real spectrum | holds | none |
| 4.6a regimes for every real `α` | `α = 0`, `v = 3 cos 2πx`, `E = 0` | hyperbolic at `x = 0`, quarter turn at `x = 1/4`: supercritical | holds | none |
| 4.6a Avila paragraph (four cases) | Theorem 6, Definition 2, Remark 3, §1.4 | case table consistent with Avila2015 lines 324–342, 396–398 | holds | C01 locators |
| 4.6a Johnson clause | `v = 0`, `E = 3` vs `E = 1` | uniformly hyperbolic outside `Σ`, elliptic inside | holds | C01 source |
| 5.4 two-sided `ℤ` cocycle | generator `diag(1/2, 2)` | `A(−m, 0) = diag(2^m, 2^{−m})` | holds | none |
| 5.4 Oseledets splitting uniqueness | without temperedness | determined by vector exponents | holds | none |
| 5.4 Lyapunov regular point | commuting `diag(2,1/2)`, `diag(3,1/3)` on `ℤ²` | functionals `±(a log 2 + b log 3)` | holds | none |
| 5.5 coarse exponents (positive proportionality) | same `ℤ²` example | two classes | holds | none |
| 5.6 stable subspace `E^s_a` | `diag(2, 1/2)`, `a = ±1` | `span e₂`; `span e₁` | holds | none |
| 5.6 coarse stable distribution independent of representative | `χ`, `2χ` | same index set `χ(a) < 0` | holds | none |
| 5.6 cone/density argument | open cone of `a` with `χ(a) < 0` | intersection unchanged | holds | none |
| 5.6 `W^s_a`, equivalence relation | `(2x, y/2)` on `ℝ²` | second axis | holds; duplicate owner | R02 |
| 5.7 `E^c`-partial hyperbolicity | `E^c = 0` | hyperbolic element | allowed by HDTF §7.12 | none |
| 5.7 uniqueness proof route | `i = 2, j = 1` split, nonzero `E^u` component | grows exponentially vs `E′^s` contraction | holds | C03 |
| 5.7 Anosov elements, `c = 0` gap | suspension-type `ℝ`-direction | `W^ss = W^s_exp` by HDTF §8.9 | holds | R02 bridge |
| 5.7 leaves partition `M` | strong stable sets equal or disjoint | path components partition | holds | none |
| 6.2a `δ_g ∗ δ_x = δ_{gx}`, mass | point masses; `μ = 2δ_g`, `ν = 3δ_x` | `δ_{gx}`; total mass `6` | holds | none |
| 6.2a order of factors | `S₃`, `σ = (12)`, `τ = (23)` | `δ_{στ} ≠ δ_{τσ}` | holds | none |
| 6.2a countable formula | `ℤ/3`, `μ = δ_1`, `ν = δ_0` | `(μ ∗ ν)({1}) = μ({1}) ν({0}) = 1` | holds | none |
| 6.2a associativity | diffeomorphism group, evaluation only measurable | `μ₁ ∗ μ₂` undefined | hypothesis missing | C02 |
| 6.2a `mconvolutionPower_succ'` needs s-finite | Tau Ceti pin | `[SFinite μ]` present | holds | none |
| 6.2b stationary measure | `μ = ½(δ_{x/2} + δ_{(x+1)/2})`, Lebesgue on `[0,1]`, `B = [0,1/4]` | `μ ∗ λ(B) = 1/4` | holds | none |
| 6.2b as `Kernel.Invariant` | kernel `x ↦ μ ∗ δ_x` | `ν.bind P_μ = ν` | holds | none |
| 22 new `#check` pins | elaboration at head | 33 `sorry`, no error | all resolve | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | EigenvalueAndSingularValueInequalities §2.4 | on `main`, same at this head | yes | submultiplicativity for real linear maps of finite-dimensional inner product spaces; `0` beyond the rank gives `k > d` |
| 4.2 | EigenvalueAndSingularValueInequalities §2.4 | on `main`, same at this head | yes | product formula for every `k`: `σ_{d−1}^k ≤ ‖⋀ᵏA‖ ≤ σ_0^k` gives the `log⁺` bound; `σ_{d−1} = ‖⋀ᵈ‖/‖⋀ᵈ⁻¹‖` |
| 4.4 | ProbabilisticAndMetricNumberTheory §4.1 | on `main` | yes | Birkhoff, a.e. limit is the conditional expectation |
| 4.5 | EigenvalueAndSingularValueInequalities §5.2 | on `main` | yes | Horn's inequality over `RCLike`, so `ℂ` is covered |
| 5.7 | HyperbolicDynamicsAndThermodynamicFormalism §7.8 | this pull request | yes | bounded projections |
| 5.7 | HyperbolicDynamicsAndThermodynamicFormalism §7.12 | this pull request | yes | `E^c = 0` allowed; uniqueness not in its API (C03) |
| 5.7 | HyperbolicDynamicsAndThermodynamicFormalism §8.9 | this pull request | yes | equal or disjoint; `W^ss = W^s_exp` at `c = 0` |
| 6.3 | ProbabilisticAndMetricNumberTheory §4.1 | on `main` | yes | Birkhoff for measure-preserving maps of probability spaces, real integrable `f`; covers the skew product with `ν^ℕ ⊗ η`, `η` stationary |

- Changed lines: 747 added and 31 removed, in `README.md` and `Suggested.lean`.
- New sections: 11, plus changes to 4.1, the Conventions, the Scope and the supplier contracts.
- `Suggested.lean`: 1 new import and 22 new `#check` pins; no declaration added, removed or changed.
- Elaboration at head: 33 `sorry` warnings, no error.
- Dependency check: 24 roadmaps, 102 edges, 0 problems; no upward edge or cycle.
- Statements checked adversarially: 41; the change column points to R01, R02, C01, C02 and C03.
- Supplier citations: 8 checked, all found, all state what is used.
- Source locators added by the diff: 0.

Overlap check: read FirstPassagePercolationShapeTheorem (open), ClassicalErgodicTheory, HyperbolicDynamicsAndThermodynamicFormalism, BranchingProcessesAndRandomGraphs, MartingaleCentralLimitTheorem, SchrodingerOperatorsAndSpectralTypes (continuum only), JacobiOperators (half-line), RandomWalksOnFiniteGroups, KestenAmenabilityAndSpectralRadius, RealSemisimpleLieGroups (Furstenberg boundary only). Shared objects:
- exponential stable set: owned by HyperbolicDynamicsAndThermodynamicFormalism §6.9 (R02);
- partially hyperbolic and strong stable sets: owned by §§7.12 and 8.9 of that roadmap, cited;
- finite-group and countable-group convolutions: special cases, cited in 6.2a.

The third list is empty. No `ℓ²(ℤ)` Schrödinger operator, Lyapunov object or stationary measure exists in Mathlib or Tau Ceti.

Source independence: changed passages only. 5 passages were compared with 1 source (Avila2015, lines 291–350 and 396–401):
- the 4.5a definition;
- the 4.6a definitions;
- the 4.6a Avila paragraph;
- the 4.6 cocycle definition;
- the Beyond bullet on Avila.

Nothing is shared beyond formulas and standard terms. The largest share is still Viana 2014, about 19–24 locators, unchanged because the diff adds no locator. Contents were not compared, since no layer was added, removed or reordered relative to the source.

Research link: 4.5–4.6a set up the objects of Avila's global theory of one-frequency Schrödinger operators. 5.4–5.7 set up those of higher-rank Oseledets theory and coarse Lyapunov foliations of abelian actions. Layers 4–6 supply Furstenberg–Kesten, Oseledets and Furstenberg positivity for Pesin theory and Anderson localisation. This rests on the README's Beyond and Downstream sections and on Avila §1.

## Not verifiable

- Viana 2014 and Viana–Oliveira, Barreira, Durrett: no legal copy available; the locators of the changed 4.1 (Viana p. 21, Barreira (10.6)) were not read.
- Kallenberg and Benoist–Quint: paywalled, not certified; untouched by the diff.
- The sources of 4.4, 5.4–5.7 and 6.2b (Aoun–Sert, Spatzier–Vinhage, Barreira–Pesin or others) are not cited, so they could not be checked (C01).
- Avila, Acta Math. 215 (2015): only arXiv v1 was read; the published numbering was not compared.
- Sampled targets 1.1, 2.1–2.4, 3.2, 7.2 and 7.3 are untouched; for 4.5, I checked only that 1.1, 2.1 and 2.4 state what 4.5 uses.
- Sampled targets 4.5, 4.5a, 4.6a, 5.5, 5.6 and 6.2a carry no locator to check.

Automatic checks set aside as false positives:
- the rule against pull-request numbers flags `README.md` line 1512 (untouched), where two Mathlib pull-request numbers identify prior work in "Prior formalization";
- the name resolver reports `ae_tendsto`, `ae_tendsto_rate_of_ergodic` and `tendsto_integral_div` as found nowhere; they are this roadmap's own `Suggested.lean` declarations.

## Source issues

- **Misprint** in Avila2015 at Theorem 5 (line 324, p. 7): the source says "quantizatized" in the theorem's title; it should be "quantized"; affects nothing in the roadmap.
- **Misprint** in Avila2015 at the abstract (line 20, p. 1): the source says "stablish"; it should be "establish"; affects nothing in the roadmap.

## For the human reviewers

- Viana 2014 carries the largest share of locators; its text and contents were not read in this or the previous review.
- The new sections name no source in References. Their wording was compared only with Avila arXiv:0905.3902v1, read on arXiv.
- R01 settles an open point of the pull request description; only the generalised local `cocycle` was tested in elaboration, not the switch to Tau Ceti's.
- C05 concerns untouched text and is better done in a separate pull request.
- The previous review's licence bullet about the prior formalization is optional and was not repeated.
