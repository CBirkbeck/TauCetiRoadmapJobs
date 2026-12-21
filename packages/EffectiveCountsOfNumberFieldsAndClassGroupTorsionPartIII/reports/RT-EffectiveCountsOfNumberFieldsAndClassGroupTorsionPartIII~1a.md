<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40763#issuecomment-7903797383 -->
Red team round 1 pass a (claude) of 4757421

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. 𝒮, the constants A(d, n) and the ten statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository whose README says it rewrites the release that maintainers' decision 1 names; the release was not opened, and the size of H(N) has no source. Decision 1 not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 27 passages compared with 3 sources (serre1981: Propositions 2, 4, 4′, 5, 6, the corollary of Proposition 2, the inequality (5), the example of §1.4; kluners2005: the opening paragraph of §1, Definitions 1.1 and 1.2, Conjecture 1.3; LSABC26: the ten docstrings of namespace Statements on number fields and the statements of three declarations of Bounds.lean; six further passages of the README and of the Lean docstrings), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locators; contents compared with LSABC26's Statements.lean (torsion, bounded discriminant, Malle, given discriminant, unramified outside m, each followed by its explicit form): independent, the layers are by subject and Layer 18 runs in another order.

**Research link:** Layers 16–17 identify the family's index-condition count with the upper half of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 draws on the field counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: 𝒮, the constants A(d, n) and the statements compared rest on an unrefereed Lean repository, and the size of the Hermite count on no source. No finding: I read every line of `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md` and `Suggested.lean`, recomputed every numerical Check and every inequality of the routes, opened every cited supplier section and every cited library declaration, and verified every source locator; nothing stated is false, unowned or cited from a place that does not state it. There are three small corrections and two format notes, none blocking. The first small correction re-raises a settled note whose reason no longer holds: the second part is now an open pull request of the roadmap repository, so the citation of its §13.4 can carry its sign.

Source independence: 27 passages compared with 3 sources (serre1981: Propositions 2, 4, 4′, 5, 6, the corollary of Proposition 2, the inequality (5), the example of §1.4; kluners2005: the opening paragraph of §1, Definitions 1.1 and 1.2, Conjecture 1.3; LSABC26: the ten docstrings of namespace Statements on number fields and the statements of three declarations of Bounds.lean; six further passages of the README and of the Lean docstrings), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 15 of 22 locators; contents compared with LSABC26's Statements.lean (torsion, bounded discriminant, Malle, given discriminant, unramified outside m, each followed by its explicit form): independent, the layers are by subject and Layer 18 runs in another order.

Research link: Layers 16–17 identify the family's index-condition count with the upper half of Malle's weak conjecture (Malle, as stated by Klüners 2005) and bound it given 𝒮; Layer 14 sharpens Serre's discriminant estimates (Serre 1981, §1); Layer 18 draws on the field counts of ArithmeticStatisticsPartV. Rests on the README, serre1981 and kluners2005 as read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. Serre (Publ. Math. IHÉS 54, 1981, read in the Numdam scan) carries 14.1 without the floor; Klüners (arXiv math/0411486v1 read; Comptes Rendus Math. 340, 2005, not opened) carries Malle's invariants. 𝒮, the constants A(d, n) and the ten statements compared are carried only by LSABC26, an unrefereed GitHub Lean repository whose README says it rewrites the release that maintainers' decision 1 names; the release was not opened, and the size of H(N) has no source. Decision 1 not applied.

## Findings

None (no P1, no P2).

## C01 — The citation of the second part's §13.4 on the needs line of 17.2 and in the Dependencies of Layer 17 is written without its sign, and the reason given for that no longer holds

Re-raised: N01

