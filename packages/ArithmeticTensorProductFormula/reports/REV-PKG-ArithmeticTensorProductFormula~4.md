<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41351#issuecomment-7919878736 -->
Review (codex) of 837cbff

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Decision 1 covers the formal OpenAI tensor development and its unrefereed source. The subject is mathematics and starts from native Gaussian, sphere and characteristic-function APIs. The two general analytic supplier additions extend Site-only source results; no refereed source at their full generality was identified in the supplied source set. The earlier scope question therefore remains only for those additions, not for the covered tensor development.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 20 passages compared with 2 source works: the 15 seeded targets and five further passages (§§3.3,4.1,4.6,9.3,10.3). No copied expressive passage was established. Of 49 locator paragraphs, OAI26lib appears positively in 48 and OAI26RHE in 18. OAI26lib's relevant file/declaration organization and the manuscript contents on printed p.16 were compared: the manuscript puts masks before scored volumes, whereas the Needs lines here force widths → prices → scores → volumes and Bose/features → masks → switch. No one-to-one source chapter plan was found.

**Research link:** OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored prices, Bose integrals and the two-wire estimate in their arithmetic tensor programme. This is the connection documented by the README and source, not verification of the full claimed arithmetic applications.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) A site outside the support has one quotient class only when the word set is nonempty.

   The explanation in §3.2 identifies two tuple carriers which need not agree in the allowed empty case. In `packages/ArithmeticTensorProductFormula/README.md`, line 436, “those outside the support contributing one class each” is false for X = ∅. Take one site a and the full equivalence relation on ∅. Its support is empty, but its quotient has zero classes. Thus the product over all sites has cardinality 0, whereas the product over the empty support has cardinality 1. This is exactly the distinction already respected by §2.2, line 266. `ClassTuple` in `packages/ArithmeticTensorProductFormula/Suggested.lean`, line 437, really uses all sites. A probe against the pinned Mathlib verified `IsEmpty (Quotient (⊤ : Setoid Empty))` by `inferInstance`, and `Nonempty (Empty → Empty)` by the empty function.

   Qualify that sentence, without changing the Lean definition: “For nonempty X, each site outside the support contributes one class, so the all-site tuples agree with the support-indexed description. For X = ∅ the expansion is zero and its price is −∞.” On the counterexample the carriers still have sizes 0 and 1, but both expansions are zero, so the intended price comparison is valid. The existing empty-layout Check can mention this second empty-carrier instance.

2. **F02** (P2) The headline nonarchimedean dictionary requires the tariff's flag to be off.

   The opening statement promises the dictionary for more tariffs than §2.4 or its Lean theorem permits. The second headline in `packages/ArithmeticTensorProductFormula/README.md`, line 7, assumes a “tariff with nonarchimedean absolute value”. In §2.1, lines 209–216, nonarchimedeanness of the absolute value is required when the flag is off, but does not force the flag off. OAI26lib `HeckeWeil/T/Defs.lean`, `Tariff`, extraction lines 33–38, has precisely this one-way implication. The actual theorem `isPrice_iff_isLocalPrice`, `Suggested.lean` line 392, correctly requires `C.arch = false`.

   For a concrete counterexample, take K = 𝔽₂, its trivial absolute value, scale 1, flag on, and width zero. The price P(T) = ln √#{x : T(x) ≠ 0}, with P(0) = −∞, satisfies the six tariff-price laws: support sizes multiply under tensor products, block supports are disjoint, the local bound is the defining operator-norm bound, and moving sites changes no coefficients. On a two-entry atom, P(e₁) = P(e₂) = 0 but P(e₁ + e₂) = ½ ln 2. Hence P/ln 2 takes the value ½ on the sum, whereas a local price at width zero must give max(0,0) = 0. Replace the opening hypothesis by “At a nonarchimedean tariff (flag off), with absolute value |·| and scale λ”. This agrees with §2.4 and excludes exactly this counterexample; retain the flag-on example as a negative control if desired.

**Summary.** Possibly out of scope: two general analytic supplier additions have no identified refereed source at their full stated generality. The previous finding and small correction are repaired, but two false formulations remain: the singleton-quotient explanation excludes an empty carrier, and the opening dictionary needs the tariff's flag to be off. Elaboration and dependency checks pass; there are two P2 findings, no small corrections and no format notes.

## Verified sound

### Previous remarks and the repair

- Previous F01 is **repaired**. The route of §10.3, `README.md` line 1411, now says the generated box “injects into the finite product” of classes met by the generating set. In the new Check, line 1431, X = {00,01,10} and G = {01,10} give a generated box of size 3 inside a product of size 4, missing 11. Separation proves injectivity; surjectivity is neither used nor claimed. OAI26lib `HeckeWeil/Prism/Sale/Basic.lean`, `finite_hullBox`, extraction lines 31–45, uses this injection. For G = {00} the sizes are 1 and 1; for empty sites separation forces at most one word. Without separation, X = ℕ with full data at every site and G = {0} has an infinite hull, so the stated separation assumption matters.
- Previous C01 is **repaired**. The opening, line 3, now names “the rank of such a curve equals the order of its L-function at s = 1” and “Tate–Shafarevich groups of abelian varieties over number fields are finite”, alongside the zero-location goal. It explicitly says the assemblies use named inputs and that this roadmap “proves none of them”. The named packages' introductions describe the rank assembly and the conditional period-bound reduction; the opening does not assert that this package proves those inputs.
- The search for the repaired product-identification pattern included layouts, expansions, generated boxes and their Lean carriers. It found R01 in the expansion explanation. The three-corner repair itself is sound. The new introductory paragraph was checked against the three named application packages; R02 concerns the separate dictionary bullet, not the added application paragraph.
- Earlier mathematical repairs remain present: the shift and product rules in §6.2 require the original comparison; §2.5 retains all three dictionary clauses; §1.4 retains the filed constant-10 bounds beside the stronger constant-4 bounds; §9.4 retains the contextual RadonTransform §6.1 citation.

