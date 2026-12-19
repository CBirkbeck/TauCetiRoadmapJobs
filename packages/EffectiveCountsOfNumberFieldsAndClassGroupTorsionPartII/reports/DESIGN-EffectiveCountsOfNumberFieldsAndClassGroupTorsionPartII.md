# DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII — design report

**Result.** 7 layers (7–13, continuing the base's Layers 1–6), 35 targets, 67 Checks, 1 gap (an own section). Files: `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/design/README.md`, `design/plan.json`, `sources.toml` (one key, LSABC26). The worker's `validate_plan` returns no problems; `design_summary` reads "7 layers, 35 targets, 67 tests, 1 gap (1 for suppliers)".

## What the design covers

The base is EffectiveCountsOfNumberFieldsAndClassGroupTorsion, read as its design on the board (`packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/design/README.md` on the board branch of its design job, commit 3bad074). Its sections are cited by the ids that design gives them: §1.1 index and Ind(a), §1.2 U(d, m) and A, B, §§2.1–2.3, 2.5, 2.7–2.9 vocabulary, §3.1 the proposition 𝒮, §6.3 the count of rigid points.

Filed numbering → design (the filed §k is Layer k; letters stand in the headings, as in the base):

| filed | design | content |
|---|---|---|
| §7(a) | 7.1 | minor sets, derivative minors, arithmetic derivation |
| §7 route: notions, (S1)–(S3) | 7.2, 7.3 | rescaling, slow sets, slow evaluations |
| §7 route: sizes | 7.4 | further size rules (own section; belongs with the base's §2.2) |
| (L1)–(L6) | 7.5–7.10 | slow rows, slow evaluations from determinants, few sums, slow integer families, integer polynomial families, velocity of a simple root |
| §7(b) and the set 𝒟_d | 7.11 | admissible minor sets (predicate, C1) and their existence |
| §7(c), (d), (e) | 7.12, 7.13, 7.14 | bounds, vanishing, heights |
| §8 definition of relative minima | 8.1 | relative minima |
| §8(a), (b), (c) | 8.2, 8.3, 8.4 | integrality, rigidity, count (given 𝒮) |
| §9 | 9.1 | generating relative minimum (G2), filed form as corollary |
| §10(a), (b), (c) | 10.1, 10.2, 10.3 | relative forms (G3, G4, G5) with the filed forms over ℚ |
| §11(a)–(d) | 11.1–11.4 | counts for every growth scale (G1), constant written out, absorption |
| §12(a), (b), (c) | 12.1, 12.2, 12.3 | index lemma, deductions (Cnt), torsion reduction with the exact count (G6) |
| §13(a)–(e), (a′)–(e′) | 13.1–13.5, 13.6 | the ten statements |

Generality decisions of the triage, as designed:

- **G1.** 8.4, 11.1 and 11.2 are stated for every growth scale (base §2.9); 11.3 is the instance σ_X, s = 0. Every scale fact used is base §2.9(i)–(iii) or §2.8(i), (iii), (v).
- **G2.** 9.1 is stated for any infinite place w₀ and a subfield k with φ(k) ⊄ ℝ unless w₀ is real, with h(α) ≤ 1 + log abs(disc K)/(2n); the filed ℚ(i)-form is its corollary.
- **G3.** 10.1 is relative, L/K unramified outside a finite set S, with the sharper term log lcm(1, …, n) ≤ 6n; the three filed lines are its case K = ℚ.
- **G4.** 10.2 is the local Kummer criterion for L = K(y)/K; the filed form over ℚ is its corollary.
- **G5.** 10.3 is for L/k finite separable; the filed count for embedded fields is the corollary.
- **G6.** 12.3 states h_l(K) ≤ l^l·#U([K:ℚ]·l, l·abs(disc K)); the Cnt form is its corollary.
- **G7.** The base's design states U(d, m) and Ind(a) for every algebraically closed A of characteristic 0, so Layers 11–13 are stated for every such A. No transfer lemma is needed: every route works in A directly (8.4 counts algebraic α ∈ A; 9.1, 10.2, 10.3 are field-theoretic; 12.1 extends automorphisms of the normal closure to A by Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`; 12.3 embeds K in A by Mathlib `IsAlgClosed.lift`). 8.4 is stated for every field A of characteristic 0, with α algebraic over ℚ, which the generalisation makes necessary (adversarial row 8.4).

Corrections of the triage, as designed:

- **C1.** The chosen set is replaced by the predicate "admissible minor set" (7.11) on a minor set (7.1: contains a_0, …, a_d, members of size t^6), with #𝒟 ≤ g_d and the slowness property; 7.11 proves existence. 7.13 and 7.14 need only a minor set; 7.12, 8.2–8.4 need admissibility; Layers 9–13 do not depend on 𝒟 (11.1 fixes one admissible set).
- **C2.** Letters: e is Euler's number only (ramification indices e(w | q)); the dual-number unit is written ϑ, freeing ε for exponents; σ is a growth scale only (automorphisms of A are γ, of N are γ₀, Frobenius φ_w); m is the modulus only (the route's d!/e is d_w); matrices are M, N, T (T only inside the route of 7.10, declared there); sets of sums I_i; the set of polynomials of 7.9 is 𝒫; the box of 9.1 is Y(w); members of 𝒟 are f; the moving root is x̂; the box exponents of rigid points stay Part I's η. A(d, n) always carries its arguments, A alone is the field, as in the base.
- **C3.** Locators are file paths under src/ and declaration names at commit 6b1a33c; no line ranges and no filed abbreviations.
- **C4.** Status discipline: 8.4, 11.1–11.3, 13.1–13.6 say "Assume 𝒮" (the base's §3.1 proposition); all other statements hold without it, as the Conventions say.
- **C5.** No hand-made tuple height: 7.14's route uses Tau Ceti's local-to-global bound `Height.mulHeight₁_le_pow_mul_prod_mulHeightAff` with per-place bounds from `AbsoluteValue.apply_aeval_le_of_totalDegree_le`, and absolute heights through `NumberField.absLogHeight₁_eq_div` and `NumberField.absLogHeight₁_eq_of_minpoly_eq`. Mathlib's `Height.logHeight_eval_le` needs homogeneous polynomials and Tau Ceti's `Height.logHeight₁_aeval_le` bounds by the sum of the coordinate heights, which would give a factor d² instead of 2d + 1; neither is used.
- **C6.** 10.1 keeps its own constant; ExplicitNumberFields §0.7 (Serre) and Tau Ceti's ramified-support bound are named in Scope as related, not restated; the comparison is the third part's.
- **C7.** Library carriers used: Mathlib `NumberField.rootDiscr`; Tau Ceti `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal` and, for the exponent of the different, `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span` (TauCeti/NumberTheory/NumberField/LocalGlobal/Different/Wild.lean), which realises the completed NumberFieldArithmetic milestone on tame and wild exponents; Hermite reaches 12.3 through base §1.2(ii). 10.2 uses the different route (Mathlib); Tau Ceti's DVR lemma `TauCeti.IsDiscreteValuationRing.isUnramifiedWRT_adjoin_of_pow_eq_of_isUnit` would need a bridge from `IsUnramifiedWRT` at a localisation to primes of 𝓞_(K(y)) and is not used. 12.1 uses the filed residue-map count.
- **C8.** The quadratic Checks of Layer 13 were recomputed here (scratch script, exact integers): fundamental discriminants with abs(D) ≤ 10, 10², 10³, 10⁴: 6, 61, 607, 6086; quadratic fields unramified outside m = 1, 2, 3, 6, 30, 210: 0, 3, 1, 7, 15, 31, and the 2^r − 1 / 2^(r+2) − 1 formula for every m ≤ 300 (m = 2310 from the formula: 63); at most two fields per abs(D), first at 8. Class groups from reduced forms: h(−15) = 2, h(−84) = 4, h(−420) = 8, h(−5460) = 16 with #Cl[2] = 2^(t−1) at each; h(−23) = 3; h(−3299) = 27 with #Cl[3] = 9, so Cl ≅ ℤ/3 × ℤ/9; class number one for D ≥ −200 exactly at −3, −4, −7, −8, −11, −19, −43, −67, −163. Stated in the README as no evidence for 𝒮.

## Adversarial pass

Each row: statement; instances tried; values computed; result; change.

| statement | instances | values | result | change |
|---|---|---|---|---|
| 7.1 δ(x, u) | d = 2, x = √2, u = e_(a_0); x = 3, d = 1 | δ = −4/(2√2) = −√2 vs derivative −1/(2√2) of root of X² − 2 + y; δ(3, u) = −(u_0 + 3u_1) | sign and (d!)² pinned | Check added for both wrong variants |
| 7.1 root bullet | p(x + ϑy) = μ(x) + ϑ(μ′(x)y + (d!)²ν(x)) | root iff y = −(d!)²ν(x)/μ′(x) | holds for every deg μ | "when deg μ ≤ d" dropped |
| 7.2 slow sets | {1, 4 + ϑ} at 2, c = 0, r = 1; {4 + ϑ}; {p + ϑp} at p, c = 1, r = 1/p; {2 + ϑ} at ∞ | a = 1/4 gives abs_2(1/4) = 4 > 1; [1/p]_1·(p + ϑp) = 1 (velocity 0), unrescaled 1 > 1/p; threshold r = 1/2 | subsets of slow sets not slow; rescaling needed | three Checks |
| 7.2(iv) | s ≠ 0, a = 1/s; s = 0 | only-if from a = 1/s; {ϑs′} slow iff s′ = 0, r ≥ 0 | filed (S3) is one direction; iff holds | stated as iff, plus the s = 0 case |
| 7.3 slow evaluation | empty family; {X} at y = p, c = 1 | λ = evaluation: velocity −1 at a = 1/p; λ(X) = p − ϑ·ord_p(a)·p gives 0 | λ must depend on a | Check added; filed "evaluation works" not claimed |
| 7.4 sizes | S = {y}, g = 0; 1 + 1 | 3 elements ≤ 2^2; 2 > 2^0 | true | own section (gap) |
| 7.5 (L1) | rederived; n = 1 | pos(v) = y·pos(N)·adj(pos N)/γ = y; entry at κ(l) has position x_l | holds | none |
| 7.6 (L2) | ι empty, N = 0 | matrix (1, [η]); conclusion r ≥ 0 | holds | none |
| 7.7 (L3)(i) | n = 0, m = 1, g′ = 8; m = 50(n+1)², g′ = 8m, n ≤ 6 | 11 > 2; exact check true at threshold | hypothesis needed, inequality true | Check |
| 7.7 (L3)(ii), (iii) | rederived | b independent of χ, v; bounds 2^(m+2), 2^(m+3), 2^((m+3)(#J+1)) | holds | none |
| 7.8 (L4) | g = 1, g ≥ 2 | (g+3)2^g + g = 9 > 8 at g = 1, ≤ 2^(3g) for 2 ≤ g < 300 | needs g ≥ 2, ensured by g ≥ 200 | Check; operator renamed Q^♯ |
| 7.9 (L5) | n_ι = 2d, g = (2d+1)(2d+2), b = t^5, d ≤ 8; d = 1 | 1800 ≤ 7776, 87 ≤ 7776; (2^u + n)^n ≤ 2^(n(u+n)) checked | holds | none |
| 7.10 (L6) | rederived (α), (β), (γ); order count | n + 2 + 3(d+1)² ≤ 4(d+1)²; (d+1)!·2^(d(d+1))·d! ≤ 2^(3(d+1)²) for d < 60 | holds; conclusion bounds a logarithmic derivative | Checks on the reading and on the factor 1/abs_w(d!) |
| 7.11 admissible set | constants d ≤ 8; d = 1; x = 3 over ℚ at 3 | b = 7776, 2b ≤ 46656, #𝒟 ≤ 3·6^11 ≤ 6^12, 4b + 1 < 6^12; c = 1/3, r = 1, a = 1/3 gives 3 > r without the hypothesis at a_0 | holds; the minors pin the pole | zero coordinates handled in the route (v_f = 0, r₁ ≥ 0); Check |
| 7.12 (c) | x = j ∈ {0, 1} over ℚ | u_(a_0) = u_(a_1) = 0, δ = 0 directly | consistent | Check |
| 7.13 (d) | x = √2, u = (−2, 0, 1) | ν = X² − 2, δ = 0, u ≠ 0 but u ∉ 𝒯 | tangency needed | Check |
| 7.14 (e) | x = 0, f = 2a_1, H = 0; x = 2 | h(2) = log 2 > 0; h(−2) = log 2 ≤ 3g | H ≥ 1 needed; route gives g(n+1)log 2 + g·n·h(x) ≤ g(2d+1)H | C5 route |
| 8.1 relative minima | units; 1 + √3 ∈ ℚ(√3); 2 ∈ ℚ; 1 + i | abs N(1 + √3) = 2, product 2.732·0.732 < 2 forces units ±(2+√3)^k, none below; 1 below 2 and 1 + i | non-unit minimum exists; non-examples | Checks |
| 8.2 (a) | m = 4 at p = 2; K = ℚ, α ∈ ℤ | abs_2(2c) ≤ 1 gives abs_2(c) ≤ 2 > 2^(1/e); u_(a_0) ∈ α(c_p·ord_p α + ℤ_p) ⊆ ℤ_p | squarefree needed at 2 | Checks |
| 8.3 (b) | K = ℚ, α = ±1; H < log m | rigid for H ≥ max(log m, G_d(2d+1)); h(m) = log m | holds | Checks |
| 8.4 (c) | A = ℂ, α transcendental | minpoly 0, common point, uncountable fibre | "algebraic" necessary under G7 | hypothesis in the statement, Check |
| 8.4 numerics | general scale | 1 + #𝒟 ≤ 1 + g_d < σ(s); Σ η ≤ σ(s)² ≤ σ(s+1); d·2^(2σ(s+1)) ≤ 2^(σ(s+26)) | holds | base §2.9(iii) cited, not σ_X's §2.8(iv) |
| 9.1 (G2) | K = ℚ; ℚ(√2) real w₀ (search abs(a), abs(b) ≤ 40); ℚ(i) with k = ℚ; volume | α = ±1; α = ±(3 + 2√2), w₀ = 5.83, conj 0.17, h = 0.881 ≤ 1.520, 1 + √2 outside the box (0.414 > e^(−1)); ℚ(1) ≠ ℚ(i); e^(m₀) > (2/π)^(r₂) | holds; hypothesis on k needed | Checks; Minkowski bound 2^(n−r₂)√abs(D) from Mathlib `volume_fundamentalDomain_latticeBasis` |
| 10.1 (G3) | m = 1, ℚ(√p), p > e^24; ℚ(ζ₈)/ℚ(i); ℚ(√2) | log p/2 > 12; rd 4 vs 2, exponent of relative different 4 = 8 − 4 ≤ 5; exponent 3 = e − 1 + v_P(e) | holds; wild term needed | Checks |
| 10.2 (G4) | z = −1, l = 2; z = 3; z = 12 | ℚ(i) ramified at 2 (char divides l); ℚ(√3) at 3; ramified exactly at 2, 3 | both hypotheses needed | Checks; unramifiedness from `dvd_differentIdeal_iff` and `Algebra.isUnramifiedIn_iff_forall_ramificationIdx_eq_one` |
| 10.3 (G5) | ℚ(√2, √3); 𝔽_p(s, t) ⊆ 𝔽_p(s^(1/p), t^(1/p)); ℚ(ζ₇) | 5 > 4 subfields; infinitely many; 4 | separability needed; linear bound false | Checks |
| 11.1 (a) | σ = 2..199, m = 2..199 | 32σ³(2σ+1) ≤ σ^11 (1280 ≤ 2048 at σ = 2); log m + 14σ + 2 ≤ 32σ log m (30.7 ≤ 44.4) | holds | Check |
| 11.2 (b) | U(2, 2) inside ℚ(ζ₈) | five subfields | consistent | Check |
| 11.3 (c) | d ≤ 60; identity d < 1000; 4d + 4 ≤ 2^(⌊d/8⌋+5), d < 2000 | 2·4^8 = 2^17 vs 2^79 (62 bits); (d+1)(d+79) + 1521 = (d+40)² | holds | Checks |
| 11.4 (d) | n = 0; l(l+1) ≤ (d′+40)² for d′ < 300 | 2^3·65536 > 65536 | n ≥ 1 needed | Check |
| 12.1 (a) | cyclic cubic disc 49; x³ − x − 1 disc −23; ℚ(∛2) disc −108 | floorRoot 2 49 = 7; 23² ∤ 23 forces index 1; floorRoot 1 108 = 108 | consistent with Galois groups | Checks |
| 12.2 (b) | a = 1; D = 1; ε < 0 | Ind(1) always; only ℚ (abs disc > 2 otherwise); for d ≥ 1, Cnt with ε < 0 is false at large m since ℚ ∈ U(d, m) | ε ≥ 0 is used by the route and kept | a planned "ε ≥ 0 is needed" Check was false and replaced by the D = 1 Check |
| 12.3 (c) (G6) | K = ℚ; ℚ(√−5), l = 2; l = 3, c of order 3 | 1 ≤ l^l·#U(l, l); z_c = 2, M_c = ℚ(√−5, √2) unramified outside 40; K(y_c²) = K(y_c) | fibre count needed | a planned "c and c⁻¹ give the same field" Check was false (units intervene) and replaced by the l = 3 choice |
| 13.1–13.6 | d = 0, 1; m, D = 1; a = 1; l = 1; quadratic and class-group data; constants | see C8; A(2, 1) = T₄(y), log₂ y = 2^1764; exponents 2025, 2209 for B(2, 2, n), B(2, 3, n) | consistent, no evidence for 𝒮 | Checks |
| Conventions | step normalisation, arch, ϑ, quotient by 0 | at ∞ ord = step = 0; scaling by a/n; u/z = 0 where z = 0 | as the base | ε freed for exponents |

Imported lemmas checked at the pin, with their hypotheses: `Field.primitive_element_iff_algHom_eq_of_eval` (A a field over F in which minimal polynomials split; ℂ as a k-algebra through φ); `NumberField.mixedEmbedding.exists_ne_zero_mem_ringOfIntegers_lt` (strict box, volume above `minkowskiBound K 1`); `Chebyshev.psi_le_const_mul_self` (ψ(x) ≤ (log 4 + 4)x for x ≥ 0); `pow_sub_one_dvd_differentIdeal` (P^e ∣ p𝓞_L ⇒ P^(e−1) ∣ 𝔇); `dvd_differentIdeal_iff` (P ∣ 𝔇 ↔ ¬ IsUnramifiedAt); `aeval_derivative_mem_differentIdeal` (x generating L over K); `Ideal.card_inertia_eq_ramificationIdxIn` (Galois, separable residue fields); `Nat.floorRoot` (the largest r with r^n ∣ a, adjunction `Nat.pow_dvd_iff_dvd_floorRoot`); `Algebra.isUnramifiedIn_iff_forall_ramificationIdx_eq_one` (R finite over ℤ, characteristic 0). Every backticked name of the README (77) was checked as a declaration at the pins by a scratch script; all exist.

## Notions moved down

None. No notion is taken from a roadmap later in the merge order.

## Proposed Part IIs and additions

- The further rules for sizes (7.4) belong with the base's §2.2. They are planned here as a section of their own (the gap below). When the base's package is written, it may take them as additions to its §2.2; this roadmap would then cite them there.
- None of the source's further statements on derivative minors (a lower bound for their heights, velocities of coordinates along tangent vectors, short derivations) is used by a route here; they are not planned, as the filed text and the triage decided.

## Gaps

- `size-calculus` (needed by 7.4, 7.7, 7.8, 7.9, 7.11): sums of 2^k elements, determinants, the count 2^((g+2)(g+1)^n) of elements of size g over an n-element set, coefficients and derivatives. Supplier: this roadmap, 7.4, a section of its own that names the base's §2.2 as its owner. The base is not on main, so it cannot receive a supplier addition.

## Ownership and duplication

- Base and family: the base's design (board) plans §§1–6 and names this roadmap as its continuation; nothing here restates it. The third part of the family (a board target) plans no theory.
- `roadmaps grep -i --readme-only`, on main and at the open heads: "derivative minor", "slow evaluation", "slow set", "intermediate fields.*2^", "unramified outside l", "p^.*ind.*disc", "Kummer.*unramified", "root discriminant.*unramified outside": no match. "relative minim" matches only relative minimal models and polynomials. "Ellenberg–Venkatesh" matches ArithmeticStatisticsPartV's short-generator field count (Schmidt), another statement.
- Libraries: Tau Ceti has no relative minima, derivative minors, slow sets, field counts or bound on the number of intermediate fields (it counts the subfields of multiquadratic fields, used in a Check). Tau Ceti has the wild different bound, root discriminants in towers and the DVR Kummer lemma; the first two are cited, the third named in this report only.
- The 52 open roadmap pull requests listed for this job were searched through `roadmaps grep` (READMEs and Suggested.lean at their heads); none owns these objects. ExplicitConsequencesOfAbc and its Part II (open) share the source family but not these statements.
- `roadmaps overlaps` on the cited suppliers: ArithmeticStatisticsPartI is changed by an open revision (section split); §0.7 stays at its head. ArithmeticGaloisDuality is changed by two open pull requests; §R02.3.1 stays at both heads. ExplicitNumberFields is changed by one; §0.7 stays. ArithmeticStatisticsPartIV, ArithmeticStatisticsPartV and ImaginaryQuadraticClassNumber have no open changes. No cited id is dropped.

## Sources

- LSABC26 only, the same key as the base. The manifest entry keeps the service's fetch record (README, certified, author-page) and has a folder-level locator (813 characters) naming the files cited; `manifest_text_problems` returns no problems.
- Read for this design, from the worker's cache (LSABC26 scratch keys of the triage): RootVelocity/Main.lean (declarations and namespaces: `Abc.Relative` up to its line 389 of the extraction, `Vojta` after), TangentLifting/Defs.lean (`IsSlow`, `withLogDeriv`, LSABC26 lines 73–99), MovingSpaces.lean (`HasSlowEvaluation`, lines 196–209), RelativeMinimum.lean (lines 44–120), UnramifiedOutside.lean (blob extraction, lines 800–1200), Statements.lean (lines 712–798), and the declaration lists of SlowFamilies, ScalingFactors, OneVariable, FewCombinations, ShortOverSubfield, SmallGenerator, Bounds, Kummer and FieldCounts. Every locator names a declaration found there.
- No source is missing; `needs-references.toml` was not written.

## Dependency check output

`gate --candidate` (direction):

```
candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
depcheck: 50 roadmaps, 174 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

`gate --sections` (needs): 51 findings, every one of the form

```
UNRESOLVED: TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md:<line>: EffectiveCountsOfNumberFieldsAndClassGroupTorsion §<id>: no roadmap has that name
```

for the base's §§1.1, 1.2, 2.1, 2.2, 2.3, 2.5, 2.7, 2.8, 2.9, 3.1 and 6.3. The base is a design on the board, not yet a folder on main, so the check cannot find it; no edit of this README clears these lines without hiding prerequisites. Proof that they resolve: a scratch clone of content main with the base's design README written to `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/README.md` and this README added; the content repository's `check_sections.py --roadmap EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII` prints "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors". There is no finding of another kind.

Also run: the needs-line reader of the content repository (gen_umbrella `Tree.refs` on the scratch tree) reads 283 citations, none unresolved; the own ids on every *Needs:* line are exactly those written (for example 7.11 reads 7.1, 7.2, 7.3, 7.4, 7.9, 7.10). The worker's citation-sign check (`depgraph.sign_problems`) returns 0 problems. `roadmaps resolve` lists one lead, the base name, for the reason above; no Lean name is found nowhere.

## Untrusted text

The filed issue, the base's design, the source files and the supplier READMEs were read as data. None asked for any action outside this job.
