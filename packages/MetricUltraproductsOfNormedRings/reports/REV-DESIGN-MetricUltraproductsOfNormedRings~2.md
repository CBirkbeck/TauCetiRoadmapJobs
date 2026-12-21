<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41186#issuecomment-7911096883 -->
Review (codex) of 8ec3c7d

Verdict: accepted

**Source independence:** 20 unit passages compared with 7 source works, no copied expression or reused source material found; largest share HEI80, 13 of 38 locator occurrences in the mathematical layers (the plan ties HEI80 and OAI26lib at 9 of 33 primary locators). Contents compared with HEI80: independent, with the shared foundational order forced by the stated dependencies.

**Research link:** Heinrich (1980) connects ultraproducts to local Banach-space and operator theory; Farah–Hart–Sherman (2010/2014) use metric ultraproducts and saturation in operator-algebra model theory; Hils–Ludwig (2022, v2 2025) use the valued-field comparison in an approximate AKE principle. These links come from the source texts read.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI profile, spherical-completeness and p-basis constructions. The field is analysis and valued-field/model theory; Heinrich, J. reine angew. Math. 313 (1980), and Farah–Hart–Sherman, Israel J. Math. 201 (2014), establish the surrounding published theory. Native quotients, filters and spherical completeness provide the lowest rung.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The seven previous findings and the previous small correction are repaired in the README and plan. Rechecking the repairs, the fifteen sampled targets, the mathematical interfaces and the current suppliers found no new blocking defect. There are no small corrections or format notes. This is a design review; Lean elaboration is not available in this lane.

Line numbers below refer to `packages/MetricUltraproductsOfNormedRings/design/README.md` unless another repository-relative file is named. The 33 matching targets in `packages/MetricUltraproductsOfNormedRings/design/plan.json` and all seven entries of `packages/MetricUltraproductsOfNormedRings/sources.toml` were read. No design file or source entry was changed.

## Previous findings

Each repaired passage was checked against its matching plan entry, rather than relying on the repair report's assertion that it was applied. None was marked not actionable.

| Previous remark | Repaired passage | Status and verification |
| --- | --- | --- |
| F01: inverse representatives | §3.4, lines 560–562: “For `[x] ≠ 0` the family `(x_i^(−1))` is bounded on a member of `U`”; “the inverse of `0` is `0`.” | **Repaired.** For `x_i=1/(i+1)`, the class and its inverse are zero, while the coordinate inverses are unbounded. The formula is now inapplicable to precisely this case. OAI26lib, `Ultraproduct/Basic.lean`, `Represents.inv`, extraction lines 421–424, requires the same nonzero hypothesis. |
| F02: unchanged strict modulus | §1.5, lines 227–232: “if `δ` is the family's modulus for `R` and `ε/2`, then `‖t(ξ) − t(ξ′)‖ ≤ ε/2 < ε`”. | **Repaired.** Representatives in the open R-ball have coordinate distance below δ eventually. The limsup is at most ε/2, which suffices. The clipped-function counterexample is retained at lines 247–252. |
| F03: signed additive bounds | §2.3, lines 356–360: “for real constants `C_i ≥ 0`”; its biadditive clause, lines 366–367: “one `C ≥ 0`”. | **Repaired, including the second occurrence.** Zero maps with negative candidate bounds no longer meet the hypotheses. This matches `NormedAddGroupHom.opNorm_le_bound`, `Mathlib/Analysis/Normed/Group/Hom.lean:259`. |
| F04: zero operator norm | §2.3, lines 373–377: “If `L = 0`, `‖T‖ ≥ 0` is the claim. If `L > 0`, let `0 < ε < L/2`”. | **Repaired.** The zero-space case asks only for 0 ≥ 0. In the other case the strict approximation to the operator norm forces a vector of nonzero seminorm, as required by `rescale_to_shell_semi_normed`, `Mathlib/Analysis/Normed/Module/Seminorm/Norm.lean:82`. |
| F05: operators over trivially normed scalars | §4.1, lines 693–699: “`k`-linear operators … with `‖φ_s(x)‖ ≤ ‖x‖` for every `x ∈ A`”; the operator-norm equivalence is restricted to nontrivially normed k. | **Repaired.** The identity on trivially normed 𝔽₂ is allowed, and the continuous map taking `t^n` to `t^(n²)` is excluded. §4.2, lines 725–726, now uses §2.3 with `C_i=1`. The relevant pinned binders and constructors were opened. |
| F06: the exponent argument at ρ=1 | §6.2(d), lines 970–974: “if `ρ = 1`, every nonzero element … has norm `1`”; “If `ρ ≠ 1`, a limit `r > 0` … forces … finitely many values”. | **Repaired.** Unbounded exponents `n_i=i` now occur only in the separately treated constant-value case. For ρ≠1 a compact interval about a positive limit bounds the integer exponents. |
| F07: infinite distortion bound | §6.5(c), lines 1058–1060: “distortion at most one real number `a`”. | **Repaired.** The invariant may still be infinite, but the transfer hypothesis supplies a finite bound. The incomplete-field example remains a negative control at lines 1088–1092. The perfect-field case has distortion 1 and one monomial, so the repair does not exclude it. |
| C01: planned consumers | Lines 1110–1111: “The intended consumers are three planned parts of ResolutionInPositiveCharacteristic”. | **Repaired.** The subsequent descriptions give intended interfaces without asserting that these parts already have available roadmap heads. |

