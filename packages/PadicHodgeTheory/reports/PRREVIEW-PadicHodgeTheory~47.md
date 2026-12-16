# Review of PadicHodgeTheory (pull request #6636 at 56bcacd)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since `b8ec3cd`, so its six changed lines against `main` stand as reviewed and remain sound. The one finding of the previous review is not repaired: the pull request still rewrites three generated files under `goals/`, and at this head two of them no longer merge into `main`. The small correction of the previous review (a retired RigidAnalyticGeometry citation in the supplier contracts) also stands; there is no format note. One question on the `goals/` files is left for a human.

## R01 (P2) — The pull request still rewrites three generated files under `goals/`, and two of them now conflict with `main`

A roadmap pull request changes roadmap folders only. These three files are regenerated on `main` by the workflow that syncs the goal lists, so a copy regenerated on a branch is out of date as soon as `main` moves, and that has now happened: a trial merge of this head into `main` (`git merge-tree --write-tree origin/main HEAD`) reports content conflicts in `goals/DIAGNOSTICS.md` and `goals/GRH-items.md`, while every roadmap README of the pull request, this folder's included, merges automatically. The pull request cannot merge as it stands, for a reason that has nothing to do with its citation repairs.

`git diff --stat origin/main...HEAD -- goals` is as at the previous head: `goals/DIAGNOSTICS.md` (10 lines removed), `goals/GRH-items.md` (58 lines changed), `goals/LMFDB-items.md` (12 lines changed). `goals/README.md`, under "Pull requests that change a roadmap", says the goals check "does not fail because the generated items files are now stale: the author of a roadmap change does not regenerate them"; the header of `.github/workflows/goals.yml` adds that the comparison of the committed items files with the generator's output runs only when a pull request touches something besides roadmaps, which here is these three files alone. The smallest change: restore them to `main` (`git checkout origin/main -- goals/DIAGNOSTICS.md goals/GRH-items.md goals/LMFDB-items.md`); the held-item counts stay in the description, where they already are, and the lists are regenerated on `main` after the merge.

## C01 — The supplier contracts still cite RigidAnalyticGeometry §§7.4 and 8.4, which the change retires from the layers

The Dependencies of Layers 7 and 8 now name AdicSpacesPartIII §§R3.6 and R3.7 alone for coherent finiteness, strictness and GAGA, but the paragraph of `## Exact supplier contracts` on the geometric suppliers (line 1583) still reads "**RigidAnalyticGeometry**, §§7.4 and 8.4, supplies proper coherent finiteness, closed Čech images and GAGA; **AdicSpacesPartIII**, §§R3.6–R3.7, supplies their adic forms." RigidAnalyticGeometry has no such sections (Layer 7 holds §§7.2–7.3, Layer 8 holds §§8.1–8.3 and 8.5); its table of former sections sends §7.4 to AdicSpacesPartIII R3.6 and §8.4 to R3.7, so the citation still resolves through that table, but it is the one mention left of the sections the description says were repaired. The sentence would be right as "**AdicSpacesPartIII**, §§R3.6–R3.7, supplies proper coherent finiteness, closed Čech images and GAGA."

## Previous findings

- R01 — not repaired: `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md` differ from `main` exactly as at `b8ec3cd`; two now conflict with `main` (R01 above).
- C01 (small correction) — not repaired: line 1583 still reads "**RigidAnalyticGeometry**, §§7.4 and 8.4, supplies proper coherent finiteness, closed Čech images and GAGA" (C01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Layer 7 Dependencies: AdicSpacesPartIII §R3.6 supplies coherent finiteness and strictness | heading and former-section table re-read at this head | `### R3.6 … Kiehl's proper mapping theorem` present; RigidAnalyticGeometry table: §7.4 → R3.6 *kiehl-proper-mapping-theorem*, *proper-affinoid-cohomology-finite* | supplied | none |
| Layer 8 Dependencies: AdicSpacesPartIII §R3.7 supplies de Rham GAGA | heading and table re-read | `### R3.7 proper GAGA` present; table: §8.4 → R3.7 *analytification-coherent*, *proper-gaga*, *proper-gaga-coherent-equivalence* | supplied | none |
| Contracts line 1583: RigidAnalyticGeometry §§7.4, 8.4 | headings of that README at head | Layer 7: 7.2, 7.3; Layer 8: 8.1, 8.2, 8.3, 8.5; no 7.4, no 8.4; both folders identical to `main` | resolves only via the table | C01 |
| `goals/` files against `main` | trial merge of head into `main` | conflicts: `goals/DIAGNOSTICS.md`, `goals/GRH-items.md`; all roadmap READMEs auto-merge | does not merge | R01 |

The rows of the previous review for untouched statements stand as in the previous review, of `b8ec3cd`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 7 Dependencies | AdicSpacesPartIII §R3.6 | yes | yes | Kiehl finiteness; re-read at this head |
| Layer 8 Dependencies | AdicSpacesPartIII §R3.7 | yes | yes | proper GAGA; re-read at this head |

The remaining rows of the previous review's citation table are unchanged: neither this folder nor the cited sections changed since `b8ec3cd` (the five READMEs changed elsewhere in the pull request alter a *Needs:* line of AlgebraicModuliForArithmeticGeometry, a contracts entry of FiniteFlatGroupsAndIntegralPadicHodgeTheory and two *Needs:* lines of IntegralHeckeAndGaloisDeterminants, none of them a section this roadmap cites).

- Source locators checked against the text: none this round; the diff since `b8ec3cd` is empty in this folder and the sampled targets lie in untouched text.
- Library declarations opened: none; no Lean declaration changed.
- Cross-roadmap citations resolved at this head: 2 re-read (R3.6, R3.7), 2 retired ids confirmed absent (RigidAnalyticGeometry §§7.4, 8.4).
- Record: 10 layers at the merge base, 10 at head; no heading or item removed or retitled.
- Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass except the one on changes outside the folder, which lists the three `goals/` files (R01) and the pull request's other roadmap folders (set aside below).
- Elaboration of `TauCetiRoadmap/PadicHodgeTheory/Suggested.lean`: one warning, `declaration uses sorry` at line 70; nothing else. The file is unchanged (3 declarations).
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared by the change, which adds no object. No id cited here is dropped by an open pull request; the conflicts reported with other open pull requests are in other folders.
- Pull request text: title and description read against this head; they state the Layer 8 duplicate removal, the RigidAnalyticGeometry repairs and the regenerated lists; nothing contradicted for this folder.

Source independence: 0 passages compared (changed passages only: the folder has no changed passage since `b8ec3cd`, and the six lines changed against `main` carry no source locator); arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: §8.4 states the relative crystalline comparison of Tan–Tong (arXiv v2, 2019) that Lawrence–Sawin (arXiv v5, Example 5.10) use for the crystalline realization of a smooth projective family; Layers 7–8 are the relative de Rham and rational comparisons after Scholze (2013). Rests on the README's sources and the two texts read in the previous review.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that nothing changes outside the roadmap folder lists the READMEs of the other roadmap folders this pull request revises (citation repairs in old lines, which are not supplier additions); they are the pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- **Scope of the change.** The pull request regenerates `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`, which `goals/README.md` says the workflow on `main` writes; whether a citation-repair pull request may carry them is yours to decide (R01).
