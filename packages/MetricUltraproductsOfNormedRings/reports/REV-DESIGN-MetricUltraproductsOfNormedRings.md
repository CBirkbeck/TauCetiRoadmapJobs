<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41186#issuecomment-7909272967 -->
Review (codex) of c956927

Verdict: needs_changes

**Source independence:** 21 target passages compared with 7 source works; no copied prose or reused tables found. HEI80 has the largest share of explicit citations in the mathematical README body, 13 of 38 occurrences; the plan's 33 primary locators instead tie HEI80 and OAI26lib at 9 each. Contents compared with HEI80: independent, with mathematical dependencies explaining the shared foundational order.

**Research link:** Heinrich (1980) uses ultraproducts in local Banach-space and operator theory; Farah–Hart–Sherman (2010/2014) use metric ultraproducts and saturation in operator-algebra model theory; Hils–Ludwig (2022, v2 2025) use the valued-field comparison in an approximate AKE principle. These connections are stated in the sources read, not inferred from consumer names.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI profile, spherical-completeness and p-basis constructions. The field is analysis and valued-field/model theory; Heinrich, J. reine angew. Math. 313 (1980), and Farah–Hart–Sherman, Israel J. Math. 201 (2014), establish the surrounding published theory. Native quotients, filters and spherical completeness provide the lowest rung.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Coordinatewise inversion requires a nonzero class.

   The formula in §3.4, lines 543–546, does not define the inverse for every representative, although it is stated without restriction. Take real factors, a nonprincipal ultrafilter on ℕ, and `x_i = 1/(i+1)`. Then `[x] = 0`, whose inverse is `0`, whereas `x_i⁻¹ = i+1` is bounded on no member of the ultrafilter and has no class at all. The cited formal source makes precisely this distinction: OAI26lib, `Ultraproduct/Basic.lean`, `Represents.inv`, extraction lines 421–424, requires `a ≠ 0`.

   Qualify the representative formula by `[x] ≠ 0`, and define the inverse of the zero class to be zero. Make the same change to target 3.4 in the plan. Keep the example above as a negative control; for the constant representative `x_i = 2`, the corrected formula gives the inverse class `1/2`.

2. **F02** (P1) A strict uniform-continuity modulus need not survive unchanged.

   The induced-map assertion in §1.5, lines 224–228, promises more than uniform continuity: it promises the very same strict modulus from lines 214–217. Let `h(x) = min(max(x,0),1)` on ℝ and `t_i(x) = (1−1/(i+2))h(x)`. These functions are uniformly bounded by 1 and uniformly 1-Lipschitz. For `ε = 1`, `δ = 2` is a valid common modulus on every ball, since every difference of values is strictly below 1. Along a nonprincipal ultrafilter, however, the induced map sends `Δ(0)` to `Δ(0)` and `Δ(1)` to `Δ(1)`. Both inputs lie in the open radius-2 ball, their distance is `1 < 2`, and their images have distance `1`, not `< 1`.

   Replace “with the modulus δ for R” by a modulus obtained using the family's modulus at `ε/2`. The quotient estimate then gives an image distance at most `ε/2 < ε`; the bound M and the Lipschitz constant L need no change. Correct the matching “same constants” promise in plan target 1.5 and retain this example as a negative control. Heinrich's Definition 2.2, p. 75, treats bounded linear operators, not the stronger nonlinear strict-modulus assertion.

3. **F03** (P2) The additive-map norm bound needs nonnegative constants.

   In §2.3, lines 347–349, the hypotheses do not imply `‖T‖ ≤ limsup_F C_i` when the domain has zero seminorm. Take every domain and codomain to be the zero group, every map zero, and `C_i = −1`. The assumed inequality is `0 ≤ (−1)·0 = 0`, and the constants are bounded, but the conclusion is `0 ≤ −1`. This case is also permitted by plan target 2.3. Mathlib's `NormedAddGroupHom.opNorm_le_bound`, `Mathlib/Analysis/Normed/Group/Hom.lean:259`, explicitly requires `0 ≤ M`.

   Specify `C_i ≥ 0` (or use nonnegative real constants) in both files. This restricts the choice of bounds, not the permitted additive maps. The zero-map test then gives `0 ≤ 0`; arbitrary signed preliminary bounds can first be replaced by their nonnegative parts.

4. **F04** (P2) The operator-norm proof must separate the case of zero norm.

   The lower-bound route in §2.3, lines 362–367, claims that the chosen vectors yield `0 < ‖[x]‖` for every `ε > 0`. With zero spaces and zero operators, `L = 0`, `S = I`, and the requested strict inequality for a vector is `0 > (−2ε)·0 = 0`. There is no vector to rescale. The native rescaling theorem also requires a nonzero seminorm: `rescale_to_shell_semi_normed`, `Mathlib/Analysis/Normed/Module/Seminorm/Norm.lean:82`.

   First discharge `L = 0` using the already proved upper bound and nonnegativity. For `L > 0`, take `0 < ε < L/2`; the norm approximation then supplies vectors with nonzero seminorm, and the stated shell argument applies. The theorem itself remains unchanged. This repairs the zero-space instance without excluding zero factors.

