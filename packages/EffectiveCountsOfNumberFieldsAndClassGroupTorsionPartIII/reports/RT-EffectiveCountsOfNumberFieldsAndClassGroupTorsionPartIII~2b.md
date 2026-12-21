<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40763#issuecomment-7905237691 -->
Red team round 2 pass b (claude) of a27649f

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan, printed pp. 127–130) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. 𝒮, A(d, n) and the statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository that says it rewrites the release maintainers' decision 1 names; that release was not opened. The size of H(N) and the equivalence 17.3 have no source. Decision 1 not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 31 passages compared with 3 sources (serre1981: Proposition 2, its corollary, Propositions 4, 4′, 5, 6, the inequality (5), the example of §1.4; kluners2005: the opening paragraph of §1, Definitions 1.1 and 1.2, Conjecture 1.3; LSABC26: the ten statements of namespace Statements with the docstrings of the two Malle statements, and four declarations of Bounds.lean; six further passages of README prose and Lean docstrings), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean (torsion, bounded discriminant, Malle, given discriminant, unramified outside m, each followed by its explicit form): independent, Layers 14–16 have no counterpart there, 17.1 runs Ram, Eq, Bdd, Malle, Tor and Layer 18 runs by degree and kind of count.

**Research link:** Layers 16–17 identify the family's index-condition count with the upper clause of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 uses the Davenport–Heilbronn and Bhargava counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: 𝒮, the constants A(d, n) and the statements compared rest only on an unrefereed Lean repository; the size of the Hermite count has no source. Round 2. Every remark of round 1 that was applied is repaired at this head, and no repair introduced an error; the one disputed format note is settled and not re-raised. I then ran the whole pass again: all 634 lines of `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md` and all 377 of `Suggested.lean` read, every numerical Check and route inequality recomputed, every supplier section re-opened at main or at the second part's open head, every library name resolved at the pins, the Serre and Klüners locators read in the texts and the cited LSABC26 declarations read at the cited commit. Nothing stated is false, unowned or cited from a place that does not state it. Accepted; one small correction and two format notes, none blocking.

Source independence: 31 passages compared with 3 sources (serre1981: Proposition 2, its corollary, Propositions 4, 4′, 5, 6, the inequality (5), the example of §1.4; kluners2005: the opening paragraph of §1, Definitions 1.1 and 1.2, Conjecture 1.3; LSABC26: the ten statements of namespace Statements with the docstrings of the two Malle statements, and four declarations of Bounds.lean; six further passages of README prose and Lean docstrings), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locator blocks; contents compared with LSABC26's Statements.lean (torsion, bounded discriminant, Malle, given discriminant, unramified outside m, each followed by its explicit form): independent, Layers 14–16 have no counterpart there, 17.1 runs Ram, Eq, Bdd, Malle, Tor and Layer 18 runs by degree and kind of count.

Research link: Layers 16–17 identify the family's index-condition count with the upper clause of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 uses the Davenport–Heilbronn and Bhargava counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan, printed pp. 127–130) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. 𝒮, A(d, n) and the statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository that says it rewrites the release maintainers' decision 1 names; that release was not opened. The size of H(N) and the equivalence 17.3 have no source. Decision 1 not applied.

## Round 1 remarks at this head

