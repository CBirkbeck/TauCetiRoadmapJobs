<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41108#issuecomment-7911501181 -->
Review (codex) of 0ee90c4

Verdict: accepted

**Source independence:** 20 passages compared with 2 sources, the 15 seeded sections and §§2.2, 3.2, 7.4, 9.3, 10.4; no copied expressive wording or reused material found. Largest share OAI26lib: substantive citations in 48 of 49 numbered sections, or 48 of 66 section/source citations; §4.6 explicitly records no library counterpart. OAI26RHE's contents and OAI26lib's module arrangement were read and compared: independent mathematical organization.

**Research link:** OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, Bose integrals and the switch estimate in the tensor geometry behind arithmetic and Euclidean product formulas. This connection rests on the manuscript and formal source, not a claim of refereed publication.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI tensor-geometry development carrying these objects and headlines, meeting publication, personal-mathematics and fit tests. The subject is mathematics: tensor inequalities, convex geometry and measure theory. Its bottom interfaces are the pinned Gaussian, sphere, intrinsic-volume and measure APIs; the analytic extensions state their own routes.

**Summary.** The previous finding is repaired: the uncapped partition formula now explicitly requires a positive argument. The source sample, mathematical checks and supplier audit disclose no blocking finding. There is one small correction to a source locator and no format notes; Lean elaboration is unavailable in this design lane.

## C01 — The triangle formula belongs to WidthAPI, not WidthRules.

A reader following the locator in §1.3, line 147 of `packages/ArithmeticTensorProductFormula/design/README.md`, would not find the triangle formula among the fields listed there. In OAI26lib `HeckeWeil/T/WidthAPI.lean`, `WidthRules` occupies lines 21–46 and its exports lines 48–49; `width_triangle` is instead a field of `WidthAPI`, lines 59–61. The formula itself is correct. Keep the existing locator for the other laws and cite `WidthAPI.width_triangle` separately in that same file. On the section's 3–4–5 triangle, both the source formula and the roadmap give 6.

## Verified sound

The review read the README and all 49 numbered target records, including their hypotheses and API statements, across 13 layers, together with both source-manifest entries. It checked the previous finding first, the repaired statement and its negative control, all fifteen newly sampled sections, the five headline groups, every Needs line and the supplier sections used by them. Unchanged material was carried forward only where the earlier review provided computed instances; the additional computations below cover previously summarized definitions and rules. No supplier addition or unresolved supplier gap is proposed.

**Previous finding.** F01 is **repaired**. In `packages/ArithmeticTensorProductFormula/design/plan.json`, line 1691, clause (g) now reads “Z_0(a) = 1/(1 − e^(−a)) for a > 0, and Z_q(0) = q for q ≥ 1”. The hypothesis list separately attaches positivity to the uncapped formula and q ≥ 1 to the capped zero-argument formula. This agrees with README §9.5(g) and OAI26lib `HeckeWeil/Prism/KernelAPI.lean`, `partition_full`, line 60. At a = −ln 2 the series has terms 2ⁿ and its nonsummable real `tsum` value is 0, whereas the rational expression is −1; the repaired hypothesis excludes this instance. At a = ln 2 both sides are 2. The added README control states the same distinction.

The same domain pattern was checked elsewhere: §12.1 uses δ = ln d + 2 ln(2 + ln d) > 0 for d ≥ 1; the positive thresholds in §§11.4 and 11.7 do not invoke the uncapped geometric formula at a nonpositive argument. Integrating a hinge identity over positive thresholds does not require the excluded endpoint. The earlier repairs also remain effective: §1.4 has R ≥ 0, §9.4 requires bounded piecewise-linear functions when s = 0, §10.3 uses a supremum rather than an attained maximum, and §10.4 keeps the finite matching tag set and its positive width.

**Source sample.** Both sources were readable in the legal cached copies from the authors' repository, at commit 25d68c0 for OAI26lib. No author-marked unverified locator was found. Paths in the next table are relative to OAI26lib's `lean/OAI/NumberTheory`; line numbers identify the text read, not proposed permanent locators for the README. Manuscript pages are printed pages, checked against their running heads.