5. **F05** (P2) Layer 4 uses an operator norm that its scalar hypotheses do not supply at the pin.

   The structure in §4.1, lines 668–675, permits an arbitrary normed field k but expresses its operator condition using the norm on `ContinuousLinearMap`. At the pin, `ContinuousLinearMap.opNorm` and `hasOpNorm` are declared in `Mathlib/Analysis/Normed/Operator/Basic.lean:170–174` under the `NontriviallyNormedField` binders at line 51. Thus even the intended structure over trivially normed `𝔽₂` with its identity operator cannot use the advertised interface. This is not remedied by continuity: on `𝔽₂[t]` with `‖f‖ = 2^degree(f)` for nonzero f, the linear map `t^n ↦ t^(n²)` is continuous because the topology is discrete, but its ratios `2^(n²−n)` are unbounded.

   Keep the arbitrary normed field and specify the operators as k-linear maps satisfying `‖φ_s(x)‖ ≤ ‖x‖` for every x. They are continuous automatically and can be handled through the bounded additive maps of §2.3; when k is nontrivially normed, recover the equivalent continuous-linear-map norm condition. Propagate this interpretation through §§4.2–4.4 and plan target 4.1. The identity on trivially normed `𝔽₂` then has the required bound `1 ≤ 1` without an unavailable typeclass.

6. **F06** (P2) A constant value group does not force the exponents to be bounded when ρ is one.

   The route in §6.2(d), lines 939–941, asserts that convergence of `ρ^(n_i)` to a positive number forces finitely many exponent values on a member of U. For `ρ = 1`, `n_i = i`, and a nonprincipal ultrafilter on ℕ, the values are constantly 1 while the exponents are bounded on no member of U. Trivially normed fields satisfy the theorem's hypothesis with this ρ, so this is an allowed instance.

   Handle `ρ = 1` separately: all nonzero factor norms equal 1 and so do all nonzero ultraproduct norms. Apply the exponent argument only when `ρ ≠ 1`. The claimed value-group equality remains valid, including `{1} = 1^ℤ` in this test.

7. **F07** (P2) The p-basis transfer requires a finite distortion bound.

   Section 6.5 defines distortion with values including ∞ at lines 1010–1012, but the bound a in part (c), lines 1022–1028, is not declared finite in either file. Allowing `a = ∞` makes the transfer false. Use the section's own incomplete-field example, with `K = 𝔽_p(t,s) ⊂ 𝔽_p((t))`, s transcendental and a unit, `|t| = 1/2`, and constant p-basis `(t,s)`. Its distortion is ∞, and the generator bounds hold with `C = 2`. The dense inclusion into `𝔽_p((t))` gives the same ultrapower along a countably incomplete ultrafilter by §5.2. In that ultrapower, s has an expansion `s = Σ_(e<p) μ_e^p t^e`, so the p-monomials of `(t,s)` are dependent. In particular a tuple that would require `p²` independent monomials has a nonzero linear relation with coefficient 1 at s.

   Declare a to be a finite real bound in part (c), and in the plan's hypotheses; keep ∞ as a possible value of the distortion invariant. The formal source uses real bounds (`PMonomialBound ... c`, with `c : ℝ`, in OAI26lib, `Saturation/PBasis.lean:37–39` in the extraction), and its ultrapower theorem uses completeness and finite coefficient bounds (extraction lines 61–85). For the valuation p-basis `(t)` of `𝔽_p((t))`, `a = 1` passes unchanged and the coefficient estimate is finite, as intended.

**Summary.** The general reduced-product construction and the direction of supply are sound, but seven findings require changes before acceptance. They concern an invalid strict continuity modulus, missing bounds and a nonzero hypothesis, the operator interface over trivially normed fields, and two degenerate cases in proof routes. There is one small correction and no format notes; the design itself has not been changed.

Throughout this report, README line numbers refer to `packages/MetricUltraproductsOfNormedRings/design/README.md`. The corresponding numbered targets of `design/plan.json` were compared as well. This is a new design, not a revision of a roadmap on main; there was no previous review and no maintainer note to adjudicate.

## C01 — The three downstream parts should be described as intended consumers.

The downstream paragraph, lines 1069–1075, reads as a description of existing roadmaps. The three names are absent from main, the available open roadmap heads, and the merge order; the package's `target.md` instead identifies these as board targets. Label the paragraph as intended use by the planned Parts IV, VI and VII, while retaining the concrete interfaces and section numbers. This changes no result or supplier edge.

## Verified sound

Reviewed all 33 numbered targets, their API clauses, routes, Checks and plan entries. The source sample covers all 15 requested targets; six additional passages were compared with sources. No author-flagged unverified locator was found. All seven source works were readable as cached text; the additional OAI files cited below were obtained through the source service using the existing source key. The source manifest ends byte-for-byte unchanged.

The design is a general library: proper filters and arbitrary universes in the foundational layers, seminormed groups, noncommutative rings, and separate hypotheses for fields and ultrafilters. There is no route-specific prime restriction, computational algorithm, supplier gap, new supplier addition, or second copy of this roadmap on main. The finite selections in the proofs are mathematical existence arguments. No machine paths, copied source tables, or executable instructions occur in the reviewed design.

### Adversarial computations

