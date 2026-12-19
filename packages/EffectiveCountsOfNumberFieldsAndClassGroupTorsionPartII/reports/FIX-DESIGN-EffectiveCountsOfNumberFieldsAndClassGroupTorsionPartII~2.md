# FIX-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~2

One review (REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII, of fe487e7): 2 findings, 6 small corrections and 2 format notes. Changed files: `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/design/README.md` and `design/plan.json`. `sources.toml` is unchanged (no new source, no new locator). A design has no `Suggested.lean`, so there was no elaboration and no `#check` comparison.

## F01 (P1) — not actionable in this package: it asks for the base's acceptance and merge-order placement, which the intake makes and has since made

No edit. The base's design is now accepted and inserted in the board's merge order. Every cited base section re-resolves, under the same number, against the accepted text (table below). The 53 UNRESOLVED lines of the section check are structural: that check reads only roadmaps on main or in open pull requests.

## Evidence for F01

- Board main: `bf90486ab Board: REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~2 (accepted)` (review of 380f902, verdict accepted), then `565969ee5 Merge order: insert EffectiveCountsOfNumberFieldsAndClassGroupTorsion after its last supplier`. The base is at line 128 of `merge-order/ORDER.txt` there, after ArithmeticStatisticsPartIV.
- The dependency check, run on a scratch copy of that ORDER.txt: `candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII is not in the merge order yet; checked as if placed after EffectiveCountsOfNumberFieldsAndClassGroupTorsion (the intake inserts it when its design is accepted)` and `depcheck: 50 roadmaps, 175 edges, 0 problem(s)`. The base edge is now counted (175 against 174 with the stale local ORDER.txt), with no UPWARD and no CYCLE.
- The base's accepted head (380f902) changed nothing this roadmap uses relative to the head the reviewer read. Its diff from 3bad074 touches the Summary, 1.1 (conjugation in S_n), the route of 1.2(ii), the wording of 2.2, 2.3, 2.5(i) and 2.6, and the Needs of 5.1 and 5.2. No section number changed. The small corrections its acceptance review left (cite Tau Ceti's Hermite count in 1.2(ii); the gloss of 6.3; tower names on Needs lines) change no statement cited here.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1, 12.2, 13.3, 13.4, 13.6 | base §1.1 | yes, at 380f902 | yes: ind(K, γ), Ind(a); (iii) Ind(1) for every K | — |
| 8.2, 10.1, 10.2, 11.1–11.4, 12.1–12.3, 13.1–13.6 | base §1.2 | yes | yes: (i) the discriminant criterion and "unramified outside abs(disc K)"; (ii) monotone in d, finite for m ≥ 1, U(d, 1) = {ℚ}; (iii) B = A(d·l + 1, n), A(d, 0) = 65536 | — |
| 7.2, 7.11, 8.2 | base §2.1 | yes | yes: step normalisation, value group exp(step·ℤ), integrality, restriction | — |
| 7.1, 7.4, 7.11, 7.13 | base §2.2 | yes | yes: sizes, the two-term sum, renaming | — |
| 7.11, 7.12, 7.13, 8.2, 8.3 | base §2.3 | yes | yes: (i) monotonicity, (ii) vanishing at zero and constant coordinates (g ≥ 1), (v) restriction | 7.12 and 8.2 added (C05) |
| 8.2 | base §2.5 | yes | yes: (i) simple poles, with ρ = 1 | — |
| 8.3, 8.4 | base §2.7 | yes | yes: R(g, C, η, H) | — |
| 11.3, 11.4 | base §2.8 | yes | yes: (i), (iii) for X ≥ 2, (v) | — |
| 8.4, 11.1, 11.2, 11.3 | base §2.9 | yes | yes: (i)–(iv) | — |
| 8.4, 11.1–11.3, 13.1–13.6 | base §3.1 | yes | yes: 𝒮 as a proposition | — |
| 8.4 | base §6.3 | yes | yes: #ι ≤ σ(s), g ≤ σ(s), the bound T₄(σ(s+26))·e^(H/σ(s))·e^(Σ_l η_l) | — |

## F02 (P2) — applied

12.3, route: "A field M ⊆ A …" → "A field M with K ⊆ M ⊆ A and [M:K] ≤ l contains y_c for at most l^l classes". New step: every M_c is such a field, so each fibre of c ↦ M_c has at most l^l elements. The ℚ(√−420) instance is now a Check and plan test.


## C01 (small correction) — applied

10.2's route is now the rescaling, then the Tau Ceti citation. With x = y/u, x^l = z/u^l is a v-unit and K(x) = K(y); then `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_valuation_eq_one` applies. One clause says how 10.2 differs. The Needs line, Scope (kept variant, "already in Tau Ceti"), From Tau Ceti and the overview were updated. Three now-unused Mathlib names were dropped.

## C02 (small correction) — applied

