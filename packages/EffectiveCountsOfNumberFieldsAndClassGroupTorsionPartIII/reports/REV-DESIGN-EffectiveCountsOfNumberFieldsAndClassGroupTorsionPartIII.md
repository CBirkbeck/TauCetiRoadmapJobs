<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39659#issuecomment-7869340961 -->
Review (claude) of 02dab0f

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. But 𝒮, the constants A(d, n) and the ten statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository, and the size of H(N) by no source. Maintainers' decision 1 names a different repository; not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 15 passages compared with 3 sources (Serre's Propositions 2, 4, 5, 6, the corollary, the inequality (5) and the example; Klüners' opening paragraph, Definition 1.1 and Conjecture 1.3; five docstrings of LSABC26's Statements.lean and Bounds.lean), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean (ten statements, torsion first, each followed by its explicit form): independent, the layers are by subject and Layer 18 does not run in that order.

**Research link:** Layers 16–17 identify the family's index-condition count with the upper half of Malle's weak conjecture (Malle, as stated by Klüners 2005) and give its bound given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 draws on the field counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Galois group of a field acting on its embeddings is already defined by ArithmeticStatisticsPartIV §3.1, and 16.1 defines it again without citing it

   A reader of the tree finds two definitions of one object with no link between them, and an implementer of 16.1 would build a second carrier for what ArithmeticStatisticsPartV §3.9 already counts with the first. ArithmeticStatisticsPartIV §3.1 (on main, in the paragraph "Number field counting function") pins its Galois-group restriction as follows: for a transitive Γ ≤ S_n, the image of the absolute Galois group, acting by composition on the n embeddings of K (through Mathlib's `MulAction.toPermHom`), is conjugate to Γ under some numbering of the embeddings; and it says that this is the permutation Galois group of PolynomialGaloisGroups Layer 0, the action of the Galois group of the minimal polynomial of a primitive element. That is the definition of G_K in 16.1 (line 204), the content of 16.1(iii) (line 208), and the predicate of 16.1(iv) (line 209). ArithmeticStatisticsPartV §3.9 then says that Z(ℚ, G; x) may be replaced by the count with that restriction of ArithmeticStatisticsPartIV §3.1. The design cites ArithmeticStatisticsPartIV §3.1 for the torsion count only (lines 286, 415, 483, 577), and its scope says (line 529) that the object is used by ArithmeticStatisticsPartV §3.9 "without a section of its own", and lists it as owned here (line 525).

   The smallest change keeps everything 16.1 adds. In 16.1, introduce G_K as the image that ArithmeticStatisticsPartIV §3.1 uses in its Galois-group restriction, here for an arbitrary algebraically closed A of characteristic 0 (the two agree because every embedding lands in the algebraic closure of ℚ in A, which is the route of (ii) and (iv)); in (iii) and (iv) say that the identification with the Galois group of a defining polynomial and the predicate "conjugate to G" are that section's, at A an algebraic closure of ℚ; add ArithmeticStatisticsPartIV §3.1 to the *Needs:* line of 16.1 and to its entry in the supplier contracts; and rewrite the two scope sentences so that this roadmap owns the properties (i), (ii), (v), (vi) and the reading of Ind(a), not the object. No merge-order edge changes: 17.1 already needs ArithmeticStatisticsPartIV §3.1.

**Summary.** Possibly out of scope: the constants, 𝒮 and the statements compared rest on an unrefereed Lean repository, and the size of the Hermite count on no source. The design needs changes for one reason: the Galois group of a field on its embeddings, which 16.1 defines and the scope claims, is already pinned by ArithmeticStatisticsPartIV §3.1 on main and is not cited from there (R01, P2). Every sampled statement, locator, supplier section and library name was otherwise found correct, and every numerical Check I recomputed agrees. There are three small corrections and three format notes, none blocking.

Source independence: 15 passages compared with 3 sources (Serre's Propositions 2, 4, 5, 6, the corollary, the inequality (5) and the example; Klüners' opening paragraph, Definition 1.1 and Conjecture 1.3; five docstrings of LSABC26's Statements.lean and Bounds.lean), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean (ten statements, torsion first, each followed by its explicit form): independent, the layers are by subject and Layer 18 does not run in that order.

Research link: Layers 16–17 identify the family's index-condition count with the upper half of Malle's weak conjecture (Malle, as stated by Klüners 2005) and give its bound given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 draws on the field counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. But 𝒮, the constants A(d, n) and the ten statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository, and the size of H(N) by no source. Maintainers' decision 1 names a different repository; not applied.

## C01 — The parenthesis of 14.1 describes the source's bound as having log lcm(1, …, n), but the source's theorem has 6·[L:K]

A reader who opens the cited declaration to compare finds a different last term. In 14.1 (line 52) the citation says that `NumberField.IsUnramifiedOutside.log_rootDiscr_le` is "the form with log lcm(1, …, n) in place of the last sum". At LSABC26 (Bounds.lean) lines 78–83 the statement ends in `6 * finrank K L`; the lcm appears only inside the proof of the lemma before it (line 52–53). The form with log lcm(1, …, n) is that of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1. Say "the form with 6n in place of the last sum" (or attribute the lcm form to the second part).

## C02 — The second headline of the Summary omits m ≥ 1

The Summary (line 8) says that at most 2^(2·(d·log₂(rad(m)·lcm(1, …, d)) + 3)³) fields of degree at most d are unramified outside m, with no condition on m. Section 15.2 has d, m ≥ 1, and the condition matters: by the base's §1.2(i) every field is unramified outside 0, so U(2, 0) is infinite, while the displayed number at m = 0 (empty set of prime factors, rad = 1) is finite. Add "for m ≥ 1" (and d ≥ 1) to the sentence.

## C03 — Sections of the second part that the statements name are missing from the *Needs:* lines and the supplier contracts

The closing paragraph of 15.3 (line 174) concludes, given 𝒮, a bound that uses EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.3 and names §§13.1, 13.2 and 13.4; 18.1 (line 380) proves the bounds of §§13.1–13.4 for d ≤ 2; 18.6(i) (line 476) names §13.5; the Checks of 15.2, 18.2–18.6 and the worked examples use §§13.1–13.5, 9.1 and 8.3. The supplier contracts (lines 565–569), the scope (line 533) and the list "Used in Checks only" (line 601) give only §§10.1, 12.2, 12.3, 13.4 and 13.6. All the sections exist in the second part's design and state what is quoted (see the table below), so nothing is unsupported; a scheduler reading the lists would miss them. Add §13.3 and the base's §3.1 to the *Needs:* line of 15.3 (or mark the paragraph as commentary outside the statement), and list §§13.1–13.3, 13.5, 9.1 and 8.3 in the contracts where they are used.

## N01 — "The tree proves"

The title of Layer 18 and the first sentence of the Summary say that the tree "proves" its counts; the cited sections are roadmap targets, and the layer's own opening says they keep their statuses. "States" would match.

## N02 — "Galois-theoretic bounds" in the Conventions

Line 34 calls Serre's estimates of Layer 14 "Galois-theoretic"; Propositions 2 and 4 are for arbitrary extensions, and only Proposition 5 assumes a Galois extension. "Discriminant bounds" would do.

## N03 — Klüners' Conjecture 1.3 and the manifest locator

17.2 and 17.3 cite Conjecture 1.3 beside statements about the upper clause of the weak form; Conjecture 1.3 is the asymptotic (strong) form, and the weak form is ArithmeticStatisticsPartV §3.9's. Saying "for the conjecture whose weak form is meant" removes the doubt. The manifest's locator for kluners2005 omits the paragraph before Definition 1.1 that 16.1 cites (its version note has it).

## Citations of other roadmaps

The family's base and second part are accepted designs on the board, not yet in the roadmap repository; their sections were read in those designs. The others were read on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes (design) | yes | unramified outside m ⟺ primes of disc divide m, for m ≥ 1 |
| 14.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 | yes (design) | yes | bound with 1/[K:ℚ] and log lcm, ≤ 6n, forms over ℚ |
| 15.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes (design) | yes | U(d, m), U(1, m) = U(d, 1) = {ℚ} |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes (design) | yes | A(d, n), A(d, 0) = 65536 |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes (design) | yes | ind(K, γ), Ind(a), (iii) |
| 16.1 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded fields in a field of characteristic 0 |
| 16.1 | ArithmeticStatisticsPartV §3.9 | yes | yes | ind(g), Z(k, G; x) in a fixed algebraic closure |
| 16.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes (design) | yes | |
| 16.2 | ArithmeticStatisticsPartV §3.9 | yes | yes | ind(G), a(G) |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes (design) | yes | 𝒮 is §3.1 |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§12.2, 12.3 and 13.6 | yes (design) | yes | Cnt(d, C, ε), third count needs ε ≥ 0; torsion corollary; (d′) with C independent of a |
| 17.1 | ArithmeticStatisticsPartI §0.7 | yes | yes | |
| 17.1 | ArithmeticStatisticsPartIV §3.1 | yes | yes | h_m(K) |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 | yes (design) | yes | A(d, n)·X^(1/a + 1/n) given 𝒮 |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes (design) | yes | |
| 17.2 | ArithmeticStatisticsPartV §3.9 | yes | yes | upper clause of MalleWeak |
| 17.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes (design) | yes | |
| 17.3 | ArithmeticStatisticsPartI §0.7 | yes | yes | |
| 17.3 | ArithmeticStatisticsPartV §3.9 | yes | yes | the range of x is not written there; the readings "x ≥ 1" and "x large" agree, Z being finite |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes (design) | yes | |
| 18.1 | ArithmeticStatisticsPartV §3.3 | yes | yes | "Count of quadratic fields": fields ↔ fundamental discriminants ≠ 1 |
| 18.2 | AnalyticNumberTheoryPartII §5.7 | yes | yes | at d = 1: C(ε)·n^(1/2 + ε), degree ≤ 3 |
| 18.2 | ArithmeticStatisticsPartI §0.7 | yes | yes | n/#Aut embedded representatives |
| 18.3 | ArithmeticStatisticsPartV §3.3 | yes | yes | (h₃ − 1)/2 classes with Disc(K₃) = Disc(K₂); cyclic cubic has square discriminant |
| 18.3 | ArithmeticStatisticsPartI §0.7 | yes | yes | |
| 18.3 | ArithmeticStatisticsPartIV §3.1 | yes | yes | |
| 18.3 | ExplicitNumberFields §5.3 | yes | yes | third form, every n ≥ 1, no finite verification |
| 18.3 | ImaginaryQuadraticClassNumber §2.3 | yes | yes | h(D) ≤ √abs(D)·(1 + log abs(D))/π, D ≠ −3, −4 |
| 18.4 | ArithmeticStatisticsPartV §§3.28 and 3.35 | yes | yes | Schmidt O_n(X^((n+2)/4)); c_n·X for n ≤ 5 |
| 18.4 | ArithmeticStatisticsPartI §0.7 | yes | yes | |
| 18.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes (design) | yes | |
| 18.5 | ArithmeticStatisticsPartV §3.29 | yes | yes | cyclic prime field count O_p(X^(1/(p−1))) |
| 18.5 | ArithmeticStatisticsPartI §0.7 | yes | yes | |
| 18.6 | ArithmeticStatisticsPartIV §3.1 | yes | yes | |
| 18.6 | ExplicitNumberFields §5.3 | yes | yes | |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes (design) | yes | B(d, l, n) = A(d·l + 1, n) |

Sections used in Checks only, all found with the statement quoted: ExplicitNumberFields §0.7 (Serre's Proposition 5 (6), Galois; its Check mentions Proposition 4 and states no bound for arbitrary extensions, so 14.1 has no second owner there); ArithmeticStatisticsPartV §3.26 (thin two group torsion), §3.29 (three-eighths bound for order > 4, the A₄ bound with a ≈ 0.2784), §3.28 (Lemke Oliver–Thorne exponents, small trace-zero element), the block "Arithmetic lattice and torsion inputs" (two-torsion power saving, cubic two-torsion bound, genus comparison, small-split-prime bound); EffectiveBoundsPartII §§0.3 and 5.6 (Q ≥ 3, n > Q); NumberFieldEnumeration §1.3; FaltingsFinitenessAndIsogenyTheorems §R28.1.4; ArithmeticGaloisDuality §R02.3.1.

## Adversarial table

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, H(1) | N = 1 at the pinned definitions | D = max(1, ⌊0.946⌋) = 1; M = 3; C = ⌈√10⌉ = 4; H = 9²·1 = 81 | holds | none |
| 14.1 over ℚ | ℚ(√2), ℚ(2^(1/4)), ℚ(∛3), ℚ(ζ₇), ℚ(√5), ℚ(√6) | 8 = 2·2²; 2¹¹ = 2³·2⁸; 3⁵ = 3²·3³; 7⁵ = 7⁵·7⁰; 5 = 5; 24 = 6·2²·3⁰ | equality in all six | none |
| 14.1 relative, S = ∅, n = 1 | ℚ(ζ₈)/ℚ(i); ℚ(√−5, i)/ℚ(√−5); L = K | 2·log 2 ≤ (1 + 1/4 + 1)·log 2; 400^(1/4) = √20 on both sides; 0 ≤ 0 | holds | none |
| 14.1 route, wild sum | general | Σ_P e(P \| p)·f(P \| v)·log N(v) over v \| p, P \| v equals n·Σ_v e(v \| p)·f(v \| p)·log p ≤ n·[K:ℚ]·log p | holds | none |
| 14.2(a), (b) | termwise; ℚ(√−2) | (n−1)/(n·[K:ℚ]) ≤ 1/[K:ℚ]; Σ_(v \| p) log N(v) ≤ [K:ℚ]·log p; 8 against 16 (second part) and 8 (Serre, Prop. 6) | holds | none |
| 14.2(c) | n ≤ 5000 | log n! − 6n = −0.2065 at 1092, 0.7902 at 1093, least at 403, negative exactly for n ≤ 1092; Stirling margins 0.1255 and 0.7901; lcm(1..4) = 12 < 24 | holds | none |
| 14.2(d) | n = 2, m = 6 | 1.386 ≤ 12.90; 96 ≤ 36·e²⁴; the "exactly when" is the inequality divided by n | holds | none |
| 14.2 Check, Galois | ℚ(ζ₇); splitting field of x³ − 2 | 9.730 against 20.480; 23.868 against 19.709 (log 34992 = 10.463) | neither implies the other | none |
| 15.1(i)–(iv) | N ≤ 5000 and N = 2^(k/10), k ≤ 4000 | no failure of (i), (ii), (iii); least margins 6.02 bits (N = 2) and 47.66 bits; H nondecreasing on N < 5000; log₂ H = 6.34, 68.54, 8535.9, 876544.6 at N = 1, 10, 10⁶, 2¹⁰⁰ with D = 1, 3, 17, 81 | holds | none |
| 15.1 route | algebra | (0.8L + 0.9)(0.8L − 0.1) = 0.64L² + 0.64L − 0.09; (L+2)((L+1)(1.5L+3)+3) + L = 1.5L³ + 7.5L² + 16L + 12 ≤ 2L³ + 18L² + 54L + 54; (3π/4)^0.9 = 2.163 < 2.25 | holds | none |
| 15.2 | U(2, 6), U(2, 30), d = 1, m = 1, m = 0 | N₂(6) = 24, attained; log₂ H(24) = 146.14, log₂ H(120) = 436.97; N = 1 ≤ 81; at m = 0 the set is infinite | holds for m ≥ 1 | C02 (Summary) |
| 15.3(a)–(c) | L = 3.2, 3.3; D = 1..2000; n′ = 0 | 0.195·L³ − 2L = −0.010, 0.408; 2·(1.25D + 4.25)³ < 2^((D+40)²); log₂ H(10) = 68.54 > 16 | holds, n′ ≥ 1 needed in (c) | none |
| 16.1 | ℚ, ℚ(∛2), cyclic cubic, ℚ(√2, √3); wrong model Aut(K/ℚ) | orders 1, 6, 3, 4 = [N:ℚ]; Aut(ℚ(∛2)/ℚ) trivial would give Ind(a) for all a | determines the object | R01 (owner) |
| 16.2 (headline) | S₄: C₄, V₄, D₄, A₄, S₄; S₅: C₅, D₅, F₂₀, A₅, S₅; regular C₆, S₃, order 8, order 9; p = 2 | ind 2, 2, 1, 2, 1; 4, 2, 2, 2, 1; 3, 3, 4, 6 = n − n/p; quadratic: Ind(1) only, S₂ | holds, both directions | none |
| 17.1 | d = 0, 1, 2; ε < 0; negative C | Ram(1, ε) ⟺ ε ≥ 0; Bdd(1, ε) ⟺ ε ≥ −1; Malle(1, ε) ⟺ ε ≥ 0; Ram(2, 0) false (2^(r+2)); C < 0 impossible, so monotonicity in ε holds | holds | none |
| 17.2 | S₃, C₃, C₇, order 8, A₄ | a = 1, 1/2; n′ ≥ 24, 8, 5 for 3/8 − a(G) = 1/24, 1/8, 5/24; a₀ = 0.278434 (β = 0.278239), n′ ≥ 4 | holds given 𝒮 | none |
| 17.3 | d = 1; both directions; C₃ ≀ C₂ | (b) empty and Malle(1, ε) for ε > 0; ind(G_K) ≥ a gives a(G) ≤ 1/a; x^(1/2)·log x ≤ c·x^(1/2 + ε) | holds | none |
| 18.1 | m = 1, 2, 3, 6, 30, 210; X = 10, 10², 10³, 10⁴; m < 20000, n′ ≤ 3 | 1, 4, 2, 8, 16, 32 by enumeration; 6, 61, 607, 6086 quadratic fields ≤ 2X − 1; 2^(r+2) ≤ 2^(2^(n′)+2)·m^(1/n′) throughout | holds | none |
| 18.2 | D = 23 | ℚ(√−23) and three cubic copies; ℚ(√23) has discriminant 92 | holds | none |
| 18.3 (headline) | −23, −31, −59, −83, −107, −3299, −4027, −3, −4; non-fundamental −108; totally ramified prime 2 | h = 3, 3, 3, 3, 3, 27, 9, 1, 1 by reduced forms; bounds 1395.95 and 249.60 at −3299; a cubic field with 2 totally ramified has discriminant 4·(odd ≡ 1 mod 4), not fundamental | holds | none |
| 18.4 | n = 6, 7, 8; two-generator exponent | (n+2)/4 = 2, 2.25, 2.5; 1.564·(log 6)² = 5.02; (log₂ n)²/4 = 1.67, 1.97, 2.25; 2d − d(d−1)(d+4)/(6n) ≥ (4d² + 8)/(3(d+1)) > (4d − 4)/3 | holds | none |
| 18.5 | a = 1, 2, ≥ 3; p = 3 in 16.2(i) | Ind(2) for a cubic ⟺ cyclic; quadratic fails Ind(2); cubic fails Ind(3) | holds | none |
| 18.6 | ℚ(√−5); −15, −84, −420, −5460; l = 1 | 2 ≤ 320 and ≤ 26.79; h = 2, 4, 8, 16 = 2^(t−1); 1 ≤ B | holds | none |

## Verified sound

- **Sources (15 sampled sections and the flagged locators).** serre1981: Proposition 2 at the foot of p. 127, its corollary and (2) on p. 128, Proposition 4 on p. 128, 4′ and the inequality (5) on p. 129, Proposition 5 on p. 129, Proposition 6 and the example on p. 130 (serre1981 lines 187–288; printed pages read from the running heads). The root-discriminant form in 14.2(b) follows from Proposition 4 and (3). kluners2005: the opening paragraph, Definitions 1.1 and 1.2 and Conjecture 1.3 on p. 1 (lines 13–46). LSABC26: the ten propositions of namespace Statements (Statements.lean lines 719–795), the Malle docstring (748–754), the constant depending on a in the non-explicit form (756–757), and `IsUnramifiedOutside.log_rootDiscr_le`, `natAbs_discr_le` (Bounds.lean lines 81–83, 171–172). No author flagged a locator as unverified.
- **Library names at the pins.** All 42 Mathlib and 14 Tau Ceti names the README cites were resolved at the pins (file and declaration): among them `NumberField.hermiteTheorem.rankOfDiscrBdd` and `boundOfDiscBdd` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean), `Nat.lcmUpto` and `Chebyshev.psi_eq_log_lcmUpto` (Mathlib/NumberTheory/Chebyshev.lean), `dvd_differentIdeal_iff`, `Ideal.sum_ramification_inertia_eq_finrank`, `Stirling.le_factorial_stirling`, `Polynomial.Gal.galActionHom`, `Equiv.Perm.closure_prime_cycle_swap`, `IntermediateField.normalClosure`, `AlgHom.card`; `NumberField.coeffBoundOfDiscrBdd`, `NumberField.hermiteCountBound`, `hermiteCountBound_mono`, `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le` (TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.lean), `NumberField.classNumber_le_bound`, `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`, `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span`, `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`, `Nat.tower`. The Conventions' formulas for D_N, M_N, C_N and H(N) agree with the definitions. Tau Ceti has no root-discriminant bound under restricted ramification beyond the factorial divisibility, and no statement on the size of the Hermite count.
- **Duplication.** Searched by object on main and at the open heads: the Hermite count's size (only cited as a constant in EffectiveBoundsPartII and NumberFieldEnumeration), a root-discriminant bound under restricted ramification (ExplicitNumberFields §0.7 is the Galois form), MalleWeak (ArithmeticStatisticsPartV §3.9 only), cubic fields of a fundamental discriminant (ArithmeticStatisticsPartV §3.3 gives the class count; 18.3 is its corollary for embedded fields with a bound), and the Galois group on embeddings (R01).
- **Supplier gaps.** None: the three statements that belong elsewhere (14.1, 15.1, 16.1) are stated here in sections of their own, each with the sentence saying where it belongs; the owners are designs or completed roadmaps, so no addition to a roadmap on main is due. The README has no gap token and no "must provide" line.
- **Principles.** No shortcut, no re-planned roadmap, no algorithm; the layers are named by their mathematics and follow the dependency lines (15.2 needs 14.1; 17 needs 16; 18 needs 17). No machine path, pull-request number or LaTeX delimiter in the three files.
- **Checks of direction and of sections.** The dependency check prints `candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)` and `depcheck: 50 roadmaps, 176 edges, 0 problem(s)`: no UPWARD and no CYCLE line. The check of section needs prints `sections: 21 finding(s) against d02102314ffe`, all of the form `UNRESOLVED: TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md:66: EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2: no roadmap has that name`, at lines 66, 95, 157, 182, 226, 256, 298 (six), 322 (four), 350, 391 (two), 465 and 486, each a citation of the base or of the second part; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Overlap check: read PolynomialGaloisGroupsPartIII, RedeiReciprocityAndEightRanks, FiniteGroupInvariants (open), ArithmeticStatisticsPartV, NumberFieldEnumeration, ArithmeticStatistics (main), the third list being empty; shared objects: the Galois group on embeddings, owner ArithmeticStatisticsPartIV §3.1 (R01); Malle's invariants and Z(ℚ, G; x), owner ArithmeticStatisticsPartV §3.9, cited; Hunter's theorem, owner NumberFieldEnumeration §1.3, cited in a worked example. No open pull request changes this roadmap or drops an id it cites.
- Downstream use: 14.1 (root discriminant under restricted ramification), 6 clauses: extension L/K of number fields → Mathlib; degree n → Mathlib finrank; finite S of nonzero primes, unramified outside S → Conventions with `Algebra.IsUnramifiedIn`; rd → `NumberField.rootDiscr`; N(v) → Mathlib absolute norm; ⌊log_p n⌋ over P(S) → `Nat.log`, Conventions.
- Downstream use: 17.2 (Malle's upper bound given 𝒮), 6 clauses: 𝒮 → base §3.1; transitive G ≠ 1 in S_n → Mathlib; Z(ℚ, G; x) → ArithmeticStatisticsPartV §3.9, with its Galois-group predicate from ArithmeticStatisticsPartIV §3.1 (R01) and 16.1(iv); a(G) → ArithmeticStatisticsPartV §3.9; A(n, n′) → base §1.2 with `Nat.tower`; x ≥ 1, n′ ≥ 1 → stated.
- Downstream use: 15.2 (fields unramified outside m without 𝒮), 4 clauses: U(d, m) → base §1.2; N_d(m) → defined in 15.2; H → Conventions with `NumberField.hermiteCountBound`; d, m ≥ 1 → stated in 15.2 (missing in the Summary, C02).
- The roadmap names no downstream consumer among existing roadmaps; the three statements above are those its "Downstream consumers" section offers.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`; the headline and padding checks of the Lean file do not apply at this stage.
- The base and the second part are accepted designs on the board, not in the roadmap repository; the citations of their sections rest on those designs and resolve mechanically only when they are ported.
- The group structures ℤ/3 × ℤ/9 at −3299 and (ℤ/3)² at −4027 (18.3, 18.6): I recomputed the class numbers 27 and 9, not the structures, which are the standard table values.
- The published version of Klüners' note (Comptes Rendus) was not opened; the README cites the arXiv version, which was read.
- The asymptotic statements quoted from ArithmeticStatisticsPartV in the Checks were compared as stated there, not against their own sources.
- Ownership against the open pull requests was checked by search over the open heads and by reading the scope of the three closest open roadmaps, not by reading every open roadmap.

Automatic checks set aside as false positives: the 21 `UNRESOLVED` lines of the check of section needs, and the two citations reported as found nowhere (the base's §3.1, the second part's §10.1). Those checks read main and the open pull requests; the base and the second part are accepted board designs, and every cited section was found in them under its number.

## Source issues

- none

## For the human reviewers

- Scope: 𝒮, the constants A(d, n) and the ten statements compared come only from LSABC26 (GitHub lsernau/abc-lean, unrefereed); the size of H(N) (15.1) has no source. Maintainers' decision 1 names AndrewVSutherland/alpoge-anon-claude, another repository.
- Licence: LSABC26 is recorded in `sources.toml` as `author-page`, fetched from its README at a fixed commit; the repository's licence was not read.
- Order: the base and the second part of the family are accepted designs on the board only; this design cannot be ported before them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "02dab0fd61445f8d2da3f1b4ce18e8535ac349bb", "job": "REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