| Sampled section | Text read at its locator | Support and hypotheses |
|---|---|---|
| 1.2 Gaussian formula of the first intrinsic volume | `Transcendence/TensorRate/Width.lean`, W, lines 26–30; `HeckeWeil/T/Width/Hub.lean`, `large_pair`, lines 38–77, and `hub_rule`, lines 111–123; OAI26RHE Definition 3.4, p. 114 | The source supplies the intrinsic-volume definition and the Site hub limit. The general ambient-space Gaussian formula is explicitly the roadmap's derivation from SpectralPointsOfPlacedTensors §8.1 and Gaussian polar decomposition. Nonempty S, positive dimension of V and the orthogonal unit vector are retained. The domination by the absolute support function is integrable. |
| 1.3 Laws of the Gaussian width | `HeckeWeil/T/WidthAPI.lean`, lines 21–66 | The invariance, scaling, pair, triangle and sum-bound statements agree, including absolute value for negative scaling. Only the class qualification of the triangle locator needs C01. |
| 1.4 Gaussian width on Site | Same file, `width_cloud`, `width_hub`, `width_ball`, `width_insert_ball`, lines 54–66 | The hub set is nonempty and the ball radius nonnegative. The source's ball constant is 10; the roadmap explicitly derives its stronger constant 4 from the three-dimensional Gaussian mean, rather than attributing 4 to that field. |
| 2.1 Tariffs | `HeckeWeil/T/Defs.lean`, `Tariff`, charge and finite-vector norms; `HeckeWeil/T/Generator.lean`, `Tariff.Full`, lines 74–75; OAI26RHE §3.10, pp. 301–302 | The flag distinguishes max and Euclidean norms; charge is scaled logarithm with bottom at zero. Fullness supplies a norming covector. The manuscript's trivial valuation is not presented as proving the arbitrary-tariff definition. |
| 3.3 Scored prices, norms and tolls | `HeckeWeil/T/Generator.lean`, `Fs`, lines 65–70, `vval`, line 84, `Box`, lines 90–91, and score construction, lines 97–100; OAI26RHE Definition 3.149, p. 302 | Supremum over boxes of constant total score in positive tensor powers; weights in the norm are real even in positive characteristic. The manuscript's histogram special case is distinguished from the formal library's views and boxes. |
| 4.1 Finiteness, constants, atoms and reindexing | `HeckeWeil/T/ScoreAPI.lean`, lines 27–71; OAI26RHE Lemma 3.150, p. 302 | Finite separating views, full tariff, admissible scores and nonzero tensor for finiteness are retained. The atom lower bound has its norming input; bottom at zero is separate from finite real values. |
| 4.2 Faces, cuts, products, scalars and shifts | `HeckeWeil/T/ScoreAPI.lean`, lines 72–110 | The face/box restrictions, product law, scalar charge, constant shift and score-order inequality have the stated domains. Zero scalars use bottom, not a finite logarithm. |
| 4.5 Bounds, local matrices, expansions and homogeneity | `HeckeWeil/T/ScoreAPI.lean`, lines 164–197 | The finite bound, toll inequality, dense expansion and exact-price scaling match. The generic-width extension is justified locally; it does not pretend the source's Euclidean hypotheses disappear. Zero scaling at the cold tariff remains valid. |
| 5.4 Laws, tilings and good laws | `HeckeWeil/T/Compare.lean`, tilings, lines 35–47; law, lines 162–173; good law, lines 225–237 | Nonempty support, normalization, bounded order, cylinder-measurable bounded convergence, score constancy on fibres, and the strip expression agree. Goodness is defined here; the strip theorem is assigned to a planned later part, not used as an input here. |
| 8.1 Fees of products, wires and concatenations | `HeckeWeil/T/FeeAPI.lean`, lines 35–57 | Product and shift laws agree. Concatenation retains J > 0, a finite nonempty family and nonzero generators. |
| 9.4 Lenses and spectra | `HeckeWeil/Prism/KernelAPI.lean`, lines 44–64 | Lens mass and slicing agree. At frequency zero the spectrum claim is for bounded PL functions. The unrestricted affine function would not be square integrable; the repaired restriction prevents that failure. |
| 10.3 Laws of feature prices | `HeckeWeil/Prism/FeatureAPI.lean`, lines 63–101, including `sale_atom` | The layer's nonarchimedean hypothesis is in scope. Infinite atoms use an extended-real supremum, finite sums retain finite/nonempty indexing, and product bottom conventions are explicit. No false attainment claim remains. |
| 11.2 Taps, masks, packets and banks | `HeckeWeil/Prism/Mask.lean`, lines 21–144; OAI26RHE Definitions 3.55–3.56, p. 177 | The minimum profile, total occupation, negative branch-score contribution, multinomial coefficient, normalization and bank maximum agree with the formal representation. The manuscript's related profile representation is distinguished rather than silently identified with it. |
| 11.5 Determination by hinge integrals | `HeckeWeil/Prism/Root/Unique.lean`, lines 188–228 | The source treats its Site/Bose case. The roadmap states and supplies a separate general separable-Hilbert-space route: positive-threshold hinges give finite quadratic weights, characteristic-function uniqueness identifies the weighted measures, and a countable dense family covers the complement of zero. No atom at zero and the integrability hypotheses are essential and present. |
| 13.1 Switch and volume per row | `HeckeWeil/Prism/Wire.lean`, lines 17–27; `HeckeWeil/Prism/Wire/Conclusion.lean`, lines 67–82; OAI26RHE Definition 3.153 and Proposition 3.154, p. 305 | The formal switch, arbitrary score parameter, positive dilation, nonempty rows and absolute error bound agree. The manuscript's differently tagged switch and sharper error are expressly distinguished. The formal source supports the universal-constant statement used here. |