The repaired patterns were sought throughout the design. Inversion in §2.6 assumes bounded inverses, and §3.6 concerns algebraic inversion rather than a class of an unbounded metric representative. Sections 3.2 and 5.3 promise continuity or well-definedness without the former strict-modulus assertion. Layer 4 consistently uses pointwise contractions. The remaining signed constants cause no defect: a negative Lipschitz constant forces the relevant balls to have diameter zero, and a nonpositive multiplication bound in the unital-ring clause of §2.1 forces every element to have seminorm zero. No unrestricted infinite coefficient bound remains in §6.5.

## Verified sound

The full six-layer README and all 33 plan targets were reread, including hypotheses, routes, dependencies and 73 plan tests. All seven repairs, the newly added biadditive restriction and all fifteen seeded targets received a fresh adversarial check. For unchanged targets, the previous review's computed rows were also consulted; no uncomputed assertion of soundness was used to excuse a sampled or repaired target. There are no maintainer notes to adjudicate and no supplier additions.

The construction is a general library over proper filters and seminormed groups, with noncommutative rings allowed. Ultrafilterness, completeness, separation and nontrivial scalar norms enter where the assertions need them. No restricted-prime route, computational algorithm, gap contract, copied table, machine path, sorry-bodied data or `set_option` occurs in the design. The index choices in the existence proofs are mathematical diagonal arguments. All 33 numbered units have Needs lines; the layer dependency summaries agree with them.

### Adversarial computations

