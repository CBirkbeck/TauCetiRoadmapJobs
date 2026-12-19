<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39659#issuecomment-7871156726 -->
Review (claude) of 60c8929

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. 𝒮, the constants A(d, n) and the ten statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository whose README says it rewrites the release that maintainers' decision 1 names, not word for word; the release was not opened, and the size of H(N) has no source. Decision 1 not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 25 passages compared with 3 sources (serre1981: Propositions 2, 4, 4′, 5, 6, the corollary of Proposition 2, the inequality (5) and the example of §1.4; kluners2005: the opening paragraph of §1, Definitions 1.1 and 1.2, Conjecture 1.3; LSABC26: the ten docstrings of namespace Statements in Statements.lean and those of log_rootDiscr_le, differentExponent_le_ramificationIdx_mul and natAbs_discr_le in Bounds.lean), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean (torsion, bounded discriminant, Malle, given discriminant, unramified outside m, each followed by its explicit form): independent, the layers are by subject and Layer 18 runs in another order.

**Research link:** Layers 16–17 identify the family's index-condition count with the upper half of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 draws on the field counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: 𝒮, the constants and the ten statements compared rest only on an unrefereed Lean repository, and the size of the Hermite count on no source. The design is accepted: the one finding, the two small corrections and the two format notes of the second round are all repaired, the repaired passages (the worked example on generators, the new statement on the square discriminant of a Galois cubic field with its route and Check, the third headline, the Hermite convention) hold under recomputation, and the fifteen sampled targets agree with their sources at the locators. There is one small correction and one format note, neither blocking.

Source independence: 25 passages compared with 3 sources (serre1981: Propositions 2, 4, 4′, 5, 6, the corollary of Proposition 2, the inequality (5) and the example of §1.4; kluners2005: the opening paragraph of §1, Definitions 1.1 and 1.2, Conjecture 1.3; LSABC26: the ten docstrings of namespace Statements in Statements.lean and those of log_rootDiscr_le, differentExponent_le_ramificationIdx_mul and natAbs_discr_le in Bounds.lean), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean (torsion, bounded discriminant, Malle, given discriminant, unramified outside m, each followed by its explicit form): independent, the layers are by subject and Layer 18 runs in another order.

Research link: Layers 16–17 identify the family's index-condition count with the upper half of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 draws on the field counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. 𝒮, the constants A(d, n) and the ten statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository whose README says it rewrites the release that maintainers' decision 1 names, not word for word; the release was not opened, and the size of H(N) has no source. Decision 1 not applied.

## C01 — The square discriminant is stated for Galois cubic fields, while its route proves it for every Galois field of odd degree, and the Check "the degree 3 is needed" reads as if 3 were special

A reader of 18.3 (the line "Prove also that a cubic field K that is Galois over ℚ … has disc K equal to the square of an integer", and the last sentences of its fourth Check) takes away that the degree must be 3. The route uses only that left translation by an element of the Galois group is an even permutation of the group. In a group of odd order n an element of order o translates in n/o cycles of length o, each of odd length, so every translation is even; the determinant δ of the embeddings on an integral basis is then fixed and disc K = δ² with δ ∈ ℤ, by the same four Mathlib declarations. Instance: the cyclic quintic field ℚ(ζ₁₁ + ζ₁₁⁻¹) has discriminant 11⁴ = 121². The two negative controls of the Check, ℚ(√2) and ℚ(ζ₅), have even degree, so what they show is that odd degree cannot be dropped.

Nothing stated is false, and 18.3 uses the cubic case only. Would you state the line for a number field Galois over ℚ of odd degree (the cubic case being what the count uses), and let the Check say "odd degree is needed"? The route needs one changed clause: "a product of cycles of odd length, so an even permutation".

## N01 — The manifest's version note for LSABC26 records how the files were obtained

In `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/sources.toml`, the `version_note` of LSABC26 says which files were "read from the sources cache (fetched for the earlier parts)" and under which working keys two further files were fetched. A reader of the manifest needs the commit and the files cited; the rest is working history. One sentence naming the commit and the cited files would do.

## The repairs of the second round

