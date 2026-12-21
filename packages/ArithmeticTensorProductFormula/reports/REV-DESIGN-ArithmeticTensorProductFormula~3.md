<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41108#issuecomment-7910236604 -->
Review (codex) of 5153b05

Verdict: needs_changes

**Source independence:** 20 passages compared with 2 sources, comprising the 15 seeded sections and §§1.1, 2.1, 5.4, 9.4 and 13.1; no copied expressive passage or reused table, figure or dataset found. Largest share OAI26lib: substantive locators in 48 of 49 numbered sections, or 48 of 66 section/source citations when each source is counted once per section; §4.6 explicitly records the absence of a library counterpart. OAI26RHE's contents and OAI26lib's module arrangement were compared: the roadmap's organization follows its mathematical dependencies.

**Research link:** OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, Bose integrals and the switch estimate in the tensor geometry behind arithmetic and Euclidean product formulas. This connection rests on the manuscript and source declarations, not on a claim of refereed publication.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI tensor-geometry development carrying these objects and headlines, meeting publication, personal-mathematics and fit tests. The subject is mathematics: tensor inequalities, convex geometry and measure theory. Its bottom interfaces are the pinned Gaussian, sphere, intrinsic-volume and measure APIs; the analytic extensions state their own routes.

1. **F01** (P2) The plan's formula for the uncapped partition function needs a positive argument.

   An implementer following target 9.5 would receive a false identity outside the convergence domain. In `packages/ArithmeticTensorProductFormula/design/plan.json`, line 1691, clause (g) states `Z_0(a) = 1/(1 − e^(−a))` without a restriction on a; the hypotheses at lines 1693–1694 are expressly attached to clauses (f) and (h). At a = −ln 2, the terms of Z_0(a) are 2ⁿ. This series diverges, so the stipulated `tsum` value is 0, whereas the displayed rational expression is −1. The convention is explicit in the README's §9.1, lines 1133–1135.

   Add “for a > 0” to clause (g) of the plan and record that clause's hypothesis alongside the others. The README's §9.5(g), line 1254, already does this. OAI26lib, `HeckeWeil/Prism/KernelAPI.lean`, `partition_full`, line 60, explicitly requires `0 < a`. Keep the negative-argument computation as a control on the formula's domain: the corrected statement excludes 0 = −1, while at a = ln 2 both sides are 2. This is a new omission elsewhere in the plan, not a re-raised finding from the last repair.

**Summary.** All four findings from the previous round are repaired. One further missing hypothesis in the plan's geometric-series formula requires changes; the README and source already state it correctly. The dependency checks pass, and there are no small corrections or format notes. Lean elaboration is unavailable in this design lane.

## Verified sound

The README, all 49 numbered target records in the plan, and both manifest entries were read together. The review rechecked the four repairs first, then their changed passages, the fifteen seeded targets, and occurrences elsewhere of the same patterns: missing domain restrictions, infinite suprema, finite tags and support conditions. Unchanged material was carried forward only where the previous report supplied computed adversarial values; the remaining target statements and routes were read here. There are no supplier additions or declared gaps. The design text and source manifest were not changed.

**Previous findings.** The quotations below are from this design, not from its sources. All four are repaired; none is partly repaired or left unresolved.

| Earlier finding | Repaired passage | Verification |
|---|---|---|
| F01, multiplexing tags | README §10.4, line 1402: “form their multiplexed sum tagged at that same u”; the expression is now F ⊕_u G. §10.1, line 1317, specifies “a finite set t”. | Repaired in README and plan. For two pure unit features and u = {0,e}, ‖e‖ = 1, the u-tagged price is ln 2 and the exponential identity is 2 = 1 + 1. Empty tags would give 1 ≠ 2. The route in §13.1, line 1706, now chooses a finite u containing 0, the hub and both supports. |
| F02, ball radius | Plan §1.4, line 173: “if R ≥ 0 and ‖x‖ ≤ R on finite S”; line 176: “R ≥ 0 (for the ball bounds)”. Both API entries retain it. | Repaired. Empty S, y = 0 and R = −1 would require 0 ≤ −4; R = 0 gives 0 ≤ 0 for both inequalities. README §1.4 has the same hypothesis. |
| F03, zero-frequency integrability | Plan §9.4, line 1654: “of bounded ones when s = 0”; line 1657: “f bounded when s = 0 (for the integrability of f²)”. | Repaired. At q = s = 0, τ = 1, f(x) = x has truncated square integrals 0.174267, 2.003186 and 4.298392 at M = 1, 10 and 100, tending to infinity. The bounded function 1 has square integral 1. README §9.4, line 1248, now records this control. |
| F04, infinite atom | README §10.3, line 1394: “the supremum, in [−∞, ∞], of the scores at words of nonzero value. It need not be attained”. | Repaired in README and plan. Scores −1/(n + 1) with coefficients 1 have finite-prefix maxima −1/N and supremum 0, with no attaining word. All-zero values give −∞; scores n with coefficients 1 give +∞. |

The related repair additions are consistent: §8.2 uses positive weights normalized over rows, §9.3 distinguishes integrability away from zero from capped-measure integrability, and §10.3 makes its finite-sum index set finite. The same domain audit found R01.

