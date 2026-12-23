# Repair report: FIX-DESIGN-PressureLawsAndTaggedPacketsPartIV~2

Review answered: REV-DESIGN-PressureLawsAndTaggedPacketsPartIV (review of ee1f66d: one finding F01, five small corrections C01–C05, one format note N01). Files changed: `packages/PressureLawsAndTaggedPacketsPartIV/design/README.md` and `design/plan.json`; `sources.toml` unchanged.

## F01 (P2) — not actionable in this package: placing this roadmap after PressureLawsAndTaggedPacketsPartIII is the intake's merge-order decision, which waits for Parts II and III to enter the merge order; no citation form gives the dependency check those edges before that, and the present form gives them after it

No edit. Every Part II/III citation keeps the full roadmap name before each id. Signing them adds no dependency edge now or after admission, and adds 24 blocking UNRESOLVED lines to the section check (evidence below). When Parts II and III have a roadmap pull request, the citations can be signed with no other change.

## Evidence for F01

The finding has two parts. The first says the missing sign is why both edges go unread and the roadmap lands before its suppliers. The second asks for the sign and for a sentence on placement in Layer 2's Dependencies. I tested each part on scratch copies, leaving the merge order and the tools untouched:

| README | merge order | dependency check | section check |
| --- | --- | --- | --- |
| as reviewed (bare `PressureLawsAndTaggedPacketsPartIII 4.9`) | board ORDER.txt | 91 roadmaps, 379 edges, 0 problems; placed after ArithmeticTensorProductFormulaPartII | 0 findings |
| all 52 Part II/III ids signed (`PressureLawsAndTaggedPacketsPartIII §4.9`) | board ORDER.txt | 91 roadmaps, 379 edges, 0 problems; placed after ArithmeticTensorProductFormulaPartII | 24 findings, every one `UNRESOLVED: … PressureLawsAndTaggedPacketsPartII §1.2: no roadmap has that name` and the like (Needs lines of 2.2, 2.3, 2.12, 3.6, 3.7, 4.9, 4.12, 5.11) |
| as reviewed (bare) | ORDER.txt with Parts II and III appended | 91 roadmaps, 381 edges, 0 problems; **placed after PressureLawsAndTaggedPacketsPartIII** | — |
| signed | ORDER.txt with Parts II and III appended | 91 roadmaps, 381 edges, 0 problems; placed after PressureLawsAndTaggedPacketsPartIII | — |

- **Placement.** The dependency check misses Parts II and III because neither is on main, in the merge order or in a roadmap pull request. `roadmaps list` shows none. Each is only a board design under review (board pull requests "[Design] PressureLawsAndTaggedPacketsPartII/III: submission"). The citation form is not the cause. Once both names enter the merge order, the present citations give the two edges and the check places this roadmap after Part III, with no edit.
- **Reading.** I ran the worker's copy of the content repository's reader (`citereader.read_citations` with `drop_ambiguous`), with Parts II and III added to the known names. On the present README it keeps exactly the ten ids it keeps on the signed copy: Part II 1.2, 1.3 and 1.13; Part III 1.1, 1.2, 1.3, 3.6, 3.7, 3.8 and 4.9. It drops none, although this roadmap has its own 1.1, 3.6 and 3.7. The reason is that every id directly follows the full roadmap name, so the reader takes it as the first id of that roadmap's citation, never as an id of a list. The worker's sign check (`depgraph.sign_problems`) finds 0 problems in either form. A reader sees the full name before every id too, so no id reads as one of this roadmap's own.
- **What the sign would cost.** The section check marks UNRESOLVED as blocking, and the brief counts such a line as a defect of the README. Signing would add 24 of them now, and nothing in the README could clear them until Parts II and III have roadmap pull requests.
- **The placement sentence.** A Dependencies paragraph is read as a list of needs. "This roadmap is to be placed after …" is a merge-order instruction, not a need, and is process text that a README does not carry. The Dependencies of Layers 2–5 already name every Part II and Part III section used.
- **Ids at the suppliers' heads.** All the cited ids exist with what is used. Part II design (board head 034c948): ### 1.2 Configurations, ### 1.3 The cost class, ### 1.13 Modular comparison and modular prices of a scene. Part III design (board head 311b7cd): ### 1.1, 1.2, 1.3, 3.6, 3.7, 3.8 and 4.9. Clause checks: 1.1(c) is compactness of realizable functions; 3.6(a)–(b) give Frobenius elements and residue places; 3.7 sets c(i, i) = 0 and the overlaps.
- **Family practice.** The Part III design cites Part II in this same form. PressureLawsAndTaggedPacketsPartIX, accepted and in the merge order, cites the board-only Parts V–VIII the same way.

