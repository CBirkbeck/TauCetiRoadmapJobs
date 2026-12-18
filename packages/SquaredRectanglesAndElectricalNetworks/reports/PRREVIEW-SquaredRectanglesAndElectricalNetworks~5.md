# Review of SquaredRectanglesAndElectricalNetworks (pull request #7019 at 9d49247)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `635f4b1`, whose main object this round is the pull request's title and description. Accepted, with no findings, no small corrections and no format notes: the folder is byte for byte what the previous review accepted, and the title and the description's row for this roadmap describe exactly the three changes the head makes against `main`. Left to the human reviewers, as before: [BSST], which carries most of the locators, cannot be read from a legal place, and [BL] and [Pu] were not read.

## Previous findings

The previous review (at `635f4b1`) had no findings, no small corrections and no format notes; there is nothing to account for.

## Verified sound

The pull request's text against this head. The folder differs from `main` in 12 lines of `README.md` (6 in, 6 out); no heading, layer, item or Lean declaration is removed, renamed or added.

- Title, "Apply small corrections to fifteen roadmaps (fourteen left open by their last reviews)": the change against `main` touches 18 files in fifteen roadmap folders (15 READMEs and 3 `Suggested.lean` files), this one included; it revises roadmaps on `main` and adds none.
- "`Quot`, `Quot.lift` and `Quot.sound` are credited to Lean core and only `Quot.finite` to Mathlib (three places)": the three places are the Conventions (line 50, "Lean's `Quot`"), the *Needs:* line of 1.1 (line 103) and the first "From Mathlib" bullet (line 472). `Quot.finite` is in `Mathlib/Data/Fintype/EquivFin.lean` at the pin, with `Fintype.ofFinite`.
- "The route of 1.5 cites step 3 of 1.3, the step that proves the covering": line 204 reads "(1.3, step 3)", and step 3 of 1.3 (lines 146–152) is the step that puts `(u, H − ε/2)`, for each `u ∈ [0, W)`, into a tile with top at height `H`; step 2 only gives the existence of the pole tiles.
- "The address of one cited note is the host its old address redirects to (both addresses tested)": the entry for [Pu] (line 530) gives `academicweb.nd.edu/~andyp/notes/TilingBySquares.pdf`. Tested this round: the old `www3.nd.edu` address answers 301 with that address as its location, and the new one answers 200 with a PDF.
- "Nothing here changes what a target states": true of this folder; the six changed lines are a parenthesis in the Conventions, a *Needs:* line, a step number in a route, a contract bullet and a References entry.
- Nothing a reader must know is left unstated for this folder: no section is removed or renumbered, no headline or `Suggested.lean` declaration is removed, and no supplier is added or dropped.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.5 total current (cited by the changed route) | Moroń's 33 × 32 with the README's corners | tiles with top at 32: `[0,14)`, `[14,24)`, `[24,33)`, disjoint, widths 14 + 10 + 9 = 33 = `W`; bottom: 18 + 15 = 33; area 1056 = 33·32 | holds; step 3 of 1.3 is the covering used | none |

The rows for the untouched statements stand as in the previous review, of `635f4b1`.

No section changed since `635f4b1`, so there is no new supplier citation to tabulate; the three citations of the *Needs:* line of 1.1 stand as the previous review resolved them on `main`.

- Source locators checked against the text: 0 this round (no passage changed).
- Library declarations opened at the pin: 2, `Quot.finite` and `Fintype.ofFinite` in `Mathlib/Data/Fintype/EquivFin.lean`.
- Cross-roadmap citations: none found nowhere by the citation search; none changed.
- Elaboration: `Suggested.lean` elaborates with 8 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The automatic checks all passed. Outside the folders the pull request names as its own it changes nothing (the diff against `main`, with those folders excluded, is empty).
- Overlaps: no other open pull request changes this roadmap; no id it cites is dropped; it drops none.

Overlap check: read UniformSpanningTreesAndTransferCurrents, CoverTimeBoundsByEffectiveResistance and ElectricalNetworksAndRandomWalks on main, LaplacianSpectraAndSpanningTrees and TransienceOfInfiniteNetworksAndTrees as the previous review did; nothing shared. Forest weights are owned by LaplacianSpectraAndSpanningTrees, and the uniform spanning tree, the forest formula and Kirchhoff's current theorem by UniformSpanningTreesAndTransferCurrents; both are cited, not restated.

Source independence: changed passages only. No passage changed since `635f4b1`, so 0 passages were compared this round; the previous review compared 3 passages with 1 source (An), none shared. Largest share of the locators: BSST, about 20 of 31, not readable. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Lyons–Peres, *Probability on Trees and Networks* (Cambridge UP), as an earlier review read it, credits Brooks–Smith–Stone–Tutte (1940) with the transfer-current theorem behind 3.4 and ties square tilings to Benjamini–Schramm (1996) and Cannon–Floyd–Parry (1994); the README cites BSST and Dehn (1903) for its headlines. Rests on the README and that earlier reading.

Scope: mainstream mathematics — [BSST], Duke Math. J. 7 (1940), 312–340 (DOI resolver redirects to Duke Mathematical Journal vol. 7 issue 1; pages from Lyons–Peres' bibliography and Pu's references), carries every headline; Dehn, Math. Ann. 57 (1903), from Pu's references.

## Not verifiable

- [BSST], every locator: the DOI leads to Project Euclid, which gives no readable page, and no other legal copy is known.
- [BL], Theorems 2.1, 2.2, 3.1, 4.3 and their pages: the host is a university programme's page, not an author's. Not read.
- [Pu], Theorem 0.1 and Proof 2: the address was tested (it serves a PDF), the text was not read this round; an earlier review read the note.
- Dehn (1903) and Moroń (1925): cited for attribution only.

Automatic checks set aside as false positives: run by hand without the list of the pull request's other roadmap folders, the check for changes outside the folder reports the fourteen sibling folders, which are the pull request's own and have reviews of their own.

## Source issues

- none

## For the human reviewers

- **Licence.** [BL] is hosted on the University of Washington REU programme's page (References, line 527), a host I could not classify. Not read.
- **Licence.** [Pu] is on its author's university page (References, line 530), but the address spells only a short form of the name, so the sources service did not accept it as an author's page.
- **Not tested.** [BSST] has the largest share of the locators (about 20 of 31). Neither its text nor its table of contents could be read, so wording and arrangement were not compared against it.
