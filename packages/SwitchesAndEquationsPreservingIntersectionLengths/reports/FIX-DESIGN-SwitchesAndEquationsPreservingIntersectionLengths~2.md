# Repair report: FIX-DESIGN-SwitchesAndEquationsPreservingIntersectionLengths~2

Answers the review `REV-DESIGN-SwitchesAndEquationsPreservingIntersectionLengths` of the design (two findings, two small corrections, four format notes, one question for the author). Files changed: `packages/SwitchesAndEquationsPreservingIntersectionLengths/design/README.md`, `packages/SwitchesAndEquationsPreservingIntersectionLengths/design/plan.json`, `packages/SwitchesAndEquationsPreservingIntersectionLengths/sources.toml`. No statement of a target changed, no section was added, renumbered or moved, and no supplier entry changed.

## F01 (P2) — applied

Verified. Let W satisfy 3.7(b)(i)–(iii) and (iv) only for B_i⁺ < C_i⁻, with i ∈ D and B_i⁺ ≤ C_i⁻, z = W(B) ⊓ W(C). If |B_i| = 0, W(B) = ⊥ by (ii), (iii), 2.5(a). Otherwise B_ε = B[i↦[B_i⁻, B_i⁺ − ε]] has W(B_ε) ⊓ W(C) = ⊥, so z ⊓ W(B_ε) = ⊥; z is finite (below W(B)); 2.5(a) and (i) give μ(z) + μ(W(B_ε)) = μ(z ⊔ W(B_ε)) ≤ μ(W(B)), so μ(z) ≤ ρ·ε·vol_(D∖{i})(B) by (iii) and 1.2(c); ε → 0 gives z = ⊥. So the Check's last sentence was false.

Change (second Check of 3.7): "The separation must be weak … the splitting of 3.8(a) would not follow" → "The separation is stated weakly", the true first sentence kept, then the equivalence of the strict and weak forms given (i)–(iii), its ε-argument, its value on [0, 1], [1, 2] with ρ = 1, and why the weak form is stated.

The reviewer's offer of a new bullet in 3.7(c) was not taken (no new target beyond what the finding needs). Pattern: the plan's test `weak_separation` of 3.7 said the same ("strict separation would not give 3.8(a)") and now states the equivalence. The other uses of "weak" (3.7(a) "The separation is weak", a definition as filed; 6.18 Checks "sharing an edge weakly") are true and unchanged.

## F02 (P2) — applied

Verified. Mathlib's `NoZeroDivisors` holds in the zero ring (a·b = 0 forces a = 0 there), and there every a equals 0, so the support action sends every x to ⊥ and fails 1·x = x on L = {⊥ < ⊤}. With 1 ≠ 0 all seven axioms of 3.6(a)(ii) hold (recomputed in the table below).

Change: "a ring without zero divisors" → "a nonzero ring without zero divisors" in the second Check of 3.6, the first Check of 3.7 and the second Example of Layer 3; a new Check in 3.6 makes the zero ring the negative control (x = 1·x = 0·x = ⊥, so a gauge exists only on the one-element lattice).

Pattern: the Layer 4 Example "the Lebesgue board, with the support action" inherits the corrected board and is true; the plan's tests `zero_divisors` (3.6) and `lebesgue_board` (3.7) now say the same. No other occurrence.

## Small corrections and format notes

All applied; none disputed.

