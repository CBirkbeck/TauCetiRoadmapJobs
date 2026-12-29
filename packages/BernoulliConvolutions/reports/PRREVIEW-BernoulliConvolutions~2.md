# Review of BernoulliConvolutions (pull request #10163 at 4c2a8e6)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding in the mathematics, supplier contracts, or Lean signatures. There are three small corrections and no format notes. Seven cited texts remain inaccessible, including the survey needed to finish the source-arrangement comparison; a human must assess those verification limits. A recent announcement also leaves an unresolved question about the remark that absolute continuity at `2/3` is open.

## C01 — The moments parenthesis still obscures which conclusions the Lean theorem contains

The parenthesis in `TauCetiRoadmap/BernoulliConvolutions/README.md`, lines 111–112, says “which formalizes mean zero, variance, and fourth moment, together with symmetry and kurtosis ratio”. This can still be read as attributing all five conclusions to `bernoulliConv_moments`, whereas `Suggested.lean`, line 62, has exactly the first three. Write: “`bernoulliConv_moments` states mean zero, variance, and fourth moment; symmetry and the kurtosis formula are additional targets below.” No mathematical statement needs changing.

## C02 — The declaration count in the pull request description is stale

The description says “20/20 `Suggested.lean` declarations linked to `README.md`”. The file has 21 declarations: seven definitions and fourteen theorems, all named in the README. Replace that sentence with “The README names all 21 declarations of `Suggested.lean`.”

## C03 — The new double-zero citation should name the result that gives the numerical interval

