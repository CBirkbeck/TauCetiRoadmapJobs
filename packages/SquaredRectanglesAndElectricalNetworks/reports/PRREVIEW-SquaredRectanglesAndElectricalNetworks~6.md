# Review of SquaredRectanglesAndElectricalNetworks (pull request #7019 at 3506a9d)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `9d49247`, whose object this round is the pull request's title and description as they now stand. Accepted, with no findings, one small correction and no format notes: the folder is byte for byte what the previous review accepted, and the new title and the description's row for this roadmap describe exactly the three changes the head makes against `main`. The small correction concerns the form of five supplier citations in untouched text and does not block. Left to the human reviewers, as before: [BSST], which carries most of the locators, cannot be read from a legal place, and [BL] and [Pu] were not read.

## C01 — Five supplier lists name UniformSpanningTreesAndTransferCurrents once and then give bare section numbers that are also this roadmap's own

The *Needs:* lines of 1.1 (line 105) and 3.4 (line 393) and the Dependencies paragraphs of Layer 1 (line 217) and Layer 3 (line 406) write "UniformSpanningTreesAndTransferCurrents 1.1, 2.2" or "… 1.1, 2.1, 2.2"; the Scope paragraph (line 442) and the Conventions (lines 73–74) do the same. This roadmap has sections 2.1 and 2.2 of its own, so a mechanical reader of those lines cannot tell whose `2.2` the second item is. I ran the repository's citation reader on the README: on each of these lines it keeps the first id (`1.1`) as a citation of the supplier and discards the later ones (`2.2` on lines 74, 105, 217 and 393; `2.1` and `2.2` on lines 406 and 442). The edge from 1.1 and from 3.4 to the supplier's Kirchhoff current theorem is therefore not recorded section by section; the roadmap-level edge survives through the first id, which is why the dependency check reports nothing.

The smallest change is a sign on each list: "UniformSpanningTreesAndTransferCurrents §§1.1 and 2.2" on lines 105, 217 and 393, and "UniformSpanningTreesAndTransferCurrents §§1.1, 2.1 and 2.2" on line 406 (and, for uniformity, "LaplacianSpectraAndSpanningTrees §2.1" beside them). This is untouched text that earlier reviews passed, so it is recorded here as a small correction only.

## Previous findings

The previous review (at `9d49247`) had no findings, no small corrections and no format notes; there is nothing to account for.

## Verified sound

The pull request's text against this head. The folder differs from `main` in 12 lines of `README.md` (6 in, 6 out); no heading, layer, item or Lean declaration is removed, renamed or added.

- Title, "Maintenance: apply non-blocking small corrections to fifteen roadmaps (fourteen from their last reviews)": the change against `main` touches 18 files in fifteen roadmap folders (15 READMEs and 3 `Suggested.lean` files), this one included; it revises roadmaps on `main` and adds none. The description's opening paragraph says the same ("each of fourteen merged roadmaps"), and its table has fifteen rows, the fifteenth (PolynomialsOverFiniteFields) marked as not coming from that roadmap's last review.
- "`Quot`, `Quot.lift` and `Quot.sound` are credited to Lean core and only `Quot.finite` to Mathlib (three places)": the three places are the Conventions (line 50, "Lean's `Quot`"), the *Needs:* line of 1.1 (line 103) and the first "From Mathlib" bullet (line 472). `instance Quot.finite` is in `Mathlib/Data/Fintype/EquivFin.lean` at the pin.
- "The route of 1.5 cites step 3 of 1.3, the step that proves the covering": line 204 reads "(1.3, step 3)", and step 3 of 1.3 is the step that puts `(u, H − ε/2)`, for each `u ∈ [0, W)`, into a tile with top at height `H`; step 2 only gives the existence of the pole tiles.
- "The address of one cited note is the host its old address redirects to (both addresses tested)": the entry for [Pu] gives `academicweb.nd.edu/~andyp/notes/TilingBySquares.pdf`. Tested again this round: the old `www3.nd.edu` address answers 301 with that address as its location, and the new one answers 200 with content type PDF.
- "Nothing here changes what a target states mathematically": true of this folder; the six changed lines are a parenthesis in the Conventions, a *Needs:* line, a step number in a route, a contract bullet and a References entry.
- Nothing a reader must know is left unstated for this folder: no section is removed or renumbered, no headline or `Suggested.lean` declaration is removed, and no supplier is added or dropped. The description's shared-folders paragraph does not list this folder, and no other open pull request changes it.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.5 total current (cited by the changed route) | 2 × 2 grid of unit squares; single tile `[0,1) × [0,2)` | grid: two top tiles, `c = 1 + 1 = 2` to the middle segment, level drop 1, sum `2 = W`. Single tile: `c = 1/2`, drop 2, sum `1 = W` | holds; step 3 of 1.3 is the covering used | none |