**Sources and the seeded sample.** Both recorded sources were readable in the legal cached copies from the authors' repository at commit 25d68c0. No locator was explicitly marked unverified by the author. The warning that the external Lean development was not built is a separate limitation. Formal-library paths below are relative to OAI26lib's `lean/OAI/NumberTheory`; their line numbers are extraction locators. Manuscript page references use the printed numbers, checked against the running heads.

| Seeded target | Text opened at its locator | Support, hypotheses and comparison |
|---|---|---|
| 1.4 Gaussian width on Site | OAI26lib `HeckeWeil/T/WidthAPI.lean`, `width_cloud`, `width_hub`, `width_ball`, `width_insert_ball`, lines 54–66; `T/Width/Hub.lean` | The cloud limit requires a nonempty finite set; ball estimates require R ≥ 0. The source's ball constant is 10. The README explicitly proves its stronger constant 4 using √(2π)E‖G₃‖ = 4, rather than attributing 4 to that API. |
| 2.2 Layouts and local matrices | `Transcendence/Tensor/Layout.lean`, `Layout`, lines 39–43, atoms and products at lines 66 and 84, support at line 158 and `Pure` at line 173; `HeckeWeil/T/Defs.lean`, `IsLocal`, line 94 | Gluing is conditional on an element of X. The empty layout has no false identification with a one-element empty product. Matrices and their locality use the specified relations. |
| 2.5 Archimedean local prices | `HeckeWeil/T/Defs.lean`, tariff magnitude, lines 81–89, and `Price`, lines 111–127 | The flag-on norm is the weighted ℓ² norm; block width is W(u) + λ/2. The README states its own local-price dictionary with that correction. It does not import the nonarchimedean restriction theorem for archimedean matrices. |
| 4.1 Finiteness, constants, atoms and reindexing | `HeckeWeil/T/ScoreAPI.lean`, lines 27–71; OAI26RHE Lemma 3.150, printed p. 302 | Fullness supplies the norming covector for the atom lower bound. Separating views, finite tensors and admissible scores are retained; zero detection is distinguished from finite real values for nonzero tensors. |
| 4.3 Sums and copies | `HeckeWeil/T/ScoreAPI.lean`, lines 111–134; `T/Score/Direct.lean`, lines 39–89; OAI26RHE Lemma 3.150, pp. 302–303 | Finite nonempty support and full tariff are retained. The ordinary-sum bound has the extra term \|u\|c_C ln m; equality is for a block family. The finite-alphabet type route supplies the extension from constant-score boxes. |
| 4.4 Relocation, convexity and translation | `HeckeWeil/T/ScoreAPI.lean`, lines 135–163; `T/Score/Joint.lean`; OAI26RHE Lemma 3.150, p. 302 | The source states Euclidean rules. The README identifies the width assumptions for its more general versions and derives translation from the named supplier on real normed spaces, rather than applying a Euclidean source proof without justification. |
| 4.6 Scored price as a limit | OAI26RHE Lemma 3.150, p. 302, and the preceding definition; Mathlib `Subadditive.tendsto_lim` | The manuscript supplies the supremum construction and product rules. The README explicitly says the formal library has no counterpart for this limit theorem; it gives its own superadditive argument and linear upper bound, applying Fekete to −a_n. |
| 5.2 Tagged sums and concatenations | `HeckeWeil/T/Sum.lean`, tag definitions, lines 31–37, and sum/concatenation operations, lines 123–138 | Tagged sums have a sum of row sets and a block-diagonal matrix. Concatenation has common rows and horizontally joined matrices. Tags and supports are kept distinct. |
| 8.1 Fees of products, wires and concatenations | `HeckeWeil/T/FeeAPI.lean`, lines 35–57 | Tensor products, shifts and wires have the stated fees; concatenation requires J > 0, a nonempty index set and nonzero generators. The prior repair's denominator restrictions remain in place. |
| 9.5 Hinge and homogeneous integrals | `HeckeWeil/Prism/KernelAPI.lean`, `bose_hinge`, `partition_full`, `partition_zero`, `bose_hom`, lines 57–67; `Prism/Pupil/Kernel.lean` | The hinge domain is a > 0, or q ≥ 1 and a ≥ 0; homogeneous integration requires q ≥ 1. `partition_full` requires a > 0. The README matches; the plan's omission is R01. The calibration gives ∫‖x‖dB_q = 4 ln q. |
| 10.1 Features | `HeckeWeil/Prism/Feature.lean`, definition at lines 17–27 and operations through line 143; `Prism/Mux.lean`; `Prism/Ghz.lean` | Words may be infinite; feature prices are suprema over finite boxes in EReal. Multiplexing uses a finite tag set. Products add scores and multiply values; the empty and pure features are distinct. |
| 10.3 Laws of feature prices | `HeckeWeil/Prism/FeatureAPI.lean`, lines 24–92, especially `sale_atom`, lines 72–73 | The atom formula is an extended-real supremum. The finite-sum bound, matching hypotheses and support conditions agree. There is no attainment assertion after repair. |
| 10.4 GHZ and multiplexing | `HeckeWeil/Prism/Ghz.lean`, finite and countable GHZ formulas; `Prism/Sale/Mux.lean`, `mass_mux`, lines 48–51 | Countable logarithmic formula assumes nonemptiness and a finite exponential sum; empty words give −∞. The source uses F.mux G u, with u finite, containing 0, positive width and both features local in u. The repaired formula now has exactly these tags. |
| 11.2 Taps, masks, packets and banks | `HeckeWeil/Prism/Mask.lean`, `Mask`, `raw`, `profile`, `normer`, `Bank`, `tapFeat`, lines 21–144; OAI26RHE Definitions 3.55–3.56, p. 177 | The minimum profile, multinomial coefficient, score sign and normalization agree with the formal source. The manuscript's related tap/mask language is contextual; the README specifies which representation it takes from the library. |
| 11.3 Muting and reads | `HeckeWeil/Prism/Mask.lean`, `Mute`, `Read`, lines 140–144; `Prism/Sensor.lean`, `ValGE`, lines 55–56, `Infers`, lines 102–113; OAI26RHE Definitions 3.60–3.61, pp. 181–182 | The zero-scalar implication, direction c ≤ ω(a), and product-read condition for every pair of inputs agree. Muting and reading are distinguished. |