The five additional wording comparisons were §§2.2, 3.2, 7.4, 9.3 and 10.4 against, respectively, `Transcendence/Tensor/Layout.lean` lines 39–94, `ExtendedRiemannHypothesis/Price/View/Expansion.lean` lines 31–70, `HeckeWeil/T/Volume/Gibbs.lean` lines 25–100, `HeckeWeil/Prism/KernelAPI.lean` lines 18–43, and `HeckeWeil/Prism/Ghz.lean` with `Prism/Sale/Mux.lean` lines 48–64. In particular, conditional gluing, the expansion carrier, weighted large-width limit, density domain and positive-width tag convention were compared, not just their names.

**Adversarial computations.** The table records the sampled targets, headline groups, repair and discriminating controls elsewhere. All numerical values are rounded; exact equalities explain the comparisons. Calculations using a hypothetical Gaussian-width price test its stated consequences and do not claim to construct that price. Actual entry-size, cut and Euclidean norm prices supply the other examples.

| Statement | Instances tried | Computed sides or discriminating values | Result | Change |
|---|---|---|---|---|
| 1.1–1.2 Gaussian normalization | Empty set, singleton, unit segment; dimensions 1, 2, 3 | Widths 0, 0, 1; segment Gaussian integral 0.398942280 multiplied by √(2π) gives 1. Chi means multiplied by √(2π) give 2, π, 4, equal to dκ_d/κ_(d−1). | Agrees | None |
| 1.2 far point | S = {0,e₁}, transverse e₂, J = 100 | Residual (1+√10001−100)/2 = 0.502499938 tends to W(S)/2 = 0.5; singleton at zero gives 0 on both sides. | Agrees | None |
| 1.3 width laws | 3–4–5 triangle; {e,−e}; repeated point | Triangle width 6 ≤ sum of norms 7; antipodal width 2 = sum bound 2; collapsing the third vertex gives the segment length on both sides of the triangle formula. | Agrees | C01 concerns only locator |
| 1.4 cloud and radius | Unit segment, r = −2; empty set, R = 0 or −1 | Cloud width 2 = abs(r)·1; allowed R = 0 gives 0 ≤ 0; excluded R = −1 would give 0 ≤ −4. | Absolute value and radius hypothesis distinguish wrong variants | None |
| 2.1 tariff norm | ℂ, λ = 1, vector (1,1); cold tariff | Archimedean charge ln√2 = 0.346573590 = (λ/2)ln2; a λ correction would give ln2. Cold nonzero max norm is 1 and charge 0. | Agrees | None |
| 2.2 gluing | Empty carrier/sites; full bit square; missing corner | Empty carrier and empty product have sizes 0 and 1, and are not identified. Full square glues all 4 words; {00,01,10} fails at 11. | Conditional gluing matters | None |
| 2.4 nonarchimedean dictionary | 3-adic 3·diag(1,3); real covector (1,1) | Operator size 1/3 and charge −ln3 = ln2·(−log₂3). Real max-norm covector has operator size 2 although every entry has size 1. | Units agree; archimedean negative control is excluded | None |
| 2.5 archimedean dictionary | Blocks (3,0),(0,4), W = 0, λ = 1 | ln5 = 1.609437912 = soft_(1/2)(ln3,ln4); uncorrected maximum ln4 = 1.386294361. | λ/2 correction is necessary | None |
| 3.1–3.3 views and scores | Bit square; cold atom T=(1,1), scores (0,3) | Additive score x₁+x₂ has mixed difference 0, x₁x₂ has 1. Scored magnitude is e³ and charge 3; T=(1,0) instead gives charge 0. | Separates admissible scores and real weights | None |
| 4.1 constants and reindexing | Same atom, shift 2, swap words, zero tensor | Price 3; shifted price 5 = 3+2; swap leaves 3; zero gives −∞. At ℓ² norm with scores zero, (3,4) gives ln5. | Agrees | None |
| 4.2 faces, products and scalars | Cut to first word; product with one-word score 2; scalar zero | Cut price 0 ≤ 3; product price 5 = 3+2; zero product/scalar gives −∞; constant shift 2 gives 5. | Direction, signs and bottom agree | None |
| 4.3 sums and copies | Two cut copies; cancellation over 𝔽₂ and 𝔽₃; archimedean unit sum | Copy price ln2 = soft₁(0,0). In 𝔽₂, 1+1 gives −∞ ≤ 0; in 𝔽₃ it gives 0 ≤ 0. Archimedean sum price ln2 equals soft_(1/2)(0,0)+(ln2)/2. | Block equality is not asserted for ordinary sums | None |
| 4.4 relocation, convexity, translation | Cut wire; scores (0,2),(2,0); translate cut sites (−1,1) by 2 | Relocation 0→ln2 matches cost ln2; midpoint price 1 ≤ 2; translation changes cut-wire price ln2→0. | Norm-distance hypothesis excludes the last counterexample | None |
| 4.5 bound, local matrix, expansion, zero dilation | Project cold atom to first word; missing-corner tensor e₀₀; exact scaling by zero | Projected price 0 ≤ original 3 with toll 0; expansion sends e₀₀ to e₀₀, both prices 0; zero-dilation price 0 = 0·3. | Agrees | None |
| 4.6 supremum/limit | Cut copies with scores (0,1), a_n = max_k(ln C(n,k)+k) | a₁=1, a₂=2, a₃=3.098612 ≥ a₁+a₂; a₁₀/10=1.180666 and a₁₀₀₀/1000=1.309702 approach ln(1+e)=1.313262. | Nontrivial superadditive example | None |
| 5.1–5.2 fullness and sums | Two identity rows; zero matrix; two one-row wires | I₂ has row rank 2, zero matrix rank 0; tagged sum is I₂ on two rows, concatenation is (1 1) on one row. Empty rows satisfy fullness but are not used in a row quotient. | Carriers and hypotheses differ as intended | None |
| 5.3 hub normalization | Empty, one-row and two-row wire; J=100, r‖a‖=1 | Empty hub −∞, assigned volume 0; one-row residual 0; two-row residual (√10001−100)ln2=0.003465649. Omitting c_C at λ=1 leaves (ln2)/2=0.346573590. | Correct subtraction | None |
| 5.4 law, tiling and unit | Dirac law; layout with scores (0,0) or (0,1); r=1, one unit tag | Evaluation gives ⟨2⟩=2 and ⟨3⟩=3. Constant-score layout tiles by 1; score values 0 and 1 on its only fibre do not. Unit is 1 at c_C=0 and 2.5 at c_C=1/2. | Distinguishes the conditions | None |
| 5.4 strip normalization | Zero labels/scores, cold tariff, r=0, identity generators | All wire total volumes are 0, unit is 0, so both sides of the strip expression are 0. With singleton I,O,H,Q, unit 1 and k=1, its displayed penalty is 4000ln3=4394.449154. | Signs and four cardinality factors agree | None |
| 6.1–6.2 comparison | Scalar generator 3 against 1 over the 3-adics; zero tests | Scalar charge −ln3 appears on both sides after cost −ln3; two scalar steps compose to cost −2ln3. A=B=0 gives test −∞ on both sides and does not by itself establish obtainability. | Universal test quantifiers matter | None |
| 7.1–7.3 volume rules | Empty determinant, 3-adic diag(1,3), archimedean collapse of I₂ | det(empty)=1 and total 0; determinant charge −ln3; collapse bound ln√2−(ln2)/2=0 equals collapsed volume 0. Cutting I₂ to diag(1,0) destroys fullness and is excluded where required. | Agrees | None |
| 7.4 weighted and countable soft maxima | Weights (1/2,1/2), values (0,2); countable scores −n | Weighted values at widths 100 and 1000 are 1.005 and 1.0005, tending to mean 1. Countable exponential sum is 1.581976707 and log is 0.458675145; empty family gives −∞. | Normalization and nonemptiness agree | None |
| 7.5 tagged-sum correction | Two one-row wires, unit tag distance, r=1 | Each summand total is 0; tagged-sum total is (1/2)·2ln2=ln2, and the absolute-error bound is 2ln2. | Agrees | None |
| 8.1 fees | Shifted one-row wire, shift 1; two-row zero wire at J=2 | At J=1 fee/bound 1=ln(e); excluded J=0 would give 1>0. Two-row fee 2ln2; tensor product fee 4ln2=2ln2+2ln2. | Denominators and product agree | None |
| 8.2 row weights | Two rows in one class, weights 1/2 | Weights sum to 1; fee (J+c_C)ln(2·1/2)=0=M, error ln1=0. Weights 1 instead leave a spurious (J+c_C)ln2. | Normalization is substantive | None |
| 9.2 invariant integration | δ₁+δ₋₁ in dimension 1; standard Gaussian in dimension 3; δ_e | Positive-coordinate integrals give 1=2·(1/2) and 0.398942280=1.595769122·(1/4). Noninvariant δ_e would require 1=1/4. | Invariance and constants agree | None |
| 9.3 density and dilation | r=0,1,2; q=1,2; dilation 2 | β(0)=0 by convention, β(1)=0.317083560, β(2)=0.018913944. β₂(1)+16β(2)=0.014460460+0.302623101=0.317083560. Scaling factor is 2⁴/2³=2. | Positive-radius monotonicity and Jacobian agree | None |
| 9.4 lenses and spectra | q=s=0, τ=1; bounded f=1 and excluded f(x)=x | Lens mass 1. Constant-square integral 1; truncated affine-square integrals at cutoffs 1,10,100 are 0.174267, 2.003186, 4.298392 and diverge. At τ=2 mass is 1/4. | Boundedness repair prevents false square integrability | None |
| 9.5 hinge and homogeneous formulas | Unit u, threshold 1, q=0; u=0; q=1,2 | Hinge integral 0.458675145=ln Z₀(1); u=0 gives 0=0; q=1 gives 0=ln1. At q=2 the positive-coordinate integral is ln2=√(2π)·(1/√(2π))·ln2 and norm integral 4ln2. | Agrees | None |
| 9.5 repaired partition domain | q=0, a=−ln2 or ln2; q=3, a=0 | Negative argument: divergent series `tsum` 0 versus rational expression −1, now excluded. Positive argument: 2=2. Finite occupation count: Z₃(0)=3. | F01 repaired | None |
| 10.3 infinite features | Nonzero atom values, scores −1/(n+1); all-zero values; scores n | Finite-prefix maxima −1/N, supremum 0 unattained; all-zero price −∞; unbounded scores give +∞. Product with an empty feature remains −∞ by the stated convention. | Extended supremum is necessary | None |
| 10.4 tags and GHZ | Two words; countable scores −n; pure units tagged at {0,e} or nowhere | GHZ price ln2; countable price 0.458675145. Matching positive-width tags give exponential identity 2=1+1; empty tags would give 1≠2. | Earlier tag repair retained | None |
| 11.2 mask and packet | Main (0,0), branch (e,1), degrees (1,2) | Total 3, score −2, multinomial coefficient 3, hence 0 in characteristic 3 and 1 in characteristic 2; profile min(0,⟨e,x⟩+1), normalization 0.458675145. No branches gives normalization 0 and value yⁿ. | Signs, characteristic and empty product agree | None |
| 11.3–11.4 reads and extraction | 3-adic scalar 3; affine reads with same slope; polynomial 1+3X², intercept 2 | ω(3)=ln3 permits c=ln3 but not 2ln3; scalar 0 permits every c. Product-read sides both equal ⟨p,x+x′⟩+a+b. Extracted coefficient 3 has score −4; ex(f,f)=0. | Directions and signs agree | None |
| 11.5 hinge uniqueness | μ=δ_e; add δ₀; second difference at y=0,z=e | Hinge (1−a)⁺ has integral 1/2 over a>0, giving second moment 1=2·(1/2). Adding δ₀ changes mass by 1 but hinges by 0. Fourier difference gives 1−cos1=0.459697694 on both sides. | No atom at zero is essential | None |
| 11.7 top tap | Top pair (0,0), other pair (e,−1), then (e,0); omit top pair | Excess 0.458675145 in first case, infinite at tied top intercept; omitting the top pair gives integrand −1 at zero and nonintegrability. Empty bank gives root 1=[0]. | Both top-pair conditions matter | None |
| 12.1 density bound | p=0, d=1,10,1000; excluded p=(−δ,0), d=1000 | Weighted left sides 0.651011215, 0.065436022, 0.022863421 are below 189666.054616. Excluded negative first coordinate gives 3.981090874·10¹⁰, exceeding that bound. | Half-space hypothesis is necessary | None |
| 13.1 two-wire estimate | One row, s=−2 or 2; a=b=0, any positive row count | Since √ln1=0, volume/call values are 2/2 or 0/0. For a=b=0 the absolute error and its bound are both 0. | General statement includes its boundaries correctly | None |
| 13.1 universal constant | Max-norm half-space integral in ρ | Integral π; ρ=16e²7!=595853.483818; C=2(26+2ρ+2√(π/2))=2383470.948528. | Constant agrees | None |