The Check of 4.2, `TauCetiRoadmap/BernoulliConvolutions/README.md`, lines 373–374, identifies Shmerkin–Solomyak only by year. The cited interval is exactly Theorem 2.5(i) of [arXiv:math/0504545v1](https://arxiv.org/abs/math/0504545v1), printed p. 6; the comparison with real coefficients appears in §6.1, printed p. 18. Add those locators, identifying the preprint version if using its numbering. Both numerical claims are supported.

## Questions for the author

- Does the “open problem” remark in 4.3, `TauCetiRoadmap/BernoulliConvolutions/README.md`, line 416, need qualification? A [December 2026 assessment](https://aiproofwatch.com/updates/the-bernoulli-convolution-at-two-thirds-has-a-square-integrable-densit-4a2cf5f6) identifies Rahil Banthia’s manuscript and a claimed Lean proof at `anotb/bernoulli-two-thirds`, commit `713e5bd60f87`. The source service could not classify its host, so neither the manuscript nor its proof was verified here. This announcement is not treated as a proved result or a blocking finding.

## Verified sound

The previous review had no findings. Its seven corrections and two notes were checked individually before the full review:

| Earlier remark | Passage at this head | Result |
|---|---|---|
| C01, obsolete PR description | Description now names “Layer 2: Jessen–Wintner”, “Layer 3: Erdős”, and the two suppliers on main. | Repaired; the separate declaration-count slip is C02 above. |
| C02, scope overclaim | README lines 14–15: “classical theory … through Solomyak’s almost-everywhere absolute-continuity theorem”. | Repaired. |
| C03, prose/signature matching | 2.2 says “which is the statement carried by”; 3.1 groups non-decay and singularity; 4.3 distinguishes the benchmark’s consequences. | Repaired for these three; the moments parenthesis is partly repaired, C01 above. |
| C04, benchmark padding | Both benchmark docstrings now say “sanity-check instantiation”. | Repaired as requested; the author’s labelled checks stay. |
| C05, fair coin | Lean line 27 uses `ProbabilityTheory.bernoulliMeasure true false`. | Repaired. |
| C06, missing source locations | 0.2 has “p. 541”; 1.1 “pp. 541–545”; 2.2 “pp. 834–837”; 3.1 “pp. 974–976”; 4.2–4.3 give sections/pages. | Locators supplied; Erdős verified, the inaccessible originals remain unverified. |
| C07, supplier descriptions | README line 263 says “the definition of”; lines 516–517 give the geometric trace bound and its consequence. | Repaired; both supplier sections reopened. |
| N01, undeclared identifiers | 2.2 now says “decimation / convolution identity”; 4.1 “Garsia’s separation lemma”; 4.2 names its series mathematically. | Repaired; no remaining own-name mismatch. |
| N02, exceptional-set attribution | README line 428: “by Erdős’s theorem (§3.1)”. | Repaired. |

The earlier double-zero question is answered by Shmerkin–Solomyak Theorem 2.5(i). The earlier question about the precise original non-atomicity locator remains unverified, although the direct proof and Erdős’s p. 974 account both support the conclusion.

The headline list in the opening consists of self-similarity and moments, the characteristic function and non-atomicity, support and the half/Cantor laws, pure type and root-of-half smoothness, Pisot singularity, Garsia bounded density, and Solomyak almost-everywhere `L²` density. The file states these results on native measures; affine normalization is the elementary bridge between its two explicit series definitions. None needs an absent carrier or a substitute predicate.

| statement | instances tried | computed left side | computed right side | result / change |
|---|---|---|---|---|
| Fair coin definition | `true`, `false`, whole space | masses `1/2`, `1/2`, `1` | fair probabilities `1/2`, `1/2`, `1` | agree; biased coin excluded |
| Product probability | two coordinates, prescribed bits | cylinder mass `(1/2)(1/2)=1/4` | independent fair-pair mass `1/4` | agree |
| Symmetric and unit series | `λ=1/2`, all true/all false | symmetric values `2,−2`; unit values `1,0` | affine map `x/4+1/2` gives `1,0` | agree |
| Affine normalization | `λ=2/3` | `Y=X/6+1/2`; `Var(Y)=1/20` | `(1/6)²(9/5)=1/20` | agree |
| Series continuity and boundedness | common first `N` signs | tail difference at most `2λᴺ/(1−λ)` | tends to `0`; total bound `(1−λ)⁻¹` | correct uniform bound |
| Total-function boundary control | `λ=0`; `λ=1` unit series | at `0`, law has masses `1/2`; at `1`, unit series is `0` | non-atomicity would fail; support `[0,1]` would fail | both excluded by `0<λ<1` |
| IFS invariance | `λ=1/2`, uniform on `[-2,2]` | weighted images have density `1/4` a.e. on `[-2,2]` | original density `1/4` | agree |
| IFS uniqueness | hypothetical invariant probability, frequency `t` | `φ(t)=cos(t)φ(λt)` | iteration gives `∏ cos(λⁿt)`, since `φ(0)=1` | same law; supplier covers all probabilities |
| Refinement operator | `λ=1/2`, uniform density, `x=1` | `g(4)+g(0)=0+1/4` | `g(1)=1/4` | agree a.e.; endpoints need no pointwise equality |
| Symmetry and odd moments | flip every sign | `X↦−X`; `E[X]=−E[X]` | odd moments `0` | fair product invariant under flipping |
| Exact moments | `λ=1/2` | uniform moments `4/3`, `16/5` | formulas give `4/3`, `16/5` | agree |
| Exact moments and kurtosis | `λ=2/3` | `E[X²]=9/5`; `E[X⁴]=2349/325` | ratio `(2349/325)/(9/5)²=29/13` | agree |
| Characteristic-function convention | two signs, `t=π`, `λ=1/2` | average `exp(iπ(ε₀+ε₁/2))=0` | `cos π·cos(π/2)=0` | no `2π` factor |
| Infinite product and Viète Check | `λ=1/2`, `t=π/4`; `t=0` | product `2/π`; at zero `1` | uniform transform `sin(2t)/(2t)=2/π`; zero value `1` | agree; quotient excludes `t=0` |
| Non-atomicity route | maximal atoms, `λ=1/2` | maximal location at most `−2`; minimal at least `2` | minimal location at most maximal | contradiction; all atom masses `0` |
| Support dichotomy | `λ=1/3,1/2,2/3` | symmetric gap lengths `1,0,−2` | full interval iff `λ≥1/2` | both directions agree |
| Half law | unit interval; symmetric interval | unit mass `1`; symmetric density `1/4` over length `4` | normalized Lebesgue mass `1` | agree |
| Cantor dimension and singularity | `λ=1/3`, `λ=1/4` | `2λˢ=1` gives `s≈0.6309298`, `s=1/2` | `log 2/log(λ⁻¹)` gives same values | dimensions below `1`; volume `0` |
| Dimension boundary control | `λ=2/3` | interval dimension `1` | unrestricted Cantor formula gives `1.7095113` | correctly excluded from Cantor theorem |
| Pure-type route | prefix `(-1,+1)`, `N=2`, `λ=1/2` | prefix sum `−1/2`, `c₂=3/2`, difference `−2∈D` | tail event mass equals singular mass, hence `0` or `1` | algebraic subgroup closure, not topological closure |
| Pure-type mixture Check | `½ν₁⁄₃+½ν₁⁄₂` | singular mass `1/2`, AC mass `1/2` | neither mass is `0` | general mixtures need not have pure type |
| Decimation | `λ=1/2`, `k=2` | variance `4/3` | `(1+1/4)/(1−1/16)=4/3` | matches scaled independent factors |
| Root-of-half smoothness | `k=1,2,3` | uniform; trapezoid; quadratic spline | bounded; `C⁰`; `C¹` | `k≥2` matches Lean differentiability order |
| Smoothness witness | `k=2`, interval half-widths `2,√2` | convolution density at `0` equals `1/4`; endpoint value `0` | continuous trapezoid with same values | distinct widths correctly retained |
| Pisot definition and boundary | `θ=φ`, `θ=2`, `θ=3/2` | other conjugate `−1/φ`; none; integrality fails | Pisot: true, true, false | strict `λ>1/2` excludes `θ=2` |
| Erdős non-decay | `θ=φ`, product truncated at 99 tail factors | tail `≈0.08132339`; limiting modulus `≈0.00661349` | product limit is tail squared, positive | numerical witness; trace argument proves positivity |
| Erdős boundary control | `θ=2`, `λ=1/2` | tail factor `cos(π/2)=0` | uniform Fourier transform tends to `0` | excluded endpoint is essential |
| Golden-ratio sanity check | `λ=(√5−1)/2` | support radius `≈2.618034`; singular law | general support and Pisot results give both | labelled instantiation retained |
| Plastic-number Check | root of `x³−x−1` | `θ≈1.324718`; reciprocal `≈0.754878` | reciprocal lies between `1/2` and `1` | supplier §6.48 applies |
| Garsia definition | `√2`, `φ`, `3/2` | constant norms `2,1`; `3/2` not integral | Garsia: true, false, false | norm and conjugate tests distinguish objects |
| Garsia cubic example | real root of `x³−x²−2` | root `≈1.69562077`; other moduli `≈1.08605204` | constant coefficient modulus `2`; all moduli above `1` | agrees |
| Garsia separation | `β=√2`, prefix lengths `1,2,4` | minimum gaps `2,0.58578644,0.12132034` | gaps times `2ⁿ`: `4,2.34314575,1.94112550` | consistent with uniform positive separation constant |
| Garsia separation degeneracy | `n=0` | exactly one empty prefix | no distinct prefix pair | vacuous case handled |
| Garsia density bound | interval length `L`, prefix length `n` | bound `2L/c+2·2⁻ⁿ` after averaging tail translates | limit `2L/c` | yields bounded density; tail averaging preserves bound |
| Standard transversality barrier | double-zero equations | `x≈0.649137861`, `c≈0.087529399` | `h(x)=0`, `h′(x)≈4.1·10⁻¹⁵` | double zero exceeds `0.649` |
| First subseries barrier | omit indices `3j+2` | double zero `≈0.716202490`, `c≈0.855951748` | at `0.71`: `h≈0.000673965`, `h′≈−0.213866796` | threshold exceeds `0.71` |
| Second subseries barrier | omit indices `3j+1` | double zero `≈0.769874674`, `c≈−0.395116010` | at `0.71`: `h≈0.078927523`, `h′≈−2.187232659` | threshold exceeds `0.71` |
| Transversality measure bound | `g(x)=1−x−x²`, near its zero | zero `≈0.618034`; derivative `−√5` | sublevel length `≈2r/√5` | linear-in-`r` behavior agrees |
| Integer-coefficient failure threshold | Shmerkin–Solomyak Theorem 2.5(i) | `0.6684755<α₂<0.6684757` | `α₂<0.70710678` | Check supported; C03 adds locator |
| Density criterion | uniform `[-2,2]`; a unit atom | inner lower-density integral `1/4`; atom limit `∞` | `∫f²=1/4`; atom fails finiteness | criterion separates AC and atomic cases |
| Subseries branching | `λ=2/3` | `4λ³=32/27>1`; omitted series ratio `λ³=8/27` | branching condition holds; omitted factor is Cantor-singular | convolution step permits singular factor |
| `L²` convolution preservation | density `f`, probability `δₐ` | new density `f(x−a)` | same `L²` norm | matches Minkowski bound with equality |
| Solomyak covering | `k=2,3`; lower bridge | `0.62996052<0.649`; `0.70710678<0.71`; `0.79370053<0.84089642` | successive open intervals overlap | covers `(1/2,1)` |
| Null-set transfer | `λ↦λᵏ`, `λ>1/2` | derivative `kλ^(k−1)>0` | local inverse derivative finite | exceptional sets pull back to null sets |
| Solomyak exceptional set | golden-ratio reciprocal | singular mass `1` | exceptional singleton has Lebesgue mass `0` | consistent with almost-everywhere theorem |
| Two-thirds sanity check | `λ=2/3` | supports `[-3,3]`, `[0,1]`; moments `9/5`, `2349/325`; unit variance `1/20` | all six Lean clauses give these same values | no absolute-continuity claim in signature |

Every supplier citation used by a numbered section was resolved on main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FractalGeometry §1.4 | yes | yes | Coding map and product-space construction, README line 157. |
| 0.1 | FractalGeometry §1.5 | yes | yes | Unique Borel self-similar probability, README line 186. |
| 1.1 | FractalGeometry §1.3 | yes | yes | Unique nonempty compact attractor, README line 132. |
| 1.1 | FractalGeometry §4.3 | yes | yes | Disjoint-image dimension theorem, README line 526. |
| 1.1 | FractalGeometry §5.1 | yes | yes | Symmetric Cantor dimension for `0<c≤1/2`, README line 631. |
| 3.1 | ClassicalArithmeticCompletion §6.47 | yes | yes | Geometric trace bound, README line 12580. |
| 3.1, definition citation | ClassicalArithmeticCompletion §6.1 | yes | yes | Pisot predicate includes degree one, README line 11364. |
| 3.1, Check only | ClassicalArithmeticCompletion §6.48 | yes | yes | Plastic number and its Pisot property, README line 12603. |

- Source sample: all nine named sections assessed; the exact Erdős locator and the new double-zero result were read, and seven other original texts were attempted without success. Var18 §§1–2 independently corroborates the definition, pure type, half/Cantor laws, root parameters, and Erdős/Garsia/Solomyak statements; it does not certify the inaccessible locator numbers.
- Pinned Mathlib: 13 declarations opened, including `bernoulliMeasure` (`Mathlib/Probability/Distributions/Bernoulli.lean:45`), `infinitePi` (`Mathlib/Probability/ProductMeasure.lean:354`), `charFun` (`Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:132`), `support` (`Mathlib/MeasureTheory/Measure/Support.lean:59`), `MemLp` (`Mathlib/MeasureTheory/Function/LpSeminorm/Defs.lean:168`), decomposition (`Mathlib/MeasureTheory/Measure/Decomposition/Lebesgue.lean:85`), zero–one law (`Mathlib/Probability/Independence/ZeroOne.lean:290`), Fatou (`Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean:238`), the two differentiation lemmas (`Mathlib/MeasureTheory/Covering/Differentiation.lean:164` and line 658), Besicovitch (`Mathlib/MeasureTheory/Covering/Besicovitch.lean:1021`), Riemann–Lebesgue (`Mathlib/Analysis/Fourier/RiemannLebesgueLemma.lean:268`), and algebraic subgroup closure (`Mathlib/Algebra/Group/Subgroup/Lattice.lean:330`).
- Pinned Tau Ceti: seven declarations opened: `IsPisot`, `isPisot_goldenRatio` (`TauCeti/NumberTheory/Pisot/Basic.lean:61` and line 119); `rademacherMeasure` (`TauCeti/Probability/Distributions/Rademacher/Basic.lean:48`); `IFS` (`TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Basic.lean:62`), its measure uniqueness (`TauCeti/Topology/MetricSpace/IteratedFunctionSystem/SelfSimilarMeasure.lean:390`) and disjoint dimension theorem (`TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Similarity/Disjoint.lean:160`); Minkowski (`TauCeti/MeasureTheory/Integral/MinkowskiIntegral.lean:181`). These are general inputs, not existing proofs of the Bernoulli-specific targets.
- Native definitions checked: `charFun` uses `exp(⟪x,t⟫I)`; `infinitePi` is zero unless every factor is a probability measure; `AddSubgroup.closure` is the generated subgroup; `MemLp` requires finite `eLpNorm`, which implies a.e. strong measurability at this pin. The explicit fair coin satisfies the product’s probability condition; no missing topology or measurability assumption changes a signature.
- Supplier audit: eight section citations resolved; no new supplier gap, upward edge, cycle, removed base unit, or change outside this folder. The roadmap is new, `core = true` is appropriate, and no existing-unit fingerprint classification is required.
- Automatic checks: all worker checks passed, including the targeted build and supplier-gap check. Independently rerun output: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; `sections: 0 finding(s) against df7d3363b19f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Lean: direct elaboration succeeded with exactly 14 `sorry` warnings; all 21 declarations were independently elaborated with `#check @name`, with no lost binder. Scratch `simp`, `rfl`, and `infer_instance` probes left all 14 proofs admitted; pinned near-matches are elementary cosine/log/coercion or smooth-approximation facts, not these laws. No `set_option`, sorry’d data, or empty predicate was found.
- Filed text: none found.

Downstream use: Solomyak’s theorem (opening and §4.3), five clauses: law → §0.1 and `bernoulliConv`; parameter measure → `volume.restrict (Ioo (1/2) 1)`; nonnegative density → §4.3 existential; square integrability → `MemLp f 2 volume`; identification of law → `Measure.withDensity`. All five occur together in `solomyak_ae_absolutelyContinuous_L2`; its route uses §4.2, §2.2 and the pinned differentiation/Minkowski inputs.

Downstream use: Erdős’s theorem (opening and §3.1), five clauses: contraction interval → explicit `hrhalf`, `hr1`; law → §0.1; Pisot inverse → `TauCeti.IsPisot`; non-decay along `πθᵏ` → §0.2 plus ClassicalArithmeticCompletion §6.47; singularity → §2.1 and Riemann–Lebesgue. All five occur in `erdos_pisot_singular` at the elaborated type.

Downstream use: Garsia’s theorem (opening and §4.1), five clauses: law → §0.1; algebraic conditions → real-body `IsGarsia`; measurable density → §4.1 and `Measurable`; finite global bound → `C<⊤` and `∀x,f x≤C`; equality of measures → `Measure.withDensity`. All five occur in `garsia_absolutelyContinuous_bounded_density` without an ad hoc carrier.

Overlap check: read SelfAffineCarpets (#3909), FractalGeometry, ProjectionsSlicesAndKakeya, GraphDirectedSystemsAndSchiefsTheorem and LocalLimitTheorems (main and #6810), and DimensionOfMeasuresAndDigitSets (main). Generic IFS/coding/self-similar measures and Cantor dimensions belong to FractalGeometry and its pinned Tau Ceti implementation; projection/capacity theory belongs to ProjectionsSlicesAndKakeya; carpets to SelfAffineCarpets; graph-directed systems to GraphDirectedSystemsAndSchiefsTheorem; local limits to LocalLimitTheorems; digit-measure dimensions to DimensionOfMeasuresAndDigitSets. No second owner of the Bernoulli-specific targets was found. The additional search of main, indexed open heads and board packages found only this roadmap and FractionalPartsOfRationalPowers’ explicit exclusion; SeriesOfIndependentRandomVariables owns general convergence theory, not these parameterized laws.

Source independence: 16 passages compared with 3 texts (Erdős 1939, Var18, Shmerkin–Solomyak arXiv:math/0504545v1), without copied prose identified. Largest share: Peres–Schlag–Solomyak 2000, 5 of 16 explicit body locator occurrences, excluding bibliography repetitions and unlocated author/year mentions. Its text and contents were inaccessible, so independence from its arrangement is not certified. The readable texts have different section scopes; the roadmap’s internal order is supported by the stated construction, pure-type, Fourier and transversality dependencies.

Research link: Var18 §§1–2 and §4 connects Erdős, Garsia and Solomyak to the dimension and absolute-continuity programme of Hochman (2014) and Shmerkin (2014). These are mathematical probability and harmonic-analysis theorems, starting directly from product measures and the pinned IFS library. None of the cited authors or repository owners matches `tc-agent-metamath`.

Scope: mainstream mathematics — Jessen–Wintner, Trans. AMS 38 (1935); Kershner–Wintner/Wintner, Amer. J. Math. 57 (1935); Erdős, 61 (1939); Garsia, Trans. AMS 102 (1962); Solomyak, Annals 142 (1995); Peres–Solomyak, MRL 3 (1996); PSS, Birkhäuser (2000). Venues cross-checked in Var18’s bibliography and available publisher metadata.

## Filed text

Filed text: none found.

## Not verifiable

- Jessen–Wintner, Theorem 35: AMS returned HTTP 403; the pure-type conclusion is corroborated by Var18 §1, but the original number and non-atomicity attribution were not certified.
- Kershner–Wintner, p. 541 and pp. 541–545: the source service did not establish open access at JSTOR; Erdős p. 974 corroborates the support dichotomy without certifying these page ranges.
- Wintner, pp. 834–837: the source service did not establish open access at JSTOR; Var18 §2.2 corroborates the root-of-half convolution argument.
- Garsia, Theorem 1.8: AMS returned HTTP 403; Var18 Theorem 2.4 corroborates bounded density, but not the primary theorem number.
- Solomyak, §§2–4 and main theorem p. 611: the service found no readable legal text; Annals metadata confirms publication, and Var18 Theorem 2.6 confirms the headline conclusion.
- Peres–Solomyak, §§2–3 and “Theorem 1.1”: publisher HTTP 403; exact numbering and the detailed transversality/differentiation proof were not checked against this text.
- Peres–Schlag–Solomyak, §§2–4 and “Theorem 2.1”: source service rejected the abbreviated author-page address; neither those locators nor the contents comparison was certified.
- Shmerkin–Solomyak: the arXiv version’s Theorem 2.5(i) and §6.1 were checked; numbering in the published 2006 edition was not compared.
- The December 2026 claim about `2/3`: only the announcement was readable; the source service declined the manuscript’s unclassified GitHub raw host. The claimed proof and present open-problem status remain unverified.

## Source issues

- **Misprint** in Var18 at §2.1, after Theorem 2.1, printed p. 2: the source says every conjugate of a Pisot number lies inside the unit disc; it should be a real algebraic integer greater than one whose other conjugates lie inside the unit disc; affects nothing.
- **Misprint** in Var18 at §2.2, after Theorem 2.4, printed p. 4: the source says roots of `x^(p+n)−x^n−2` give further contraction parameters; it should be reciprocals of the positive roots greater than one; affects nothing.

## For the human reviewers

- Peres–Schlag–Solomyak 2000 has the largest locator share. Its wording and contents comparison could not be completed because the source service rejected the abbreviated author-page URL; decide whether the available verification is sufficient for final approval.
- The primary locators listed under Not verifiable remain uncertified. Accessible secondary statements and independent computations support the roadmap’s claims, but do not establish those originals’ theorem numbers or page ranges.