Additional source checks covered the repaired spectrum statement, normalization of partition weights, the five headline groups, and the routes in §§1.2, 9.2, 11.5 and 12.1. In particular, OAI26lib `HeckeWeil/Prism/Wire/Conclusion.lean`, lines 67–82, constructs the instance for the logarithmic-error estimate in §13.1. OAI26RHE Proposition 3.154, printed p. 305, concerns a differently tagged switch and a sharper bound. The README explicitly separates it from this target. No source was fetched under a new key and no source request is outstanding.

**Adversarial computations.** The following table covers every seeded target, the headline groups, every repaired pattern and R01. Numerical entries were recomputed; exact entries follow from the displayed definitions and actual entry-size, cut and ℓ² prices where such instances are needed. Conditional Gaussian-width price calculations test consequences of the stated axioms, not existence of those prices. The general arguments of §§1.2, 2.4–2.5, 4.6, 9.2, 11.5 and 12.1 were also read step by step.

| Statement | Instances tried | Computed sides or discriminating values | Result | Change |
|---|---|---|---|---|
| 1.1–1.2 Gaussian width/intrinsic volume | Empty set, singleton, unit segment, 3–4–5 triangle | Widths 0, 0, √(2π)/√(2π) = 1; V₁ of the triangle is (3+4+5)/2 = 6, matching the Gaussian formula | Normalization agrees | None |
| 1.2 far hub | S = {0,e} in a transverse line, ‖e‖ = 1, J = 100 | Residual (1+√10001−100)/2 = 0.502499938 tends to W(S)/2 = 0.5; for S = {0}, both residual and limit are 0 | Agrees | None |
| 1.4 cloud and ball | Unit segment with r = −2; empty set with R = −1 or 0 | Cloud width 2 = \|r\|·1; excluded R = −1 gives 0 ≤ −4; allowed R = 0 gives 0 ≤ 0 | Radius repair and absolute value agree | None |
| 2.1 tariff norm | ℂ, λ = 1, vector (1,1) | Charge ln√2 = 0.346573590 = (λ/2)ln2; a correction λ would instead give ln2 | Distinguishes correction | None |
| 2.2 layouts | Empty carrier/sites; singleton; full and missing-corner bit squares | Empty carrier/product sizes 0/1 are not identified; singleton 1/1; full square 4/4; {00,01,10} cannot glue 11 | Conditional gluing necessary and present | None |
| 2.4 nonarchimedean dictionary | 3-adic 3·diag(1,3), λ = 1; real covector (1,1) | Entry norm 1/3, charge −ln3 = ln2·(−log₂3); real covector has max-norm operator size 2 despite entries of size 1 | Nats/bits conversion agrees; archimedean negative control fails as intended | None |
| 2.5 archimedean dictionary | Blocks (3,0) and (0,4), W = 0, λ = 1 | ln‖(3,4)‖₂ = ln5 = 1.609437912 = soft_(1/2)(ln3,ln4); an uncorrected maximum is ln4 = 1.386294361 | Both definitions give the corrected block law | None |
| 3.1–3.3 views, scores and norms | Dense bit square; missing-corner boxes; coefficient 1 over 𝔽₂ with score 1 | Additive score x₁+x₂ has mixed difference 0, x₁x₂ has 1; {00,01} is closed, {01,10} forces 00; scored magnitude of 1 is e, a real number | Separates score/box models; no field-valued real weight | None |
| 4.1 constants, atoms and reindexing | Cold entry price, T = (1,2), scores (0,3); constant shift 2; swapped words | Atomic scored price max(0,3) = 3; shifted price 5 = 3+2; swap leaves 3; zero tensor has −∞ | Finite real values and bottom separated | None |
| 4.2 products and cuts | Same cold example, first-entry cut; tensor product with one-word score 2 | Cut price 0 ≤ 3; product price 5 = 3+2; product with zero is −∞ | Signs and absorption agree | None |
| 4.3 copies and ordinary sums | Two cold cut copies; scalar cancellation in characteristics 2 and 3 | Copies cost ln2 = soft₁(0,0); 1+1 gives −∞ ≤ 0 over 𝔽₂, and 0 ≤ 0 over 𝔽₃ | Equality is a block statement, ordinary sums allow cancellation | None |
| 4.3 archimedean sum correction | Two copies of the same one-site unit vector, λ = 1, W = 0 | Sum price ln2; bound soft_(1/2)(0,0) + (1/2)ln2 = ln2 | Both correction terms are needed | None |
| 4.4 relocation, convexity, translation | Cold cut wire moved across a cut; scores (0,2),(2,0); translate wire sites (−1,1) by 2 | Relocation 0 → ln2 matches bound ln2; midpoint score price 1 ≤ (2+2)/2 = 2; cut-wire translation changes ln2 to 0 | Generic relocation/convexity agree; cut width is excluded from norm-distance translation theorem | None |
| 4.5 local map and zero dilation | Cold entry T = (1,1), scores (0,3), project to first coordinate | Original price 3, projected 0 ≤ 3; zero-dilation price 0 = 0·3 | Bound and boundary agree | None |
| 4.6 supremum/limit | Cut copies with scores (0,1), a_n = max_k(ln C(n,k)+k) | a₁ = 1, a₂ = 2, a₃ = 3.098612; a₁₀/10 = 1.180666, a₁₀₀₀/1000 = 1.309702; limit ln(1+e) = 1.313262; a₃ ≥ a₁+a₂ | Nontrivial superadditive limit | None |
| 5.2 sum versus concatenation | Two one-row wires with zero labels/scores and empty tags | Tagged direct sum matrix is I₂ on two rows; concatenation is (1 1) on one row; cold collapsed prices 0 and 0, while row counts are 2 and 1 | Operations have different domains and matrices | None |
| 5.3 hub boundaries | Empty, singleton and two-row wire; J = 100, r‖a‖ = 1 | Empty hub −∞ and volume 0; singleton residual 0; two-row residual (√10001−100)ln2 = 0.003465649 | Earlier cardinality repair retained | None |
| 7.1 determinant/7.3 collapse | Empty determinant; 3-adic diag(1,3); I₂ collapsed at an archimedean tariff λ = 1 | det(empty) = 1, total 0; determinant charge −ln3; collapse bound ln√2−(ln2)/2 = 0, equal to collapsed volume 0 | Normalizations agree | None |
| 7.4 countable maximum | Empty family; scores −n for n ≥ 0 at width 1 | Empty value −∞; nonempty exponential sum 1.581976707 and logarithm 0.458675145 | Nonemptiness retained | None |
| 8.1 wire/product/concatenation fees | Shifted one-row wire, shift 1; two-row zero wire at J = 2, c_C = 0 | At J = 1 concatenation fee/bound 1 = ln(e); excluded J = 0 gives 1 > 0; two-row fee 2ln2, product of two such wires 4ln2 = 2ln2+2ln2 | Denominator, shift and product agree | None |
| 8.2 normalized row weights | Two-row wire, one class, q = 1/2 on each row | Sum of weights 1; fee (J+c_C)ln(2·1/2) = 0 = M; error ln1 = 0. Unnormalized weights 1 give a spurious (J+c_C)ln2 | Repair matches formula | None |
| 9.2 invariant integration | δ₁+δ₋₁ in dimension 1; Gaussian dimension 3; noninvariant δ_e | 1 = 2·1/2; 0.398942280 = 1.595769122·1/4; δ_e would require 1 = 1/4 | Invariance is substantive | None |
| 9.3 radial/scaling conventions | r = 0,1,2; q = 1,2; scaling s = 2 | β(0)=0, β(1)=0.317083560, β(2)=0.018913944; β₂(1)+16β(2)=0.014460460+0.302623101=0.317083560; pushforward factor 2⁴/2³=2 | Antitonicity restricted to positive radius; Jacobian correct | None |
| 9.4 repaired spectrum | q=s=0, τ=1, f=x and f=1 | Truncated f² integrals 0.174267, 2.003186, 4.298392 tend to ∞; constant square integral 1 | Boundedness at zero frequency retained | None |
| 9.5 hinge/homogeneous formulas | Unit u, a=1,q=0; u=0; q=1; positive-part coordinate at q=2 | Hinge 0.458675145 = ln Z₀(1); u=0 gives 0=0; q=1 gives 0=ln1; q=2 coordinate integral ln2 = √(2π)·(1/√(2π))·ln2 | Domain and normalization agree in README | None |
| 9.5 plan partition formula | a=−ln2, then a=ln2, q=0 | Divergent geometric series has total `tsum` value 0 but rational expression −1; positive case 2=2 | Plan statement is false without positivity | R01 |
| 10.1 feature carrier and price | Pure(1), empty words, two-word atom with scores 0 and 3 | Pure price 0, empty price −∞, atom price 3; a finite cut preserves 0 or 3 according to retained word | Separates zero/empty/unit and score data | None |
| 10.3 infinite-atom law | Nonzero values, scores −1/(n+1); all-zero values; scores n | Prefix maxima −1/N, supremum 0 unattained; all-zero −∞; unbounded scores +∞ | Extended supremum repair works | None |
| 10.4 GHZ/multiplexing | Two-word GHZ; countable scores −n; pure units tagged at u or nowhere | GHZ ln2; countable value 0.458675145; u-tag exponential identity 2=1+1, empty-tag expression 1≠1+1 | Required tag set is now explicit | None |
| 11.2 mask/packet | Main (0,0), branch (e,1), word degrees (1,2) | Total degree 3; score −2; multinomial coefficient 3 (0 in characteristic 3); profile min(0,⟨e,x⟩+1); normalization 0.458675145 | Minimum, coefficient and score sign agree | None |
| 11.3 read scaling/product | 3-adic coefficient 3, c=ln3 or 2ln3; coefficient 0; affine reads with the same linear part p | ω(3)=ln3: first comparison is equality, second fails; zero coefficient allows every c. With f(x)=⟨p,x⟩+a, g(x′)=⟨p,x′⟩+b and k(z)=⟨p,z⟩+a+b, both product-read sides equal ⟨p,x+x′⟩+a+b | Direction and universal input quantifiers agree | None |
| 11.4 extraction | Intercept 2, degree 2, polynomial 1+3X² | Coefficient 3, score −4; ex(f,f)=0; unit hinge threshold 1 has excess 0.458675145 | Signs agree | None |
| 11.5 hinge uniqueness | μ=δ_e; add δ₀; scalar second moment and Fourier difference | f(e,a)=(1−a)⁺, ∫₀∞f da=1/2; adding δ₀ changes mass by 1 but hinges by 0; Fourier second difference at y=0,z=e is 1−cos1=0.459697694 on both sides | No atom at zero and finite weighting are essential | None |
| 11.7 top-tap rule | c=(0,0), other pair (e,−1), then (e,0), then omit c | Finite excess 0.458675145; infinite integral for tied top intercept; integrand −1 at zero when c is omitted | Both top-pair conditions retained | None |
| 12.1 density bound | p=0, d=1,10,1000; p=(2,3e), d=10³⁰ | Weighted left sides 0.651011, 0.065436, 0.022863, 3.081192; right side always 189666.054616 | Agrees | None |
| 12.1 excluded half-space | d=1000, p=(−δ,0) | cone=0, ideal=e^δ/(2π); weighted left side 3.981090874·10¹⁰ > 189666.054616 | p₁≥0 excludes a real failure | None |
| 13.1 two-wire estimate | One row, s=−2 or 2; a=b=0 with any positive row count | √ln1=0; volume/call 2/2 or 0/0; at a=b=0 absolute error and error bound both 0 | Boundary cases agree, without replacing the general theorem | None |
| 13.1 universal constant | Max-norm half-space integral in the definition of ρ | Integral π; ρ=16e²7!=595853.483818; C=2(26+2ρ+2√(π/2))=2383470.948528 | Constant agrees | None |

