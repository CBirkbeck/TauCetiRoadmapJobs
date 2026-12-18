# Review of SurfacesInFourManifolds (pull request #7143 at a97f99c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `84200f8`. I checked the rewritten ownership item of Scope and ownership against KhovanovHomology Layer 7 and KnottedSurfaceMovies Layer 4 as this pull request leaves them, the untouched passages that cite the movie theorem (the overview, 7.3, the list of what is not treated, the KhovanovHomology contract), the section order across the three roadmaps, the dependency check and the elaboration. The new item is true and no stated result changes, so this folder is accepted. There are three small corrections: two sentences left out of date by the change, a cycle among the needs of 2.4, 3.2, 3.3 and 4.1 that is already on `main` (untouched text, for a separate pull request), and one sentence of the description. There is also one format note. The only point for a human is that Hirsch 1976, which carries most of the roadmap's locators, is unread; the change does not rely on it.

## C01 — Two untouched sentences still credit KhovanovHomology with the movie theorem and the movie moves, which the new item gives to KnottedSurfaceMovies

The new item (line 1293) gives "the movie theorem itself, with the movie moves" to KnottedSurfaceMovies Layer 4. KhovanovHomology at this head agrees: its Layer 7 list of what it owns no longer names the movie presentation, and its list of what others own says KnottedSurfaceMovies owns the movie theorem, the fifteen Carter–Saito schemata included, with the case of `ℝ³ × [0, 1]` in §4.5. Two sentences of this README still say otherwise. The overview (lines 58–59) says "KhovanovHomology owns the collared link cobordisms of `S³ × [0, 1]` with their composition and the movie presentation theorem". The list of what is not treated (lines 1309–1310) speaks of Roseman moves "beyond KhovanovHomology's movie moves", although the schemata are now defined in KnottedSurfaceMovies §4.1. A reader looking for the owner of the moves is sent to the wrong roadmap.

Possible wording for the overview: "… with their composition, and states the movie presentation theorem, which KnottedSurfaceMovies proves relative to the boundary in thickened surfaces". For line 1310: "beyond the movie moves of KnottedSurfaceMovies 4.1". Section 7.3 can stay as it is: KhovanovHomology 7.5 still states the theorem with the moves.

## C02 — Untouched text: README, the *Needs:* lines of 2.4, 3.2, 3.3 and 4.1 (lines 536, 647, 713, 780) form a cycle

2.4 needs 3.1–3.2 "for the surface case", 3.2 needs 3.3 and 4.1, 3.3 needs §§3.1–3.2, and 4.1 needs 2.4. The repository's section check reports this, and its rule is that no section may need, directly or through others, a section that needs it. So these four sections cannot be put in an order of work. The text has been on `main` since before this pull request, and the change does not touch it. It is for a separate pull request.

3.3 uses nothing from 3.2. Its self-intersection and null-homologous bullets and its Checks use only the closed normal Euler number of 3.1. One repair: replace "§§3.1–3.2" by "§3.1" in 3.3's line. That still leaves 2.4 → 3.2 → 4.1 → 2.4, so also move 2.4's **Surfaces** bullet (the Euler-class criterion read as the normal Euler numbers of 3.1 and 3.2) into a new section at the end of Layer 3, with needs 2.4 and 3.1–3.2, and drop "Layers 3.1–3.2 for the surface case" from 2.4's line. I made both edits in a copy of the repository, and the section check then reports no cycle in the roadmap. The sentence of How to read the build saying that 2.4 uses 3.2 would change with it.

## C03 — The description says the section check finds no cycle; on these three roadmaps it reports one, the cycle of C02

The description says "`check_sections.py` finds no cycle". Run on SurfacesInFourManifolds, KhovanovHomology and KnottedSurfaceMovies, the check reports one cycle, the one among 2.4, 3.2, 3.3 and 4.1 above. Against `main` it reports no new cycle. Suggested wording: "`check_sections.py` finds no new cycle against main".

