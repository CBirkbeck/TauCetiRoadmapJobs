<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40734#issuecomment-7900744413 -->
Review (claude) of 5150bd7

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The headline targets (counts with the constant A(d, n), torsion bound) and the central notions (derivative minors, arithmetic derivation, slow sets) are carried only by LSABC26, a GitHub Lean repository, unrefereed by its own README; no refereed source is cited. Maintainers' decision 1 names the release LSABC26 rewrites; its files read here prove field and torsion counts with a five-exponential constant and show none of these notions; decision not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 16 passages compared with 1 source (LSABC26, 12 files), none shared beyond forced phrases of at most 5 words; largest share LSABC26, 35 of 35 locators; contents compared with LSABC26's file tree: independent (the order 7 → 8 → 11 → 13 is forced by the needs of 8.2–8.4 on 7.11–7.14, of 11.1 on 8.3, 8.4, 9.1, 10.1, and of Layer 13 on 11.3 and 12.2, 12.3).

**Research link:** the headline counts are the statements on fields unramified outside m, discriminant multiplicity, Malle's upper bound (Malle 2002) and l-torsion of class groups that the Lean developments of Alpöge et al. with Claude (2026) and Sernau with Claude (2026) prove; rests on LSABC26 Statements.lean and the README's consumers section.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the sole source is an unrefereed Lean repository, and the maintainers' decision names the release it rewrites, not this repository. The package is accepted: I found no false statement, no missing hypothesis and no unowned prerequisite in the fifteen sampled targets, the seven headline theorems, or the routes that are the roadmap's own (7.10, 7.11, 7.14, 9.1, 10.1, 12.1), and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections (a Mathlib name that resolves to the wrong declaration, and a property of the order at a prime cited to a base section that does not list it) and two format notes, none blocking.

## C01 — The name `isNormalClosure_normalClosure`, as written, is the Mathlib instance that assumes the ambient field normal, which is the hypothesis the route says is not available

In the route of 12.1 (first step, line 585), in the fibre step of 12.3 (line 631), on both `*Needs:*` lines and in the supplier contracts (line 794), the normal closure N of K inside A is shown normal over ℚ by Mathlib `isNormalClosure_normalClosure` and `IsNormalClosure.normal`, "although A need not be" normal. At the pin there are two declarations of that last name in `Mathlib/FieldTheory/Normal/Closure.lean`: the root-namespace instance `isNormalClosure_normalClosure`, which requires `[Normal F L]` (so it does not apply to L = A), and the lemma `Algebra.IsAlgebraic.isNormalClosure_normalClosure`, which requires K/F algebraic and every minimal polynomial of K split in L, and is the one the route describes. An implementer who looks up the bare name finds the instance and the hypothesis that fails. Write `Algebra.IsAlgebraic.isNormalClosure_normalClosure` in the five places; the mathematics is unchanged.

## C02 — The additivity of ord_w used in 7.2(i) is cited to a base section that does not list it

The route of 7.2(i) (line 83) takes ord_w(ab) = ord_w(a) + ord_w(b) for a, b ≠ 0 from EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1. That section, as it is on main, lists the formula |x|_𝔭 = exp(−ord_𝔭(x)·step_𝔭), the value group, integrality and restriction, but not additivity. The fact is true and one line from the formula (step_𝔭 > 0 and |·|_𝔭 is multiplicative), and since ord_𝔭 is by definition Tau Ceti's `Valuation.ord` of the valuation at 𝔭, the pinned declaration `Valuation.ord_mul` (`TauCeti/RingTheory/Valuation/Discrete/Order.lean`) is exactly it; the source's proof of the same step uses a declaration of that name. So nothing is unsupported, but the citation sends the reader to a section where the statement is not. Cite Tau Ceti `Valuation.ord_mul` in the route and on the `*Needs:*` line of 7.2 (and in the Tau Ceti list of the supplier contracts).

## N01 — The second Check of 7.4 does not say in which ring 1 + 1 has no size 0

"1 + 1 = 2 has size 1 and not size 0, since 2 > 2^0" (line 134) is true in ℤ; in a ring of characteristic 2 or 3 the element 2 is 0 or −1 and has size 0. Say "in ℤ".

## N02 — A few locators and names are less exact than the rest

