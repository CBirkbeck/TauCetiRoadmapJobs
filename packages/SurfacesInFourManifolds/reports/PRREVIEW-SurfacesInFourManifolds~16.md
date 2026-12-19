# Review of SurfacesInFourManifolds (pull request #7143 at ff7e29e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `a97f99c`, and a check of the pull request's title and description against this head. The two rewritten sentences (the overview's sentence on KhovanovHomology and the list of what is not treated) now agree with KhovanovHomology §7.5 and KnottedSurfaceMovies §§4.1, 4.2 and 4.5 at this head, and the description's statements about this folder and about the section check are true: this folder is accepted, with no finding. One small correction and one format note remain from the previous review, neither blocking: a cycle among needs lines that is already on `main`, and one over-long line. For a human: Hirsch 1976, which carries most of the roadmap's locators, is unread (the change does not rely on it), and the order against the open extraction of LinkDiagrams is left to whichever merges second.

## C01 — Untouched text: the *Needs:* lines of 2.4, 3.2, 3.3 and 4.1 form a cycle

2.4 needs 3.1–3.2 "for the surface case", 3.2 needs 3.3 and 4.1, 3.3 needs §§3.1–3.2 (line 714), and 4.1 needs 2.4. The repository's section check on the three roadmaps of this pull request still prints the cycle 3.2 → 3.3 → 3.2 (lines 648 and 714), so these sections cannot be put in an order of work. The text is on `main`, the change does not touch it, and the description now says so correctly; it is for a separate pull request.

3.3 uses nothing from 3.2: its bullets and Checks use only the closed normal Euler number of 3.1. One repair: replace "§§3.1–3.2" by "§3.1" in 3.3's line; since 2.4 → 3.2 → 4.1 → 2.4 then remains, also move 2.4's **Surfaces** bullet into a new section at the end of Layer 3, with needs 2.4 and 3.1–3.2, and drop "Layers 3.1–3.2 for the surface case" from 2.4's line.

## N01 — In the KhovanovHomology item of Scope and ownership, line 1292 still runs to 149 characters where its neighbours wrap near 90; rewrap it.

## Previous findings

The previous review (of `a97f99c`) had no finding (no R-numbered point). Its other remarks:

- C01 — repaired: the overview now reads "states the movie presentation theorem, the case of a disc of KnottedSurfaceMovies' relative movie theorem in thickened surfaces"; line 1311 reads "beyond the movie moves of KnottedSurfaceMovies §4.1".
- C02 — not repaired (untouched text, on `main`): 3.3's line still reads "§§3.1–3.2"; raised again as C01 above.
- C03 — repaired: the description now says "`check_sections.py` finds no new cycle against main (the one cycle it reports on these three roadmaps, between SurfacesInFourManifolds §§3.2 and 3.3, is already on main)".
- N01 — not repaired: line 1292 is 149 characters; raised again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Overview, lines 58–60: KhovanovHomology states the movie presentation theorem, the disc case of KnottedSurfaceMovies' relative theorem | KhovanovHomology §7.5; KnottedSurfaceMovies §§4.2, 4.5 at this head | 7.5: "State presentation and completeness … those of KnottedSurfaceMovies §§4.1–4.2 for a closed disc … `E = ∅`", needs §4.5; 4.5 first bullet: disc of radius `R`, `E = ∅`, "which KhovanovHomology §7.5 states" | agree | none |
| Lines 1310–1311: movie moves of KnottedSurfaceMovies §4.1 | KnottedSurfaceMovies §4.1; KhovanovHomology §7.5 | 4.1 defines the movie relations (fifteen Carter–Saito moves, interchanges, planar-isotopy relations); 7.5 takes them from §§4.1–4.2 | agree | none |
| Scope and ownership item, lines 1291–1295 (unchanged since `a97f99c`) against the two rewritten sentences | the three passages side by side | all three: statement in KhovanovHomology Layer 7, theorem and moves in KnottedSurfaceMovies Layer 4 | consistent | N01 (form) |
| 7.3, which cites the changed ownership: use of KhovanovHomology §§7.3–7.6 | KhovanovHomology §§7.5, 7.6 needs lines | 7.5 needs §§7.1, 7.3–7.4, KnottedSurfaceMovies §4.5; 7.6 needs §§7.4–7.5, KnottedSurfaceMovies §4.2; KnottedSurfaceMovies §4.2 needs no KhovanovHomology §7.x; §4.5 needs §§7.1, 7.3–7.4 only | acyclic; hypotheses cover the use | none |
| Description: "KnottedSurfaceMovies still uses KhovanovHomology §§1.5–1.6, 7.1, 7.3–7.4, 8.1–8.2 and 8.4–8.6" | every *Needs:* line of KnottedSurfaceMovies | §§1.6, 8.1–8.2, 8.6; 8.4–8.6; 8.4–8.5; 7.1, 7.3–7.4; contract line lists exactly the description's set; §§7.5, 7.6 appear only as consumers | true | none |
| Description: section check finds no new cycle against `main`, one cycle on `main` | section check on the three roadmaps, with and without the base | without base: 1 cycle, 3.2 → 3.3 → 3.2; against `origin/main`: 0 CYCLE, 0 UNRESOLVED, 0 errors | true | C01 (untouched text) |
| Description: the three passages of this folder it names | diff of the folder against the merge base | 17 lines, 3 hunks: overview sentence, ownership item, not-treated list; no heading or declaration changed | true | none |

