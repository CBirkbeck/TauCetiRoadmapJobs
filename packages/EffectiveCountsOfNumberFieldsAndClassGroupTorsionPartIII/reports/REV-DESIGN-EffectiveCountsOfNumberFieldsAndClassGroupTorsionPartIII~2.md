<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39659#issuecomment-7870171431 -->
Review (claude) of a55a130

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. But 𝒮, the constants A(d, n) and the ten statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository, and the size of H(N) by no source. Maintainers' decision 1 names a different repository; not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 18 passages compared with 3 sources (serre1981: Propositions 2, 4, 5, 6, the corollary of Proposition 2, the inequality (5) and the example of §1.4; kluners2005: the opening paragraph of §1, Definitions 1.1 and 1.2, Conjecture 1.3; LSABC26: the docstrings of Statements.classGroup_torsion_le, card_numberFields_discr_le, malle_upper_bound, card_numberFields_discr_eq, card_numberFields_unramified_outside in Statements.lean and of log_rootDiscr_le, differentExponent_le_ramificationIdx_mul, natAbs_discr_le in Bounds.lean), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean (ten statements: torsion, bounded discriminant, Malle, given discriminant, unramified outside m, each followed by its explicit form): independent, the layers are by subject and Layer 18 runs in another order.

**Research link:** Layers 16–17 identify the family's index-condition count with the upper half of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 draws on the field counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The worked example on generators says that the second part's §9.1 generates every number field over ℚ by a relative minimum all of whose conjugates but one are at most e^(−1); for a field with no real place §9.1 gives neither

   A reader who takes the sentence at its word has, for every number field K of degree n, a generator α over ℚ of height at most 1 + log D_K/(2n) with one large conjugate, and the comparison of slopes that follows (1/(2n) against 1/(2n − 2)) is then read for every field. In "Worked examples", first item (line 508), the sentence is: §9.1 "generates a number field K of degree n by a relative minimum α with h(α) ≤ 1 + log D_K/(2n), all of whose conjugates but one are at most e^(−1)". The second part's §9.1 states something narrower: for an infinite place w₀ and a subfield k whose image under the embedding defining w₀ is not real unless w₀ is real, K = k(α), with w(α) ≤ e^(−1) at every infinite place w ≠ w₀. So α generates K over k, and over ℚ only when w₀ is real; and when w₀ is complex two conjugates, not one, are large.

   The instance is in §9.1's own third Check. For K = ℚ(i) the place w₀ is complex, k = ℚ is excluded, the relative minima of the box are ±1 and ±i, and with k = ℚ(i) the choice α = 1 is allowed: ℚ(1) ≠ K. For α = i both conjugates have absolute value 1 > e^(−1). So at ℚ(i) the README's sentence fails in both clauses.

   The smallest change keeps the example and the comparison: "for a number field K of degree n with a real place w₀, §9.1 (at k = ℚ) generates K by a relative minimum α with h(α) ≤ 1 + log D_K/(2n) whose conjugates other than the one at w₀ are at most e^(−1) in absolute value; for a field with no real place it generates K only over a subfield k that is not real at w₀." Tested on the two instances: at ℚ(√2), α = 3 + 2√2 has conjugate 0.172 ≤ e^(−1) and h(α) = 0.881 ≤ 1.520, as the example says; at ℚ(i) the repaired sentence claims nothing over ℚ.

**Summary.** Possibly out of scope: 𝒮, the constants and the ten statements compared rest only on an unrefereed Lean repository, and the size of the Hermite count on no source. All seven remarks of the first round are repaired, and every statement, Check, locator and library name I recomputed or opened holds. The design still needs changes for one sentence: the worked example on generators quotes the second part's §9.1 as generating every number field over ℚ with all conjugates but one small, which fails for a field with no real place (R01, P2). There are two small corrections and two format notes, none blocking.

Source independence: 18 passages compared with 3 sources (serre1981: Propositions 2, 4, 5, 6, the corollary of Proposition 2, the inequality (5) and the example of §1.4; kluners2005: the opening paragraph of §1, Definitions 1.1 and 1.2, Conjecture 1.3; LSABC26: the docstrings of Statements.classGroup_torsion_le, card_numberFields_discr_le, malle_upper_bound, card_numberFields_discr_eq, card_numberFields_unramified_outside in Statements.lean and of log_rootDiscr_le, differentExponent_le_ramificationIdx_mul, natAbs_discr_le in Bounds.lean), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean (ten statements: torsion, bounded discriminant, Malle, given discriminant, unramified outside m, each followed by its explicit form): independent, the layers are by subject and Layer 18 runs in another order.