- C01: checked against WW19 (arXiv v2, printed page numbers read from the page feet): Theorem 1 with (i), (ii) is on p. 3 (WW19 lines 96–102); the proof written out on pp. 4–5 is that of case (i), the text sending the other cases to Appendix A (WW19 lines 110–207); Ostrowski and Kestelman are named together on p. 5 (WW19 lines 204–205); case (ii) is proved in Appendix A, p. 14, by passing to −f (WW19 lines 582–588). 2.4(b)'s comparison now says so; the References entry, the manifest `locator` and `version_note` of WW19 and the plan locator of 2.4(b) now read "Theorem 1 (ii), p. 3; proof of (i) pp. 4–5, of (ii) Appendix A, p. 14". `sources check`: 0 problems.
- C02: confirmed absent: none of SwitchesAndEquationsPreservingIntersectionLengthsPartII/V/VI/VII, SectionTestsAndAssemblyOfRigidOperatorPresentationsPartIII/VII, WideningAndDisplayOfScalarFramesPartIV, FlagsInLatticesWithLengthPartIV or LeadingTermsOfLFunctionsOfAbelianVarieties is on main, in the list of open roadmap pull requests, in the board's packages (also on the board's origin/main) or in the merge order. The Summary ("the planned roadmap LeadingTermsOfLFunctionsOfAbelianVarieties"; "The programme plans to reach it through …, all of them planned, which will take …"), the three Downstream consumers bullets ("planned … will cite", "planned parts … will use", "the planned … is to be reached") and the last sentence of Scope and ownership ("the subject of the planned later parts") now speak of planned parts; the plan's consumer entries say "planned" too. The names stay, as filed.
- N01: How to read the build: "numbered … by the numbers 1–20 of the specification" → "The sections keep one running number, 1–20, across the seven layers".
- N02: Check of 6.18(d): "`exists_nat_gt` gives n = 4" → "the route asks for a natural n > r/e = 3, which `exists_nat_gt` provides; n = 4 serves, with s = 3/4 ≤ 1 and 4·(3/4) = 3".
- N03: sixth Check of 2.4: "the hypotheses of (d) are empty and f is arbitrary" → "the invariance and additivity hypotheses are empty, and f is any function bounded below, the constant −1 for instance: the formula reads f(B) = f(B)·1".
- N04: Tau Ceti `Monotone.apply_eq_mul_of_map_add` left the *Needs:* line of 2.4 for a sentence of its own after it ("The nonnegative instance named in (b) is Tau Ceti `Monotone.apply_eq_mul_of_map_add`, a comparison used by no route"); no step of the route of 2.4 applies it ((b) is proved directly, (c)–(e) through (b)). Pattern: the Summary said the roadmap "stands on" Tau Ceti's monotone Cauchy equation; it now lists it among the comparisons; the From Tau Ceti entry says it is a comparison; the plan drops it from the prerequisites of target 2.4b.

## Question for the author

Not a finding; nothing changed. The planned IntervalArithmeticAndVerifiedEnclosures §1.2 is stated over ordered monoids and groups because the filed text asks for those general forms; the README's supplier contract already ends with "The real case α = ℝ is the one of that roadmap's Conventions", which says that the real case is the supplier's convention and the general form goes beyond it on purpose. Whether the unit itself carries a sentence to that effect is decided when the package writes it.

## Checks

Dependency check (`gate --candidate`, after the last edit):

```
candidate: SwitchesAndEquationsPreservingIntersectionLengths is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1121 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections`, after the last edit):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 3852316)
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks run locally with the worker's own functions: `board.file_problems` on the three deliverables and this report, `gates.manifest_text_problems`, the README scans (`scan_latex`, `scan_pr_numbers`, `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`, `scan_tex_residue`, `scan_process_residue`, `scan_long_fences`): no problem. `validate_plan`: 0 problems before and after the repair. `sources check`: 0 problems. A design has no `Suggested.lean`, so nothing was elaborated.