## C01 (small correction) — applied

3.6(a) route: the nodes (0, σ) and (j, Frob_v^j σ) are distinct only for j ≠ 0; added for j = 0: they coincide (c(i, i) = 0), so a tag of order m ≥ 1 gives 0, m = 0 the bound 1 (Shadow.lean, `norm_shift`). Check: "for j < 0", plus j = 0; plan test updated.

## C02 (small correction) — applied

1.1(o) now cites PressureLawsAndTaggedPackets §1.6 for reflexivity, S ≤ S + T, pull-backs and lower depths, then states the rest. 1.1(a) (Q ≥ 0) and 1.1(f) (ent ≥ 0, e ≥ 0) cite its §1.8. The routes of (a) and (f), Scope, the §§1.6–1.8 contract and plan targets 1.1o, 1.1a, 1.1f follow.

## C03 (small correction) — applied (the second repair offered: dropped from the plan)

Removed the plan prerequisite `roadmap:AnalyticNumberTheoryPartI §0.8` of 3.4b and its supplier entry. The README's second route of 3.4(b) is now a "Compared, not used" sentence, listed under Scope's comparisons and "Compared only". 3.4 keeps the filed route and needs (the prime number theorem alone).

## C04 (small correction) — applied (the second repair offered: the width carried by a linear isometry)

The addition keeps the filed V and defines its width as gaussianWidth of §3.1 carried by a linear isometry ι : V → ℝⁿ, independent of ι since ι carries γ to the standard Gaussian (Mathlib `ProbabilityTheory.stdGaussian_map`). The §3.1 contract says ℝⁿ; plan gap detail updated; 5.10(e) applies it on Mom.

## C05 (small correction) — applied

Summary: "which build packet estimates on these instances" → "which are planned to build packet estimates on these instances".

## N01 (format note) — applied

Conventions: "The filed text … numbers" → "Other parts of the family cite the sections of this roadmap as §1–§11"; column "Filed" → "Cited as"; no "filed"/"added" clause words. 2.2: "The clause that the other parts cite as §2(b)". 5.10 status: parenthesis removed; the T2 status along the library's route kept, with its two locators.

## Questions for the author

- **5.11 and the choice of A.** 5.11 now says "K a sector, A any set of forms that cuts it out as in 5.10 (the library fixes one such A), normals(K) being those of A". The library's A comes from `Classical.choose` of `Poly` (Faces.lean, `faces`), and its proofs use only the defining property, so they hold for every A. I checked a redundant form (below). The plan hypothesis of 5.11 matches.
- **The sign.** See F01 and the evidence above.

## Adversarial pass (statements added or changed this round)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) Q ≥ 0, cited from §1.8 | derivation from the base laws; one desk with s = 0, t = exact(1, id) | 0 ≤ t + reveals(s) gives Q(v, s, 0) = 0 ≤ Q(v, s, t); Q = 1·e = e ≥ 0 | the base bullet gives it, with no extra hypothesis | marked cited |
| 1.1(f) ent ≥ 0 and e ≥ 0, cited | e(x) = ent of the identity of one desk (base §1.7) | e = ent(id) ≥ 0 | instance of the base bullet | marked cited |
| 1.1(o) split into cited and stated parts | exact(1, id) ≤ exact(2, id) on ℤ/3; the ℤ/3 indicator Check | the read at depth 2 determines id at depth 1 (lower depths); indicator: f(1 − 1) = 1 ≠ f(1 − 2) = 0 while f(1) = f(2) | unchanged facts | none beyond the marking |
| 3.4(b) comparison with AnalyticNumberTheoryPartI §0.8 | window (t, t + log 2], t = log 10⁶ | Σ (log p)/p = 0.693293 against log 2 = 0.693147, error 0.000146 ≤ 1/(2 log 2·10⁶) + 1/(2 log 10⁶) = 0.070653 | consistent; not used by the route | demoted to comparison |
| 3.6(a) at j = 0, −1, 2 | Part III 3.7 mesh witness p = 3, μ = (log 3/2)·3^(−4), e_j = 2·3^(4−j) | j = −1: overlap e_0 = 162, e_0·μ = 1.098612 = toll, bound at m = 1 is 1/3. j = 0: nodes equal, c(i, i) = 0; m ≥ 1 gives 0 ≤ 1/3 and m = 0 gives the bound 1. j = 2: e_2 = 18, e_2·μ = 0.122068 = toll, bound 0.885088 | statement unchanged and true; the route needed the j = 0 case | route and Check reworded |
| Addition: width on V by a linear isometry | V = ℝ², X = {0, e}, ι any rotation; N empty; N = {e} | ∫ max(0, ⟨q, e⟩) dγ = 0.398942 for every ι (stdGaussian_map); N empty: both sides gw(U′) − gw(U); gw({t·e, 0}) = t/√(2π) | independent of ι; limits as before | V kept, transport stated |
| 5.10(e) on Mom through the addition | ι empty: Mom = ℝ, normal −e₁, U = {0}, V = {0, p_∗} | gw({−t, 0, 1}) − gw({−t, 0}) = E[g; g > 0] = 0.398942; times √(2π) gives 1 = mass of the one sector | agrees with 5.10(b) and the Check *No slopes* | wording only |
| 5.11 for any A | K = [−1, 1], A₁ = {p₁ − p_∗, −p₁ − p_∗}, A₂ = A₁ ∪ {p₁ − 2p_∗} | extra normal (−2, 1): on p_∗ > 0, p₁ < p_∗ implies p₁ < 2p_∗, so the chamber is unchanged and weight = 1/√2 = 0.707107 for both; e_x = 0.490129 on two labels for both | holds for each A with its own normals | clause added |

