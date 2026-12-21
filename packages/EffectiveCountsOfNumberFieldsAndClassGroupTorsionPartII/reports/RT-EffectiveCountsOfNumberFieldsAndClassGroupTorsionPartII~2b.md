<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40734#issuecomment-7902559197 -->
Red team round 2 pass b (claude) of f57327f

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The sole source, LSABC26 (GitHub lsernau/abc-lean, 2026; its README calls it a research artifact; read), carries every headline (9.1, 10.1, 11.3, 12.3, 13.2, 13.4, 13.5) and central notion; no refereed source is cited. Decision 1 names the Alpöge release that LSABC26 rewrites: of its 816 files I could read, two carry the counting statements (with five and six exponentials), none names relative minima, derivative minors or slow sets; so the decision is not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 17 passages compared with 1 source (the definitions of 7.2, 7.3 and 8.1; the statements of 7.5, 7.7, 7.11, 7.12, 7.13, 7.14, 8.2, 8.3, 10.2, 10.3, 11.3, 11.4 and the fibre step of 12.3; the docstring of `IsRelativeMinimum`), none shared beyond formulas and phrases of at most seven words ("to a field with an absolute value", 7.7); the first Check of 7.2 instantiates at the prime 2 the example in the docstring of Vojta.TangentLift.IsSlow and adds the computation and the negative half; largest share LSABC26, 35 of 35 locators; contents compared with LSABC26's folder tree (it has no table of contents): independent, Layer 7 draws on three of its folders in another order, and the order of Layers 7–13 is forced by the needs lines (8.2–8.4 need 7.11–7.14; 11.1 needs 7.11, 8.3, 8.4, 9.1 and 10.1; 13.1–13.6 need 11.3, 12.2 and 12.3).

**Research link:** Layer 13 gives, given 𝒮, an explicit constant in the upper bound of Malle's conjecture over ℚ (stated in ArithmeticStatisticsPartV §3.9) and ε-bounds for class-group l-torsion and for fields of one discriminant; Layer 9 is a small-generator theorem, for which LSABC26's SmallGenerator.lean names Akhtari–Vaaler–Widmer (2023) and Voronoi (1896). Rests on the README and LSABC26; neither paper was read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean repository; the release that maintainers' decision 1 names carries the counts but not, by name, the notions of Layers 7–9. No finding. The nine remarks of round 1 are all repaired at this head and no repair introduced an error. I read every line of `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md` and `Suggested.lean` again, recomputed every route of Layers 7–13 (the routes that are the roadmap's own, 7.10, 7.11, 7.14, 9.1, 10.1 and 12.1, line by line), reran the numerical Checks with exact integers, opened the pinned declarations the routes depend on, and compared the source's statements with the README's for the constants and hypotheses of Layers 7, 8 and 11. One small correction and two format notes, none blocking.

Source independence: 17 passages compared with 1 source (the definitions of 7.2, 7.3 and 8.1; the statements of 7.5, 7.7, 7.11, 7.12, 7.13, 7.14, 8.2, 8.3, 10.2, 10.3, 11.3, 11.4 and the fibre step of 12.3; the docstring of `IsRelativeMinimum`), none shared beyond formulas and phrases of at most seven words ("to a field with an absolute value", 7.7); the first Check of 7.2 instantiates at the prime 2 the example in the docstring of Vojta.TangentLift.IsSlow and adds the computation and the negative half; largest share LSABC26, 35 of 35 locators; contents compared with LSABC26's folder tree (it has no table of contents): independent, Layer 7 draws on three of its folders in another order, and the order of Layers 7–13 is forced by the needs lines (8.2–8.4 need 7.11–7.14; 11.1 needs 7.11, 8.3, 8.4, 9.1 and 10.1; 13.1–13.6 need 11.3, 12.2 and 12.3).

