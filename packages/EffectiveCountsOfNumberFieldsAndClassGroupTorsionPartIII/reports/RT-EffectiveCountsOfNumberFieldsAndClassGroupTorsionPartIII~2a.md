<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40763#issuecomment-7905188105 -->
Red team round 2 pass a (claude) of a27649f

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981; Numdam scan read, printed pp. 127–130) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. 𝒮, A(d, n) and the statements compared are carried only by LSABC26, an unrefereed GitHub repository whose README calls itself a rewriting of the release that the maintainers' decision 1 names; that release was not opened. 15.1 and 17.3 have no source. Decision 1 not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 3 sources (serre1981: Propositions 2 with its corollary, 4, 4′, 5, 6, inequality (5), the example of §1.4; kluners2005: the opening paragraph, Definitions 1.1 and 1.2, Conjecture 1.3, §2; LSABC26: the ten docstrings of namespace Statements, four declarations of Bounds.lean), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean: independent.

**Research link:** Layers 16–17 identify the family's index-condition count with the upper clause of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 uses the Davenport–Heilbronn and Bhargava counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: 𝒮, the constants A(d, n) and the statements compared rest only on an unrefereed Lean repository; 15.1 and 17.3 have no source. No finding. Every round-1 remark that was applied is repaired at this head, and no repair introduced an error. In the fresh pass I recomputed every numerical claim, re-derived every route, opened every supplier section and every source locator, and compared the seven Lean statements with the README: all hold. One small correction and three format notes, none blocking.

Source independence: 21 passages compared with 3 sources (serre1981: Propositions 2 with its corollary, 4, 4′, 5, 6, inequality (5), the example of §1.4; kluners2005: the opening paragraph, Definitions 1.1 and 1.2, Conjecture 1.3, §2; LSABC26: the ten docstrings of namespace Statements, four declarations of Bounds.lean), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean: independent.

Research link: Layers 16–17 identify the family's index-condition count with the upper clause of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 uses the Davenport–Heilbronn and Bhargava counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981; Numdam scan read, printed pp. 127–130) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. 𝒮, A(d, n) and the statements compared are carried only by LSABC26, an unrefereed GitHub repository whose README calls itself a rewriting of the release that the maintainers' decision 1 names; that release was not opened. 15.1 and 17.3 have no source. Decision 1 not applied.

## Round 1: each earlier remark at this head