The routes for the general Gaussian formula, both tariff dictionaries, the scored-price limit, invariant integration, hinge uniqueness and the density estimate were also checked as arguments. For uniqueness, the characteristic-function theorem is applied to finite weighted measures, not directly to the possibly infinite original measures. For the limit theorem, the negative scored-price sequence has the lower bound required by Fekete. The full-tariff norming condition, finite support, nonempty rows and positive denominators were checked at their uses; no restriction to selected primes was introduced.

**Pinned declarations and duplication by object.** The plan's pins agree with `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following definitions and signatures were opened there. The native carriers do not silently supply the extra finiteness, nonemptiness, invariance or measurability assumptions mentioned in the third column.

| Declaration or object | Pinned file and line | Interface checked |
|---|---|---|
| `AbsoluteValue`, `IsNonarchimedean`, `RingEquiv` | `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean:36`; `Mathlib/Algebra/Order/Ring/Basic.lean:108`; `Mathlib/Algebra/Ring/Equiv.lean:70` | Ordinary triangle inequality belongs to an absolute value; the ultrametric inequality is additional. |
| `Matrix`, `EuclideanSpace`, `EReal` | `Mathlib/LinearAlgebra/Matrix/Defs.lean:56`; `Mathlib/Analysis/InnerProductSpace/PiL2.lean:113`; `Mathlib/Data/EReal/Basic.lean:36` | Matrix is a function type without finiteness; Euclidean space is PiLp 2; extended reals have both infinities. |
| `ProbabilityTheory.stdGaussian`, `stdGaussian_map`, `gaussianReal` | `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:64`, `:125`; `Gaussian/Real.lean:222` | Finite-dimensional Gaussian and transport by linear isometry equivalence; variance zero has a Dirac definition. |
| `MeasureTheory.tendsto_integral_filter_of_dominated_convergence` | `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean:68` | Countably generated filter, measurable functions and integrable domination. |
| `Subadditive.tendsto_lim` | `Mathlib/Analysis/Subadditive.lean:158` | Lower bound for ratios required; supplied after negating the prices. |
| `Isometry.affineIsometryOfStrictConvexSpace` | `Mathlib/Analysis/Convex/StrictConvexBetween.lean:143` | Affine rigidity for isometries of real inner product spaces. |
| `Matrix.diagonal_transvection_induction_of_det_ne_zero` | `Mathlib/LinearAlgebra/Matrix/Transvection.lean:732` | Induction on invertible matrices, with nonzero determinant. |
| `Filter.limUnder` | `Mathlib/Topology/Defs/Filter.lean:270` | Chosen limit value, not a convergence assertion; §7.1 provides convergence. |
| `tsum`, `isLUB_hasSum` | Additive declarations generated from `Mathlib/Topology/Algebra/InfiniteSum/Defs.lean:144` and `Order.lean:102` | Nonsummable real sums are zero; the supremum characterization uses HasSum and nonnegative terms. |
| `ConvexOn.map_sum_le`, `convexOn_exp` | `Mathlib/Analysis/Convex/Jensen.lean:66`; `Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean:62` | Nonnegative normalized finite weights; convexity of exp. |
| `Real.log_le_sub_one_of_pos`, `abs_exp_sub_one_sub_id_le`, `add_one_le_exp`, `pow_div_factorial_le_exp` | `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309`; `Mathlib/Analysis/Complex/Exponential.lean:564`, `:659`, `:284` | Positive logarithm input, small-argument remainder, and exponential estimates used in the density route. |
| `MeasureTheory.integral_fun_norm_addHaar` | `Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:299` | Radial integration with dimension and unit-ball factor. |
| `MeasureTheory.Measure.map`, `withDensity` | `Mathlib/MeasureTheory/Measure/Map.lean:98`; `WithDensity.lean:38` | Pushforward requires the measurable branch for its usual interpretation; the density takes nonnegative extended-real values. |
| `MeasureTheory.Measure.ext_of_charFun` | `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259` | Complete second-countable inner product space, Borel structure and finite measures; used after weighting. |
| `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul` | `Mathlib/MeasureTheory/Integral/Layercake.lean:494` | Measurability, nonnegativity and local integrability in the layer-cake step. |
| `riesz_extension`, `RealRMK.rieszMeasure` | `Mathlib/Analysis/Convex/Cone/Extension.lean:144`; `Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean:66` | Positive extension and representing measure ingredients, not the roadmap's whole law construction. |
| `integrable_one_add_norm`, `Nat.multinomial` | `Mathlib/Analysis/SpecialFunctions/JapaneseBracket.lean:134`; `Mathlib/Data/Nat/Choose/Multinomial.lean:69` | Tail exponent exceeds dimension; multinomial coefficient is a natural-number factorial quotient before its cast into K. |
| `TauCeti.softMaximum` and its bounds | `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51`, `:219`, `:235` | Finite real family at inverse temperature; this is cited, not rebuilt. |
| `TauCeti.intrinsicVolume` | `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109` | Definition via Steiner interpolation; the convex-set comparison is supplied by SpectralPointsOfPlacedTensors §8.1, not assumed for arbitrary sets. |
| `TauCeti.Probability.stdGaussian_map_norm`, `integral_id_chiMeasure` | `TauCeti/Probability/Distributions/Chi/Gaussian.lean:60`; `Chi/Moments.lean:98` | Norm has chi law; mean formula allows nonnegative degree with positive scale. |
| `TauCeti.Probability.uniformSphereMeasure`, `stdGaussian_map_sphereDirection_prod_norm` | `TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean:85`, `:283` | Sphere probability in positive dimension; a sphere point specifies direction at zero. |
| `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` | `TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.lean:82` | S-finite sphere measure invariant under the full orthogonal group. |

