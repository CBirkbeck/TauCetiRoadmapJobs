<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40734#issuecomment-7902518690 -->
Red team round 2 pass a (claude) of f57327f

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. Every headline target (9.1, 10.1, 11.3, 12.3, 13.1–13.6) and the central notions (relative minima, derivative minors, slow sets) are carried only by LSABC26, a Lean repository (GitHub lsernau/abc-lean, 2026) that its own README calls a rewriting of the release of Alpöge et al.; no refereed source is cited. Decision 1 names that release, not the rewriting, and the release was not read in this pass, so the decision is not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 1 source (LSABC26, in 7 of its files: the definitions of 7.1, 7.2, 7.11 and 8.1, the first Check of 7.2, the statements of 7.13, 7.14, 8.3, 10.1, 12.1 and 12.3, the routes of 8.2 and 9.1, the docstrings of `IsRelativeMinimum` and of the three Layer 13 theorems of `Suggested.lean`), none shared beyond formulas and phrases of at most five consecutive words; largest share LSABC26, 35 of 35 locators; contents compared with LSABC26's folder tree (it has no table of contents): independent. Layer 7 merges its folders New/Vojta/TangentLifting, New/Vojta/RootVelocity and Lib/Elimination, Layer 8 mixes Lib/NumberField/House with New/Corollaries/FieldCount, and the order 7 → 8 → 11 → 13 is forced by the needs lines (8.2 needs 7.11 and 7.12; 11.1 needs 8.3, 8.4, 9.1 and 10.1; 13.1–13.6 need 11.3 and 12.2 or 12.3).

**Research link:** Layer 13 states, given 𝒮, ε-bounds for class-group l-torsion and for fields of given discriminant, and Malle's upper bound over ℚ, which LSABC26 Statements.lean attributes to Brumer–Silverman, Duke, Zhang, Ellenberg–Venkatesh and Malle (2002); Layer 9 follows Akhtari–Vaaler–Widmer (2023), named in its SmallGenerator.lean. This rests on the source's docstrings, read here; the papers were not read.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline target is carried only by an unrefereed Lean repository, a rewriting of the release that maintainers' decision 1 names. The nine remarks of round 1 are all repaired at this head, and no repair introduced an error. The full pass was run again: all 837 lines of `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md` and all 323 lines of `Suggested.lean` were read, every route of Layers 7–13 was recomputed, every numerical Check was recomputed (the two that round 1 left open included), the cited sections of the base and of the other suppliers were opened on main, and 18 files of the source were fetched and compared. No finding. Two format notes, neither blocking.

Source independence: 14 passages compared with 1 source (LSABC26, in 7 of its files: the definitions of 7.1, 7.2, 7.11 and 8.1, the first Check of 7.2, the statements of 7.13, 7.14, 8.3, 10.1, 12.1 and 12.3, the routes of 8.2 and 9.1, the docstrings of `IsRelativeMinimum` and of the three Layer 13 theorems of `Suggested.lean`), none shared beyond formulas and phrases of at most five consecutive words; largest share LSABC26, 35 of 35 locators; contents compared with LSABC26's folder tree (it has no table of contents): independent. Layer 7 merges its folders New/Vojta/TangentLifting, New/Vojta/RootVelocity and Lib/Elimination, Layer 8 mixes Lib/NumberField/House with New/Corollaries/FieldCount, and the order 7 → 8 → 11 → 13 is forced by the needs lines (8.2 needs 7.11 and 7.12; 11.1 needs 8.3, 8.4, 9.1 and 10.1; 13.1–13.6 need 11.3 and 12.2 or 12.3).

Research link: Layer 13 states, given 𝒮, ε-bounds for class-group l-torsion and for fields of given discriminant, and Malle's upper bound over ℚ, which LSABC26 Statements.lean attributes to Brumer–Silverman, Duke, Zhang, Ellenberg–Venkatesh and Malle (2002); Layer 9 follows Akhtari–Vaaler–Widmer (2023), named in its SmallGenerator.lean. This rests on the source's docstrings, read here; the papers were not read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. Every headline target (9.1, 10.1, 11.3, 12.3, 13.1–13.6) and the central notions (relative minima, derivative minors, slow sets) are carried only by LSABC26, a Lean repository (GitHub lsernau/abc-lean, 2026) that its own README calls a rewriting of the release of Alpöge et al.; no refereed source is cited. Decision 1 names that release, not the rewriting, and the release was not read in this pass, so the decision is not applied.