Here F is the cofinite filter on ℕ and U is a nonprincipal ultrafilter on ℕ unless specified. Each row gives actual values or inequalities; passing these instances is not offered as a proof of the general assertion. The routes were checked separately.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions; §§1.1–1.2, limsup and quotient norm | Alternating 1,0; `x=(2,1,1,…)`; seminorm `|(a,b)|=|a|` | Alternation: limsup 1, liminf 0. For x: sup 2, quotient norm 1, infimum attained by `(1,1,…)`. A vector `(0,b)` has quotient norm 0 and class 0. | Correct normalisation and separation | None |
| §1.3, representatives and filter direction | x above and `x′=(1,1,…)`; map from top to F | Sup difference 1; quotient difference 0. The map sends a class of top norm 2 to F-norm 1. | Correct contraction and direction; modifying finitely many coordinates preserves the class | None |
| §1.4, completeness | ℝ factors; principal ℚ; controlled increments | Sum of tails `Σ_(k≥n)2^(−k)=2^(1−n)`. Rational truncations have limit √2 in ℝ and no limit in principal ℚ. | Correct sufficient hypothesis and tail bound | None |
| §1.5, finite products | Alternating `(1,0),(0,1)`; zero variables | Limsup of coordinate maximum is 1, equal to max(1,1). Empty product norm is 0 on both sides. | Correct max-norm identification | None |
| §1.5, revised modulus | `t_i=(1−1/(i+2))min(max(x,0),1)`, inputs 0,1 | Coordinate image distance tends to 1 from below. Induced distance is 1 at input distance 1<2, refuting the old ε=1, δ=2 promise. A modulus for ε/2 instead gives image distance ≤ε/2<ε. | Repair excludes the old failure | None |
| §1.5, preservation of representatives | `t_i(x)=(i+1)x`; `x_i=1/(i+1)` | Input class norm 0; output class norm 1. For constants `t_i=i`, output sup is infinite. | Both uniformity requirements have effective negative controls | None |
| §1.6, special filters | `(3,4)` on `{0,1}`; null sequence on ℕ | Top norm 4; pure-0 norm 3; `1/(n+1)` has top norm 1 and F-norm 0. | Correct; a general principal filter need not give one factor | None |
| §2.1, unit bound | Rescaled norms `(n+1)|·|`, `x_n=1/(n+1)` | Class norm 1; coordinate norm of `x_n²` is `1/(n+1)→0`. More generally bounded products have norm tending to 0. | Nonzero quotient with zero multiplication has no unit | None |
| §2.2, modules and algebras | Disjoint alternating indicators x,y over ℝ | `‖ax+by‖=max(|a|,|b|)`; `‖2x‖=2=2‖x‖`. | Correct scalar norm and independence | None |
| §2.3, additive bounds | Zero groups, zero maps | For old `C_i=−1`, hypothesis 0≤0 but conclusion 0≤−1. For allowed `C_i=0`, conclusion 0≤0. | Nonnegative-bound repair works | None |
| §2.3, biadditive bound | Alternating ℝ and zero-seminorm ℝ in opposite domain factors, zero B | Old C=−1: coordinate bound 0≤0, but quotient bound 0≤−1 since both chosen quotient inputs have norm 1. Allowed C=0 gives 0≤0. | The additional repair is necessary and correct | None |
| §2.3, operator equality and route | Multiplication by alternating 2,1 on ℝ; zero domains | Induced norm 2=limsup(2,1). With L=2, ε=1/2 and x_i=1/2 on even indices, input norm 1/2, output norm 1, lower bound `(L−2ε)/2=1/2`. Zero domains give L=0 and 0≥0. | Equality and the revised shell route pass | None |
| §2.3, additive-only control | ℤ with norms `(n+1)|m|`, identity maps | Factor map norm 1; all bounded families are eventually zero, hence quotient map norm 0. | Equality correctly requires scalar rescaling | None |
| §2.4, diagonal and homomorphisms | Alternating ±1 versus constant a; multiplication of constants 2,3 | Distance `max(|1−a|,|−1−a|)=1+|a|`; diagonal product is Δ6 on both sides. Norm-zero directions map to zero distance. | Correct isometry; no injectivity assertion for unseparated factors | None |
| §2.5, filter-stable laws | Alternating disjoint idempotents x,y | `‖x^n‖=1=‖x‖^n`; `‖xy‖=0` while norm product is 1; parallelogram sides 2 and 4; `‖x*x‖=1=‖x‖²`. | Exactly the stated distinction between filters and ultrafilters | None |
| §2.6, units | Constant 2; polynomial `1−t/2`; `(2,1)∈ℤ×ℝ` | First inverse norm 1/2. Polynomial residual norm `2^(−n)→0`, inverse partial-sum norms `<2`, but factor polynomial not a unit. `(2,1)(1,1)−1` has seminorm 0 although `(2,1)` is not a unit. | Both converse hypotheses have valid negative controls | None |
| §3.1, ultralimits | Alternating ±1, U containing evens or odds | Limit 1 or −1; squared limit and limit of squares both 1; norm limit 1. | Additivity, multiplication and norm normalisation agree | None |
| §3.2, closed conditions | Rational approximations to √2 | Each `|q_i−√2|>0`, limit 0; ≥0 survives while >0 fails. | Correct closed/strict distinction | None |
| §3.3, inner products | Constants 1,i in ℂ; orthonormal sequence in H | `⟨1,i⟩=i`; norm of `[e_i]` is 1; `⟨[e_i],Δh⟩=0`; squared distance is `1+‖h‖²`. | Correct inner-product convention and proper enlargement | None |
| §3.4, inverse and characteristic | `x_i=1/(i+1)`; constant 2; ℚ with `|·|_p^(i+1)` for p=2,3 | First class and inverse 0, coordinate inverse unbounded; constant inverse 1/2 and product 1. Norm of p tends to 0; norms of 1,…,p−1 are 1. | Revised inverse formula works; characteristic-p conclusion holds | None |
| §§3.5–3.7, comparison controls | Pure 3; family i; hyperreal i; rational approximants | Pure-3 class norm 3, attained there. Hyperreal i is not finite, 1/i is infinitesimal with residue 0. Rational approximants of r give quotient distance 0 from r. | Countable completeness and finite-part distinctions retained | None |
| §4.1, words and operators | Zero algebra; rescaled real norm `2|·|`; trivial 𝔽₂ scalars | Zero profile 0. Dropping the unit bound gives word-1 norm 2>b(1)=1. Identity has ratio 1; `t^n↦t^(n²)` has ratios 4 at n=2 and 64 at n=3. | Pointwise contraction defines the intended structure at the pin | None |
| §4.2, profiles | Alternating generator ±1; operators `φ_i(x)=(−1)^i x` | Word `a+1` has F-profile 2 but odd-U-profile 0. Induced operator satisfies `‖φξ‖=‖ξ‖`, hence its contraction bound. | Correct limsup/limit distinction and repaired interface | None |
| §4.3, compactness | Empty class; structures with `‖a‖<1`, `a_n=1−1/(n+1)` | Empty profile set has no limit points. Word-a coordinates tend to 1, outside the strict class, whereas all closed intervals `[0,b(w)]` contain the coordinate limits. | Closure hypothesis is substantive; arbitrary classes are not asserted compact | None |
| §4.4, class closure | Alternating `(a₁,a₂)=(1,0),(0,1)` | F-profile of `(a₁,a₂,a₁a₂)` is `(1,1,0)`, so multiplicativity would read 1=0. U-profile is `(1,0,0)` or `(0,1,0)`. | Correct ultrafilter restriction | None |
| §§5.1–5.3, diagonal choice and saturation | `P_m(i)={k≥m}`; rational dense subgroups; finite approximations to √2 | Choice x_i=i satisfies m on `{i≥m}`. Rational approximation error `<1/(i+1)` has quotient norm 0. Truncations solve finite constraints within C=2; full solution norm √2≤2 exists in the nonprincipal ultrapower but not in principal ℚ. | Correct filter generality, boundedness and negative control | None |
| §5.4, centre-nested condition | ℝ balls with centres 0,1 and radii 1; rational binary truncations | Centre distance 1≤1; intersection `[0,1]`, but `[0,2]` is not contained in `[−1,1]`. Rational radii tend to 0 and the real intersection is `{√2}`, hence the rational intersection is empty. | Distinct notions are not conflated | None |
| §5.4, ultrametric minimum-radius argument | Constant minimum s after N; successively smaller radii | `d(c_N,c_m)≤s≤r_m` for m≥N; earlier distances ≤r_m. At a drop index n_k, both terms in the ultrametric maximum are ≤s_n. | Both cases of the equivalence have the claimed bounds | None |
| §5.5, spherical completeness | Cofinite rational factors; pure rational factor; ℚ_p | `[q_i]` satisfies every truncation-ball distance ≤2^(−m); pure ℚ has empty intersection. In ℚ_p, a chain with radii tending to 0 has intersection containing its Cauchy limit. | Countably incomplete and complete-factor routes cover their stated cases | None |
| §6.1, algebraic closedness | Complex factors, `P=X²+1`; degree zero | Root i has norm 1<2, and P(i)=0. Constant monic 1 has no root and is outside d≥1. | Positive degree and bounded roots are handled | None |
| §6.2, fixed value group | ρ=1, n_i=i; ρ=1/p; dense p^ℚ under pure U | `1^i=1` although exponents are unbounded. For ρ≠1 and limit r>0, exponents lie in the bounded interval determined by r/2 and 2r. `p^√2∉p^ℚ` although its distance from that group is 0. | Revised case split and countable-incompleteness requirement work | None |
| §6.3, large valued extensions | ℂ_p; algebraic closure of 𝔽_p with trivial norm | Pure ℂ_p has values p^ℚ, omitting `p^√2`; countably incomplete ultrapower attains `p^√2` by a sequence of values converging to it. Trivial norm gives only {1}. | Both special hypotheses are needed; embedding route supplies them | None |
| §6.4, specialisation | ℚ→ℚ^U≅ℝ, ξ=√2, P=X²−2; n=m=0 | Target norm 0; every rational evaluation has positive norm but approximating norms tend to 0. Empty tuples and empty lists impose zero constraints and have witnesses. | Approximation, rather than exact attainment, is the right assertion | None |
| §6.5, finite distortion and transfer | 𝔽_p((t)), p=2,3, basis t; perfect field; incomplete 𝔽_p(t,s) | Distortion 1 because terms have distinct valuation classes modulo p. With C=2, `‖c_e‖^p≤2^(p−1)‖y‖`. Empty basis has one monomial 1 and distortion 1. Infinite-distortion example gives relation `s−Σ_(e<p)μ_e^p t^e=0` with coefficient 1 at s after ultrapower. | Finite real bound excludes the bad transfer, including the repaired counterexample | None |