## N01 — The rewritten item's first line (line 1291) runs to 149 characters, where the item's other lines wrap near 90; rewrap it.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| New item, KhovanovHomology part (line 1290–1293) | KhovanovHomology 7.1–7.8 at this head | 7.1 carrier in `S³ × [0,1]` and `ℝ³ × [0,1]`, composition, boundary-fixed equivalence; 7.2 collars, cylindrical ends; 7.4 movies; 7.5 statement; 7.6 count; 7.7–7.8 maps | true | none |
| New item, KnottedSurfaceMovies part (line 1293–1294) | KnottedSurfaceMovies 4.1, 4.2, 4.5 and its scope | 4.1 fifteen schemata; 4.2 for every compact oriented `F`, `E ⊂ ∂F × (0,1)`; 4.5 disc of radius `R`, `E = ∅` gives KhovanovHomology 7.5 | true | none |
| Movie Euler count, KnottedSurfaceMovies 4.2 against KhovanovHomology 7.6 | sphere and torus `∅ → ∅`; pair of pants; strip `I × [0,1]`, `|E| = 2` | `χ − |E|/2`: 2, 0, −1, 0; event counts: `1+1 = 2`, `1−2+1 = 0`, `0−1+0 = −1`, no events `= 0` | agree | none |
| Completeness, negative control | movie (birth, death) against the empty movie, `∅ → ∅` | counts 2 and 0; every relation keeps the count (KhovanovHomology 7.6); realizations `S²` and `∅` inequivalent | consistent | none |
| 7.3's use of KhovanovHomology 7.5 | surface in `S³ × [0,1]` bounded by `−L₀ ⊔ L₁`, off `∞` | 7.5 now: cobordisms between realized plane diagrams; objects fixed by 7.1's last paragraph, unchanged from `main`; `1 + 2 < 4` for avoidance | hypotheses cover the use, as before | none |
| Headline *Height functions*, corollary of 7.1, against KhovanovHomology 7.6 | standard torus | `#min − #saddles + #max = 1 − 2 + 1 = 0`; movie count 0; `χ(T²) = 0` | agree | none |
| Line 1310, "KhovanovHomology's movie moves" | KhovanovHomology scope at head; KnottedSurfaceMovies 4.1 | schemata defined in KnottedSurfaceMovies 4.1, imported by KhovanovHomology 7.5; new item gives them to KnottedSurfaceMovies | out of date | C01 |
| Overview, lines 58–59 | KhovanovHomology's list of what it owns, at head | Layer 7 list: carrier, movies and realization, Euler count, functor; presentation theorem absent, KnottedSurfaceMovies named owner | out of date | C01 |
| Section order of 2.4, 3.2, 3.3, 4.1 | the four needs lines | 2.4→3.2; 3.2→3.3, 4.1; 3.3→3.2; 4.1→2.4. Drop 3.3→3.2: 2.4→3.2→4.1→2.4 remains; drop 2.4→3.2 too: 0 cycles | cycle, on `main` | C02 |
| 3.3's need of 3.2 | 3.3's bullets and Checks | uses closed `e(f)` only: `Q_W([Σ],[Σ])`, `ℂP²` gives `e = d²`, parallel tori `e = 0`; no relative number | need unused | C02 |
| Supply across the three roadmaps | SurfacesInFourManifolds 7.3 → KhovanovHomology 7.5 → KnottedSurfaceMovies 4.5 → 4.2 → 2.3 → SurfacesInFourManifolds 7.1 | 7.1 needs 1.1, Layers 5–6, GeometricTopology 1.3.1; Layer 6 needs KhovanovHomology 7.1 only; no section of 7.1's needs reaches 7.5 | acyclic by section; section check: no new cycle | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (rewritten item) | KhovanovHomology Layer 7 | yes, at this head | yes: 7.1, 7.2, 7.4, statement in 7.5, 7.6, 7.7–7.8 as the item lists them | an ownership line, not a need |
| Scope and ownership (rewritten item) | KnottedSurfaceMovies Layer 4 | yes, at this head | yes: schemata 4.1, theorem rel boundary in `(F × I) × [0,1]` 4.2, `ℝ³` case 4.5 | its own scope claims the same |
| 7.3 | KhovanovHomology 7.3 | yes, unchanged | yes: affine chart and infinity cylinder | |
| 7.3 | KhovanovHomology 7.4 | yes, unchanged | yes: movies of plane diagrams | |
| 7.3 | KhovanovHomology 7.5 | yes, rewritten here | yes: every link cobordism between realized diagrams is equivalent to a movie's realization | now taken from KnottedSurfaceMovies 4.5 |
| 7.3 | KhovanovHomology 7.6 | yes, unchanged | yes: count `#births − #saddles + #deaths = χ(Σ)` | |