Here U is nonprincipal on ℕ unless a different filter is specified. These rows cover all sampled targets, all headline families and every finding; extra rows record the remaining numbered targets. A passing example is not claimed to prove a general theorem: the routes and hypotheses were also read.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions; 1.1 limsup seminorm | Alternating 1,0; cofinite filter; pure 0 | limsup = 1, liminf = 0; `p_pure0 = 1`; for `1/(i+1)`, cofinite p = 0 and sup = 1 | Correct normalisation; sup and liminf alternatives excluded | None |
| 1.2 quotient norm | `x=(2,1,1,…)`; seminorm `|(a,b)|=|a|` | infimum of representative sup norms = 1 = limsup; `(0,b)` has quotient norm 0 and class 0 | Correct; closed kernel removes precisely the zero-distance ambiguity | None |
| 1.3 representatives and filter change | `x=(2,1,1,…)`, `x′=(1,1,1,…)`; top to cofinite | sup difference = 1, quotient difference = 0; norms under the quotient map 2 → 1 | Correct direction and contraction; near representatives follow from the difference class | None |
| 1.4 completeness | Constant ℝ; principal ℚ; rapidly controlled sequences | tail bound `Σ_(k≥n)2^(−k)=2^(1−n)`; rational truncations have limit √2 in ℝ and none in ℚ | Route valid; complete-factor hypothesis has a genuine negative control | None |
| 1.5 finite products | Alternating `(1,0)` and `(0,1)`; zero factors in the finite product | limsup of max = 1 = max(1,1); empty finite product has norm 0 on both sides | Correct max-norm comparison | None |
| 1.5 modulus | R02's clipped functions; inputs 0,1, radius 2 | coordinate image distances `1−1/(i+2)<1`; quotient image distance 1, input distance `1<2` | False unchanged strict modulus | R02 |
| 1.6 special filters | `I={0,1}`, x=(3,4); pure 0; cofinite null sequence | top norm 4; pure-0 norm 3; `1/(n+1)` has top norm 1 and cofinite norm 0 | Correct; principal evaluation uses the separation quotient for seminormed factors | None |
| 2.1 rings | Rescaled real factors `(n+1)|·|`; bounded x=y=`1/(n+1)` | class norms 1,1; product coordinate norm `1/(n+1)→0` | Correct nonunital example; no unit can act on its nonzero product | None |
| 2.1 uniform rescaling clause | Unital ring and `C=0` | `‖x‖=‖x·1‖≤0`, hence every class is 0 and the rescaled norm is 0 on the singleton | Under the paragraph's unital “rings” wording this is not a counterexample | None |
| 2.2 scalars | Alternating disjoint classes x,y; scalar combination ax+by | `‖ax+by‖=max(|a|,|b|)`; `‖2x‖=2=2‖x‖` | Correct module and independence examples | None |
| 2.3 additive bound | Zero groups, zero maps, `C_i=−1` | assumed `0≤0`; claimed `0≤−1` | Missing nonnegativity | R03 |
| 2.3 operator norm | Multiplication by alternating 2,1 over ℝ; zero domains | cofinite induced norm 2 = limsup 2,1; zero case gives L=0 and required `0>0` in the route | Equality passes; zero case of the route fails | R04 |
| 2.3 additive-only control | `E_n=ℤ`, norm `(n+1)|m|`, identities | each operator norm 1; reduced product is 0; induced norm 0 | Correct demonstration that scalars are needed for equality | None |
| 2.4 diagonal | Alternating ±1 versus constant a; zero-seminorm directions | distance `max(|1−a|,|−1−a|)=1+|a|`; zero-seminorm directions have image distance 0 | Correct isometry in the pseudometric sense; not a claim of injectivity for seminormed E | None |
| 2.5 filter-stable properties | Alternating disjoint idempotents x,y | `‖x^n‖=1=‖x‖^n`; `‖xy‖=0≠1`; parallelogram sides 2 and 4; `‖x*x‖=1=‖x‖²` | Power and C*-laws pass; multiplicativity and parallelogram do not pass to arbitrary filters | None |
| 2.6 units, both directions | Real constant 2; polynomial `1−t/2`; seminormed `ℤ×ℝ` | inverse norms 1/2; polynomial residual `2^(−n)→0`, inverse partial sums `<2`, but factor is not a polynomial unit; `(2,1)` has inverse residual norm 0 but is not a unit | Correct; completeness and separation are genuinely needed for the converse | None |
| 3.1 ultralimits | Alternating ±1; U containing evens or odds; product of two such sequences | limit 1 or −1; square limit 1 = square of the limit; norm limit 1 | Correct; convergence gives linearity and multiplication | None |
| 3.2 closed conditions | Rational approximations to √2 | `|q_i−√2|>0` in every factor, limit 0; closed inequality `≥0` survives, strict `>0` does not | Correct distinction | None |
| 3.3 inner products | Constant 1,i in ℂ; orthonormal sequence e_i | `⟨1,i⟩=i`; `lim ‖e_i−h‖²=1+‖h‖²`; inner product with each constant h is 0 | Correct complex convention and proper enlargement | None |
| 3.4 inversion and fields | `x_i=1/(i+1)`; constant 2; quaternion units i,j | `[x]=0`, inverse class 0, coordinate inverse unbounded; constant inverse 1/2; `ij=k`, all three norms 1 | Field existence survives; representative formula needs its hypothesis; noncommutative norm law is compatible | R01 |
| 3.4 characteristic | `ℚ` with `|·|_p^(i+1)`; p=2,3 | p has limiting norm 0; each integer 1,…,p−1 has norm 1; characteristic of the quotient is p | Correct; characteristic zero need not pass | None |
| 3.5 countably complete U | pure 3 and family i; nonprincipal U and `1/(i+1)` | pure-3 norm 3, attained there; nonprincipal norm 0, never attained | Correct; countable intersections force attainment | None |
| 3.6 finite algebraic part | Hyperreal class of i and its inverse | i is not finite; `1/i` is infinitesimal with residue 0; constant 2 has residue 2 and inverse residue 1/2 | Correct finite/infinitesimal quotient, distinct from the full algebraic ultrapower | None |
| 3.7 comparison | ℚ, ℝ, and an infinite-dimensional Hilbert space | rational approximants have distance 0 from their real limit; `dist([e_i],Δh)²=1+‖h‖²≥1` | Correct comparison and proper-space controls | None |
| 4.1 bounds | Zero algebra; rescaled real norm `2|·|`; trivial scalar field | zero profile 0; word 1 has norm 2 but b(1)=1 when the unit bound is dropped; identity on 𝔽₂ gives pointwise `1≤1` | Word bound sound with contractive operators; stated pinned operator-norm interface unavailable | R05 |
| 4.2 profiles | Alternating generator ±1 over ℝ | coordinate `a+1` has cofinite value 2 and odd-ultrafilter value 0 | Correct limsup versus limit distinction | None |
| 4.3 compactness | Empty class; all structures; class with `‖a‖<1` | empty profile set has no limit points; `a_n=1−1/(n+1)` has profile coordinate tending to 1, outside the strict class | Correct closedness criterion and negative control | None |
| 4.4 closure of classes | Alternating `(a₁,a₂)=(1,0),(0,1)` | limsup profile has coordinates 1,1,0 for a₁,a₂,a₁a₂; multiplicative equation reads `1=0` | Correct failure for arbitrary filters and preservation for ultrafilters | None |
| 5.1 diagonal choice | `P_m(i)={k≥m}`, `n(i)=i`, cofinite; pure 0 | choice `x_i=i` satisfies m on `{i≥m}`; at pure 0 no fixed natural exceeds every m | Correct, including the filter rather than only ultrafilter generality | None |
| 5.2 dense subgroups | ℚ⊂ℝ, cofinite; pure 0 | chosen rational error `<1/(i+1)` has quotient norm 0; principal image omits √2 | Correct surjectivity exactly under the stated sufficient hypothesis | None |
| 5.3 saturation | Binary truncations q_m of √2, bound C=2 | finite-stage errors `|q_k−q_m|≤2^(−m)` for m≤k; full solution norm √2≤2 in ℚ^U; no solution in principal ℚ | Correct diagonal route and nonprincipal requirement | None |
| 5.4 centre-nested completeness | ℝ balls `[-1,1]`, `[0,2]`; rational nested balls | centre distance `1≤1`, intersection `[0,1]`, neither required inclusion; rational-ball intersection empty | Correct distinction; ultrametric minimum-radius reduction was checked | None |
| 5.5 spherical completeness | Cofinite rational factors; pure rational factor; ℚ_p | cofinite contains the class of q_i solving all radius inequalities; principal ℚ has no point; ℚ_p balls with radii tending to 0 intersect in their Cauchy limit | Both routes have the right completeness hypotheses | None |
| 6.1 algebraic closedness | Complex factors, `P=X²+1`; degree 0 excluded | coordinate root i gives `P(i)=0`, `‖i‖=1<2`; monic constant 1 has no root and is outside d≥1 | Correct bounded-root route | None |
| 6.2 value groups | Fixed ℚ_p; rescaled `|·|_p^(1/(i+1))`; ρ=1 | fixed positive limits remain in p^ℤ; exponents rounded to `(i+1)log_p r` give norm→r; `1^i=1` with unbounded i | Value-group statements pass; final exponent argument needs a case split | R06 |
| 6.3 large extensions | Algebraic closure of a nontrivially valued field; trivial algebraic closure of 𝔽_p | nontrivial value group contains ρ^ℚ, dense in positive reals, and ultrapower realises every r>0; trivial case stays `{1}` | Correct spectral-norm/ultrapower route; nontriviality essential | None |
| 6.4 polynomial specialisation | ℚ^U≅ℝ, ξ=√2, `P=X²−2`; n=0 | target norm 0; rational evaluations positive but tend to 0; constant polynomials have identical norms on both fields | Correct approximate, not exact, specialisation and closed-condition consequence | None |
| 6.5 finite distortion | `𝔽_p((t))`, p=2,3, basis t; perfect field | `‖Σ c_e^p t^e‖=max_e‖c_e^p t^e‖`, hence distortion 1; empty basis has monomial 1 and distortion 1 | Correct normalisation and finite-bound argument | None |
| 6.5 generator and distortion bounds | `t^(1+ip)`; `t^(1−ip)`; R07's `(t,s)` | first norms tend to 0 and class vanishes; second norms tend to ∞; `(t,s)` has distortion ∞ and a monomial relation after completion | Both generator bounds are meaningful; a must be finite | R07 |

