# Review of CrystallineCohomology (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `bdfdddf`: the folder is byte-identical to the one the previous review accepted, so no statement, citation or Lean declaration changed. This round read the pull request's title and description, in full, against the head: every sentence that bears on this roadmap holds, and the counts they give agree with the change. Accepted; no finding, no small correction, one format note carried over from the previous review, and nothing is left for a human to decide.

## N01 — One *Needs:* line names a layer of SchemeAndStackFoundations where it could name the sections

In the *Needs:* line of *Proper smooth crystalline Gysin maps* (Layer CR.3:duality, lines 7544–7546) the item reads "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, …; *Tor-independent base change for quasi-coherent complexes*)". The two italic titles are not headings of that roadmap, so a reader searches a long layer for them. The statements are in its §2.18 and §2.19; citing §§2.18–2.19 here would match the way Layers CR.2 and CR.3 already cite §2.18.

## Previous findings

The previous review, of `bdfdddf`, had no finding and no small correction. Its one format note concerns text that is unchanged at this head and is written again as N01.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.7.4 (*Needs:*; the pull request's addition to this folder, unchanged this round) | AdicSpacesPartIII Layer R2 | yes: `## Layer R2: formal schemes, generic fibres and Hasse domains`, with `### R2.3 generic fibres`; that folder is the same as on main | yes: the rigid generic fibre of `Spf R` | already a supplier (contract names §§R2.2–R2.4); no new edge |

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| CR.7.4, Check that the horizontal basis needs Frobenius (the statement the description's entry "CrystallineCohomology: §CR.7.4" names; the diff changes no statement) | R = W[[t]], ∇e = p·t^(p²−1)e⊗dt, f = exp(−t^(p²)/p); p = 2, 3 | f′ = −p·t^(p²−1)f, so ∇(fe) = 0; converges iff \|t\|^(p²)·p < p^(−1/(p−1)), radius p^(−1/(p(p−1))): 2^(−1/2), 3^(−1/6) / README: same | holds |
| CR.7.4, proof sketch: Frobenius extends the Taylor disc | radii after N pullbacks by t ↦ t^p | start p^(−1/(p−1)); after N: p^(−1/(p^N(p−1))) → 1; p = 2, N = 1, 2: 2^(−1/2), 2^(−1/4) / README: same | holds |
| Description, counts | the list of new units; the diff against the merge base | units summed over the 27 listed roadmaps: 106; 129 + 25 = 154 (title: 154); files: 51 `README.md`, 12 `Suggested.lean` / description: 106 in 27, 154, 51 and twelve | holds |

The rows for the other statements stand as in the previous review, of `bdfdddf`; no statement changed.

- Folder change since `bdfdddf`: none (empty diff). Against the merge base the folder's change is 98 insertions and 2 deletions in the README: §CR.7.4, one sentence appended to the Layer CR.7 Dependencies, one to the downstream consumers, one reference entry. 7 layer ids kept, none removed or retitled; no Lean declaration added, removed or restated.
- Pull request text, read in full as it stands: the title's and opening's 154 = 129 citations + 25 consumer statements; the list of new units has "CrystallineCohomology: §CR.7.4", the one heading the head adds, and its 27 entries sum to 106; "51 README files and twelve Lean files" matches the diff (none of the Lean files is this folder's); the list entries and the reference entry this folder gains fall under "entries added to their own lists, reference-list entries for sources the new units cite"; no supplier is new to this roadmap (AdicSpacesPartIII is cited on main); "Every cited roadmap is on main" holds for this folder.
- Cross-roadmap sentences of the description that name this roadmap, resolved at this head (4): ShimuraVarietiesPartII §0.5 cites §§CR.7.3 and CR.7.4 and its §0.6 cites §CR.7.1, with a supplier-contract entry for §CR.7.4; ShimuraCompactifications cites §CR.5.3 for its §7.36 in the *Needs:* line and in a supplier-contract entry; `### CR.5.3`, `### CR.7.1`, `### CR.7.3`, `### CR.7.4` are headings of this README; the shared-folders line names the two other open revisions of this folder.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared (as in the previous review; neither this folder nor the lists changed). No id this README cites is dropped by an open pull request or defined only by an open revision; this pull request drops no id of this roadmap; a trial merge of this head with the head of the other open revision by the same author merges this folder's README automatically (its conflicts are in two other folders, which have their own reviews).
- Supplier order: `depcheck: 30 roadmaps, 124 edges, 0 problem(s)`; no upward or cyclic edge. The README declares no supplier gap.
- Automatic checks: all passed on this head (the bare `import Mathlib` is a note, not a remark). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; the file is unchanged, so the one-tactic probe was not repeated, and the three elaborated signatures are as the previous reviews compared them.
- Files outside the folder: the diff against the merge base holds only `README.md` and `Suggested.lean` files of the 51 roadmap folders the pull request names as its own.
- Sources: no passage of the README changed, so no locator was opened; the 15 seeded sample targets all lie in text unchanged since the reviews that read them.
- Source independence: 0 passages compared with 0 sources (changed passages only: the folder did not change); largest share and contents as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

## Not verifiable

- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled and not held (as in the previous reviews; not reopened).
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the reference entry for Kisin–Madapusi Pera–Shin: the author PDF's text prints neither (as in the previous reviews).

Automatic checks set aside as false positives: run for this folder alone, the check of changes outside the folder lists the pull request's other roadmap folders, which are its own and have reviews of their own.

## Source issues

- none

## For the human reviewers

- none