- **Pass b F01 and pass a C01 (the citation of the second part's §13.4 without its sign): repaired.** The needs line of 17.2 (line 338) now reads "EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4", and so does the 17.2 sentence of Layer 17's Dependencies (line 383). The section check now reads the citation against the second part's open head (output below). At that head `### 13.4 (d) Malle's upper bound with an explicit constant` states, given 𝒮, for a, n ≥ 1 and real X ≥ 1, the bound A(d, n)·X^(1/a+1/n) for the embedded fields of degree at most d with abs(disc K) ≤ X that satisfy Ind(a): what 17.2 uses at d = n, a = ind(G) ≥ 1. No other citation in the README lacks its sign.
- **Pass a C02 (the Lean statement of 16.2 held by unfolding): repaired.** `satisfiesIndexCondition_iff_le_malleIndex` (Suggested.lean, line 305) now states, for `2 ≤ Module.finrank ℚ K`, `SatisfiesIndexCondition K a ↔ a ≤ malleIndex (galoisGroupOnEmbeddings K)`. It needs G_K ≠ 1, hence 16.1(i). The README's "Lean:" line of 16.2 (line 265), the Formal statements convention (line 37) and the module docstring name the new statement. The new hypothesis is needed and present: at K = ℚ the left side holds for every a while `malleIndex ⊥ = sInf ∅ = 0`, so a = 1 would fail. No new error: on a quadratic field both sides hold exactly for a ≤ 1, on the cyclic cubic field of discriminant 49 for a ≤ 2, on ℚ(∛2) for a ≤ 1.
- **Pass a C03 and pass b C02 (`1 ≤ d` not needed): repaired.** Both theorems (lines 273 and 353) take `d : ℕ` with no hypothesis. The README's 15.2 reads "For a natural d and a natural m ≥ 1 … and N_0(m) = 1" with the case d = 0 opening its route; 17.3 reads "For every natural d"; 18.6 "For every natural d and every l ≥ 1". No new error: at d = 0, `discrBoundUnramifiedOutside 0 m = rad^(0−1 = 0)·∏ p^(0·…) = 1`, U(0, m) = ∅, and the three clauses read finite, 0 ≤ H(1) = 81 and 0 ≤ 2^54; in 17.3 both sides hold (C = 0; no m with 2 ≤ m ≤ 0). The Check of 15.2 now says "d = 1, or m = 1 and d ≥ 1", which is what the base's §1.2(ii) gives.
- **Pass a N01 ("the tree" undefined): repaired.** Summary: "the tree (the other roadmaps of Tau Ceti)"; Conventions, Comparisons: "The tree means the other roadmaps of Tau Ceti's roadmap repository."
- **Pass a N02 (range of l in Tor): repaired.** 17.1 opens "For naturals d and l ≥ 1 and a real ε", matching h_m of ArithmeticStatisticsPartIV §3.1 and "every l ≥ 1 in (e′)" of the second part's §13.6.
- **Pass b C01 (the non-square quadratic discriminant is in the library): repaired.** The route of 18.3 (line 440) cites `TauCeti.Multiquadratic.not_isSquare_discr`, which at the pin is `(hK : Module.finrank ℚ K = 2) : ¬ IsSquare (NumberField.discr K)` in TauCeti/NumberTheory/Multiquadratic/Quadratic/Discriminant.lean; it is on the needs line of 18.3, in the Dependencies sentence, under "From Tau Ceti" and in the scope list.
- **Pass b C03 (the manifest and the files cited): repaired.** `sources.toml` names the three files in `locator` and `version_note`, and the reference [LSABC26] lists src/New/Vojta/TangentVectors/Main.lean among the files cited.
- **Pass b N01 (the second part's compared sections on five needs lines): disputed by the repair, and settled.** The reason holds: each of those sections is a bound written out in full and compared, no route uses it, and the supplier contracts name each with its use. Not re-raised.

## Findings

None (no P1, no P2).

## C01 — Three steps on lcm(1, …, n) are proved by hand in the routes of 14.2 and 15.2, and the pinned libraries have each of them

An implementer would reprove what is one citation. In the route of 14.2(c), line 95, "every k ≤ n divides n! (Mathlib `Nat.dvd_factorial`), so lcm(1, …, n) divides n!" is Mathlib's `Nat.lcmUpto_dvd_factorial` (`lcmUpto n ∣ n !`), and the multiplicity ⌊log_p n⌋ of p in lcm(1, …, n), against which the route sets Legendre's formula, is `Nat.factorization_lcmUpto` (`(lcmUpto n).factorization p = p.log n` for p prime); both stand in Mathlib/NumberTheory/Chebyshev.lean at the pin, beside the `Nat.lcmUpto` the README already cites. In the route of 15.2, line 159, "∏_(p|m) p^(⌊log_p d⌋) divides lcm(1, …, d)" follows from Tau Ceti's `Nat.Prime.pow_dvd_lcmUpto_iff` (`p ^ k ∣ Nat.lcmUpto n ↔ p ^ k ≤ n` for k ≠ 0; TauCeti/NumberTheory/LcmUpto.lean).

The change: cite the three declarations in those two steps, on the needs lines of 14.2 and 15.2 and in the two library lists of the supplier contracts; the reasoning can stay as the reason.

## N01 — Four Checks use a later section that the needs line does not list and that is not marked as used by the Check only

The Check of 15.2 uses 15.3(a) and (b) (line 170), that of 17.1 uses 18.1 (line 316), that of 17.3 uses 18.5 (line 373) and that of 18.2 uses 18.3 (line 429). Two of the later sections need the earlier one (18.1 needs 17.1, 18.5 needs 17.3), so they cannot be listed; a clause "used by this Check only" at each would tell a reader that no route depends on them.

## N02 — At d = 0 the displayed bound of 15.2 reads log₂ of 0

Since the repair lets d = 0, the display "log₂ #U(d, m) ≤ …" (line 153) is at d = 0 the logarithm of 0, true only by the convention log 0 = 0. The Lean form, #U(d, m) ≤ 2^(…), has no such reading; the display could take that form, or say "for d ≥ 1".

## Supplier citations of the needs lines

Every supplier was opened again in this round: on main, except EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII, read at the head of the open pull request that adds it (96e24ea), which stands before this roadmap in the merge order.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | (i): for m ≥ 1, unramified outside m exactly when every prime dividing disc K divides m |
| 15.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | U(d, m); (ii): U(0, m) empty, U(1, m) = {ℚ}, U(d, 1) = {ℚ} for d ≥ 1. The base states U for algebraically closed A; 15.2 says it takes every A of characteristic 0 |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes, main | yes | A(d, n), A(d, 0) = 65536 in (iii); 𝒮 for the quoted paragraph |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | ind(K, γ); (i) index 0 exactly for the identity; the route of (iii) |
| 16.1 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | embedded fields in a field A of characteristic 0 |
| 16.1 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | the Galois-group restriction: image of Gal(ℚ̄/ℚ) on the n embeddings conjugate to Γ; the permutation Galois group of a minimal polynomial |
| 16.1 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | Z(k, G; x) counts extensions inside a fixed algebraic closure, "not isomorphism classes" |
| 16.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | Ind(a) |
| 16.2 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | ind(g) = #support − #cycles, ind(G), a(G) |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes, main | yes | Ind(1) for every field, (iii) of 1.1; (i) of 1.2; 𝒮 for the quoted remark |
| 17.1 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | embedded fields |
| 17.1 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h_m(K) = #{c : c^m = 1} |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes, main | yes | Ind, A(d, n), 𝒮 |
| 17.2 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | Z(ℚ, G; x); the upper clause: for every ε > 0 a c₂(ε) with Z ≤ c₂(ε)·x^(a(G)+ε) |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 | yes, open head | yes | a, n ≥ 1, X ≥ 1 real; used at d = n, a = ind(G) ≥ 1 |
| 17.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | Ind(a) |
| 17.3 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | embedded fields |
| 17.3 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | the upper clause of MalleWeak |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes, main | yes | (iii) of 1.1 for a ≥ 2; (i) of 1.2 |
| 18.1 | ArithmeticStatisticsPartV §3.3 | yes, main | yes | "Count of quadratic fields": quadratic fields ↔ fundamental discriminants ≠ 1, one subfield each |
| 18.2 | AnalyticNumberTheoryPartII §5.7 | yes, main | yes | at F = ℚ: classes of degree ≤ 3 with discriminant norm n at most C(1, ε)·n^(1/2+ε); subfields within a factor 3 |
| 18.2 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | n/#Aut embedded representatives |
| 18.3 | ArithmeticStatisticsPartV §3.3 | yes, main | yes | cubic fields with resolvent K₂ and Disc(K₃) = Disc(K₂) form (h₃(K₂) − 1)/2 classes |
| 18.3 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | three embedded copies of a non-Galois cubic class |
| 18.3 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h₃ |
| 18.3 | ExplicitNumberFields §5.3 | yes, main | yes | `classNumber_le_bordelles`: h_K ≤ (2^(n−1)/(n−1)!)·√d_K·(log d_K)^(n−1) for every n ≥ 1 |
| 18.3 | ImaginaryQuadraticClassNumber §2.3 | yes, main | yes | h(D) ≤ √abs(D)·(1 + log abs(D))/π for negative fundamental D ≠ −3, −4 |
| 18.4 | ArithmeticStatisticsPartV §§3.28 and 3.35 | yes, main | yes | Schmidt: O_n(X^((n+2)/4)) classes, n ≥ 2; c_n·X for n ∈ {2, 3, 4, 5} |
| 18.4 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | at most n embedded representatives |
| 18.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | (iii) |
| 18.5 | ArithmeticStatisticsPartV §3.29 | yes, main | yes | cyclic fields of prime degree p: O_p(X^(1/(p−1))), a count of fields |
| 18.5 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | a Galois class has one embedded copy |
| 18.6 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h_l |
| 18.6 | ExplicitNumberFields §5.3 | yes, main | yes | as in 18.3 |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | B(d, l, n) = A(d·l + 1, n) |

Sections used in Checks, comparisons and worked examples only, each opened and found to state what is quoted: the second part's §§8.3, 9.1, 10.1, 12.2 (third count, for ε ≥ 0, with the same C), 12.3 and 13.1–13.6 at its open head; ExplicitNumberFields §0.7 (the Galois bound with the single term log [E:K]); ArithmeticStatisticsPartV §3.9 (abelian discriminant series), §3.26 (thin two group torsion: O(X^(1/2+ε)) without a transposition), §3.28 (Lemke Oliver and Thorne: 1.564·(log n)² for n ≥ 6), §3.29 (three-eighths bound for order above 4; A₄ with a ≈ 0.2784) and its block "Arithmetic lattice and torsion inputs" (the small-split-prime bound with θ < 1/(4ℓ(N−1)), the two-torsion power saving 1/2 − 1/(2n), the cubic two-torsion bound); EffectiveBoundsPartII §5.6 (exponent Q·(log n)³, Q ≥ 3, n > Q). The headings of EffectiveBoundsPartII §0.3, NumberFieldEnumeration §1.3, FaltingsFinitenessAndIsogenyTheorems §R28.1.4 and ArithmeticGaloisDuality §R02.3.1 exist on main.

## Dependency and section checks

Dependency check, verbatim: `depcheck: 58 roadmaps, 205 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.

Section check, verbatim:

- `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (#7644 at 96e24ea)`
- `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`

Overlaps with open pull requests: none listed (no other pull request changes this roadmap, drops an id it cites, or adds the same id to a supplier). The package adds no unit to another roadmap: its three planned supplier statements are sections 14.1, 15.1 and 16.1 of this roadmap, each with the sentence saying where it belongs, and there is no gap wording in the README.

## The declarations of Suggested.lean

The file has no `variable` and no `include`; every binder is in the declaration's own signature. It opens `NumberField`, `IsDedekindDomain` and `MvPolynomial`, inside `noncomputable section`. I ran no Lean (this pass is read-only) and compared the elaborated type of each of the 32 declarations, as supplied with the package, with the README: no binder is lost, and every exponent that must be real is real (`1 / ↑(malleIndex G) + 1 / ↑n'`, `(1 / 2 : ℝ)`, `2 ^ (2 * (↑d * Real.logb 2 (…) + 3) ^ 3)`).

| declaration | kind and context | README | values computed |
|---|---|---|---|
| `placeOrd`, `placeStep`, `placeAbs`, `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight`, `logTangentNorm`, `IsShortAt`, `HasShortFamily`, `ShortTangentStatement` | defs with bodies; `[Field F] [NumberField F]`, `[Fintype ι]` where sums occur; `open Classical in` on `logTangentNorm` | Conventions (base §§2.1–2.6, 3.1) | compared mechanically, whitespace aside, with the base's file on main and the second part's file at its open head: the eleven bodies are identical in all three |
| `embeddedFields`, `fieldsUnramifiedOutside`, `embeddedDiscr`, `embeddingIndex`, `SatisfiesIndexCondition`, `fieldCountConstant` | defs with bodies; `[Field A] [CharZero A]` | base §§1.1, 1.2 | absent from the base's file, identical to the second part's six; `Nat.tower 4 1 = 2^2^2^2^1 = 65536`; `fieldsUnramifiedOutside A d 0` is every field of degree ≤ d, excluded by `1 ≤ m` |
| `permIndex`, `malleIndex` | defs, `{α : Type*}` | ArithmeticStatisticsPartV §3.9 | 3-cycle on 3 points: 3 − 1 = 2; transposition on n points: n − (n − 1) = 1; `malleIndex ⊥ = sInf ∅ = 0`, excluded by `G ≠ ⊥` or by degree ≥ 2 wherever used |
| `log_rootDiscr_le_add_mul_sum_log_absNorm_add_sum_log` | theorem; number fields K, L, `[Algebra K L]`, `S : Finset` | 14.1 | S = ∅: empty product 1, no prime factor, reads rd(L) ≤ rd(K); n = 1: coefficient 0 and `Nat.log p 1 = 0`; two primes of S above one p: `primeFactors` counts p once; ℚ(ζ₈)/ℚ(i): log 4 ≤ 2.25·log 2 |
| `mul_logb_pow_three_le_logb_hermiteCountBound_and_le` | theorem; `N : ℕ`, `1 ≤ N` | 15.1(iii) | N = 1: 0 ≤ 6.340 ≤ 54; N = 2: 0.32 ≤ 6.340 ≤ 128 |
| `discrBoundUnramifiedOutside` | def ℕ → ℕ → ℕ | N_d(m) | (2, 6) ↦ 6·2² = 24; (2, 30) ↦ 120; (0, m) ↦ 1; (1, m) ↦ 1 |
| `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound` | theorem; `[Field A] [CharZero A]`, `d m : ℕ`, `1 ≤ m` | 15.2 | d = 2, m = 6: 8 ≤ H(24) = 2^146.14 and 8 ≤ 2^(2·(2·log₂ 12 + 3)³); d = 0: 0 ≤ 81 and 0 ≤ 2^54; `Nat.lcmUpto 0 = 1` |
| `galoisGroupOnEmbeddings`, `HasGaloisGroup` | defs; `[Field A] [CharZero A]`; the action is the instance `AlgEquiv.mulActionAlgHom` (postcomposition, read at the pin) | 16.1 | orders 6, 3, 4, 1 at ℚ(∛2), ℚ(ζ₇+ζ₇⁻¹), ℚ(√2, √3), ℚ; `HasGaloisGroup` forces #Hom(K, A) = n |
| `satisfiesIndexCondition_iff_le_malleIndex` | theorem; `[IsAlgClosed A]`, `2 ≤ finrank` | 16.2 | quadratic: both sides exactly for a ≤ 1; cyclic cubic: a ≤ 2; ℚ(∛2): a ≤ 1; without `IsAlgClosed`, at A = K = ℚ(∛2): index of the identity 3 − 1 = 2, left true at a = 1, right 1 ≤ 0 false |
| `malleCount`, `MalleWeakUpper`, `MalleCountBound` | defs; `[Field A] [CharZero A]` | 17.1, 17.2 | C before a and X in `MalleCountBound`; c after ε and before x in `MalleWeakUpper`; the counted sets are finite for real x (bounded discriminant), so `ncard` is not a junk value |
| `malleCount_le_fieldCountConstant_mul_rpow` | theorem; 𝒮, `[IsAlgClosed A]`, G transitive, `G ≠ ⊥`, `1 ≤ n'`, `1 ≤ x` | 17.2 | n ≤ 1 admits no `G ≠ ⊥`; C₃ ≤ S₃, n′ = 2: exponent 1/2 + 1/2; S₃, n′ = 1: exponent 2 |
| `forall_malleCountBound_iff_forall_malleWeakUpper` | theorem; `[IsAlgClosed A]`, `d : ℕ` | 17.3 | d = 0, 1: both sides hold; both directions rechecked as typed (a field of degree m with Ind(a) has `HasGaloisGroup K G′` for a transitive G′ ≠ ⊥ with `malleIndex G′ ≥ a`; summing over all such G′ overcounts, which an upper bound allows) |
| `ncard_cubic_embeddedDiscr_eq_discr` | theorem; `[IsAlgClosed A]`, F with `finrank ℚ F = 2` | 18.3 | disc −23: 3·(3 − 1)/2 = 3 < 3·√23·log 23 = 45.1; −3299: 12 < 1395.95; −3: 0 < 5.71; 229: 3; the division is exact in ℕ since h₃ is a power of 3 |

## The adversarial pass: README targets

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 14.1 over ℚ | ℚ(√2), ℚ(2^(1/4)), ℚ(3^(1/3)), ℚ(ζ₇), ℚ(√5), ℚ(√6) | 8 = 2·2²; 2¹¹ = 2³·2⁸; 3⁵ = 3²·3³; 7⁵ = 7⁵·7⁰; 5 = 5·5⁰; 24 = 6·2²·3⁰ | equalities, as claimed | none |
| 14.1 route | tame and wild sums | Σ_(P\|v) (e_P − 1)f_P = n − Σ f_P ≤ n − 1; wild: ⌊log_p n⌋·log p·Σ_(v\|p) e_v f_v·Σ_(P\|v) e_P f_P ≤ ⌊log_p n⌋·log p·[K:ℚ]·n | holds | none |
| 14.1 Checks | floor at ℚ(ζ₇); S = ∅ at ℚ(√−5, i)/ℚ(√−5); ℚ(ζ₈)/ℚ(i) | 6·(log 6/log 7)·log 7 = log 6⁶; 400^(1/4) = √20; log 2·(1 + 1/4 + 1) against log 2·(1 + 1/2 + 1) | as claimed | none |
| 14.2(a), (b) | termwise | (n−1)/(n[K:ℚ]) ≤ 1/[K:ℚ]; Σ_(v∈S, v\|p) log N(v) ≤ [K:ℚ]·log p gives (1 − 1/n)·log p; ⌊log_p n⌋·log p ≤ log n | hold; (b) is serre1981 Proposition 4′ divided by [E:ℚ] | none |
| 14.2(c) | n = 0…5; 1092, 1093; 403 | lcm = n! for n ≤ 3, 12 < 24, 60 < 120; log n! − 6n = −0.20646 and 0.79022, negative for all 1 ≤ n ≤ 1092, positive for 1093 ≤ n < 5000, least −399.51 at 403; Stirling sides −0.12547 and 0.79015 | as claimed | none |
| 14.2(d) and Checks | n = 2, m = 6; ℚ(ζ₇); splitting field of x³ − 2 | 96 ≤ 36·e²⁴; 9.730 against 20.480; log abs(disc) = 10.463, 14.1 gives 23.868, the Galois bound 19.709 | as claimed | none |
| 15.1(i), (ii) | every N ≤ 20000 and N = ⌊2^(k/10)⌋, 140 ≤ k ≤ 4000 | 0.8L − 1 < D_N ≤ L + 1 and both sides of (ii) at each N; no violation | hold | none |
| 15.1(iii) | N = 1, 2, 10, 24, 120, 10⁶, 2¹⁰⁰, 2⁴⁰⁰ and the same range | log₂ H = 6.340, 6.340, 68.540, 146.143, 436.970, 8535.86, 876544.6, 5.528·10⁷ with D = 1, 1, 3, 4, 6, 17, 81, 324; least margins 6.020 below (N = 2) and 47.660 above (N = 1) | holds; README values agree | none |
| 15.1 route algebra | L ≥ 1 | (L/2)(0.64L² + 0.64L − 0.09) − 0.32L³ = 0.32L² − 0.045L ≥ 0; (L+2)((L+1)(1.5L+3)+3) + L = 1.5L³ + 7.5L² + 16L + 12 ≤ 2L³ + 18L² + 54L + 54; (3π/4)^0.9 < 2.168 < 9/4 and 3π/4 < 2^1.25 for π < 3.15 | holds | none |
| 15.1 constants | κ | log 2/log(3π/4) = 0.80876; log(9/4)/log(3π/4) = 0.94619; κ²/2 = 0.3270; κ²(1/2 + κ) = 0.8561; ratios 0.8765 and 0.8638 | as claimed | none |
| 15.2 | U(2, 6); U(2, 30); A = ℝ, ℚ; d = 0, 1; m = 1 | 8 fields with largest abs(disc) 24 = N₂(6); 16 fields, N₂(30) = 120; 4 and 1 fields; N = 1 with ∅ and {ℚ} | holds | none |
| 15.3(a)–(c) | L > 3.3; D_N = 1; n′ = 0 | Y + 2L ≤ L³/8 + 2L < 0.32L³ iff L² > 10.26; 2·5.5³ = 333 < 2^1681; H(10) = 2^68.54 > 65536 | hold; n′ ≥ 1 needed in (c), as the Check says | none |
| 16.1(i)–(vi) | ℚ(∛2), ℚ(ζ₇+ζ₇⁻¹), ℚ(√2, √3), ℚ; the wrong model Aut(K) acting on the right | orders 6 ≠ 3, 3 = 3, 4 = 4, 1 = 1; the wrong model is trivial at ℚ(∛2), index 0 everywhere, Ind(a) for all a, against the base's (iii) | (v) separates Galois from non-Galois; the Check excludes the wrong model | none |
| 16.2(i)–(v) | transitive groups of degree 3, 4, 5; regular C₆, S₃, groups of order 8, C₉, C₃² | ind: 1 (S₃), 2 (C₃); 2, 2, 1, 2, 1 (C₄, V₄, D₄, A₄, S₄); 4, 2, 2, 2, 1 (C₅, D₅, F₂₀, A₅, S₅); 6 − 3, 6 − 3, 8 − 4, 9 − 3, 9 − 3 | agree with (i)–(v); p = 2 in (i) and (v): Ind(1) always, Ind(2) never, G_K = S₂ | none |
| 17.1 API and Checks | d = 0, 1, 2; ε < 0; l = 1 | d = 1: Ram and Malle exactly for ε ≥ 0 (1 ≤ C·X^(1/a+ε) for all a forces ε ≥ 0), Bdd for ε ≥ −1; Ram(2, 0) false (2^(r+2) unbounded); Eq, Bdd, Malle(2, 0) with C = 2 | as claimed; the quoted implication Ram ⟹ Malle for ε ≥ 0 is the third count of the second part's §12.2 | none |
| 17.2 and its Checks | regular S₃, order 8, C₉, C₃², C₇; A₄ | 3/8 − 1/3 = 1/24; 3/8 − 1/4 = 1/8; 3/8 − 1/6 = 5/24; β = 0.27824 from α = √3/2, a₀ = 0.278435, 1/4 ≤ a₀ < 1/3 | thresholds 24, 8, 5, 5, 4 as claimed | none |
| 17.3 | d = 0, 1, 3; C₃ ≀ C₂ ≤ S₆ | both sides hold at d ≤ 1; ind = 2 (a 3-cycle), and kluners2005 gives c·x^(1/2) off ℚ(ζ₃) and c·x^(1/2)·log x over it | both directions hold; the Check agrees with the source | none |
| 18.1 | m = 1, 2, 3, 6, 30, 210, 2310; X = 10, 10², 10³, 10⁴; m < 20000, n′ ≤ 3 | 1, 4, 2, 8, 16, 32, 64; 6, 61, 607, 6086 quadratic fields; 2^(r+2) ≤ 2^(2^(n′)+2)·m^(1/n′) at every m | as claimed | none |
| 18.2 | D = 23 | ℚ(√−23) and three cubic copies; 23 ≡ 3 mod 4 is not fundamental | four | none |
| 18.3 | D′ = −23, −3299, −4027, −3, 5, 229; −108, 49 | 3; 12 with bounds 1395.95 and 249.60; 12; 0; 0; 3; the last two not fundamental | as claimed | none |
| 18.3, square discriminant | conductors 7, 9, 13; ℚ(ζ₁₁)⁺; ℚ(√2), ℚ(ζ₅); ℚ(√2, √3) | 49, 81, 169; 11⁴ = 121²; 8 and 125 not squares; 8·12·24 = 2304 = 48² | odd degree needed, as the Check says | none |
| 18.4 Checks | n = 6, 7, 8 | (n+2)/4 = 2, 2.25, 2.5; 1.564·(log 6)² = 5.021; (log₂ n)²/4 = 1.671, 1.970, 2.25; 3·(log 4)³ = 7.993 | as claimed | none |
| 18.5 | a = 1, 2, ≥ 3 | Bdd(3, 0); cyclic cubics O(X^(1/2)), one embedded copy each; ℚ alone | holds | none |
| 18.6 | −15, −84, −420, −5460; ℚ(√−5) | t = 2, 3, 4, 5 give 2, 4, 8, 16, each discriminant fundamental (−21, −105, −1365 ≡ 3 mod 4); 2 ≤ 320 and 2 ≤ 26.79 | as claimed | none |
| worked example | ℚ(√2) | h(3 + 2√2) = 0.8814 ≤ 1.5199; conjugate 0.1716 ≤ e⁻¹; Σ abs(σ√2)² = 4 | as claimed | none |

## Headline theorems and padding

The Summary names four groups of headlines; the Lean file states seven theorems that cover them (14.1; 15.1(iii) and 15.2; 16.2, 17.2 and 17.3; 18.3). Each is statable at the pins and stated on the roadmap's own objects; none is absent and none is forced through a stand-in. By the one-tactic probe nothing is padding: the new form of 16.2 needs the transitivity of 16.1(i), 15.1 needs the estimates of its route, and no theorem restates a definition, mirrors a Check or computes a value. Every definition is used by a headline. No `set_option`, `lemma`, `#eval`, `#print`, `#check`, `example` or sorry'd data.

## Verified sound

- Declarations read: 32 of 32, each against its elaborated type and the README; 17 compared mechanically with the base's file on main and the second part's file at its open head.
- Targets read: 16 of 16 sections (14.1–18.6), with every route, Check, example and worked example, and the Conventions, scope and contract sections.
- Locators verified: 25. serre1981: Proposition 2 (p. 127), its corollary (p. 128), Proposition 4 (p. 128), the inequality (5) and Proposition 5 (p. 129), Proposition 6 and its example (p. 130), pages from the running heads. kluners2005: the opening paragraph, Definitions 1.1 and 1.2, Conjecture 1.3, all on p. 1 of the arXiv version. LSABC26, at the cited commit: the ten statements of namespace Statements, with a quantified before C in `malle_upper_bound`, as 17.1 says; in Bounds.lean `IsUnramifiedOutside`, `IsUnramifiedOutside.log_rootDiscr_le` (last term `6 * finrank K L`), `IsUnramifiedOutside.natAbs_discr_le` ((N·3^(6n))^n) and `differentExponent_le_ramificationIdx_mul` (with `Nat.log`, over ℚ).
- Checks tested: every Check carrying a number was recomputed (the tables above); the structural Checks were worked by hand. None is false or vacuous.
- Sibling citations checked: 35 on needs lines (table) and 18 further sections used in Checks and comparisons.
- Library names: all 75 Mathlib and Tau Ceti names of the README resolve at the pins with the namespaces written. Statements opened: `rankOfDiscrBdd`, `boundOfDiscBdd`, `coeffBoundOfDiscrBdd`, `hermiteCountBound`, `hermiteCountBound_mono`, `ncard_setOf_finiteDimensional_abs_discr_le_le`, `rank_le_rankOfDiscrBdd`, `Nat.tower`, `Nat.lcmUpto`, `Chebyshev.psi_eq_log_lcmUpto`, the three Stirling declarations, `Real.pi_lt_d2`, the wild bound for the different, the ramified-support divisibility and `mem_ramifiedSupport_iff_exists`, `rootDiscr_le_of_extension`, `classNumber_le_bound`, `abs_discr_gt_two`, `Int.isFundamentalDiscr_iff_squarefree`, `closure_prime_cycle_swap`, `discr_eq_det_embeddingsMatrixReindex_pow_two`, `mulActionAlgHom`, `isPretransitiveAlgHom`, `faithfulSMul_of_normalClosure_eq_top`, `restrictNormalHom_surjective_of_isAlgClosed`, `galEquivNormalClosure`, the two permutation-representation theorems, `Algebra.IsUnramifiedIn`, `TauCeti.Multiquadratic.not_isSquare_discr`.
- Duplication by object: the pinned Tau Ceti has no bound for a root discriminant under restricted ramification with a floored wild term, no size or monotonicity statement for the Hermite count in N, no image of automorphisms in the permutations of embeddings, no index of a permutation group, and no square-discriminant statement for number fields beyond the quadratic case; nothing in it or in Mathlib mentions Malle. On main and in the open roadmaps `NumberField.hermiteCountBound` is cited (EffectiveBoundsPartII, NumberFieldEnumeration) without a size statement; ExplicitNumberFields §0.7 owns Serre's Galois bound and mentions the bound for an arbitrary extension in a Check only. No declaration of `Suggested.lean` has the fully qualified name of one in another roadmap's file (three distinct namespaces).
- Policy: the pull request changes only the package folder; no process narrative, pull-request number or machine path in the README or the Lean file; every target has a locator or says that the statement is this roadmap's; no line reference into an extraction or a library file.

## Not verifiable

- LSABC26, src/New/Vojta/TangentVectors/Main.lean, named in the docstring of `ShortTangentStatement`: not opened in this pass (round 1 read it). In Bounds.lean, the term `truncatedCount S` of `log_rootDiscr_le` was not unfolded, so "1/[K:ℚ] in place of (n − 1)/(n·[K:ℚ])" in the locator of 14.1 was not checked against its definition.
- The release that LSABC26 says it rewrites was not opened.
- The published version of kluners2005 (Comptes Rendus Mathématique 340) was not opened; the README cites the arXiv version, which was read.
- "A computation over all subgroups of S₃, S₄ and S₅ generated by two elements" (Checks of 16.2) was not rerun as such; the transitive groups of degree at most 5 were checked by hand.
- No Lean was elaborated in this pass; the elaborated types read are those supplied with the package.

## Source issues

- none

## For the human reviewers

- **Scope.** 𝒮, A(d, n) and the ten statements compared are carried only by LSABC26 (GitHub lsernau/abc-lean, unrefereed), whose README says it rewrites the release at math.mit.edu/~drew/alpoge-anon-claude; decision 1 names another repository. Does it cover a rewriting?
- **Scope.** The floored form of 14.1, 15.1–15.3 and 17.3 are derived in this roadmap and stated by no refereed source; the pull request's author matches no author or owner of a cited source.
- **Licence.** LSABC26's README states "Copyright 2026 Anthropic PBC", Apache License 2.0 "except where noted"; the eleven short-tangent definitions of `Suggested.lean` repeat the base roadmap's file on main, which follows that repository.
- **Licence.** `sources.toml` classes LSABC26 as an author's page and certifies the repository's README file; the three files cited are read at the same commit.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a27649fa725fa38e96b81c1e986753340cba70d8", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