Research link: Layer 13 gives, given 𝒮, an explicit constant in the upper bound of Malle's conjecture over ℚ (stated in ArithmeticStatisticsPartV §3.9) and ε-bounds for class-group l-torsion and for fields of one discriminant; Layer 9 is a small-generator theorem, for which LSABC26's SmallGenerator.lean names Akhtari–Vaaler–Widmer (2023) and Voronoi (1896). Rests on the README and LSABC26; neither paper was read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The sole source, LSABC26 (GitHub lsernau/abc-lean, 2026; its README calls it a research artifact; read), carries every headline (9.1, 10.1, 11.3, 12.3, 13.2, 13.4, 13.5) and central notion; no refereed source is cited. Decision 1 names the Alpöge release that LSABC26 rewrites: of its 816 files I could read, two carry the counting statements (with five and six exponentials), none names relative minima, derivative minors or slow sets; so the decision is not applied.

## Round 1, remark by remark

Round 1 had no finding; its seven small corrections and three format notes (two of the corrections coincide) are checked here against the head.

| round 1 remark | repaired passage at this head | state |
|---|---|---|
| pass a, C01: the Layer 7 example is degenerate | Layer 7 Examples, line 308: "Here the bound holds trivially: X_(a_0) + 2 is a relation of z of size 2 and z_(a_1) = 0, so u_(a_0) = u_(a_1) = 0 … and δ(√2, u) = 0. Over k = ℚ a coordinate u_(a_i) can be nonzero only if μ_i = p/q in lowest terms has abs(p) + abs(q) > 2^(g_d)" | repaired; recomputed: X + 2 has degree 1 and coefficients adding up to 3 ≤ 2²; q·X − p has degree 1 and derivative q·u along u, so u = 0 when abs(p) + abs(q) ≤ 2^(g_d) |
| pass a, C02 = pass b, C03: the Checks of 7.4 name no ring | lines 133–134: "In R = ℤ[y], over the one-element set S = {y}" and "in R = ℤ, over S = ∅ … In a ring of characteristic 2 or 3, 2 equals 0 or −1 and has size 0" | repaired; 𝔽₂: 2 = 0, 𝔽₃: 2 = −1, both of size 0; ℤ[y]: −1, 0, 1 are three values ≤ 2^((0+2)·1) = 4 |
| pass a, C03: ArithmeticGaloisDuality §R02.3.1 listed as used but on no needs line | contracts, line 828: "it is cited for comparison only, as Layer 10 writes that notion directly with Mathlib's predicate and uses nothing of the section" | repaired; the hypothesis of `log_rootDiscr_le_of_isUnramifiedIn_of_not_mem` is Mathlib's `Algebra.IsUnramifiedIn` alone |
| pass a, C04: 13.2 kept while 13.1 and 13.3 are left out for the same reason | module docstring, lines 42–44, and README line 41: "13.2 follows from 11.3 in a few lines, as a field with abs(disc K) = D is unramified outside D, and is stated for itself" | repaired (the reason is now given) |
| pass a, N01: two lists of headlines | README line 41: "the headline theorems of the Summary, 9.1 …, 11.3 …, 12.3 …, 13.4 … and 13.5 …, and two further end theorems, the discriminant bound 10.1 … and the count 13.2" | repaired |
| pass a, N02: "a kept variant" | line 769: "10.2, a variant of Tau Ceti's statement" | repaired |
| pass b, C01: additivity of the order cited to base §2.1 | route of 7.2(i), line 83: "(at a prime, Tau Ceti `Valuation.ord_mul`, the valuation at the prime vanishing only at 0)"; needs line 88; contracts line 806 | repaired; opened at the pin: `Valuation.ord_mul` in TauCeti/RingTheory/Valuation/Discrete/Order.lean has the hypotheses v f ≠ 0 and v g ≠ 0, which the route meets by treating a = 0 or b = 0 apart |
| pass b, C02: the 2-torsion formula attributed to ImaginaryQuadraticClassNumber §1.3 | Check of 13.5, line 726: "(Tau Ceti `TauCeti.Multiquadratic.natCard_classGroup_sq_eq_one_eq_two_pow`)" and "(ImaginaryQuadraticClassNumber §3.6)" for class number one | repaired; the declaration gives 2^(#ramified primes − 1) for ℚ(√d), d < 0 squarefree; §3.6 on main states the nine discriminants as an equivalence |
| pass b, N01: a comment line beginning with `class` | `Suggested.lean` lines 273–274 now break before "and class-group torsion" | repaired |

No repair changed a statement or a declaration; the sentences they added are true as computed in the third column.

## Findings

None.

## C01 — The route of 12.1 writes ind(K, γ₀) for an element of Gal(N/ℚ), an index the base does not define

In steps (ii) and the one after it (lines 587–588) the index is taken of γ₀ ∈ I(w) ⊆ Gal(N/ℚ), acting on the embeddings of K into N, and only afterwards is γ₀ extended to γ ∈ Aut(A/ℚ) with "ind(K, γ) = ind(K, γ₀)". EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 defines ind(K, γ) for γ ∈ Aut(A/ℚ) acting on Hom(K, A) only, and `embeddingIndex` in `Suggested.lean` takes `γ : A ≃ₐ[ℚ] A`; so an implementer of step (ii) has no object to apply the bound "[K:ℚ] − ind(K, γ₀) values" to. The mathematics is right (the embeddings of K into A are those into N, [K:ℚ] of them, and γ permutes them as γ₀ does). The smallest change is one clause in (ii): "write ind(K, γ₀) for [K:ℚ] minus the number of orbits of γ₀ on the embeddings of K into N"; or extend γ₀ to γ first and state (ii) for γ.

## N01 — The statements of 7.7, 7.8 and 7.9 speak of sizes, which EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 defines, and their needs lines (180, 197, 214) list §7.4 only; the edge is there through 7.4, so nothing is lost in the order, and the three lines would name §2.2 as 7.1 and 7.4 do.

## N02 — The Check of 10.3 (line 490) says that Tau Ceti counts the subfields of a multiquadratic field without naming the declaration (`TauCeti.Multiquadratic.card_intermediateField_adjoin_range`, TauCeti/NumberTheory/Multiquadratic/Subfield/Lattice.lean), and the Check of 12.2 uses Mathlib `NumberField.abs_discr_gt_two`; neither stands in "Used in Checks only", where the other Check-only declarations are listed.

## The adversarial pass

"Base" is EffectiveCountsOfNumberFieldsAndClassGroupTorsion on main. Every row was recomputed in this pass.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, degree parameter | d = 0, 1, 8 | d = 0: t = 4, t^6 = 4096 < g_0 = 4^8 = 65536; d = 1: 46656 < 6^12; exact for d ≤ 8 | true | none |
| 7.1 | d = 2, x = √2, u = e_(a_0); x = 3, d = 1; d = 0, x ∈ k; deg μ > d | −4/(2√2) = −√2; −(u_0 + 3u_1); −u_(a_0)/1; p(x + ϑy) = μ(x) + ϑ(μ′(x)y + (d!)²ν(x)) | true | none |
| 7.2 (i)–(iv) and Checks | a = 0; a = 1/s; s = 0; infinite place; {1, 4+ϑ} at 2; {p+ϑp}, c = 1, r = 1/p | vel([a]_c(s+ϑs′)) = as(s′/s − c·ord s) + as·c·ord(as); second term ≤ exp(−step)·abs(c) ≤ r; abs_2(1/4) = 4; exp(step_p)·r = 1 = abs_p(c) | true | none |
| 7.3 | empty family; subfamily; X at y = p, a = 1/p | vel λ(1) ≤ r forces r ≥ 0; [1/p]_1·p = 1 − ϑ; [a]_1·(p − ϑ·ord(a)·p) = ap | true | none |
| 7.4 (i)–(iv) | n = 0, 1; g = 0; l-th derivative | n! ≤ 2^(n²) gives n·g + n²; 2^(g+1) + 1 ≤ 2^(g+2); Σ_(i=l..d) i!/(i−l)! = (d+1)!/((l+1)(d−l)!) ≤ (d+1)!, degree ≤ d + 1 | true | none |
| 7.5 | n = 0, 1; column J = κ(l′) | pos(v) = y·pos N·adj(pos N)/γ = y; entry at κ(l′) is [x_(l′)/γ]_c·Δ_κ, position x_(l′); n terms ≤ r | true | none |
| 7.6 | ι = ∅, N = 0; y = 0 | l₀ = 0, η = 1; unit minor [η]_c^(N+1); positions ∏a_i·pos p_i(y) and y^l/y^(l₀) ≤ 1, so a = 1 is allowed | true | none |
| 7.7 (i)–(iii) | n = 0, m = 1, g′ = 8; thresholds n ≤ 11; m = 2 in 9m² | 11 > 2; (m(g′+1)+2)^(n+1) < 2^m with least margin 35 bits at n = 0 (20052 < 2^50); G + 2 = m(g′+1) + 2; x_p ≤ 2^(m+2)ρ, u_i⁰ ≤ 2^(m+3)ρ | true | none |
| 7.8 | g = 1, 2, …, 59 | 9 > 8 at g = 1; (g+3)2^g + g ≤ 2^(3g) for 2 ≤ g < 60; (g+1)·2^g ≤ 2^(2g+2); 2g + 2 ≤ 4g; 50(2#V+2)² = 200(#V+1)² | true | none |
| 7.9 | d = 1; class count | 2^n + N + 1 ≤ 2^(n+N+1), so choices ≤ 2^((N+1)(n+N+1)) ≤ 2^b; minor at κ is [τ]_c·ψ(Δ_κ), τ depending on the class; 1800 ≤ 7776, 87 ≤ 7776 | true | none |
| 7.10 | rows i = 0, 1, ≥ 2 of T; first column; d = 1 | (a(y−j), a/γ₁, 0, …), (0, 1, …, 1), C(s_m, s_(i−1)); T_(i,i−1) = 1 = ℓ_i(y); first column (−ϑ·vel Z₀, 0, …); minor triangular with diagonal C(s_i, s_(i−1)); f_T = s_(n+1)!/∏(s_i − s_(i−1))!; (d+1)!·2^(d(d+1))·d! ≤ 2^(3(d+1)²) exact for d ≤ 8; vel E(x̂) = d!·θ | true | none |
| 7.11 | d = 0 (vacuous); d ≤ 8 exact; k = F = ℚ, x = 3, w = 3, c = 1/3 | 3·6^11 = 1088391168 ≤ 6^12; (d!)²(u_f/z_f − c·ord_q z_f) from d_w·ord_w = d!·ord_q; L²·(d!)^arch ≤ exp(arch·(2^(4b+1) + d!)); abs_3((1/3)·(−1)·(1/3)·3) = 3 > 1 | true | none |
| 7.12 | c = 0; x = j; a = 1 | c′ = 0; abs(aδ) bounded for every a gives δ = 0; abs(δ) ≤ exp(0)·r | true | none |
| 7.13 | deg μ > d; u = (−2, 0, 1) at √2 | deg ν ≤ d < deg μ; ν = X² − 2, δ = 0, excluded by X_(a_2) − 1 of size 1 | true | none |
| 7.14 | x = 0, f = 2a_1; x = 2 | log 2 > 0 at H = 0; g(n+1)·log 2 + g·n·h(x) ≤ g(d + 1 + dH) ≤ g(2d+1)H for H ≥ 1 | true | none |
| 8.1 | units; ℚ; 1 + √3; 2; 1 + i | abs N(β) < 2 forces a unit; 1.366 < 3.732^k < 2.732 has no k | true | none |
| 8.2 | p ∤ m; p ∣ m; m = p², p = 2; K = ℚ | abs_p(c) ≤ p = exp(step); abs_p(c) ≤ 1; abs_2(c) ≤ 2 > 2^(1/e); abs_p(u_(a_0)) ≤ p·abs_p(α) ≤ 1 when p ∣ α | true | none |
| 8.3 | K = ℚ, α = ±1; restriction of tangency | base 2.3(v) with φ the inclusion of 𝒟, no constants; w(δ) ≤ exp(G_d − R₀)·w(α) < w(α) | true | none |
| 8.4 | standing hypotheses of base Layer 6 | #ι ≤ 1 + g_d ≤ G_d < σ(s); g = σ(s); Σ η ≤ σ(s)² ≤ σ(s+1); d·2^(2σ(s+1)) ≤ 2^(3σ(s+1)) ≤ 2^(σ(s+26)) | true | none |
| 9.1 | ℚ; ℚ(√2); ℚ(√−5), k = ℚ; ℚ(i), k = ℚ | ∏Y^mult = e^(m₀)·abs(disc)^(1/2) > (2/π)^(r₂)·abs(disc)^(1/2), Mathlib's 2^(n−r₂) against 2^(r₁)π^(r₂); search over abs(a), abs(b) ≤ 40: minimum ±(3 + 2√2), 5.828 with conjugate 0.1716; h = 0.8814 ≤ 1.5199; Y = 20.899 | true | none |
| 10.1 | ℚ(ζ₈)/ℚ(i); ℚ(√2); m = 1, ℚ(√p) | 2·log 2 ≤ 2.5·log 2; 256 = 16·N(𝔇), 𝔇 = P⁴, 4 ≤ 1 + 4; 3 = 1 + 2; Σ(e−1)f ≤ n − 1 | true | none |
| 10.2 | z = −1, 3, 12; z = 0; K = ℚ(i), z = 2 | x = y/u with x^l a v-unit; ord_2(12) = 2, ord_3(12) = 1; ord_(1+i)(2) = 2 with residue characteristic 2 | true | none |
| 10.3 | ℚ(√2, √3); ℚ(ζ₇); 𝔽_p(s, t) | 5 ≤ 16; 4 ≤ 64; infinitely many | true | none |
| 11.1 | σ = m = 2 | 1280 ≤ 2048; 30.69 ≤ 44.36; (32σ − 1)·log 2 ≥ 14σ + 2 for σ ≥ 1; level s + 10 + 27 | true | none |
| 11.2 | m = 1; U(2, 2) | (2m)^(1/σ) ≤ 2m^(1/σ); 2^(2d+1) ≤ 2^(σ(s+37)); ℚ(ζ₈) has 5 subfields | true | none |
| 11.3 | d ≤ 60; U(2, m) for m ≤ 300 | least margin 2^62 at d = 0 (2^17 against 2^79); (d+1)(d+79) + 1521 = (d+40)²; exact count of fundamental discriminants with primes dividing m: 0 mismatches with 2^r, 2^(r+2) | true | none |
| 11.4 | n = 0, l = d′ = 2; l = 0, 1 | 8·65536 > 65536; l(l+1) ≤ (d′+40)²; y + b ≤ y² | true | none |
| 12.1 | discriminants 49, −23, −108 | n − ind ≥ Σ f, so ind ≤ Σ(e−1)f; `Nat.floorRoot 2 49` = 7 from the definition at the pin (prime exponents divided by n) | true | C01 |
| 12.2 | a = 1; D = 1; ε < 0 in the second count | ⌊X^(1/a)⌋ sets of ≤ C·X^ε; the second count needs no sign of ε | true | none |
| 12.3 | ℚ; ℚ(√−5), l = 2; ℚ(√−420); l = 3 | ≤ l roots of unity to the power ≤ l embeddings; modulus 40; 8 classes > 4; y_c = z_c/y_c² | true | none |
| 13.1–13.4 | d = 0, 1; degree 2 | 6, 61, 607, 6086 fundamental discriminants D ≠ 1 with abs(D) ≤ 10, 10², 10³, 10⁴ (exact count); at most 2 per abs(D), first pair at 8; 2^r ≤ 2^(2^n)·m^(1/n) | true | none |
| 13.5, 13.6 | l = 1; d = 2 with l = 2, 3 | 45² = 2025, 47² = 2209; l^(1/n) ≤ l; C = A(d, n) independent of a | true | none |

## Declarations of Suggested.lean (25)

The file has no `variable` or `include` line; every binder stands in its declaration. The elaborated type of each was read against its README statement.

| declaration | context | compared with | values and result |
|---|---|---|---|
| `placeOrd`, `placeStep`, `placeAbs`, `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight`, `logTangentNorm`, `IsShortAt`, `HasShortFamily`, `ShortTangentStatement` | `[Field F] [NumberField F]`, `[Fintype ι]` where used | the base's `Suggested.lean` on main | the code lines are identical (only docstring line breaks differ); "with the same values" holds |
| `embeddedFields`, `fieldsUnramifiedOutside`, `embeddedDiscr`, `embeddingIndex`, `SatisfiesIndexCondition`, `fieldCountConstant` | `[Field A] [CharZero A]` | base Conventions, §1.1, §1.2 | d = 0: empty; m = 1, d ≥ 1: {ℚ}; `Nat.tower 4 1` = 65536 with `tower 0 h = h`; orbits ≤ [K:ℚ] for A algebraically closed, so the subtraction is not truncated where used |
| `IsRelativeMinimum` | `[NumberField K]` | 8.1 | units satisfy it; 2 ∈ ℚ fails (β = 1) |
| `exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le` | `φ : K →+* ℂ`, `k : IntermediateField ℚ K` | 9.1, first paragraph | K = ℚ: α = ±1, 0 ≤ 1; ℚ(√−5), k = ⊥: the hypothesis fails, as it must |
| `log_rootDiscr_le_of_isUnramifiedIn_of_not_mem` | `[Algebra K L]`, `S : Finset` | 10.1 | L = K, S = ∅: 0 ≤ 0 + 0 + log 1; `Nat.lcmUpto n` is the lcm over [1, n] at the pin |
| `finite_and_ncard_fieldsUnramifiedOutside_le` | `[IsAlgClosed A] [CharZero A]`, 1 ≤ n, 1 ≤ m | 11.3 | d = 0: 0 ≤ …; same generality |
| `card_pow_eq_one_classGroup_le_pow_mul_ncard` | A and K in separate universes, 1 ≤ l | 12.3 | K = ℚ, l = 1: 1 ≤ 1·1; the set is finite as l·abs(disc K) ≥ 1 |
| `finite_and_ncard_embeddedFields_discr_eq_le` | 1 ≤ n, 1 ≤ D | 13.2 | D = 1: {ℚ} |
| `finite_and_ncard_satisfiesIndexCondition_le` | 1 ≤ a, 1 ≤ n, 1 ≤ X | 13.4 | a = 1: every field; exponent 1/a + 1/n in ℝ |
| `card_pow_eq_one_classGroup_le_fieldCountConstant` | finrank ≤ d | 13.5 | constant at d·l + 1, that is B(d, l, n) |

Headline theorems of the README: 9.1, 12.3, 11.3, 13.5 with 13.4 (the Summary), and 10.1 and 13.2 (named in the paragraph on formal statements). All seven are stated; none is a stand-in; the module docstring says that every headline is statable. No declaration follows from the pinned libraries in one step, restates a definition or mirrors a Check.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1, 7.4, 7.11, 7.13 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes, on main | yes: size of integer polynomials and of ring elements, a·b of size g + g′, a + b of size max + 1, renaming | |
| 7.2, 7.11, 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | yes: value group exp(step·ℤ), integers of absolute value ≤ 1, ord_w = e(w ∣ q)·ord_q, abs_w = abs_q on k, integrality at primes | additivity of ord is cited to Tau Ceti, as repaired |
| 7.11, 7.12, 7.13, 8.2, 8.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes: (i), (ii) for g ≥ 1, (v) | |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.5 | yes | yes: (i) with ρ = 1 | |
| 8.3, 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.7 | yes | yes: slow log tangent vectors, R(g, C, η, H) | |
| 8.4, 11.1, 11.2, 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes: (i)–(iv) | |
| 11.3, 11.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.8 | yes | yes: (i), (iii) for X ≥ 2, (v) | |
| 8.4, 11.1, 11.2, 11.3, 13.1, 13.2, 13.3, 13.4, 13.5, 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes: the proposition 𝒮 | |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §6.3 | yes | yes: T₄(σ(s+26))·e^(H/σ(s))·e^(Σ η) for η ≥ 0, H ≥ 0, #ι ≤ σ(s), g ≤ σ(s) | all four hypotheses are met in 8.4 |
| 8.2, 10.1, 10.2, 11.1, 11.2, 11.3, 11.4, 12.1, 12.2, 12.3, 13.1, 13.2, 13.3, 13.4, 13.5, 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes: (i), (ii), (iii) | |
| 12.1, 12.2, 13.3, 13.4, 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes: ind(K, γ) for γ ∈ Aut(A/ℚ), Ind(a), Ind(1) | C01 |
| 10.3, 12.2 | ArithmeticStatisticsPartI §0.7 | yes | yes: embedded fields | |
| 12.3, 13.5, 13.6 | ArithmeticStatisticsPartIV §3.1 | yes | yes: h_m(K) on `ClassGroup (𝓞 K)` | |
| Layer 10 opening, contracts | ArithmeticGaloisDuality §R02.3.1 | yes | yes: the convention | comparison only, on no needs line |
| Checks of 11.3, 13.3 | ArithmeticStatisticsPartV §3.3 | yes | yes: its unit "Count of quadratic fields", fundamental discriminants D ≠ 1 | Checks only |
| Check of 13.5 | ImaginaryQuadraticClassNumber §1.3 | yes | yes: forms and ideal classes | Checks only |
| Check of 13.5 | ImaginaryQuadraticClassNumber §2.3 | yes | yes: h(D) ≤ √abs(D)·(1 + log abs(D))/π for D ≠ −3, −4 | Checks only |
| Check of 13.5 | ImaginaryQuadraticClassNumber §3.6 | yes | yes: class number one exactly at the nine discriminants | Checks only |
| Scope | ExplicitNumberFields §0.7 | yes | yes: Serre's bound for relative discriminants | not used |
| Downstream consumers | ArithmeticStatisticsPartV §3.9 | yes | yes: the weak Malle statement with x^(a(G)+ε) in its upper clause | cited by the title of its unit |

Direction check, output:

    depcheck: 55 roadmaps, 190 edges, 0 problem(s)

Needs of sections, output:

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Read in full: the README (837 lines, 35 sections, each with its needs line and locator) and `Suggested.lean` (323 lines, 25 declarations: 18 definitions and 7 theorems). Targets read: 35. Checks tested: 69 of 69, the numerical ones with exact integers (the formula for U(2, m) for all m ≤ 300, the counts 6, 61, 607, 6086, the margins of 7.7 and 11.3, the inequalities of 7.10 and 7.11 for d ≤ 8, the search of 9.1).
- Pinned declarations: all 91 library names of the README exist at the pins. Opened and compared with their use (26): `Nat.lcmUpto`, `Nat.lcmUpto_le_four_pow`, `Nat.floorRoot`, `Nat.pow_dvd_iff_dvd_floorRoot`, `Nat.tower`, `Nat.monotone_tower`, `Valuation.ord_mul`, `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_valuation_eq_one` (n ∉ v and v(a) = 1), the wild bound (multiplicity of the relative different ≤ e − 1 + multiplicity of (e)), `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, `NumberField.rootDiscr`, `NumberField.mixedEmbedding.exists_ne_zero_mem_ringOfIntegers_lt`, `minkowskiBound`, `convexBodyLT_volume`, `NumberField.Embeddings.finite_of_norm_le`, `Field.primitive_element_iff_algHom_eq_of_eval`, `IsGalois.normalClosure_of_isSeparable` (ambient field normal, as the route of 10.3 arranges), `isNormalClosure_normalClosure`, `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`, `Ideal.card_inertia_eq_ramificationIdxIn`, `IsArithFrobAt.exists_of_isInvariant`, `Algebra.IsInvariant.orbit_eq_primesOver`, `pow_sub_one_dvd_differentIdeal`, `NumberField.absNorm_differentIdeal`, `Height.mulHeight₁_le_pow_mul_prod_mulHeightAff`, `TauCeti.Multiquadratic.natCard_classGroup_sq_eq_one_eq_two_pow`. No pinned declaration proves a target of this roadmap.
- Source locators: 35 blocks; 78 declaration names in 23 files of LSABC26, each found in the file cited. Statements compared with the README's: 8.1 (the three clauses), 9.1 (the case k = ℚ(i) with the bound log abs(D)/d + 8·log d + 9, as the README says), 7.11 (pole bound exp(arch·G), hypothesis abs(c) ≤ exp(step)·r), 7.12, 7.13, 7.14 (the README's remark on the source's intermediate bound g·([F:k]·(h(x)+1)+1) is accurate), 7.7 (50(n+1)² ≤ m, g ≤ 4m, #J ≤ 2^g, 2^((m+3)·#J)), 8.3, 8.4 (G_d < σ(s), H ≥ 0, level s + 27), 11.1 (G_d ≤ σ(s), m ≥ 2, level s + 37), 11.2 (G_(2d), level s + 38), 11.3, 11.4, 10.2, 10.3 and 12.3 (stated in the source inside a Galois extension, as the README says).
- Ownership: a search by object of the roadmaps on main and of the open roadmap pull requests at their heads (relative minima of a number field, derivative minors, the arithmetic derivation, the bound 2^[L:k], a discriminant bound with lcm(1, …, n), the Lean names of this file) finds no other owner and no second declaration of a name; the base hands exactly these subjects to this roadmap in its scope section. No other open pull request changes the folder or drops an id it cites.
- The planned supplier statement (the rules for sizes) is section 7.4 of this roadmap, with the sentence saying where it belongs; it holds the four rules of the plan, and the base's §2.2 states none of them. The README and the Lean file carry no gap, no pull-request number, no process narrative, no `lemma`, no `set_option`, no machine path. The pull request changes only the package folder.
- EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII, named in three places, is neither on main, nor an open pull request, nor a package; the README says each time that the matter is outside this roadmap and planned there, and names the one step nobody states (the reduction from a Galois group to Ind(a)).

## Not verifiable

- The proposition 𝒮: a hypothesis by design; its truth rests on the source's Lean proof, which was not built.
- No Lean was elaborated in this pass (none is allowed); the elaborated types read are those produced for this head.
- Whether the release named in decision 1 holds the notions of Layers 7–9 under other names: searched by name and by neighbouring words (Voronoi, velocity, relative minimum, derivative minor) in the 816 of its files I could read.

## Source issues

- none

## For the human reviewers

- Scope: LSABC26 is unrefereed (its README: research artifact; NOTICE: a rewriting of the Alpöge et al. release). That release's ClassGroupsAndFieldsProved.lean and CountsFiveExponentials.lean carry the counts; no file of 816 read names relative minima, derivative minors or slow sets.
- Scope: the base roadmap on main rests on the same source, and every count of 8.4, 11.1–11.3 and 13.1–13.6 assumes its proposition 𝒮, of which no roadmap plans a proof.
- Scope: LSABC26 src/Lib/NumberField/House/SmallGenerator.lean credits relative minima to Voronoi (1896) and the small generator to Akhtari–Vaaler–Widmer (2023); the README cites neither. The repository's authors (Sernau; Alpöge et al.) do not match the pull request's author.
- Licence: `IsRelativeMinimum` in `Suggested.lean` agrees in name and in its three clauses with the structure of that name in the same source file (LSABC26 line 33 of that file); the repository's NOTICE states Apache 2.0, copyright Anthropic, PBC.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f57327f7d3959cded0ed2117e1dc272ff0045642", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