### Elaboration, signatures and headline coverage

`lake env lean` on the package's `Suggested.lean`, run against the pinned content libraries, exited 0 with only nine `sorry` warnings. No missing Tau Ceti object required a build. Each of the two supplier additions also elaborated after being appended to a copy of its supplier's current `Suggested.lean`; only existing and added `sorry` warnings occurred. No command remains running.

All 59 elaborated declaration signatures were inspected using `#check @name` and compared with the definitions and hypotheses in the README. The three apparent missing `Field` binders in `pad`, `groupAlong` and `toBits` are unnecessary: coordinate rearrangement and price rescaling do not use field operations. The price theorems retain their field and tariff hypotheses. Gaussian results retain the Borel instances they need, and the switch constant is quantified before the field, tariff, price, row type and geometric parameters. No signature was changed.

| headline from the README | declaration in Suggested.lean | substantive hypotheses retained |
|---|---|---|
| §1.2 Gaussian formula | `firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup'` | nonempty finite set, containing finite-dimensional subspace, Borel Gaussian |
| §1.2 far-point limit | `tendsto_firstIntrinsicVolume_insert_smul_sub` | unit orthogonal vector, J → +∞ |
| §2.4 nonarchimedean dictionary | `isPrice_iff_isLocalPrice` | flag off; powered absolute value; forward, existence and uniqueness clauses |
| §2.5 archimedean dictionary | `isPrice_iff_isArchLocalPrice` | flag on; absolute value and scale; all three clauses |
| §9.5 hinge integral | `integral_hinge_boseMeasure` | positive threshold, or capped measure and nonnegative threshold |
| §9.5 homogeneous integral | `integral_boseMeasure_of_homogeneous` | q ≥ 1; measurable, positively homogeneous, sphere-bounded function |
| §11.5 Bose determination | `eq_boseMeasure_zero_of_integral_hinge_eq` | s-finite Borel measure, no atom at zero, integrable hinges equal to the actual Bose hinges |
| §12.1 weighted density estimate | `boseDensity_bound` | d ≥ 1, p₁ ≥ 0, max norm on focus coordinates, explicit constant |
| §13.1 switch estimate | `exists_abs_volumePerRow_switch_sub_le` | nonempty finite rows, nonarchimedean tariff, actual price at Gaussian width, r > 0 |

There is no omitted statable headline or substitute theorem. The arithmetic product formulas and the three application goals are explicitly assigned to the later programme, not asserted as this file's acceptance tests. The definitions supporting the nine theorems have bodies; the Prop-valued price structures spell out their laws. There is no sorry'd data, `set_option`, imported roadmap module or computational algorithm. The native coordinate carriers are reused with explicitly identified dictionary definitions, rather than a second tensor library.

Every one of the nine sorried theorems was probed with `rfl`, `infer_instance` and `simp` on a copy. None closed. The two added supplier theorems were probed in their supplier contexts with the same result. Reading the nearby pinned theorems below found no one-lemma proof of a kept headline. In particular Gaussian homogeneous integration is not arbitrary invariant-measure integration, and finite-measure characteristic-function uniqueness is not s-finite hinge determination. No padding correction is raised.

### Adversarial computations

