# Review of SurfacesInFourManifolds (pull request #7143 at a97f99c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `84200f8`. The head is the one the previous review read, so I checked again the rewritten ownership item of Scope and ownership against KhovanovHomology Layer 7 and KnottedSurfaceMovies Layer 4 at this head, the untouched passages that cite the movie theorem (the overview, 7.3, the list of what is not treated, the KhovanovHomology contract), the section order across the three roadmaps, the dependency check and the elaboration. The new item is true and no stated result changes: this folder is accepted. The previous review's three small corrections and its format note still stand, since neither the folder nor the sentence of the description they concern has changed: two sentences the change leaves out of date, a cycle among needs lines that is already on `main` (untouched text, for a separate pull request), and one sentence of the description. For a human: Hirsch 1976, which carries most of the roadmap's locators, is unread (the change does not rely on it), and the order against the open extraction of LinkDiagrams is left to whichever merges second.

## C01 — Two untouched sentences still credit KhovanovHomology with the movie theorem and the movie moves, which the new item gives to KnottedSurfaceMovies

The new item (line 1293) gives "the movie theorem itself, with the movie moves" to KnottedSurfaceMovies Layer 4, and KhovanovHomology at this head agrees: its list of what others own says KnottedSurfaceMovies owns the movie theorem, the fifteen Carter–Saito schemata included (§§4.1–4.2), with the case of `ℝ³ × [0, 1]` in §4.5, "which §7.5 states". Two sentences of this README still say otherwise. The overview (lines 58–59) says "KhovanovHomology owns the collared link cobordisms of `S³ × [0, 1]` with their composition and the movie presentation theorem". The list of what is not treated (lines 1309–1310) speaks of Roseman moves "beyond KhovanovHomology's movie moves", although the schemata are now defined in KnottedSurfaceMovies §4.1 (and its §4.3 is a Roseman form). A reader looking for the owner of the moves is sent to the wrong roadmap.

Possible wording for the overview: "… with their composition, and states the movie presentation theorem, which KnottedSurfaceMovies proves relative to the boundary in thickened surfaces". For line 1310: "beyond the movie moves of KnottedSurfaceMovies 4.1". Section 7.3 can stay as it is: KhovanovHomology 7.5 still states the theorem with the moves.

## C02 — Untouched text: README, the *Needs:* lines of 2.4, 3.2, 3.3 and 4.1 (lines 533, 647, 713, 780) form a cycle

2.4 needs 3.1–3.2 "for the surface case", 3.2 needs 3.3 and 4.1, 3.3 needs §§3.1–3.2, and 4.1 needs 2.4. The repository's section check, run on the three roadmaps of this pull request, prints the cycle 3.2 → 3.3 → 3.2 (lines 647 and 713), so these sections cannot be put in an order of work. The text is on `main` and the change does not touch it: it is for a separate pull request.

3.3 uses nothing from 3.2: its bullets and Checks use only the closed normal Euler number of 3.1. One repair: replace "§§3.1–3.2" by "§3.1" in 3.3's line; since 2.4 → 3.2 → 4.1 → 2.4 then remains, also move 2.4's **Surfaces** bullet into a new section at the end of Layer 3, with needs 2.4 and 3.1–3.2, and drop "Layers 3.1–3.2 for the surface case" from 2.4's line.

## C03 — The description says the section check finds no cycle; on these three roadmaps it reports one, the cycle of C02

The description says "`check_sections.py` finds no cycle". Run on SurfacesInFourManifolds, KhovanovHomology and KnottedSurfaceMovies at this head, it reports one cycle, the one of C02; run against `main` it reports none that is new. Suggested wording: "`check_sections.py` finds no new cycle against main".

