# Review of AbelianSurfacesModularity (pull request #4856 at 088efe2)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `c55486b`, so this round read the pull request's title and description against this head. They describe the change correctly: the counts (92 declarations closed, 82 new units in 23 suppliers, 26 consumer roadmaps, 48 READMEs and six Lean files) agree with the difference from the merge base, the paragraph on this roadmap's §0.3 matches its 14 changed lines, and #5059 is now described as merged. Accepted: no finding, one small correction (nine supplier gaps inherited from `main`) and one format note, both on untouched text and neither blocking. One scope fact is left for the human reviewers.

## C01 — Untouched text: README, nine supplier gaps inherited from `main`

The README still declares nine supplier gaps that it had on `main`, each as a "What … must provide" contract under `## Exact supplier contracts`: surface-residual-endomorphisms, dyadic-weight-one-change, local-neighbourhoods, genus-two-level-three-monodromy, ordinary-spherical-attachment, all-place-exterior-transfers, dyadic-selfdual-polarized-lift, ordinary-polarized-three-model and all-place-surface-comparison. The route of §0.3 still relies on the last one ("the all-place surface-comparison contract"). This pull request introduces none of them and closes a tenth. The repair for each, in a separate pull request, is the same as for the one closed here: state it in the supplier as a new section at the end of the layer named in the contract and cite it, or state it in this roadmap if it is special to it.

## N01 — Untouched text: README, Layers 7 and 9, the Mathlib and Tau Ceti contracts and the References, line-number locators

Twenty-two lines still cite a line of a text extraction (for example "BCGP25 Theorem 10.2.1 and proof, §10.2, pp. 211–212, line 9790") or give a line number after a library declaration's file ("`Mathlib/RepresentationTheory/Basic.lean` (line 48)"). A reader holding the arXiv version cannot resolve the first, and the second drifts with the next commit. Dropping the line numbers and keeping the theorem, page, declaration and file fixes both.

## Previous findings

The previous report has no finding (R). Its three remarks:

- C01 (the description treated #5059 as open) — repaired: the description now reads "#5059, on `main`, also edits four of these READMEs … `main` is merged into this pull request. In AbelianSurfacesModularity and ShimuraVarietiesPartII the two change different lines."
- C02 (nine inherited supplier gaps) — not repaired: the nine "must provide" contracts stand as on `main`; untouched text, written again as C01 above.
- N01 (line-number locators) — not repaired: 22 lines of the README still carry one; untouched text, written again as N01 above.

## Supplier citations of the changed section

No section of the folder changed since `c55486b`, so there is no new row. The eleven citations of §0.3 tabulated in the previous review were resolved again at this head (below): each cited section is present under the same id and heading.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Title and opening: "closes 92 of these declarations" | `gap:` slugs per README, merge base `cc01c42` against this head | 93 slugs gone in 27 READMEs, 0 added; 86 + 6 = 92, the 93rd (gross-volume-rationality) is said to be "not needed" | consistent | none |
| "82 new units in 23 supplier roadmaps" | sum of the New units table | 23 rows; 3+2+3+14+11+1+5+1+1+8+7+2+1+2+4+1+1+1+1+7+2+2+2 = 82 | true | none |
| "Citations in 26 consumer roadmaps" | READMEs losing a slug | 27, of which GeometricSatakeAndFusionPartII loses three by its own statements only; 27 − 1 = 26 | true | none |
| "README files (48) and six Lean files" | changed files against the merge base | 48 `README.md`, 6 `Suggested.lean`, nothing outside `TauCetiRoadmap/` | true | none |
| "7 contracts stay declared and gain one sentence"; "6 declarations closed by statements of the consumer" | slugs named in the two bullets | 1+1+1+2+1+1 = 7; 2+1+3 = 6 | true | none |
| "A gap closed by a deduction" (this roadmap, §0.3) | folder diff against the merge base | 6 insertions, 8 deletions; slugs 10 → 9; contract paragraph gone; *Needs:* gains ModularityAndLanglandsExtensions §§3.9, 3.28 and ArithmeticGaloisRepresentations §5.3 | true | none |
| §0.3 route: weight two is the case k_v = l_v = 2 of ModularityAndLanglandsExtensions §3.28 (cited by the description) | k = l = 2 | 2 ≡ 2 mod 2, 2 ≥ 2 ≥ 2; parameter φ_(2;1,0); §3.28 heading present at this head, text unchanged since `c55486b` | true | none |

The rows of the previous review for the untouched statements stand as in that review, of `c55486b`.

- Source locators checked against the text: 0 new (no passage changed; no sampled section lies in a changed or affected passage).
- Cross-roadmap citations resolved at this head: 11 (those of §0.3). ModularityAndLanglandsExtensions §§3.9, 3.26, 3.28; ArithmeticGaloisRepresentations §5.3; GSp4NonregularModularityLifting §§2.5–2.6; AutomorphicFormsOnReductiveGroups §§2.3–2.7; AutomorphicLFunctionsAndLocalFactors AL.2.4 are all present. The three of these READMEs that changed since `c55486b` changed only by additions elsewhere (ModularityAndLanglandsExtensions §3.34, AutomorphicFormsOnReductiveGroups §7.8 and list entries, two header lines of AutomorphicLFunctionsAndLocalFactors).
- Record against the merge base: 10 layers, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Supplier order: `depcheck: 28 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaboration of `Suggested.lean`: exit 0, no output; the file (45 lines) has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies.
- Overlaps: `main` differs from this head in the folder only by this pull request's 14 README lines and the generated status files. #4628 and #4629 conflict with this pull request in other folders only, and the description states those orders. No id this README cites is dropped by an open pull request; this pull request drops none of this roadmap's ids. None of the five ids that several pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17, PadicHodgeTheory §8.4, ReductiveGroupsPartII §RG2.3.8) is cited by this README: the second to merge renumbers its addition and its citations.
- Pull request text: read from the live body (51,776 characters, live head `088efe2`). One sentence about another folder was noted and left to that folder's review: the description says ShimuraVarietiesPartII §0.6 "cites a PadicHodgeTheory §8.5 that is not added", and PadicHodgeTheory at this head ends Layer 8 at §8.4.

Downstream use: not repeated; this is an incremental re-review and no statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared.

Source independence: changed passages only; 0 passages changed in the folder since `c55486b`, so none compared this round (the previous review compared 4 passages with 2 sources, none shared). Largest share BCGP25, 172 of 203 source-key mentions. No layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text. None lies in a changed or affected passage.

## Source issues

- **Misprint** in BCGP25 at §1.8.22, p. 15: the source says the Galois representations of a non-general-type π are reducible for regular algebraic π; it should be for weights `k_v ≥ l_v ≥ 2`, as the cited BCGP21 Lemma 2.9.1 states and the paper's weight-two use needs; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with 172 of 203 source-key mentions, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.