Second Check of 8.2: "as the pole c is then integral" replaced. At p ∣ m the coordinate ∗ makes c integral; at p ∤ m, where abs_p(c) = p is allowed, the coordinate a_0 bounds abs_p(u_(a_0)/α) by 1 (p ∤ α) or p (p ∣ α), so u_(a_0) ∈ ℤ_p. Plan test updated.


## C03 (small correction) — applied differently

The continuation does exist: board main holds the triaged target EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII (d7a048092). It plans these comparisons and the Galois-group step. Scope now says the comparison "lies outside this roadmap and is planned for the third part of this family, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII". The downstream bullet names that roadmap.

## Evidence for C03

`packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/target.md` on board main, triaged 13:37 on the day of the review, verdict `part-ii`, base EffectiveCountsOfNumberFieldsAndClassGroupTorsion. Its scope lists "the root-discriminant bound … and the comparison of the four bounds of G1 (Part II 10.1 in its two forms, the Tau Ceti divisibility, Serre's Galois bound)". It also lists "the implication from Part II 13.4, given 𝒮, to the upper clause of MalleWeak(ℚ, G)" (its F3, F4). The plan's `consumers` entry already named it.

## C04 (small correction) — applied

Downstream sentence: the weak Malle conjecture is over a number field k, and 13.4 concerns k = ℚ. It bounds the upper clause's count "once one further step is added" (a field with group G satisfies Ind(a), a the least index), with its reason, then "No roadmap states that step; it is planned for …PartIII". Plan consumers updated.


## C05 (small correction) — applied

7.6 and 7.10 gain §7.2. 7.12 gains §7.1 and base §2.3. The same pattern elsewhere: 7.9 gains §7.3, 8.2 gains §7.11 and base §2.3, and 8.4, 11.1 and 11.2 gain Tau Ceti `Nat.tower`. Layer 13's Dependencies paragraph was split to match its Needs. Plan prerequisites were mirrored, with no cycle.

## C06 (small correction) — applied

10.3: N is the normal closure of L/k inside an algebraic closure Ω of L, which is normal over k (`AlgebraicClosure`, `IsAlgClosure.ofAlgebraic`, `IsAlgClosure.normal`); it is Galois by `IsGalois.normalClosure_of_isSeparable`. Same pattern in 12.1 and 12.3: both take normal closures inside A, which is not normal over ℚ. They now cite `isNormalClosure_normalClosure` and `IsNormalClosure.normal`, since minimal polynomials split in A.

## Evidence for C06

At the pin, `IsGalois.normalClosure` (Mathlib/FieldTheory/Galois/Basic.lean:616) needs `[IsGalois k F]` for the ambient F. `IsGalois.normalClosure_of_isSeparable` (line 608) needs `[Algebra.IsSeparable k K] [Normal k F]`. `normalClosure.normal` (Mathlib/FieldTheory/Normal/Closure.lean:170) needs `[Normal F L]`. `isNormalClosure_normalClosure` (line 104) needs only that every minimal polynomial splits in L, for K/F algebraic. `IsNormalClosure.normal` (line 60) then gives normality. For A = ℂ, ℂ/ℚ is not algebraic and so not normal, which is why 12.1 and 12.3 needed the splitting route. 9.1's `Field.primitive_element_iff_algHom_eq_of_eval` was checked too: it needs separability and splitting in ℂ, both of which hold.

## N01 (format note) — disputed

The headings keep their letters. The README itself defines the scheme (Conventions, "Lettered statements", with three worked correspondences). The base was accepted with the same scheme, which its author kept against the same note. The planned third part's target maps "Part II §13(a)–(e)" to 13.1–13.5 by these letters. Renaming fifteen headings would not make any statement clearer.

## N02 (format note) — applied

(1 + √3)·(√3 − 1) = 2 exactly. The Check now reads "abs(N(β)) < (1 + √3)·(√3 − 1) = 2", and names the unit range (1 + √3)/2 < (2 + √3)^k < 1 + √3, which no k meets.

## Other change

The fourth Summary headline (13.4) lacked a ≥ 1 and X ≥ 1, which the review's "Verified sound" section noted. It now reads "for a ≥ 1 and every real X ≥ 1", as in 13.4.

## Checks

Dependency check, as the brief gives it (local `merge-order/ORDER.txt`):

```
candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
depcheck: 50 roadmaps, 174 edges, 0 problem(s)
```

The same check with board main's ORDER.txt (scratch copy) places this roadmap after EffectiveCountsOfNumberFieldsAndClassGroupTorsion: `depcheck: 50 roadmaps, 175 edges, 0 problem(s)`. There is no UPWARD and no CYCLE line in either run.

