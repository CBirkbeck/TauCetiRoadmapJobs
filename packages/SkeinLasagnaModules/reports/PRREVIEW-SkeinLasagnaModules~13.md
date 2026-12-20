# Review of SkeinLasagnaModules (pull request #3777 at 4e7df65)

**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review is the line `core = true` in `metadata.toml`, which is right for a roadmap in four-dimensional topology, and no finding remains. There is one small correction (the description still calls three suppliers open that are now on main) and one format note and one question carried from the previous review; none blocks. One fact about the sources is left for the human reviewers.

## C01 — The description calls five suppliers "still open"; three of them are on main

"it consumes five roadmaps that are still open: GlNLinkHomologyFunctoriality and EquivariantGlNLinkHomology … SurfacesInFourManifolds … and KnottedSurfaceMovies". SurfacesInFourManifolds, KnottedSurfaceMovies and EquivariantGlNLinkHomology are now on the main branch, so a reader takes the roadmap to wait on five pull requests when it waits on two (the description's own merge-order paragraph lists only those two). The text that would be right: move the three names into the list of roadmaps on main in that sentence, and write "it consumes two roadmaps that are still open: GlNLinkHomologyFunctoriality for the gl(N) theories, their specializations and filtrations, and EquivariantKhovanovHomology for Lee's theorem and Rasmussen's invariant".

## N01 — The statement of Theorem 3.10 in §5.3 names neither the attaching link nor the sum over classes

Unchanged from the previous review: "`S₀^𝓗(W₄; L)` is the quotient of the cabled module of `W₁` by the three-handle coequalizers" (§5.3, line 692). The source's statement is, for each class `α'`, a quotient of the direct sum over the classes `α` reducing to `α'` of the cabled modules `S₀^{𝓗,α}(W₁; K, L)`, `K` the attaching link of the two-handles of `W₂`. Would "the cabled modules of `(W₁; K, L)` of §5.2, `K` the attaching link of the two-handles, summed over the classes as above" do?

## Questions for the author

- Carried from the previous review, the text being unchanged: §1.3 (line 255) computes `ι` and `μ` "through diffeomorphisms of the balls onto `ℝ³` that agree near the links". Is agreement on a closed ball containing the link meant? The disc theorem of GeometricTopology §3.3 gives that, and then independence of the choice follows; for agreement only near the link it would need every loop of links to act trivially on `KhR_N`, which I could not check and the README does not claim.

## Previous findings

- none: the previous report, of `42259b2`, had no finding. Its format note N01 and its question are not addressed by this change and are written again above.

## Verified sound

| Statement | Instances tried | Values computed (README / source or library) | Result | Change |
|---|---|---|---|---|
| `metadata.toml`: `core = true` | the content repository's list of core areas; the roadmap's subject | topic `math.GT`; builds invariants of smooth four-manifolds (topology), which is in the list; key on its own line after the topic, no `core = false` | correct | none |
| §4.3 `S₀^𝓗(S⁴) ≅ R` on `[∅]` (a statement of the unchanged README, recomputed) | `KhR₂`: local sphere, local unknotted torus; `R = ℤ`, `𝔽₂` | sphere: degree `(1−N)χ = −2 ≠ 0`, so `0`; torus by neck cutting: `Σ_{k=0}^{1} ε(X¹)[∅] = 2[∅]`, nonzero over `ℤ`, zero over `𝔽₂`; agrees with §§1.3, 3.6, 4.3 | consistent | none |

The rows for the untouched statements stand as in the previous review, of `42259b2`.

- The change: one line of `metadata.toml`; README and `Suggested.lean` are byte-identical to `42259b2`, so no statement, locator or citation changed, and the seeded sample falls in no changed passage.
- Cross-roadmap citations resolved again at this date: SurfacesInFourManifolds §§1.3, 2.4, 3.1, 3.2, 4.1, 6.3 and EquivariantGlNLinkHomology §§1.1, 6.1 on main; GlNLinkHomologyFunctoriality §§0.2, 6.2, 6.3, 7.2–7.4, 8.1, 8.3, 9.1 at its open head (`06b9950`); 17 headings opened, all present.
- Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. The merge order lists GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology directly before this roadmap.
- Section check: the content repository's script is not in this checkout, so I did not run it; the worker's run reports 35 lines of one kind, discussed under the checks set aside.
- Elaboration: `lake env lean` on `Suggested.lean` gives no message; the file declares nothing (no `sorry`, no `set_option`), so there is no `#check` comparison and no one-tactic probe.
- The pull request changes nothing outside the folder. Title and description against this head: see C01; the summary block and the rest of the prose agree with the head.
- Scope sources: journal data read from the arXiv record (Morrison–Walker–Wedrich: Geom. Topol. 26 (2022) 3367–3420) and from Crossref (Manolescu–Walker–Wedrich: Adv. Math. 425 (2023), 10.1016/j.aim.2023.109071; Manolescu–Neithalath: J. reine angew. Math. 2022, 10.1515/crelle-2022-0021); Ren–Willis has no journal reference in either. Framed `KhR_N` and lasagna fillings are stated in the two refereed handle papers (MWW22 lines 143–169, MN lines 160–179).
- Overlap check: read GlNLinkHomologyFunctoriality, AnnularKhovanovHomology (open), SurfacesInFourManifolds, KnottedSurfaceMovies, EquivariantGlNLinkHomology (main) as in the previous review, whose result stands since no text changed: tangles rel boundary points are KnottedSurfaceMovies §§1.1, 1.3 (cited), filtered movie maps GlNLinkHomologyFunctoriality §9.1 (cited); the lasagna operad, modules and blob complex are this roadmap's only.

Source independence: changed passages only; the change is one metadata line, so 0 passages compared with 0 sources. Largest share Ren–Willis, about 30 of about 110 named citations; the diff adds, removes and reorders no layer, so the arrangement stands as compared earlier: independent.

Research link: Layers 2–5 build the skein lasagna modules of Morrison–Walker–Wedrich (2022) with the handle formulas of Manolescu–Neithalath (2022) and Manolescu–Walker–Wedrich (2023); Layer 7 is the Lee module and lasagna `s`-invariants with which Ren–Willis (2024 preprint) detect an exotic pair of knot traces. Rests on the README overview and Ren–Willis §1.

Scope: mainstream mathematics — Morrison–Walker–Wedrich, Geom. Topol. 26 (2022); Manolescu–Neithalath, J. reine angew. Math. (2022); Manolescu–Walker–Wedrich, Adv. Math. 425 (2023); venues from the arXiv record and Crossref. Layer 7 rests on the Ren–Willis preprint, counted together with these. The author coauthored the first, which is refereed.

## Not verifiable

- Numbering in the journal versions of the sources: not read; the README cites the arXiv versions explicitly.
- Whether loops of links act trivially on `KhR_N` (the question above): no source read states it.
- The section check, run by me: the script is not in this checkout.

Automatic checks set aside as false positives: the section check's 35 lines saying that no roadmap is named SurfacesInFourManifolds, EquivariantGlNLinkHomology or GlNLinkHomologyFunctoriality. The check looks for those folders in this branch's own tree, which predates the first two reaching main and never holds the third (an open supplier earlier in the merge order); every cited section exists on main or at that open head.

## Source issues

- **Misprint** in Morrison–Walker–Wedrich, arXiv:1907.12194v3, at Definition 5.3, p. 22: the source says the surface of a filling of `W` is properly embedded in `X` minus the balls; it should be `W` minus the balls; affects nothing.

## For the human reviewers

- Ren–Willis (arXiv:2402.10452v3), the source with the largest share of locators (about 30 of about 110), and Morrison–Walker–Wedrich, *Invariants of surfaces* (arXiv:2401.06600v3), are cited in README References as arXiv preprints only; the other sources carry journal references.
