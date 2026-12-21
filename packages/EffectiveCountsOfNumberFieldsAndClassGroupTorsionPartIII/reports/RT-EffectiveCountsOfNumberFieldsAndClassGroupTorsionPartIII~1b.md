<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40763#issuecomment-7903887773 -->
Red team round 1 pass b (claude) of 4757421

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan, printed pp. 127–130) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. 𝒮, A(d, n) and the statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository that says it rewrites the release maintainers' decision 1 names; that release was not opened. The size of H(N) and the equivalence 17.3 have no source. Decision 1 not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 3 sources (serre1981: Proposition 2 and its corollary, Propositions 4, 5, 6, the inequality (5), the example of §1.4; kluners2005: the opening paragraph of §1, Definitions 1.1 and 1.2, Conjecture 1.3; LSABC26: the ten docstrings of namespace Statements in Statements.lean, the three cited declarations of Bounds.lean and the cited theorem of New/Vojta/TangentVectors/Main.lean), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean (torsion, bounded discriminant, Malle, given discriminant, unramified outside m, each followed by its explicit form): independent, Layers 14–16 have no counterpart there and Layers 17–18 are ordered by subject (17.1 runs Ram, Eq, Bdd, Malle, Tor; Layer 18 by degree and kind of count).

**Research link:** Layers 16–17 identify the family's index-condition count with the upper clause of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 uses the Davenport–Heilbronn and Bhargava counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citation of the second part's §13.4 in the `*Needs:*` line of 17.2 and in the Dependencies paragraph of Layer 17 carries no section sign, so the section check does not read the one supplier edge on which the conditional headline rests

   Re-raised: N01

   Section 17.2 proves Malle's upper bound from exactly one statement of the second part, its §13.4 (the count under Ind(a) given 𝒮). The `*Needs:*` line of 17.2 (line 338) and the Dependencies paragraph of Layer 17 (line 383) write it `EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII 13.4`, where every other citation of that roadmap in the README carries `§`. A citation without a sign is dropped by the content repository's section check: run on the README as it stands, the check reports no citation read against the second part at all, so the edge 17.2 → second part §13.4 is invisible to it, and a later renumbering of that section would break 17.2 with no warning.

   The last repair left the form as it was, with the reason that the signed form produced an "unresolved" line because the second part existed only as a design on the board, and it said that the sign should be restored once the second part is a roadmap pull request. That reason no longer holds. The second part is now an open pull request that adds the folder `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/`, and its head has `### 13.4 (d) Malle's upper bound with an explicit constant` with the statement 17.2 uses (given 𝒮, for a, n ≥ 1 and real X ≥ 1, at most A(d, n)·X^(1/a + 1/n) embedded fields of degree at most d with abs(disc K) ≤ X satisfy Ind(a)). I ran the section check on a copy of the README with the two occurrences signed: it reads the citation against that head ("citations of roadmaps not on main read against the head of the open pull request that adds each: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII") and reports 0 findings.

   Repair: in line 338 and line 383 write `EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4`. Nothing else changes.

**Summary.** Possibly out of scope: 𝒮, the constants A(d, n) and the statements compared rest only on an unrefereed Lean repository, and the size of the Hermite count on no source. One finding: the only `*Needs:*` citation of the second part (17.2, and the Dependencies paragraph of Layer 17) is written without a section sign, so the section check does not read it; the reason for which this was left as it was no longer holds. Everything else I recomputed, opened or read holds: all seven Lean statements are true as typed and agree with the README, every numerical Check reproduces, every supplier section exists and states what is used, and every library name resolves at the pins. Three small corrections and one format note, none blocking.

Source independence: 24 passages compared with 3 sources (serre1981: Proposition 2 and its corollary, Propositions 4, 5, 6, the inequality (5), the example of §1.4; kluners2005: the opening paragraph of §1, Definitions 1.1 and 1.2, Conjecture 1.3; LSABC26: the ten docstrings of namespace Statements in Statements.lean, the three cited declarations of Bounds.lean and the cited theorem of New/Vojta/TangentVectors/Main.lean), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean (torsion, bounded discriminant, Malle, given discriminant, unramified outside m, each followed by its explicit form): independent, Layers 14–16 have no counterpart there and Layers 17–18 are ordered by subject (17.1 runs Ram, Eq, Bdd, Malle, Tor; Layer 18 by degree and kind of count).