This table covers the seeded sample, all headline groups, the repaired material, and both findings. Unchanged numerical witnesses from the previous review were rechecked where used; qualitative assertions without numerical witnesses were not treated as an earlier completed check. Values for non-Gaussian-width prices test the algebraic laws at that width, as the README explicitly says; they do not construct a price at Gaussian width.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| §1.1 Gaussian normalization | unit segment, empty set, singleton | √(2π)·1/√(2π) = 1; empty and singleton widths 0 | normalization correct | none |
| §1.2 intrinsic formula | dimensions 0,1,2,3 | dimension 0: 0 = 0; spherical constants c₁ = 2, c₂ = π, c₃ = 4; unit segment in dimension 3: 4·¼ = 1 | agrees with Gaussian value 1 | none |
| §1.2 far point | unit segment orthogonal to hub, J = 10 | W = (11+√101)/2 = 10.52493781; W−J = 0.52493781 → ½ = W(segment)/2 | correct factor ½ | none |
| §1.3 width laws | 3–4–5 triangle, pair ±e | width 6 ≤ 3+4 = 7; pair width 2 = 1+1; dilation −2 multiplies each by 2 | signs and bound correct | none |
| §1.4 radius bounds | sphere radius R in dimension 3; R = 0 | limiting width 4R, hence ≤10R; R = 0 gives 0 | filed and sharper bounds retained | none |
| §2.1 tariff correction | complex two-entry atom, λ = 1 | ln√2 = 0.3465735903 = ½ ln2; setting correction 0 gives 0 | flag-on correction necessary | none |
| opening dictionary | trivial absolute value on 𝔽₂, flag on, W = 0 | P(e₁+e₂)/ln2 = ½; local-price soft₀(0,0) = 0 | false opening hypothesis | R02 |
| §2.2 gluing | three corners, four corners, empty layout | missing tuple 11: 0 realizations versus 1 required; four corners: 1 each; empty-support product has 1 element versus 0 words | nonempty qualifier in §2.2 correct | none |
| §2.4 dictionary | 3-adic matrix 3·diag(1,3), scale 1 | operator norm ⅓; price −ln3 = ln2·(−log₂3) | nats/bits conversion agrees | none |
| §2.5 and added §8.6 | flag on, vector (3,4), W = 0, scale 1 | soft₁/₂(ln3,ln4) = ½ln25 = ln5 = 1.60943791; width-zero variant gives ln4 = 1.38629436 | correction λ/2 required | none |
| §3.2 all-site tuples | X = ∅, one site with full relation | quotient cardinality 0; all-site tuples 0; support-indexed tuples 1 | false singleton assertion | R01 |
| §3.2 scores and boxes | square and three-corner view | mixed difference of x₁x₂ is 1, of f(x₁)+g(x₂) is 0; hull of {01,10} contains 3 words | score and box tests discriminate | none |
| §§3.3,4.1–4.2 | cold entry price, T = (1,1), score (0,3) | price 3; face (1,0) price 0 ≤ 3; shift by 2 gives 5 = 3+2; tensor with score (0,2) gives 5 = 3+2 | signs and operations agree | none |
| §4.3 sums and copies | binary wire at a cut of width 1 | sum of two disjoint rank-one terms has rank 2; ln2 = soft₁(0,0) | equality and copies formula agree | none |
| §4.3 archimedean sum bound | e₁,e₂ at one site, W = 0, λ = 1 | sum price ln√2; general bound soft₁/₂(0,0)+½ln2 = ln2 | inequality holds; extra term nonnegative | none |
| §4.4 relocation | binary leg moved across a cut of width 1 | price increase ln2−0 = ln2; bound W({a,b})ln2 = ln2 | direction and cardinality agree | none |
| §4.4 convexity/translation | cold zero-width entry price; scores (0,2),(2,0), weights ½,½ | midpoint price 1 ≤ ½·2+½·2 = 2; translated value 2 = 2 | score convention correct; cut widths without the pair-distance hypothesis are not used for translation | none |
| §4.5 local operator | scalar 3 over the 3-adic field | output −ln3 = input 0 + toll −ln3 | bound attained | none |
| §5.3 hub subtraction | binary wire, r = 1, unit destination, J = 100 | (√10001−100)ln2 = 0.0034656493 → 0; omitting the archimedean correction would leave ½ln2 | normalization agrees | none |
| §6.2 comparison premises | wire at a ≠ 0 versus wire at 0, empty confinement | required support inclusion {a} ⊆ {0} is false; a shift does not turn it into a valid premise | prior repair retained | none |
| §7.1 determinants and shifts | diag(1,3) at 3-adic tariff; two rows shifted by 2 | total determinant change −ln3; total shift 2·2 = 4; wire product volume 0 = 0+0 | determinant and row factors agree | none |
| §7.2 labels and faces | cold two-row identity at 0, two row labels | total 0 = 0+0, label upper error 0; one-row face has volume 0 ≤ 0 | empty-support label term and face direction agree | none |
| §7.3 collapse | binary identity wire | cold: 0 ≤ ln1 = 0; archimedean: 0 ≤ ln√2−½ln2 = 0 | Frobenius correction agrees | none |
| §7.4 and added §8.7 | weights ½,½; values 0,2; widths 100,1000 | nats 1.0049999167,1.0004999999 → 1; bits 1.0034657082,1.0003465736 → 1 | weighted large-width limit correct | none |
| §7.4 countable maximum | cᵢ = −i, i ≥ 0, width 1; empty family | nats −ln(1−e⁻¹) = 0.4586751454; bits log₂2 = 1; empty supremum is −∞, unlike real log0 = 0 | nonempty/summable hypotheses necessary | none |
| §§8.1–8.2 fees | one-row shifted wire, J = 1; two-row wire with zero row scores | one-row fee 1 = ln e; two-row fee 2ln2 at J = 2; partition bound for zero volume is 0 = 0 | J > 0 and row normalization retained | none |
| §§9.1,9.3 densities | q = 1; q = 3,a = 0; uncapped r = 1,2 | β₁ = 0; Z₃(0) = 3; β(1) = 0.3170835603, β(2) = 0.0189139438; β(0) = 0 | antitonicity restricted to positive radius correctly | none |
| §9.2 and added §3.4 | standard Gaussian on ℝ³, positive coordinate | 1/√(2π) = 0.39894228 = 2√(2/π)·¼ | Gaussian calibration correct | none |
| added §3.4 generality | μ = δ₂+δ₋₂ on ℝ; noninvariant δ_e on ℝ³ | homogeneous integral 2 = 4·½, whereas total-mass variant gives 1; noninvariant case 1 ≠ 1·¼ | moment factor and invariance essential | none |
| §9.4 lenses/spectra | q = s = 0, τ = 2 | lens mass ¼ = τ⁻²; spectrum mass ¼; slice density at 0 is 1/(16π) | polar and slice normalizations agree | none |
| §9.5 hinge formula | q = 0, unit u,a = 1; q = 1; u = 0 | Σ e⁻ⁿ/n = −ln(1−e⁻¹) = 0.4586751454; q = 1 gives 0 = ln1; u = 0 gives 0 on both sides | domains and zero vector handled | none |
| §9.5 homogeneous formula | q = 2, f = norm | radial integral 4ln2 = 2.7725887222 = √(2π)·2√(2/π)·ln2 | constant correct | none |
| §§10.1,10.3 feature prices | one nonzero word; infinitely many scores −1/(n+1) | unit price 0 = ln1; zero price −∞; infinite supremum 0 with no maximizing word | supremum, not maximum | none |
| §10.3 repaired hull | X = {00,01,10}, G = {01,10} | hull size 3; class-product size 4; injection misses 11 | repaired route correct | none |
| §10.4 multiplexing | two one-word features, tag width 1 | tagged exponential price 2, price ln2; untagged identical word has exponential price 1 | tag parameter matters and is retained | none |
| §§11.1–11.4 profiles/reads | context price 3; cash 2,−1; tap intercept 2, n = 3 | (3+2)−1 = 4 = 3+(2−1); tap score 6, root score −6, sum 0 | cash and root signs agree | none |
| §11.5 and added §3.8 | B₀ and positive unit-direction hinges; add δ₀ | integral over thresholds π²/6 = 1.644934067; positive projected second moment π²/3 = 3.289868134; δ₀ changes every hinge by 0 | no atom at zero necessary | none |
| added §3.8 independent control | δ₁ versus δ₂, threshold ½ | hinge values ½ versus 3/2; for exponential Lévy measure f(1,1) = e⁻¹−E₁(1) ≈ 0.148496 and threshold integral ½ | distinguishing and integrability tests agree | none |
| §11.7 root extraction | empty bank; top pair 0 with branch (e,−1) | empty product 1, excess 0, cash [0]; nontrivial excess 0.4586751454; tied intercept instead gives divergent hinge | strict below condition retained | none |
| §12.1 density bound | (d,p₁,‖p₂‖) = (1,0,0),(1000,1,1),(1000,0,3) | left sides 0.6510112153,0.7391852698,9.2785060964; right side 189666.05461625 | weight exponent 5 and both norms agree | none |
| §12.1 negative control | d = 1000,p₁ = −δ,p₂ = 0 | cone 0, ideal e^δ/(2π); weighted error about 3.98·10¹⁰ > 189666.0546 | p₁ ≥ 0 necessary | none |
| §13.1 switch | one row,s = −2; arbitrary rows with a = b = 0 | ln cardinality 0 in one-row case; call 2 = volume 2, error 0; zero destinations give exact max(−s,0) and error bound 0 | boundary and quantifier order agree | none |