## Round 1 remarks at this head

Round 1 had no finding; its two passes gave seven small corrections and three format notes, nine distinct items. Each is checked below against the head.

- **Pass a, C01 (the Layer 7 example is degenerate): repaired.** The example now ends "Here the bound holds trivially: X_(a_0) + 2 is a relation of z of size 2 and z_(a_1) = 0, so u_(a_0) = u_(a_1) = 0 (§2.3 of the base) and δ(√2, u) = 0. Over k = ℚ a coordinate u_(a_i) can be nonzero only if μ_i = p/q in lowest terms has abs(p) + abs(q) > 2^(g_d) …". Recomputed: X + 2 has degree 1 and coefficients adding up to 3 ≤ 2², so size 2 ≤ g_2; q·X − p has derivative q·u_(a_i) along u with q ≠ 0, and size g_d as soon as abs(p) + abs(q) ≤ 2^(g_d). Both added sentences are true.
- **Pass a, C02 and pass b, C03 (the Checks of 7.4 name no ring): repaired.** The Checks now read "In R = ℤ[y], over the one-element set S = {y}, the elements of size 0 are −1, 0 and 1" and "in R = ℤ, over S = ∅, 1 + 1 = 2 has size 1 and not size 0, since 2 > 2^0. In a ring of characteristic 2 or 3, 2 equals 0 or −1 and has size 0." Values: three elements against the bound 2^((0+2)·1) = 4; in 𝔽₂, 2 = 0; in 𝔽₃, 2 = −1. True.
- **Pass a, C03 (ArithmeticGaloisDuality §R02.3.1 listed as used): repaired.** The contract entry now says the section is "cited for comparison only, as Layer 10 writes that notion directly with Mathlib's predicate and uses nothing of the section". Opened on main: the section states the convention ∀ v ∉ S, `Algebra.IsUnramifiedIn (𝓞 L) v.asIdeal`, with no wrapper predicate, which is the hypothesis of 10.1 word for word. No needs line cites it, consistently.
- **Pass a, C04 (13.2 in the Lean file): repaired.** The module docstring now says "README 13.2 follows from 11.3 in a few lines (a field with `|disc K| = D` is unramified outside `D`) and is stated for itself", and the README's paragraph on formal statements says the same. The deduction is right (p ∤ D gives p ∤ disc K, hence unramified) and is not a one-step consequence: it passes through `embeddedDiscr` and Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`.
- **Pass a, N01 (two lists of headlines): repaired.** The README now names "the headline theorems of the Summary, 9.1 …, 11.3 …, 12.3 …, 13.4 … and 13.5 …, and two further end theorems, the discriminant bound 10.1 … and the count 13.2"; the Lean docstring has the same split.
- **Pass a, N02 ("a kept variant"): repaired.** Scope and ownership reads "10.2, a variant of Tau Ceti's statement for a radicand that is a unit at v".
- **Pass b, C01 (additivity of the order cited to a section without it): repaired.** The route of 7.2(i) now cites "(at a prime, Tau Ceti `Valuation.ord_mul`, the valuation at the prime vanishing only at 0)", and the needs line of 7.2, the Dependencies of Layer 7 and the Tau Ceti contracts name it. The declaration exists at the pin in TauCeti/RingTheory/Valuation/Discrete/Order.lean; the route treats a = 0 or b = 0 apart, as its hypotheses require (ord(0·2) = 0 ≠ 1 = ord(2) at 2).
- **Pass b, C02 (the 2-torsion formula attributed to forms): repaired.** The Check of 13.5 now cites Tau Ceti `TauCeti.Multiquadratic.natCard_classGroup_sq_eq_one_eq_two_pow` for #Cl(K)[2] = 2^(t−1), keeps ImaginaryQuadraticClassNumber §1.3 for the forms, and cites its §3.6 for class number one. The declaration exists at the pin (TauCeti/NumberTheory/Multiquadratic/Quadratic/AmbiguousClassNumber.lean); §3.6 on main exports the nine discriminants. Recomputed from reduced forms with composition: (h, #Cl[2]) = (2, 2), (4, 4), (8, 8), (16, 16) at −15, −84, −420, −5460, with 2, 3, 4, 5 ramified primes.
- **Pass b, N01 (a comment line beginning with `class`): repaired.** The section comment of Layer 12 in `Suggested.lean` now breaks before "and class-group torsion -/".