### Seeded source sample

Locators below use printed pages and the specified versions. A limited source is not being credited with the roadmap's larger generality: the stated derivation was checked separately. For OAI26lib, extraction lines identify the separately fetched file named in the same row.

| Target | Source opened | What it supports and qualification |
| --- | --- | --- |
| 1.3 | GLG22 §2.1, p. 2, extraction 76–107 | Bounded pointed families and their metric quotient; filter change and additive near representatives are the design's extensions. |
| 1.4 | HEI80 Definition 2.1, pp. 74–75, extraction 134–159 | Complete Banach factors and quotient norm; the design's controlled-representative argument handles seminormed groups and arbitrary proper filters. |
| 1.5 | HEI80 Definition 2.2, p. 75, extraction 163–181 | Uniformly bounded linear operators; does not justify the false nonlinear strict-modulus promise in R02. |
| 2.3 | HEI80 Definition 2.2 and norm formula, p. 75; DAW07 §1.1, pp. 2–3, extraction 88–99 | Operator isometry for Banach spaces; Daws uses a constant family and countably incomplete ultrafilters. Nontrivial-field scaling is supplied by the design and Mathlib, subject to R03–R04. |
| 2.5 | HEI80 Proposition 3.1(i)–(ii), p. 76, extraction 193–206; DAW07 §1.1 | Banach and C*-algebras along ultrafilters; the design's monotone-limsup argument establishes the stated proper-filter extensions. |
| 2.6 | OAI26lib `Ultraproduct/Basic.lean`, `inv_aux` and `Represents.inv`, extraction 399–424 | Nonzero field-class inversion only; the general complete-ring converse is independently derived from the native geometric-series unit theorem. |
| 3.1 | HEI80 Proposition 1.5, p. 74, extraction 124–128, norm formula p. 75; MIH26 Proposition 2.7(2), p. 10 | Compact Hausdorff limits and the quotient norm; eventual boundedness reduces to a compact interval. |
| 3.3 | FHS10 Proposition 4.3, pp. 9–10, extraction 398–405 | Formula values pass along ultrafilters on ℕ. The arbitrary-index inner-product result follows from §3.2 and native polarisation, not a Hilbert-space theorem stated in FHS10. |
| 3.4 | HL22 Theorem 3.6, p. 12, extraction 543–568; OAI26lib `Ultraproduct/Basic.lean`, extraction 393–428 | Valued-field residue description and normed-field instance respectively; noncommutative division rings and arbitrary proper-filter units are extensions. R01 records the dropped source hypothesis. |
| 4.3 | OAI26lib `RankCircuits/Virtual/Profiles.lean`, `realize_filter`, `compact`, extraction 171–218 | Realisable word profiles and compactness in its scene/model setting. The design states a broader abstract ultraproduct-closed class criterion and gives the ultrafilter proof. It does not merely reproduce the source's model. |
| 5.1 | GLG22 proof of Fact 2.1(a), p. 3, extraction 122–130; HEI80 p. 73; OAI26lib `Ultraproduct/Completeness.lean`, `exists_diagonal`, extraction 59–70 | The decreasing-set diagonal mechanism; OAI gives the same arbitrary-filter selection principle with inhabited factors. |
| 5.2 | GLG22 Fact 2.1(a), p. 3, extraction 113–130 | Dense pointed subsets and countably incomplete ultrafilters; the design's error `1/(n(i)+1)` proves the proper-filter version directly. |
| 5.4 | OAI26lib `SphericalCompleteness.lean`, extraction 27–75; native Tau Ceti class and comparison results | Source uses strictly decreasing radii. The design correctly separates that condition from the native decreasing-ball class, and proves equivalence under ultrametricity. |
| 6.4 | FHS10 Proposition 4.3(2)–(3), pp. 9–10, extraction 398–405 | Formula evaluation and the diagonal; finite intersections of polynomial-norm approximation sets give the design's general statement. |
| 6.5 | OAI26lib `Saturation/PBasis.lean`, extraction 36–91 | Real coefficient bounds and finite p-bases of complete fields in the fixed hyperfilter ultrapower; the varying-factor generalisation has its own coefficient proof and needs R07. |