Research link: Layers 16–17 identify the family's index-condition count with the upper half of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 draws on the field counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. But 𝒮, the constants A(d, n) and the ten statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository, and the size of H(N) by no source. Maintainers' decision 1 names a different repository; not applied.

## C01 — The third headline of the Summary gives Malle's bound without saying which n′ and x

The Summary (line 9) says "Given 𝒮, the second part's count becomes Malle's upper bound Z(ℚ, G; x) ≤ A(n, n′)·x^(a(G) + 1/n′) for every transitive G ≠ 1 in S_n". Section 17.2 has "every n′ ≥ 1 and every real x ≥ 1"; n′ is otherwise a free letter, and at n′ = 0 the exponent 1/n′ has no meaning (the second part's §13.4, from which the bound comes, also needs n ≥ 1). Add "for every natural n′ ≥ 1 and every real x ≥ 1". This is the same kind of slip as the missing "d, m ≥ 1" that the first round found in the second headline; I found no other headline with a free parameter.

## C02 — In 18.3 the square discriminant of a cyclic cubic field is taken from inside a proof of ArithmeticStatisticsPartV §3.3, and the supplier contract lists it as if that section stated it

The route of 18.3 (line 419) needs: a cubic field whose discriminant is a fundamental discriminant is not Galois. It gets this from "a cyclic cubic field has a square discriminant (ArithmeticStatisticsPartV §3.3, the proof of the lemma on nowhere totally ramified cubic fields)", and the contract for §3.3 (line 582) lists "a cyclic cubic field has square discriminant" among what that section gives. In §3.3 the sentence stands in the proof of part (a) of "Nowhere totally ramified cubic fields and unramified cubic extensions of the resolvent" (a cyclic cubic field has Disc = f²); the stated parts (a)–(c) do not contain it, and (a), "nowhere totally ramified implies not Galois", does not give what 18.3 uses. I found no declaration for it at the pins (a search of Mathlib and Tau Ceti for a square field discriminant of a cubic or Galois field finds only polynomial statements, in `TauCeti/Algebra/Polynomial/SpecificDegree.lean`). The fact is true and standard, so nothing is wrong; an implementer has no target to cite. Would you state it in 18.3 as a line of its own with its short route (the Galois group of a cyclic cubic field lies in A₃, so the discriminant of the minimal polynomial of an integral generator is a rational square, and it differs from disc K by the square of an index), and move it out of the contract for §3.3?

## N01 — The paragraph of Klüners cited in 16.1 is the first of §1

16.1 (line 213) and the manifest cite "§1, the paragraph before Definition 1.1". The sentence used (an extension has Galois group G when the group of its normal closure is G and the field is fixed by a point stabiliser) is in the opening paragraph of §1 (kluners2005 lines 13–16); the paragraph immediately before Definition 1.1 (lines 28–30) introduces Malle's conjecture. "The opening paragraph of §1" finds it at once.

## N02 — The Conventions cite, for "at most H(N) fields", a declaration that bounds a cardinality only

Under "The Hermite count" (line 29), "at most H(N) embedded fields" is cited to Tau Ceti's `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`, whose conclusion is an inequality for `Set.ncard`; with the roadmap's reading of "at most" (finite, with at most that many elements) the finiteness is Mathlib's `NumberField.finite_of_discr_bdd`, which the contracts already list. Naming it beside the Tau Ceti declaration there (and in the route of 15.2) would match the convention.

## The repairs of the first round

| remark of round 1 | state | the repaired passage |
|---|---|---|
| F01 (P2), the Galois group on embeddings defined again | repaired | 16.1: "The Galois group G_K of K is the image of this action … It is the group that the Galois-group restriction of ArithmeticStatisticsPartIV §3.1 uses, there with A an algebraic closure of ℚ and here over every algebraically closed A of characteristic 0; the two agree by (ii)"; §3.1 is in the *Needs:* line, the Dependencies, the contracts and the scope, which now owns "the properties of the Galois group … over an arbitrary A", not the group |
| C01, the source's form of the bound | repaired | 14.1: "the form with 1/[K:ℚ] in place of (n − 1)/(n·[K:ℚ]) and 6n in place of the last sum … the form with log lcm(1, …, n) is that of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1" (LSABC26, Bounds.lean, lines 81–83 and 162–164 agree) |
| C02, m ≥ 1 in the Summary | repaired | "Without 𝒮, for all naturals d, m ≥ 1, at most 2^(2·(d·log₂(rad(m)·lcm(1, …, d)) + 3)³) fields …" |
| C03, sections of the second part missing from the needs | repaired | 15.3: "*Needs:* §15.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§13.1–13.4"; 18.1 has §§13.1–13.4, 18.6 has §13.5; the contracts state §§13.1–13.3 and 13.5; §§8.3 and 9.1 are under "Used in Checks only" |
| N01, "the tree proves" | repaired | "against what the library proves and the tree states"; Layer 18 is "The cases that follow from the tree's counts without 𝒮" |
| N02, "Galois-theoretic" | repaired | "The discriminant bounds of Layer 14 are cited from Serre's article" |
| N03, Conjecture 1.3 | repaired | 17.2: "Malle's conjecture in its asymptotic form, whose weak form, that of ArithmeticStatisticsPartV §3.9, is meant here"; the manifest locator names the paragraph of §1 (see N01) |

The same patterns were looked for in the rest of the text: a second definition of a supplier's object (none: Malle's invariants, Z, h_l, U(d, m), Ind(a), the constants and 𝒮 are all cited); a headline with a dropped hypothesis (C01); a needs line missing a section the statement names (none found; the forward references of the Checks of 15.2, 17.1 and 17.3 to 15.3, 18.1 and 18.5 are in Checks only); a description of a source that the source does not bear out (N01).