## N01 — The rewritten item's first line (line 1291) runs to 149 characters, where the item's other lines wrap near 90; rewrap it.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| New item, KhovanovHomology part (lines 1290–1293) | KhovanovHomology 7.1–7.8 at this head | 7.1 carrier in `S³ × [0,1]` and `ℝ³ × [0,1]`, composition, equivalence; 7.2 collars; 7.4 movies; 7.5 "State presentation and completeness"; 7.6 count; 7.7–7.8 maps | true | none |
| New item, KnottedSurfaceMovies part (lines 1293–1294) | KnottedSurfaceMovies 4.1, 4.2, 4.5, scope | 4.1 letters and fifteen schemata; 4.2 every compact oriented `F`, `E ⊂ ∂F × (0,1)`; 4.5 disc of radius `R`, `E = ∅` gives KhovanovHomology 7.5; scope claims Layer 4 | true | none |
| Movie Euler count, KhovanovHomology 7.6, against 7.3's "both being `χ(Σ)`" | sphere, pair of pants, torus | counts `1−0+1 = 2`, `0−1+0 = −1`, `1−2+1 = 0`; `χ`: 2, −1, 0; saddles counted positively: torus 4 | agree | none |
| 7.3's avoidance of the infinity cylinder | arc `{∞} × [0,1]` against a surface in a 4-manifold | dimensions `1 + 2 = 3 < 4`: generic intersection empty; boundary links avoid `∞` by hypothesis | consistent | none |
| 7.3's use of KhovanovHomology 7.5 | surface in `S³ × [0,1]` bounded by `−L₀ ⊔ L₁`, off `∞` | 7.5 at head: every link cobordism between realized plane diagrams is equivalent to a movie's realization; needs §§7.1, 7.3–7.4, KnottedSurfaceMovies §4.5 | hypotheses cover the use | none |
| Overview, lines 58–59 | KhovanovHomology's ownership lists at head | KnottedSurfaceMovies named owner of the movie theorem; 7.5 a statement | out of date | C01 |
| Line 1310, "KhovanovHomology's movie moves" | KnottedSurfaceMovies 4.1; KhovanovHomology 7.5 | schemata defined in KnottedSurfaceMovies 4.1, taken over by 7.5 | out of date | C01 |
| Section order of 2.4, 3.2, 3.3, 4.1 | the four needs lines | 2.4→3.2; 3.2→3.3, 4.1; 3.3→3.2; 4.1→2.4; section check: 1 cycle, 0 new against `main` | cycle, on `main` | C02 |
| Supply across the three roadmaps | 7.3 → KhovanovHomology 7.5 → KnottedSurfaceMovies 4.5 → 4.2 → 2.3 → SurfacesInFourManifolds 7.1 | KnottedSurfaceMovies cites only §§1.1–1.3, 5.1–5.2, 7.1 and Convention 5 here; 7.1 needs 1.1, Layers 5–6; Layer 6 needs KhovanovHomology 7.1 only | acyclic by section | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (rewritten item) | KhovanovHomology Layer 7 | yes, at this head | yes: 7.1, 7.2, 7.4, the statement in 7.5, 7.6, 7.7–7.8 as the item lists them | an ownership line, not a need |
| Scope and ownership (rewritten item) | KnottedSurfaceMovies Layer 4 | yes, at this head | yes: schemata 4.1, theorem rel boundary in `(F × I) × [0,1]` 4.2, `ℝ³` case 4.5 | its own scope claims the same |
| 7.3 | KhovanovHomology 7.3 | yes, unchanged | yes: affine chart, point at infinity and its cylinder | |
| 7.3 | KhovanovHomology 7.4 | yes, unchanged | yes: local events and movies of plane diagrams | |
| 7.3 | KhovanovHomology 7.5 | yes, rewritten in this pull request | yes: presentation and completeness for realized plane diagrams | now derived from KnottedSurfaceMovies 4.5 |
| 7.3 | KhovanovHomology 7.6 | yes, unchanged | yes: count `#births − #saddles + #deaths = χ(Σ)` | |
| 7.3 | GeometricTopology 6.5 | yes, on `main` | yes: link cobordisms and the slice genus inequalities | unchanged |
| 7.3 | TangentialBordism 2.1 | yes, on `main` | yes: relative differential topology (transversality) | unchanged |

Previous review (accepted, no findings): nothing to repair. Its small corrections C01–C03 and format note N01 are raised again above, the head and the quoted sentence of the description being unchanged. The description now states the order against the extraction of LinkDiagrams.

Dependency check output: `depcheck: 45 roadmaps, 155 edges, 0 problem(s)` (no UPWARD or CYCLE line).

Overlap check: read FourDimensionalTorusSurgery, SkeinLasagnaModules (open) and KnottedSurfaceMovies, GeometricTopology, CerfTheory (main); nothing shared with this roadmap's own objects: the movie theorem and its moves are KnottedSurfaceMovies's (Layer 4), as the new item says, and KhovanovHomology states the `ℝ³` case in 7.5. Two other open pull requests change this folder: #6433 merges cleanly with this head; #7229 conflicts in this README (and in the two sibling folders), and the description states the order (whichever merges second is rebased) and the mapping of the KhovanovHomology ids it moves.

- Source locators checked against the text: 0. Of the seeded sample only 7.3 lies in an affected passage, and it cites no source; the change adds no locator and none is flagged as unverified.
- Library declarations opened: none needed; the change names no declaration. `IsNeatEmbedding.mfderiv_boundaryCoord_ne_zero` and `NeatIsotopy.exists_diffeotopy`, which a citation search does not find in the libraries, are this roadmap's own declarations in `Suggested.lean`.
- Cross-roadmap citations resolved: 8 (table above), at this head and on `main`.
- Record: no layer, heading or item removed or renumbered; `Suggested.lean` unchanged since `84200f8`.
- Automatic checks: all passed. Repository section check on the three roadmaps: one cycle (C02), none new against `main`.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; no `set_option`, no `lemma`.
- Changes outside the three folders of this pull request: none.
- Authors of the cited sources (Hirsch, Gompf, Stipsicz, Rolfsen, Massey): none matches the pull request's author.

Source independence: changed passages only: 1 passage (the rewritten ownership item) compared with 0 sources, since it cites none; largest share hirsch1976, 9 of 13 locators, unchanged and not readable; contents not compared, since no layer is added, removed or reordered.

Research link: the README's targets are prerequisites of the SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies roadmaps (README, Downstream consumers). Through KhovanovHomology 7.5–7.6, 7.3 connects neat surfaces to the movie presentation behind the functoriality of Khovanov homology (Jacobsson 2004, as KhovanovHomology cites it). This rests on the READMEs.

Scope: mainstream mathematics — Hirsch, Differential Topology (Springer, GTM, 1976) and Gompf–Stipsicz, 4-Manifolds and Kirby Calculus (AMS, GSM 20, 1999), verified by their Crossref records; Massey, Pacific J. Math. 31 (1969), verified on its first page. The change adds no section, target or source.

## Not verifiable

- Nothing in the change. In untouched text: Hirsch 1976 (recorded as uncertified), Rolfsen, Chapter 5, §D, and Gompf–Stipsicz, Proposition 1.2.3 (both waived) were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976 carries 9 of the README's 13 source locators, and neither its text nor its contents page could be read. The change adds no locator and does not rely on it.
- Pull request #7229 rewrites this README too (it moves KhovanovHomology 7.1, 7.3–7.4 to LinkDiagrams) and conflicts with this head; the description fixes no order between the two, only that the second is rebased.
