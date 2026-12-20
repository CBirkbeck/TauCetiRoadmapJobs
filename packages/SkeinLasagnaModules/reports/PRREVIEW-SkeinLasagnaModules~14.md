# Review of SkeinLasagnaModules (pull request #3777 at 3e1bb09)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the rewording of the *Needs:* lines of §§1.3, 1.4, 2.4 and 7.1 ("the GlNLinkHomologyFunctoriality roadmap §§…") removes those sections' needs on the two open suppliers from the section graph, and it does so permanently, also once the suppliers are on main. The mathematics is untouched and the move of the former §8.4 into Scope and ownership is sound. There is one small correction (the description's paragraph about this wording) and one format note and one question carried from the previous review; one fact about the sources is left for the human reviewers.

## R01 (P2) — The reworded *Needs:* lines of §§1.3, 1.4, 2.4 and 7.1 state no need on GlNLinkHomologyFunctoriality or EquivariantKhovanovHomology, before and after those roadmaps reach main

Work is scheduled section by section from these lines. With the wording "the GlNLinkHomologyFunctoriality roadmap §§0.2, 6.2–6.3, 7.2–7.3, 8.1, 8.3" (line 279, and likewise lines 317, 419, 784–785) the repository's reader of *Needs:* lines takes nothing from the phrase, so §1.3 (the framed gl(N) theories) can be started before the sphere theory of GlNLinkHomologyFunctoriality §8.3 exists, and §7.1 before Lee's theorem of EquivariantKhovanovHomology §5.3. The description says the name is unresolved "only among the roadmaps in the branch"; the loss does not end when the suppliers merge.

How I know: I ran the repository's section reader on a scratch copy of this head with the two suppliers' folders added at their open heads (the state of main when this pull request merges). It reads, for §1.3, only §§1.1–1.2, EquivariantGlNLinkHomology §1.1, KhovanovHomology §5.4 and GeometricTopology §3.3; for §1.4, §1.3 and EquivariantGlNLinkHomology §6.1; for §2.4, §2.3 and GeometricTopology §3.3; for §7.1, §§1.3–1.4 alone. With the wording of the previous head on the same tree it reads all of them: GlNLinkHomologyFunctoriality §§0.2, 6.2, 6.3, 7.2, 7.3, 8.1, 8.3 for §1.3; §§6.2, 7.4, 8.3, 9.1 for §1.4; §8.1 for §2.4; §§4.3, 7.1, 7.2 and EquivariantKhovanovHomology §§5.3, 5.4, 7.1–7.6 for §7.1. That is 23 section edges lost. The word "roadmap" between the name and the sign is what breaks the reading: the reader accepts the name directly before `§`, `§§` or `Layer`.