Research link: Layers 16–17 identify the family's index-condition count with the upper clause of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 uses the Davenport–Heilbronn and Bhargava counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan, printed pp. 127–130) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. 𝒮, A(d, n) and the statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository that says it rewrites the release maintainers' decision 1 names; that release was not opened. The size of H(N) and the equivalence 17.3 have no source. Decision 1 not applied.

## C01 — The route of 18.3 proves by hand that a quadratic discriminant is not a square, which the pinned Tau Ceti already has

The second step of the route of 18.3 (line 440) derives "D′ is not a square" from Mathlib's `Int.isFundamentalDiscr_iff_squarefree` by a case analysis. Since D′ = disc F for a quadratic field F, this is `TauCeti.Multiquadratic.not_isSquare_discr` (for `Module.finrank ℚ K = 2`, `¬ IsSquare (NumberField.discr K)`), in TauCeti/NumberTheory/Multiquadratic/Quadratic/Discriminant.lean at the pin. An implementer would otherwise reprove it. Cite the declaration in that step and in the `*Needs:*` line of 18.3 and under "From Tau Ceti"; the case analysis can stay as the reason.

## C02 — Two Lean statements carry a hypothesis `1 ≤ d` that their truth does not need

`forall_malleCountBound_iff_forall_malleWeakUpper` (17.3) and `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound` (15.2) assume `1 ≤ d`. At d = 0 both hold: no embedded field has degree 0, so `embeddedFields A 0` is empty; in 17.3 the left side holds with C = 0 and the right side is empty (no m with 2 ≤ m ≤ 0), and in 15.2 the set is empty, finite, of cardinality 0. The README states both for d ≥ 1 as well, so the two agree and nothing is false; the hypothesis could be dropped from both, or kept as the README's range.

## C03 — The manifest certifies a text of LSABC26 that contains none of the cited declarations, and the reference list omits one cited file

`sources.toml` records for LSABC26 the URL and the hash of the repository's README file, while the fifteen locator blocks of the roadmap point into Statements.lean and src/Lib/NumberField/Discriminant/Bounds.lean, and the docstring of `ShortTangentStatement` in `Suggested.lean` into src/New/Vojta/TangentVectors/Main.lean. A reader who opens the certified text finds no cited declaration in it. The three files at the cited commit do contain every declaration cited (I read them there: the ten definitions of namespace Statements with the docstring of `malle_upper_bound`; `IsUnramifiedOutside.log_rootDiscr_le`, `differentExponent_le_ramificationIdx_mul`, `IsUnramifiedOutside.natAbs_discr_le`; `LogTangent.hasBoundedHeightRelation_or_hasShortFamily`). Would the entry record the files read (in its `version_note`, or as its `url`), and would the reference [LSABC26] list the third file among "Files cited".

## N01 — The `*Needs:*` lines of 14.2, 15.3, 17.1, 18.1 and 18.6 do not list the sections of the second part that their statements name

14.2(a) and (c) name its §10.1, the closing paragraph of 15.3 its §13.3, the remark of 17.1 its §§12.2, 12.3 and 13.6, the consequence in 18.1 its §§13.1–13.4, and 18.6(i) its §13.5. None is an input of a proof (each is a bound compared or quoted, and the supplier contracts list them), so no route is unsupported; listing them on the `*Needs:*` lines, or marking them as compared only, would let a reader see the edges where the other edges are.