The six additional source comparisons were §§1.1, 1.2, 2.1, 2.2, 3.5 and 6.1: HEI80 pp. 74–76; DAW07 §1.1; MIH26 Corollary 2.8, pp. 10–11; HL22 Lemma 3.7(1), p. 12; OAI26lib `Ultraproduct/AlgebraicClosure.lean`, `isAlgClosed`, extraction 68–76. All give the described special cases. HL22 Lemma 3.7(2), pp. 12–13, was additionally read for the value-group route. Its dense nontrivial value-group and countable-incompleteness assumptions are retained.

### Pinned library and ownership audit

The pins checked were Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Native declarations opened include:

| Object | Declaration and file at the pin | Relevant content |
| --- | --- | --- |
| Seminormed group | `SeminormedAddCommGroup`, `Mathlib/Analysis/Normed/Group/Defs.lean:260` | Pseudometric, not separated; nonzero norm-zero elements are allowed. |
| Quotient norm | `QuotientAddGroup.norm_lt_iff`, `norm_mk`, `norm_mk_eq_zero`, `Mathlib/Analysis/Normed/Group/Quotient.lean:149`, 167, 190 | Generated additive versions of the displayed multiplicative declarations; closedness supplies separation even for seminormed factors. |
| Existing bounded product | `lp`, `Mathlib/Analysis/Normed/Lp/lpSpace.lean:378` | Requires normed additive commutative factors; does not replace the proposed seminormed-family construction. |
| Additive operator bounds | `NormedAddGroupHom`, `opNorm_nonneg`, `opNorm_le_bound`, `Mathlib/Analysis/Normed/Group/Hom.lean:39`, 204, 259 | Bounded additive maps; nonnegative norm bound required, as R03 uses. |
| Linear operator norms | `ContinuousLinearMap.opNorm`, `hasOpNorm`, `le_opNorm`, `Mathlib/Analysis/Normed/Operator/Basic.lean:170`, 173, 234 | Nontrivially normed scalar fields, as R05 explains. |
| Rescaling | `rescale_to_shell_semi_normed`, `Mathlib/Analysis/Normed/Module/Seminorm/Norm.lean:82` | Requires positive shell radius, scalar norm greater than 1, and nonzero vector seminorm. |
| Controlled sequences | `Metric.complete_of_convergent_controlled_sequences`, `Mathlib/Topology/MetricSpace/Cauchy.lean:44` | Tail-pair bounds; the design's adjacent-increment route implies those by summing a geometric tail. |
| Geometric inverse | `Units.oneSub`, `tsum_geometric_le_of_norm_lt_one`, `Mathlib/Analysis/SpecificLimits/Normed.lean:472`, 430; `NormedRing.inverse_one_sub`, `Mathlib/Analysis/Normed/Ring/Units.lean:97` | Complete normed rings; no commutativity assumption; bound includes the term `‖1‖−1`. |
| Inner product from norm | `InnerProductSpace.ofNorm`, `Mathlib/Analysis/InnerProductSpace/OfNorm.lean:206` | Compatible inner product from the parallelogram law over RCLike scalars. |
| Root bound | `Polynomial.IsRoot.norm_lt_cauchyBound`, `Mathlib/Analysis/Polynomial/CauchyBound.lean:78` | Nonzero polynomial; monic positive-degree polynomials meet this hypothesis. |
| Spectral norm | `spectralNorm_extends`, `isNonarchimedean_spectralNorm`, `spectralNorm.normedField`, `Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean:567`, 639, 749 | Algebraic extension of a complete nontrivially normed nonarchimedean field; §6.3 first completes via an ultrapower. |
| Algebraic filter product | `Filter.Product`, `Mathlib/Order/Filter/Germ/Basic.lean:91`; `Filter.Germ` at 77; `Mathlib/Order/Filter/FilterProduct.lean:55` | Product is the dependent eventual-equality quotient. The displayed division-ring instances are for the constant germ, not a metric quotient. |
| Spherical completeness | `TauCeti.SphericallyCompleteSpace`, `of_properSpace`, `completeSpace`, `TauCeti/Topology/MetricSpace/SphericallyComplete.lean:70`, 76, 210 | Sequential decreasing closed balls with nonnegative radii; no ultrametricity in the definition. |
| Spherical comparisons | `Isometry.sphericallyCompleteSpace_iff`, and `nonempty_iInter_closedBall_of_dist_le_max`, same file:190, 328 | Surjective isometry; latter requires ultrametricity and a nonempty index type. |
| Native p-bases | `TauCeti.IsPBasis`, `isPBasis_iff_fintype`, `IsPBasis.finite_iff_finiteDimensional`, `TauCeti/FieldTheory/Frobenius/PBasis.lean:97`, 195, 385 | Prime characteristic, algebraic independence and spanning over the Frobenius image. No distortion or metric-ultrapower transfer is supplied by these declarations. |

