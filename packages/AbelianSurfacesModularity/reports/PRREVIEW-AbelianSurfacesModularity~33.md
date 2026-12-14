# Review of AbelianSurfacesModularity (pull request #4629 at 58e8cbd)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `f4a0a3a` (0 lines), so this round read the pull request's title and description against the head and ran the checks again. There is no finding and no small correction: the description now has an entry for this roadmap, and every sentence of it holds at this head. The two format notes of the previous review stand and do not block; the ten supplier gaps inherited from `main` are deferred to the pull request that closes them. One scope fact is left for the human reviewers.

## N01 — §7.1 and the supplier contracts cite the layers AG2.0 and AG2.P for facts that §AG2.0.4 and §AG2.P.2 state

Lines 841, 843 (second citation), 854, 1056, 1072 and 1196 cite "AG2.0" or "AG2.P" where the *Needs:* paragraph of §7.1 names §AG2.0.4 and §AG2.P.2. Every one resolves, and the description now says that they stay layer citations; writing the section ids there would make the contracts name what the *Needs:* paragraph names.

## N02 — Untouched text: line-number locators in Layers 7–9, the library contracts and the References

Some lines give a line of a text extraction or a line number after a library file (for example "§10.2, pp. 213–214, line 9896" in §7.1, and "`Mathlib/LinearAlgebra/SymplecticGroup.lean` (lines 58 and 101)"). A reader of the arXiv version cannot resolve the first kind, and the second drifts with the next commit. Keep the theorem, the printed page, the declaration and the file; drop the line numbers.

## Deferred findings

- D01 — stands

## Previous findings

The previous report, of `f4a0a3a`, had no finding (no R-numbered remark). Its non-blocking remarks, at this head:

- C01 (the description's rule for citations had no entry for this folder) — repaired: the description's entry "AbelianSurfacesModularity: no layer is divided. …" names the two changed passages of §7.1 and each citation that stays a layer citation.
- C02 (ten inherited "must provide" contracts) — not repaired: deferred (D01).
- N01 (mixed layer and section citations) — not repaired: "AG2.P" at line 841, "AG2.0" at lines 843, 854, 1056, 1072, 1196; N01 above.
- N02 (line-number locators) — not repaired: the lines stand; N02 above.

## Supplier citations of the changed section

No section changed since `f4a0a3a`. The two citations the pull request changes against `main` were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes (heading "AG2.0.4 The l-adic character … its Hodge–Tate numbers and its weight"; that folder is unchanged by this pull request) | yes | States a_τ+a_τ′=wt(χ) when τ, τ′ restrict to c-conjugate embeddings of F₀ (c=id if F₀ totally real), wt even then, and the matching at every v∤l under geometric reciprocity. |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes (heading "AG2.P.2 Finite-coefficient periods, descent and geometric comparison") | yes | Finite-coefficient periods and descent: the de Rham property after restriction and on a direct summand, as the earlier reviews read it. |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.1, weight sentence: K₀ totally real gives 2a_τ=wt(ψ), wt even, via §AG2.0.4 | K totally real quartic; K=ℚ(2^(1/4)), K₀=ℚ(√2); ψ=‖·‖_K | Totally real: τ′=τ, c=id, so a_τ+a_τ=wt at all 4 embeddings. ℚ(2^(1/4)): the two real embeddings share √2↦√2, so a₁+a₂=wt and 2a₁=wt. ‖·‖: a_τ=−1, wt=−2 | true | none |
| §7.1, last Check: quartic CM, exponents 0 and 1 on each conjugate pair | K quartic CM, K₀=K, c complex conjugation | a_τ+a_τ̄=0+1=1=wt, odd, a_τ≠wt/2: not parallel, so not finite order times a norm power | true | none |

The rows of the previous review for untouched statements stand as in that review, of `f4a0a3a`.

- Source locators checked against the text: 0 new. The folder is unchanged, so none of the 15 seeded targets (0.2, 0.3, 1.4, 2.2, 2.3, 4.1, 4.3, 4.7, 4.8, 4.13, 6.1, 6.5, 8.1, 9.2, 9.4) falls in a changed passage; they were not checked again.
- Cross-roadmap citations resolved: 2 (the rows above), in AutomorphicGaloisRepresentationsPartII at this head, which equals `main` for that folder; and the EllipticCurves contract's "Layers 3 and 4" for the Hasse bound, which is §3.4 of the Layer 3 this pull request divides.
- Library declarations opened: 0 new; `Suggested.lean` has no declaration.
- Record against the merge base: 10 layers, none removed, retitled or added; headings 0 removed, 0 added; Lean declarations 0 removed, 0 added; 2 insertions and 2 deletions, both in §7.1.
- Supplier order: `depcheck: 26 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaborating `Suggested.lean` at this head gives no output and exit code 0; the file has no declaration, `sorry` or `set_option`, so no signature comparison or one-tactic probe applies.
- Pull request text: title and description read against this head. The entry for this roadmap was checked sentence by sentence: §7.1's weight sentence (line 843) and *Needs:* paragraph (line 856) cite §AG2.0.4 and §§AG2.0.4, AG2.P.2; AG2.0 stays in §7.1's route (843) and last Check (854), in Scope and ownership (1056) and in the contract for Tau Ceti (1072); AG2.P stays in §7.1's route (841); the contract for AutomorphicGaloisRepresentationsPartII (1196) names both section titles under the layer ids; the contract for EllipticCurves cites Layer 3 for the Hasse bound. "against `main` it changes 87 READMEs" holds (87 `README.md` files). The shared-folders list names #4856 and #5417 for this folder, with the rule that the second to merge is rebased. The description has no summary block.
- Overlaps: #4856 conflicts with this pull request only in ExcursionOperatorsAndSpectralActionPartII and IgusaVarietiesAndTorsionConcentrationPartII, outside this folder; #5417 merges cleanly. No id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids.

Downstream use: not repeated; incremental re-review, and no statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared. Since `f4a0a3a` the folder adds no object.

Source independence: changed passages only; 0 passages changed since `f4a0a3a`, so none compared. Largest share of locators BCGP25, as in earlier reviews; no layer added, removed or reordered, so the contents were not compared again.

Research link: §7.1 states Boxer–Calegari–Gee–Pilloni (2025), Lemma 10.2.5, the potentially abelian case of their modularity theorems for abelian surfaces over ℚ; Layer 6 states their main theorems, built on their 2021 potential modularity paper. Rests on the README and on BCGP25 §10.2 as an earlier review read it.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text; none is cited by a passage this pull request changes.

## Source issues

- none

## For the human reviewers

- Scope: BCGP25, the source with the largest share of the locators, is cited as arXiv v1 (2025), a preprint; the README's References (line 1240 onward) give no journal publication for it.