For the general hinge addition, the route really reduces to finite measures: positive-threshold integration gives each projected second moment; the second difference of the compensated exponent is the characteristic function of `(1−cos⟨z,k⟩)μ`. This measure is finite by that second moment. Rational multiples of a countable dense set cover the complement of zero by sets where the weight is positive. Finite-measure uniqueness therefore applies legally before the densities are divided out. For invariant integration, the measure obtained by weighting by the norm and mapping to the sphere is finite even when the original measure is not finite. Dimension zero gives f(0) = 0 and both integrals zero. Neither route assumes that the original measure is a probability measure.

### Source verification

Both manifest entries were available from the authors' cached texts. No new source or missing-reference request was needed, and no existing manifest entry was changed. No target is labelled with an additional unread “unverified” locator. The 15 seeded targets were checked as follows; OAI26lib paths are relative to its `lean/OAI/NumberTheory` folder at commit 25d68c0. These are statement and proof-route checks, not a build of that external library.

| sampled target | source opened and comparison |
|---|---|
| 1.1 The Gaussian width | OAI26RHE Definition 3.4, printed p.114; OAI26lib `HeckeWeil/T/Defs.lean`, `width`, and `Transcendence/TensorRate/Width.lean`, `W`, extraction lines 26–30. The √(2π) multiplier and zero empty-set convention agree. |
| 1.2 The Gaussian formula of the first intrinsic volume | `HeckeWeil/T/Width/Hub.lean`, `hub_rule`, extraction lines 111–123, supplies the hub limit. The intrinsic-volume identification is expressly derived from SpectralPointsOfPlacedTensors §8.1 and the pinned sphere/chi formulas, rather than falsely attributed to that source definition. |
| 1.3 Laws of the Gaussian width | `HeckeWeil/T/WidthAPI.lean`, `WidthRules` and `WidthAPI.width_triangle`, lines 20–66. Nonempty pair/triangle formulas, arbitrary real dilation and isometric embeddings have the same normalization. |
| 2.1 Tariffs | `HeckeWeil/T/Defs.lean`, `Tariff`, `c`, `charge`, `F`, `op`, lines 33–89. Positivity of scale and the one-way flag condition agree in the section. OAI26RHE §3.10, pp.301–302, is explicitly the trivial-valuation setting. R02 concerns the opening's different hypothesis. |
| 2.4 Prices at nonarchimedean tariffs | `HeckeWeil/T/Defs.lean`, `IsLocal`, `Price`, lines 91–127, compared with ArithmeticTensorPrices §§8.3–8.5,9.2. The dictionary is an original derivation here: maximum norm at flag off, division of each nonzero local factor by an entry of greatest absolute value, and conversion by ln2. |
| 2.5 Archimedean local prices | Same file, `F`, `op`, `Price`; all six laws read with flag on. Added ArithmeticTensorPrices §8.6 retains the correction λ/2 and the independent moving-leg law. The manuscript is correctly said to have no archimedean version. |
| 4.3 Sums and copies | `HeckeWeil/T/ScoreAPI.lean`, `score_direct`, `score_sum_le`, `score_ghz`, lines 111–134; OAI26RHE Lemma 3.150, p.302. Full tariff, separation, nonempty support-containing site set and extra archimedean sum cost are retained. |
| 4.4 Relocation, convexity and translation | Same file, `score_move`, `score_convex`, `score_joint`, `score_transl`, lines 135–163. Joint placement convexity and translation require flag off; the normed pair-width assumptions are resolved in the cited supplier. |
| 5.3 Hub prices and the volume per row | `HeckeWeil/T/Generator.lean`, `hubPrice`, `vol`, `total`, lines 215–227; OAI26RHE Definition 3.151, p.304. The source subtracts `(J+c) ln(card R)` and sets empty-row volume to zero. The manuscript's line-placement and trivial-valuation special case is identified as such. |
| 7.1 The limit, normalisations, determinants, shifts and products | `HeckeWeil/T/VolAPI.lean`, `VolRules`/`VolAPI`, lines 32–86; OAI26RHE Lemma 3.152, p.304. Fullness, nonempty rows where needed, absolute determinant, row multiplicities and shift factors agree. |
| 7.2 Labels, faces and comparison | Same file, `total_split`, `vol_face`, `vol_gets`, `total_gets`, lines 87–98. Finite label error, fullness of the face and the hypotheses of comparison are retained. |
| 9.4 Lenses and spectra | `HeckeWeil/Prism/KernelAPI.lean`, `lens_finite`, `spectrum_finite`, `spectrum_integrable`, `spectrum_star`, `spectrum_shift`, `lens_mass`, lines 44–64. Scope excludes singular zero slice; the s = 0 PL-integrability clause requires boundedness. |
| 11.7 Root extraction of packets | `HeckeWeil/Prism/MaskAPI.lean`, `roots`, `excess`, `via_root_tap`, `via_roots`, lines 18–24,68–75. Good banks, strict below-intercept hypotheses and the signs of extraction are carried. |
| 12.1 A weighted bound on the Bose density near its Gaussian limit | `HeckeWeil/Prism/Wire/Radial.lean`, `geometry`, `adj_error`, `adj_diff`, `radialC`, `radial`, lines 88–164. Weight exponent 5, max norm, p₁ ≥ 0 and constant 32e²7!/(2π) agree. The displayed elementary derivation also gives this constant. |
| 13.1 The switch and its volume per row | `HeckeWeil/Prism/Wire/Conclusion.lean`, `universal` and `wireAPI`, lines 19,67–82; OAI26RHE Definition 3.153 and Proposition 3.154, printed p.305. The package uses the library's tagged switch and universal error with ‖a‖+‖b‖, and explicitly distinguishes the manuscript's other switch and stronger distance error. |