Previous review (of pull request #6433, accepted with no findings): its only remark, an untouched-text correction about Layer 5's dimensions after §5.4, concerns a section that pull request adds. This head has no §5.4, so there is nothing to repair here.

Dependency check output: `depcheck: 41 roadmaps, 139 edges, 0 problem(s)` (no UPWARD or CYCLE line).

Overlap check: read FourDimensionalTorusSurgery, SkeinLasagnaModules (open) and KnottedSurfaceMovies, GeometricTopology, CerfTheory (main). None of them owns the movie theorem or the moves except KnottedSurfaceMovies, which owns them (Layer 4) as the new item says; KhovanovHomology states the `ℝ³` case in 7.5. Nothing they own is shared with this roadmap's own objects. Pull request #6433 also changes this folder (it adds §5.4); the two heads merge cleanly and touch different lines.

- Source locators checked against the text: 0. None of the seeded sample (1.2–7.1) lies in the changed or affected passages, and the change adds no locator. No locator is flagged as unverified.
- Library declarations opened: none needed; the change names no declaration. The two Lean names the citation resolver could not find, `IsNeatEmbedding.mfderiv_boundaryCoord_ne_zero` and `NeatIsotopy.exists_diffeotopy`, are declared in this roadmap's `Suggested.lean`.
- Cross-roadmap citations resolved: 6 (table above), at this head; KhovanovHomology's and KnottedSurfaceMovies's scope and contract sections read against the new item.
- Record: no layer, heading or item removed or renumbered; `Suggested.lean` unchanged since `84200f8`.
- Automatic checks: all passed on the worker's run. Repository section check on the three roadmaps: one cycle (C02), none new against `main`.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; no `set_option`, no `lemma`.
- Authors of the cited sources (Hirsch, Gompf, Stipsicz, Rolfsen, Massey): none matches the pull request's author.

Source independence: changed passages only: 1 passage (the rewritten ownership item) compared with 0 sources, since it cites none; largest share hirsch1976, 9 of 13 locators, unchanged and not readable; contents not compared, since no layer is added, removed or reordered.

Research link: the README's targets are prerequisites of the SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies roadmaps (README, Downstream consumers). Through KhovanovHomology 7.5–7.6, 7.3 connects neat surfaces to the movie presentation behind the functoriality of Khovanov homology (Jacobsson 2004, as KhovanovHomology cites it). This rests on the READMEs.

Scope: mainstream mathematics — Hirsch, Differential Topology (Springer, GTM, 1976) and Gompf–Stipsicz, 4-Manifolds and Kirby Calculus (AMS, GSM 20, 1999), verified by their Crossref records; Massey, Pacific J. Math. 31 (1969), verified on its first page. The change adds no section, target or source.

## Not verifiable

- Nothing in the change. In untouched text: Hirsch 1976 (nine locators, recorded as uncertified), Rolfsen, Chapter 5, §D, and Gompf–Stipsicz, Proposition 1.2.3 (both waived) were not read.

Automatic checks set aside as false positives: rerun by hand, the check for changes outside the folder flagged the KhovanovHomology and KnottedSurfaceMovies folders, which this pull request revises in their own right. The worktree-cleanliness check flagged a Python bytecode cache created by my own run of the repository's section check; it has since been removed.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976 carries 9 of the README's 13 source locators, and neither its text nor its contents page could be read. The change adds no locator and does not rely on it.