## Supplier citations of the `*Needs:*` lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | unramified outside m; for m ≥ 1 the criterion through the primes dividing disc K, (i) |
| 15.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | U(d, m); U(1, m) = U(d, 1) = {ℚ}, (ii). The base states U for algebraically closed A; 15.2 says it takes any A of characteristic 0 |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes, main | yes | A(d, n), A(d, 0) = 65536; 𝒮 for the quoted paragraph |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | ind(K, γ), its value 0 exactly at the identity (i), the route of (iii) |
| 16.1 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | embedded fields in a field of characteristic 0 |
| 16.1 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | the Galois-group restriction: image of Gal(ℚ̄/ℚ) on the n embeddings, conjugate to Γ; identified with the permutation Galois group of a minimal polynomial |
| 16.1 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | Z(k, G; x) counts subfields of a fixed algebraic closure; ind, a(G) |
| 16.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | Ind(a) |
| 16.2 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | ind(g) = #support − #cycles |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes, main | yes | Ind(1) for every field; U(d, m) through discriminant primes; 𝒮 for the quoted remark |
| 17.1 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | embedded fields |
| 17.1 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h_m(K) = #{c : c^m = 1} |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes, main | yes | Ind, A(d, n), 𝒮 |
| 17.2 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | Z(ℚ, G; x), the upper clause of MalleWeak |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII 13.4 | yes, at the head of its open pull request | yes | hypotheses a, n ≥ 1, X ≥ 1 real cover the use at a = ind(G) ≥ 1; written without the sign (R01) |
| 17.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | Ind(a) |
| 17.3 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | embedded fields |
| 17.3 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | upper clause: for every ε > 0 a c₂(ε) with Z ≤ c₂(ε)·x^(a(G)+ε) |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes, main | yes | (iii) of 1.1 for a ≥ 2; (i) of 1.2 |
| 18.1 | ArithmeticStatisticsPartV §3.3 | yes, main | yes | quadratic fields ↔ fundamental discriminants ≠ 1, one subfield each ("Count of quadratic fields") |
| 18.2 | AnalyticNumberTheoryPartII §5.7 | yes, main | yes | at F = ℚ: classes of degree ≤ 3 with discriminant norm n at most C(1, ε)·n^(1/2+ε) |
| 18.2 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | n/#Aut embedded representatives, at most 3 |
| 18.3 | ArithmeticStatisticsPartV §3.3 | yes, main | yes | cubic fields with resolvent K₂ and Disc(K₃) = Disc(K₂) form (h₃(K₂) − 1)/2 classes |
| 18.3 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | three embedded copies of a non-Galois cubic class |
| 18.3 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h₃ |
| 18.3 | ExplicitNumberFields §5.3 | yes, main | yes | h_K ≤ (2^(n−1)/(n−1)!)·√d_K·(log d_K)^(n−1) for every n ≥ 1 |
| 18.3 | ImaginaryQuadraticClassNumber §2.3 | yes, main | yes | h(D) ≤ √abs(D)·(1 + log abs(D))/π for negative fundamental D ≠ −3, −4 |
| 18.4 | ArithmeticStatisticsPartV §§3.28 and 3.35 | yes, main | yes | Schmidt O_n(X^((n+2)/4)) for classes, n ≥ 2; c_n·X for n ∈ {2, …, 5} |
| 18.4 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | at most n embedded representatives |
| 18.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | (iii) |
| 18.5 | ArithmeticStatisticsPartV §3.29 | yes, main | yes | cyclic fields of prime degree p: O_p(X^(1/(p−1))) |
| 18.5 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | a Galois class has one embedded copy |
| 18.6 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h_l |
| 18.6 | ExplicitNumberFields §5.3 | yes, main | yes | as in 18.3 |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | B(d, l, n) = A(d·l + 1, n) |

