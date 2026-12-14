# Review of CrystallineCohomology (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 52 lines changed since `a2703e5`. They lie only in the two generated progress files of the folder (`STATUS.md` and `PROGRESS.md`), which came in by merging main and are identical to main's; the README and `Suggested.lean` did not change, so no statement, citation or Lean declaration changed. The title and description say nothing of this roadmap that the head contradicts. Accepted; no finding, no small correction, one format note carried over from the previous review, and nothing is left for a human to decide.

## N01 — One *Needs:* line names a layer of SchemeAndStackFoundations where it could name the sections

In the *Needs:* line of *Proper smooth crystalline Gysin maps* (Layer CR.3, lines 7544–7546) the item reads "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, …; *Tor-independent base change for quasi-coherent complexes*)". The two italic titles are not headings of that roadmap, so a reader searches a long layer for them. The statements are in its §2.18 and §2.19; citing §§2.18–2.19 here would match the way Layers CR.2 and CR.3 already cite §2.18.

## Previous findings

The previous review, of `a2703e5`, had no finding and no small correction. Its one format note is unchanged at this head (the README is unchanged) and is written again as N01.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| `STATUS.md`, next steps (generated; the only changed text that cites a roadmap) | DerivedDeRhamCohomology §PD.6 | yes: `### PD.6 Divided power envelopes` in `TauCetiRoadmap/DerivedDeRhamCohomology/README.md` | yes: PD envelopes and pushouts of PD rings, which CR.1.1 uses for fibre products of PD thickenings | a supplier already (README CR.1.1 cites it); no new edge |
| CR.7.4 (*Needs:*; the pull request's addition, unchanged this round) | AdicSpacesPartIII Layer R2 | yes | yes: the rigid generic fibre of `Spf R` | as in the previous review |

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| CR.7.4, Check that the horizontal basis needs Frobenius (the statement the description's sentence on this folder rests on; the diff changes no statement) | R = W[[t]], ∇e = p·t^(p²−1)e⊗dt; p = 2, 3 | f = exp(−t^(p²)/p) converges iff \|t\|^(p²) < p^(−1−1/(p−1)): radius p^(−1/(p(p−1))); p = 2: 2^(−1/2); p = 3: 3^(−1/6) < 1 / README: same | holds |
| `STATUS.md` coverage against the pinned Tau Ceti | pin `f98bd9c` against the file's `51781f9` | pin has `DieudonneComplex/{Basic,Completion,Saturated}.lean` and `Verschiebung/`, no `Strict.lean`, no `AlgebraicGeometry/DividedPowerScheme/` / STATUS names both as proved at `51781f9` | consistent: newer than the pin, so no README item must name them yet |

The rows for the other statements stand as in the previous review, of `a2703e5`; no statement changed.

- Folder change since `a2703e5`: `STATUS.md` (45 lines) and `PROGRESS.md` (7 lines), both byte-identical to main's at this head; `README.md` and `Suggested.lean` unchanged. Against the merge base `72435ad` the folder's change is still 98 insertions and 2 deletions in the README (§CR.7.4 and its three list lines); 7 layer ids kept, none removed or retitled; no Lean declaration added, removed or restated.
- Pull request text, read in full at its present state: title and opening "149" = 128 citations + 21 consumer statements; "51 README files and eight Lean files" matches the diff against the merge base (51 `README.md`, 8 `Suggested.lean`, none of the Lean files this folder's); the table of new units lists "CrystallineCohomology: §CR.7.4", which is the one heading the head adds; "ShimuraCompactifications … §CR.5.3 … for §7.36" resolves (`### CR.5.3 The log crystalline site and its crystals`; cited at lines 3249, 3297 and 4974 of that README); the sentence on ShimuraVarietiesPartII §0.6 holds as in the previous review (its §0.5 cites §§CR.7.3 and CR.7.4, its §0.6 cites §CR.7.1). The description's list of other pull requests names the one other open revision of this folder.
- Files outside the folder: the diff against the merge base holds only `README.md` and `Suggested.lean` files of the 51 roadmap folders the pull request names as its own; the files listed as changed since `a2703e5` outside the folder are main's, brought in by the merge.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No id this README cites is dropped by an open pull request or defined only by an open revision; this pull request drops no id of this roadmap; a trial merge of this head with the head of the other open revision of this folder is clean.
- Supplier order: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: all passed (the bare `import Mathlib` is a note, not a remark; run for one folder, the check of changes outside the folder lists the pull request's other folders, which are its own). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; the file is unchanged, so the one-tactic probe was not repeated.
- Sources: no passage of the README changed, so no locator was opened; the 15 seeded sample targets all lie in text unchanged since the reviews that read them.
- Source independence: 0 passages compared with 0 sources (changed passages only: the change is two generated files that cite no source text); largest share and contents as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

## Not verifiable

- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled and not held (as in the previous reviews; not reopened).
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the reference entry for Kisin–Madapusi Pera–Shin: the author PDF's text prints neither (as in the previous reviews).
- The Tau Ceti declarations that the generated `STATUS.md` and `PROGRESS.md` link at `51781f9`: that commit is newer than the pinned Tau Ceti, so they were not opened.

## Source issues

- none

## For the human reviewers

- none
