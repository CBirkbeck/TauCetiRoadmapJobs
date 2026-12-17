# Review of DGAInfinity (pull request #6567 at c6cafab)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `c6cafab`: the folder is the one the previous review accepted, and this round reads the pull request's title and description against it. The description's one out-of-date sentence (it announced a conflict with `main`) is corrected and now agrees with the head; every other sentence about this folder agrees too. No finding and no small correction: the folder is accepted, with two format notes (one carried over, one recording that another open pull request also adds a §5.6), neither blocking. Nothing is left for a human to decide.

## N01 — The *Needs:* line of §5.6 omits the two library facts its route uses

The route uses the exactness of `Hom(−, W)` along distinguished triangles (the instance that `CategoryTheory.preadditiveYoneda.obj W` is homological, `Mathlib/CategoryTheory/Triangulated/Yoneda.lean`) and the five lemma for abelian groups (`Mathlib/Algebra/FiveLemma.lean`). Naming them would point an implementer straight at them. Unchanged since the previous three reviews.

## N02 — Another open pull request also adds a §5.6 to this roadmap; the second to merge renumbers its addition and its citations

#6850 (TriangulatedGenerationAndDecompositionsDictionary) adds "5.6 The triangulated homotopy category of `A∞` twisted objects" at the end of Layer 5 (line 1213 of `TauCetiRoadmap/DGAInfinity/README.md` at its head `e4dd144`) and cites it as DGAInfinity §5.6 (lines 1024, 1048 and 1072 of its own README); the two heads conflict in that file. The description's merge-order block places this pull request first in the folder, so this pull request keeps §5.6 and needs no change; the two sections have different subjects and neither duplicates the other.

## Previous findings

The previous report (at `c6cafab`, accepted) had no finding (no R-numbered point). Its small correction and format note:

- C01 (the description announced a conflict with `main`) — repaired: "This pull request merges cleanly with `main`: in that folder's Downstream consumers, this roadmap's entry stands right after `main`'s ProfiniteCohomologyPartII entry, which follows the McKaySkewGroup entry."
- N01 — not repaired; kept as N01.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §5.6 (cited by the description: "the compact objects of a triangulated category with small coproducts form a thick subcategory") | derived category of abelian groups, triangle `ℤ → ℤ → ℤ/p`; empty family | `Hom(ℤ/p, ⨁_n ℤ/p)`: image of the generator lies in finitely many summands, so `= ⨁_n ℤ/p`; empty family: `⨁_∅ = 0 = Hom(X, 0)` | canonical map bijective on both; statement and description agree | none |
| Description: "merges cleanly with `main`" | trial merge of the head with `main` (`65685a0`); the one later commit of `main` (`aefaf2a`) | merge clean; that commit changes only two files of GraphSymmetryAndCayleyGraphs | true | none |
| Description: entry order in Downstream consumers | lines 1934–1940 of the README | McKaySkewGroup entry, then ProfiniteCohomologyPartII (1936–1937), then TensorTriangularGeometryDictionary (1938–1940) | as the description says | none |
| Description: "gains §5.6 … an entry in Downstream consumers, an entry in References …, a line in its From Mathlib contract …; nothing else in that folder changes" | diff of the folder against `main` | 46 insertions, 0 deletions, in four hunks: §5.6 (35 lines), consumers entry (3), From Mathlib bullet (3), Neeman entry (5); `Suggested.lean` untouched | true | none |
| Description: "outside the roadmap folder the diff changes only `TauCetiRoadmap/DGAInfinity/README.md`" | three-dot diff against `main` | 4 files: this README and the three files of TensorTriangularGeometryDictionary | true | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `c6cafab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (lines 1938–1940) | TensorTriangularGeometryDictionary §§5.1, 5.3, 6.1 | in this pull request, headings at lines 748, 810, 876 of its README | yes: its 5.1 cites DGAInfinity §§5.5–5.6 and §6.4 (lines 751–764) | a consumer entry, not a supplier; no edge upward |

- Source locators checked against the text: 0 this round (no passage changed; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: 0 new; `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 1 (the TensorTriangularGeometryDictionary entry, at this head); #6850's added §5.6 read at its head `e4dd144`.
- Record: against `main` the folder differs by 46 added lines and 0 deletions; 12 layers kept; 0 headings removed, 1 added (§5.6); no Lean declaration changed.
- Pull request text: title and description read sentence by sentence against the head and the folder's change; no sentence contradicted, no change left unstated (the title names the pull request's new roadmap, the description states the supplier addition).
- Overlaps: #3364 and #5417 are reported as merging cleanly with this head; #6850 conflicts in the README and the description's merge-order block gives the order (N02). No id this README cites is dropped by an open pull request; this pull request drops none.
- Automatic checks: all passed for this folder. Dependency check: `depcheck: 38 roadmaps, 142 edges, 0 problem(s)`. The lead that `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` (README line 235) is declared nowhere is wrong: `Suggested.lean` declares it at line 81.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings only (lines 101, 114, 125).

Overlap check: read TriangulatedGenerationAndDecompositionsDictionary (its DGAInfinity citations and its added §5.6) this round; the scopes of LocalizationOfDGCategories, HochschildHomologyAndHKR, ZigzagPreprojective and RationalHomotopyModels were read for the earlier reviews and not read again, the folder being unchanged; thickness of compact objects is owned by DGAInfinity §5.6 of this pull request, the triangulated structure on `A∞` twisted objects by the §5.6 that the other pull request adds (to be renumbered); nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources, the folder being unchanged since `c6cafab`; no layer added, removed or reordered, contents not compared.

Research link: §5.6 is the thickness of compact objects that Neeman (1992) uses for the Thomason–Trobaugh–Yao localization theorem and that TensorTriangularGeometryDictionary builds compactly generated localization on; the roadmap's headlines are Kadeishvili's theorem, Keller's derived Morita theory (1994) and Koszul duality. Rests on the README and Neeman1992.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
