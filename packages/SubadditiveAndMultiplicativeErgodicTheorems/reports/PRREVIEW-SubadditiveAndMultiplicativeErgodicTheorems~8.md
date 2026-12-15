# Review of SubadditiveAndMultiplicativeErgodicTheorems (pull request #6303 at 1b63863)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 889 changed lines since `c5d46a6`. No finding
remains: the eleven new sections, the changed 4.1 and Conventions, the new supplier contracts and the
`Suggested.lean` switch to `TauCeti.cocycle` were recomputed on instances, the Avila, Zhang and
Spatzier–Vinhage locators were read at their places, and every supplier section cited by a changed
section states what is used. The previous review's two findings are settled (the cocycle is Tau
Ceti's; 5.6 takes its stable sets from HyperbolicDynamicsAndThermodynamicFormalism §6.9). There are
four small corrections and no format note, none blocking; one of the corrections concerns untouched
text. The humans are left one point: Viana's book, the most cited source, could not be read.

## Previous review's findings

- R01 — repaired. 4.1 now reads "*In Tau Ceti:* `TauCeti.cocycle`" and
  "*In Tau Ceti:* `TauCeti.cocycle_add`"; `Suggested.lean` drops its own `cocycle` and `cocycle_add`
  and uses `TauCeti.cocycle` throughout; it elaborates with 32 `sorry` warnings and no error.
- R02 — not repaired: deferred (D01)
- C01 — partly repaired. 4.5–4.6a cite Avila and Zhang, 5.4–5.7 cite Spatzier–Vinhage, and the
  References list all three with locators; 4.4, 6.2a and 6.2b still cite nothing (C01 below).