The remaining unchanged comparison, label, face, law and read rules were checked against their definitions and source interfaces, with the previous report's computed boundary rows retained. In particular, a full generator with empty rows is separated from results requiring a per-row quotient; zero scalars and zero tensors retain their bottom-valued cases; and the positivity and finiteness conditions do not restrict the field to particular primes. The conditional price theory is not an existence proof. That limitation is stated prominently and does not justify substituting a special width for the Gaussian width in a headline.

**Pinned declarations and ownership.** The pins agree with the plan: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The declarations below were opened at those pins. Paths are relative to the corresponding library repository; these line numbers are review evidence, not proposed permanent source locators.

| Declaration or object | Pinned file and line | What it provides or does not provide |
|---|---|---|
| `AbsoluteValue`, `IsNonarchimedean`, `RingEquiv` | `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean:36`; `Mathlib/Algebra/Order/Ring/Basic.lean:108`; `Mathlib/Algebra/Ring/Equiv.lean:70` | Absolute values include the ordinary triangle inequality, not the ultrametric inequality; the latter is separately supplied in the tariff. |
| `Matrix`, `EuclideanSpace`, `EReal` | `Mathlib/LinearAlgebra/Matrix/Defs.lean:56`; `Mathlib/Analysis/InnerProductSpace/PiL2.lean:113`; `Mathlib/Data/EReal/Basic.lean:36` | Matrix is a function type without finiteness built in; Euclidean space uses PiLp 2; extended reals have both infinities. The design states the needed finiteness separately. |
| `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_map` | `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:64`, `:125` | Finite-dimensional standard Gaussian and transport by a linear isometry equivalence. |
| `ProbabilityTheory.gaussianReal` | `Mathlib/Probability/Distributions/Gaussian/Real.lean:222` | Mean and variance parameters; zero variance is a Dirac case. |
| `MeasureTheory.tendsto_integral_filter_of_dominated_convergence` | `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean:68` | Measurability, integrable domination and the countably generated filter hypotheses used for the hub limit. |
| `Subadditive.tendsto_lim` | `Mathlib/Analysis/Subadditive.lean:158` | Fekete with a lower bound for ratios; §4.6 obtains it from an upper bound on the superadditive prices. |
| `Isometry.affineIsometryOfStrictConvexSpace` | `Mathlib/Analysis/Convex/StrictConvexBetween.lean:143` | Affine rigidity for the width invariance argument. |
| `Matrix.diagonal_transvection_induction_of_det_ne_zero` | `Mathlib/LinearAlgebra/Matrix/Transvection.lean:732` | Induction on invertible matrices used in the determinant rule. |
| `Filter.limUnder` | `Mathlib/Topology/Defs/Filter.lean:270` | A choice of limit value, not a convergence assertion. §7.1 proves convergence under its separate nonempty/full hypotheses. |
| `tsum`, `isLUB_hasSum` | Additive declarations generated from `Mathlib/Topology/Algebra/InfiniteSum/Defs.lean:144` and `Mathlib/Topology/Algebra/InfiniteSum/Order.lean:102` | Nonsummable real sums have value 0; the supremum characterization uses the actual summability hypotheses. Relevant to R01. |
| `ConvexOn.map_sum_le`, `convexOn_exp` | `Mathlib/Analysis/Convex/Jensen.lean:66`; `Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean:62` | Finite convex averaging and convexity of exp for the soft-maximum argument. |
| `Real.log_le_sub_one_of_pos`, `Real.abs_exp_sub_one_sub_id_le` | `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309`; `Mathlib/Analysis/Complex/Exponential.lean:564` | Positivity restriction for log and the controlled exponential remainder. |
| `Real.add_one_le_exp`, `Real.pow_div_factorial_le_exp` | `Mathlib/Analysis/Complex/Exponential.lean:659`, `:284` | The estimates explicitly used in §12.1. |
| `MeasureTheory.integral_fun_norm_addHaar` | `Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:299` | Radial integration used for the lens density. |
| `MeasureTheory.Measure.map`, `MeasureTheory.Measure.withDensity` | `Mathlib/MeasureTheory/Measure/Map.lean:98`; `Mathlib/MeasureTheory/Measure/WithDensity.lean:38` | Measurable pushforward and nonnegative extended-valued density construction; signed formulas require the positivity already proved in §9.3. |
| `MeasureTheory.Measure.ext_of_charFun` | `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259` | Uniqueness for finite measures on the complete separable real inner-product carrier. §11.5 applies it to finite weighted measures, not directly to B₀. |
| `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul` | `Mathlib/MeasureTheory/Integral/Layercake.lean:494` | Layer-cake identity for nonnegative functions. |
| `riesz_extension`, `RealRMK.rieszMeasure` | `Mathlib/Analysis/Convex/Cone/Extension.lean:144`; `Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean:66` | Positive extension and representing measure, with the domination and locally compact Hausdorff/Borel assumptions retained by the finite-dimensional route. |
| `integrable_one_add_norm`, `Nat.multinomial` | `Mathlib/Analysis/SpecialFunctions/JapaneseBracket.lean:134`; `Mathlib/Data/Nat/Choose/Multinomial.lean:69` | Integrability for exponent greater than dimension; multinomial coefficients for packets. |
| `TauCeti.softMaximum`, `TauCeti.sup'_le_softMaximum`, `TauCeti.softMaximum_le_sup'_add_log_card_div` | `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51`, `:219`, `:235` | Existing finite-real soft maximum and bounds; inverse temperature is 1/w in nats. The zero-width and extended-real conventions are separately imported from ArithmeticTensorPrices. |
| `TauCeti.intrinsicVolume` | `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109` | An interpolated Steiner coefficient. This definition alone does not provide the Gaussian formula. |
| `TauCeti.Probability.stdGaussian_map_norm`, `TauCeti.Probability.integral_id_chiMeasure` | `TauCeti/Probability/Distributions/Chi/Gaussian.lean:60`; `TauCeti/Probability/Distributions/Chi/Moments.lean:98` | Chi norm law and its mean, with nonnegative degrees and positive scale for the moment formula. |
| `TauCeti.Probability.uniformSphereMeasure`, `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm` | `TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean:85`, `:283` | Uniform sphere and independence of Gaussian direction and radius; the sphere case is used in positive dimension. |
| `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` | `TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.lean:82` | S-finite invariant sphere measure is its mass times the uniform measure. |