The relevant instance conclusions were read with their input classes. No claim is made here that a successful build of this package checks those proofs. The added general analytic theorems have explicit routes from the pinned results below; their full generality is not attributed to the Site-only source statements.

### Suppliers, ownership and the pins

The supplier citations were resolved again against main or the head of the new supplier roadmap. Main does not contain a second ArithmeticTensorProductFormula folder. The additions occupy the next units after ArithmeticTensorPrices §8.5, MeanWidthAndCauchyFormulas §3.3 and InfinitelyDivisibleLawsAndTriangularArrays §3.7. The Gaussian formula remains here because SpectralPointsOfPlacedTensors is open; its mathematical home is explicitly named. No prerequisite is left as a supplier gap.

In the table, a main or open supplier's file is `TauCetiRoadmap/<name>/README.md`. “Added” means the actual unit in this package, not an absent promise. The same references in dependency paragraphs and supplier contracts were checked along with the Needs lines.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | main, line 324 | yes | finite Euclidean Gaussian mean; √(2π) conversion is explicit |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | pull request 6836, line 672 | yes | intrinsic volume and spherical support formula; zero dimension handled separately |
| 1.2 | StandardDistributions §§10.4,12.1 | main, lines 5805,8132 | yes | chi mean and independent Gaussian radius/direction |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | pull request 6836, line 672 | yes | intrinsic-volume laws |
| 1.4 | StandardDistributions §10.4 | main, line 5805 | yes | degree-three chi mean gives constant 4 |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | pull request 6836, line 78 | yes | placed tensors; empty-format exception stated by consumer |
| 2.3 | ArithmeticTensorPrices §§8.1,8.4 | main, lines 525,577 | yes | bits, width functions and local prices |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5,9.2 | main, lines 557–605,631 | yes | flexible/local/geometric prices and moving legs |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | pull request 6991, line 67 | yes | translation with pair width equal to norm distance |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | pull request 6836, line 78 | yes | grouped placed tensors |
| 2.5 | ArithmeticTensorPrices §§8.1,8.4 | main, lines 525,577 | yes | soft maximum and widths |
| 2.5 | ArithmeticTensorPrices §8.6 | added `additions/archimedean-local-prices.md`, line 1 | yes | all six flag-on laws, grouping and padding |
| 2.5 | SpectralPointsOfPlacedTensors §§1.1,1.3 | pull request 6836, lines 38,78 | yes | grouping of legs and placed tensors |
| 4.1 | ArithmeticTensorPrices §9.1 | main, line 618 | yes | entry/simple-tensor input; scored extension proved here |
| 4.3 | ArithmeticTensorPrices §§8.4,9.2 | main, lines 577,631 | yes | constant-score nonarchimedean block laws |
| 4.3 | LargeDeviations §6.1 | main, line 750 | yes | finite types, multinomial entropy and polynomial type count |
| 4.4 | ArithmeticTensorPrices §9.2 | main, line 631 | yes | moving-leg bound |
| 4.4 | ArithmeticTensorPricesPartII §§1.1,1.2 | pull request 6991, §§1.1–1.2 | yes | pair-width segment identities and normed translation hypotheses |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | main, line 139 | yes | real Fekete theorem after negation and boundedness |
| 7.4 | ArithmeticTensorPrices §8.1 | main, line 525 | yes | bit convention |
| 7.4 | ArithmeticTensorPrices §8.7 | added `additions/soft-maxima-large-width-countable.md`, line 1 | yes | weighted limits and nonempty summable countable families |
| 7.4 | OnlineConvexOptimization §3.2 | main, line 336 | yes | finite Gibbs/entropy identity |
| 7.5 | OnlineConvexOptimization §3.2 | main, line 336 | yes | entropy ≤ ln cardinality for the nonzero row weights |
| 9.1 | StandardDistributions §1.3 | main, line 504 | yes | geometric occupation law when a > 0 |
| 9.2 | MeanWidthAndCauchyFormulas §3.4 | added `additions/homogeneous-integrals-invariant-measures.md`, line 1 | yes | arbitrary invariant measure; specialize to Site |
| 9.2 | StandardDistributions §12.1 | main, line 8132 | yes | uniform sphere and Gaussian polar law |
| 9.5 | StandardDistributions §§1.3,10.4 | main, lines 504,5805 | yes | geometric sums and chi normalization |
| 11.5 | InfinitelyDivisibleLawsAndTriangularArrays §3.8 | added `additions/hinge-determination-of-measures.md`, line 1 | yes | specialize second measure to B₀; threshold integral finite |
| added ArithmeticTensorPrices 8.6 | SpectralPointsOfPlacedTensors §§1.1,1.3 | pull request 6836, lines 38,78 | yes | grouping on arbitrary sites, finite legs |
| 9.4, contextual comparison | RadonTransform §6.1 | pull request 6098, line 499 | yes | radial hyperplane formula; no dependency on this later roadmap is introduced |
| 12.1, contextual comparison | AsymptoticExpansions §§5.2,5.9 | main, lines 731,964 | yes | fixed-amplitude endpoint/interior expansions, not this weighted pointwise bound |