Lines 338 and 383 write `EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII 13.4`, every other citation of that roadmap in the README has `§`. In this form the section check does not read the citation at all, so the one edge by which 17.2 turns 𝒮 into a count is not seen by the tool that orders the sections. The last repair kept the bare form because the signed form was refused while the second part existed only on the board. That has changed: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII is now a new-roadmap pull request of the roadmap repository (#7644, head 96e24ea), and its §13.4 there is word for word the statement 17.2 uses (given 𝒮, for a, n ≥ 1 and real X ≥ 1, at most A(d, n)·X^(1/a+1/n) embedded fields of degree at most d with abs(disc K) ≤ X satisfy Ind(a)). I ran the section check on a copy of the README with `§13.4` on those two lines: it reports that the citation is read against that head and gives 0 findings, and the citation resolver lists nothing unresolved.

The change: write `EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4` on lines 338 and 383.

## C02 — The Lean statement of 16.2 holds by unfolding the definitions the same file writes, so of the seven statements it is the one that tests least

`satisfiesIndexCondition_iff_forall_le_permIndex` (Suggested.lean, line 303) says that Ind(a) holds exactly when every non-identity element of `galoisGroupOnEmbeddings K` has `permIndex` at least a. `galoisGroupOnEmbeddings K` is by definition the range of γ ↦ (τ ↦ γ∘τ), `embeddingIndex K γ` is [K:ℚ] minus the number of orbits of that permutation and `permIndex` is the number of points minus the number of orbits; so the two sides differ only by #Hom(K, A) = [K:ℚ] (Mathlib `AlgHom.card`) and by "index 0 exactly for the identity", which is §1.1(i) of the base. The README's own route says so ("the definition of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1, and … the definition of an image"). An implementer is asked for little, and nothing of Layer 16 (transitivity, the normal closure) is tested.

If the statement is kept as the sanity check that the two indices agree, it would help to say so in its docstring. If a statement with content is wanted, the form of the Summary would serve: for [K:ℚ] ≥ 2, Ind(a) holds if and only if a ≤ `malleIndex (galoisGroupOnEmbeddings K)`, which needs G_K ≠ 1 and so 16.1(i); or 16.2(i), that a field of prime degree p satisfies Ind(p − 1) exactly when it is Galois.

## C03 — The hypothesis d ≥ 1 of 17.3 and of 15.2 is not needed

At d = 0 no embedded field is counted (every degree is at least 1). So in 17.3 the proposition Malle(0, ε) holds with C = 0 and the range 2 ≤ m ≤ 0 of (b) is empty: both sides hold. In 15.2, U(0, m) is empty and both bounds read 0 ≤ a positive number. The statements are true as written; the hypothesis (`hd` in `forall_malleCountBound_iff_forall_malleWeakUpper` and in `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound`, "for every d ≥ 1" in the README) can be dropped, as 17.1 already treats d = 0.

## N01 — "the tree" is used 23 times and defined nowhere

The Conventions ("a bound of the tree whose constant is not written"), the title of Layer 18 and the Checks use "the tree" for the roadmaps of the repository; the base and the second part do not use the word. One clause in the Conventions saying what it stands for would do.

## N02 — Tor(d, l, ε) is defined in 17.1 "for naturals d, l", while h_l is defined by ArithmeticStatisticsPartIV §3.1 for l ≥ 1 only

Every later use has l ≥ 1 (17.1's remark, 18.6). Writing "l ≥ 1" in the definition would match the supplier.

## Supplier citations of the needs lines

Every supplier is on the roadmap repository's main (active) except EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII, read at the head 96e24ea of its open pull request, where the cited sections agree word for word with its board package; it stands before this roadmap in the merge order (line 134 against line 317).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | (i): for m ≥ 1, unramified outside m ⟺ primes of disc divide m |
| 15.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | U(d, m); the base takes A algebraically closed, 15.2 states its own generality (any A of characteristic 0) |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes, main | yes | A(d, n), A(d, 0) = 65536; 𝒮 quoted only |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | ind(K, γ), (i), (iii) and its route |
| 16.1 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | embedded fields in a field of characteristic 0 |
| 16.1 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | Galois-group restriction: image of Gal(ℚ̄/ℚ) on the n embeddings, conjugate to Γ; equals the permutation group of the minimal polynomial |
| 16.1 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | ind(g), ind(G), a(G); Z(k, G; x) in a fixed algebraic closure |
| 16.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | Ind(a) |
| 16.2 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | ind(g) = #support − #cycles |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes, main | yes | Ind(1) for every field; U(d, m); 𝒮 quoted |
| 17.1 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | |
| 17.1 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h_m(K) for m ≥ 1 (N02) |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes, main | yes | |
| 17.2 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | the upper clause of MalleWeak has no stated range of x; "x ≥ 1" here is equivalent, Z being finite and nondecreasing |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII 13.4 | yes, open pull request and board package | yes | hypotheses a, n ≥ 1, X ≥ 1 cover the use at (d, a, n) = (n, ind(G), n′); sign missing (C01) |
| 17.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | |
| 17.3 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | |
| 17.3 | ArithmeticStatisticsPartV §3.9 | yes, main | yes | |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes, main | yes | §1.1(iii): no Ind(a) for a ≥ [K:ℚ] ≥ 2 |
| 18.1 | ArithmeticStatisticsPartV §3.3 | yes, main | yes | "Count of quadratic fields": fundamental discriminants ≠ 1, one subfield each |
| 18.2 | AnalyticNumberTheoryPartII §5.7 | yes, main | yes | at F = ℚ: classes with [E:ℚ] ≤ 3 and discriminant n number ≤ C(1, ε)·n^(1/2+ε) |
| 18.2 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | n/#Aut embedded representatives, stated in ℚ̄; in A through the algebraic closure of ℚ in A |
| 18.3 | ArithmeticStatisticsPartV §3.3 | yes, main | yes | "Three torsion of quadratic class groups counts cubic fields": (h₃ − 1)/2 classes with Disc(K₃) = Disc(K₂) |
| 18.3 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | |
| 18.3 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h₃ = `Nat.card {c : ClassGroup (𝓞 K) // c ^ 3 = 1}` |
| 18.3 | ExplicitNumberFields §5.3 | yes, main | yes | third form, "for every n ≥ 1"; at n = 2: h ≤ 2·√d·log d |
| 18.3 | ImaginaryQuadraticClassNumber §2.3 | yes, main | yes | "The log bound": h(D) ≤ √abs(D)·(1 + log abs(D))/π for D ≠ −3, −4 |
| 18.4 | ArithmeticStatisticsPartV §§3.28 and 3.35 | yes, main | yes | Schmidt O_n(X^((n+2)/4)), n ≥ 2; c_n·X for n ∈ {2, 3, 4, 5} |
| 18.4 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | |
| 18.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes | |
| 18.5 | ArithmeticStatisticsPartV §3.29 | yes, main | yes | "Cyclic prime field count": O_p(X^(1/(p−1))) |
| 18.5 | ArithmeticStatisticsPartI §0.7 | yes, main | yes | |
| 18.6 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | |
| 18.6 | ExplicitNumberFields §5.3 | yes, main | yes | |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | B(d, l, n) = A(d·l + 1, n) |

Citations outside needs lines, also opened: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§8.3, 9.1, 10.1, 12.2, 12.3, 13.1–13.3, 13.5, 13.6 (each exists and says what is quoted; 10.1's Check gives the same 2.5·log 2 at ℚ(ζ₈)/ℚ(i)); ExplicitNumberFields §0.7 (Serre's Galois bound, wild term log [E:K]); ArithmeticStatisticsPartV §3.9 "Abelian discriminant series", §3.26 "Thin two group torsion", §3.28 "Small trace zero element" and "Lemke oliver thorne field bound", §3.29 "Galois field three eighths bound" and "Quartic torsion counting applications", and the block "Arithmetic lattice and torsion inputs" ("Relative small-split-prime torsion bound", "Two-torsion power saving", "Cubic two-torsion bound", the genus comparison); EffectiveBoundsPartII §§0.3 and 5.6; NumberFieldEnumeration §1.3; FaltingsFinitenessAndIsogenyTheorems §R28.1.4; ArithmeticGaloisDuality §R02.3.1.

## Dependency checks

Direction of supply against the merge order: `depcheck: 56 roadmaps, 197 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.

Needs of the sections: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## The declarations of Suggested.lean

The file has no `variable` or `include` line: every binder is in the declaration's own signature. I ran no Lean (this pass is read-only); I compared the elaborated type of each of the 32 declarations, elaborated before this pass and not by me, with the README. No binder is lost and no coercion lands in ℕ where ℝ is meant (the exponents `1 / ↑(malleIndex G) + 1 / ↑n'`, `(1 / 2 : ℝ)` and `2 ^ (2 * (↑d * Real.logb …) + 3) ^ 3)` are real).

| declaration | kind, context | README | compared |
|---|---|---|---|
| `placeOrd`, `placeStep`, `placeAbs`, `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight`, `logTangentNorm`, `IsShortAt`, `HasShortFamily`, `ShortTangentStatement` | defs with bodies; `[Field F] [NumberField F]`, `[Fintype ι]` where sums occur | Conventions, base §§2.1–2.6, 3.1 | the eleven bodies are character for character those of the base's file on main |
| `embeddedFields`, `fieldsUnramifiedOutside`, `embeddedDiscr`, `embeddingIndex`, `SatisfiesIndexCondition`, `fieldCountConstant` | defs with bodies; `[Field A] [CharZero A]` | base §§1.1, 1.2 | identical to the six of the second part's file; `fieldCountConstant d 0 = Nat.tower 4 1 = 65536` |
| `permIndex`, `malleIndex` | defs; `{α : Type*}`, no finiteness | ArithmeticStatisticsPartV §3.9 | 3-cycle on 3 points: 3 − 1 = 2; `malleIndex ⊥ = sInf ∅ = 0`, excluded by `G ≠ ⊥` wherever used |
| `log_rootDiscr_le_add_mul_sum_log_absNorm_add_sum_log` | theorem; number fields K, L, `[Algebra K L]`, `S : Finset` | 14.1 | S = ∅: product 1, no prime factors, reads rd(L) ≤ rd(K); n = 1: coefficient 0 and `Nat.log p 1 = 0` |
| `mul_logb_pow_three_le_logb_hermiteCountBound_and_le` | theorem; `N : ℕ`, `1 ≤ N` | 15.1(iii) | N = 1: 0 ≤ 6.34 ≤ 54 |
| `discrBoundUnramifiedOutside` | def ℕ → ℕ → ℕ | N_d(m) | (2, 6) ↦ 24, (2, 30) ↦ 120; `d - 1` is used with d ≥ 1 |
| `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound` | theorem; `[Field A] [CharZero A]`, d, m ≥ 1 | 15.2 | m = 0 excluded as it must be (U(d, 0) infinite); d = 0 harmless (C03) |
| `galoisGroupOnEmbeddings`, `HasGaloisGroup` | defs; `[Field A] [CharZero A]`; the action is the instance `AlgEquiv.mulActionAlgHom` | 16.1 | `HasGaloisGroup` forces #Hom(K, A) = n |
| `satisfiesIndexCondition_iff_forall_le_permIndex` | theorem; `[IsAlgClosed A]`, K finite-dimensional | 16.2 | true; C02 |
| `malleCount`, `MalleWeakUpper`, `MalleCountBound` | defs; `[Field A] [CharZero A]` | 17.1, 17.2 | C before a and X in `MalleCountBound`; c after ε in `MalleWeakUpper` |
| `malleCount_le_fieldCountConstant_mul_rpow` | theorem; 𝒮, `[IsAlgClosed A]`, G transitive, `G ≠ ⊥`, n′ ≥ 1, x ≥ 1 | 17.2 | n ≤ 1 impossible (no `G ≠ ⊥`); C₃ ≤ S₃, n′ = 2: A(3, 2)·x |
| `forall_malleCountBound_iff_forall_malleWeakUpper` | theorem; `[IsAlgClosed A]`, d ≥ 1 | 17.3 | d = 1: both sides hold; d = 0 too (C03) |
| `ncard_cubic_embeddedDiscr_eq_discr` | theorem; `[IsAlgClosed A]`, F with `finrank ℚ F = 2` | 18.3 | `3 * (h₃ − 1) / 2` is exact in ℕ (h₃ a power of 3); disc −23: 3; −3: 0 < 5.7 |

Headline theorems of the README: 14.1, 15.1(iii), 15.2, 16.2, 17.2, 17.3, 18.3. All seven are stated; none is forced through a stand-in. No sorry'd data, no `set_option`, no `lemma`, no `#check`. No declaration shares its fully qualified name with one of a roadmap I can read (the base and the second part use their own namespaces).

## The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 14.1 over ℚ | ℚ(√2), ℚ(2^(1/4)), ℚ(3^(1/3)), ℚ(ζ₇), ℚ(√5), ℚ(√6) | 8 = 2·2²; 2¹¹ = 2³·2⁸; 3⁵ = 3²·3³; 7⁵ = 7⁵·7⁰; 5 = 5; 24 = 6·2² | equalities, as claimed | none |
| 14.1 relative | ℚ(ζ₈)/ℚ(i), S = {(1+i)}; S = ∅ at ℚ(√−5, i)/ℚ(√−5); n = 1 | 2 log 2 ≤ 2.25 log 2; 400^(1/4) = √20 = rd(K); equality | holds | none |
| 14.1 route | wild sum | Σ_P e(P\|p)·f(P\|p)·⌊log_p n⌋·log p ≤ ⌊log_p n⌋·log p·n·[K:ℚ]; tame Σ (e_P − 1)f_P = n − Σ f_P ≤ n − 1 | holds | none |
| 14.2(a), (b) | termwise | (n−1)/(n[K:ℚ]) ≤ 1/[K:ℚ]; Σ_(v\|p) log N(v) ≤ [K:ℚ] log p | hold | none |
| 14.2(c) | n = 3, 4; n = 1092, 1093; n = 403 | lcm = 6 = 3!, 12 < 24; log n! − 6n = −0.2065 and 0.7902; minimum −399.510 at 403; Stirling sides −0.1255 and 0.7901 | as claimed | none |
| 14.2 Check, Galois | ℚ(ζ₇); splitting field of x³ − 2 | 9.73 against 20.48; 23.87 against 19.71, disc 2⁴·3⁷, log = 10.46 | neither implies the other | none |
| 15.1(i), (ii) | every N ≤ 20000 | 0.8L − 1 < D_N ≤ L + 1 and both sides of (ii) hold at each N | hold | none |
| 15.1(iii) | N = 1, 2, 10, 24, 120, 10⁶, 2¹⁰⁰, 2⁴⁰⁰ | log₂ H = 6.340, 6.340, 68.540, 146.143, 436.970, 8535.86, 876544.6, 5.528·10⁷; least margins 6.02 (N = 2) below and 47.66 (N = 1) above for N ≤ 20000 | holds; README values agree | none |
| 15.1(iii) algebra | L ≥ 1 | (L/2)(0.64L² + 0.64L − 0.09) − 0.32L³ = 0.32L² − 0.045L ≥ 0; 2(L+3)³ − (1.5L³ + 7.5L² + 16L + 12) = 0.5L³ + 10.5L² + 38L + 42 > 0 | holds | none |
| 15.1 constants | κ | 0.80876, 0.94619, κ²/2 = 0.3270, κ²(1/2 + κ) = 0.8561; ratios 0.8765 and 0.8638 | as claimed | none |
| 15.2 | U(2, 6); U(2, 30); A = ℝ, ℚ; d = 1; m = 1; m = 0 | 8 fields, largest disc 24 = N₂(6); 16 fields, N₂(30) = 120; 4 and 1 fields; N = 1; N = 1; infinite, excluded | holds | none |
| 15.3(a)–(c) | L > 3.3; n′ = 0 | Y + 2L ≤ L³/8 + 2L < 0.32L³ ⟺ L² > 10.26; H(10) = 2^68.5 > 65536 = A(D₁₀, 0) | hold; n′ ≥ 1 needed in (c) | none |
| 16.1(v), (vi) | ℚ(∛2), ℚ(ζ₇+ζ₇⁻¹), ℚ(√2, √3), ℚ | orders 6 ≠ 3, 3 = 3, 4 = 4, 1 = 1; indices {1, 2}, {2}, {2}, ∅ | as claimed | none |
| 16.2(i)–(v) | S₃, C₃; C₄, V₄, D₄, A₄, S₄; C₅, D₅, F₂₀, A₅, S₅; regular C₆, S₃, Q₈, D₄, C₂³, C₉, C₃² | ind 1, 2; 2, 2, 1, 2, 1; 4, 2, 2, 2, 1; 3, 3, 4, 4, 4, 6, 6 | agree with (i)–(v) | none |
| 17.1 API | d = 1 | Ram, Malle ⟺ ε ≥ 0; Bdd ⟺ ε ≥ −1; Eq, Tor always | as claimed | none |
| 17.1 Checks | Ram(2, 0); C after m | #U(2, m) = 2^(r+2) unbounded; finiteness only | false, as claimed | none |
| 17.2 Checks | regular S₃, order 8, C₉, C₇; A₄ | 3/8 − 1/3 = 1/24; 1/8; 5/24 (n′ ≥ 5); 5/24; a₀ = 1/(6(1 − 0.27824/log 2)) = 0.27843, 1/4 ≤ a₀ < 1/3 | thresholds 24, 8, 5, 5, 4 as claimed | none |
| 17.3 | d = 0, 1; C₃ ≀ C₂ ≤ S₆ | both sides hold; ind = 2 (a 3-cycle), elements of index 2, 3, 4, 5 only | holds | none |
| 18.1 | m = 1, 2, 3, 6, 30, 210, 2310; X = 10, 10², 10³, 10⁴; m < 20000, n′ ≤ 3 | 1, 4, 2, 8, 16, 32, 64; 6, 61, 607, 6086 quadratic fields; 2^(r+2) ≤ 2^(2^(n′)+2)·m^(1/n′) at every m | as claimed | none |
| 18.3 | D′ = −23, −3299, −4027, −3, 5; −108, 49 | 3; 12 (bounds 1396 and 249.6); 12; 0; 0; not fundamental | as claimed | none |
| 18.3, square discriminant | conductors 7, 9, 13; ℚ(√2, √3); ℚ(√2), ℚ(ζ₅) | 49, 81, 169; 8·12·24 = 2304 = 48²; 8, 125 not squares | as claimed | none |
| 18.4 Checks | n = 6, 7, 8 | (n+2)/4 = 2, 2.25, 2.5; 1.564(log 6)² = 5.02; (log₂ n)²/4 = 1.67, 1.97, 2.25; 3(log 4)³ = 7.99; 4n(d+2) > d(d−1)(d+4) from d(d+1) ≤ 4n | as claimed | none |
| 18.6 | −15, −84, −420, −5460; ℚ(√−5) | 2, 4, 8, 16; 2 ≤ 320 and 2 ≤ 26.8 | as claimed | none |
| worked example | ℚ(√2) | h(3 + 2√2) = 0.881 ≤ 1.520; conjugate 0.172 ≤ e⁻¹; Σ abs(σ√2)² = 4 | as claimed | none |

## Verified sound

- Declarations read: 32 of 32, each against its elaborated type and the README; the eleven definitions of 𝒮 compared with the base's file on main and the six counted objects with the second part's file: identical.
- README targets read: 16 of 16 (14.1–18.6), with every route, Check, example and worked example, and the Conventions, scope and contract sections.
- Routes recomputed: all sixteen; the inequalities of 14.1, 14.2, 15.1 and 15.3 by hand, the numerical statements by exact computation (table above).
- Locators verified: 22 of 22 source citations. serre1981: Proposition 2 (p. 127) and its corollary (p. 128), Proposition 4 (p. 128), the inequality (5) (p. 129), Proposition 5 (p. 129), Proposition 6 and its example (p. 130), the pages read from the running heads. kluners2005: the opening paragraph, Definitions 1.1 and 1.2, Conjecture 1.3, all on p. 1 of the arXiv version. LSABC26: the ten propositions of namespace Statements with the docstring of `malle_upper_bound` (C may depend on a there, as 17.1 says), and in Bounds.lean `IsUnramifiedOutside.log_rootDiscr_le` (6·finrank), `IsUnramifiedOutside.natAbs_discr_le` ((N·3^(6n))^n) and `differentExponent_le_ramificationIdx_mul` (with `Nat.log`).
- Checks tested: every Check of the sixteen targets; none false, none vacuous. The Checks that are comparisons with bounds whose constants are not written say so and compare exponents only.
- Library declarations: all 74 cited names exist at the pins with the cited namespaces; opened and compared with the README's formulas: `rankOfDiscrBdd`, `boundOfDiscBdd`, `coeffBoundOfDiscrBdd`, `hermiteCountBound`, `hermiteCountBound_mono`, `ncard_setOf_finiteDimensional_abs_discr_le_le`, `finite_of_discr_bdd`, `Nat.tower`, the wild bound, `ramifiedSupport` with its divisibility, `rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, `rootDiscr_le_of_extension`, `classNumber_le_bound`, `AlgEquiv.mulActionAlgHom`, `isPretransitiveAlgHom`, `faithfulSMul_of_normalClosure_eq_top`, `restrictNormalHom_surjective_of_isAlgClosed`, `galEquivNormalClosure`, `le_factorial_stirling`, `stirlingSeq_one`, `psi_eq_log_lcmUpto`, `dvd_differentIdeal_iff`, `closure_prime_cycle_swap`.
- Sibling citations checked: 35 needs-line citations (table) and 20 further ones in prose and Checks; all found, all state what is used.
- Duplication: the pinned Tau Ceti has no statement of 14.1, 15.1, 15.2, 16.2, 17.2, 17.3 or 18.3 (searched by object: root-discriminant bounds under unramifiedness, `hermiteCountBound`, the permutation image of automorphisms on embeddings, Malle). On main and in the open roadmaps the Hermite count is cited by ArithmeticStatisticsPartI, EffectiveBoundsPartII and NumberFieldEnumeration without a size statement; the weak Malle conjecture occurs only in ArithmeticStatisticsPartV §3.9; the Galois group on embeddings is cited from ArithmeticStatisticsPartIV §3.1 and extended, not restated. The closest open roadmap in vocabulary, PolynomialGaloisGroupsPartIII, treats Gassmann triples and owns none of these objects.
- The three statements the design planned for suppliers each have a section of this roadmap (14.1, 15.1, 16.1) with the sentence saying where it belongs; there is no gap wording anywhere in the README.
- Policy: no process narrative, pull-request number, machine path, `lemma` or `set_option`; the pull request changes only the package folder.

## Not verifiable

- The computation of 15.1's Check at N = ⌊2^(k/10)⌋ for 140 ≤ k ≤ 4000: I recomputed every N ≤ 20000 and N = 10⁶, 2¹⁰⁰, 2⁴⁰⁰ only.
- "A computation over all subgroups of S₃, S₄ and S₅ generated by two elements" (Check of 16.2): I checked the transitive groups by hand, not by that enumeration.
- The file New/Vojta/TangentVectors/Main.lean of LSABC26, named in the docstring of `ShortTangentStatement` (a docstring taken over from the base's file): not among the texts available to this pass.
- The published version of kluners2005 (Comptes Rendus Mathématique 340): the README cites the arXiv version, which I read.
- No Lean was run in this pass; elaboration rests on the elaborated types produced before it.

## Source issues

- none

## For the human reviewers

- **Scope.** 𝒮, the constants A(d, n) and the ten statements compared are carried only by LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c), whose README calls itself an unmaintained research artifact rewriting the release at math.mit.edu/~drew/alpoge-anon-claude; decision 1 names another repository.
- **Scope.** The statements of 14.1 (floored form), 15.1–15.3 and 17.3 are derived in this roadmap and stated by no refereed source; no cited author or repository owner matches the pull request's author.
- **Licence.** LSABC26's licence was not read; `sources.toml` records it as an author's page. The eleven definitions of 𝒮 in `Suggested.lean` are those of the base roadmap's file on main.
- **Citation form.** C01 re-raises a note the last repair marked not actionable; EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII is now an open pull request (#7644), and the signed citation passes the section check.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "47574211f63c8a35da7a3666840f66482dc23a3b", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