| remark of round 2 | state | the repaired passage |
|---|---|---|
| R01 (P2), §9.1 quoted as generating every field over ℚ | repaired | Worked examples: "For a number field K of degree n with a real place w₀, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §9.1, at k = ℚ, generates K by a relative minimum α with h(α) ≤ 1 + log D_K/(2n) whose conjugates other than the one at w₀ are at most e^(−1) in absolute value. For a field with no real place it generates K only over a subfield k whose image under an embedding defining w₀ is not real, and the two conjugates of α at w₀ have absolute value at least 1"; the slope comparison now begins "for a field with a real place" |
| C01, n′ and x free in the third headline | repaired | Summary: "for every transitive G ≠ 1 in S_n, every natural n′ ≥ 1 and every real x ≥ 1" |
| C02, the square discriminant taken from inside a supplier's proof | repaired | 18.3: "Prove also that a cubic field K that is Galois over ℚ, its Galois group then cyclic of order 3, has disc K equal to the square of an integer", with the route bullet "The square discriminant", a Check, six Mathlib names on the *Needs:* line; the clause is gone from the contract for ArithmeticStatisticsPartV §3.3 |
| N01, the paragraph of Klüners | repaired | 16.1: "kluners2005, §1, its opening paragraph, p. 1"; the manifest's locator and note agree |
| N02, finiteness beside the cardinality bound | repaired | Conventions: "the set of them is finite (Mathlib `NumberField.finite_of_discr_bdd`), and its cardinality is at most H(N) (Tau Ceti `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`, a bound for `Set.ncard`)"; the same in the route and *Needs:* of 15.2 and in both contracts |

The repaired patterns were looked for in the rest of the text. A supplier's statement quoted more widely than the supplier states it: I set every line of the contracts for the base and the second part beside §§1.1, 1.2, 3.1, 9.1, 10.1, 12.2, 12.3 and 13.1–13.6 as they stand, and the contract for ArithmeticStatisticsPartV §3.3 beside its two statements; all agree. A headline with a free parameter: none left. A fact taken from inside a proof: none found (the other uses of §3.3 are its stated parts and its count of classes). A cardinality bound cited for finiteness: none left.

## Citations of other roadmaps in the sections the repairs changed

The family's base and second part are not in the roadmap repository; both were read in their accepted designs on the board's main branch. The others were read on the roadmap repository's main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Worked examples | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §9.1 | yes (accepted board design) | yes | hypothesis "φ(k) ⊄ ℝ unless w₀ is real"; k(α) = K, w(α) ≤ e^(−1) for w ≠ w₀, h(α) ≤ 1 + log abs(disc K)/(2n); its route gives w₀(α) ≥ 1; its third Check is ℚ(i) with α = 1 |
| 15.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes (accepted board design) | yes | unramified outside m, U(d, m), items (i) and (ii) |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes (accepted board design) | yes | ind(K, γ), Ind(a), items (i)–(iii); only the source locator of 16.1 changed |
| 16.1 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded fields; multiplicity n/#Aut(K) |
| 16.1 | ArithmeticStatisticsPartIV §3.1 | yes | yes | Galois-group restriction for a transitive Γ ≤ S_n, with `MulAction.toPermHom` in its needs |
| 16.1 | ArithmeticStatisticsPartV §3.9 | yes | yes | Z(k, G; x) inside a fixed algebraic closure, the group acting on the n embeddings; MalleWeak(ℚ, G) with its upper bounds ≪_ε X^(a(G)+ε) |
| 18.3 | ArithmeticStatisticsPartV §3.3 | yes | yes | (b): K₂ = ℚ(√Disc(K₃)); "Three torsion of quadratic class groups counts cubic fields": (h₃(K₂) − 1)/2 classes, equivalently Disc(K₃) = Disc(K₂); "Count of quadratic fields": quadratic fields ↔ fundamental discriminants ≠ 1 |
| 18.3 | ArithmeticStatisticsPartI §0.7 | yes | yes | three embedded copies of a field with trivial automorphism group |
| 18.3 | ArithmeticStatisticsPartIV §3.1 | yes | yes | h_m(K), dividing the class number |
| 18.3 | ExplicitNumberFields §5.3 | yes | yes | third form, h_K ≤ (2^(n−1)/(n−1)!)·√d_K·(log d_K)^(n−1) for every n ≥ 1, no finite verification |
| 18.3 | ImaginaryQuadraticClassNumber §2.3 | yes | yes | "The log bound": h(D) ≤ √abs(D)·(1 + log abs(D))/π for negative fundamental D ≠ −3, −4 |