The internal references in the hinge addition were also opened: its supplier's §3.2, line 313, is Lévy-triplet uniqueness; §3.4 gives moments; §3.7, line 411, gives the exponential Lévy measure. They illustrate the new general result and do not supply a circular proof of it. The invariant addition uses the existing sphere API, not an unowned Haar construction.

Pinned declarations opened by object, not just by the proposed target names, include the following. Paths here start at the pinned library's source root.

| declaration or object | file and line | distinction used in the review |
|---|---|---|
| `ProbabilityTheory.stdGaussian`, `stdGaussian_map` | `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`, 64,125 | map law requires the Borel structures; native Gaussian definition alone does not assert all laws |
| `Isometry.affineIsometryOfStrictConvexSpace` | `Mathlib/Analysis/Convex/StrictConvexBetween.lean`, 143 | no surjectivity required |
| `Fintype.equivFin` | `Mathlib/Data/Fintype/EquivFin.lean`, 79 | arbitrary finite index numbering, not extra tensor data |
| `TauCeti.CoordTensor` | `TauCeti/LinearAlgebra/CoordTensor/Basic.lean`, 99 | coordinate dimensions may be zero; carrier does not itself require a field |
| `TauCeti.intrinsicVolume` | `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`, 109 | native intrinsic-volume carrier, not the new Gaussian formula |
| `TauCeti.softMaximum`, its two bounds | `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`, 51,219,235 | finite real nonempty families; inverse temperature 1/w, not entries −∞ |
| `stdGaussian_map_sphereDirection_prod_norm` | `TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean`, 283 | takes a point on the unit sphere; dimension-zero case cannot use it |
| `stdGaussian_map_norm` | `TauCeti/Probability/Distributions/Chi/Gaussian.lean`, 60 | includes dimension zero |
| `integral_id_chiMeasure` | `TauCeti/Probability/Distributions/Chi/Moments.lean`, 98 | nonnegative degrees and positive scale |
| `LinearIsometryEquiv.measurePreserving` | `Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean`, 154 | Lebesgue invariance in finite-dimensional real inner-product spaces |
| `Subadditive.tendsto_lim` | `Mathlib/Analysis/Subadditive.lean`, 158 | real normalized sequence with lower bound; consumer negates its upper-bounded superadditive sequence |
| `Matrix.diagonal_transvection_induction_of_det_ne_zero` | `Mathlib/LinearAlgebra/Matrix/Transvection.lean`, 732 | invertible diagonals, transvections and multiplication, with determinant nonzero |
| `MeasureTheory.integral_fun_norm_addHaar` | `Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`, 299 | radial integral with the dimension and ball-volume factors |
| `riesz_extension` | `Mathlib/Analysis/Convex/Cone/Extension.lean`, 144 | positive extension requires the cofinality hypothesis supplied in the route |
| `RealRMK.rieszMeasure` | `Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean`, 66 | positive compact-support functional, locally compact Hausdorff Borel carrier |
| `integrable_one_add_norm` | `Mathlib/Analysis/SpecialFunctions/JapaneseBracket.lean`, 134 | decay exponent greater than dimension; exponent 5 on Site qualifies |
| `eq_measure_univ_smul_uniformSphereMeasure` | `TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.lean`, 82 | s-finite invariant measure on the sphere; apply to the finite norm-weighted pushforward |
| `integral_stdGaussian_of_posHomog` | `TauCeti/Probability/Distributions/Uniform/Sphere/Norm.lean`, 82 | Gaussian case only; not a duplicate of the arbitrary invariant-measure addition |
| `MeasureTheory.Measure.ext_of_charFun` | `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean`, 259 | finite measures on a complete second-countable Borel inner-product space |
| `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul` | `Mathlib/MeasureTheory/Integral/Layercake.lean`, 494 | nonnegative measurable function and locally integrable nonnegative weight |