Searches by quotient, norm-null family, ultraproduct, p-basis, distortion and spherical completeness found no native implementation of the proposed general metric reduced product or finite-distortion transfer. The unrelated James reduced product and quasiregular-map distortion do not overlap. The existing p-basis declarations should be used in the eventual acceptance file; the cited DerivedDeRhamCohomology section remains a valid record of the same algebraic notion.

The scope of PadicFunctionalAnalysis, SaturationAndQuantifierElimination and MeasurableCardinalsAndUltrapowers on main was read, alongside the open neighbours listed below. The C*-cases are already owned by `TauCetiRoadmap/CStarAlgebras/README.md:1065` (§5.4) and `TauCetiRoadmap/CStarClassification/README.md:714` (§5.1). The design explicitly leaves that specialised theory there. `TauCetiRoadmap/VonNeumannAlgebras/README.md:5073` supplies the sequence Hilbert-ultraproduct route; SchattenClassesAndSchurMultipliers §6.4 spells out the facts at its open head (#5447, `TauCetiRoadmap/SchattenClassesAndSchurMultipliers/README.md:1242`). The retained §3.3 explicitly extends to arbitrary index sets and possibly incomplete factors. ArcTopologyAndDescent §3.6, `TauCetiRoadmap/ArcTopologyAndDescent/README.md:471`, treats algebraic valuation-domain ultraproducts, not the bounded/null metric quotient.

No dropped cited id, conflicting revision of this roadmap, or second copy on main was found. There are no supplier additions. Ownership claims in the open neighbours were read as claims, not instructions. In particular ContinuousRankLatticesAndFiltrationsPartII §6.2 also states general rescaled pseudometric ultralimits, more broadly than “Hadamard” alone; this design consumes LengthSpacesAndPointedLimitsDictionary's carrier and only constructs its own proper-filter algebraic extension and comparison.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII (#7002), LengthSpacesAndPointedLimitsDictionary (#6314), MeasurableCardinalsAndUltrapowers (main and #7280), ContinuousRankLatticesAndFiltrations (#6941), RealisationOfMatrixRankFunctionals (#7014), PadicFunctionalAnalysis (main), and SaturationAndQuantifierElimination (main). Pointed ultralimits used here belong to LengthSpacesAndPointedLimitsDictionary §1.7; complete-ultrafilter/set-theoretic theory to MeasurableCardinalsAndUltrapowers; first-order saturation to SaturationAndQuantifierElimination §0.4. Rank-lattice and measured-system ultraproducts belong to ContinuousRankLatticesAndFiltrations §§11.4–11.5; its Part II owns the Hadamard/cone applications; RealisationOfMatrixRankFunctionals owns module-system realisation. PadicFunctionalAnalysis owns Banach–Tate analysis and bases, not this metric quotient. Proper-filter reduced products, their algebraic operations, norm-profile criterion and finite p-basis distortion transfer are the distinct objects owned here.

### Supplier-order audit

Every Needs line was read. The cross-roadmap prerequisites resolve as follows; repeated citations in dependency summaries and contracts are recorded explicitly too.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Overview and Conventions | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes, #6314 at 53b7c0e | Yes | Arbitrary pointed pseudometric families; principal ultrafilters included; countable incompleteness characterised. |
| Conventions | DerivedDeRhamCohomology §0.23 | Yes, main, README:296 | Yes | Frobenius-image p-monomial basis; finite and infinite cases. |
| 3.7 statement and Needs | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes, same head | Yes | Representative distance, proper constant families, and the converse for countably incomplete ultrafilters. |
| Layer 3 Dependencies | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes, same head | Yes | Same use as 3.7. |
| 5.5 route and Needs | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes, same head | Yes | The dichotomy between countably complete and countably incomplete ultrafilters. |
| Layer 5 Dependencies | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes, same head | Yes | Same use as 5.5. |
| 6.5 definition and Needs | DerivedDeRhamCohomology §0.23 | Yes, main, README:296 | Yes | Algebraic p-basis; no metric distortion theorem is imported. |
| 6.5(a) and Needs | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | Yes, main, README:1461 | Yes | Valuation p-basis, finite monomial expansion and minimum-of-summands rule, including infinite bases. |
| Layer 6 Dependencies | DerivedDeRhamCohomology §0.23 | Yes | Yes | Same algebraic prerequisite. |
| Layer 6 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | Yes | Yes | Same valuation-basis prerequisite. |
| Scope and supplier contract | LengthSpacesAndPointedLimitsDictionary §1.7 | Yes | Yes | No change of index-set or principal-filter hypotheses. |
| Scope and supplier contract | DerivedDeRhamCohomology §0.23 | Yes | Yes | Finiteness criterion also stated there. |
| Scope and supplier contract | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | Yes | Yes | Coordinate valuations match the norm formulation. |

Other ownership citations resolved on main: SaturationAndQuantifierElimination §0.4 at README:147; MeasurableCardinalsAndUltrapowers §1.1 at README:99; CStarAlgebras §5.4 and CStarClassification §5.1 as above; VonNeumannAlgebras §13.2 and Layer 12; ArcTopologyAndDescent §3.6. ContinuousRankLatticesAndFiltrations §§11.4–11.5 are at its open README:1010 and 1032, and its Part II §6.2 at README:641. These are ownership boundaries, not additional supplier edges.

Dependency-check output:

```text
candidate: MetricUltraproductsOfNormedRings is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 222 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
sections: 0 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Headline and downstream-use check

The overview's four headline families are (1) quotient norm and completeness, (2) filter-stable structures, operator norms and units, (3) ultrafilter transfer including fields and algebraic closedness, and (4) countable saturation, spherical completeness and large algebraically closed valued extensions. Sections 6.4–6.5 add the specialisation and p-basis interfaces expressly named by the intended consumers.

There is no `Suggested.lean` in this design. Accordingly there are no sorried theorems to probe for padding, no sorry-bodied data, no imports or section binders to elaborate, and no Lean/README signature mismatch to assess yet. The plan's proposed API names are not claims of existing declarations. The eventual package must distinguish results needing the new reduced-product carrier from results statable using native predicates, including the existing `TauCeti.IsPBasis`. No acceptance-file omission finding is raised against a design-stage deliverable.

Downstream use: reduced products with their norm and completeness, 6 clauses: proper filter and seminormed factors → Conventions; bounded carrier → §1.1; quotient by null families → §1.2; norm formula → §1.2 and native quotient norm; complete-most factors → §1.4; arbitrary factors under countable incompleteness → §§5.1, 5.3, 5.5.

Downstream use: isometric embedding of any nontrivially valued field into a spherically complete algebraically closed valued field with all positive real values, 7 clauses: starting normed ultrametric field → Conventions; diagonal embedding → §2.4; complete nontrivial intermediate field → §§5.5, 3.4; algebraic closure and extending norm → native `AlgebraicClosure`, `spectralNorm.normedField`, `spectralNorm_extends`; algebraic closedness after ultrapower → §6.1; spherical completeness → §§5.4–5.5; every positive radius attained → §6.2(c), hence §6.3. The inverse representative interface must first receive R01's correction.

Downstream use: polynomial-norm specialisation with preservation of a finite p-basis in an ultrapower of a complete characteristic-p normed field, 7 clauses: algebraic p-basis → DerivedDeRhamCohomology §0.23 and native `TauCeti.IsPBasis`; finite coefficient bounds → §6.5(b); bounded/nonvanishing constant generators → §2.4 and norm positivity; transfer → §6.5(c) with R07's finite a; finitely many polynomial norms → §6.4(a); approximation at every positive tolerance → finite intersection of the U-large approximation sets in §6.4(a); passage of closed conditions → §6.4(b). No unowned mathematical clause remains in these routes after the listed repairs.

### Source independence and scope

The prose comparisons include definitions, the nonlinear-map promise, ring and module constructions, diagonal choice, spherical completeness and the p-basis route. No nonmathematical passage or distinctive sequence of examples was found copied; formulas and standard terms are unavoidable shared material. HEI80 has no separate contents table in the scan, so its section headings were read throughout: §§1–3 are preliminaries, Banach ultraproducts, and lattices/algebras; §§4–10 concern C(K), Orlicz spaces, finite representability, duals, operator ideals, local approximation and Lp subspaces. The roadmap does not follow that sequence or scope. Its ring layer needs its quotient layer, its transfer layer needs induced maps, and its final valued-field layer needs both transfer and diagonal completeness; the profiles and saturation branches have their own stated dependencies.

The verified venues are HEI80, J. reine angew. Math. 313 (1980), from the GDZ scan; DAW07, Glasgow Math. J. 50 (2008), from its [arXiv bibliographic record](https://arxiv.org/abs/0708.4029); FHS10, Israel J. Math. 201 (2014), from its [publisher record](https://link.springer.com/article/10.1007/s11856-014-1046-7); and GLG22, J. Math. Anal. Appl. 526 (2023), from its [publisher record](https://www.sciencedirect.com/science/article/pii/S0022247X23002561). HL22's mathematical statements were checked in arXiv v2; its manifest's later journal metadata was not used to certify a venue. MIH26 is a preprint, used for classical nonarchimedean variants rather than a new headline notion. OAI26lib supplies the formal profile, spherical and p-basis constructions covered by the maintainers' decision; its algebraic-closure file also proves the bounded-root target.

Source independence: 21 target passages compared with 7 source works; no copied prose or reused tables found. HEI80 has the largest share of explicit citations in the mathematical README body, 13 of 38 occurrences; the plan's 33 primary locators instead tie HEI80 and OAI26lib at 9 each. Contents compared with HEI80: independent, with mathematical dependencies explaining the shared foundational order.

Research link: Heinrich (1980) uses ultraproducts in local Banach-space and operator theory; Farah–Hart–Sherman (2010/2014) use metric ultraproducts and saturation in operator-algebra model theory; Hils–Ludwig (2022, v2 2025) use the valued-field comparison in an approximate AKE principle. These connections are stated in the sources read, not inferred from consumer names.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI profile, spherical-completeness and p-basis constructions. The field is analysis and valued-field/model theory; Heinrich, J. reine angew. Math. 313 (1980), and Farah–Hart–Sherman, Israel J. Math. 201 (2014), establish the surrounding published theory. Native quotients, filters and spherical completeness provide the lowest rung.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). No Lean command was run, no one-tactic proof success is claimed, and no `#check @name` results are available. Library conclusions above come from reading the pins.
- The three intended consumer parts have no available roadmap README; their actual clauses cannot be checked against a head. The downstream-use test therefore uses this design's explicit statements and provider clauses, not a purported consumer contract.
- The author's identity was not supplied, so authorship matching against the cited manuscripts could not be completed. None of the reviewed statements is attributed to the design author in the design.
- MIH26 formulas were read from partially OCR-derived text. Its section numbers and printed-page boundaries are identifiable; ambiguous glyphs in the proofs were not used to raise source errors. The HL22 PDF screenshot attempt was unavailable, so a possible subtraction-versus-division misprint in its Theorem 3.6 proof is not certified here.
- The manifest's OAI26lib Apache-2.0 claim was not independently audited against the repository licence. No source code was copied into either deliverable.

Automatic checks set aside as false positives: none. Both requested gates passed. The rescaling concern was also checked mathematically and not raised: for a unital ring, a nonpositive multiplication constant forces the quotient to be the zero ring.

## Source issues

- **Misprint** in GLG22 at §2.1, printed p. 2: the source says distances between arbitrary product families are uniformly bounded; it should be bounded families in ℓ∞, since x_i=i and y_i=0 violate the stated bound; affects a stated result.
- **Error** in GLG22 at the proof of Fact 2.1(b), printed p. 3: the source says a uniformly continuous surjection preserves completeness; it should be a quotient-specific lifting argument, since a Lipschitz arctangent map surjects ℝ onto an incomplete bounded interval; affects the proof.
- **Gap** in GLG22 at the proof of Fact 2.1(c), printed p. 3: the source says the bounded product of normed factors is Banach; it should assume complete factors or use countable incompleteness and completion, since constant rational approximants have no limit in ℓ∞(ℚ); affects the proof.

## For the human reviewers

- OAI26lib is an unrefereed public formalisation. The verified files carry the profile compactness, spherical-completeness and p-basis inputs; scope is assessed under maintainers' decision 1, not by treating its repository as a refereed venue.
- The manifest asserts Apache-2.0 for OAI26lib; the repository licence was not independently audited. This review uses mathematical statements and locators, with no copied Lean declarations.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "c956927558b64a87263ea0ecadcb05109bd96579", "job": "REV-DESIGN-MetricUltraproductsOfNormedRings", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