Object searches in the pinned libraries and current roadmaps found no existing tariff, arbitrary-view scored-price, Bose-hinge uniqueness or two-wire theorem duplicating these targets. Existing Gaussian-width, intrinsic-volume, local-price, soft-maximum, chi, sphere, geometric-law and finite-entropy ingredients are cited. In particular, MeanWidthAndCauchyFormulas §3.1 (line 233) uses the spherical mean-width normalization, not this Gaussian/intrinsic-volume comparison; InfinitelyDivisibleLawsAndTriangularArrays §3.2 (line 313) gives Lévy-triplet uniqueness, not uniqueness of arbitrary s-finite measures from hinges; AsymptoticExpansions §§5.2 and 5.9 (lines 731 and 964) do not supply the varying-density pointwise estimate of §12.1. The five general clauses identified in Scope and ownership therefore have a stated local owner and derivation.

The closest-roadmap audit read ArithmeticTensorPrices on main and the scope/ownership paragraphs in its open revisions #5447, #7134 and #7654; ArithmeticTensorPricesPartII #6991; PlanarPricesInPositiveCharacteristic #7654; and the main-roadmap scopes of PortfolioTheory and DiscriminantAnalysisAndLogisticRegression. The first owns flexible/local/geometric prices, its Part II owns placement convexity and translation, and PlanarPricesInPositiveCharacteristic owns planar positive-characteristic constructions. None owns full tariffs or this arbitrary-view score extension. Portfolio returns and Gaussian statistical classes do not duplicate tensor prices. GaussianModelsFromPlanarPricesPartII #7258 was also read: its weighted type-class values are built from leg valuations and encoded planar families, not these boxes of views. The current overlap information contains no dropped cited id, conflicting copy of this roadmap, or citation dependent on a revision-only numbering. The board-package index supplies no additional package head to inspect. The later parts are identified as planned in the Conventions and Downstream consumers; none is a prerequisite here.