Sections cited in Checks, worked examples and comparisons only, each opened and found to state what is quoted: the second part's §§8.3, 9.1, 10.1, 12.2, 12.3, 13.1–13.6 (open head); ExplicitNumberFields §0.7 (Serre's Galois bound, log ρ_E ≤ log ρ_K + (1 − 1/[E:K])·Σ log p + log [E:K]); ArithmeticStatisticsPartV §3.9 (abelian discriminant series), §3.26 (thin two group torsion), §3.28 (small trace zero element; Lemke Oliver and Thorne's four exponents), §3.29 (Galois three-eighths bound, quartic torsion counting applications) and its block "Arithmetic lattice and torsion inputs" (relative small-split-prime bound, two-torsion power saving, cubic two-torsion bound); AnalyticNumberTheoryPartII §5.7 (the logarithmic class-number form at F = ℚ); EffectiveBoundsPartII §§0.3 and 5.6; NumberFieldEnumeration §1.3; FaltingsFinitenessAndIsogenyTheorems §R28.1.4; ArithmeticGaloisDuality §R02.3.1.

## Dependency and section checks

Dependency check, verbatim: `depcheck: 56 roadmaps, 197 edges, 0 problem(s)`. No UPWARD and no CYCLE line. The second part is earlier in the merge order than this roadmap; ImaginaryQuadraticClassNumber and NumberFieldEnumeration are on main.

Section check, verbatim: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. With the two citations of R01 signed, the same check adds the line that it read the second part at the head of its open pull request, and again reports 0 findings.

## Adversarial pass: the Lean declarations

Thirty-two declarations. The eleven of the short-tangent vocabulary (`placeOrd` … `ShortTangentStatement`) were compared token by token with the base's file on main and with the second part's file: identical bodies. The six counted objects (`embeddedFields`, `fieldsUnramifiedOutside`, `embeddedDiscr`, `embeddingIndex`, `SatisfiesIndexCondition`, `fieldCountConstant`) are absent from the base's file, as the README says, and identical to the second part's. The elaborated types were read for all thirty-two; none lost a binder.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `permIndex`, `malleIndex` | 3-cycle on 3 points; transposition; G = ⊥ | 3 − 1 = 2; n − (n − 1) = 1; sInf ∅ = 0, so 1/ind = 0 in ℝ | junk value only at ⊥, which every theorem excludes or survives (17.2 at n = 1: 1 ≤ A·x^(1/n′)) | none |
| `embeddingIndex` against `permIndex` | A algebraically closed, K finite: Nat.card Hom = finrank; A = K = ℚ(∛2) | 3 − orbits on both sides; in the second, Hom has 1 element, finrank 3, index of the identity 3 − 1 = 2 | agree exactly under `IsAlgClosed` | none |
| 14.1 `log_rootDiscr_le_…` | ℚ(√2), ℚ(2^(1/4)), ℚ(3^(1/3)), ℚ(ζ₇), ℚ(√5), ℚ(√6) over ℚ; ℚ(ζ₈)/ℚ(i); S = ∅; n = 1 | 8 = 2·2²; 2¹¹ = 2³·2⁸; 3⁵ = 3²·3³; 7⁵ = 7⁵·7⁰; 5 = 5; 24 = 6·2²; log 4 ≤ 2.25·log 2; rd(L) ≤ rd(K); 0 ≤ 0 | true, equalities where claimed; prime factors of ∏ N(v) are exactly P(S), empty product gives no prime | none |
| 15.1 `mul_logb_pow_three_…` | N = 1, 2, 10, 24, 120, 10⁶, 2¹⁰⁰, 2⁴⁰⁰; every N ≤ 20000; ⌊2^(k/10)⌋, 140 ≤ k ≤ 4000 | log₂ H = 6.34, 6.34, 68.54, 146.14, 436.97, 8535.9, 876544.6, 5.528·10⁷; D = 1, 1, 3, 4, 6, 17, 81, 324; no violation of (i) or (iii); least margins 47.66 (N = 1, upper) and 6.02 (N = 2, lower) | true on the range; the route's algebra rechecked ((L+2)((L+1)(1.5L+3)+3)+L = 1.5L³+7.5L²+16L+12; log₂(L+1) ≤ L needs L ≥ 1, which N ≥ 2 gives) | none |
| 15.2 `finite_and_ncard_…` | d = 2, m = 6 and 30; A = ℂ, ℝ, ℚ; d = 1; m = 1; d = 0 | N_2(6) = 24, eight fields, largest discriminant 24; N_2(30) = 120, sixteen fields; 4 and 1 fields at ℝ and ℚ; N = 1 and {ℚ}; empty set | true for every A of characteristic 0; `1 ≤ d` unused (C02) | none |
| `galoisGroupOnEmbeddings`, `HasGaloisGroup` | ℚ(∛2); ℚ(ζ₇+ζ₇⁻¹); ℚ(√2, √3); ℚ; wrong model Aut(K) acting on the right | S₃ of order 6 ≠ 3; C₃ regular; regular V₄; trivial; the wrong model gives index 0 everywhere and Ind(a) for all a, excluded by the base's (iii) | the instance used is Tau Ceti's `AlgEquiv.mulActionAlgHom` (postcomposition) | none |
| 16.2 `satisfiesIndexCondition_iff_…` | a = 0; K = ℚ; K infinite over ℚ (without `hK`); A not algebraically closed | both sides true; both true; left true (finrank 0) and right false for a ≥ 1; A = K = ℚ(∛2): left false at a = 3, right empty | both hypotheses needed and present | none |
| 16.2 (i)–(v) | transitive groups of degree 4 and 5; regular C₆, S₃, groups of order 8 and 9 | ind = 2, 2, 1, 2, 1 (C₄, V₄, D₄, A₄, S₄); 4, 2, 2, 2, 1 (C₅, D₅, F₂₀, A₅, S₅); 3, 3, 4, 6 | as stated | none |
| `MalleCountBound`, 17.1 | d = 0, 1, 2; ε < 0 | all forms hold at d = 0; at d = 1 Ram and Malle exactly for ε ≥ 0, Bdd for ε ≥ −1; Ram(2, 0) false (2^(r+2) unbounded), Eq, Bdd, Malle(2, 0) true with C = 2 | as stated | none |
| 17.2 `malleCount_le_…` | G = C₃ ≤ S₃, n′ = 2; S₃, n′ = 1; n = 1 | exponent 1/2 + 1/2; 1 + 1; count 1 ≤ A(1, n′) | follows from the second part's §13.4 at d = n, a = ind(G) ≥ 1; `1 / ↑n'` is a real division in the elaborated type | none |
| 17.3 `forall_malleCountBound_iff_…` | d = 0, 1, 3; C₃ ≀ C₂ in S₆ | both sides true at d = 0, 1; at d = 3 the groups are S₂, C₃, S₃; ind(C₃ ≀ C₂) = 2 and x^(1/2)·log x ≤ c·x^(1/2+ε) | both directions rechecked (C = 1 + Σ c₂(G), a(G) ≤ 1/a); `1 ≤ d` unused (C02) | none |
| 18.3 `ncard_cubic_…` | D′ = −23, −3299, −4027, −3, −4, 5, 8; non-fundamental −108, 49 | 3·(3−1)/2 = 3; 3·(9−1)/2 = 12; 12; 0; bounds at −3299: 1395.95 and 249.60; natural-number division exact since h₃ is a power of 3 | true; the two non-fundamental values are outside the statement since D′ = disc F | none |

## Adversarial pass: the README targets

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 14.1 over ℚ, second inequality | p^(⌊log_p n⌋) ≤ n | 2² ≤ 6, 3 ≤ 6, 5 ≤ 6 | true | none |
| 14.1 Check on the floor | ℚ(ζ₇) with log_7 6 | 6·(log 6/log 7)·log 7 = 6·log 6, factor 6⁶ | true | none |
| 14.2 (a), (b) | termwise; ℚ(√−2) | 8 against 16 and 8 | true | none |
| 14.2 (c) | lcm(1..n) = n! for n ≤ 3; n = 4; f(n) = log n! − 6n | 1, 2, 6; 12 < 24; f(1092) = −0.2065, f(1093) = 0.7902, minimum at 403; Stirling bounds give ≤ −0.1255 and ≥ 0.7901 | true, margins as stated | none |
| 14.2 (d) | n = 2, m = 6 | 96 ≤ 36·e²⁴ | true | none |
| 14.2 Check, Galois comparison | ℚ(ζ₇); splitting field of x³ − 2 | 9.73 against 20.48; 23.87 against 19.71, log abs(disc) = 10.46 | neither implies the other | none |
| 15.1 (i), (ii) | constants | log 2/log(3π/4) = 0.80876, log(9/4)/log(3π/4) = 0.94619; κ²/2 = 0.3270; κ²(1/2+κ) = 0.8561 | true | none |
| 15.3 (a)–(c) | L > 3.3 in (b); D = 1 in (c); n′ = 0 | L³/8 + 2L < 0.32·L³ iff L² > 10.26; 2·5.5³ = 333 < 2^1681; log₂ H(10) = 68.5 > 16 | true; n′ ≥ 1 needed as the Check says | none |
| 16.1 (i)–(vi) | the four fields above | orders 6, 3, 4, 1 against degrees 3, 3, 4, 1 | (v) separates Galois from non-Galois | none |
| 18.1 (i)–(iv) | m = 1, 2, 3, 6, 30, 210, 2310; X = 10, 10², 10³, 10⁴; the inequality for m < 20000, n′ ≤ 3 | 1, 4, 2, 8, 16, 32, 64; 6, 61, 607, 6086 quadratic fields; no violation | true | none |
| 18.2 | D = 23 | ℚ(√−23) and three cubic copies | four | none |
| 18.3 square discriminant | conductors 7, 9, 13; ℚ(ζ₁₁)⁺; ℚ(√2), ℚ(ζ₅); ℚ(√2, √3) | 49, 81, 169; 11⁴; 8, 125 not squares; 2304 = 48² | odd degree needed, as the Check says | none |
| 18.4 | exponents at n = 6, 7, 8 | (n+2)/4 = 2, 2.25, 2.5; 1.564·(log 6)² = 5.02; (log₂ n)²/4 = 1.67, 1.97, 2.25; (4d²+8)/(3(d+1)) > (4d−4)/3 ≥ 4 for d ≥ 4; 3·(log 4)³ = 7.99 | true | none |
| 18.5 | a = 1, 2, ≥ 3 | Bdd(3, 0); cyclic cubics O(X^(1/2)); ℚ alone | true | none |
| 18.6 | −15, −84, −420, −5460; ℚ(√−5) | 2, 4, 8, 16 = 2^(t−1); 2 ≤ 320 and ≤ 26.8 | true | none |
| 17.2 Checks | thresholds | 3/8 − 1/3 = 1/24; 3/8 − 1/4 = 1/8; 3/8 − 1/6 = 5/24; a₀ = 0.27843 | n′ ≥ 24, 8, 5, 5, 4 as stated | none |
| Worked example, generators | ℚ(√2) | h(3+2√2) = 0.881 ≤ 1.520; conjugate 0.172 ≤ e⁻¹; Σ abs(σ√2)² = 4 = Γ·(8/2) | true | none |

## Headline theorems and padding

The Summary lists four groups of headlines; `Suggested.lean` states seven theorems covering each (14.1; 15.1(iii) and 15.2; 16.2, 17.2 and 17.3; 18.3). Each is statable at the pins and stated; none is absent or forced through a stand-in. No declaration follows by one tactic or one library lemma, restates a definition, mirrors a Check or computes a value: nothing is padding. Every definition is used by a headline. No `set_option`, no `lemma`, no sorry'd data, no `example`.

## Verified sound

- Declarations read: 32 of 32, with their elaborated types; 17 compared with the base's and the second part's files.
- Targets read: 16 of 16 sections, with every route, Check, example and the two worked examples.
- Locators verified: 24 (serre1981: 7, with the printed pages 127–130; kluners2005: 4, all on p. 1 of the arXiv version; LSABC26: 14 declarations in three files at the cited commit).
- Checks tested: every Check with a number in it was recomputed (about 70 values, listed in the tables above); the structural Checks were worked by hand.
- Sibling citations checked: 35 on `*Needs:*` lines and 20 further sections used in Checks and comparisons, each opened at main or at the open head of the second part.
- Library names: all 75 Mathlib and Tau Ceti names of the README resolve at the pins; the statements of the 22 that routes lean on most were opened (among them `rankOfDiscrBdd`, `boundOfDiscBdd`, `coeffBoundOfDiscrBdd`, `hermiteCountBound`, `ncard_setOf_finiteDimensional_abs_discr_le_le`, `classNumber_le_bound`, the ramified-support divisibility, the wild bound for the different, `rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, `mulActionAlgHom`, `isPretransitiveAlgHom`, `faithfulSMul_of_normalClosure_eq_top`, `restrictNormalHom_surjective_of_isAlgClosed`, `Nat.tower`).
- Ownership: no roadmap on main or open states the size of the Hermite count, the floored root-discriminant bound, or the equivalence of 17.3; Serre's bound for an arbitrary extension appears in ExplicitNumberFields only in a Check of its §0.7; the Galois group on the embeddings is cited from ArithmeticStatisticsPartIV §3.1 and extended to arbitrary A, as 16.1 says. No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap's file.
- The three planned supplier statements are sections of this roadmap (14.1, 15.1, 16.1), each with the sentence saying where it belongs; there is no gap and no unit file.
- Policy: no pull-request number, process wording or machine path in the README or the Lean file; every target has a locator or says that the statement is this roadmap's.