Section check: `sections: 53 finding(s) against dc0e3e44195d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. All 53 are `UNRESOLVED: … EffectiveCountsOfNumberFieldsAndClassGroupTorsion §x: no roadmap has that name`, counted per base section as §1.1 5, §1.2 16, §2.1 3, §2.2 4, §2.3 5, §2.5 1, §2.7 2, §2.8 2, §2.9 4, §3.1 10, §6.3 1. Before this round there were 51; the two new ones are the base §2.3 needs that C05 added to 7.12 and 8.2. There are no CYCLE, HELD, NO-NEEDS or UNSECTIONED lines. These lines cannot be cleared by editing the README (F01). They clear when the base is a roadmap on main or in an open pull request.

Other checks:

- `design.validate_plan`: `[]`. `design_summary`: "7 layers, 35 targets, 68 tests, 1 gap (1 for suppliers)".
- plan.json round-trips as `json.dumps(indent=1)`, with no trailing newline.
- A script compared every section's Needs line, the Dependencies paragraphs and the plan's `target:`/`roadmap:` prerequisites. All 35 sections agree, and a DFS over the prerequisites finds no cycle.
- `roadmaps resolve` lists only `EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2` (the base, F01). It lists no Lean names, and the name EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII is not flagged.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 12.3 route, fibre step (F02) | ℚ(√−420), l = 2; ℚ(√−5), l = 2; l = 3 with c of order 3 | 8 reduced forms of discriminant −420, all ambiguous, so Cl ≅ (ℤ/2)³. The compositum of the eight y_c has degree ≥ 8 over K and contains 8 > 4 = l^l of them. For l = 2 distinct classes give distinct M_c (z_c differ by no square), so fibres have size 1 and 8 ≤ 4·8. For ℚ(√−5): 2 ≤ 4·#U(4, 40). For l = 3: fibre {c, c²}, 2 ≤ 27 | old sentence false; corrected step holds | F02, Check added |
| 10.2 via Tau Ceti (C01) | K = ℚ, l = 2, v = (3): z = −1, 18, 12; l = 1 | ord_3(−1) = 0 and 2 ∉ (3): ℚ(i) unramified at 3. ord_3(18) = 2, u = 3, x² = 2 a 3-unit: ℚ(√2), disc 8. ord_3(12) = 1 is odd, so excluded, and ℚ(√3) is ramified at 3. l = 1: K(y) = K | holds | route |
| 10.3 (C06) | ℚ(√2, √3)/ℚ; ℚ(∛2)/ℚ | N = L, H = 1, 5 ≤ 16. N = ℚ(∛2, ζ₃), Gal = S₃, H of order 2, subgroups ⊇ H are H and S₃ ↔ L and ℚ, 2 ≤ 8 | holds | route |
| 12.1, normal closure in A (C06 pattern) | A = ℂ, K = ℚ(∛2) | normalClosure ℚ K ℂ = ℚ(∛2, ζ₃), of degree 6 and Galois; ℂ/ℚ is not algebraic | needs the splitting argument | route |
| 8.2, second Check (C02) | m = 6: p = 5 ∤ m with α = 5; p = 2 ∣ m with α = 4; α = 0 | abs_5(c) ≤ 5, so abs_5(u/5) ≤ 5 and abs_5(u) ≤ 1. ∗ gives abs_2(c) ≤ 1, so abs_2(u/4) ≤ 1 and abs_2(u) ≤ 1/4. α = 0 gives z_(a_0) = 0, so u_(a_0) = 0 | conclusion holds; old reason failed at p ∤ m | Check |
| 8.1, first Check (N02) | 1 + √3 in ℚ(√3) | (1 + √3)(√3 − 1) = 2. Needed range 1.366… < (2 + √3)^k < 2.732…, but k = 0 gives 1 and k = 1 gives 3.732… | holds | Check |
| Step from G to Ind(a) (C04) | ℚ(∛2), G = S₃ ≤ S₃; cyclic cubic, G = C₃ | least index 1 gives Ind(1); 3-cycles have index 2, giving Ind(2), as 12.1's first Check | holds | downstream |
| Summary, 13.4 headline | a = 0; X = 1/2 | 1/a is undefined at a = 0; 13.4 asks a ≥ 1 and X ≥ 1 | hypotheses added | Summary |
| Needs lines (C05) | all 35 sections | Needs = Dependencies = plan prerequisites; 0 cycles | holds | Needs |

## For the maintainer

- No id of this roadmap changed, and no name another roadmap cites changed. The target EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII cites 9.1, 10.1, 11.3, 12.2, 12.3 and 13.1–13.6 (13.6 for its forms (a′)–(e′)), all kept with their subjects. Its F4 rests on the step that the C04 sentence now spells out.
- Ownership against open work, checked for the objects of the changed sentences. The radical-ramification statement is Tau Ceti's (TauCeti/NumberTheory/NumberField/Kummer/Ramification.lean:116), now cited, and 10.2 is a kept variant. `MalleWeak` occurs only in ArithmeticStatisticsPartV §3.9 (`roadmaps grep`, main and the open heads), and no roadmap states the step from G to Ind(a).
- The base's own acceptance review left three small corrections on the base (1.2(ii) route, the 6.3 gloss, tower names on Needs lines). They are the base's to apply at its package stage, and none changes a section this roadmap cites.
- Suspicious text: none found in the review.