The rows for the untouched statements stand as in the previous review, of `a97f99c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Overview (changed sentence) | KhovanovHomology §7.5 (by name of the theorem) | yes, at this head | yes: presentation and completeness for link cobordisms, as the disc case | prose, not a need |
| Overview (changed sentence) | KnottedSurfaceMovies §§4.2, 4.5 (by description) | yes, at this head | yes: relative theorem for compact oriented `F` rel `E`; disc specialization | prose, not a need |
| Scope and ownership (not-treated list) | KnottedSurfaceMovies §4.1 | yes, at this head | yes: the movie relations, the fifteen schemata included | a scope line, not a need |
| 7.3 (cites the changed ownership) | KhovanovHomology §§7.3–7.6 | yes, at this head | yes: chart, movies, the statement of the theorem, the Euler count | unchanged text |

Title and description against this head: the title names the derivation in KhovanovHomology §7.5, which the head shows; every sentence of the description about this folder holds; the description states that the pull request changes three roadmaps on `main`, the supplier KhovanovHomology gains (KnottedSurfaceMovies §§4.2, 4.5), and the conflict with #7229. No section, headline or declaration of this folder is removed. No remark.

Dependency check output: `depcheck: 46 roadmaps, 156 edges, 0 problem(s)` (no UPWARD or CYCLE line).

Overlap check: read FourDimensionalTorusSurgery, SkeinLasagnaModules (open) and KnottedSurfaceMovies, GeometricTopology, CerfTheory (main); nothing shared: the movie theorem and its moves are KnottedSurfaceMovies's (Layer 4) and KhovanovHomology states the `ℝ³` case in §7.5, as this README now says in all three places. Other open pull requests changing this folder: #6433 and #7265 merge cleanly with this head; #7229 conflicts, and the description states the order (the second is rebased) and the id mapping.

- Source locators checked against the text: 0; the change adds no locator, and of the seeded sample only 7.3 touches a changed passage and cites no source.
- Library declarations opened: none; the changed text names none. The two names a citation search does not find in the libraries are this roadmap's own declarations in `Suggested.lean`.
- Cross-roadmap citations resolved: 4 (table above), at this head.
- Record: no layer, heading or item removed or renumbered against the merge base; `Suggested.lean` unchanged.
- Automatic checks: all passed. Section check: one cycle (C01), none new against `main`.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else.
- Changes outside the three folders of this pull request: none.

Source independence: changed passages only: 2 passages (the overview sentence, the not-treated list) compared with 0 sources, since they cite none; largest share hirsch1976, 9 of 13 locators, unchanged and not readable; contents not compared, since no layer is added, removed or reordered.

Research link: the README's targets are prerequisites of the SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies roadmaps (README, Downstream consumers). Through KhovanovHomology 7.5–7.6, 7.3 connects neat surfaces to the movie presentation behind the functoriality of Khovanov homology (Jacobsson 2004, as KhovanovHomology cites it). This rests on the READMEs.

Scope: mainstream mathematics — Hirsch, Differential Topology (Springer, GTM, 1976) and Gompf–Stipsicz, 4-Manifolds and Kirby Calculus (AMS, GSM 20, 1999), verified by their Crossref records; Massey, Pacific J. Math. 31 (1969), verified on its first page. The change adds no section, target or source.

## Not verifiable

- Nothing in the change. In untouched text: Hirsch 1976 (recorded as uncertified), Rolfsen, Chapter 5, §D, and Gompf–Stipsicz, Proposition 1.2.3 (both waived) were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976 carries 9 of the README's 13 source locators, and neither its text nor its contents page could be read. The change adds no locator and does not rely on it.
- Pull request #7229 rewrites this README too (it moves KhovanovHomology 7.1, 7.3–7.4 to LinkDiagrams) and conflicts with this head; the description fixes no order between the two, only that the second is rebased.
