# Review of TanglesLongKnotsAndSatellites (pull request #3779 at 6e9025b)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The only change since the previous review is the line `core = true` in `metadata.toml`, which is right for a roadmap in knot theory; no statement, section, source or Lean declaration changed, and the previous review had no finding. There is no small correction and one format note, carried from the previous round, which does not block. One question to the author stands, and two facts about sources are left to the human reviewers.

## N01 — The closure formula of §1.3 refers forward to §3.1, which its *Needs:* line does not list

The closure formula takes its loops `βᵢ`, `τᵢ` "as in 3.1" (line 258), while 1.3's *Needs:* line (line 273) names only §1.2 and suppliers. No cycle arises (3.1 needs only §1.2). Either list §3.1 there, or say in 1.3 that only the definition of the loops is borrowed.

## Questions for the author

- Does KnottedSurfaceMovies §1.1 admit `M = C`? Its conventions take `M` a compact smooth 3-manifold with boundary and a fixed collar, while this README makes `C = D² × [0, 1]` a manifold with corners (Conventions, lines 81–83) and uses it as that `M` in 1.1. I could not tell whether that carrier allows corners away from the marked points or a corner smoothing is silently applied; in the second case the corner-smoothing comparison of 1.1 would be consumed before it is built. This head does not touch the passage.

## Previous findings

- The previous review, of `2f00bb9`, had no finding (no R01).
- N01 (1.3 refers forward to 3.1) — not repaired: "as in 3.1" at line 258, *Needs:* line 273 unchanged; written again above as a format note.
- Question (KnottedSurfaceMovies §1.1 and corners): not addressed by this head; asked again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `metadata.toml`: `core = true` | subject of the six layers; neighbouring roadmaps on main | tangles, knot groups, satellites, two-bridge knots: topology; topic `math.GT`; GeometricTopology and GraphManifolds on main both carry `core = true` | correct key, correct place (after the topic) | none |
| 4.1 torus-knot group `⟨u, v | uᵖ = v^q⟩` (`TorusKnotGroup`, `nonempty_knotGroup_torusKnot_mulEquiv`) | `(p, q) = (2, 3)`, `(1, q)`, `(0, 1)`; abelianization | abelianization `ℤ² / ⟨(p, −q)⟩ ≅ ℤ` for coprime `p, q`, as `H₁` of a knot exterior; `(1, q)`: `u = v^q`, group `ℤ`; `(0, 1)`: relator `v⁻¹`, group `ℤ` (unknots) | true, junk-free at the degenerate coprime pairs | none |

The diff changes no statement; the rows for all other statements stand as in the previous review, of `2f00bb9`.

- Change since `2f00bb9`: one inserted line in `TauCetiRoadmap/TanglesLongKnotsAndSatellites/metadata.toml`; `README.md` and `Suggested.lean` are byte-identical to the head the previous review read; no file changed outside the folder.
- Venues verified for the scope line (publisher metadata by DOI): Schubert, Acta Math. 90 (1953), 131–286; Seifert, Quart. J. Math. 1 (1950), 23–32; Riley, Quart. J. Math. 35 (1984), 191–208; Macasieb–Petersen–van Luijk, Proc. Lond. Math. Soc. 103 (2011), 473–507; Budney, Topology 46 (2007), 1–27.
- Cross-roadmap citations resolved on main: KnottedSurfaceMovies §1.1 ("Tangles rel boundary and their paths"); SurfaceGroupCharacterVarieties §§0.1, 0.4, 0.7 and 7.5; GraphsOfSpaces and DiagrammaticCoherence are on main.
- Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else.
- The head merges with main without conflict.
- Pull request text: title and description read against this head; no sentence is contradicted, and the added metadata line is not a change a reader of the description needs stated.
- Overlap check: read GeometricTopologyPartII, GraphManifolds, GeometricTopology (main) as in the previous review; the change moves no ownership: Riley's normal form, criterion and polynomial and the `J(k, l)` groups are owned here; the Artin action by GeometricTopology 4.2.8; coordinate-free double-twist identities by SurfaceGroupCharacterVarieties §0.7; stacking laws by DiagrammaticCoherence §1.1; tangles rel boundary by KnottedSurfaceMovies §1.1.

Source independence: changed passages only; the diff changes no prose, so 0 passages compared with 0 sources; largest share MPvL, as in the previous reviews (17 of 35 citations); arrangement not compared again, the diff adds, removes and reorders no layer. Schubert, Schultens, Burde–Zieschang, Rolfsen, Lickorish could not be read.

Research link: Layer 6 supplies the `J(k, l)` groups, Riley's normal form and the Riley polynomial that Macasieb–Petersen–van Luijk (2011) use for character varieties of two-bridge knots; Layer 5 states Schubert's genus formula (1953) and Seifert's satellite Alexander formula (1950). Rests on the README (§6.4, Downstream consumers) and MPvL §§2–3.

Scope: mainstream mathematics — knot theory: Schubert, Acta Math. 90 (1953); Seifert, Quart. J. Math. 1 (1950); Riley, Quart. J. Math. 35 (1984); Macasieb–Petersen–van Luijk, Proc. Lond. Math. Soc. 103 (2011); Budney, Topology 46 (2007); venues verified from publisher DOI metadata. No cited author is the pull request's author.

## Not verifiable

- Schubert 1953 and Schultens 2021, Theorem 2 (5.3): no legal copy found; unchanged by this head.
- Rolfsen §3.D and Hoste–Shanahan, Proposition 1 (6.2): not readable; the presentations were read in MPvL §2.3, which cites them.
- Burde–Zieschang, Lickorish, Seifert 1950, Riley 1984, Habegger–Lin 1990: as in the previous reviews; no changed passage rests on them.
- The content repository's section check is not available in this checkout, so I did not run it myself.

Automatic checks set aside as false positives: four lines of the section check say that the *Needs:* citations of KnottedSurfaceMovies §1.1 (in 1.1) and of SurfaceGroupCharacterVarieties §§0.1, 0.4, 0.7 (in 6.4) resolve to nothing. The check read the branch's own tree, which predates those texts reaching main; on main KnottedSurfaceMovies exists with its §1.1, and SurfaceGroupCharacterVarieties has §§0.1, 0.4 and 0.7 under those numbers. The citations hold, and the lines disappear once the branch contains main.

## Source issues

- **Error** in MPvL at Remark 2.3, printed page 9 (arXiv version): the source says the representations for `(λ₀, r₀)` and `(λ₀⁻¹, r₀)` are conjugate in general only in a group larger than `SL₂(ℂ)`, and not in `SL₂(ℂ)` for `r₀ = 0`; it should be that for `r₀ ≠ 2` they are conjugate in `SL₂(ℂ)`, and for `r₀ = 2`, `λ₀² ≠ 1` not conjugate even in `GL₂(ℂ)`; affects a stated result.

## For the human reviewers

- README 6.1, lines 712–714, restates inline, with its locator, the four continued-fraction words of the 4-plat list in MPvL §2.3. I treated them as formulas, not as reused material.
- README 5.4 and References cite McConkey–Seaton, arXiv 2509.22939 (September 2025, a preprint), only as a readable restatement of Lickorish, Theorem 6.15; the primary locators (Seifert 1950, Lickorish) could not be read.