No competing owner for the new arbitrary-invariant-measure or s-finite hinge theorem was found in the object searches. MeanWidthAndCauchyFormulas owns mean widths and spherical averaging; the new weighted-pushforward theorem extends that layer. InfinitelyDivisibleLawsAndTriangularArrays owns finite-law characteristic functions and Lévy measures; the new positive-threshold determination theorem extends that layer. The package cites both additions rather than treating them as supplied by the old sections.

Overlap check: read ArithmeticTensorPricesPartII (pull request 6991), PlanarPricesInPositiveCharacteristic (pull request 7654), ArithmeticTensorPrices on main and in pull requests 5447,7134,7654, and PortfolioTheory; local/flexible/geometric prices and finite soft maxima belong to ArithmeticTensorPrices, placement convexity and translation to ArithmeticTensorPricesPartII, dual-test planar constructions to PlanarPricesInPositiveCharacteristic. PortfolioTheory shares no tensor-price object. The scored-view and Bose constructions remain here. The results/headings closest-roadmap list is empty; no dropped supplier id, conflicting change to this roadmap or competing addition id was found.

The dependency check returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward or cyclic supply was found. The later family parts are described as planned in Conventions and are consumers, not prerequisites of these targets. `metadata.toml` correctly has `core = true` for this mathematical subject. No mathematical package file was edited in this review.

### Downstream use

The three statements selected are the dictionaries, the Bose formulas with uniqueness, and the switch estimate, taken from the opening headlines and the downstream-consumer list.

Downstream use: tariff/local-price dictionaries, 7 clauses: finite placed tensors and grouping → SpectralPointsOfPlacedTensors §§1.1,1.3 and §2.2 here; tariff with positive scale and specified flag → §2.1; six price laws → §2.3; flag-off local price → ArithmeticTensorPrices §§8.3–8.5; flag-on local price → added ArithmeticTensorPrices §8.6; nats/bits conversion → §§2.4–2.5; forward/existence/uniqueness → both Lean dictionary theorems. R02 is confined to the opening's missing flag hypothesis.

Downstream use: Bose hinge and homogeneous formulas and determination, 7 clauses: Site and Gaussian normalization → Conventions and §1.1; density/cap/occupations → §9.1; integrability domain → §9.3; slicing → §9.4; positive-threshold hinge value → §9.5(f),(g); Borel homogeneous formula → §9.5(h) and added MeanWidthAndCauchyFormulas §3.4; no-atom s-finite determination → §11.5 and added InfinitelyDivisibleLawsAndTriangularArrays §3.8. The three corresponding Lean theorems use these actual objects.

Downstream use: uniform two-wire estimate, 8 clauses: finite nonempty row type/field/tariff → §13.1 and §2.1; Gaussian-width price → §§1.1,2.3; tagged switch and scores → §§5.2,13.1 and `switchData`/`switchScore`/`switchMatrix`; normalized limiting volume → §§5.3,7.1; root comparison → §11.7; Bose representation → §9.5; weighted approximation → §12.1; one universal constant and Gaussian call → §13.1 and `exists_abs_volumePerRow_switch_sub_le`. The Lean statement elaborates with `Fintype R`, `Nonempty R`, `Field K`, flag off, `IsPrice`, and r > 0 explicitly in scope; no extra unmentioned geometric assumption was needed.