## Citations of other roadmaps in the sections the repairs changed

The family's base and second part are not in the roadmap repository: the base was read in its board package and the second part in its accepted board design. The others were read on main; none of their files changed between the first round and this one.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes (board package) | yes | A(d, n) = T₄((n+1)^(2^((d+40)²))), A(d, 0) = 65536 |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes (board package) | yes | the proposition 𝒮 |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§13.1–13.4 | yes (board design) | yes | given 𝒮, A(d, n)·m^(1/n), ·D^(1/n), ·X^(1+1/n), ·X^(1/a+1/n), n ≥ 1 |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes (board package) | yes | ind(K, γ), Ind(a), items (i)–(iii) |
| 16.1 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded fields, n/#Aut embedded representatives |
| 16.1 | ArithmeticStatisticsPartIV §3.1 | yes | yes | "Number field counting function": image of Gal(ℚ̄/ℚ) on the n embeddings through `MulAction.toPermHom`, conjugate to Γ; equal to the permutation Galois group of the minimal polynomial of a primitive element |
| 16.1 | ArithmeticStatisticsPartV §3.9 | yes | yes | ind(g) = #support − #cycles; Z(k, G; x) in a fixed algebraic closure |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes (board package) | yes | |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§13.1–13.4 | yes (board design) | yes | their own Checks give the elementary bounds 2^(r+2), 2 and 2X used here |
| 18.1 | ArithmeticStatisticsPartV §3.3 | yes | yes | quadratic fields ↔ fundamental discriminants ≠ 1 |
| 18.6 | ArithmeticStatisticsPartIV §3.1 | yes | yes | h_m(K) |
| 18.6 | ExplicitNumberFields §5.3 | yes | yes | third form, every n ≥ 1, no finite verification |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes (board package) | yes | B(d, l, n) = A(d·l + 1, n) |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.5 | yes (board design) | yes | B(d, l, n)·abs(disc K)^(1/n), l, n ≥ 1, given 𝒮 |