No repair changed a declaration: the eleven repeated definitions of the base are still equal, token for token, to those of `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/Suggested.lean` on main.

## Findings

None.

## N01 — The size rules of 7.4 are said to belong to the base's Layer 2, and the base is on main

Section 7.4 and the scope paragraph say that the rules "belong with" EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 and are stated here in a section of their own. That roadmap is on main, where its Layer 2 ends with 2.9, so the general rules (i)–(iii) and the first sentence of (iv) would also fit there as a section 2.10, cited from 7.7–7.9 and 7.11. As it stands nothing is unowned and every citation of 7.4 resolves; the second sentence of (iv), on the derivatives of X − j and of Σ a_i·X^i, is special to this roadmap in either case.

## N02 — "Tau Ceti supplies absolute heights" (Summary, line 14; scope list, line 780), while the height itself, `NumberField.absLogHeight₁`, is Mathlib's, as the contracts list says (line 796); Tau Ceti supplies the lemmas on it (`NumberField.absLogHeight₁_eq_div` and the others of line 800). "the lemmas on absolute heights" would match the contracts.

## Declarations of Suggested.lean (25)

No section `variable`; every binder stands in its own signature. The elaborated types supplied for this head were read against the README; no Lean was run in this pass.

| declaration | context and binders | values computed | against the README |
|---|---|---|---|
| `placeOrd`, `placeStep`, `placeAbs`, `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight`, `logTangentNorm`, `IsShortAt`, `HasShortFamily`, `ShortTangentStatement` | `[Field F] [NumberField F]`, `[Fintype ι]` where used; 𝒮 quantifies over `Type` | compared mechanically with the base's file on main: 11 of 11 bodies and signatures equal | "with the same values" holds |
| `embeddedFields` | `[Field A] [CharZero A]` | d = 0: empty (finrank ≥ 1); d = 1: {⊥} | Conventions |
| `fieldsUnramifiedOutside` | the same | m = 1, d ≥ 1: {ℚ}; U(2, 2) has 4 elements; m = 0: no condition | base §1.2 |
| `embeddedDiscr` | real body, junk 0 only at infinite degree, excluded by `embeddedFields` wherever used | ⊥ ↦ 1 | Conventions |
| `embeddingIndex`, `SatisfiesIndexCondition` | `Gal(A/ℚ)` acting by `AlgEquiv.arrowCongr` | ℚ(√2), γ moving √2: 2 − 1 = 1; identity: n − n = 0; a = 1: always true, since an index is 0 or ≥ 1 | base §1.1 |
| `fieldCountConstant` | naturals | parses as tower 4 of (n+1)^(2^((d+40)²)); n = 0: 65536 | A(d, n) |
| `IsRelativeMinimum` | `[NumberField K]` | units: yes; 2 ∈ ℚ: no (β = 1) | 8.1 |
| `exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le` | φ : K →+* ℂ, k : IntermediateField ℚ K, hypothesis "w₀ not real ⇒ some x ∈ k with Im φ(x) ≠ 0" | K = ℚ: α = ±1, h = 0 ≤ 1; ℚ(√−5), k = ⊥: hypothesis false, as it must be (the relative minima are ±1) | 9.1, first paragraph, same generality |
| `log_rootDiscr_le_of_isUnramifiedIn_of_not_mem` | `[Algebra K L]`, S a `Finset` | L = K, S = ∅: 0 ≤ 0 + 0 + log 1; ℚ(ζ₈)/ℚ(i), S = {(1+i)}: 1.386 ≤ 0.693 + 0.347 + 0.693 | 10.1 |
| `finite_and_ncard_fieldsUnramifiedOutside_le` | `[IsAlgClosed A] [CharZero A]`, 1 ≤ n, 1 ≤ m | d = 0: 0 ≤ …; m = 1: 1 ≤ A(d, n) | 11.3 |
| `card_pow_eq_one_classGroup_le_pow_mul_ncard` | A and K in separate universes, 1 ≤ l | K = ℚ, l = 1: 1 ≤ 1·#U(1, 1) = 1; the modulus l·abs(disc K) ≥ 1, so the set is finite and `ncard` is not a junk 0 | 12.3 |
| `finite_and_ncard_embeddedFields_discr_eq_le` | 1 ≤ n, 1 ≤ D | D = 1: {ℚ}; D = 8, d = 2: 2 fields | 13.2 |
| `finite_and_ncard_satisfiesIndexCondition_le` | 1 ≤ a, 1 ≤ n, 1 ≤ X, real exponent 1/a + 1/n | a = 1: all fields with abs(disc) ≤ X; a = 2, d = 2: only ℚ | 13.4 |
| `card_pow_eq_one_classGroup_le_fieldCountConstant` | finrank ≤ d, constant at d·l + 1 | l = 1: 1 ≤ A(d+1, n)·abs(disc)^(1/n); d = 0: no K | 13.5 |