Overlap check: read ArithmeticTensorPrices (main and revisions #5447, #7134, #7654), ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, PortfolioTheory, DiscriminantAnalysisAndLogisticRegression; local/flexible/geometric prices and finite soft maxima belong to ArithmeticTensorPrices, placement convexity and translation to ArithmeticTensorPricesPartII, planar positive-characteristic constructions to PlanarPricesInPositiveCharacteristic; no further shared object with the two statistical roadmaps. The closest-by-headlines list had no entries.

**Supplier audit.** Each row below was resolved at the current main text, or the head of the new-roadmap pull request. File references are `TauCetiRoadmap/<supplier>/README.md`. SpectralPointsOfPlacedTensors was read at #6836, 811058e; ArithmeticTensorPricesPartII at #6991, 571f6d5. Existing ArithmeticTensorPrices is consumed from main, not from one of its revisions.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | Yes, line 324 | Yes | Gaussian width, with this roadmap's explicit √(2π) normalization. |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | Yes, line 670 | Yes | Intrinsic volume and spherical formula; no reverse Gaussian dependency. |
| 1.2 | StandardDistributions §§10.4, 12.1 | Yes, lines 5776, 8132 | Yes | Chi mean and Gaussian polar decomposition. |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | Yes, line 670 | Yes | Intrinsic-volume laws. |
| 1.4 | StandardDistributions §10.4 | Yes, line 5776 | Yes | Three-dimensional chi mean. |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | Yes, line 78 | Yes | Placed tensors and grouping. |
| 2.3 | ArithmeticTensorPrices §§8.1, 8.4 | Yes, lines 525, 577 | Yes | Soft maxima and width/local-price conventions. |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5, 9.2 | Yes, lines 557, 577, 596, 631 | Yes | Flexible, local and geometric prices, with bits converted to nats. |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | Yes, line 67 | Yes | Norm-distance translation theorem. |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | Yes, line 78 | Yes | Grouped tensors in the dictionary. |
| 2.5 | ArithmeticTensorPrices §§8.1, 8.4 | Yes, lines 525, 577 | Yes | Underlying width and block conventions; the archimedean variant is local. |
| 4.1 | ArithmeticTensorPrices §9.1 | Yes, line 618 | Yes | Entry and simple-tensor bounds. |
| 4.3 | ArithmeticTensorPrices §§8.4, 9.2 | Yes, lines 577, 631 | Yes | Block sums, labels and wires. |
| 4.3 | LargeDeviations §6.1 | Yes, line 750 | Yes | Finite-alphabet type estimates. |
| 4.4 | ArithmeticTensorPrices §9.2 | Yes, line 631 | Yes | Moving legs and width bounds. |
| 4.4 | ArithmeticTensorPricesPartII §§1.1, 1.2 | Yes, lines 43, 67 | Yes | Joint convexity and translation under the stated width hypotheses. |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | Yes, line 139 | Yes | Fekete; local upper bounds provide its needed lower bound after negation. |
| 7.4 | ArithmeticTensorPrices §8.1 | Yes, line 525 | Yes | Finite soft maximum. |
| 7.4 | OnlineConvexOptimization §3.2 | Yes, line 336 | Yes | Finite Gibbs variational formula. |
| 7.5 | OnlineConvexOptimization §3.2 | Yes, line 336 | Yes | Entropy optimization. |
| 9.1 | StandardDistributions §1.3 | Yes, line 504 | Yes | Geometric occupation law on the convergent domain. |
| 9.2 | StandardDistributions §12.1 | Yes, line 8132 | Yes | Uniform sphere and direction/radius decomposition. |
| 9.5 | StandardDistributions §§1.3, 10.4 | Yes, lines 504, 5776 | Yes | Geometric cumulants and chi moments. |

The dependency check returned:

```text
candidate: ArithmeticTensorProductFormula is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 230 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no upward or cyclic dependency. All 49 units have Needs lines, and every layer has a dependency summary. No check output was treated as mathematical proof or set aside as a false positive.

**Headlines and downstream use.** The five headline groups in the opening summary are the Gaussian formula (§1.2), tariff/local-price dictionaries (§§2.4–2.5), Bose hinge and homogeneous formulas with uniqueness (§§9.5, 11.5), density bound (§12.1), and two-wire estimate (§13.1). The arithmetic and Euclidean product formulas themselves are assigned to planned later parts. The following three representative end statements were checked clause by clause against the present interfaces.

Downstream use: tariff/local-price dictionary, 6 clauses: field, absolute value and positive scale → §2.1 and Mathlib `AbsoluteValue`; layouts and grouped tensors → §2.2 and SpectralPointsOfPlacedTensors §1.3; arbitrary sites and width → §2.3 and ArithmeticTensorPrices §8.4; nonarchimedean restriction and scalar law → §2.4 and ArithmeticTensorPrices §§8.3–8.5, 9.2; archimedean λ/2 correction and ℓ² operator law → §2.5; both directions and units → §§2.4–2.5 and Conventions.

Downstream use: Bose integrals and determination from hinges, 7 clauses: Site and Gaussian normalization → Conventions and §1.1; occupations, β_q and Z_q → §9.1; density and integrability domain → §9.3; slicing → §9.4; hinge formula and partition values with positive uncapped argument → §9.5(f),(g), now consistent in the plan; homogeneous PL functions and invariant integration → §§9.1, 9.2, 9.5(h); separable Hilbert space, s-finite Borel measures, no atom at zero and common integrable positive-threshold hinges → §11.5 and its finite-weighted characteristic-function argument.

Downstream use: two-wire estimate, 8 clauses: finite nonempty rows, field and nonarchimedean tariff → §§2.1, 5.1, 13.1; quantification over Gaussian-width prices → §§1.1–1.4, 2.3; tagged switch and scores → §§5.2, 13.1; volume per row and convergence → §§5.3, 7.1; matching packets and tags → §§10.4, 11.6–11.7; Gaussian call with L=ln(card R), r>0 and arbitrary s → §13.1 and the pinned Gaussian carrier; uniform density estimate → §12.1; absolute constant independent of all those parameters → §13.1's C and OAI26lib `Wire/Conclusion.wireAPI`.

This submission is a design and contains no `Suggested.lean`. Consequently there is no submitted signature to elaborate, no sorried theorem on which to run a one-tactic probe, and no binder-retention `#check @name` result to claim. Analytic headlines can use the native measures, Gaussian and intrinsic-volume carriers recorded above; the tariff and two-wire interfaces are specified as design targets. Package-stage acceptance must examine the actual headline signatures and any definitions they require. Proposed declaration names in the plan are not treated as an already elaborated API. No sorry'd data, option override, imported roadmap module or duplicate formal declaration appears in the submitted design files. No metadata file is submitted at this stage, so there is no misplaced core key to correct.

**Principles and source independence.** The design retains arbitrary fields, all stated tariff classes, arbitrary site sets where promised, and the necessary norm/width hypotheses. It does not substitute a special-prime computation for a theorem. The numerical examples test definitions; they are not computational-algorithm targets. Its dependency structure explains its order: widths and tariffs support scores; scores support volumes, comparisons and fees; kernels support masks and extraction; the final estimate consumes the density and packet results. OAI26RHE places masks in §3.5 before scored tensor prices in §3.10, unlike this roadmap. Neither its contents nor the formal library's module arrangement maps one-to-one onto an unforced run of roadmap layers. No expressive passage, copied table, figure, exercise collection or dataset was found in the comparisons.

Source independence: 20 passages compared with 2 sources, the 15 seeded sections and §§2.2, 3.2, 7.4, 9.3, 10.4; no copied expressive wording or reused material found. Largest share OAI26lib: substantive citations in 48 of 49 numbered sections, or 48 of 66 section/source citations; §4.6 explicitly records no library counterpart. OAI26RHE's contents and OAI26lib's module arrangement were read and compared: independent mathematical organization.

Research link: OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, Bose integrals and the switch estimate in the tensor geometry behind arithmetic and Euclidean product formulas. This connection rests on the manuscript and formal source, not a claim of refereed publication.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI tensor-geometry development carrying these objects and headlines, meeting publication, personal-mathematics and fit tests. The subject is mathematics: tensor inequalities, convex geometry and measure theory. Its bottom interfaces are the pinned Gaussian, sphere, intrinsic-volume and measure APIs; the analytic extensions state their own routes.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). No `Suggested.lean` is submitted; no padding, binder-retention or headline-signature probe was run and no warning-only build result is claimed.
- The external OpenAI formal development was read as text, not built or audited transitively for axioms or sorry dependencies. The cited interfaces and proof passages were checked; this is not certification of the entire development.
- The randomized maxima quoted in the README's §12.1 Check have no supplied random seed or sample, so those particular maxima cannot be reproduced. The deterministic bound, proof inequalities and explicit positive/negative controls were checked independently.
- No requested source text or table of contents was inaccessible. Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "0ee90c4f81078c72e14af28c8163c87d2c91e482", "job": "REV-DESIGN-ArithmeticTensorProductFormula~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