The rows for the untouched statements stand as in the previous review, of `9d49247`.

No section changed since `9d49247`. The citations of the *Needs:* line of 1.1, which the pull request rewrites against `main` in its library part only:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LaplacianSpectraAndSpanningTrees 2.1 | yes, on main: "2.1 Weights, spanning trees and rooted forests" | yes, as the earlier reviews resolved it (the forest weight) | form: C01 |
| 1.1 | UniformSpanningTreesAndTransferCurrents 1.1 | yes, on main: "1.1 Definitions" | yes, as the earlier reviews resolved it (`ust`, `pathCrossing`) | form: C01 |
| 1.1 | UniformSpanningTreesAndTransferCurrents 2.2 | yes, on main: "2.2 Kirchhoff's current theorem" | yes, as the earlier reviews resolved it | form: C01 |

- Source locators checked against the text: 0 this round (no passage changed).
- Library declarations opened at the pin: 1, `Quot.finite` in `Mathlib/Data/Fintype/EquivFin.lean`.
- Cross-roadmap citations: 3 headings resolved on main (table above); none found nowhere by the citation search; none changed.
- Elaboration: `Suggested.lean` elaborates with 8 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against cb366628780b (CYCLE, UNRESOLVED and HELD block)`.
- The automatic checks all passed. Outside the folders the pull request names as its own it changes nothing: the 18 changed files all lie in the fifteen folders.
- Overlaps: no other open pull request changes this roadmap; no id it cites is dropped; it drops none.

Overlap check: read UniformSpanningTreesAndTransferCurrents, CoverTimeBoundsByEffectiveResistance and ElectricalNetworksAndRandomWalks on main, LaplacianSpectraAndSpanningTrees and TransienceOfInfiniteNetworksAndTrees as the previous review did; nothing shared. Forest weights are owned by LaplacianSpectraAndSpanningTrees, and the uniform spanning tree, the forest formula and Kirchhoff's current theorem by UniformSpanningTreesAndTransferCurrents; both are cited, not restated.

Source independence: changed passages only. No passage changed since `9d49247`, so 0 passages were compared this round; an earlier review compared 3 passages with 1 source (An), none shared. Largest share of the locators: BSST, about 20 of 31, not readable. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Lyons–Peres, *Probability on Trees and Networks* (Cambridge UP), as an earlier review read it, credits Brooks–Smith–Stone–Tutte (1940) with the transfer-current theorem behind 3.4 and ties square tilings to Benjamini–Schramm (1996) and Cannon–Floyd–Parry (1994); the README cites BSST and Dehn (1903) for its headlines. Rests on the README and that earlier reading.

Scope: mainstream mathematics — [BSST], Duke Math. J. 7 (1940), 312–340 (DOI resolver redirects to Duke Mathematical Journal vol. 7 issue 1; pages from Lyons–Peres' bibliography and Pu's references), carries every headline; Dehn, Math. Ann. 57 (1903), from Pu's references.

## Not verifiable

- [BSST], every locator: the DOI leads to Project Euclid, which gives no readable page, and no other legal copy is known.
- [BL], Theorems 2.1, 2.2, 3.1, 4.3 and their pages: the host is a university programme's page, not an author's. Not read.
- [Pu], Theorem 0.1 and Proof 2: the address was tested (it serves a PDF), the text was not read this round; an earlier review read the note.
- Dehn (1903) and Moroń (1925): cited for attribution only.

## Source issues

- none

## For the human reviewers

- **Licence.** [BL] is hosted on the University of Washington REU programme's page (References, line 527), a host I could not classify. Not read.
- **Licence.** [Pu] is on its author's university page (References, line 530), but the address spells only a short form of the name, so the sources service did not accept it as an author's page.
- **Not tested.** [BSST] has the largest share of the locators (about 20 of 31). Neither its text nor its table of contents could be read, so wording and arrangement were not compared against it.