Headline theorems of the Summary: 9.1, 12.3, 11.3, 13.5 and 13.4. All five are stated, with 10.1 and 13.2; the docstring says that every headline is statable. None follows from the pinned libraries or from another declaration of the file in one step: 13.2 needs the passage through `embeddedDiscr` and the discriminant criterion, 13.4 needs 12.1, 13.5 needs 12.3 and 11.4. No padding.

## The adversarial pass

"base" is EffectiveCountsOfNumberFieldsAndClassGroupTorsion on main.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, degree parameter | d = 0, 1, …, 8 | d = 1: t = 6, t^6 = 46656, g_1 = 6^12 = 2176782336; d < t^6 < g_d < G_d | true | none |
| 7.1 | d = 2, x = √2, u = e_(a_0); x = 3, d = 1; d = 0 | −4/(2√2) = −√2 = 4·(−1/(2√2)); −(u_0 + 3u_1); p(x + ϑy) = μ(x) + ϑ(μ′(x)y + (d!)²ν(x)) | true | none |
| 7.2 (i)–(iv) and Checks | a = 0; a = 1/s; s = 0; {1, 4+ϑ} at 2; {p+ϑp}, c = 1, r = 1/p; {2+ϑ} at ∞ | vel([a]_c(s+ϑs′)) = as(s′/s − c·ord s) + as·c·ord(as); second term ≤ exp(−step)·abs(c) ≤ r; abs_2(1/4) = 4; [1/p]_1·p(1+ϑ) = (1−ϑ)(1+ϑ) = 1; largest a = 1/2 | true | none |
| 7.3 | empty family; X at y = p, c = 1 | λ(1) = 1 + ϑb needs abs(b) ≤ r, so r ≥ 0; evaluation at p, a = 1/p: velocity −1; λ(X) = p − ϑ·ord_p(a)·p: [a]_1·λ(X) = ap, velocity 0 | true | none |
| 7.4 (i)–(iv) | n = 0, 1; g = 0; l-th derivative | n! ≤ 2^(n²); C(n+g, g) ≤ (g+1)^n monomials, 2^(g+1)+1 ≤ 2^(g+2) coefficients; Σ_(i=l..d) i!/(i−l)! = (d+1)!/((l+1)(d−l)!) ≤ (d+1)! ≤ 2^((2d+1)(2d+2)) | true | none |
| 7.5 | n = 1; κ not injective | pos(v) = y·pos N·adj(pos N)/γ = y; entry at κ(l) is [x_l/γ]_c·Δ_κ, of position x_l; the chosen κ is injective as pos Δ_κ ≠ 0; n terms ≤ r | true | none |
| 7.6 | ι = ∅, N = 0; y = 0 | row (1, [η]_c); y = 0: l₀ = 0, η = 1; positions ∏a_i·pos p_i(y) and y^l/y^(l₀), all ≤ 1 | true | none |
| 7.7 (i)–(iii) | n = 0, m = 1, g′ = 8; thresholds n ≤ 11 | 11 > 2; m(g′+1)+2 ≤ 9m² for m ≥ 2; at n = 0: 20052 < 2^50, 35 bits spare; n = 1: 163; n = 2: 388; fewer than 2^(m+1) terms M(β′); x_p ≤ 2^(m+2)ρ, u_i⁰ ≤ 2^(m+3)ρ | true | none |
| 7.8 | g = 1, 2 | 9 > 8; 22 ≤ 64; Q^♯: degree g+1, coefficients ≤ (g+1)·2^g ≤ 2^(2g+2); χ(Q^♯) = vel(α̂)·pos ψ(Q) + pos(α̂)·vel ψ(Q); 50(2#V+2)² = 200(#V+1)²; 2^x ≤ exp(x) | true | none |
| 7.9 | d = 1 family of 7.11 | (N+1)(n_ι g + N + 1) and (N+1)(n_ι + N + 1) both ≤ the hypothesis (N+1)(n_ι(g+1) + N + 1); 2^(n_ι)+N+1 ≤ 2^(n_ι+N+1); 1800 ≤ 7776; 3·29 = 87 ≤ 7776 | true | none |
| 7.10 | n = 0 (T of order 2); d = 1; rows i = 0, 1, ≥ 2 | rows (a(y−j), a/γ_1, 0, …), (0, 1, …, 1), C(s_m, s_(i−1)); T_(i,0) = C(0, s_(i−1)) = 0 for i ≥ 2, so the first column is (−ϑ·vel Z_0, 0, …); minor triangular with diagonal C(s_i, s_(i−1)); f_T = s_(n+1)!/∏(s_i − s_(i−1))!; vel E(x̂) = d!·θ; n + 2 + 3(d+1)² ≤ 4(d+1)² | true | none |
| 7.11 | d = 0 (vacuous); d ≤ 8 exactly; k = F = ℚ, x = 3, w = 3, c = 1/3 | 3·6^11 = 1088391168 ≤ 6^12; (2d²+2)^(2d+1)·t^5 ≤ t^(4d+7); v_f/z_f − c′·ord_w(z_f) = (d!)²(u_f/z_f − c·ord_q(z_f)); 2^(4b+1) + d! ≤ 2^(g_d+1) ≤ G_d; conclusion fails at a = 1/3 with value 3 > 1, and the hypothesis at a_0 gives abs_3(c) = 3 > 1 | true | none |
| 7.12 | c = 0; x = j; a = 1 | c′ = 0; abs(aδ) bounded for all a, so δ = 0; abs(δ) ≤ r | true | none |
| 7.13 | deg μ > d; u = (−2, 0, 1) at √2 | deg ν ≤ d < deg μ; ν = X² − 2 gives δ = 0 with u ≠ 0, excluded by X_(a_2) − 1 | true | none |
| 7.14 | x = 0, minor 2a_1; x = 2 | log 2 against the bound 0 at H = 0; g(n+1)·log 2 + g·n·h(x) ≤ g(d + 1 + dH) ≤ g(2d+1)H for H ≥ 1 | true | none |
| 8.1 | units; ℚ; 1+√3; 2; 1+i | norm −2; 1.366 < 3.732^k < 2.732 has no k | true | none |
| 8.2 | p ∤ m; p ∣ m; m = p², p = 2; K = ℚ, α ∈ ℤ | abs(c) ≤ p = exp(step); abs(0 − c·1) ≤ 1; abs_2(2c) ≤ 1 gives abs_2(c) ≤ 2 > 2^(1/e); abs(u_0) ≤ p·abs(α)_p ≤ 1 when p ∣ α | true | none |
| 8.3 | K = ℚ, α = ±1; ℚ(√3), α = 1+√3 | w(δ) ≤ exp(G_d − R₀)·w(α) < w(α); P_6(1+√3) = (6, −2, −2, 1, …) from X² − 2X − 2 | true | none |
| 8.4 | transcendental α; #ι | 1 + g_d ≤ G_d < σ(s); Σ η ≤ σ(s)² ≤ σ(s+1); d·2^(2σ(s+1)) ≤ 2^(3σ(s+1)) ≤ 2^(σ(s+26)) | true | none |
| 9.1 | ℚ; ℚ(√2); ℚ(√−5), k = ℚ; ℚ(i), k = ℚ | ∏Y^mult = e^(m₀)·abs(D)^(1/2) > (2/π)^(r₂)·abs(D)^(1/2), from Mathlib's bound 2^(n−r₂)·abs(D)^(1/2) and volume factor 2^(r₁)π^(r₂); Y(w₀) = e²√8 = 20.9; norm < 5.83·0.368 = 2.14, candidates 1+√2 (conjugate 0.414), 2+√2 (0.586), minimum 3+2√2; h = 0.881 ≤ 1.520; e√2 = 3.84 | true | none |
| 10.1 | ℚ(ζ₈)/ℚ(i); ℚ(√2); m = 1 with ℚ(√p) | Σ(e−1)f ≤ n−1; wild part [L:ℚ]·log lcm(1..n); 256 = 4²·16, 𝔇 = P⁴, 4 ≤ 1 + 4; 3 = 1 + 2; log p/2 > 12 for p > e^24 | true | none |
| 10.2 | z = −1, 3, 12, l = 2; z = 0; K = ℚ(i), z = 2 | ℚ(i) ramified at 2 only; ord_3(12) = 1; ord_(1+i)(2) = 2; x = y/u with x^l a v-unit | true | none |
| 10.3 | ℚ(√2, √3); ℚ(ζ₇); inseparable | 5 ≤ 16; 4 ≤ 64; infinitely many | true | none |
| 11.1 | σ = m = 2; general σ, m ≥ 2 | 30.69 ≤ 44.36; margin (32·log 2 − 14)σ − log 2 − 2 = 8.18σ − 2.69 > 0; 1280 ≤ 2048; exp(H/σ(s+10)) = m^(1/σ(s)); level (s+10) + 27 | true | none |
| 11.2 | m = 1; U(2, 2) | (2m)^(1/σ) ≤ 2·m^(1/σ); 2^(2d+1) ≤ 2^(σ(s+37)); ℚ(ζ₈) has 5 subfields | true | none |
| 11.3 | d = 0, …, 199; U(2, m) for m ≤ 300 | 2·(4d+4)^(8d+8) ≤ 2^((d+1)(d+79)) for every d < 200, least margin 62 bits at d = 0; (d+1)(d+79) + 1521 = (d+40)²; exact count of U(2, m) equals 2^r (m odd) or 2^(r+2) (m even) for all m ≤ 300 | true | none |
| 11.4 | n = 0, l = d′ = 2; l = 0, 1 | 8·65536 > 65536; l(l+1) ≤ (d′+40)²; y + b ≤ y² | true | none |
| 12.1 | discriminants 49, −23, −108 | ind ≤ n − Σf = Σ(e−1)f; floorRoot 2 49 = 7; 23¹ ∣ 23; −108 = −2²·3³; Mathlib's `Nat.floorRoot n a` takes the exponent first and is 0 only for n = 0 or a = 0 | true | none |
| 12.2 | a = 1; D = 1; d = 0 | at most X^(1/a) moduli r, each with C·r^ε ≤ C·X^ε fields; C ≥ 0 from m = 1 | true | none |
| 12.3 | ℚ; ℚ(√−5), l = 2; ℚ(√−420); l = 3 | h(−20) = 2; (2, 1+√−5)² = (2); h(−420) = 8, all of order ≤ 2; at most l embeddings and l roots of unity; y_c = z_c/y_c² | true | none |
| 13.1–13.4 | d = 0, 1; fundamental discriminants up to 10⁴ | 6, 61, 607, 6086 for abs(D) ≤ 10, 10², 10³, 10⁴; at most 2 per abs(D), first pair at 8; 2^r ≤ 2^(2^n)·m^(1/n) | true | none |
| 13.5 | l = 1; discriminants −23, −3299, −4027 | 45² = 2025, 47² = 2209; (h, #Cl[3], #Cl[9]) = (3, 3, 3), (27, 9, 27), (9, 9, 9), so Cl(ℚ(√−3299)) ≅ ℤ/3 × ℤ/9; l^(1/n) ≤ l | true | none |
| 13.6 | C chosen after m; (e′) | C = A(d, n) with 1/n < ε, independent of a; (e′): C = l^l·l^ε·A(d·l, n) | true | none |
| Layer 13 example | d = 2, n = 1 | 42² = 1764; 40² = 1600; B(1, 1, 1) = A(2, 1) | true | none |
| Downstream consumers, Malle | G with least index a | every γ acts through g ∈ G, of index 0 or ≥ a; ArithmeticStatisticsPartV §3.9 writes a(G) for the reciprocal 1/a, and its upper clause x^(a(G)+ε) is X^(1/a+ε) | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes, on main | yes | size of an integer polynomial |
| 7.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | yes | value group exp(step·ℤ); integers have absolute value ≤ 1 |
| 7.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | a + b has size max + 1, a·b size g + g′, renaming of variables |
| 7.11 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.1, 2.2 and 2.3 | yes | yes | ord_w = e(w \| q)·ord_q and abs_w = abs_q on k; 2.3(ii) |
| 7.12 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | 𝒯_g(y) |
| 7.13 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.2 and 2.3 | yes | yes | relations of size 1 and t^6 + 1; 2.3(ii) |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.1, 2.3 and 2.5 | yes | yes | 2.5(i) with ρ = 1; integrality at every prime |
| 8.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.3 and 2.7 | yes | yes | 2.3(i), (ii), (v) with α = ∅; slow vectors and R(g, C, η, H) |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.7, 2.9, 3.1 and 6.3 | yes | yes | 6.3 under #ι ≤ σ(s), g ≤ σ(s), η ≥ 0, H ≥ 0, all met; 2.9(i), (iii) |
| 10.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | unramified outside m, for the form over ℚ |
| 10.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | the same |
| 10.3 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded number fields in a field of characteristic 0 |
| 11.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.9 and 3.1 | yes | yes | 2.9(ii): σ(s+10) ≥ σ(s)^1024 |
| 11.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.9 and 3.1 | yes | yes | tower step 2.9(iii) |
| 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.8, 2.9 and 3.1 | yes | yes | 2.8(i), (iii) with X ≥ 2; 2.9(iv) |
| 11.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 2.8 | yes | yes | 2.8(v) with k = 3; 1.2(iii) |
| 12.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes | yes | ind(K, γ), Ind(a); 1.2(i) |
| 12.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes | yes | 1.1(iii); 1.2(i), (ii) |
| 12.2 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded fields |
| 12.3 | ArithmeticStatisticsPartIV §3.1 | yes | yes | h_m(K) as the `Nat.card` of the m-torsion of `ClassGroup (𝓞 K)` |
| 12.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | 1.2(i), (ii) |
| 13.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes | yes | A(d, n); 𝒮 |
| 13.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes | yes | the same |
| 13.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes | yes | Ind(1) for every field |
| 13.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes | yes | Ind(a) |
| 13.5 | ArithmeticStatisticsPartIV §3.1 | yes | yes | h_l(K) |
| 13.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes | yes | B(d, l, n) = A(d·l + 1, n) |
| 13.6 | ArithmeticStatisticsPartIV §3.1 | yes | yes | h_l(K) |
| 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes | yes | |
| Layer 10, opening | ArithmeticGaloisDuality §R02.3.1 | yes | yes | the convention; for comparison only |
| Checks of 11.3 and 13.3 | ArithmeticStatisticsPartV §3.3 | yes | yes | its unit on the count of quadratic fields: fundamental discriminants D ≠ 1 |
| Check of 13.5 | ImaginaryQuadraticClassNumber §§1.3, 2.3 and 3.6 | yes | yes | reduced forms; h(D) ≤ √abs(D)·(1 + log abs(D))/π for D ≠ −3, −4; the nine discriminants |
| Downstream consumers | ArithmeticStatisticsPartV, section on Malle predictions | yes (§3.9) | yes | the weak form, over a number field k |
| Scope | ExplicitNumberFields §0.7; completed NumberFieldArithmetic §6.4 | yes | yes | Serre's bound for Galois extensions, not used; e − 1 + v_P(e) |

Direction check, output:

    depcheck: 55 roadmaps, 190 edges, 0 problem(s)

Needs of the sections, output:

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Read: 837 README lines, 323 Lean lines. Declarations read: 25 of 25. Targets read: 35 of 35 sections, with their 69 Checks and 7 Examples; every Check was evaluated, the numerical ones exactly (the counts of 11.3, 13.1–13.3 and the class groups of 13.5 by computation, which round 1 had partly left open).
- Routes recomputed line by line: 7.2–7.14, 8.2–8.4, 9.1, 10.1–10.3, 11.1–11.4, 12.1–12.3, 13.5 and 13.6. Every input is an earlier section, a cited section of a roadmap on main, or a pinned declaration; no section uses a later one, and each uses only what its needs line lists.
- Pinned libraries: all 91 Mathlib and Tau Ceti names of the README located at the pins, and 9 opened and compared with their use: Mathlib `Nat.floorRoot` and `Nat.pow_dvd_iff_dvd_floorRoot`, `Nat.lcmUpto`, `Field.primitive_element_iff_algHom_eq_of_eval` (it needs the minimal polynomials to split in the target, true for ℂ), `NumberField.mixedEmbedding.exists_ne_zero_mem_ringOfIntegers_lt`, `NumberField.rootDiscr`; Tau Ceti `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_valuation_eq_one` (hypotheses n ∉ v and v(a) = 1), the wild bound for the multiplicity of the different, `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`.
- Duplication by object: the pinned Tau Ceti has the radical criterion only for a radicand that is a unit at v; a search of it for relative minima, for a count of intermediate fields by the degree, for a bound of the root discriminant with `Nat.lcmUpto`, and for a divisibility of the discriminant by a power p^ind finds none (its counts of intermediate fields are for multiquadratic and cyclotomic fields). On main and in the 57 open roadmaps read, a search for relative minima of number fields, derivative minors, `IsRelativeMinimum`, `Nat.floorRoot` and the seven definition names of the counted objects finds no other owner; the one mention of derivative minors is the base's scope section, which hands them to this roadmap.
- Sources: 18 files of LSABC26 fetched; 72 cited declaration names found in the files cited for them (6 further names are in the one file that could not be fetched). Statements compared: 7.11 (quantifier order, the bound for c′, both shifts j), 7.13, 7.14 (g·(2d+1)·H, and the source's intermediate bound g·([F:k]·(h(x)+1)+1) as the README says), 8.1, 8.2, 8.3 (R > velocity loss, H ≥ log m and ≥ loss·(2d+1)·(h(α)+1)), 9.1 (the source states the case ℚ(i) with log abs(D)/d + 8·log d + 9), 10.1 (the source has 6·[L:K] where the README has log lcm(1, …, n) ≤ 6n), 10.3 (a subextension of a Galois extension, as said), 12.1, 12.3, and the ten propositions of Statements.lean (tower 4 of (n+1)^(2^((d+40)²)), and (d·l+41)² for torsion; C after d, ε, a, l).
- The planned supplier statement (rules for sizes) is section 7.4 of this roadmap, as recorded; the README holds no gap, no pull-request number, no process narrative, no machine path; `Suggested.lean` has no `lemma`, no `set_option`, no sorry'd data and single-module imports. The pull request changes only the package folder and its reports.
- The third part named under Downstream consumers and in the scope section is a package on the board, later in the merge order, and is named only as a consumer.

## Not verifiable

- The file New/Corollaries/FieldCount/UnramifiedOutside.lean of LSABC26 could not be fetched in this pass (its raw address is refused as not a document). The locators of 8.4 and 11.1–11.4, and the sentence that the source states them for the algebraic closure of ℚ, were therefore not reopened; the routes of those sections were recomputed independently, and the constants agree with Statements.lean.
- The proposition 𝒮: stated, not proved, by design.
- No Lean was elaborated in this pass; the elaborated types read are those produced for this head.
- The release of Alpöge et al. that decision 1 names was not read.

## Source issues

- none

## For the human reviewers

- Scope: the sole source LSABC26 (lsernau/abc-lean) is unrefereed; its README calls it a rewriting of the release of Alpöge et al. Decision 1 names that release, not the rewriting. The base roadmap on main rests on the same source.
- Scope: relative minima, derivative minors and slow sets (Layers 7–9) were read in LSABC26 only; whether the release named in decision 1 carries them was not checked in this pass.
- Scope: every count of 8.4, 11.1–11.3 and 13.1–13.6 assumes the proposition 𝒮 of the base's §3.1, of which no roadmap plans a proof.
- Personal mathematics: the source's authors are Luke Sernau and Levent Alpöge et al., with Claude; none matches the board's git user, the only name of this pull request's side known here.
- Licence: `IsRelativeMinimum` in `Suggested.lean` has the name, binder and three conditions of the structure in LSABC26 src/Lib/NumberField/House/SmallGenerator.lean; 13.2, 13.4, 13.5 parallel its Statements.lean. Its README states Apache-2.0, copyright Anthropic PBC.
- Not tested: one source file, New/Corollaries/FieldCount/UnramifiedOutside.lean, could not be read in this pass; wording and locators of 8.4 and 11.1–11.4 were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f57327f7d3959cded0ed2117e1dc272ff0045642", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