### Filed text

The 13 numbered sections of the filed text in board issue 40657 were compared with the package, including statuses and supplier citations. The filed assertion of finite boxes was retained by the latest repair; its discarded product explanation was an addition, not part of that assertion. The filed dictionary already says a nonarchimedean tariff, as the body still does. R01 and R02 concern added explanations, not missing filed targets.

| filed section | package location | outcome |
|---|---|---|
| §1 | §§1.1–1.4 | reworded; original constant 10 and far-point formula retained, constant 4 additional |
| §2 | §§2.1–2.5; added ArithmeticTensorPrices §8.6 | cited general supplier definition; all dictionary clauses retained |
| §3 | §§3.1–3.3 | reworded; views, scores, boxes and expansion retained |
| §4 | §§4.1–4.6 | reworded; filed Euclidean cases and limit retained inside stated extensions |
| §5 | §§5.1–5.4 | reworded; generators, tags, hub normalization, laws and goodness retained |
| §6 | §§6.1–6.2 | corrected: F01 of the earlier repair, adding the original comparison premise to shift/product rules |
| §7 | §§7.1–7.5; added ArithmeticTensorPrices §8.7 | reworded; soft maxima cited in bits and converted to nats |
| §8 | §§8.1–8.2 | reworded; fees and partition bounds retained |
| §9 | §§9.1–9.5; added MeanWidthAndCauchyFormulas §3.4 | reworded; Site consumer and filed homogeneous case retained; comparison of other measure presentations remains assigned to the planned Part II |
| §10 | §§10.1–10.4 | reworded; features and laws retained; repaired finite-box explanation changes no filed assertion |
| §11 | §§11.1–11.7; added InfinitelyDivisibleLawsAndTriangularArrays §3.8 | reworded; reads, root extraction and Bose determination retained |
| §12 | §12.1 | same bound, hypotheses and constant |
| §13 | §13.1 | same library switch estimate, with the distinct manuscript statement identified |

Filed text: 13 sections compared; departures: none.

### Beyond the filed text

The package additionally provides native definitions for the Lean headlines, explicit generic-site formulations, the constant-4 width bound, Borel homogeneous integration, the zero-dimensional invariant-measure extension, separable-Hilbert hinge determination, and further negative controls. The five addition records consist of four supplied units and the Gaussian formula kept in this roadmap because its intended supplier is open. Their ownership and routes were reviewed above.

Source independence: 20 passages compared with 2 source works: the 15 seeded targets and five further passages (§§3.3,4.1,4.6,9.3,10.3). No copied expressive passage was established. Of 49 locator paragraphs, OAI26lib appears positively in 48 and OAI26RHE in 18. OAI26lib's relevant file/declaration organization and the manuscript contents on printed p.16 were compared: the manuscript puts masks before scored volumes, whereas the Needs lines here force widths → prices → scores → volumes and Bose/features → masks → switch. No one-to-one source chapter plan was found.

Research link: OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored prices, Bose integrals and the two-wire estimate in their arithmetic tensor programme. This is the connection documented by the README and source, not verification of the full claimed arithmetic applications.

Scope: POSSIBLY OUT OF SCOPE — Decision 1 covers the formal OpenAI tensor development and its unrefereed source. The subject is mathematics and starts from native Gaussian, sphere and characteristic-function APIs. The two general analytic supplier additions extend Site-only source results; no refereed source at their full generality was identified in the supplied source set. The earlier scope question therefore remains only for those additions, not for the covered tensor development.

## Not verifiable

- OAI26lib was read as text, not built. This report does not certify its entire import closure, absence of admissions or absence of additional axioms.
- The detailed root-extraction and switch proofs were checked at their statements and named proof inputs, not reconstructed as independent complete proofs. The numerical tests and a `sorry` build are not substitutes for those proofs.
- No external theorem at the full generality of the two analytic additions was identified. Their explicit mathematical routes were checked; their publication/scope question remains for humans.
- The package supplies no mathematical-author identity against which personal authorship of those generalized statements can be settled.
- Later constructions of Gaussian-width prices and the later application theorems were not reviewed. They are outside this package's construction targets.
- The object searches and nearby-declaration comparisons do not constitute an exhaustive semantic search of every theorem in the pinned libraries.

Automatic checks set aside as false positives: the reported absent addition ids are furnished by the actual addition units; `Tariff.vecNorm` is declared in `Suggested.lean` line 142; the apparent dropped `Field` binders in `pad`, `groupAlong` and `toBits` are unnecessary. No dependency or section-check error was set aside.

## Source issues

- none

## For the human reviewers

- The invariant-measure and separable-Hilbert hinge additions generalize OAI26lib `Pupil/Spin.radial_average` and `Root/Unique.unique` beyond Site. Their explicit routes support the mathematics; the supplied sources do not settle whether decision 1 covers that additional generality.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "837cbffb71fd90773d13cad2d8dde72175effe7d", "job": "REV-PKG-ArithmeticTensorProductFormula~4", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-31"} -->