The smallest change: write the four lines as they were, the roadmap's name directly before the sign: `GlNLinkHomologyFunctoriality §§0.2, 6.2–6.3, 7.2–7.3, 8.1, 8.3` (§1.3); `GlNLinkHomologyFunctoriality §§6.2, 7.4, 8.3, 9.1` (§1.4); `GlNLinkHomologyFunctoriality §8.1` (§2.4); `GlNLinkHomologyFunctoriality §§4.3, 7.1–7.2; EquivariantKhovanovHomology §§5.3–5.4; EquivariantKhovanovHomology Layer 7` (§7.1). On this branch the section check then reports those 18 references as naming no roadmap, because the two suppliers are not in the branch's tree; that is a property of the check while a supplier is still open, not a defect of the README (every cited heading exists at the suppliers' heads, see below), and it ends when they merge. It is no reason to write the needs in a form that is never read.

## C01 — The description's third paragraph presents the lost needs as lasting only while the suppliers are open

"The section check resolves a roadmap's name only among the roadmaps in the branch and reads this form as no stated need, so these four sections' needs on the two roadmaps are not in the stated section graph". The second half is true at every later date as well (R01), which the sentence does not say. Once the *Needs:* lines carry the plain form again, the paragraph is out of date; the text that would be right then: "In §§1.3, 1.4, 2.4 and 7.1 the *Needs:* lines cite sections of the two open roadmaps; every cited id exists at their heads, and the section check cannot resolve them on this branch until those roadmaps are on main."

## N01 — The statement of Theorem 3.10 in §5.3 names neither the attaching link nor the sum over classes

Unchanged from the previous review: "`S₀^𝓗(W₄; L)` is the quotient of the cabled module of `W₁` by the three-handle coequalizers" (§5.3). The source's statement is, for each class `α'`, a quotient of the direct sum over the classes `α` reducing to `α'` of the cabled modules `S₀^{𝓗,α}(W₁; K, L)`, `K` the attaching link of the two-handles of `W₂`. Would "the cabled modules of `(W₁; K, L)` of §5.2, `K` the attaching link of the two-handles, summed over the classes as above" do?

## Questions for the author

- Carried, the text being unchanged: §1.3 computes `ι` and `μ` "through diffeomorphisms of the balls onto `ℝ³` that agree near the links". Is agreement on a closed ball containing the link meant? The disc theorem of GeometricTopology §3.3 gives that, and then independence of the choice follows; for agreement only near the link it would need every loop of links to act trivially on `KhR_N`, which I could not check and the README does not claim.

## Previous findings

- none: the previous report, of `4e7df65`, had no finding. Its small correction C01 (three suppliers called "still open" that are on main) is repaired: the description now reads "it consumes two roadmaps that are still open". Its format note N01 and its question are written again above.

## Verified sound

| Statement | Instances tried | Values computed (README at this head / at `4e7df65` or supplier head) | Result | Change |
|---|---|---|---|---|
| *Needs:* of §1.3 (line 279) | section reader, suppliers' folders present | head: 5 needs, none on GlNLinkHomologyFunctoriality / before: 12 needs, 7 on its §§0.2, 6.2, 6.3, 7.2, 7.3, 8.1, 8.3 | edges lost | R01 |
| *Needs:* of §1.4 (line 317) | same | head: §1.3, EquivariantGlNLinkHomology §6.1 / before: also GlNLinkHomologyFunctoriality §§6.2, 7.4, 8.3, 9.1 | edges lost | R01 |
| *Needs:* of §2.4 (line 419) | same | head: §2.3, GeometricTopology §3.3 / before: also GlNLinkHomologyFunctoriality §8.1 | edge lost | R01 |
| *Needs:* of §7.1 (lines 784–785) | same | head: §§1.3, 1.4 / before: also GlNLinkHomologyFunctoriality §§4.3, 7.1, 7.2, EquivariantKhovanovHomology §§5.3, 5.4, 7.1–7.6 | 11 edges lost | R01 |
| Cited supplier headings | each id of the four lines, at heads `06b9950` and `3948207` | GlNLinkHomologyFunctoriality 0.2, 4.3, 6.2, 6.3, 7.1–7.4, 8.1, 8.3, 9.1: all headings present; EquivariantKhovanovHomology 5.3, 5.4, Layer 7 (7.1–7.4 seen): present | citations hold | none |
| Former §8.4 moved to Scope and ownership | references to §8.4 in the head; content of the moved list | no "8.4" left in the README; the six items (Morrison–Walker Theorems 5.2.1, 7.2.1, product formula, comparison, exact triangle, homotopy-coherent theories) all appear after "Beyond Layer 8:"; it held no target, so none is removed | consistent | none |

The rows for the untouched statements stand as in the previous review, of `4e7df65`.

- The change: 26 lines of the README (four *Needs:* lines, §8.4 moved into the scope paragraph); `Suggested.lean` and `metadata.toml` (`core = true`) unchanged. No statement, locator or source changed; of the seeded sample, §§2.4 and 7.1 fall in changed passages only by their *Needs:* lines (R01).
- Cross-roadmap citations resolved: 14 headings opened at the two open heads, all present.
- Dependency check: `depcheck: 51 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line; the same 175 edges with the README of `4e7df65`, so the roadmap-level edges are unaffected. The merge order lists GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology directly before this roadmap.
- Section check on this head: `sections: 0 finding(s)`. It is silent because the reworded lines are not read (R01); with the earlier wording and the suppliers present it reports only the former §8.4 as a section without needs, which the move settles.
- Elaboration: `lake env lean` on `Suggested.lean` gives no message; the file declares nothing, so there is no `#check` comparison and no one-tactic probe.
- The pull request changes nothing outside the folder. Title and description against this head: the title, the summary block and the first two paragraphs agree with the head (new roadmap, two open suppliers, nine on main named); the third paragraph is C01.
- Overlap check: read GlNLinkHomologyFunctoriality, AnnularKhovanovHomology (open), SurfacesInFourManifolds, KnottedSurfaceMovies, EquivariantGlNLinkHomology (main) as in the previous reviews, whose result stands since no owned object changed: tangles rel boundary points are KnottedSurfaceMovies §§1.1, 1.3 (cited), filtered movie maps GlNLinkHomologyFunctoriality §9.1 (cited); the lasagna operad, modules and blob complex are this roadmap's only.

Source independence: changed passages only; the changed passages are citation lines and a scope sentence moved unchanged in wording, so 0 new passages compared with 0 sources. Largest share Ren–Willis, about 30 of about 110 named citations; a section holding no target was folded into the scope paragraph and no layer was added, removed or reordered, so the arrangement stands as compared earlier: independent.

Research link: Layers 2–5 build the skein lasagna modules of Morrison–Walker–Wedrich (2022) with the handle formulas of Manolescu–Neithalath (2022) and Manolescu–Walker–Wedrich (2023); Layer 7 is the Lee module and lasagna `s`-invariants with which Ren–Willis (2024 preprint) detect an exotic pair of knot traces. Rests on the README overview and Ren–Willis §1.

Scope: mainstream mathematics — Morrison–Walker–Wedrich, Geom. Topol. 26 (2022); Manolescu–Neithalath, J. reine angew. Math. (2022); Manolescu–Walker–Wedrich, Adv. Math. 425 (2023); venues from the arXiv record and Crossref. Layer 7 rests on the Ren–Willis preprint, counted together with these. The author coauthored the first, which is refereed.

## Not verifiable

- Numbering in the journal versions of the sources: not read; the README cites the arXiv versions explicitly.
- Whether loops of links act trivially on `KhR_N` (the question above): no source read states it.

## Source issues

- **Misprint** in Morrison–Walker–Wedrich, arXiv:1907.12194v3, at Definition 5.3, p. 22: the source says the surface of a filling of `W` is properly embedded in `X` minus the balls; it should be `W` minus the balls; affects nothing.

## For the human reviewers

- Ren–Willis (arXiv:2402.10452v3), the source with the largest share of locators (about 30 of about 110), and Morrison–Walker–Wedrich, *Invariants of surfaces* (arXiv:2401.06600v3), are cited in README References as arXiv preprints only; the other sources carry journal references.
