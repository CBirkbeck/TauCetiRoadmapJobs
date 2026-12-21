<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40734#issuecomment-7901308751 -->
Red team round 1 pass a (claude) of 5150bd7

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails unless a maintainers' decision covers it. Field: number theory. Every headline target (9.1, 10.1, 11.3, 12.3, 13.1–13.6) is carried only by LSABC26, an unrefereed Lean repository (GitHub lsernau/abc-lean, 2026), a rewriting of the Alpöge et al. release; decision 1 names that release, whose statement file has the five counts with other constants; no refereed source found for the conditional theorems.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 1 source (docstrings in SmallGenerator, Bounds, RelativeMinimum, TangentLifting/Defs, FewCombinations, RootVelocity/Main and Statements of LSABC26), none shared beyond formulas and statements a dozen words long; largest share LSABC26, 35 of 35 locators; contents compared with LSABC26: it is a file tree with no table of contents, and the layers do not follow its directories (7.1 defines first what its RootVelocity file defines after TangentLifting; Layers 9, 10 and 12 draw on its general library): independent.

**Research link:** Layer 13 gives, conditionally on 𝒮, the ε-bound for l-torsion in class groups, the discriminant multiplicity bound and Malle's upper bound over ℚ, which the docstrings of LSABC26 Statements.lean attribute to Brumer–Silverman, Duke, Zhang, Ellenberg–Venkatesh and Malle (2002); this rests on the source, not on refereed texts read here.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline target is carried only by an unrefereed Lean repository, a rewriting of the release that maintainers' decision 1 names; a maintainer decides whether it is covered. No finding: all 35 sections, the 69 Checks and 7 Examples, the 25 declarations of `Suggested.lean`, every supplier citation and every source locator were recomputed or opened, and nothing false, unowned or overclaimed was found. Four small corrections and two format notes, none blocking.

## C01 — The worked example of Layer 7 is degenerate: on the tangent space it names, every u vanishes and δ = 0

A reader takes the example (the `### Examples` of Layer 7, line 308) as showing a nonzero arithmetic derivation of √2 being bounded by 7.12(i). It shows none. For d = 2, k = ℚ, x = √2 the coordinates are z_(a_0) = −2, z_(a_1) = 0, z_(a_2) = 1. X + 2 has degree 1 and coefficients adding up to 3 ≤ 2², so it is a relation of size 2 ≤ g_2 and forces u_(a_0) = 0; u_(a_1) = 0 because z_(a_1) = 0 (base §2.3(ii)); u_(a_2) = 0 as the text says. So δ(√2, u) = 0 for every u ∈ 𝒯_(g_2)(z), and "7.12(i) bounds abs(δ/√2) by exp(G_2)·r" reads 0 ≤ exp(G_2)·r. The sentence is true; it illustrates nothing. The smallest repair is one clause saying so ("here every coordinate of u vanishes, since X + 2 has size 2, so δ = 0: over ℚ a nonzero δ needs a coefficient of μ of height above g_d·log 2"), or to move the example to a relative case k = ℚ(i) ⊂ F where the coordinates of z are not small integers.

## C02 — The two Checks of 7.4 do not say in which ring they are computed, and fail as written in small characteristic

7.4 opens with "Let R be a commutative ring and S ⊆ R", and its Checks (lines 133–134) then assert that over S = {y} the elements of size 0 are "−1, 0 and 1, three values" and that "2 has size 1 and not size 0, since 2 > 2^0". Both are statements about ℤ (or a ring of characteristic 0): in R = 𝔽₂ the first set has two elements and 2 = 0 has size 0; in R = 𝔽₃, 2 = −1 has size 0. The bound of (iii) is not affected (2 ≤ 4). Add "in R = ℤ[y]" to the first and "in ℤ, with S = ∅" to the second.

## C03 — ArithmeticGaloisDuality §R02.3.1 is listed as a supplier "used in Layer 10" but stands on no Needs line of Layer 10

The supplier contracts (line 828) say the convention of ArithmeticGaloisDuality §R02.3.1 is "used in Layer 10 for extensions L/K", and the opening of Layer 10 (line 433) calls its notion of "unramified outside S" that convention; but the Needs lines of 10.1 and 10.2 (lines 453, 472) and the Dependencies paragraph of Layer 10 (line 500) name only the base's §1.2. I opened ArithmeticGaloisDuality §R02.3.1 on main: it states the convention as written here (Mathlib's `Algebra.IsUnramifiedIn` at every finite place outside S, no wrapper predicate) and the containment of n-th roots of S-units. Since Layer 10 defines the notion directly on Mathlib's predicate, nothing is unowned; the text is only inconsistent about whether this is a dependency. Either add `ArithmeticGaloisDuality §R02.3.1` to the Needs of 10.1 and to the Dependencies paragraph, or say in the contract entry that the section is cited for comparison and nothing of it is used.