## Dependency check

On the final README:

```
candidate: PressureLawsAndTaggedPacketsPartIV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 91 roadmaps, 378 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The README as reviewed gives 379 edges on the same board state. The one edge fewer is AnalyticNumberTheoryPartI (on main), which C03 turned into a comparison. The placement still misses Parts II and III (F01).

## Section check

On the final README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); MetricUltraproductsOfNormedRings (#7675 at 7fcc237); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against e335bcb5a91d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- `design.validate_plan` gives `[]`, and the design summary is unchanged: 5 layers, 13 targets, 28 tests, 2 gaps (2 for suppliers). plan.json is still `indent=1` with no trailing newline (round-trip identical).
- No Suggested.lean exists at the design stage, so no elaboration and no `#check` were run. The one new library name, `ProbabilityTheory.stdGaussian_map`, is at the pinned Mathlib in `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean` (a linear isometry equivalence maps `stdGaussian E` to `stdGaussian F`).
- Ownership: no new object. AnalyticNumberTheoryPartI §0.8 (on main) is now a comparison. LowRankRandomizedAndTensorApproximation §3.1 (on main) was re-read: its gaussianWidth lives on ℝⁿ.
- No new source, and no references request.

## For the maintainer

- **Placement.** Once the designs of PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII are accepted and inserted in the merge order, the intake's dependency check places this roadmap after Part III from the present citations (simulation above). This holds as long as this roadmap is inserted after them. While it is in the merge order and they are not, the check cannot see the edge. Inserting it now would therefore put it ahead of both suppliers, as happened with PressureLawsAndTaggedPacketsPartIX against Parts V–VIII.
- **Signing.** When Parts II and III have roadmap pull requests, signing every Part II/III citation (`PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3`) is mechanical, and then the section check reads them at those heads.
- No name or id that other roadmaps cite changed.

## Beyond the filed text

- 5.11: K with any set A of forms that cuts it out (the library's A among them).
- The addition to LowRankRandomizedAndTensorApproximation states how the width is carried to V (a linear isometry onto ℝⁿ).
- 3.4(b): the comparison with AnalyticNumberTheoryPartI §0.8, which was a second route before.

## Doubts about the filed text

None new.

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| §1(a) | 1.1(a) | Q ≥ 0 cited: PressureLawsAndTaggedPackets §1.8 (the same statement); the rest same |
| §1(f) | 1.1(f) | ent ≥ 0 and e ≥ 0 cited: PressureLawsAndTaggedPackets §1.8 (the same statements); the rest same |
| §1, route (the calculus of ≤) | 1.1(o) | reflexivity, S ≤ S + T, pull-backs and lower depths cited: PressureLawsAndTaggedPackets §1.6; the rest reworded as before |
| §2(b) | 2.12(a) | moved, as before; only the pointer sentence in 2.2 was reworded (N01) |
| §4(b) | 3.4(b) | same; the filed route and needs kept, and the design's second route is now a comparison |
| §6(a) | 3.6(a) | same statement; the route and Check now treat j = 0 separately (C01) |
| §10(b), status of the bounds on c | 5.10 status line | same: T2 along the library's route, carried beside the T1 route through (g) |
| §10, addition to LowRankRandomizedAndTensorApproximation | Exact supplier contracts, the section added to LowRankRandomizedAndTensorApproximation Layer 3 | reworded: V kept as filed, and the width on V defined through a linear isometry onto ℝⁿ (C04) |
| §11 | 5.11 | reworded: any A that cuts K out, the library's (filed) A among them |