- C02 — repaired. The Check of 6.2a begins "When multiplication `G × G → G` is measurable
  (Mathlib's `MeasurableMul₂`)".
- C03 — not taken (it was offered as optional): the uniqueness of the splitting stays a target of 5.7.
- C04 — repaired. The description's paragraph on suppliers and sources names the new supplier and
  its four sections.
- C05 — not repaired; it lies in untouched text (C04 below).

## Deferred findings

- D01 — resolved: 5.6 now takes `W^s_a(x)` as the `W^s_exp(x)` of §6.9 and cites §6.9 for the equivalence relation; the supplier's consumer entry is unchanged.

## C01 — 4.4, 6.2a and 6.2b cite no source

The build guide promises "locators into the sources for the results taken from them", and the other
new sections now have them. The exponent of a vector and the maximal exponent with the convention
`χ_W = −∞` for `W = 0` (4.4), the convolution of a measure on a monoid with a measure on a space it
acts on (6.2a) and stationary measures (6.2b) carry no locator, and the References name no text for
them. The pull request description names the paper whose convention 4.4 follows for the restricted
exponent, and 6.3 already cites Benoist and Quint for theorems about stationary measures on
projective space. One locator in each of the three sections, into a listed source, would let a reader
check the conventions (which factor of `μ ∗ ν` acts, that stationarity is `μ ∗ ν = ν`).

## C02 — Zhang's Definition 2 asks no continuity of the two directions

4.6a defines uniform hyperbolicity with lines "depending continuously on `x ∈ 𝕋`" and cites "Zhang,
Definition 2, p. 4, for `SL(2, ℝ)`". Zhang's Definition 2 is for a bijection of a bare set: it asks
for invariant directions with the two exponential bounds and says explicitly that no topology is
assumed. Continuity is the conclusion of his Corollary 1 on the same page (compact base,
homeomorphism, continuous generator), which also gives the equivalence with `‖A_n(x)‖ ≥ c λ^n`. So
the definition as written agrees with Zhang's only through that corollary. Citing "Definition 2 and
Corollary 1, p. 4" makes the attribution exact, and the corollary is also what lets Johnson's
theorem (Zhang, Thm 4), stated for his definition, be applied to the one of 4.6a.

## C03 — When every orbit of `ℝ^ℓ` is open, the Anosov elements of 5.7 are not those of Spatzier–Vinhage

5.7 says that the Anosov elements "are the elements that are `E^c`-partially hyperbolic for `E^c`
the tangent bundle of the orbits" and attributes this to Spatzier–Vinhage, Definition 4.1. Their
definition allows `E^s_a = E^u_a = 0`; HyperbolicDynamicsAndThermodynamicFormalism §7.12 requires
`E^s` and `E^u` nonzero at every point. For `ℝ` acting on `ℝ/ℤ` by translations, `E^c = TM`: every
element is normally hyperbolic to the orbit foliation in their sense, with zero stable and unstable
bundles, and none is `E^c`-partially hyperbolic. When `dim M > ℓ` the two agree: the derivative is
bounded on the orbit directions, so a transversal bundle that is all stable would shrink the volume
of a compact invariant component to zero. Adding "when `dim M > ℓ`" to the sentence, or a clause
that the case of open orbits is excluded, removes the mismatch; no target of 5.7 is affected.

## C04 — Untouched text: `Suggested.lean` Layer 3 and the 4.1 subadditivity target restate what the pinned Tau Ceti proves

For a separate pull request; this one need not touch it. The pinned Tau Ceti has, in
`TauCeti/Analysis/InnerProductSpace/ExteriorPower/WedgeNorm.lean`, `wedgeNorm` with the body of the
roadmap's own definition, and `wedgeNorm_one`, `wedgeNorm_finrank`, `wedgeNorm_mul_wedgeNorm_le_sq`,
`wedgeNorm_pos`, `wedgeNorm_comp_le` and `log_wedgeNorm_comp_le`; and, in
`TauCeti/Dynamics/Cocycle/VolumeGrowth.lean`, the two fields of the subadditivity target of 4.1,
`MeasureTheory.AEStronglyMeasurable.log_wedgeNorm_cocycle` and
`MeasureTheory.QuasiMeasurePreserving.ae_log_wedgeNorm_cocycle_add_le`, both for `TauCeti.cocycle`.
`Suggested.lean` still declares its own `wedgeNorm` and the four Layer 3 theorems with `sorry`, and
3.2 and the subadditivity target carry no `*In Tau Ceti:*` line. Since this pull request moves the
file to `TauCeti.cocycle`, the statements now apply the roadmap's `wedgeNorm` to Tau Ceti's cocycle,
while the two library lemmas are about Tau Ceti's `wedgeNorm`. Naming the declarations in 3.1, 3.2
and 4.1 and using Tau Ceti's `wedgeNorm` in the file would close this.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.1 monoid cocycle and identity | constant `a`, `n = 0, 1, 2`; `m = n = 1` | `1, a, a²`; `A(Tx) A(x)`; pin: `cocycle_add` is `cocycle n (T^[m] x) * cocycle m x` | holds; matches Tau Ceti | none |
| 4.4 vector exponents, subspace `{χ ≤ s}` | `diag(2, 1/3)`; nilpotent `[[0,1],[0,0]]` | `log 2`, `−log 3`, max `log 2`; `A_2 = 0` gives `−∞` | holds | none |
| 4.4 slow subspace of 5.1 is `{χ ≤ t}` | `diag(2, 1/3)`, `t = −log 3` | both `span e₂` | holds | none |
| 4.4 integrated exponent vs norm growth | `h(z) = (2z+1)/(z+2)` on the circle | `|2z+1|² = |z+2|² = 5 + 4 Re z`; `h' = 3/(z+2)²`: `1/3` at `1`, `3` at `−1`; `∫χ = 0`, norm rate `log 3` | Check correct | none |
| 4.4 finiteness, compact manifold | chain rule | `‖D_x fⁿ‖ ≤ (max ‖Df‖)ⁿ`, so `χ ≤ log⁺ max` | holds | none |
| 4.5 `L` as a limit in `[−∞, ∞)` | `a_m = −∞` for one `m`; constant nilpotent | `a_{m+n} ≤ a_m + a_n = −∞`; `L = −∞` | holds | none |
| 4.5 `L_j` limits, `L^{j−1} = −∞` branch | constant `diag(1, 0)`; `diag(2, 1, 1/3)` | `L_1 = 0`, `L^2 = −∞`, `L_2 = −∞`; `log 2, 0, −log 3` | holds | none |
| 4.5 complexification, `L(α, A_ε) ≥ 0` | `SL(k, ℂ)`: `‖B‖^k ≥ |det B| = 1` | `log ‖A_n‖ ≥ 0` | holds | none |
| 4.5 `L^k = ∫ log |det A|` | constant `diag(2, 1, 1/3)` | `log(2/3)` both sides | holds | none |
| 4.5a acceleration | `diag(e^{2πimz}, e^{−2πimz})` | `L(A_ε) = 2π|m||ε|`; `|m|` at `ε ≥ 0`, `−|m|` at `ε < 0` | matches Avila2015 line 316 | none |
| 4.6 transfer recurrence, determinant | `v = 0`, `E = 2`, `u ≡ 1` | `[[2,−1],[1,0]](1,1)ᵀ = (1,1)ᵀ`; `det = 1` | holds | none |
| 4.6 free exponent and spectrum | `E = 3`; `E = 1`; `E = ±2` | `log((3+√5)/2)`; `0`; `0` (parabolic, linear growth) | holds | none |
| 4.6a four kinds, exclusive and exhaustive | `L > 0`/`L = 0` against UH/not, subcritical/not | UH forces `L ≥ c > 0`; four disjoint cases cover | holds | none |
| 4.6a uniform hyperbolicity definition | `diag(2, 1/2)`; Zhang Def 2 and Cor 1 | `C = 1`, `c = log 2`; source asks no continuity | holds; attribution loose | C02 |
| 4.6a supercritical example | `α = 0`, `[[3 cos 2πx, −1],[1,0]]` | `ρ > 1` where `|3 cos 2πx| > 2`; quarter turn at `x = 1/4`, norm `1` | holds | none |
| 4.6a description by `L` and `ω` (Beyond) | even, convex, piecewise affine `ε ↦ L` | `ω ≥ 0`; `ω = 0` iff constant near `0`; four cases match Avila Thm 6, Remark 3 | holds | none |
| 5.4 no splitting without two-sided rates | `diag(2,1/2)` for `x ≥ 0`, `diag(1/2,2)` for `x < 0` | `A(−m, 0) = diag(2^m, 2^{−m})`; rates `(log 2, log 2)` and `(−log 2, −log 2)` in the two directions | Check correct | none |
| 5.4 uniform rates, projection bound | two lines at angle `θ` in `ℝ²` | `γ = sin θ`, `‖P‖ = 1/sin θ ≤ 2/γ = d^{d/2}/γ`; general: `‖M‖ ≤ √d`, `‖M⁻¹‖ ≤ d^{(d−1)/2}/γ` | holds | none |
| 5.4 volume growth | `diag(2, 2, 1/2)` | `log det = log 2 = 2 log 2 − log 2` | holds | none |
| 5.5 positive proportionality | `a`, `2a`, `b` on `ℝ²`; `χ`, `−χ` | two classes; different classes, same kernel | holds | none |
| 5.6 agreement `E^{[χ]}_s = E^{[χ]}` | `diag(e^a, e^{2a}, e^b)`; `χ = a + b` | `span(e₁, e₂)`; `(1,−2)` gives `span e₃`, `(−2,1)` gives `span(e₁,e₂)`, intersection `0` | holds | none |
| 5.6 `E^s_a` at `a = 0` | `F_n = id` | exponent `0` for `v ≠ 0`, so `E^s_0 = 0`, the empty sum | holds | none |
| 5.6 stable set through §6.9, truncation | `(2x, y/2)` on `ℝ²` | second axis for `ρ` and for `min(1, ρ)` | holds; one owner | none |
| 5.6 leaf on a product of toral automorphisms | `χ(i, j) = −i` | `S_f(p) × (S_g(q) ∩ U_g(q))`, countable second factor, path component `S_f(p) × {q}` | holds | none |
| 5.7 uniqueness of the splitting | `v ∈ E'^s` with centre component `w ≠ 0` | `C⁻¹ m(Daⁿ|E^c)‖w‖ ≤ ‖Daⁿ v‖ ≤ Cλⁿ m(Daⁿ|E^c)‖v‖` fails for large `n` | holds | none |
| 5.7 Anosov elements, `W^{ss} = W^s` | gap with `χ(F) ≥ 0`, `c = 0` | §8.9: `W^s_(<0) ⊆ W^ss ⊆ W^s_exp` | holds | none |
| 5.7 Anosov elements as partially hyperbolic ones | translations of `ℝ/ℤ` | source: all Anosov with `E^s = E^u = 0`; §7.12: none | differ when orbits are open | C03 |
| 5.7 second Check | `(i, j)`, `E^c` the second factor | contraction `μ_f^{−|i|}` against centre `μ_g^{∓|j|}`: domination iff `|i| log μ_f > |j| log μ_g` | holds | none |
| 6.2a convolution | `δ_g ∗ δ_x`; `2δ_g ∗ 3δ_x`; `ℤ/3`, `δ_1 ∗ δ_0` | `δ_{gx}`; mass `6`; `(μ∗ν)({1}) = 1` | holds | none |
| 6.2a measurability of continuous actions | pin: `ContinuousSMul.measurableSMul₂` | `SecondCountableTopologyEither`, `OpensMeasurableSpace M`, `BorelSpace α` | as stated | none |
| 6.2b stationary, not invariant | `x/2`, `(x+1)/2`, Lebesgue on `[0,1]`, `B = [0, 1/4]` | `½·½ + ½·0 = 1/4 = λ(B)` | holds | none |
| 6.3 needs 6.2b | Furstenberg's formula | uses a `ν`-stationary `η` on `ℙ ℝ E` | edge correct | none |
| Prior formalization, Mathlib | `Mathlib/Dynamics/BirkhoffSum/Maximal.lean` at the pin | `setIntegral_birkhoffSumSup_nonneg`, `mul_measureReal_lt_birkhoffAverageSup_le_norm` | as stated | none |
| `Suggested.lean` with `TauCeti.cocycle` | elaboration at head | 32 `sorry`, no error; `M = E →L[ℝ] E` | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | EigenvalueAndSingularValueInequalities §2.4 | on `main` | yes | product formula and submultiplicativity for real inner product spaces |
| 4.2 | EigenvalueAndSingularValueInequalities §2.4 | on `main` | yes | through 3.1: `‖⋀ᵏ B‖ = ∏_{i<k} sᵢ(B)` for every `k`, real inner product spaces; gives the `log⁺` bound and `σ_{d−1} = ‖⋀ᵈ B‖ / ‖⋀ᵈ⁻¹ B‖` |
| 4.4 | ProbabilisticAndMetricNumberTheory §4.1 | on `main` | yes | Birkhoff for integrable real `f`, limit the conditional expectation |
| 4.5 | EigenvalueAndSingularValueInequalities §5.2 | on `main` | yes | Horn's product inequality over `𝕜 = ℝ` or `ℂ` |
| 5.6 | HyperbolicDynamicsAndThermodynamicFormalism §6.9 | this pull request | yes | `W^s_exp` for a continuous map of a metric space; equivalence relation in its API |
| 5.7 | HyperbolicDynamicsAndThermodynamicFormalism §7.8 | this pull request | yes | continuous subbundles, bounded projections |
| 5.7 | HyperbolicDynamicsAndThermodynamicFormalism §7.12 | this pull request | yes | `E^s`, `E^u` nonzero at every point, `E^c` may be zero (C03) |
| 5.7 | HyperbolicDynamicsAndThermodynamicFormalism §8.9 | this pull request | yes | equal or disjoint; `W^s_(<c) ⊆ W^ss ⊆ W^s_exp` under a gap |
| 6.3 | ProbabilisticAndMetricNumberTheory §4.1 | on `main` | yes | unchanged use |

- Source locators checked against the text: 19 (Avila 10, Zhang 2, Spatzier–Vinhage 7); all found at the stated place and printed page.
- Library declarations opened at the pin: `TauCeti.cocycle`, `cocycle_add`, `cocycle_const` (`TauCeti/Dynamics/Cocycle/Basic.lean`); `mconvolutionPower`, `mconvolutionPower_succ'` (`TauCeti/MeasureTheory/Group/Convolution/Power.lean`); 17 Mathlib names of the new contract entries, each in the file the contract gives.
- Cross-roadmap citations resolved: 9 in *Needs* lines (table above), 2 in prose (RandomWalksOnFiniteGroups §1.1, KestenAmenabilityAndSpectralRadius §1.1, both on `main`).
- Record: no layer or item removed; the two Lean declarations dropped (`cocycle`, `cocycle_add`) stay as items of 4.1 with their Tau Ceti names.
- Automatic checks: all passed. Elaboration: 32 `sorry` warnings, no error. No theorem is added to `Suggested.lean`, so the one-tactic probe had nothing new to test.
- Dependency check: `depcheck: 27 roadmaps, 115 edges, 0 problem(s)`; no upward edge, no cycle.
- Pull request text: the folder's paragraph (11 sections, two imports, 25 `#check` lines, the dropped declarations, the new supplier, the three sources) agrees with the head.
- Downstream use: not rerun, this being a review of the change; FirstPassagePercolationShapeTheorem consumes only the untouched §7.2.

Overlap check: read FirstPassagePercolationShapeTheorem (open), ClassicalErgodicTheory, HyperbolicDynamicsAndThermodynamicFormalism, BranchingProcessesAndRandomGraphs, and searched every roadmap for stationary measures, Schrödinger cocycles, coarse Lyapunov objects and Lyapunov regular points; exponential, partially hyperbolic and strong stable sets: owned by HyperbolicDynamicsAndThermodynamicFormalism §§6.9, 7.12, 8.9 and cited; half-line Jacobi operators: JacobiOperatorsAndIndeterminateMomentProblems, a different operator; nothing else shared. The third list is empty.

Source independence: changed passages only; 8 passages compared with 3 sources (Avila2015 lines 69–95, 263–274, 312–343, 396–398; Zhang2019 lines 169–182, 324–327; SpatzierVinhage2019 lines 165–168, 735–742, 776–780, 834–841), none shared beyond formulas and standard terms; largest share Viana 2014, 38 of 129 source mentions, not readable; contents not compared, the diff adding, removing or reordering no layer.

Research link: 4.5–4.6a state the objects of Avila's global theory of one-frequency Schrödinger operators (Avila 2009/2015) and Johnson's theorem (via Zhang 2019); 5.4–5.7 those of Spatzier–Vinhage's classification of Cartan actions (2019/2023); Layers 4–6 feed Pesin theory and one-dimensional Anderson localisation. Rests on the README's Beyond section and the three texts read.

## Not verifiable

- Viana 2014, Viana–Oliveira 2016, Barreira 2017, Durrett: no legal copy to read; the locators of the sampled untouched sections 2.4, 4.1, 4.2, 4.3, 6.1, 6.3 and 7.1 into them were not checked.
- Kallenberg 2021 and Benoist–Quint 2016: settled as uncertified, cited by locator only.
- Avila, Acta Math. 215 (2015): only arXiv v1 was read, which is the version the README cites.
- 4.4, 6.2a and 6.2b: no locator to check (C01).

Automatic checks set aside as false positives: the name resolver lists three names as found in no library (the almost-everywhere limit, its ergodic form and the limit of the integrals, of a subadditive process); they are this roadmap's own declarations in `Suggested.lean`.

## Source issues

- **Misprint** in Avila2015 at Theorem 5, p. 7: the source says "quantizatized" in the theorem's title; it should be "quantized"; affects nothing.

## For the human reviewers

- Not tested: Viana, *Lectures on Lyapunov Exponents* (2014) has the largest share of the source mentions (38 of 129) and could not be read; wording and contents were compared only with Avila, Zhang and Spatzier–Vinhage.
- Licence: the three new sources are arXiv preprints read in the versions cited (0905.3902v1, 1305.4226v4, 1901.06559v5); no reuse of tables, figures or formalised code was found.