Object searches used the current main tree, board packages, the supplied open heads and the pinned libraries, including searches for Gaussian width, scored prices, Bose density, hinge integrals, archimedean local prices and the two-wire construction. Existing Gaussian width is owned by LowRankRandomizedAndTensorApproximation §3.1; the normalized definition here explicitly transports it by an isometry. Placed tensors and spherical intrinsic volume are owned by SpectralPointsOfPlacedTensors §§1.3 and 8.1. Flexible/local/geometric prices and their base laws remain in ArithmeticTensorPrices; joint placement convexity and translation remain in ArithmeticTensorPricesPartII. No second copy of this roadmap on main, conflicting change to its folder, dropped cited identifier or open-revision-only identifier was found.

The general additions have been checked by object too. MeanWidthAndCauchyFormulas §3.1 states the spherical support-function formula, not the Gaussian comparison; InfinitelyDivisibleLawsAndTriangularArrays §3.2 states the Lévy-triplet theory, not the separable-Hilbert hinge-determination theorem; AsymptoticExpansions §§5.2 and 5.9 give fixed-amplitude Laplace expansions, not the weighted pointwise density bound used here. The README states its own routes for the additional conclusions. The weighted type-class prices in GaussianModelsFromPlanarPricesPartII are built on leg valuations of normal forms; they are not the arbitrary-view scored prices defined here.