| earlier remark | status | witness at this head |
|---|---|---|
| pass b F01 and pass a C01 (the second part's §13.4 cited without its sign) | repaired | the needs line of 17.2 (line 338) ends "ArithmeticStatisticsPartV §3.9; EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4; Mathlib …", and the Dependencies of Layer 17 (line 383) read "… ArithmeticStatisticsPartV §3.9 and EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4, with Mathlib"; the section check now reads the citation against the second part's head (output below); §13.4 there states the count used, for a, n ≥ 1 and real X ≥ 1 |
| pass a C02 (the Lean form of 16.2 held by unfolding) | repaired | `satisfiesIndexCondition_iff_le_malleIndex`, with `2 ≤ Module.finrank ℚ K`, states `SatisfiesIndexCondition K a ↔ a ≤ malleIndex (galoisGroupOnEmbeddings K)`; the "Lean:" line of 16.2, the Formal-statements convention and the module docstring name it. Recomputed: quadratic K, a = 2: left false (index 1), right 2 ≤ 1 false; K = ℚ would give left true, right a ≤ sInf ∅ = 0 false for a = 1, so the degree hypothesis is needed and present |
| pass a C03 and pass b C02 (`1 ≤ d` not needed) | repaired | 15.2 reads "For a natural d and a natural m ≥ 1 … and N_0(m) = 1", 17.3 "For every natural d", 18.6 "For every natural d and every l ≥ 1"; the two theorems carry `(d m : ℕ) (hm : 1 ≤ m)` and `(d : ℕ)`. At d = 0: `discrBoundUnramifiedOutside 0 m` = rad^(0−1 = 0)·∏ p^0 = 1, U(0, m) = ∅, 0 ≤ H(1) = 81 and 0 ≤ 2^54; in 17.3 both sides hold (C = 0; no m with 2 ≤ m ≤ 0) |
| pass a N01 ("the tree" undefined) | repaired | Summary: "the tree (the other roadmaps of Tau Ceti)"; Conventions, Comparisons: "The tree means the other roadmaps of Tau Ceti's roadmap repository" |
| pass a N02 (range of l in Tor) | repaired | 17.1: "For naturals d and l ≥ 1 and a real ε" |
| pass b C01 (cite the non-square discriminant) | repaired | route of 18.3: "D′ is not a square (Tau Ceti `TauCeti.Multiquadratic.not_isSquare_discr`, for the discriminant of a quadratic field)"; the declaration is on the needs line and under "From Tau Ceti"; at the pin it reads `(hK : Module.finrank ℚ K = 2) : ¬ IsSquare (NumberField.discr K)` |
| pass b C03 (manifest and reference list for LSABC26) | repaired | the reference [LSABC26] lists "Statements.lean; src/Lib/NumberField/Discriminant/Bounds.lean; src/New/Vojta/TangentVectors/Main.lean"; the manifest's version note says which text the hash records and where the three files are read |
| pass b N01 (comparison sections on needs lines) | not applied, with a reason that holds | the five sections of the second part are compared or quoted, not used by a route; they stand under "From TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII" with their use. Not raised again |

No repair introduced an error: the d = 0 clauses of 15.2 and its Check, the new Lean statement of 16.2 and the reworded step of 18.3 were each recomputed (rows above and in the tables below).

## C01 — `HasGaloisGroup` is presented as a notion of this roadmap alone, while the file of ArithmeticStatisticsPartV already declares the same predicate as `HasGaloisType`

The Formal-statements convention (line 37) sorts the definitions of `Suggested.lean` into those repeated from the base, those taken "from ArithmeticStatisticsPartV §3.9" (`permIndex`, `malleIndex`) and "its own notions", among them "the condition that it be conjugate to a given group, `HasGaloisGroup` (16.1)". A reader who later formalises both roadmaps would take this for a new predicate and build it twice. ArithmeticStatisticsPartV's `Suggested.lean` declares `FieldStatistics.HasGaloisType`, for a subgroup G of the permutations of a set Ω: some bijection e from the embeddings E → k̄ onto Ω such that σ ∈ G exactly when an automorphism τ of k̄ has e(τ∘φ) = σ(e φ) for every φ; its README names the declaration in §3.9, in the unit on Klüners' counterexample. With k = ℚ, Ω = `Fin n` and A an algebraic closure of ℚ this is `HasGaloisGroup`: `Equiv.permCongrHom e` sends π to e∘π∘e⁻¹, so the image of G_K under it equals G exactly when the σ of that form are the members of G. The roadmap's own content is the passage to an arbitrary algebraically closed A (16.1(ii) and (iv)), which the README does say for the group. The smallest change is one clause in the convention and in the "Lean:" line of 16.1: that `HasGaloisGroup` is the predicate `FieldStatistics.HasGaloisType` of ArithmeticStatisticsPartV's file, taken over an arbitrary A and with Ω = `Fin n`, repeated because a roadmap's file imports no other roadmap's.

## N01 — In the Check of 14.2 (line 103) the margin of the Stirling upper bound at n = 1092 is 0.125, not 0.126

6·1092 − (1 + (1/2)·log 1092 + 1092·log 1092 − 1092) = 0.12547. The other three numbers of that line reproduce (f(1092) = −0.2065, f(1093) = 0.7902, margin 0.7901 at 1093).

## N02 — 18.1 opens "Prove, for every A", and (i) holds only for algebraically closed A

The Generality convention restricts Layers 16–18 to algebraically closed A, so nothing is false; but two sections earlier, 15.2 is stated for every field A of characteristic 0, and its own Check gives #U(2, 6) = 4 at A = ℝ against the 2^(r+2) = 8 of 18.1(i). "For every algebraically closed A of characteristic 0" at line 391 would remove the doubt.

## N03 — The Check of 17.3 on Klüners' group cites ArithmeticStatisticsPartV §3.9 for a count that "grows like x^(1/2)·log x", and that section states the lower bound only

The upper order, which the compatibility with (b) needs, is in kluners2005, §2 (p. 3 of the arXiv version): the towers avoiding ℚ(ζ₃) number about c·x^(1/2), and those over ℚ(ζ₃) about c·x^(1/2)·log x. Adding that locator to the Check would support the sentence as written.

## Supplier citations of the needs lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | (i): for m ≥ 1, unramified outside m iff every prime dividing disc K divides m |
| 15.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | U(d, m); U(0, m) = ∅, U(1, m) = {ℚ}, U(d, 1) = {ℚ} for d ≥ 1 |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes, main | yes | A(d, n), A(d, 0) = 65536; 𝒮 for the quoted paragraph |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | ind(K, γ) as the index of τ ↦ γ∘τ; (i) index 0 iff identity; route of (iii) |
| 16.1 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | embedded fields in a field of characteristic 0 |
| 16.1 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | the Galois-group restriction: image of Gal(ℚ̄/ℚ) on the n embeddings conjugate to Γ; the permutation Galois group of a minimal polynomial |
| 16.1 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | ind(g) = n − orbits; Z(k, G; x) counts subfields of a fixed closure, not classes |
| 16.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | Ind(a); (iii) |
| 16.2 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | ind(G), a(G) = 1/ind(G) for transitive G ≠ 1 |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes, main | yes | Ind(1) for every field; §1.2(i); 𝒮 in the quoted remark |
| 17.1 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | embedded fields |
| 17.1 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h_m(K) for m ≥ 1, h₁ = 1 |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes, main | yes | Ind(a), A(n, n′), 𝒮 |
| 17.2 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | Z(ℚ, G; x); the upper clause "for every ε > 0 there is c₂(ε)" (no range of x written there; for x ≥ 1 and for x large it is the same statement, Z being bounded on bounded ranges) |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 | yes, at the head of the open pull request that adds that roadmap | yes | given 𝒮, a, n ≥ 1, real X ≥ 1; used at d = n, a = ind(G) ≥ 1 |
| 17.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | Ind(a) |
| 17.3 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | embedded fields |
| 17.3 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | the upper clause of MalleWeak(ℚ, G) |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes, main | yes | §1.1(iii): no Ind(a) for a ≥ [K:ℚ] ≥ 2; §1.2(i) and (iii) |
| 18.1 | ArithmeticStatisticsPartV §3.3 | yes, main | yes | count of quadratic fields: classes ↔ fundamental discriminants D ≠ 1 |
| 18.2 | AnalyticNumberTheoryPartII §5.7 | yes, main | yes | at F = ℚ: classes with [E:ℚ] ≤ 3 and discriminant n number at most C(ε)·n^(1/2+ε), disc ℚ = h₂(ℚ) = 1 |
| 18.2 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | n/#Aut embedded representatives, at most 3 |
| 18.3 | ArithmeticStatisticsPartV §3.3 | yes, main | yes | (h₃(K₂) − 1)/2 classes of cubic fields with resolvent K₂ and Disc(K₃) = Disc(K₂); resolvent ℚ(√Disc K₃) |
| 18.3 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | three embedded copies of a non-Galois cubic class |
| 18.3 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h₃ = `Nat.card {c // c ^ 3 = 1}` |
| 18.3 | ExplicitNumberFields §5.3 | yes, main | yes | `classNumber_le_bordelles`, for every n ≥ 1; at n = 2 it is 2·√d·log d |
| 18.3 | ImaginaryQuadraticClassNumber §2.3 | yes, main | yes | h(D) ≤ √abs(D)·(1 + log abs(D))/π for D ≠ −3, −4 |
| 18.4 | ArithmeticStatisticsPartV §§3.28 and 3.35 | yes, main | yes | Schmidt: O_n(X^((n+2)/4)) classes, n ≥ 2; c_n·X for n ∈ {2, 3, 4, 5} |
| 18.4 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | at most n embedded copies |
| 18.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | (iii) |
| 18.5 | ArithmeticStatisticsPartV §3.29 | yes, main | yes | cyclic prime field count O_p(X^(1/(p−1))), at p = 3 |
| 18.5 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | one embedded copy of a Galois field |
| 18.6 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h_l divides the class number |
| 18.6 | ExplicitNumberFields §5.3 | yes, main | yes | Bordellès' bound, every n ≥ 1 |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | B(d, l, n) = A(d·l + 1, n) |

The citations used in Checks and worked examples were opened as well and state what is quoted: ExplicitNumberFields §0.7; ArithmeticStatisticsPartV §§3.26 (thin two group torsion), 3.28 (small trace zero element, Lemke Oliver and Thorne), 3.29 (three eighths bound; A₄ with a ≈ 0.2784), 3.9 (abelian discriminant series) and the block "Arithmetic lattice and torsion inputs"; EffectiveBoundsPartII §§0.3 and 5.6; NumberFieldEnumeration §1.3; FaltingsFinitenessAndIsogenyTheorems §R28.1.4; ArithmeticGaloisDuality §R02.3.1; the second part's §§8.3, 9.1 (its Check at ℚ(√2) gives α = 3 + 2√2 and 0.881 ≤ 1.520), 10.1, 12.2, 12.3 and 13.1–13.6.

## Dependency and section checks

The direction check prints:

    depcheck: 58 roadmaps, 205 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. The section check prints:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (#7644 at 96e24ea)
    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The pull request changes only the package folder. The three statements the design planned for suppliers are sections of this roadmap (14.1, 15.1, 16.1), each with the sentence saying where it belongs; no gap wording occurs.

## The declarations of Suggested.lean

The file has no `variable` and no `include`; every binder is in the declaration's own signature. Elaborated types were read as produced before this pass (no Lean was run here).

| declaration | context (binders and instances) | compared with | result |
|---|---|---|---|
| `placeOrd`, `placeStep`, `placeAbs` | F a number field | the base's file on main | identical bodies |
| `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight` | R a commutative ring; F a number field, ι (finite where needed) | the base's file | identical |
| `logTangentNorm`, `IsShortAt`, `HasShortFamily` | F a number field, ι, τ finite | the base's file | identical |
| `ShortTangentStatement` | closed proposition, F, ι, τ in `Type` | the base's file | identical; so 17.2 assumes the base's 𝒮 |
| `embeddedFields`, `fieldsUnramifiedOutside`, `embeddedDiscr`, `embeddingIndex`, `SatisfiesIndexCondition`, `fieldCountConstant` | A a field of characteristic 0 | the second part's file at its head and the base's §§1.1, 1.2 | identical to the second part's; `fieldCountConstant 0 0` = tower 4 1 = 65536 |
| `permIndex`, `malleIndex` | α any type; G a subgroup of `Equiv.Perm α` | ArithmeticStatisticsPartV §3.9 | points minus orbits; a 3-cycle on 3 points: 3 − 1 = 2; `sInf` of the indices of the g ≠ 1, 0 for the trivial group |
| `log_rootDiscr_le_add_mul_sum_log_absNorm_add_sum_log` | K, L number fields, `Algebra K L`, S a `Finset` of primes of 𝓞_K, unramified outside S | README 14.1 | same; P(S) as prime factors of ∏ N(v), empty for S = ∅; coefficient ((n : ℝ) − 1)/(n·[K:ℚ]) in ℝ |
| `mul_logb_pow_three_le_logb_hermiteCountBound_and_le` | N natural, 1 ≤ N | README 15.1(iii) | same; N = 1: 0 ≤ 6.34 ≤ 54 |
| `discrBoundUnramifiedOutside` | d, m natural | README 15.2 | d = 0: 1; (2, 6): 6·2²·3⁰ = 24; (2, 30): 120 |
| `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound` | A a field of characteristic 0 (not closed), d, m, 1 ≤ m | README 15.2 | same generality; the last bound is a real power of 2 |
| `galoisGroupOnEmbeddings`, `HasGaloisGroup` | A of characteristic 0, K an intermediate field, G ≤ Perm (Fin n) | README 16.1 and (iv) | range of the permutation representation of Tau Ceti's action by postcomposition; C01 |
| `satisfiesIndexCondition_iff_le_malleIndex` | A algebraically closed, 2 ≤ [K:ℚ] | README 16.2, second form | same; both hypotheses needed (K = ℚ; A = K = ℚ(∛2), where Hom has one element and the index of the identity is 3 − 1 = 2) |
| `malleCount`, `MalleWeakUpper`, `MalleCountBound` | A of characteristic 0, G ≤ Perm (Fin n) or d, ε | README 17.1, 17.2 | C before a and X in `MalleCountBound`; c after ε, before x in `MalleWeakUpper`; finiteness carried in `MalleCountBound` |
| `malleCount_le_fieldCountConstant_mul_rpow` | 𝒮, A algebraically closed, G transitive, G ≠ ⊥, 1 ≤ n′, 1 ≤ x | README 17.2 | same; G ≠ ⊥ gives `malleIndex G` ≥ 1, so no division by 0 |
| `forall_malleCountBound_iff_forall_malleWeakUpper` | A algebraically closed, d natural | README 17.3 | same; d = 0, 1: both sides true |
| `ncard_cubic_embeddedDiscr_eq_discr` | A algebraically closed, F a number field with [F:ℚ] = 2 | README 18.3 | same; 3·(h₃ − 1)/2 in ℕ is exact, h₃ being odd; F = ℚ(√−23): 3; F = ℚ(√−3): 0 < 3·√3·log 3 = 5.71 |

Headlines: the Summary's four bullets are stated by the seven theorems (14.1; 15.1(iii) and 15.2; 16.2, 17.2 and 17.3; 18.3); none is absent, none goes through a stand-in, and the module docstring says that every headline is statable. No declaration is padding: none follows in one step from the library or restates a definition (16.2 needs the transitivity of 16.1(i)).

## The adversarial pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 14.1, bound over ℚ | ℚ(√2); ℚ(2^(1/4)); ℚ(∛3); ℚ(ζ₇); ℚ(√5); ℚ(√6); ℚ(ζ₈); ℚ(ζ₉); ℚ(ζ₁₆) | 8 = 2·2²; 2¹¹ = 2³·2⁸; 3⁵ = 3²·3³; 7⁵ = 7⁵·7⁰; 5 = 5; 24 = 6·2²; 2⁸ ≤ 2¹¹; 3⁹ ≤ 3¹¹; 2³¹ = 2⁷·2²⁴ | true, attained where claimed | none |
| 14.1, relative | ℚ(ζ₈)/ℚ(i), S = {(1+i)}; S = ∅ at ℚ(√−5, i)/ℚ(√−5); n = 1 | log 4 ≤ 2.25·log 2; 400^(1/4) = √20 = rd(K); log rd(K) ≤ log rd(K) | true | none |
| 14.1, route | wild sum at p | ⌊log_p n⌋·log p·Σ_v e f·Σ_P e f = ⌊log_p n⌋·log p·[K:ℚ]·n; tame: n − Σ f ≤ n − 1 | derivation holds | none |
| 14.2(a), (b) | termwise | (n−1)/(n[K:ℚ]) ≤ 1/[K:ℚ]; Σ_(v∣p) log N(v) ≤ [K:ℚ]·log p; Serre's Proposition 4′ divided by [E:ℚ] is the form in (b) | true | none |
| 14.2(c) | n = 3, 4; 403; 1092, 1093 | 6 = 3!, 12 < 24; f(402) = −399.5089, f(403) = −399.5100, f(404) = −399.5085, e⁶ = 403.43; f(1092) = −0.2065, f(1093) = 0.7902; Stirling margins 0.1255 and 0.7901 | true | N01 |
| 14.2(d) and Checks | n = 2, m = 6; x³ − 2; ℚ(ζ₇) | 96 ≤ 36·e²⁴; 23.87 against 19.71 (log abs(disc) = 10.46); 9.73 against 20.48 | true | none |
| 15.1(i), (ii) | every N ≤ 20000; N = 2^k for 15 ≤ k < 400 in steps of 7; N = ⌊2^(k/10)⌋ for 140 ≤ k ≤ 4000 in steps of 13 | no failure; (3π/4)^0.9 = 2.163 < 2.25; log(3π/4) = 0.857 < 0.866 | true | none |
| 15.1(iii) | N = 1, 2, 10, 24, 120, 10⁶, 2¹⁰⁰, 2⁴⁰⁰ | log₂ H = 6.34, 6.34, 68.54, 146.14, 436.97, 8535.9, 876544.6, 55281372; least margins 6.02 below (N = 2) and 47.66 above (N = 1); (L+2)((L+1)(1.5L+3)+3)+L = 1.5L³+7.5L²+16L+12 at L = 0, 1, 2.5, 10 | true | none |
| 15.1 Check, constants | κ | 0.80876, 0.94619; κ²/2 = 0.327; κ²(1/2 + κ) = 0.856; ratios 0.877 and 0.864 | true | none |
| 15.2 | (d, m) = (0, m), (1, 6), (2, 6), (2, 30); A = ℚ, ℝ, closed | N = 1, 1, 24, 120; #U(2, 6) = 1, 4, 8; discriminants 1, −3, −4, −8, −24, 8, 12, 24, largest 24 = N₂(6); 24 ≤ 144 | true | none |
| 15.3(a)–(c) | N = 10, n′ = 0; L > 3.2; D_N = 1 | 2^68.5 > 65536; Y + 2L ≤ L³/8 + 2L < 0.32·L³ iff 0.195·L² > 2; 2·5.5³ = 332.75 < 2^1681 | true; n′ ≥ 1 needed in (c) | none |
| 16.1 | ℚ(∛2); ℚ(ζ₇)⁺; ℚ(√2, √3); ℚ | orders 6 ≠ 3; 3 = 3; 4 = 4, regular V₄; 1 | (v) and (i) agree with each | none |
| 16.1, wrong model | Aut(K) acting on the right | every index 0 at ℚ(∛2), so Ind(a) for all a, against the base's §1.1(iii) | excluded by the Check | none |
| 16.2 | transitive groups of S₄, S₅; regular C₆, S₃, Q₈, D₄, C₂³, C₉, C₃²; p = 2 in (i) and (v) | ind 2, 2, 1, 2, 1; 4, 2, 2, 2, 1; 3, 3, 4, 4, 4, 6, 6; Ind(1) always and every quadratic field Galois; G_K = S₂ always and Ind(2) never | true | none |
| 17.1, degrees 0, 1 and Checks | Eq, Ram, Malle, Bdd, Tor at d = 1; Ram(2, 0); Bdd(2, ε < 0) | 1 ≤ C·m^ε for all m iff ε ≥ 0; 1 ≤ C·X^(1/a+ε) for all a iff ε ≥ 0; 1 ≤ C·X^(1+ε) iff ε ≥ −1; 2^(r+2) unbounded; 6086 quadratic fields to 10⁴ against 6079 | true; C ≥ 0 is forced by a count being nonnegative, so monotonicity in ε holds | none |
| 17.2 | G = C₃ ≤ S₃, n′ = 2; S₃, n′ = 1; n = 0, 1 | exponent 1/2 + 1/2 = 1; 1 + 1 = 2; no G ≠ ⊥ exists | true given 𝒮 and the second part's §13.4 | none |
| 17.2 Checks | regular S₃, order 8, C₉, C₃², C₇; A₄ | 3/8 − 1/3 = 1/24; 1/8; 5/24 so n′ ≥ 5; 1/6, n′ ≥ 5; a₀ = 0.27843 so n′ ≥ 4 | true | none |
| 17.3 | d = 0, 1, 3; both directions | (b) empty and (a) true; ℚ contributes 1 ≤ X^(1/a+ε); ind(G) ≥ a gives a(G) ≤ 1/a; C = 1 + Σ c₂ independent of a | true | N03 for the Klüners Check |
| 18.1 | m = 1, 2, 3, 6, 30, 210, 2310; X = 10, 10⁴; n′ ≤ 3, m < 20000 | 1, 4, 2, 8, 16, 32, 64; 6 and 6086 quadratic fields; inequality without failure | true for closed A | N02 |
| 18.2 | D = 23 | ℚ(√−23) and three copies of the field of x³ − x − 1 | true | none |
| 18.3 | D′ = −23, −3299, −4027, −3, 5; −108, 49 | 3; 12 (h₃ = 9) with bounds 1396 and 249.6; 12; 0; 0; not fundamental | true | none |
| 18.3, square discriminant | conductors 7, 9, 13; ℚ(ζ₁₁)⁺; ℚ(√2), ℚ(ζ₅); ℚ(√2, √3) | 49, 81, 169; 11⁴; 8 and 125 not squares; 2304 = 48² | true; odd degree needed | none |
| 18.4 | n = 6, 7, 8; two-generator exponent | (n+2)/4 = 2, 2.25, 2.5; (log₂ n)²/4 = 1.67, 1.97, 2.25; 1.564·(log 6)² = 5.02; 4d² + 8 > 4d² − 4 | true | none |
| 18.5 | a = 1, 2, ≥ 3 | Bdd(3, 0); cyclic cubics O(X^(1/2)); only ℚ | true | none |
| 18.6 | ℚ(√−5); discriminants −15, −84, −420, −5460 | 2 ≤ 320 and 2 ≤ 26.8; 2, 4, 8, 16 with t = 2, 3, 4, 5, each fundamental | true | none |
| worked examples | ℚ(√2) | h(3 + 2√2) = 0.881 ≤ 1.520; conjugate 0.17 ≤ e⁻¹; Σ abs(σ√2)² = 4 | true | none |

## Verified sound

- Declarations read: 32 of 32, against the README and their elaborated types; the eleven definitions of 𝒮 compared mechanically with the base's file (identical), the six counted objects with the second part's file (identical).
- Targets read: 16 of 16 (14.1–18.6), with every route, Check, example and worked example, and the Conventions, scope and contract sections; the README and the Lean file read whole.
- Locators verified: 22 of 22. serre1981: Proposition 2 (p. 127), its corollary (p. 128), Proposition 4 (p. 128), inequality (5) and Proposition 5 (p. 129), Proposition 6 and the example ℚ(p^(1/p^m)) (p. 130), pages from the running heads. kluners2005: opening paragraph, Definitions 1.1 and 1.2, Conjecture 1.3, p. 1 of the arXiv version. LSABC26: the ten propositions of namespace Statements (in `malle_upper_bound` C is chosen after a, as 17.1 says), `NumberField.IsUnramifiedOutside.log_rootDiscr_le`, `NumberField.IsUnramifiedOutside.natAbs_discr_le`, `NumberField.differentExponent_le_ramificationIdx_mul`, and `LogTangent.hasBoundedHeightRelation_or_hasShortFamily`.
- Checks tested: every Check of the sixteen targets; none false, none vacuous, none a restatement.
- Library names: every backticked library name resolves at the pins. Opened and compared with the formulas used: `rankOfDiscrBdd`, `boundOfDiscBdd`, `rootDiscr`, `coeffBoundOfDiscrBdd`, `hermiteCountBound`, `hermiteCountBound_mono`, `ncard_setOf_finiteDimensional_abs_discr_le_le`, `Nat.tower`, `Nat.lcmUpto` with its factorization, the wild bound for the different, `rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, the divisibility through `ramifiedSupport`, `rootDiscr_le_of_extension`, `classNumber_le_bound`, `not_isSquare_discr`, `AlgEquiv.mulActionAlgHom`, `isPretransitiveAlgHom`, `faithfulSMul_of_normalClosure_eq_top`, `Int.isFundamentalDiscr_iff_squarefree`, the three Stirling lemmas, `pi_gt_three`, `pi_lt_d2`.
- Sibling citations checked: 35 on needs lines (table) and those of the Checks and worked examples listed under it.
- Duplication: the pinned Tau Ceti has no bound for a root discriminant under restricted ramification, no size statement for `hermiteCountBound`, no Malle index or count, and no Galois group on embeddings; the one predicate another roadmap's file already has is C01.
- Policy: no process words, pull-request numbers, machine paths, `lemma`, `set_option`, `#eval` or sorry'd data in the README or the Lean file.

## Not verifiable

- The Check of 15.1 at every N = ⌊2^(k/10)⌋, 140 ≤ k ≤ 4000: I computed every thirteenth k and every N ≤ 20000.
- "A computation over all subgroups of S₃, S₄ and S₅ generated by two elements" (Check of 16.2): I checked the transitive groups by hand.
- The published version of kluners2005 (Comptes Rendus Mathématique 340): the README cites the arXiv version, which I read.
- The sources behind the suppliers' statements (Bordellès, Schmidt, Lemke Oliver and Thorne, Bhargava): I read the suppliers' sections, not their sources.
- No Lean was run in this pass.
- Ownership against open pull requests was checked for the 60 whose files were available, by object (the Galois group on embeddings, the Malle index and count, the Hermite count, root-discriminant bounds); the other open pull requests were searched by name and statement only.

## Source issues

- none

## For the human reviewers

- **Scope.** 𝒮, A(d, n) and the ten statements compared are carried only by LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c), whose README says it rewrites the release at math.mit.edu/~drew/alpoge-anon-claude; decision 1 names another repository.
- **Scope.** 14.1 in its floored form, 15.1–15.3 and 17.3 are derived in this roadmap and stated by no refereed source; no cited author or repository owner matches the pull request's author.
- **Licence.** LSABC26's README states Apache License 2.0, copyright Anthropic PBC; `sources.toml` records the source as an author's page. The eleven definitions of 𝒮 in `Suggested.lean` are those of the base roadmap's file on main.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a27649fa725fa38e96b81c1e986753340cba70d8", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