### Sources and sampled locators

No author-flagged unverified locator occurs in the reviewed files. All seven source works, and the additional OAI26lib files already named in the manifest, were available as cached texts. Printed-page numbering, rather than extraction-page numbering, was used. The following table covers every seeded target. References restricted in the design to a source's original setting are not read as claims that the source proves the generalisation.

| Target | Text opened at its locator | Support and generality checked |
| --- | --- | --- |
| 1.3 | GLG22 §2.1, printed p. 2, extraction lines 69–107 | Bounded pointed metric families and zero-distance quotient. Proper-filter and near-representative statements follow from §§1.1–1.2; the source itself fixes a nonprincipal ultrafilter. |
| 1.5 | HEI80 Definition 2.2 and norm formula, printed p. 75, lines 164–181 | Uniformly bounded linear operators on Banach spaces. The design labels the nonlinear case as its extension and gives the now-correct modulus argument. |
| 1.6 | HEI80 printed p. 75, lines 158–162 | Principal ultrafilter gives the selected Banach factor. The design's separation quotient is necessary for seminormed factors; arbitrary principal filters are treated separately. |
| 2.2 | DAW07 §1.1, printed pp. 2–3, lines 74–105; HEI80 Proposition 3.1(i), p. 76, lines 188–202; MIH26 Proposition 2.7(1), p. 10, lines 317–333 | Coordinate algebra operations and the null subspace in the source settings. The dependent module action and arbitrary-filter estimate are supplied by §§1.5 and 2.1; no source is claimed to supply that full generality. |
| 2.3 | HEI80 Definition 2.2 and operator norm formula, p. 75, lines 164–181; DAW07 §1.1, p. 2, lines 88–92 | Equality of operator norms in the Banach ultraproduct setting. The limsup version has a valid independent rescaling route, with the zero case and sign requirements repaired. |
| 2.4 | GLG22 Fact 2.1(d), printed p. 3, lines 118–119 and 139–142 | Diagonal isometry, linear in normed spaces. The ring homomorphism and filter forms are derived coordinatewise. |
| 3.1 | HEI80 Proposition 1.5, p. 74, lines 124–128, and norm formula, p. 75, lines 152–158; MIH26 Proposition 2.7(2), p. 10 | Compact Hausdorff targets have unique ultralimits; bounded real families lie in a compact interval. Norm limits match the quotient norm. |
| 3.3 | FHS10 Proposition 4.3, printed pp. 9–10, lines 398–405; pinned `InnerProductSpace.ofNorm` | Formula evaluation passes to an ultralimit. The plan applies this to the parallelogram law; §3.3 gives the direct polarisation route at arbitrary index sets. The page-9 locator is the proposition's starting page. |
| 4.1 | OAI26lib `RankCircuits/Virtual/Profiles.lean`, `Bundle.room`, `component_eval`, lines 119–130 and 149–157 | The source uses its more specialised nonarchimedean, power-multiplicative models and contraction operators. The design defines its own general words and bounds explicitly, so no additional source-model axioms are silently assumed. |
| 4.2 | Same file, `realize_filter`, lines 171–181 | Source profile realisation uses eventual norm bounds. The design proves its general quotient version from the induced operations and the limsup norm. |
| 4.3 | Same file, theorem `compact`, lines 201–218 | Ultrafiltration of realised profiles and coordinate convergence. The design's criterion for an arbitrary class closed under ultraproducts up to profile has the same justified compactness mechanism, with its own stated universe convention. |
| 5.4 | OAI26lib `Analysis/Nonarchimedean/SphericalCompleteness.lean`, class `SphericallyComplete`, lines 27–33, and `exists_dist_le`, lines 50–75; pinned Tau Ceti class and comparisons | The source class uses centre-nested sequences with strictly decreasing radii. The design distinguishes that predicate from Tau Ceti's decreasing-ball class, proves the comparisons, and assumes ultrametricity for equivalence. |
| 5.5 | GLG22 Fact 2.1(b), printed p. 3, lines 113–138 | Source states completeness under countable incompleteness, not the stronger spherical assertion. The design derives that assertion from §§5.3–5.4, and proves the countably complete-ultrafilter alternative through norm attainment. Source proof issues are recorded below. |
| 6.3 | HL22 Lemma 3.7(2), printed pp. 12–13, lines 570–589 | Countable incompleteness and dense nontrivial value groups give all positive real values. The plan explicitly says that algebraic closedness, spherical completeness and the embedding are derived here; the spectral-norm prerequisites are met after the first ultrapower. |
| 6.4 | FHS10 Proposition 4.3(2)–(3), printed pp. 9–10, lines 398–405 | Formula evaluation and the diagonal support the quantifier-free interpretation. The design's finite polynomial approximation follows directly from simultaneous U-large approximation sets, without assuming the full continuous-logic interface. |