Overlap check: read ArithmeticTensorPricesPartII (#6991), ArithmeticTensorPrices (main and revisions #5447 and #7134), SpectralPointsOfPlacedTensors (#6836), GaussianModelsFromPlanarPricesPartII (#7258), PortfolioTheory and DiscriminantAnalysisAndLogisticRegression; no results/headings candidate was listed. Owners of shared objects: Gaussian width—LowRankRandomizedAndTensorApproximation; placed tensors and spherical V₁—SpectralPointsOfPlacedTensors; base local prices and soft maxima—ArithmeticTensorPrices; placement convexity/translation—ArithmeticTensorPricesPartII; weighted normal-form type-class prices—GaussianModelsFromPlanarPricesPartII. PortfolioTheory and DiscriminantAnalysisAndLogisticRegression share no target object. This roadmap owns its scored-view extension, Bose kernels, feature/mask calculus and switch estimate.

**Supplier audit.** Every external roadmap citation in a Needs line was reopened at main or, for a new supplier, its supplied open head. The existing ArithmeticTensorPrices is consumed from main, not from either revision. SpectralPointsOfPlacedTensors was checked at #6836, head 811058e; ArithmeticTensorPricesPartII at #6991, head 571f6d5. File references below mean `TauCetiRoadmap/<roadmap>/README.md` in that main tree or head. The table also covers the supplier contracts and the citations used by the changed sections; all remaining Needs are local sections or the pinned declarations above.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | Yes, line 324 | Yes | Euclidean Gaussian width; transport to E is shown locally. |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | Yes, line 670 | Yes | Spherical formula for W; no circular use of the Gaussian formula. |
| 1.2 | StandardDistributions §§10.4, 12.1 | Yes, lines 5776, 8132 | Yes | Chi mean and Gaussian polar decomposition. |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | Yes, line 670 | Yes | Intrinsic-volume laws on nonempty finite sets. |
| 1.4 | StandardDistributions §10.4 | Yes, line 5776 | Yes | E‖G₃‖ = 2√(2/π), giving the constant 4. |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | Yes, line 78 | Yes | Placed tensors and grouping; the empty layout case is separately described. |
| 2.3 | ArithmeticTensorPrices §§8.1, 8.4 | Yes, lines 525, 577 | Yes | Soft maxima, widths, local prices and cut controls. |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5, 9.2 | Yes, lines 557–631 | Yes | Flexible/local/geometric price definitions and laws, converted from bits. |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | Yes, line 67 | Yes | Translation with two-point width equal to norm distance. |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | Yes, line 78 | Yes | Comparison through grouped placed tensors. |
| 2.5 | ArithmeticTensorPrices §§8.1, 8.4 | Yes, lines 525, 577 | Yes | Underlying soft maximum and width conventions; the archimedean modification is stated here. |
| 4.1 | ArithmeticTensorPrices §9.1 | Yes, line 618 | Yes | Simple tensor and entry bounds; full-tariff norming is supplied locally. |
| 4.3 | ArithmeticTensorPrices §§8.4, 9.2 | Yes, lines 577, 631 | Yes | Block sums, labels and wires. |
| 4.3 | LargeDeviations §6.1 | Yes, line 750 | Yes | Finite-alphabet empirical types and multinomial estimates. |
| 4.4 | ArithmeticTensorPrices §9.2 | Yes, line 631 | Yes | Moving legs and the relevant width bounds. |
| 4.4 | ArithmeticTensorPricesPartII §§1.1, 1.2 | Yes, lines 43, 67 | Yes | Joint placement convexity and translation with the stated width assumptions. |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | Yes, line 139 | Yes | Fekete; the design supplies its boundedness argument. |
| 7.4 | ArithmeticTensorPrices §8.1 | Yes, line 525 | Yes | Finite soft maximum in the converted units. |
| 7.4 | OnlineConvexOptimization §3.2 | Yes, line 336 | Yes | Finite Gibbs variational formula. |
| 7.5 | OnlineConvexOptimization §3.2 | Yes, line 336 | Yes | Entropy optimization in the tagged-sum estimate. |
| 9.1 | StandardDistributions §1.3 | Yes, line 504 | Yes | Geometric occupations on the convergent domain. |
| 9.2 | StandardDistributions §12.1 | Yes, line 8132 | Yes | Uniform sphere and Gaussian direction/radius. |
| 9.5 | StandardDistributions §§1.3, 10.4 | Yes, lines 504, 5776 | Yes | Geometric cumulants and chi moment calibration. |

The dependency check returned:

```text
candidate: ArithmeticTensorProductFormula is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against c63af7579f3d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED defect was reported. All 49 numbered units have Needs lines, and every layer has a dependency summary. No check output was treated as mathematical evidence without opening the cited material.

**Headlines, downstream use and Lean boundary.** The summary names five headline groups: the Gaussian formula for V₁ (§1.2); the tariff/local-price dictionaries (§§2.4–2.5); Bose hinge and homogeneous integrals with hinge uniqueness (§§9.5, 11.5); the weighted density bound (§12.1); and the two-wire estimate (§13.1). These are the statements promised by this part. The arithmetic and Euclidean product formulas are explicitly assigned to later parts and are not claimed here.

For the downstream-use check, three representative end statements were taken from that summary and its named consumers. Their clauses have the following providers:

Downstream use: tariff/local-price dictionary, 6 clauses: field, absolute value and positive scale → §2.1 and Mathlib `AbsoluteValue`; layouts and grouped tensors → §2.2 and SpectralPointsOfPlacedTensors §1.3; arbitrary sites and width → §2.3 and ArithmeticTensorPrices §8.4; nonarchimedean restriction and scalar law → §2.4 and ArithmeticTensorPrices §§8.3–8.5, 9.2; archimedean λ/2 correction and ℓ² operator law → §2.5; conversion in both directions and nats/bits units → §§2.4–2.5 and Conventions.

Downstream use: Bose integrals and determination from hinges, 7 clauses: Site and Gaussian normalization → Conventions and §1.1; β_q, allowed occupations and Z_q → §9.1; positive density and integrability domain → §9.3; slicing and scalar calibration → §9.4; hinge formula and partition values on their stated domains → §9.5(f),(g), with R01 correcting the plan; homogeneous PL functions and invariant integration → §§9.1, 9.2, 9.5(h); uniqueness for s-finite Borel measures on a separable Hilbert space, no atom at zero and integrable common positive-threshold hinges → §11.5 and the finite weighted characteristic-function route.

Downstream use: two-wire estimate, 8 clauses: finite nonempty row type, field and nonarchimedean tariff → §§2.1, 5.1 and §13.1's quantifiers; all Gaussian-width prices → §§1.1–1.4, 2.3; tagged switch matrix and scores → §§5.2, 13.1; volume per row and its limit → §§5.3, 7.1; occupation packets and matching tags → §§10.4, 11.6–11.7 and the repaired §13.1 route; Gaussian call with L = ln\|R\|, r > 0 and s arbitrary → §13.1 and the pinned Gaussian carriers; uniform density error → §12.1; absolute constant independent of all those parameters → §13.1's explicit C and OAI26lib `Wire/Conclusion.wireAPI`.

This is a design, with no `Suggested.lean` submitted. Consequently no assertion is made that a signature file elaborates, that all headline signatures have been supplied, or that a one-tactic or `#check @name` probe passed. Those package checks have no file to run on here. The planned simple analytic definitions use native pinned carriers; the price, view, generator and volume interfaces needed for the two-wire statement are specified in the design. The package stage must implement the allowed definitions and assess statability against the actual resulting signature file. No sorry'd data, Lean option override, substitute headline, imported roadmap module or duplicate Lean declaration was observed in the submitted design files. Plan declaration names are proposed names, not claims that a Lean file has already been checked.

**Principles, wording and organization.** The scope remains general in the field and the explicitly stated tariff/width hypotheses; no prime restriction or computational procedure replaces a theorem. The numerical examples are small controls, not implementation targets. Mathematical dependencies account for the major order: width and tariff definitions precede scored prices; scored-price rules precede volume/comparison/fees; kernels precede masks and packet extraction; the two-wire theorem consumes the density estimate and packet rules. The manuscript puts masks in §3.5 before scored tensor prices in §3.10; this roadmap's order is determined by its own constructions. The source-library APIs were compared with the section scopes and imports as well. This is not a one-to-one adoption of an unforced source chapter sequence.

Source independence: 20 passages compared with 2 sources, comprising the 15 seeded sections and §§1.1, 2.1, 5.4, 9.4 and 13.1; no copied expressive passage or reused table, figure or dataset found. Largest share OAI26lib: substantive locators in 48 of 49 numbered sections, or 48 of 66 section/source citations when each source is counted once per section; §4.6 explicitly records the absence of a library counterpart. OAI26RHE's contents and OAI26lib's module arrangement were compared: the roadmap's organization follows its mathematical dependencies.

Research link: OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, Bose integrals and the switch estimate in the tensor geometry behind arithmetic and Euclidean product formulas. This connection rests on the manuscript and source declarations, not on a claim of refereed publication.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI tensor-geometry development carrying these objects and headlines, meeting publication, personal-mathematics and fit tests. The subject is mathematics: tensor inequalities, convex geometry and measure theory. Its bottom interfaces are the pinned Gaussian, sphere, intrinsic-volume and measure APIs; the analytic extensions state their own routes.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). There is no submitted `Suggested.lean`; no padding, binder-retention or headline-signature probe was run, and no warning-only build result is claimed.
- The external OpenAI formal development was read as source text, not built or audited transitively for axioms or sorry dependencies. Its stated interfaces and the proof passages named above were checked; this is not a certification of the entire development.
- The randomized maxima quoted in the README's §12.1 Check have no supplied random seed or sample, so those particular maxima cannot be reproduced. The deterministic bound, its proof inequalities and explicit positive/negative controls were checked independently.
- No requested source text or table of contents was inaccessible. No automatic check was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "5153b05cc0358fca5b061e69f3640282be254093", "job": "REV-DESIGN-ArithmeticTensorProductFormula~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