## Not verifiable

- The published version of Klüners' note (Comptes Rendus Mathématique 340) was not opened; the README cites the arXiv version, which was read.
- The release that LSABC26 says it rewrites was not opened, so whether it carries the same statements was not checked.
- The claim in the Checks of 16.2 that a computation over the two-generator subgroups of S₃, S₄, S₅ confirms (i), (iv), (v) was not rerun as such; the transitive groups of degree 4 and 5 were checked by hand.
- No Lean was elaborated in this pass; the elaborated types read are those supplied with the package.

## Source issues

- none

## For the human reviewers

- Scope: 𝒮, A(d, n) and the ten statements compared are carried only by LSABC26 (GitHub lsernau/abc-lean, unrefereed); 15.1 and 17.3 are this roadmap's own statements with no source. Does maintainers' decision 1 cover a rewriting of the release it names?
- Licence: the eleven definitions of the short-tangent vocabulary in `Suggested.lean` repeat the base roadmap's, which follow LSABC26 (src/New/Vojta/TangentVectors/Main.lean); that repository's README states Apache License 2.0 "except where noted".
- Licence: `sources.toml` classes LSABC26 as an author's page; the certified text is the repository's README file, not the three files cited.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "47574211f63c8a35da7a3666840f66482dc23a3b", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
