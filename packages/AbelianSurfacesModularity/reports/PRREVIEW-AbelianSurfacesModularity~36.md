# Review of AbelianSurfacesModularity (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `37ab830` (0 lines), so this round read the pull request's title and description against the head and ran the checks again. There is no finding. The description's entry for this roadmap holds sentence by sentence, and its count of READMEs (91) is now right. One small correction concerns the description's line on the section checker, whose counts the head has overtaken; the two format notes of the previous review stand and do not block. The ten supplier gaps inherited from `main` are deferred to the pull request that closes them, and one scope fact is left for the human reviewers.

## C01 — The description's section-checker line reports the tree of 2026-12-08; at this head the checker reports one new cycle and other totals

The second paragraph of the description reads "`check_sections.py --all`: 48 UNSECTIONED → 0 (CYCLE 0 → 0, UNRESOLVED 3188 → 3142, no new finding). After merging main on 2026-12-08 the tree has 446 unresolved and 2 cycles before and after". A reader who runs the checker to confirm the claim gets other numbers. `main` was last merged on 2026-12-16 (commit `70f8b4d`). At this head `python3 .github/scripts/check_sections.py --all` ends "10 CYCLE, 701 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED", and `--base 05dde72` (the merge base) ends "new against 05dde72 in 91 changed READMEs: 1 CYCLE, 0 UNRESOLVED, 0 HELD, 1 NO-NEEDS, 0 UNSECTIONED". The new cycle is printed for EllipticCurveModularity §R29.3.2 (its *Needs:* paragraph at line 514 of that README cites R29.4 "used by the 37a1 Check only", and the Dependencies of Layer R29.4, line 872, need Layer R29.3); the new NO-NEEDS line is IntegralLattices 7A. Neither line concerns this folder, and whether the cycle is a real one is for the review of EllipticCurveModularity.