## Adversarial table

Rows for the passages the repairs changed, the sampled targets and the headlines. Values in the rows of the untouched sections were recomputed this round where a number is given.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Worked example, real place (repaired) | ℚ(√2) at √2 ↦ 1.414; ℚ(∛2) | α = 3 + 2√2: conjugate 0.1716 ≤ e^(−1) = 0.3679, h = 0.8814 ≤ 1 + log 8/4 = 1.5199; ℚ(∛2): one real place, the two other conjugates sit at the complex place w ≠ w₀ | holds | none |
| Worked example, no real place (repaired) | ℚ(i) | k = ℚ has real image, excluded; minima ±1, ±i with w₀ = 1; abs N(α) ≥ 1 forces w₀(α) ≥ 1; ℚ(1) ≠ K | holds; claims nothing over ℚ | none |
| 18.3, square discriminant (new) | conductors 7, 9, 13; ℚ(√2); ℚ(ζ₅); ℚ(ζ₁₁)⁺ | 49, 81, 169 squares; translation by a generator: transposition, disc 8; 4-cycle, disc 125; five-cycle (even), disc 11⁴ = 121² | holds; true for every odd degree | C01 |
| 18.3, route of the new line | sign of left translation in a group of order 3; the four Mathlib statements | identity or 3-cycle, sign +1; `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two` gives the square in an algebraically closed E; `Matrix.det_permute'` permutes columns; `IsGalois.mem_bot_iff_fixed` needs finite Galois; `IsIntegrallyClosed.isIntegral_iff` over ℤ | holds | none |
| 18.3, D′ not a square | D′ = n² with D′ ≡ 1 mod 4 squarefree; D′ = 4d | n² squarefree only for n = ±1, excluded; 4d = n² gives d = (n/2)², squarefree only for d = 1 ≡ 1 mod 4, not allowed | holds | none |
| 18.3 (headline) | −23, −31, −59, −83, −107, −3299, −4027; −3, −4; −108, 49 | h = 3, 3, 3, 3, 3, 27, 9 by reduced forms; h(−3) = h(−4) = 1 gives 0; bounds 1395.95 and 249.60 at −3299; −108 and 49 not fundamental | holds | none |
| Summary, third headline (repaired) | n′ = 0; x = 1 | 1/n′ undefined at 0, now excluded; Z(ℚ, G; 1) = 0 ≤ A(n, n′) since abs(disc K) > 2 in degree ≥ 2 | holds | none |
| Conventions, Hermite count (repaired) | N = 1, 24 | D₁ = 1, M₁ = 3, C₁ = 4, H(1) = 81; log₂ H(24) = 146.14; finiteness from Mathlib over a field of characteristic 0, `Set.ncard` bound from Tau Ceti over the same carrier | holds | none |
| 14.1 over ℚ (headline, sampled) | ℚ(√2), ℚ(2^(1/4)), ℚ(∛3), ℚ(ζ₇), ℚ(√5), ℚ(√6); Serre's p^(m·n + n − 1) | 8 = 2·2²; 2¹¹ = 2³·2⁸; 3⁵ = 3²·3³; 7⁵ = 7⁵·7⁰; 5; 24 = 6·2²; Serre's exponents 3, 11, 5 at (p, m) = (2, 1), (2, 2), (3, 1) | equality in all six | none |
| 14.1 relative; S = ∅ | ℚ(ζ₈)/ℚ(i); ℚ(√−5, i)/ℚ(√−5) | 2·log 2 ≤ 2.25·log 2 (2.5·log 2 for the second part's §10.1); 400^(1/4) = √20 on both sides | holds | none |
| 14.2(a), (b) (sampled) | termwise; Serre's Proposition 4′ divided by [E:ℚ] | (n − 1)/(n·[K:ℚ]) ≤ 1/[K:ℚ]; Σ_(v∣p) log N(v) ≤ [K:ℚ]·log p; ⌊log_p n⌋·log p ≤ log n | holds | none |
| 14.2(c), (d) (sampled) | n ≤ 5000; n = 4; n = 2, m = 6 | log n! − 6n = −0.2065 at 1092, 0.7902 at 1093, least at 403, negative exactly for 1 ≤ n ≤ 1092; Stirling sides −0.1255 and 0.7901; lcm(1..4) = 12 < 24; 96 ≤ 36·e²⁴ | holds | none |
| 14.2 Check, Galois | ℚ(ζ₇); splitting field of x³ − 2 | 9.730 against 20.480; 23.868 against 19.709, log(2⁴·3⁷) = 10.463 | neither implies the other | none |
| 15.1 (headline, sampled) | every N ≤ 5000; N = 10⁶, 2¹⁰⁰ | (i) and (iii) hold throughout, least margin 6.02 bits at N = 2; (D, log₂ H) = (1, 6.34), (3, 68.54), (4, 146.14), (6, 436.97), (17, 8535.86), (81, 876544.6) at N = 1, 10, 24, 120, 10⁶, 2¹⁰⁰; log 2/log(3π/4) = 0.80876, (3π/4)^0.9 = 2.163 < 2.25 | holds | none |
| 15.1 route, upper bound | expansion | (L + 2)·((L + 1)(1.5L + 3) + 3) + L = 1.5L³ + 7.5L² + 16L + 12 ≤ 2L³ + 18L² + 54L + 54 | holds | none |
| 15.2 (headline, sampled) | U(2, 6), U(2, 30), d = 1, m = 1 | N₂(6) = 24, attained; eight fields; N₂(30) = 120, #U = 16; N₁(m) = N_d(1) = 1 ≤ 81 | holds | none |
| 15.3 (sampled) | L = 3.2, 3.3; n′ = 0 | 0.195·L³ − 2L = −0.010, 0.408; log₂ H(10) = 68.54 > 16 = log₂ A(d, 0) | holds; n′ ≥ 1 needed in (c) | none |
| 16.2 (headline, sampled) | S₄ and S₅ transitive groups; regular Q₈, C₉; p = 2 | ind 2, 2, 1, 2, 1 and 4, 2, 2, 2, 1; 8 − 4 = 4, 9 − 3 = 6; quadratic: S₂, Ind(1) only, so (i) and (v) hold at p = 2 | holds, both directions | none |
| 17.1 (sampled) | d = 0, 1, 2; ε < 0; C < 0 | Ram(1, ε) ⟺ ε ≥ 0; Bdd(1, ε) ⟺ ε ≥ −1; Malle(1, ε) ⟺ ε ≥ 0 (a > −1/ε); Ram(2, 0) false by 2^(r+2); the empty count forces C ≥ 0, so monotonicity in ε holds | holds | none |
| 17.2 (headline, sampled) | S₃ regular, order 8, C₉, C₇, A₄ | 3/8 − a(G) = 1/24, 1/8, 5/24, 5/24, so n′ ≥ 24, 8, 5, 5; a₀ = 0.278435, n′ ≥ 4 | holds for n′ ≥ 1, x ≥ 1 | none |
| 17.3 (headline, sampled) | d = 1; both directions; C₃ ≀ C₂ | (b) empty, Malle(1, ε) for ε > 0; ind(G_K) ≥ a gives a(G) ≤ 1/a; Klüners: c·x^(1/2)·log x over ℚ(ζ₃), c·x^(1/2) for the rest, within c₂·x^(1/2 + ε) | holds | none |
| 18.1 (sampled) | m = 1, 2, 3, 6, 30, 210, 2310; X = 10, 10², 10³, 10⁴ | 1, 4, 2, 8, 16, 32, 64; 6, 61, 607, 6086 quadratic fields, each ≤ 2X − 1 | holds | none |
| 18.2 (sampled) | D = 23 | ℚ(√−23) and three cubic copies (h(−23) = 3); ℚ(√23) has discriminant 92 | holds | none |
| 18.4 (sampled) | n = 6, 7, 8 against d | (n + 2)/4 = 2, 2.25, 2.5 ≤ (d + 2)/4 for n ≤ d | holds | none |
| 18.5 (sampled) | a = 1, 2, ≥ 3 | Bdd(3, 0); cubic satisfies Ind(2) ⟺ cyclic, quadratic fails; only ℚ for a ≥ 3 | holds | none |
| 18.6 (sampled) | ℚ(√−5); −15, −84, −420, −5460 | h = 2 ≤ 320 and ≤ 26.79; h = 2, 4, 8, 16 = 2^(t−1), all classes 2-torsion | holds | none |

## Verified sound

- **Sources, the fifteen sampled sections; no locator was flagged as unverified.** serre1981: Proposition 2 at the foot of p. 127, its corollary (unfloored log n/log p) and (2) on p. 128, Proposition 4 on p. 128, Proposition 4′ and the inequality (5) on p. 129, Proposition 5 on p. 129, Proposition 6 and the example on p. 130 (serre1981 lines 187–288, pages from the running heads). kluners2005: the opening paragraph of §1, Definitions 1.1 and 1.2 and Conjecture 1.3, all on p. 1 (lines 13–46); the counterexample's growth (lines 94–106). LSABC26: the ten propositions of namespace Statements with their constants `tower 4 ((n + 1) ^ 2 ^ (d + 40) ^ 2)` and `(d * l + 41)` (Statements.lean lines 719–795), the Malle docstring (748–754), the constant chosen after a (756–757); `IsUnramifiedOutside.log_rootDiscr_le` ending in 6·[L:K] (Bounds.lean lines 78–83), `differentExponent_le_ramificationIdx_mul` with `Nat.log` (160–164), `natAbs_discr_le` (169–172). 15.1 cites no source and derives its statement from the pinned definitions, as it says.
- **Library names at the pins, this round.** The six Mathlib names added to 18.3 were opened: `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two` (Mathlib/RingTheory/Discriminant.lean), `Matrix.det_permute'` (Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean), `IsGalois.mem_bot_iff_fixed` and `IsGalois.card_aut_eq_finrank` (Mathlib/FieldTheory/Galois/Basic.lean), `IsIntegrallyClosed.isIntegral_iff` (Mathlib/RingTheory/IntegralClosure/IntegrallyClosed.lean), `NumberField.coe_discr` (Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean); and again `NumberField.finite_of_discr_bdd` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean, for a field A of characteristic 0) and `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le` (TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.lean, a `Set.ncard` bound on the same carrier). The other 57 names were opened in the second round and no library pin has moved.
- **Duplication.** The square discriminant of a Galois cubic field: at the pins only polynomial statements exist (the discriminant test of TauCeti/Algebra/Polynomial/SpecificDegree.lean and the test through the alternating group); on main and at the open heads it stands only inside the proof in ArithmeticStatisticsPartV §3.3. The size of the Hermite count, the weak Malle conjecture and a floored root-discriminant bound: searched again by object, found only in ArithmeticStatisticsPartV §3.9 (cited), EffectiveBoundsPartII and NumberFieldEnumeration (which cite the constant). FiniteGroupInvariants Layer 8 uses the Malle invariants of ArithmeticStatisticsPartV §3.9 for other statements, and its Checks (ind 2 for A₄ and for C₃ ≀ C₂) agree with 16.2 and 17.3.
- **Supplier gaps.** None: 14.1, 15.1 and 16.1 are stated here in sections of their own, each with the sentence saying where it belongs; their owners are board designs or completed roadmaps. No gap token and no "must provide" line.
- **Principles and form.** No shortcut, no re-planned roadmap, no algorithm, no copied passage; layers named by their mathematics in an order the needs force (15.2 needs 14.1; 17 needs 16; 18 needs 17). Every section has a *Needs:* line, every layer its Dependencies, and the two agree after the repairs (15.2, 18.3). No machine path, pull-request number or LaTeX delimiter in the three files.
- **Check of direction.** Output: `candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)` and `depcheck: 51 roadmaps, 179 edges, 0 problem(s)`. No UPWARD and no CYCLE line.
- **Check of section needs.** Output: `sections: 27 finding(s) against a50cc425bf18`, every line of the form `UNRESOLVED: TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md:66: EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2: no roadmap has that name`, at lines 66, 95, 157, 182 (four), 226, 256, 298 (six), 322 (four), 350, 391 (four), 469 and 490 (two), each a citation of the base or of the second part. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Overlap check: read PolynomialGaloisGroupsPartIII, RedeiReciprocityAndEightRanks, FiniteGroupInvariants (open), ArithmeticStatisticsPartV, NumberFieldEnumeration, ArithmeticStatistics (main), the third list being empty; shared objects: Malle's invariants and Z(ℚ, G; x), owner ArithmeticStatisticsPartV §3.9, cited here and by FiniteGroupInvariants; the Galois group on embeddings, owner ArithmeticStatisticsPartIV §3.1, cited; Hunter's theorem, owner NumberFieldEnumeration §1.3, cited in a worked example. No open pull request changes this roadmap or drops an id it cites.
- Downstream use: 14.1 (root discriminant under restricted ramification), 6 clauses: extension L/K of number fields → Mathlib; degree n → Mathlib finrank; finite S, unramified outside S → Conventions with `Algebra.IsUnramifiedIn`; rd → `NumberField.rootDiscr`; N(v) → Mathlib absolute norm; ⌊log_p n⌋ over P(S) → `Nat.log`, Conventions.
- Downstream use: 17.2 (Malle's upper bound given 𝒮), 6 clauses: 𝒮 → base §3.1; transitive G ≠ 1 in S_n → Mathlib; Z(ℚ, G; x) → ArithmeticStatisticsPartV §3.9, its Galois-group predicate → ArithmeticStatisticsPartIV §3.1 with 16.1(iv); a(G) → ArithmeticStatisticsPartV §3.9; A(n, n′) → base §1.2 with `Nat.tower`; n′ ≥ 1, x ≥ 1 → 17.2 and now the Summary.
- Downstream use: 15.2 (fields unramified outside m without 𝒮), 4 clauses: U(d, m) → base §1.2; N_d(m) → defined in 15.2; "at most H" → Conventions, finiteness from `NumberField.finite_of_discr_bdd` and the cardinality from `NumberField.hermiteCountBound`; d, m ≥ 1 → 15.2 and the Summary.
- The three statements are those the README's "Downstream consumers" offers; no roadmap cites this one.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`; the headline and padding checks of the Lean file do not apply at this stage.
- The base and the second part are not in the roadmap repository: both were read as accepted designs on the board. Their sections resolve mechanically only when they are ported.
- The group structures ℤ/3 × ℤ/9 at −3299 and (ℤ/3)² at −4027: I recomputed the class numbers 27 and 9, not the structures.
- The published version of Klüners' note (Comptes Rendus) was not opened; the README cites the arXiv version, which was read.
- The asymptotic statements quoted from ArithmeticStatisticsPartV in the Checks of 17.2, 18.4 and 18.6 were compared as stated there in the second round and not against their own sources; those Checks did not change.
- The release that maintainers' decision 1 names was not opened; what LSABC26's README says of it is reported below.
- Ownership against the open pull requests was checked by search over the open heads and by the scope of the three closest open roadmaps, not by reading every open roadmap.

Automatic checks set aside as false positives: the 27 `UNRESOLVED` lines of the check of section needs, and the two citations reported as found nowhere (the base's §3.1, the second part's §10.1). Those checks read the roadmap repository's main and its open pull requests; the base and the second part are on the board only, and every cited section was found in them under its number.

## Source issues

- none

## For the human reviewers

- Scope: 𝒮, A(d, n) and the ten statements compared come only from LSABC26 (GitHub lsernau/abc-lean, unrefereed). Its README (LSABC26 lines 12, 131) says it rewrites the release decision 1 names, not word for word. Does the decision cover it?
- Scope: the size of H(N) (15.1), the floor in 14.1 and the equivalence of 17.3 are this roadmap's own statements, derived in the README from pinned declarations and cited sections; no source states them.
- Licence: LSABC26's README (line 134) states Apache License 2.0, copyright Anthropic PBC; the manifest records the source as `author-page`.
- Order: the base and the second part are accepted board designs, not yet in the roadmap repository; this design cannot be ported before them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "60c8929b7a3ddffd665b5b8330618313a6c1abc0", "job": "REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~3", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
