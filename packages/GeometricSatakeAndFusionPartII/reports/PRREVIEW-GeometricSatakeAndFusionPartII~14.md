# Review of GeometricSatakeAndFusionPartII (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `be1e029`, and this round read the pull request's title and its whole description against the head. Every sentence of the description about this folder agrees with the head, and the two points of the previous review about the description (§7.9 and the theorem of `Suggested.lean` unstated; no order against #4628 and #4629) are repaired there. No finding; one small correction (the inherited supplier gaps) and one format note are carried, neither blocking, and nothing is left for a human to decide.

## C01 — The README still declares 31 supplier gaps inherited from `main`

Carried unchanged: the README has 32 distinct `gap:` labels, one of them the placeholder `gap:name` of the Conventions; `main` has 43, and this pull request removes 11 and adds none. This pull request is not asked to close the rest. The repair for each, in a separate pull request, is to state the statement in the supplier as a new section at the end of the layer the contract names and cite it, or to state it in this roadmap when it is special to it.

## N01 — From Layer 6 to the supplier contracts, 48 lines of the README still give locators by line number in a text extraction (the first is in the opening of Layer 6, line 797; for example "GL line 78 and GL line 418" in the Examples of Layer 7), which no reader can resolve; the theorem numbers and printed pages beside them already locate the statements. Layers 0–5 have none.

## Previous findings

- The previous report, of `be1e029`, has no finding (its `## Previous findings` records R01 of the review before it as repaired; §§8.5 and 8.6 are unchanged since: "Let F be a finite extension of ℚ_p with residue field k").

Of its other remarks: C01 is carried as C01. C02 is repaired: the description now has a paragraph "In GeometricSatakeAndFusionPartII, besides §7.9 (irreducible special fibres at very special level) and the contracts above, …" that names `flat_standardChainScheme_hom`, the import, the changed module docstring and the Tau Ceti contract, its table of new units has the row "GeometricSatakeAndFusionPartII | §7.9", and it reads "Each says that this roadmap owns it and where its place is". C03 is repaired: the description names this README among those in which #4629 and #4628 conflict with this pull request and gives the rule ("Whichever of the two merges second is rebased on the other"; for #4628, "merges `main` in and resolves those files, keeping both edits"). N01 is carried as N01.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| `flat_standardChainScheme_hom` (§2.5), which the description cites | `h=r=1`, `q∈{0,1}`; `q=2>h=1`; `h=r=2`, `q=1`; `h=0` | `h=r=1`: one lattice, scheme `Spec O`, flat. `q>h`: empty, flat. `h=r=2,q=1`: chart `O[x,y]/(xy−π)`, a domain, `O`-torsion-free, flat. `h=0`: no `a : Fin r → Fin 0` with `r≥1`, vacuous | true in each instance; elaborated type equals the docstring and §2.5 | none |
| Description: "gaps semisimple-proper-pushforward and connected-fibre-tube-transfer become citations of … §1.11 … §D11.21" | head against merge base `2c00ae5` | both labels absent at head; LefschetzPencilsAndVanishingCycles §1.11 in *Needs:* of §§8.1, 8.2, Layer 8 dependencies and its contract; DiamondsAndVStacksPartII §D11.21 in §7.5 route and *Needs:*, Layer 7 dependencies, its contract | sentence true | none |
| Description: three minuscule contracts removed; six stated in §§8.5–8.6 | `gap:` labels at merge base and head | 43 at base, 32 at head, 11 removed = 2 (citations) + 3 (minuscule) + 5 (§8.5) + 1 (§8.6), none added; Scope names §§4.4, 4.7, 4.9, 8.5, 8.6; "From EndoscopicTransferAndUnitaryTraceComparison" contract present | sentences true | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `be1e029`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.5 | DiamondsAndVStacksPartII §D11.21 | yes, on `main` ("Connected tubes descend along surjections with connected reduction fibres") | yes | untouched; cited by the description |
| §§8.1, 8.2 | LefschetzPencilsAndVanishingCycles §1.11 | yes, on `main` ("Proper push-forward of semisimple traces") | yes | untouched; cited by the description |
| §8.5 | EndoscopicTransferAndUnitaryTraceComparison §1.6 | yes, at this head ("Inner twists and the quasi-split inner form") | yes, characteristic zero, the base of §8.5 | untouched; cited by the description |

No section of the folder changed since `be1e029`; the 82 rows of the previous review stand, and the three above were opened again because the description rests on them.

- Changed passages: none in the folder (0 lines since `be1e029`). The one file changed outside it since then, `TauCetiRoadmap/ShimuraData/README.md`, is a folder of this pull request with a review of its own; this README does not cite ShimuraData.
- The pull request's text: the title and the whole description were read at this head, including the part after the point where a long description is usually cut. Five passages concern this folder (the citation bullet, the passage on contracts stated by the consumer, the paragraph on §7.9 and `Suggested.lean`, the row of the table of new units, the two paragraphs on #4628 and #4629); each sentence was checked against the diff from `main` and holds. Against `main` the folder changes `README.md` and `Suggested.lean` alone, adds §§7.9, 8.5, 8.6 and one supplier subsection, and removes or renumbers no layer or item.
- Library declarations opened: `TauCeti.AlgebraicGeometry.standardChainScheme` and `transitionScheme` in `TauCeti/AlgebraicGeometry/LocalModel/StandardChain.lean` at the pin (the former an abbreviation of the latter for the standard chain transition).
- Source locators checked against the text: none this round (no passage changed; the seeded sample falls in no changed passage, and its locators stand as verified in the earlier reviews).
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The automatic checks all passed.
- Elaboration of `Suggested.lean`: `declaration uses sorry` at the one theorem is the only warning.
- Overlap check: read GeometricSatakeAndFusion, ShimuraVarietiesPartII and DiamondsAndVStacksPartII; nothing shared. No open pull request drops an id this README cites; #4628 and #4629 conflict with this head in this README and the description states the order; #5417 merges cleanly. The ids two open pull requests both add are in other folders of this pull request.
- Source independence: changed passages only; none changed, so 0 passages compared; largest share KPZ, as counted earlier; contents not compared again, since no layer is added, removed or reordered.
- Research link: §7.9 is the local integrality at very special level that Kisin–Zhou (2025, KZ Theorem 4.4.4 and §5.2.1) use for the ordinary locus and Kottwitz–Rapoport strata, following Pappas–Zhu (2013). Its generality at every p rests on the Gleason–Lourenço normality theorem (GL 2024) of §7.6. This rests on the README and on KZ and PZ, as read in an earlier review.

## Not verifiable

- The count in the pull request's title (113 supplier gaps closed across all its folders) was not recounted; this folder's share, 11, was.

## Source issues

- none

## For the human reviewers

- none