The citations of the sections no repair touched were resolved again under their numbers (ArithmeticStatisticsPartV §§3.3, 3.9, 3.26, 3.28, 3.29, 3.35; AnalyticNumberTheoryPartII §5.7; ExplicitNumberFields §§0.7, 5.3; ImaginaryQuadraticClassNumber §2.3; EffectiveBoundsPartII §§0.3, 5.6; NumberFieldEnumeration §1.3; FaltingsFinitenessAndIsogenyTheorems §R28.1.4; ArithmeticGaloisDuality §R02.3.1; the second part's §§8.3, 9.1, 10.1, 12.2, 12.3, 13.6), and I read again §3.3 (C02), §3.9, §5.3, §5.7, §0.7, §0.3, §5.6, §1.3, §3.28 and the second part's §§9.1 (R01), 10.1, 12.2, 12.3, 13.1–13.6.

## Adversarial table

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, H(1) and the constants | N = 1 at the pinned definitions; A(d, 0) | D₁ = max(1, ⌊0.946⌋) = 1, M₁ = 3, C₁ = ⌈√10⌉ = 4, H = 9²·1 = 81; T₄(1) = 65536; lcm(1..6) = 60 | holds | none |
| 14.1 over ℚ | ℚ(√2), ℚ(2^(1/4)), ℚ(∛3), ℚ(ζ₇), ℚ(√5), ℚ(√6); Serre's example p^(m·n + n − 1) | 8 = 2·2²; 2¹¹ = 2³·2⁸; 3⁵ = 3²·3³; 7⁵ = 7⁵·7⁰; 5 = 5; 24 = 6·2²; Serre's exponent at (2,1), (2,2), (3,1): 3, 11, 5 | equality in all six | none |
| 14.1 relative; S = ∅; n = 1 | ℚ(ζ₈)/ℚ(i); ℚ(√−5, i)/ℚ(√−5); L = K | 2·log 2 ≤ (1 + 1/4 + 1)·log 2; 400^(1/4) = √20 on both sides; 0 ≤ 0 | holds | none |
| 14.1 route | tame and wild sums | Σ_(P\|v)(e_P − 1)f_P = n − Σ f_P ≤ n − 1; wild sum over v \| p equals ⌊log_p n⌋·log p·n·Σ_v e(v\|p)f(v\|p) ≤ ⌊log_p n⌋·log p·n·[K:ℚ] | holds | none |
| 14.2(a), (b) | termwise; ℚ(√−2); Serre's Proposition 4′ divided by [E:ℚ] | (n−1)/(n[K:ℚ]) ≤ 1/[K:ℚ]; Σ_(v\|p) log N(v) ≤ [K:ℚ]·log p; 8 against 16 and 8 | holds | none |
| 14.2(c) | n ≤ 5000 | log n! − 6n = −0.2065 at 1092, 0.7902 at 1093, least at 403 (e⁶ = 403.43), negative exactly for n ≤ 1092; Stirling: −0.1255 at 1092, 0.7901 at 1093; lcm(1..4) = 12 < 24 | holds | none |
| 14.2 Check, Galois | ℚ(ζ₇); splitting field of x³ − 2 | 9.730 against 20.480; 23.868 against 19.709, log 34992 = 10.463 | neither implies the other | none |
| 15.1(i)–(iv) | every N ≤ 5000 exactly; N = ⌊2^(k/10)⌋, 123 ≤ k ≤ 4000, in logarithms | (i), (ii), (iii) hold throughout; least margins 6.02 bits (N = 2) and 47.66 bits; H nondecreasing for N ≤ 5000; log₂ H = 6.34, 68.54, 146.14, 436.97, 8535.86, 876544.6 at N = 1, 10, 24, 120, 10⁶, 2¹⁰⁰ with D = 1, 3, 4, 6, 17, 81 | holds | none |
| 15.1 route | constants | log 2/log(3π/4) = 0.80876, log(9/4)/log(3π/4) = 0.94619, (3π/4)^0.9 = 2.163 < 2.25; (0.8L + 0.9)(0.8L − 0.1) = 0.64L² + 0.64L − 0.09; log₂(L + 1) ≤ L needs L ≥ 1, which the case N ≥ 2 has | holds | none |
| 15.2 | U(2, 6), U(2, 30), d = 1, m = 1, m = 0 | N₂(6) = 24, attained by discriminant 24; N₂(30) = 120, #U = 16; N₁(m) = N_d(1) = 1 ≤ 81; U(2, 0) infinite | holds for m ≥ 1 | none |
| 15.3(a)–(c) and its closing paragraph | L = 3.2, 3.3; D = 1..299; n′ = 0; X not an integer | 0.195L³ − 2L = −0.010, 0.408; 2(1.25D + 4.25)³ < 2^((D+40)²); log₂ H(10) = 68.54 > 16; at X = 2^(2Y^(1/3)), log₂⌊X⌋ ≥ 2Y^(1/3) − 1 and Y + 2L + 2 < 0.32L³ still | holds; n′ ≥ 1 needed in (c) | none |
| 16.1 (repaired) | ℚ, ℚ(∛2), cyclic cubic, ℚ(√2, √3), at A and at A₀; wrong model Aut(K/ℚ) | orders 1, 6, 3, 4 = [N:ℚ] at both; Aut(ℚ(∛2)/ℚ) trivial would give Ind(a) for all a | G_K at A and at A₀ agree; object is §3.1's | none |
| 16.2 | S₄: C₄, V₄, D₄, A₄, S₄; S₅: C₅, D₅, F₂₀, A₅, S₅; regular C₆, S₃, order 8, order 9; p = 2; a = 0 | ind 2, 2, 1, 2, 1; 4, 2, 2, 2, 1; 3, 3, 4, 6 = n − n/p; quadratic: S₂, Ind(1) only, (i) and (v) hold at p = 2; Ind(0) always and 0 ≤ ind | holds, both directions | none |
| 17.1 | d = 0, 1, 2; ε < 0; C < 0 | Ram(1, ε) ⟺ ε ≥ 0; Bdd(1, ε) ⟺ ε ≥ −1; Malle(1, ε) ⟺ ε ≥ 0 (take a > −1/ε); Ram(2, 0) false (2^(r+2)); 0 ≤ C·m^ε forces C ≥ 0, so monotonicity holds | holds | none |
| 17.2 (headline) | S₃ regular, order 8, C₉, C₇, A₄; n′ = 0 | 3/8 − a(G) = 1/24, 1/8, 5/24, 5/24, so n′ ≥ 24, 8, 5, 5; a₀ = 0.278435, n′ ≥ 4; at n′ = 0 the exponent is undefined | holds for n′ ≥ 1, x ≥ 1 | C01 (Summary) |
| 17.3 (headline) | d = 1; both directions; C₃ ≀ C₂ | (b) empty and Malle(1, ε) for ε > 0; ind(G_K) ≥ a gives a(G) ≤ 1/a; Klüners: towers over ℚ(ζ₃) ~ c·x^(1/2)·log x, the rest ~ c·x^(1/2), so ≤ c₂·x^(1/2 + ε) | holds | none |
| 18.1 | m = 1, 2, 3, 6, 30, 210, 2310; X = 10, 10², 10³, 10⁴ | 1, 4, 2, 8, 16, 32, 64; 6, 61, 607, 6086 quadratic fields, ≤ 2X − 1 | holds | none |
| 18.2 | D = 23 | ℚ(√−23) and three cubic copies; ℚ(√23) has discriminant 92; least positive cubic discriminant 49 | holds | none |
| 18.3 (headline) | −23, −31, −59, −83, −107, −3299, −4027; −3, −4; −108 | h = 3, 3, 3, 3, 3, 27, 9 by reduced forms; counts 3, …, 12, 12; bounds 1395.95 and 249.60 at −3299; h₃ = 1 gives 0 at −3, −4; −108 not fundamental | holds | C02 (route) |
| 18.4 | n = 6, 7, 8; two-generator exponent | (n+2)/4 = 2, 2.25, 2.5; 1.564·(log 6)² = 5.021; (log₂ n)²/4 = 1.671, 1.970, 2.25; 2d − d(d−1)(d+4)/(6n) ≥ (4d² + 8)/(3(d+1)) > (4d − 4)/3; 3·(log 4)³ = 7.993 | holds | none |
| 18.5 | a = 1, 2, ≥ 3 | Bdd(3, 0); cubic satisfies Ind(2) ⟺ cyclic, quadratic fails Ind(2); only ℚ for a ≥ 3 | holds | none |
| 18.6 | ℚ(√−5); −15, −84, −420, −5460; l = 1 | h = 2 ≤ 320 and ≤ 26.79; h = 2, 4, 8, 16 = 2^(t−1); 1 ≤ B(d, 1, 1)·D_K | holds | none |
| Worked example, generators | ℚ(√2); ℚ(i) | h(3 + 2√2) = 0.8814 ≤ 1.5199, conjugate 0.172; Hunter: 4 = 0 + 1·(8/2); at ℚ(i) the minima are ±1, ±i, both conjugates of i have absolute value 1, ℚ(1) ≠ K | fails at ℚ(i) | R01 |

## Verified sound

- **Sources (the 15 sampled sections; no locator was flagged as unverified).** serre1981: Proposition 2 at the foot of p. 127, its corollary and (2) on p. 128, Proposition 4 on p. 128, Proposition 4′ and the inequality (5) on p. 129, Proposition 5 on p. 129, Proposition 6 and the example on p. 130 (serre1981 lines 187–288; pages read from the running heads); the corollary has log n/log p unfloored, as 14.1 says. kluners2005: opening paragraph, Definitions 1.1 and 1.2, Conjecture 1.3, all on p. 1 (lines 13–46); the counterexample's growth x^(1/2)·log x (lines 94–106). LSABC26: the ten propositions of namespace Statements (Statements.lean lines 719–795), the Malle docstring (748–754), the constant chosen after a in the non-explicit form (756–759), `IsUnramifiedOutside.log_rootDiscr_le` ending in 6·[L:K] (Bounds.lean lines 78–83), `differentExponent_le_ramificationIdx_mul` with `Nat.log` (162–164), `natAbs_discr_le` (169–172).
- **Library names at the pins.** All 57 backticked names resolve: 43 in Mathlib and 14 in Tau Ceti. Opened and compared with the README's formulas: `NumberField.hermiteTheorem.rankOfDiscrBdd`, `boundOfDiscBdd`, `rank_le_rankOfDiscrBdd`, `NumberField.finite_of_discr_bdd` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean); `NumberField.coeffBoundOfDiscrBdd`, `NumberField.hermiteCountBound`, `NumberField.hermiteCountBound_mono`, `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`, for a field A of characteristic 0 (TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.lean); `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span` (e − 1 plus the multiplicity of w in the ideal of e); `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`; `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`; `NumberField.classNumber_le_bound`; `Stirling.stirlingSeq_one`, `Stirling.stirlingSeq'_antitone`, `Stirling.le_factorial_stirling`; `Nat.lcmUpto`, `Chebyshev.psi_eq_log_lcmUpto`; `algebraicClosure.isAlgClosure`; `Polynomial.Gal.galActionHom`; `MulAction.toPermHom`; `Equiv.Perm.closure_prime_cycle_swap`; `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`.
- **Duplication.** Searched by object on main and at the open heads: the size of the Hermite count (EffectiveBoundsPartII and NumberFieldEnumeration only cite the constant); a root-discriminant bound under restricted ramification (ExplicitNumberFields §0.7 is the Galois form, and mentions Proposition 4 in a Check only); MalleWeak (ArithmeticStatisticsPartV §3.9 only); cubic fields of a fundamental discriminant (§3.3 gives the class count; 18.3 is its corollary for embedded fields with a bound); the Galois group on embeddings (ArithmeticStatisticsPartIV §3.1, now cited). The completed roadmaps named (EffectiveBounds, PolynomialGaloisGroups, NumberFieldArithmetic) are completed roadmaps of the repository.
- **Supplier gaps.** None: 14.1, 15.1 and 16.1 are stated here in sections of their own, each with the sentence saying where it belongs; their owners are board designs or completed roadmaps, so no addition to a roadmap on main is due. The README has no gap token and no "must provide" line.
- **Principles and form.** No shortcut, no re-planned roadmap, no algorithm, no copied passage; layers named by their mathematics, in an order the needs force (15.2 needs 14.1; 17 needs 16; 18 needs 17). Every section has a *Needs:* line and every layer its Dependencies, which agree with the needs lines; cross-roadmap citations carry the full name and a sign. No machine path, pull-request number or LaTeX delimiter in the three files.
- **Check of direction.** Output: `candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)` and `depcheck: 51 roadmaps, 179 edges, 0 problem(s)`. No UPWARD and no CYCLE line.
- **Check of section needs.** Output: `sections: 27 finding(s) against ead597911165`, every line of the form `UNRESOLVED: TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md:66: EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2: no roadmap has that name`, at lines 66, 95, 157, 182 (four), 226, 256, 298 (six), 322 (four), 350, 391 (four), 465 and 486 (two), each a citation of the base or of the second part. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Overlap check: read PolynomialGaloisGroupsPartIII, RedeiReciprocityAndEightRanks, FiniteGroupInvariants (open), ArithmeticStatisticsPartV, NumberFieldEnumeration, ArithmeticStatistics (main), the third list being empty; shared objects: the Galois group on embeddings, owner ArithmeticStatisticsPartIV §3.1, cited; Malle's invariants and Z(ℚ, G; x), owner ArithmeticStatisticsPartV §3.9, cited; Hunter's theorem, owner NumberFieldEnumeration §1.3, cited in a worked example. No open pull request changes this roadmap or drops an id it cites.
- Downstream use: 14.1 (root discriminant under restricted ramification), 6 clauses: extension L/K of number fields → Mathlib; degree n → Mathlib finrank; finite S, unramified outside S → Conventions with `Algebra.IsUnramifiedIn`; rd → `NumberField.rootDiscr`; N(v) → Mathlib absolute norm; ⌊log_p n⌋ over P(S) → `Nat.log`, Conventions.
- Downstream use: 17.2 (Malle's upper bound given 𝒮), 6 clauses: 𝒮 → base §3.1; transitive G ≠ 1 in S_n → Mathlib; Z(ℚ, G; x) → ArithmeticStatisticsPartV §3.9, its Galois-group predicate → ArithmeticStatisticsPartIV §3.1 with 16.1(iv); a(G) → ArithmeticStatisticsPartV §3.9; A(n, n′) → base §1.2 with `Nat.tower`; n′ ≥ 1, x ≥ 1 → stated in 17.2 (missing in the Summary, C01).
- Downstream use: 15.2 (fields unramified outside m without 𝒮), 4 clauses: U(d, m) → base §1.2; N_d(m) → defined in 15.2; H → Conventions with `NumberField.hermiteCountBound`; d, m ≥ 1 → stated in 15.2 and in the Summary.
- The three statements are those the README's "Downstream consumers" offers; no existing roadmap cites this one, and the second part's own "Downstream consumers" names the step of 16.2 and 17.2 as planned here.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`; the headline and padding checks of the Lean file do not apply at this stage.
- The base and the second part are not in the roadmap repository: the base was read in its board package (which is itself under review) and the second part in its accepted board design. Their sections resolve mechanically only when they are ported.
- The group structures ℤ/3 × ℤ/9 at −3299 and (ℤ/3)² at −4027: I recomputed the class numbers 27 and 9, not the structures, which are the standard table values.
- The published version of Klüners' note (Comptes Rendus) was not opened; the README cites the arXiv version, which was read.
- For N above 5000 the values of log₂ H(N) were computed in floating-point logarithms, not exactly; the margins there exceed 1000 bits.
- The asymptotic statements quoted from ArithmeticStatisticsPartV in the Checks were compared as stated there, not against their own sources.
- Ownership against the open pull requests was checked by search over the open heads and by the scope of the three closest open roadmaps, not by reading every open roadmap.

Automatic checks set aside as false positives: the 27 `UNRESOLVED` lines of the check of section needs, and the two citations reported as found nowhere (the base's §3.1, the second part's §10.1). Those checks read main and the open pull requests; the base and the second part are on the board only, and every cited section was found in them under its number.

## Source issues

- none

## For the human reviewers

- Scope: 𝒮, the constants A(d, n) and the ten statements compared come only from LSABC26 (GitHub lsernau/abc-lean, unrefereed); the size of H(N) (15.1) has no source. Maintainers' decision 1 names AndrewVSutherland/alpoge-anon-claude, another repository.
- Licence: LSABC26 is recorded in `sources.toml` as `author-page`, fetched from its README at a fixed commit; the repository's licence was not read.
- Order: the base (a board package under review) and the second part (an accepted board design) are not in the roadmap repository; this design cannot be ported before them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a55a13073becf1e537d97366ebd361f366f8d61b", "job": "REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
