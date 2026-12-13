# Review of CrystallineCohomology (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `49e29ba` (0 lines), so this round read the pull request's title and description, as they stand now, against the folder's change and against this head. Every sentence that concerns this roadmap holds: the new unit is §CR.7.4, the other changes to the folder are three entries in its own lists, nothing is removed or renumbered, and the counts of the title and the table agree with the diff. Accepted; no finding, no small correction, no format note, and nothing is left for a human to decide.

## Previous findings

The previous review, of `49e29ba`, had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| §CR.7.4 statement (the unit the description's table names), s = s′ | K = K′ = L | τ_(s,s) = identity (transport along a horizontal basis from s to s) / (β_s)⁻¹∘β_s = identity | holds |
| §CR.7.4 statement, cocycle | three points s, s′, s″, common L | τ_(s′,s″)∘τ_(s,s′) = τ_(s,s″) (horizontal basis) / (β_s″)⁻¹β_s′·(β_s′)⁻¹β_s = (β_s″)⁻¹β_s | holds |
| §CR.7.4 statement, n = 0 | R = W, K ≠ K′ | no connection, τ the canonical base-change identification / β_s = K⊗β_W, composite the same map | holds |

The rows for the other statements stand as in the previous review, of `49e29ba`; no statement changed.

- Folder change since `49e29ba`: 0 lines; against the merge base `2c00ae5` it is still 98 insertions and 2 deletions in `TauCetiRoadmap/CrystallineCohomology/README.md`: the unit §CR.7.4 after §CR.7.3, one sentence appended to the Layer CR.7 Dependencies line, one sentence appended to the consumers entry, one reference entry. The two deleted lines are those two list lines, each kept word for word with the sentence at its end. 7 layer ids kept, none removed or retitled; no Lean declaration added, removed or restated.
- Pull request text, read in full at this head (not only the quoted part). Title: 113 = 95 citations + 18 consumer statements, as the description's bullets give. Table of new units: 26 rows, summing to 85 (recounted row by row), with the row "CrystallineCohomology | §CR.7.4". "No existing statement of a supplier is moved or renumbered" and "entries added to their own lists, reference-list entries for sources the new units cite" describe this folder's change exactly. "README files (51) and seven Lean files": the diff against `main` has 51 README files and 7 Lean files, none of the Lean files this folder's, nothing outside the roadmap folders. No headline theorem, declaration, section or supplier of this folder is removed, and none is left unstated.
- Sentences about this roadmap in other folders' paragraphs, checked at this head: ShimuraVarietiesPartII §0.5 cites §§CR.7.3 and CR.7.4 in its needs line and its contract describes §CR.7.4 with the unit's hypotheses; its §0.6 states the Kisin–Madapusi Pera–Shin Corollary A.7 statement itself and the head holds no gap token naming this roadmap (main: present); ShimuraCompactifications cites §CR.5.3 for §7.36 in its text, its needs line and a supplier-contract entry, and does not cite this roadmap on `main`, so "cited for the first time" is right.
- The six commits since `49e29ba` change ArithmeticLocallySymmetricSpaces, AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, GeometricSatakeAndFusionPartII, ModularityAndLanglandsExtensions and ShimuraData only; none cites or changes a section of this roadmap.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap. The open revisions that also touch this README do not conflict with this head in it.
- Supplier order: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`; no upward or cyclic edge. Automatic checks on this folder: all passed (the one note, the bare `import Mathlib`, is not a remark). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; the three elaborated signatures are those the previous review compared with the README, so the one-tactic probe was not repeated.
- Sources: the diff adds or changes no passage, so no locator was opened this round; the 15 seeded sample targets all lie in text unchanged since the reviews that read them.
- Source independence: 0 passages compared (changed passages only; the folder has no changed passage since `49e29ba`); largest share and contents as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

## Not verifiable

- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled and not held (as in the previous review; not reopened).
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the reference entry for Kisin–Madapusi Pera–Shin: the author PDF's text prints neither (as in the previous review).

## Source issues

- none

## For the human reviewers

- none