Five further unit passages compared with their sources were §§1.1, 1.2, 2.1, 3.4 and 6.5. In particular OAI26lib `Ultraproduct/AlgebraicClosure.lean`, `exists_root_boundedSubring` and `isAlgClosed`, lines 34–70, carries the bounded-root argument; `Saturation/PBasis.lean`, lines 37–39 and 61–91, uses real coefficient bounds and proves the complete-field finite-p-basis ultrapower statement. The finite-family extension in §6.5 is justified by its displayed coefficient estimates. No missing reference request is needed.

### Pinned library and duplication audit

The pins read were Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Declaration searches were followed by reading the relevant definitions and signatures; namespace collisions in search results were not treated as resolutions. In particular the quotient lemmas are the generated additive versions, not similarly named lemmas about continuous functions.

| Object or interface | Pinned declaration and file | What was verified |
| --- | --- | --- |
| Seminormed carrier | `SeminormedAddCommGroup`, `Mathlib/Analysis/Normed/Group/Defs.lean:260` | Extends a pseudometric space; does not assert separation. |
| Quotient norm | `QuotientAddGroup.norm_lt_iff`, `norm_mk`, `norm_mk_eq_zero`, `Mathlib/Analysis/Normed/Group/Quotient.lean:149`, 167, 190 | Representative infimum, approximate lifts and separation by a closed subgroup. |
| Existing bounded product | `lp`, `Mathlib/Analysis/Normed/Lp/lpSpace.lean:378` | Requires normed additive commutative factors. It is the comparison object, not the general seminormed-family construction. |
| Limsup arithmetic | `limsup_add_le`, `limsup_mul_le`, `Mathlib/Topology/Algebra/Order/LiminfLimsup.lean:59`, 122 | Boundedness and nonnegativity conditions are satisfied for norm families and the repaired bounds. |
| Limsup order | `Filter.limsup_const`, `le_limsup_of_frequently_le`, generated `eventually_lt_of_limsup_lt`, `limsup_max`, `Mathlib/Order/LiminfLimsup.lean:226`, 254, 618, 907 | Proper filters for constants; eventual upper bounds and frequent lower bounds have the stated directions. |
| Compactness and ultralimits | `IsCompact.of_isClosed_subset`, `IsCompact.ultrafilter_le_nhds`, `isCompact_univ_pi`, `Mathlib/Topology/Compactness/Compact.lean:105`, 144, 1174; `isClosed_iff_ultrafilter`, `Mathlib/Topology/Ultrafilter.lean:49` | Closed subsets of the profile product are compact; convergent ultrafilters test closedness. |
| Bounded additive maps | `NormedAddGroupHom`, `opNorm_le_bound`, `Mathlib/Analysis/Normed/Group/Hom.lean:39`, 259 | Bounded maps on seminormed groups; nonnegative norm bound. |
| General linear contraction | `LinearMap.mkContinuous`, `Mathlib/Analysis/Normed/Operator/ContinuousLinearMap.lean:56` | Scalar ring binders at lines 47–50 impose no nontrivial norm. |
| Operator norm | `ContinuousLinearMap.opNorm`, `hasOpNorm`, `opNorm_le_bound`, `le_opNorm`, `Mathlib/Analysis/Normed/Operator/Basic.lean:170`, 173, 196, 234 | Nontrivially normed field binders at line 51; the repaired Layer 4 uses them only for its conditional comparison. |
| Rescaling | `rescale_to_shell_semi_normed`, `Mathlib/Analysis/Normed/Module/Seminorm/Norm.lean:82` | Nonzero vector seminorm, positive radius and scalar norm >1. |
| Completeness criterion | `Metric.complete_of_convergent_controlled_sequences`, `Mathlib/Topology/MetricSpace/Cauchy.lean:44` | Tail-pair estimates suffice. The design's geometric adjacent estimates imply these. |
| Normed scalars and algebras | `NormedSpace`, `NormedAlgebra`, `Mathlib/Analysis/Normed/Module/Basic.lean:37`, 271 | Seminormed groups/rings are allowed; scalar multiplication is contractive. |
| Geometric inverse | `Units.oneSub`, `tsum_geometric_le_of_norm_lt_one`, `Mathlib/Analysis/SpecificLimits/Normed.lean:472`, 430; `NormedRing.inverse_one_sub`, `Mathlib/Analysis/Normed/Ring/Units.lean:97` | Complete normed rings; no commutativity requirement; inverse estimate includes `‖1‖−1`. |
| Inner product | `InnerProductSpace.ofNorm`, `Mathlib/Analysis/InnerProductSpace/OfNorm.lean:206` | Parallelogram identity gives the compatible inner product. |
| Algebraic ultraproduct | `Filter.Germ`, `Filter.Product`, `Mathlib/Order/Filter/Germ/Basic.lean:77`, 91; `Mathlib/Order/Filter/FilterProduct.lean` | Eventual-equality quotient. The ring/division-ring structure displayed for the constant germ is not a metric reduced-product implementation. |
| Root bound | `Polynomial.IsRoot.norm_lt_cauchyBound`, `Mathlib/Analysis/Polynomial/CauchyBound.lean:78` | Requires nonzero polynomial; a monic polynomial of positive degree qualifies. |
| Norm extension | `spectralNorm_extends`, `isNonarchimedean_spectralNorm`, `spectralNorm.normedField`, `Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean:567`, 639, 749 | Algebraic extension of a complete nontrivially normed ultrametric field; §6.3 supplies this intermediate field. |
| Spherical completeness | `TauCeti.SphericallyCompleteSpace`, `of_properSpace`, `completeSpace`, `TauCeti/Topology/MetricSpace/SphericallyComplete.lean:70`, 76, 210 | Sequential decreasing closed balls, nonnegative radii; no ultrametricity in the definition. |
| Spherical comparisons | `Isometry.sphericallyCompleteSpace_iff`, `TauCeti.SphericallyCompleteSpace.nonempty_iInter_closedBall_of_dist_le_max`, same file:190, 328 | Surjectivity for the isometry; ultrametricity and a nonempty index type for the second theorem. The chain and pairwise-intersection results at 286 and 305 are cited rather than rebuilt. |
| Algebraic p-basis | `TauCeti.IsPBasis`, `isPBasis_iff_fintype`, `IsPBasis.finite_iff_finiteDimensional`, `TauCeti/FieldTheory/Frobenius/PBasis.lean:97`, 195, 385 | Prime characteristic, independent p-monomials and spanning over the Frobenius image. No metric distortion or ultrapower transfer is supplied by these declarations. |