## C04 — `finite_and_ncard_embeddedFields_discr_eq_le` (13.2) is the same kind of immediate consequence of 11.3 that the module docstring gives as the reason for leaving 13.1 and 13.3 out

The module docstring of `Suggested.lean` (lines 41–44) says 13.1, 13.3 and 13.6 "follow from these in a line each" and are therefore stated in the README only. 13.2 follows from 11.3 in the same way: a field with abs(disc K) = D is unramified outside D (base §1.2(i)), so the set is a subset of U(d, D), which is the whole route of 13.2 through the second count of 12.2. It is not a one-tactic statement (the passage through `embeddedDiscr` and Mathlib's `NumberField.not_dvd_discr_iff_isUnramifiedIn` takes a few lines), so this is a matter of consistency rather than of padding: the file would either drop 13.2 (the README keeps it) or the docstring would say why 13.2 is kept when 13.1 is not. The same sentence of the docstring would then also match the README's "Formal statements" paragraph.

## N01 — The Summary's list of headline theorems (four bullets, lines 9–12) names neither 10.1 nor 13.2, which the "Formal statements" paragraph (line 41) and the Lean file call headline theorems; one of the two lists would be brought to the other.

## N02 — "a kept variant" (Scope and ownership, line 769) describes a decision about the text rather than the mathematics; "a variant" says the same.

## The adversarial pass

One row per statement; "base" is EffectiveCountsOfNumberFieldsAndClassGroupTorsion.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, degree parameter | d = 0, 1, 8 | d=1: t=6, t^6=46656, g_1=6^12=2176782336; chain d < t^6 < g_d < G_d holds for d ≤ 8 exactly | true | none |
| 7.1 δ(x,u) | d=2, x=√2, u=(1,0,0); x=3, d=1; d=0 | −4/(2√2) = −√2 = 4·(−1/(2√2)); δ(3,u) = −(u_0+3u_1); p(x+ϑy) = μ(x)+ϑ(μ′(x)y+(d!)²ν(x)) | true; sign agrees with the source's root velocity −ν(x)/μ′(x) | none |
| 7.2 (i)–(iv) | a=0; a=1/s; infinite place; s=0 | [1/s]_c·(s+ϑs′) = 1+ϑ(s′/s − c·ord s); a=0 gives vel 0 ≤ r; {ϑs′}: vel = a·s′ unbounded unless s′=0 | true | none |
| 7.2 Checks | {1, 4+ϑ} at 2; {p+ϑp}, c=1, r=1/p; {2+ϑ} at ∞ | vel = a with abs_2(a) ≤ 1; a=1/4 gives abs_2 = 4; (1/p)(1−ϑ)·p(1+ϑ) = 1; largest a = 1/2 | true | none |
| 7.3 | empty family; subfamily; Check at y=p | I=∅: vel λ(1) = 0 ≤ r iff r ≥ 0; a(1+ϑ·ord a)·p(1−ϑ·ord a) = ap, vel 0; evaluation at p gives vel −1 at a=1/p | true | none |
| 7.4 (i)–(iv) | n=0,1; S={y}, g=0; l-th derivative | n! ≤ 2^(n²); (2^(g+2))^((g+1)^n); Σ_(i=l..d) i!/(i−l)! = (d+1)!/((l+1)(d−l)!) ≤ (d+1)! ≤ 2^((2d+1)(2d+2)) | true; Checks see C02 | C02 |
| 7.5 | n=0 (Δ_∅ = 1, row of zeros, 0^1·r = 0), n=1 | pos(v) = y·pos(N)·adj(pos N)/γ = y; entry at κ(l) has position x_l; n terms ≤ r each | true | none |
| 7.6 | ι=∅, N=0; y=0 | y=0: l₀=0, η=1; unit minor [η]^(N+1) of position ≠ 0; positions y^l/y^(l₀) ≤ 1 | true | none |
| 7.7 (i)–(iii) | n=0,m=1,g′=8; threshold n ≤ 11 | 11 > 2; at n=0: 20052 < 2^50; least margin 35.7 bits over n ≤ 11; 9m² bound needs m ≥ 2; x_p ≤ 2^(m+2), u_i⁰ ≤ 2^(m+3) | true | none |
| 7.8 | g=0,1,2 | (g+3)2^g+g vs 2^(3g): 3>1, 9>8, 22≤64; Q^♯ size: (g+1)·2^g ≤ 2^(2g+2); 50(2#V+2)² = 200(#V+1)² | true | none |
| 7.9 | d=1 family of 7.11 | (2d²+1)(8d³+14d²+6d+1) identity checked for d<30; d=1: 1800 ≤ 7776, 87 ≤ 7776; (N+1)(n+N+1) ≥ (N+1)·log₂(2^n+N+1) | true | none |
| 7.10 | d=1; rows of T for i=0,1,≥2; first column | T rows (a(y−j), a/γ₁,0…), (0,1,…,1), C(s_m,s_(i−1)); first column (−ϑ·vel Z₀,0,…); f_T = multinomial, divides s_(n+1)!; n+2+3(d+1)² ≤ 4(d+1)² | true | none |
| 7.11 | d=0 (vacuous), d=1 numbers, k=F=ℚ, x=3, w=3, c=1/3 | 3·6^11 = 1088391168 ≤ 6^12; 4b+1 = 31105; c′ = d_w·d!·c, d_w·ord_w = d!·ord_q; conclusion fails at a=1/3 with value 3 > 1, hypothesis at a_0 gives abs_3(c) = 3 > 1; all inequalities exact for d ≤ 8 | true | none |
| 7.12 | c=0 (c′=0), x=j, a=1 | x=j: abs(aδ) bounded for all a, so δ=0; (ii): abs(δ) ≤ exp(0)·r | true | none |
| 7.13 | deg μ > d; u=(−2,0,1) at √2 | ν = X²−2, δ=0, u≠0, excluded by X_(a_2) − 1 | true | none |
| 7.14 | x=0, d=1, f=2a_1; x=2 | h(2) = log 2 > 0 = bound at H=0; g(n+1)log 2 + g·n·h(x) ≤ g(2d+1)H for H ≥ 1 | true | none |
| Layer 7 example | u on 𝒯_(g_2)(z) | u_(a_0)=u_(a_1)=u_(a_2)=0, δ=0 | true, degenerate | C01 |
| 8.1 | units; ℚ; 1+√3; 2; 1+i | norm −2; (1+√3)/2 = 1.366 < (2+√3)^k < 2.732 has no k (1, 3.73) | true | none |
| 8.2 | p∤m, p∣m, m=p², p=2; K=ℚ, α∈ℤ | p∤m: abs(c) ≤ p = exp(step); p∣m: abs(c·ord_p m) = abs(c) ≤ 1; m=4: abs_2(c) ≤ 2 > 2^(1/e) | true | none |
| 8.3 | K=ℚ, α=±1; infinite place | w(δ) ≤ exp(G_d − R₀)·w(α) < w(α); h(m) = log m | true | none |
| 8.4 | d < σ(s); transcendental α | #ι ≤ 1+g_d < σ(s); Σ η ≤ σ(s)² ≤ σ(s+1); d·2^(2σ(s+1)) ≤ 2^(σ(s+26)) | true | none |
| 9.1 | K=ℚ; ℚ(√2); ℚ(√−5), k=ℚ; ℚ(i), k=ℚ | ∏Y^mult = e^(m₀)·√abs(disc) > (2/π)^(r₂)·√abs(disc) (Mathlib factor 2^(r₁)π^(r₂) against 2^(n−r₂)); ℚ(√2): Y=20.9, candidates of norm ±1, ±2 only (5.83·0.368 = 2.14), minimum 3+2√2, h = 0.881 ≤ 1.520; ℚ(i): Y = 3.84 | true | none |
| 10.1 | ℚ(ζ₈)/ℚ(i); ℚ(√2); m=1 with ℚ(√p) | 1.386 ≤ 0.693+0.347+0.693; 256 = 16·N(𝔡), 𝔡 = P⁴, 4 ≤ 1+4; exponent 3 = 1+2; tame part ≤ (n−1)·Σ log N(v) | true | none |
| 10.2 | z=−1, 3, 12, l=2; z=0; K=ℚ(i), z=2 | ord_2(12)=2, ord_3(12)=1; x=y/u has x^l a v-unit | true | none |
| 10.3 | ℚ(√2,√3); ℚ(ζ₇); inseparable | 5 ≤ 16; 4 subgroups of ℤ/6; cosets of H number [L:k] | true | none |
| 11.1 | σ=m=2 | 30.69 ≤ 44.36; 1280 ≤ 2048; exp(H/σ(s+10)) = m^(1/σ(s)); level s+10+27 = s+37 | true | none |
| 11.2 | m=1; U(2,2) | (2m)^(1/σ) ≤ 2·m^(1/σ); 2^(2d+1) ≤ 2^(σ(s+37)) | true | none |
| 11.3 | d=0, 1, 2, 60; quadratic counts | 2·4^8 = 2^17 vs 2^79, margin 62 bits, least over d ≤ 60 (also holds for d < 2000); 79+1521 = 1600; U(2,m) = 1,4,2,8,16,32 for m = 1,2,3,6,30,210 and the formula 2^r, 2^(r+2) recounted for m ≤ 300 with radical ≤ 1250 | true | none |
| 11.4 | n=0, l=d′=2; l=0,1 | 8·65536 > 65536; l(l+1) ≤ (d′+40)²; y+b ≤ y² | true | none |
| 12.1 | cyclic cubic 49; x³−x−1; ℚ(∛2) | ind ≤ Σ(e−1)f from [K:ℚ] − ind ≥ Σ f; floorRoot 2 49 = 7; −108 = −2²·3³ | true | none |
| 12.2 | a=1; D=1; d=0 | r_K^a ≤ X; X^(1/a) sets of ≤ C·X^ε; C ≥ 0 from m=1 | true | none |
| 12.3 | ℚ; ℚ(√−5), l=2; ℚ(√−420); l=3 | h(−20)=2, (2,1+√−5)² = (2); h(−420) = 8; y_c = z_c/y_c² | true | none |
| 13.1–13.4 | d=0,1; fundamental discriminants | 6, 61, 607, 6086 for abs(D) ≤ 10, 10², 10³, 10⁴; at most 2 fields per abs(D), first pair at 8; 2^(r+2) ≤ 2^(2^n+2)·m^(1/n) | true | none |
| 13.5 | l=1; class numbers | h = 2, 4, 8, 16 at −15, −84, −420, −5460; 3 at −23; 27 at −3299; 1 at −163; 45² = 2025, 47² = 2209; l^(1/n) ≤ l | true | none |
| 13.6 | quantifier order | C = A(d,n) with 1/n < ε, independent of a; (e′) C = l^l·l^ε·A(d·l,n) | true; agrees with the source's order ∃C after d, ε (and a, l) | none |
| Layer 13 example | d=2, n=1 | 42² = 1764; 40² = 1600; B(1,1,1) = A(2,1) | true | none |

## Declarations of Suggested.lean (25)

| declaration | context and binders | against the README | result |
|---|---|---|---|
| `placeOrd`, `placeStep`, `placeAbs`, `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight`, `logTangentNorm`, `IsShortAt`, `HasShortFamily`, `ShortTangentStatement` (11) | no section variables; all binders in each signature | compared token for token with the base's `Suggested.lean` on main: identical bodies and signatures | "with the same values" holds |
| `embeddedFields`, `fieldsUnramifiedOutside`, `embeddedDiscr`, `embeddingIndex`, `SatisfiesIndexCondition`, `fieldCountConstant` (6) | `[Field A] [CharZero A]`; real bodies | base §1.1, §1.2 and Conventions: (p) of ℤ unramified in 𝓞_K for p ∤ m; finrank minus number of orbits of τ ↦ γ∘τ (natural subtraction harmless: orbits ≤ #Hom = finrank when A is algebraically closed); `Nat.tower 4 ((n+1)^2^(d+40)^2)` with Tau Ceti's `tower 0 h = h`, so A(d,0) = 65536 | agree |
| `IsRelativeMinimum` | `[NumberField K]` | 8.1 | agrees |
| `exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le` | φ : K →+* ℂ, k : IntermediateField ℚ K, hypothesis "not real ⇒ some x ∈ k with Im φ(x) ≠ 0" | 9.1 first paragraph; K = ℚ gives α = ±1 | true as typed |
| `log_rootDiscr_le_of_isUnramifiedIn_of_not_mem` | `[Algebra K L]`, S a `Finset` of height-one primes | 10.1, with `Nat.lcmUpto (finrank K L)`; S = ∅, L = K gives 0 ≤ 0 | true as typed |
| `finite_and_ncard_fieldsUnramifiedOutside_le` | `[IsAlgClosed A] [CharZero A]`, 1 ≤ n, 1 ≤ m | 11.3; d = 0 gives the empty set | agrees |
| `card_pow_eq_one_classGroup_le_pow_mul_ncard` | A and K in separate universes, 1 ≤ l | 12.3; the `ncard` is of a finite set since l·abs(disc K) ≥ 1, so no junk value | agrees |
| `finite_and_ncard_embeddedFields_discr_eq_le` | 1 ≤ n, 1 ≤ D | 13.2 | agrees; see C04 |
| `finite_and_ncard_satisfiesIndexCondition_le` | 1 ≤ a, 1 ≤ n, 1 ≤ X, real exponent 1/a + 1/n | 13.4 | agrees |
| `card_pow_eq_one_classGroup_le_fieldCountConstant` | finrank ≤ d, constant at d·l + 1 | 13.5 | agrees |

The elaborated types of all 25 were read; none lost a binder. `𝒮` as repeated was instantiated at ι = τ = ∅: hypothesis 6 forces B·ℓ ≥ 1, the empty family gives alternative (ii), so the hypothesis of the conditional theorems is not refuted by the degenerate case. Headlines of the README's Summary (9.1; 12.3; 11.3; 13.5 and 13.4) are all stated; nothing statable is absent, nothing is a stand-in.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1, 7.4, 7.11, 7.13 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes, on main | yes: size of polynomials and of ring elements, product g+g′, sum max+1, monotone | |
| 7.2, 7.11, 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | yes: ord additive, value group exp(step·ℤ), ord_w = e(w∣q)·ord_q, integrality at primes | |
| 7.11, 7.12, 7.13, 8.2, 8.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes: (i), (ii) for g ≥ 1, (v) with α = ∅ | |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.5 | yes | yes: (i) with ρ = 1 gives abs(c) ≤ exp(step) | |
| 8.3, 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.7 | yes | yes: slow vectors, R(g, C, η, H) | |
| 8.4, 11.1, 11.2, 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes: (i)–(iv) | |
| 11.3, 11.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.8 | yes | yes: (i), (iii) for X ≥ 2, (v) | |
| 8.4, 11.1–11.3, 13.1–13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes: 𝒮 | |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §6.3 | yes | yes: T₄(σ(s+26))·e^(H/σ(s))·e^(Ση), for η ≥ 0, H ≥ 0 | |
| 8.2, 10.1, 10.2, 11.1–11.4, 12.1–12.3, 13.1–13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes: (i), (ii), (iii), B = A(d·l+1, n) | |
| 13.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes, on main | yes: the constant A(d, n) of §1.2 and the proposition 𝒮 of §3.1 | the same two sections as in the two rows above, listed for 13.2 alone |
| 13.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes, on main | yes: B = A(d·l+1, n) of §1.2 and the proposition 𝒮 of §3.1 | the same two sections, listed for 13.5 alone |
| 12.1, 12.2, 13.3, 13.4, 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes: ind, Ind(a), Ind(1) for every field | |
| 10.3, 12.2 | ArithmeticStatisticsPartI §0.7 | yes | yes: embedded fields in a field of characteristic 0 | |
| 12.3, 13.5, 13.6 | ArithmeticStatisticsPartIV §3.1 | yes | yes: h_m(K) as `Nat.card` of the m-torsion of `ClassGroup (𝓞 K)` | |
| Layer 10 opening, contracts | ArithmeticGaloisDuality §R02.3.1 | yes | yes: the convention; roots of S-units | on no Needs line: C03 |
| Checks of 11.3, 13.3 | ArithmeticStatisticsPartV §3.3 | yes | yes: its unit on the count of quadratic fields by fundamental discriminants | Checks only |
| Check of 13.5 | ImaginaryQuadraticClassNumber §§1.3 and 2.3 | yes | yes: h(D) ≤ √abs(D)·(1 + log abs(D))/π for D ≠ −3, −4 | Checks only |
| Scope | ExplicitNumberFields §0.7; completed NumberFieldArithmetic | yes | Serre's bound (not used); tame and wild exponents | |

Direction check, output: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`. Needs of sections, output: `sections: 0 finding(s)` (cycles, unresolved and held citations, sections without needs, unsectioned layers).

## Verified sound

- README: 836 lines read in full; 35 sections, each with its Needs line, locator and Checks; 69 Checks and 7 Examples evaluated (all true; two under-specified, C02; one degenerate, C01).
- Proof routes recomputed line by line for the routes that are this roadmap's own (7.10, 7.11 tangency over F, 7.14, 9.1, 10.1, 12.1) and for 7.5–7.9, 8.2–8.4, 11.1–11.4, 12.2, 12.3, 13.5; every numerical inequality was checked exactly where the text claims an exact computation.
- Pinned libraries: all 89 Mathlib and Tau Ceti names of the README exist at the pins; opened and compared with their use: the radical-extension theorem of Tau Ceti (hypotheses n ∉ v and v(a) = 1), the wild bound (multiplicity of the relative different ≤ e − 1 + multiplicity of (e)), the root discriminant in towers, `Nat.lcmUpto_le_four_pow`, `Nat.tower`, `Nat.floorRoot` and `Nat.pow_dvd_iff_dvd_floorRoot`, Mathlib's Minkowski statement with `minkowskiBound` and `convexBodyLT_volume`, `Field.primitive_element_iff_algHom_eq_of_eval`, `IsGalois.normalClosure_of_isSeparable` (needs the ambient field normal, as the route arranges), `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`, the height declarations. No pinned declaration proves a target of this roadmap; the library's discriminant statements for restricted ramification do not include 10.1.
- Ownership: on main, no other roadmap states relative minima, derivative minors, the bound 2^([L:k]) or the l-th-root criterion with an order divisible by l; no open roadmap declares any Lean name of this file.
- Sources: 35 locators, about 90 declaration names in 26 files of LSABC26 (the three further files named only for comparison included), each file fetched and each name found in the file cited; the statements compared with the README for 8.1, 8.3, 9.1, 10.1, 7.2, 7.7, 7.11 and the ten statements of 13 (constants, hypotheses and quantifier order agree; the bound of 9.1 and the lcm form of 10.1 are sharper than the source's, as the README says).
- Policy: no pull-request number, process narrative, `lemma`, `set_option`, gap or machine path; the pull request changes only the package folder and its report; the one planned supplier statement (the size rules) is 7.4, a section of this roadmap, as recorded.

## Not verifiable

- The proposition 𝒮 itself: stated, not proved, by design; its truth rests on the source's Lean proof, which was not built here.
- Ownership against the open pull requests by object (rather than by name): the search over open heads returns aggregated matches for common words, so only the Lean names and the terms "derivative minor" and "IsRelativeMinimum" were settled there (no match).
- No Lean was elaborated in this pass; the elaborated types read are those produced for the head under review.

Source independence: 12 passages compared with 1 source (docstrings in SmallGenerator, Bounds, RelativeMinimum, TangentLifting/Defs, FewCombinations, RootVelocity/Main and Statements of LSABC26), none shared beyond formulas and statements a dozen words long; largest share LSABC26, 35 of 35 locators; contents compared with LSABC26: it is a file tree with no table of contents, and the layers do not follow its directories (7.1 defines first what its RootVelocity file defines after TangentLifting; Layers 9, 10 and 12 draw on its general library): independent.

Research link: Layer 13 gives, conditionally on 𝒮, the ε-bound for l-torsion in class groups, the discriminant multiplicity bound and Malle's upper bound over ℚ, which the docstrings of LSABC26 Statements.lean attribute to Brumer–Silverman, Duke, Zhang, Ellenberg–Venkatesh and Malle (2002); this rests on the source, not on refereed texts read here.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails unless a maintainers' decision covers it. Field: number theory. Every headline target (9.1, 10.1, 11.3, 12.3, 13.1–13.6) is carried only by LSABC26, an unrefereed Lean repository (GitHub lsernau/abc-lean, 2026), a rewriting of the Alpöge et al. release; decision 1 names that release, whose statement file has the five counts with other constants; no refereed source found for the conditional theorems.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap cites the rewriting (lsernau/abc-lean), not the release decision 1 names; that release's `statements/ClassGroupsAndFields.lean` states the five counts with towers of height 5 and 6, not T₄. The base roadmap on main rests on the same source.
- Scope: relative minima and derivative minors (central notions of Layers 7–9) were found in LSABC26 only; whether the release named in decision 1 carries them was not checked.
- Licence: `IsRelativeMinimum` in `Suggested.lean` agrees in name, binder names and body with LSABC26 src/Lib/NumberField/House/SmallGenerator.lean; 13.2, 13.4, 13.5 parallel its Statements.lean. The source's README states Apache-2.0, copyright Anthropic PBC.
- Personal mathematics: the source's named authors are Luke Sernau and Levent Alpöge et al., with Claude; the brief names no pull-request author to compare them with.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5150bd7b5c07dc096b34fd21ee4678e7fee2608b", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