No gate failures were listed for this round.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.7 Check: strict (iv) ⇔ weak (iv), given (i)–(iii) | D = {i}, B_i = [0, 1], C_i = [1, 2], ρ = 1; B_i = {1} (length 0); ρ = 0; D = {i, j} with B_j = [0, 3] | μ(z) ≤ 1·ε·1 = ε for all ε ∈ (0, 1), so z = ⊥; W(B) = ⊥ from μ(W(B)) = ρ·0 = 0; every value ⊥ (μ = 0); μ(z) ≤ 3ρε → 0 | true | Check rewritten (F01) |
| same, the converse | weak (iv) at B_i⁺ < C_i⁻ | B_i⁺ < C_i⁻ gives B_i⁺ ≤ C_i⁻, so weak ⇒ strict | true | none |
| 3.6 Check: support action is a gauge over a nonzero ring without zero divisors | ℤ; ℍ (noncommutative division ring); a + b = 0 with a = 1, b = −1 | 1·x = x as 1 ≠ 0; (ab)·x: ab ≠ 0 iff a, b ≠ 0, both sides x, else both ⊥ (a·⊥ = ⊥); (−a)·x = a·x; (1 + (−1))·x = ⊥ ≤ x ⊔ x; μ(a·x) ∈ {μ(x), 0} ≤ μ(x) as μ ≥ 0 on finite elements (2.5(a)) | true | "nonzero" added (F02) |
| 3.6 Check: ℤ/6ℤ | a = 2, b = 3 | (2·3)·x = 0·x = ⊥ vs 2·(3·x) = x for x ≠ ⊥ | fails, as the Check says | none |
| 3.6 new Check: zero ring | L = {⊥ < ⊤}, μ(⊤) = 1; L = {⊥} | 1·⊤ = 0·⊤ = ⊥ ≠ ⊤; on {⊥} all axioms hold with μ(⊥) = 0 | a gauge only on the one-element lattice | negative control added |
| 3.7 Check: Lebesgue board with the support action of a nonzero ring without zero divisors | D = ∅ (ℝ^∅ a point, measure 1); D = {i} | L = {∅, point} nontrivial, so the nonzero ring is needed; W([0, 1]) ⊓ W([1, 2]) = class of {1} = ⊥ | true | "nonzero" added |
| Layer 4 Example with the support action | a = 2 ∈ ℤ, a = 0 | 2·W(B) = W(B) ≤ W(B + 0); 0·W(B) = ⊥ ≤ W(B + C) for every C | true | none |
| 2.4 Check: D = ∅ under (e) | f ≡ −1, m = −1; f ≡ 5 | hypotheses of invariance and additivity vacuous; f(B) = f(mix_∅(□(1), B))·vol_∅(B) = f(B)·1 = −1; f not ≥ 0, unlike D ≠ ∅ | true | N03 |
| 6.18(d) Check | e = 1, r = 3 | n > r/e = 3, n = 4, s = 3/4 ≤ 1, 4·3/4 = 3 | true | N02 |
| 2.4(b) comparison with WW19 | the locators | Theorem 1 p. 3 (WW19 lines 96–102); proof of (i) pp. 4–5 (lines 111–207); Ostrowski and Kestelman p. 5 (lines 204–205); case (ii) Appendix A p. 14 (lines 582–588); printed feet 3, 4, 5, 14 at lines 105, 181, 216, 596 | true | C01 |
| 2.4 Needs without `Monotone.apply_eq_mul_of_map_add` | the route of (a)–(e) | (a) `exists_nat_gt`; (b) rationals, `Nat.floor_le`, `Nat.lt_floor_add_one`; (c) (b) with 1.3(b); (d) `Finset.induction_on`, `Finset.prod_insert`; (e) (b): no step uses the Tau Ceti lemma | true | N04 |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §4 | 2.4 | same: no statement changed; the WW19 comparison locators (not filed text), the sixth Check and the *Needs:* line (the Tau Ceti lemma was a design addition) changed |
| §6 | 3.6 | same: only Checks (design additions) changed |
| §7 | 3.7 | same: only Checks (design additions) changed; the filed sentence "The separation is weak" stays |
| §18 | 6.18 | same: only a Check changed |

The Summary still opens with the filed end goal; only its tense about the planned parts changed.

## Beyond the filed text

- 3.6: a Check with the zero ring as the negative control for the support action.
- 3.7: a Check stating that, given axioms (i)–(iii), the strict form of the separation axiom is equivalent to the weak one, with its ε-argument.

## For the maintainer

- No name that other roadmaps cite changed; no section id changed.
- Ownership against open work: no construction was added, so nothing new needed an owner search. The 26 directories of `scratch/library-main.md` were read by path only; none concerns the objects this round changed (support actions, separation of boxes, the one-sided Cauchy equation).
- The review's question for the author (the IntervalArithmeticAndVerifiedEnclosures convention line) is answered above and is for the package stage.