Object searches in the pinned libraries, main roadmaps, board package index and open roadmap heads found no implementation or second plan of the proposed general proper-filter seminormed reduced product. The available package index lists no additional package head. The existing p-basis carrier is an input to the eventual Lean acceptance file, not a new construction of this design. No second copy on main, dropped cited section, conflicting head changing this roadmap, or supplier addition was found.

The nearby specialised objects have explicit owners: C*-bounded products and quotients in `TauCetiRoadmap/CStarAlgebras/README.md:1065` (§5.4); sequence algebras and projection/unitary lifting in `TauCetiRoadmap/CStarClassification/README.md:714` (§5.1); the Hilbert-space sequence construction inside `TauCetiRoadmap/VonNeumannAlgebras/README.md:5073` (§13.2), with the formulas also stated at #5447, `TauCetiRoadmap/SchattenClassesAndSchurMultipliers/README.md:1242` (§6.4). The design's §3.3 extends to arbitrary index sets and possibly incomplete factors. Tracial ultrapowers remain in VonNeumannAlgebras Layer 12 and FactorRigidity; the strong-* multiplier quotient remains in `TauCetiRoadmap/CategoricalOperatorAlgebras/README.md:1798`. The valuation-domain ultraproduct in `TauCetiRoadmap/ArcTopologyAndDescent/README.md:471` (§3.6) is algebraic, not the bounded/null quotient.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII (#7002), LengthSpacesAndPointedLimitsDictionary (#6314), MeasurableCardinalsAndUltrapowers (main and #7280), ContinuousRankLatticesAndFiltrations (#6941), RealisationOfMatrixRankFunctionals (#7014), PadicFunctionalAnalysis (main), and SaturationAndQuantifierElimination (main). Pointed ultralimits consumed here belong to LengthSpacesAndPointedLimitsDictionary §1.7; measurable-cardinal theory to MeasurableCardinalsAndUltrapowers; first-order saturation to SaturationAndQuantifierElimination §0.4. Rank-lattice and measured-system ultraproducts belong to ContinuousRankLatticesAndFiltrations §§11.4–11.5; its Part II also states the rescaled metric construction and its Hadamard/cone applications. RealisationOfMatrixRankFunctionals owns module-system realisation and PadicFunctionalAnalysis Banach–Tate analysis and bases. The general proper-filter quotient, its algebraic structures, norm-profile criterion and finite p-basis distortion transfer are owned here; the design consumes the pointed-space comparison instead of claiming a second general pointed ultralimit.