The text that would be right gives the figures of the present merge: the date of the last merge of `main`, the totals of `--all` at the head, and what `--base` reports as new (one cycle line in EllipticCurveModularity, with a clause saying that the edge is a Check-only citation if that is the author's reading), in place of "no new finding".

## N01 — §7.1 and the supplier contracts cite the layers AG2.0 and AG2.P for facts that §AG2.0.4 and §AG2.P.2 state

Lines 841, 843 (second citation), 854, 1056, 1072 and 1196 cite "AG2.0" or "AG2.P" where the *Needs:* paragraph of §7.1 names §AG2.0.4 and §AG2.P.2. Every one resolves, and the description says that they stay layer citations; writing the section ids there would make the contracts name what the *Needs:* paragraph names.

## N02 — Untouched text: line-number locators in Layers 7–9, the library contracts and the References

Some lines give a line of a text extraction or a line number after a library file (for example "§10.2, pp. 213–214, line 9896" in §7.1, line 837, and "(lines 58 and 101)" after `Mathlib/LinearAlgebra/SymplecticGroup.lean`, line 1064). A reader of the arXiv version cannot resolve the first kind, and the second drifts with the next commit. Keep the theorem, the printed page, the declaration and the file; drop the line numbers.

## Deferred findings

- D01 — stands

## Previous findings

The previous report, of `37ab830`, had no finding (no R-numbered remark). Its other remarks, at this head:

- C01 (the description's count of READMEs changed against `main`) — repaired: the closing paragraph now reads "against `main` it changes 91 READMEs"; the diff from the merge base `05dde72` to this head touches 91 `README.md` files.
- N01 (mixed layer and section citations) — not repaired: "AG2.P" at line 841, "AG2.0" at lines 843, 854, 1056, 1072, 1196; N01 above.
- N02 (line-number locators) — not repaired: the lines stand; N02 above.
- The ten inherited "must provide" contracts (lines 1081, 1083, 1085, 1118, 1124, 1152, 1154, 1160, 1174, 1180) — not repaired: deferred (D01); the pull request that closes them is still open.

## Supplier citations of the changed section

No section changed since `37ab830`. The two citations the pull request changes against `main` were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes (line 433 of that README, "AG2.0.4 The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character, its Hodge–Tate numbers and its weight"; the folder equals the merge base) | yes | States a_τ+a_τ′=wt(χ) when τ, τ′ restrict to c-conjugate embeddings of F₀ (c=id if F₀ totally real), wt even then, and the matching with χ_v at every v∤l under geometric reciprocity. |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes (line 115, "AG2.P.2 Finite-coefficient periods, descent and geometric comparison") | yes | Finite-coefficient period functors with the commuting E-action and descent, from which the de Rham property of a direct summand of a restriction follows. |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.1, weight sentence: K₀ totally real gives 2a_τ=wt(ψ), wt even, via §AG2.0.4 | K totally real quartic; ψ=‖·‖_K; K=ℚ(2^(1/4)), K₀=ℚ(√2) | c=id, τ′=τ: a_τ+a_τ=wt at all 4 embeddings. ‖·‖: a_τ=−1, wt=−2, 2·(−1)=−2. ℚ(2^(1/4)): real pair restricts to √2↦√2, complex pair to −√2; 2a_τ=wt at each | true | none |
| §7.1, consequence: parallel exponents give finite order times a norm power | a_τ=w/2 for all τ, w even; twist by ‖·‖^(w/2), where ‖·‖^k has a_τ=−k | ψ·‖·‖^(w/2) has exponents w/2−w/2=0 at every τ, so it is trivial on the identity component: finite order | true | none |
| §7.1, last Check: quartic CM, exponents 0 and 1 on each conjugate pair | K quartic CM, K₀=K, c complex conjugation | a_τ+a_τ̄=0+1=1=wt, odd; a_τ≠wt/2, so not parallel and not excluded | true | none |

The rows of the previous review for untouched statements stand as in that review, of `37ab830`.

- Source locators checked against the text: 0 new. The folder is unchanged, so none of the 15 seeded targets (0.2, 1.1, 2.2, 2.6, 3.2, 4.7, 4.10, 4.11, 4.13, 5.2, 5.3, 6.1, 6.2, 6.6, 9.2) falls in a changed passage; they were not checked again.
- Cross-roadmap citations resolved: 2 (the rows above), and the EllipticCurves contract's "Layers 3 and 4" for the Hasse bound (line 1238), which is "3.4 The Hasse bound" (line 949 of that README) in the Layer 3 this pull request divides. Of the roadmaps this README cites, the pull request's commits since `37ab830` change AutomorphicFormsOnReductiveGroups, EllipticCurveModularity and SerreModularityByCompatibleSystems; the cited units still stand there (§§2.3–2.7, Layer R29.6, `S7/regular-compatible-systems` with Theorem 10.1(i)).
- Library declarations opened: 0 new; `Suggested.lean` has no declaration.
- Record against the merge base `05dde72`: 10 layers, none removed, retitled or added; headings 0 removed, 0 added; Lean declarations 0 removed, 0 added; 2 insertions and 2 deletions, both in §7.1 (lines 843 and 856).
- Supplier order: `depcheck: 40 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all of this folder's checks pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaborating `Suggested.lean` at this head gives no output and exit code 0; the file has no declaration, `sorry` or `set_option`, so no signature comparison or one-tactic probe applies.
- Pull request text: title and full description read against this head. The entry for this roadmap, sentence by sentence: §7.1's weight sentence (line 843) and *Needs:* paragraph (line 856) cite §AG2.0.4 and §§AG2.0.4, AG2.P.2; AG2.0 stays in §7.1's route (843) and last Check (854), in Scope and ownership (1056) and in the contract for Tau Ceti (1072); AG2.P stays in §7.1's route (841); the contract for AutomorphicGaloisRepresentationsPartII (1196) names both section titles under the layer ids; the contract for EllipticCurves (1238) cites Layer 3 for the Hasse bound. "No layer is divided" holds. The sentence that AutomorphicGaloisRepresentationsPartII is "no longer added here" holds: that folder has no change against the merge base. The closing count, 91 READMEs, holds. The checker line is C01. The description has no summary block; its generated merge-order block names #4856 and #5417 for this folder, as the heads show.
- Overlaps: #4856 and this pull request conflict only in files outside this folder; #5417 merges cleanly. No id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids. The ids two pull requests both add (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups §3A.8) are cited nowhere in this README.

Downstream use: not repeated; incremental re-review, and no statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared. Since `37ab830` the folder adds no object.

Source independence: changed passages only; 0 passages changed since `37ab830`, so none compared. Largest share of locators BCGP25, as in earlier reviews; no layer added, removed or reordered, so the contents were not compared again.

Research link: §7.1 states Boxer–Calegari–Gee–Pilloni (2025), Lemma 10.2.5, the potentially abelian case of their modularity theorems for abelian surfaces over ℚ; Layer 6 states their main theorems, built on their 2021 potential modularity paper. Rests on the README and on BCGP25 §10.2 as an earlier review read it.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text; none is cited by a passage this pull request changes.
- The description's historical counts (48 unsectioned layers before the change; 3188 → 3142 unresolved; 446 unresolved and 2 cycles on 2026-12-08) were not recomputed at the commits they describe; only the head and the merge base were run (C01).

Automatic checks set aside as false positives: a run of the checks by hand counts the pull request's other roadmap folders (105 files) as changes outside this folder; they are the pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- Scope: BCGP25, the source with the largest share of the locators, is cited as arXiv v1 (2025), a preprint; the README's References (line 1240 onward) give no journal publication for it.