The locator of 7.4 (line 120) names five files and no declaration, where every other section names declarations as the Conventions promise (the count of (iii) is `Size.ncard_smallPolyValues_le` and the sum rule of (i) `Size.sum_mem_smallPolyValues_add`, both in Lib/Elimination/Ball.lean, which I opened). Mathlib's `normalClosure` is `IntermediateField.normalClosure` (10.3, 12.1, 12.3).

## Adversarial table

Values are those I computed; "src" is what the source states at the locator.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 7.1 δ(x, u), sign and (d!)² | d = 2, x = √2, u = (1, 0, 0); d = 1, x = 3 | −4/(2√2) = −√2 = 4·(−1/(2√2)); δ = −(u₀ + 3u₁) | agrees with Checks | none |
| 7.2(i)–(iv), slow sets | {1, 4 + ϑ} at 2, c = 0, r = 1; {4 + ϑ}, a = 1/4; {p + ϑp}, c = 1, r = 1/p; a = 0; ∞, {2 + ϑ} | allowed a have abs ≤ 1, velocity a; velocity 1/4 of 2-adic size 4 > 1; [1/p]₁·(p + ϑp) = (1 − ϑ)(1 + ϑ) = 1, velocity 0, unscaled velocity 1 > 1/p; a = 0 gives 0 ≤ r; abs(s′/s) = 1/2 | (iv) both directions hold, second term ≤ exp(−step)·abs(c) ≤ r; src: `isSlow_singleton_iff` same hypothesis | C02 (citation) |
| 7.3 slow evaluation | empty family; subfamily with a_i = 0; X at y = p, c = 1, a = 1/p | I = ∅ forces vel λ(1) ≤ r, so r ≥ 0 exactly; evaluation gives 1 − ϑ, velocity −1; λ(X) = p − ϑ·ord(a)·p gives [a]₁·λ(X) = ap, velocity 0 | definition equals src `HasSlowEvaluation`; Check true | none |
| 7.4(i)–(iv) | S = {y}, g = 0; n = 0 determinant; l-th derivative, d = 1 | 3 values ≤ 2^(2·1) = 4; det = 1 of size 0; n! ≤ 2^(n²), size n·g + n² = n(g + n); (d+1)! ≤ 2^((2d+1)(2d+2)) for d ≤ 8; count (2^(g+2))^((g+1)^n) | true; (iii) is src `ncard_smallPolyValues_le` with the same exponent | N01 |
| 7.7 few sums | threshold m = 50(n+1)², g′ = 8m, n ≤ 11; n = 0, m = 1, g′ = 8 | spare bits min 35 at n = 0 (20052 < 2^50); 11 > 2; sizes: 2g ≤ 8m, G = m + m·g′, (G+2)(G+1)^n ≤ (m(g′+1)+2)^(n+1) < 2^m; induction factor 2^(m+2) for x_p, 2^(m+3) for old sums | route complete; hypotheses and bound equal src `exists_sums_forall_abs_le` | none |
| 7.8 slow integer families | g = 1, 2, 3; size of Q^♯ | 9 > 8, 22 ≤ 64, 48 ≤ 512; degree g + 1, coefficients ≤ (g+1)·2^g ≤ 2^(2g+2); 50(2#V+2)² = 200(#V+1)²; 2g + 2 ≤ 4g | statement equals src `exists_isSlow` (g polynomials of size 2g, loss exp(2^(3g))) | none |
| 7.9, 7.11 construction | d = 0, …, 8 | every inequality holds (d = 1: 1800 ≤ 7776, 87 ≤ 7776, 15552 ≤ 46656, 3·6^11 = 1088391168 ≤ 6^12 = 2176782336, 31105 < 6^12); column choices (N+1)·log₂(2^(2d)+N+1) ≤ b | true | none |
| 7.10 velocity of a simple root | d = 1 by hand; (d+1)!·2^(d(d+1))·d! ≤ 2^(3(d+1)²) for d < 40; matrix T rows recomputed | T rows (a(y−j), a/γ₁, 0…), (0, 1, …, 1), binomials; first column (−ϑ·vel Z₀, 0, …); minor triangular with diagonal C(s_i, s_(i−1)); f_T a multinomial dividing s_(n+1)! | route sound; constants equal src `isSlow_of_newtonStep_le` | none |
| 7.11 Check, pole | k = F = ℚ, d = 1, x = 3, w = 3, c = 1/3, r = 1, a = 1/3 | abs(c)₃ = 3 = exp(step)·r; hypothesis at a₀ gives 3 ≤ 1, false; conclusion value abs((1/3)(−1))₃ = 3 > 1 | negative control correct | none |
| 7.13 | d = 2, x = √2, u = (−2, 0, 1); deg μ > d | ν = X² − 2, δ = 0, u ≠ 0, excluded by z_(a₂) = 1; deg ν ≤ d < deg μ forces ν = 0 | true without a bound on [F:k], as stated | none |
| 7.14 heights | x = 0, d = 1, f = 2a₁; x = 2 | z = 2, h = log 2 > 0 = bound at H = 0; log 2 ≤ 3g; chain g(n+1)·log 2 + g·n·h(x) ≤ g(d + 1 + dH) ≤ g(2d+1)H | H ≥ 1 needed and present; bound equals src `absLogHeight₁_derivativeMinor_le` | none |
| 8.1 relative minima | ℚ; 1 + √3 in ℚ(√3); 2; 1 + i | ±1; norm −2, units (2+√3)^k miss (1.366, 2.732); 1 below 2 and below √2 | Checks true | none |
| 8.2, 8.3 | m = p²; K = ℚ, d = 1, α ∈ ℤ, p ∣ α, p ∤ m | abs(c)₂ ≤ 2 > 2^(1/e); abs(u₀/α) ≤ p and abs(α) ≤ 1/p give abs(u₀) ≤ 1; exp(G_d − R₀) < 1 | squarefree needed and present | none |
| 8.4 count of α | d = 0; coordinates 1 + g_d < σ(s); Σ η = #ι·σ(s) ≤ σ(s)² ≤ σ(s+1); x = d·2^(2σ(s+1)) ≤ 2^(σ(s+26)) | empty set; T₄(σ(s+27))·exp(H/σ(s)) | base §6.3 applies (g = σ(s), #ι ≤ σ(s), η ≥ 0, H ≥ 0); src has s + 27 and "velocityLoss d < σ s" | none |
| 9.1 generating relative minimum (headline) | ℚ; ℚ(√2), w₀ = +√2; ℚ(√−5), k = ℚ; ℚ(i), k = ℚ; box volume | Y = e, α = ±1; Y(w₀) = e²√8 = 20.9, minimum 3 + 2√2 (5.83, conjugate 0.17; norm-2 elements have values 3.41, 8.24), h = 0.881 ≤ 1.520; minima ±1 do not generate; Y(w₀) = e√2 = 3.84; ∏Y^mult = e^(m₀)·abs(D)^(1/2) > (2/π)^(r₂)·abs(D)^(1/2) | true; hypothesis on k necessary; Lean statement equal to README | none |
| 10.1 root discriminant (headline) | L = K; ℚ(ζ₈)/ℚ(i), S = {(1+i)}; ℚ(√2); ℚ(√p), m = 1 | 0 ≤ 0; 2·log 2 ≤ 2.5·log 2, relative different norm 256/16 = 16, exponent 4 ≤ 1 + 4; exponent 3 = 1 + 2; (log p)/2 > 12 | true; tame part (n−1)/(n[K:ℚ]) ≤ 1/[K:ℚ], wild part ≤ log lcm | none |
| 10.2 l-th roots | ℚ(i) (z = −1, l = 2); ℚ(√3); ℚ(√12); ℚ(i)(√2) | ramified at 2 ∣ l; ord₃ = 1; orders even except at 3; ord_(1+i)(2) = 2 but residue characteristic 2 | hypotheses necessary; reduction to the v-unit case correct | none |
| 10.3(c) intermediate fields | L = k; ℚ(√2, √3); ℚ(ζ₇); 𝔽_p(s, t) | 1 ≤ 2; 5 ≤ 16; 4 ≤ 64; infinitely many | true; separability needed; Tau Ceti's multiquadratic dictionary exists (`Multiquadratic/Subfield/Lattice.lean`) | none |
| 11.1(a) | σ = m = 2; R₀ = σ(s+10) | 30.7 ≤ 44.4; 1280 ≤ 2048; 32σ³(2σ+1)·log m ≤ H; exp(H/R₀) = m^(1/σ(s)); 8.4 at level s + 10 gives s + 37 | true; src has s + 37, m ≥ 2 | none |
| 11.2, 11.3 (headline) | d = 0, …, 199; d = 0, 2; U(2, m), m = 1, 2, 3, 6, 30 | 2(4d+4)^(8d+8) ≤ 2^((d+1)(d+79)), spare ≥ 62 bits (d ≤ 60); 79 + 1521 = 40², 243 + 1521 = 42²; 1, 4, 2, 8, 16 | true; constant equals src `cardLE_unramifiedOutside_explicit` | none |
| 11.4 | n = 0, l = d′ = 2 | 8·65536 > 65536; l(l+1) ≤ (d′+40)² | n ≥ 1 needed and present | none |
| 12.1 index and ramification | cubic of disc 49; x³ − x − 1; ℚ(∛2) | floorRoot 2 49 = 7; transposition, 23¹; floorRoot 1 108 = 108; ind ≤ n − Σf = Σ(e−1)f | true | C01 (name) |
| 12.2(b) | a = 1; D = 1; C from m = 1 | X^(1+ε); only ℚ; C ≥ 0; ≤ X^(1/a) moduli, each ≤ C·X^ε (ε ≥ 0) | true; ε ≥ 0 present as in src | none |
| 12.3(c) torsion (headline) | ℚ; ℚ(√−5), l = 2; ℚ(√−105), l = 2; l = 3 | 1 ≤ l^l; z = 2, M = K(√2), unramified outside 40; 8 classes > l^l = 4 in the compositum; K(y²) = K(y) | true; fibre bound l^([M:K]) ≤ l^l | C01 (name) |
| 13.1(a), 13.2(b), 13.3(c) | d = 0, 1; counts in degree ≤ 2 | empty, {ℚ}; 2^r ≤ 2^(2^n)·m^(1/n); pairs first at 8; 6, 61, 607, 6086 fundamental discriminants ≠ 1 up to 10, 10², 10³, 10⁴ | equal to the source's three propositions (hypotheses n, m, D ≥ 1, X ≥ 1; constant T₄((n+1)^(2^((d+40)²)))) | none |
| 13.4, 13.5 (headlines), 13.6 | a = 1; l = 1; −15, −84, −420, −5460; −23, −3299 | 13.3; 1; 2, 4, 8, 16 (t = 2, 3, 4, 5 primes); 3, 9; 45² = 2025, 47² = 2209; l^(l+1)·A(dl, n) ≤ A(dl+1, n) | true; quantifier order of 13.6 as in the source | none |
| Lean definitions | 11 repeated definitions against the base's file; `embeddingIndex`, `fieldsUnramifiedOutside` against base §§1.1, 1.2 | 11 of 11 textually identical; orbits of the cyclic group of τ ↦ γ∘τ; `Algebra.IsUnramifiedIn (𝓞 K) (span {p})` for p ∤ m | "same values" holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1, 7.4, 7.11, 7.13 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes, on main | yes: size of a polynomial and of an element, sum (max + 1) and product rules, renaming | |
| 7.2, 7.11, 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | yes for the value group, integers, integrality and restriction (ord_w = e·ord_q); additivity of ord is not listed | C02 |
| 7.11, 7.12, 7.13, 8.2, 8.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes: 𝒯_g(y; S), items (i), (ii), (v) | |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.5 | yes | yes: Λ_x and (i), the simple pole | |
| 8.3, 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.7 | yes | yes: R(g, C, η, H) | |
| 11.3, 11.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.8 | yes | yes: (i), (iii) for X ≥ 2, (v) | |
| 8.4, 11.1, 11.2, 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes: (i)–(iv) | |
| 8.4, 11.1, 11.2, 11.3, 13.1, 13.2, 13.3, 13.4, 13.5, 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes: the proposition 𝒮 | |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §6.3 | yes | yes, under the layer's hypotheses #ι ≤ σ(s), g ≤ σ(s), which 8.4 meets | |
| 12.1, 12.2, 13.3, 13.4, 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes: ind(K, γ), Ind(a), Ind(1) for every field | |
| 8.2, 10.1, 10.2, 11.1, 11.2, 11.3, 11.4, 12.1, 12.2, 12.3, 13.1, 13.2, 13.3, 13.4, 13.5, 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes: (i), (ii), (iii), with A(d, 0) = 65536 | |
| 10.3, 12.2 | ArithmeticStatisticsPartI §0.7 | yes | yes: embedded number fields | |
| 12.3, 13.5, 13.6 | ArithmeticStatisticsPartIV §3.1 | yes | yes: h_m(K) = #{c : c^m = 1} | |
| Layer 10 opening, contracts | ArithmeticGaloisDuality §R02.3.1 | yes | yes: the convention with `Algebra.IsUnramifiedIn`, and roots of S-units | |
| Checks of 11.3, 13.3 | ArithmeticStatisticsPartV §3.3 | yes | yes: quadratic fields and fundamental discriminants | Checks only |
| Check of 13.5 | ImaginaryQuadraticClassNumber §§1.3, 2.3 | yes | yes: reduced forms; h(D) ≤ (w_D/2)·√abs(D)·(1 + log abs(D))/π | Checks only |
| scope | ExplicitNumberFields §0.7; NumberFieldArithmetic §6.4 | yes | yes: Serre's bound; exact tame and wild exponents | not used by a route |

Dependency check: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1871f3adfe78`. No citation of a roadmap later in the merge order, none of the roadmaps that may not be cited, no gap; the one planned supplier statement (the further rules for sizes) is 7.4, with its sentence saying it belongs with the base's §2.2, and it restates nothing of that section (the base has the two-term sum and product rules and finiteness; 7.4 has 2^k terms, determinants, the explicit count and coefficients).

Overlap check: read EffectiveCountsOfNumberFieldsAndClassGroupTorsion, NumberFieldArithmetic, EffectiveBoundsPartII, SubspaceTheorem, ArithmeticTensorPrices, ExplicitConsequencesOfAbcPartII, ContinuousRankLatticesAndFiltrationsPartIII; nothing shared (the base hands derivative minors, relative minima, the discriminant bound and the counts to this roadmap in its scope section; EffectiveBoundsPartII owns Couveignes's unconditional count, a different statement).

Source independence: 16 passages compared with 1 source (LSABC26, 12 files), none shared beyond forced phrases of at most 5 words; largest share LSABC26, 35 of 35 locators; contents compared with LSABC26's file tree: independent (the order 7 → 8 → 11 → 13 is forced by the needs of 8.2–8.4 on 7.11–7.14, of 11.1 on 8.3, 8.4, 9.1, 10.1, and of Layer 13 on 11.3 and 12.2, 12.3).

Research link: the headline counts are the statements on fields unramified outside m, discriminant multiplicity, Malle's upper bound (Malle 2002) and l-torsion of class groups that the Lean developments of Alpöge et al. with Claude (2026) and Sernau with Claude (2026) prove; rests on LSABC26 Statements.lean and the README's consumers section.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The headline targets (counts with the constant A(d, n), torsion bound) and the central notions (derivative minors, arithmetic derivation, slow sets) are carried only by LSABC26, a GitHub Lean repository, unrefereed by its own README; no refereed source is cited. Maintainers' decision 1 names the release LSABC26 rewrites; its files read here prove field and torsion counts with a five-exponential constant and show none of these notions; decision not applied.

## Verified sound

- Elaboration: `lake env lean` on `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/Suggested.lean` gives seven `sorry` warnings and nothing else. No `set_option`, no sorried data, no `lemma`, imports are Mathlib and Tau Ceti modules that exist at the pins.
- One-tactic probe on all seven sorried theorems (`rfl`, `simp`, `infer_instance`, `decide`, `trivial`, `exact?`): none closes. No padding.
- Headline theorems of the Summary: 9.1, 12.3, 11.3, 13.5 and 13.4 are all stated, with 10.1 and 13.2 besides; the module docstring names none as not statable, correctly.
- All 25 declarations of the Lean file appear in the README, and every backticked name the README gives as its own is declared. The 11 definitions repeated from the base are identical to the base's file on main.
- The roughly 90 Mathlib and Tau Ceti names of the README resolved at the pins (files opened for the ambiguous ones), among them `Nat.lcmUpto` (`Mathlib/NumberTheory/Chebyshev.lean`), `Nat.lcmUpto_le_four_pow`, `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, the wild bound in `TauCeti/NumberTheory/NumberField/LocalGlobal/Different/Wild.lean`, `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_valuation_eq_one`, `NumberField.mixedEmbedding.convexBodyLT_volume` and `exists_ne_zero_mem_ringOfIntegers_lt`; one resolves to the wrong declaration (C01).
- Sampled locators, all read: 7.2 (TangentLifting/Defs.lean, lines 76–158), 7.3 (MovingSpaces.lean, lines 194–228), 7.4 (Elimination/Ball.lean, lines 225 and 280), 7.7 (FewCombinations.lean, lines 105–134), 7.8 (SlowFamilies.lean, lines 89–159), 7.14 (RootVelocity/Main.lean, lines 261–266), 8.4, 11.1 (UnramifiedOutside.lean, lines 838–844 and 924–930), 9.1 (SmallGenerator.lean, lines 30–67), 10.3 (Kummer.lean, lines 48–51), 12.2, 12.3 (FieldCounts.lean, lines 59–157; Kummer.lean, lines 99–156), 13.1–13.3 (Statements.lean, lines 742–795). Each declaration exists under the cited name and the README's hypotheses and constants agree with it; where the README is more general (9.1 for any k, 10.3 without an ambient Galois extension, A arbitrary) it says so and gives its own route. The author flagged no locator as unverified.
- Numerical Checks recomputed exactly: 7.7, 7.8, 7.9, 7.11 (d ≤ 8), 11.1, 11.3, 13.3 and the quadratic counts of 11.3 and 13.1.
- Duplication by object: no relative minima, derivative minors or slow sets in the pinned libraries or in another roadmap; no bound of the root discriminant under restricted ramification and no 2^([L:k]) bound for intermediate fields at the pins; 10.2 is a stated variant of the Tau Ceti declaration it reduces to.
- Downstream use: class-group torsion (13.5), 5 clauses: 𝒮 → base §3.1 and `ShortTangentStatement`; number field of degree ≤ d → Mathlib; #Cl(K)[l] → ArithmeticStatisticsPartIV §3.1, Mathlib `ClassGroup`; B(d, l, n) → base §1.2, `fieldCountConstant`; abs(disc K)^(1/n) → Mathlib `NumberField.discr`. Stated in Lean; it elaborates with no further hypothesis.
- Downstream use: Malle's upper bound (13.4), 6 clauses: 𝒮 → base §3.1; embedded fields in A → ArithmeticStatisticsPartI §0.7, `embeddedFields`; abs(disc K) ≤ X → `embeddedDiscr`; Ind(a) → base §1.1, `SatisfiesIndexCondition`; A(d, n) → base §1.2; exponent 1/a + 1/n → 11.3 with 12.2. Stated in Lean. The reading of Ind(a) on a Galois group, which the weak Malle bound of ArithmeticStatisticsPartV §3.9 needs, is said by the README to lie outside it and to be planned for the third part, which is a design on the board.
- Downstream use: fields unramified outside m (11.3), 4 clauses: 𝒮; U(d, m) → base §1.2, `fieldsUnramifiedOutside`; A(d, n); m^(1/n). Stated in Lean.
- `metadata.toml` has `topic = "math.NT"` and `core = true`, as a number-theory roadmap should. No machine path, pull-request number or process narrative in the README, the Lean file or the manifest.

## Not verifiable

- The proposition 𝒮: the README plans no proof and I checked none; every conditional statement was checked as an implication from it.
- The 2-ranks and class groups quoted in the Check of 13.5 at −5460 and −3299 were checked by genus theory (number of ramified primes) and against the standard tables from memory, not recomputed from reduced forms.
- The count 32, 64 of U(2, m) at m = 210, 2310 was confirmed by the formula 2^(r+2) and not by enumeration; the enumeration was done for m = 1, 2, 3, 6, 30.
- Akhtari–Vaaler–Widmer (2023) and Voronoi (1896), which the source names for relative minima, were not read; the README does not cite them.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: the sole source LSABC26 (lsernau/abc-lean) is unrefereed and rewrites the release decision 1 names; that release's project 11 proves the counts with a five-exponential constant. Does the decision cover this roadmap, as for its base?
- Scope: every count of 8.4, 11.1–11.3 and 13.1–13.6 assumes the proposition 𝒮 of the base's §3.1; the README says no roadmap plans its proof.
- Scope: LSABC26 Lib/NumberField/House/SmallGenerator.lean (lines 20–21) names Akhtari–Vaaler–Widmer 2023 and Voronoi 1896 for relative minima; the README cites neither, and neither was read here.
- Licence: LSABC26's README (line 134) and NOTICE state Apache-2.0, copyright Anthropic PBC, statements adapted from the release of Alpöge et al.; `sources.toml` records the repository as an author's page.
- Licence: `IsRelativeMinimum` in `Suggested.lean` has the name and three clauses of `NumberField.IsRelativeMinimum` in LSABC26 Lib/NumberField/House/SmallGenerator.lean; the first Check of 7.2 instantiates the example in the source's docstring of `IsSlow`.
- Personal mathematics: no author of the roadmap was named to me; the source's owner and credited authors are Sernau and Alpöge et al., with Claude.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5150bd7b5c07dc096b34fd21ee4678e7fee2608b", "job": "REV-PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