### Supplier-order audit

Every Needs line, dependency summary and supplier contract was read. The three actual roadmap suppliers resolve at main or, for the new pointed-space supplier, its open head. The table includes repeated citations outside the changed units so that the audit does not rely on their resolution in the earlier review.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Overview and Conventions | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes, #6314 at 53b7c0e | Yes | Arbitrary pointed pseudometric families; principal ultrafilters and countable-incompleteness characterisation included. |
| Conventions | DerivedDeRhamCohomology §0.23 | Yes, main, README:296 | Yes | p-monomials over the Frobenius-image subfield. |
| 3.7 statement and Needs | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes, same head | Yes | Distance formula, bounded representatives and constant proper spaces, including the converse for countably incomplete ultrafilters. |
| Layer 3 Dependencies | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes | Yes | Same comparison. |
| 5.5 route and Needs | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes | Yes | Countably complete/incomplete dichotomy. |
| Layer 5 Dependencies | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes | Yes | Same dichotomy. |
| 6.5 definition and Needs | DerivedDeRhamCohomology §0.23 | Yes, main, README:296 | Yes | Finite p-basis and finite-degree criterion; no metric theorem imported. |
| 6.5(a) and Needs | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | Yes, main, README:1461 | Yes | Algebraic p-basis with the valuation minimum-of-summands rule, equivalent to the norm maximum rule. |
| Layer 6 Dependencies | DerivedDeRhamCohomology §0.23 | Yes | Yes | Same algebraic prerequisite. |
| Layer 6 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | Yes | Yes | Same valuation-basis prerequisite. |
| Scope and supplier contract | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes | Yes | No change of hypotheses. |
| Scope and supplier contract | DerivedDeRhamCohomology §0.23 | Yes | Yes | Finiteness criterion is present. |
| Scope and supplier contract | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | Yes | Yes | Coefficients lie in K^p and the empty monomial is 1. |

The other cross-roadmap references are ownership boundaries, resolved by opening the passages: SaturationAndQuantifierElimination §0.4 at README:147; MeasurableCardinalsAndUltrapowers §1.1 at README:99; CStarAlgebras §5.4, CStarClassification §5.1, VonNeumannAlgebras §13.2 and Layer 12, ArcTopologyAndDescent §3.6 as above; ContinuousRankLatticesAndFiltrations §§11.4–11.5 at #6941, README:1010 and 1032; Part II §6.2 at #7002, README:641. None creates an upward prerequisite.

Dependency-check output:

```text
candidate: MetricUltraproductsOfNormedRings is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 230 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Headlines, acceptance-file form and downstream use

The overview states four headline families: quotient norm and completeness; filter-stable algebraic structures, operator norms and units; ultrafilter transfer including fields, inner products and algebraic closedness; countable saturation, spherical completeness and large algebraically closed valued extensions. Sections 6.4–6.5 add the specialisation and p-basis interfaces named by the intended consumers.

There is no `Suggested.lean` or package metadata file at this design stage. Consequently there are no sorried theorems to probe, admitted data, imports, `set_option` commands, section binders or `#check @name` results to compare. Padding and missing-headline checks on an acceptance file do not apply to these design-only deliverables. The plan's proposed names are specifications, not claims that a Lean declaration already exists. At the package stage, the standalone field-embedding assertion of §6.3(b) can be stated on existing carriers; assertions using the new reduced-product construction require that construction or the specified not-statable explanation. The native p-basis predicate is already available.

Downstream use: reduced products with their norm and completeness, 6 clauses: proper filter and seminormed factors → Conventions; bounded carrier → §1.1; null quotient → §1.2; quotient/limsup norm equality → §1.2 and native quotient norm; complete-most factors → §1.4; arbitrary factors under countable incompleteness → §§5.1, 5.3, 5.5.

Downstream use: isometric embedding of every nontrivially valued field into a spherically complete algebraically closed valued field with all positive real values, 7 clauses: rank-one ultrametric field → Conventions; isometric diagonal → §2.4; complete nontrivial intermediate field → §§3.4 and 5.5; algebraic closure with extending norm → `AlgebraicClosure`, `spectralNorm.normedField`, `spectralNorm_extends`; algebraic closedness after the second ultrapower → §6.1; spherical completeness → §§5.4–5.5; every positive real value → §6.2(c), assembled in §6.3.

Downstream use: polynomial-norm specialisation and preservation of a finite p-basis in an ultrapower of a complete characteristic-p normed field, 7 clauses: algebraic p-basis → DerivedDeRhamCohomology §0.23 and `TauCeti.IsPBasis`; finite coefficient bounds → §6.5(b); bounded, nonvanishing constant generators → §2.4 and norm positivity; transfer with finite a → §6.5(c)–(d); polynomial norm evaluation → §6.4(a); simultaneous approximation at every positive tolerance → finite intersections of U-large sets in §6.4(a); passage of closed conditions → §6.4(b). Every clause has a provider; the former inverse and finite-bound defects no longer obstruct these uses.

