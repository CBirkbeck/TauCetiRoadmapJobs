# Review of AbelianSurfacesModularity (pull request #4856 at 7b11bca)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `cb1d41f`, so this round reads the pull request's title and description against the head. Their counts and their note on this roadmap (the gap closed by a deduction in §0.3) agree with the head. One small correction: the description gives the order against every other pull request it shares files with except #5059, which also edits this README (on other lines, merging cleanly) and conflicts with this pull request in two other READMEs. Accepted; no finding, one small correction and one format note on untouched text, neither blocking. One scope fact is left for the human reviewers.

## C01 — The description does not name #5059, which edits this README and conflicts with this pull request in two others

The description lists, pull request by pull request, which of its READMEs another open pull request also edits and what happens at the second merge, but #5059 (Close 26 declared supplier gaps of the Shimura variety, modular curve and function-field roadmaps) is absent, so a reader merging either one has no stated order. Merging each README of #5059's head with this head, from `main` as the common base, gives:

- AbelianSurfacesModularity: no conflict. #5059 replaces the prime-to-level monodromy contract by ShimuraVarieties §8.24 in the *Needs:* line of §4.8 and in the ShimuraVarieties contract; this pull request changes §0.3, the Scope and ownership paragraph and three other contracts.
- ExcursionOperatorsAndSpectralActionPartII: conflicts on six lines (*Needs:* and dependency lines), where #5059 cites BunGAndNewtonStrata §§1.46, 1.48 and 1.49 in place of `gap:weight-fibre-classes` and `gap:basic-levi-lift`, and this pull request cites EndoscopicTransferAndUnitaryTraceComparison §2.18 in place of `gap:elliptic-torus-representatives` and adds SmoothRepresentationsOfLocalGroups §SR.3a.1.
- ExoticMonoidalStructuresAndAbstractAutomorphicity: conflicts in three places, where #5059 cites FunctionFieldArithmetic §7.7 (and extends the FunctionFieldArithmetic ownership list), and this pull request cites GL2AutomorphicRepresentationsAndTransfer §§R16.2.14–R16.2.15 and AutomorphicLFunctionsAndLocalFactors AL.3.4.4.

A bullet beside the others would do, for example: "#5059 also edits three of these READMEs. In AbelianSurfacesModularity the edits are on different lines and merge. In ExcursionOperatorsAndSpectralActionPartII and ExoticMonoidalStructuresAndAbstractAutomorphicity both rewrite the same *Needs:*, dependency and ownership lines for different gaps; whichever merges second gets `main` merged in and keeps both citations on each line."

## N01 — Untouched text: README, source parentheses throughout and the Mathlib contract, line-number locators

The source parentheses cite a line of a text extraction (for example "BCGP25 Remark 1.8.26, §1.8.24, p. 16, line 758"), which a reader holding the arXiv version cannot resolve, and the Mathlib contract gives library line numbers after declaration names. Dropping the line numbers and keeping the theorem, page, declaration and file fixes both.

## Previous findings

The previous report has no finding (R); its one remark is accounted for here.

- N01 (line-number locators) — not repaired: untouched text, e.g. "BCGP25 Remark 1.8.26, §1.8.24, p. 16, line 758"; written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 (cited by the description's note "A gap closed by a deduction"): weight two is the case `k_v = l_v = 2` of ModularityAndLanglandsExtensions §3.28 | k = l = 2 against §3.28's hypotheses `k ≡ l mod 2`, `k ≥ l ≥ 2` | 2 ≡ 2; 2 ≥ 2 ≥ 2; parameter φ_(2;k−1,l−2) = φ_(2;1,0), the one §0.3 names | true | none |
| §0.3 (3): Λ(s) = ±Λ(2 − s) with Γ_ℂ(s)² | weight of H¹(A), degree 4 | motivic weight 1: centre (1+1)/2 = 1, so s ↔ 2 − s; Hodge numbers h^(1,0) = h^(0,1) = 2 give Γ_ℂ(s)², degree 2·2 = 4 | true | none |
| Description: "closes 54 of these declarations", "Citations in 26 consumer roadmaps", "README files (37) and three Lean files" | `gap:` slugs per README, merge base `b1afaa5` against head | 54 slugs gone, in 26 READMEs, 0 added; 37 README files and 3 `Suggested.lean` files changed, none outside the pull request's folders | true | none |
| Description: the contract `gap:forward-singular-spin-transfer` is removed and §0.3's Needs line and two contracts name the sections | folder diff against the merge base | 14 lines (6 insertions, 8 deletions): Needs line gains ModularityAndLanglandsExtensions §§3.9, 3.26, 3.28 and ArithmeticGaloisRepresentations §5.3; contract paragraph deleted; 11 gap contracts remain | true | none |

The rows for statements this round does not touch stand as in the previous review, of `cb1d41f`.

- Change since the previous review: 0 lines in the folder. Outside it, three commits change GL2ModularityLiftingPartII, LevelOneAutomorphicFormsForClassicalGroups and ReductiveGroupsPartIII (README and `Suggested.lean`), all folders of this pull request; none of them is a supplier section this README cites.
- Pull request text against the head: title and description read in full from the live body (the quoted copy is cut at 20,000 characters and is a prefix of it). The description's paragraphs on the three commits since `cb1d41f` (ReductiveGroupsPartIII *In Tau Ceti:* lines and the dropped `sorry`; LevelOne §9B.6; the last clause of `gap:rational-minimal-conditions`) are present. The description says the merge order puts EndoscopicTransferAndUnitaryTraceComparison before ModularityAndLanglandsExtensions: lines 161 and 270 of the merge order.
- Cross-roadmap citations resolved at this head: ModularityAndLanglandsExtensions §§3.9, 3.26, 3.28; ArithmeticGaloisRepresentations §5.3; GSp4NonregularModularityLifting §§2.5–2.6. None of those READMEs changed since `cb1d41f`.
- Overlaps: #5059 edits this README on two lines disjoint from this pull request's (three-way merge from `main`: clean); its conflicts in ExcursionOperatorsAndSpectralActionPartII (6) and ExoticMonoidalStructuresAndAbstractAutomorphicity (3) were reproduced (C01). #4628 and #4629 conflict in other folders only and the description states those orders. No id this README cites is dropped by an open pull request; this pull request drops none of this roadmap's ids.
- Supplier order: `depcheck: 34 roadmaps, 185 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaboration of `Suggested.lean`: exit 0, no output; the file (45 lines) has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies.
- Seeded sample: no sampled section lies in a changed passage (there is none); source locators re-checked this round: 0.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round. Largest share: BCGP25, 171 of 202 source-key mentions as counted in the earlier review. No layer added, removed or reordered, so the contents were not compared again (previous result: independent).

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text. None lies in a changed or affected passage.

## Source issues

- **Misprint** in BCGP25 at §1.8.22, p. 15: the source says the Galois representations of a non-general-type π are reducible for regular algebraic π; it should be for weights `k_v ≥ l_v ≥ 2`, which the cited BCGP21 Lemma 2.9.1 covers and the paper's weight-two use needs; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with 171 of 202 source-key mentions, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.