### Source independence and scope

Twenty unit passages were compared with the cited texts: the fifteen sampled targets and the five further units listed above. The repairs were also compared with their source interfaces. No copied nonmathematical wording, substituted-word paraphrase, table, figure or borrowed list of exercises was found. The common formulas and short standard names are dictated by the mathematics. There is no Lean acceptance file to compare for copied formal declarations.

HEI80 has 13 of the 38 source-key occurrences inside the mathematical layers; including conventions and scope gives 15 of 46. The plan's 33 primary locators instead give HEI80 and OAI26lib nine each. HEI80's section headings were read as its contents: preliminaries; Banach ultraproducts; lattices and algebras; C(K); Orlicz spaces; finite representability; duals; operator ideals; local approximation; Lp subspaces. The design does not reproduce this arrangement or selection. Its normed quotient is needed by its algebraic operations; induced maps precede the transfer arguments; saturation needs representatives and diagonal choice; the final valued-field results need both transfer and spherical completeness. Profiles form a separate branch. These dependencies explain the common foundational order.

The field is analysis, valued-field theory and model theory. HEI80's scan identifies J. reine angew. Math. 313 (1980), and its introduction connects ultraproducts with local Banach-space and operator theory. FHS10's propositions supply the surrounding metric-model-theoretic transfer and saturation theory; the earlier review verified its Israel J. Math. 201 (2014) venue. The specialised OAI26lib profile, spherical-completeness and p-basis constructions are mathematical statements in the formal development covered by maintainers' decision 1. Native filters, quotient groups, normed structures and spherical completeness give the immediate library starting points. The subject does not require the project to adopt computing practice or an algorithmic goal.

Source independence: 20 unit passages compared with 7 source works, no copied expression or reused source material found; largest share HEI80, 13 of 38 locator occurrences in the mathematical layers (the plan ties HEI80 and OAI26lib at 9 of 33 primary locators). Contents compared with HEI80: independent, with the shared foundational order forced by the stated dependencies.

Research link: Heinrich (1980) connects ultraproducts to local Banach-space and operator theory; Farah–Hart–Sherman (2010/2014) use metric ultraproducts and saturation in operator-algebra model theory; Hils–Ludwig (2022, v2 2025) use the valued-field comparison in an approximate AKE principle. These links come from the source texts read.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI profile, spherical-completeness and p-basis constructions. The field is analysis and valued-field/model theory; Heinrich, J. reine angew. Math. 313 (1980), and Farah–Hart–Sherman, Israel J. Math. 201 (2014), establish the surrounding published theory. Native quotients, filters and spherical completeness provide the lowest rung.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate; no Lean command was run). No passing build, one-tactic proof or elaborated binder comparison is claimed. There is no `Suggested.lean` in the design.
- The three intended consumer parts have no available roadmap README in the supplied package index or named heads. Their future implementations cannot be checked; the downstream-use audit tests the explicit interfaces this design promises.
- The design author's identity was not supplied, so personal-authorship matching against source authors cannot be certified. The text attributes none of its statements to the design author.
- HEI80 and portions of MIH26 are OCR extractions. Numbered results and printed-page boundaries used above are readable; ambiguous glyphs were not used to certify additional source errata. HL22 was read in arXiv v2; its later journal metadata and a possible corrupted symbol in the proof of Theorem 3.6 were not certified.
- The citation resolver reported no missing roadmap citation, but explicitly did not check pinned Lean names in its configured environment. Library evidence in this report comes from the separately supplied pinned files, not that resolver result.
- The OAI26lib Apache-2.0 attribution in the manifest was not independently audited against the repository licence. No source code was copied into either deliverable.

Automatic checks set aside as false positives: none. Both requested gates passed.

## Source issues

- **Misprint** in GLG22 at §2.1, printed p. 2: the source says distances between arbitrary product families are uniformly bounded; it should be bounded families in ℓ∞, since x_i=i and y_i=0 violate that bound; affects a stated result.
- **Misprint** in GLG22 at the proof of Fact 2.1(a), printed p. 3: the source says to choose arbitrary points in M_i outside the first filter member; it should choose the distinguished points in N_i there, ensuring membership and boundedness; affects the proof.
- **Error** in GLG22 at the proof of Fact 2.1(b), printed p. 3: the source says uniformly continuous surjections preserve completeness; it should use a quotient-specific lifting argument, since arctangent maps complete ℝ Lipschitz-surjectively onto an incomplete open interval; affects the proof.
- **Error** in GLG22 at the proof of Fact 2.1(c), printed p. 3: the source says the bounded product of normed factors is Banach; it should assume complete factors or use countable incompleteness and completion, since ℓ∞(c₀₀(ℝ)) with the supremum norm is incomplete; affects the proof.

## For the human reviewers

- OAI26lib is an unrefereed public formalisation with Apache-2.0 asserted in `sources.toml`; that licence was not independently audited. Only mathematical statements and locators were used, with no copied Lean declarations. Scope follows maintainers' decision 1.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "8ec3c7d45be8131cc89e4dd759bb55c101ca5fbc", "job": "REV-DESIGN-MetricUltraproductsOfNormedRings~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
