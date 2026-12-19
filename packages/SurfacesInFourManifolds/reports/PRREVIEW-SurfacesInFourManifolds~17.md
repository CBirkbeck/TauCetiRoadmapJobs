# Review of SurfacesInFourManifolds (pull request #7229 at 347687e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 108 changed lines since `992c940`. This folder is unchanged since the previous review (at `16a3d48`), which had no finding; the one commit since then changes only KhovanovHomology, so I read every repointed citation again against LinkDiagrams and KhovanovHomology as they stand at this head. LinkDiagrams §§3.1–3.4 are still, word for word apart from section numbers, the text KhovanovHomology §§7.1–7.4 carries at this head, KhovanovHomology 7.5–7.6 state what 7.3 uses, and every changed statement is true: the folder is accepted, with no finding. Two small corrections and one format note remain, none blocking; the corrections concern untouched text and are for a separate pull request. For a human: at this head KhovanovHomology states the link-cobordism carrier in full beside LinkDiagrams and does not name LinkDiagrams; a later commit of the branch (`6596a41`) makes those units cross-references to LinkDiagrams, with this folder unchanged. Hirsch 1976, which carries most of the roadmap's locators, is unread; the change does not rely on it.

## C01 — Untouched text: README, the *Needs:* lines of 3.2 and 3.3 (lines 646 and 712) need each other, with a longer cycle through 2.4 and 4.1 (lines 532–535, 779)

3.2 needs "Layer 3.3 (intersections and linking numbers)" and 3.3 needs "§§3.1–3.2"; in addition 2.4 needs "Layers 3.1–3.2 for the surface case", 3.2 needs 4.1, and 4.1 needs 2.4. These sections cannot be put in an order of work. The text is on `main` and the change does not touch it; the repository's section check reports nothing new against `main`.

3.3 uses only the closed normal Euler number of 3.1. One repair: write "§3.1" for "§§3.1–3.2" on 3.3's line; then move 2.4's surface bullet into a new section at the end of Layer 3, with needs 2.4 and 3.1–3.2, and drop "Layers 3.1–3.2 for the surface case" from 2.4's line.

## C02 — Untouched text: README, three lists of GeometricTopology sections carry no section sign, on lines whose other citations this change rewrote

The lists are "GeometricTopology 6.1, 6.5" on 6.2's *Needs:* line (line 1045), "GeometricTopology 1.2, 1.3, 6.1, 6.5" in the Layer 6 Dependencies (line 1149) and "GeometricTopology 1.3.1 and 6.5" in the Layer 7 Dependencies (line 1241). A bare id after the first of a list is read by the repository's tools as possibly this roadmap's own, and this roadmap has its own 1.3 and 6.1: a section 6.5 added here later would silently take GeometricTopology 6.5 away from 6.2. The change did not write these lists. "GeometricTopology §§6.1, 6.5", "GeometricTopology §§1.2, 1.3, 6.1, 6.5" and "GeometricTopology §§1.3.1 and 6.5" would fix them.

## N01 — On the rewritten lines 1231 and 1241, "KhovanovHomology 7.5–7.6" lacks the "§§" that the LinkDiagrams citations beside it carry; "KhovanovHomology §§7.5–7.6" would match.

## Previous findings

The previous review (of `16a3d48`) had no finding. Its other remarks, at this head:

- C01 (the closing sentence of Downstream consumers, lines 1262–1264, credits KhovanovHomology Layer 7 with link cobordisms) — no longer applies: KhovanovHomology Layer 7 at this head again has §7.1 "Collared link cobordisms" with its statement (and keeps the heading and statement at the branch's later commits), so "their link cobordisms" has a referent. Not raised again.
- C02 (the description names no order against #7143) — repaired: the description now has the paragraph "Pull request #7143 also revises KhovanovHomology and KnottedSurfaceMovies, in the other direction … Whichever merges second is rebased on the first", naming this README among the conflicting files. The conflict is still there (this head against #7143's head `551a20b`: KhovanovHomology, KnottedSurfaceMovies and this README).
- C03, C04, N01 — not repaired (the folder is unchanged); raised again as C01, C02 and N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Convention 5, agreement with LinkDiagrams' slice convention (128–129) | `Y × [a, b]` oriented `(∂_t, frame of Y)` | top: outward `+∂_t`, boundary `+Y`; bottom: outward `−∂_t`, boundary `−Y`; LinkDiagrams Conventions 2: `(time, link)`, `dt(u) > 0` | agree | none |
| Convention 10, `∂Σ = −L₀ ⊔ L₁` as LinkDiagrams' (151) | cylinder `K × [0, 1]` | here `−K ⊔ K`; LinkDiagrams §3.1 "`∂Σ = −L₀ ⊔ L₁`", its Check: `L₀ ⊔ L₁` would make the cylinder no cobordism `K → K` | agree | none |
| 1.3, slab case through LinkDiagrams §3.2 (351–354) | LinkDiagrams §3.2 at head | collar straightening for neat surfaces; constant cylindrical ends, `ℝ³ × [0, 1]` into `ℝ³ × ℝ` | stated there | none |
| 6.2, carrier, equivalence, composition (1009–1017) | LinkDiagrams §§3.1–3.4 against KhovanovHomology §§7.1–7.4, both at this head | word diff: only `7.x → 3.x`, `8.x → 2.x`, `4.3 → 2.9`, "based-link point of Layer 5" → "marks of §1.4" | same objects | none |
| 6.2, composition by gluing and stacking | `t ↦ t/2` on `S³ × [0, 2]` | derivative `1/2 > 0`; `−L₀ ⊔ L₁` and `−L₁ ⊔ L₂` glue to `−L₀ ⊔ L₂` | consistent | none |
| 6.2, knot-cobordism comparison (1021–1023) | LinkDiagrams §3.1, second paragraph | states: a connected link cobordism between one-component links extends along its collars to a `TauCeti.KnotCobordism` | covers the use | none |
| 7.3, movie Euler count equals Morse count (1227–1228) | sphere, pair of pants, torus | KhovanovHomology 7.6: `1−0+1 = 2`, `0−1+0 = −1`, `1−2+1 = 0`; `χ`: 2, −1, 0 | agree | none |
| 7.3, avoiding the infinity cylinder (1224–1226) | arc `{∞} × [0, 1]`, surface, four-manifold | `1 + 2 = 3 < 4`: generic intersection empty | consistent | none |
| 7.3, affine chart of LinkDiagrams §3.3 | inverse chart at radius `r = ‖y‖` | `4r² + (r² − 1)² = (1 + r²)²`, so the image lies on `S³` | agree | none |
| 7.3, "which KhovanovHomology 7.5 presents by a movie" | 7.5 at this head and at `6596a41` | head: "the decorated category of §7.1", needs §§7.1–7.4, 8.4–8.6, text identical to LinkDiagrams §3.1; later commit: "of LinkDiagrams §3.1" | covers the use; two texts of one carrier at this head | none here (see For the human reviewers) |
| Overview and Scope ownership sentences (56–60, 1291–1294) | LinkDiagrams scope; KhovanovHomology 7.5–7.8 at head | LinkDiagrams owns carrier, collars, chart, movies (Layer 3); KhovanovHomology: theorem, moves, count, Khovanov maps | true of LinkDiagrams; KhovanovHomology at head also states §§7.1–7.4 | none here |
| `Suggested.lean` docstring, §7.2 not statable (line 53) | LinkDiagrams and KhovanovHomology `Suggested.lean` | both say the pins have `TauCeti.KnotCobordism` but no category of collared link cobordisms | docstring right | none |
| Needs of 2.4, 3.2, 3.3, 4.1 | the four lines | 3.2 → 3.3 (646), 3.3 → 3.2 (712), 2.4 → 3.2 (535), 4.1 → 2.4 (779) | cycle, on `main` | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | LinkDiagrams §3.1 | yes, at this head | yes: carrier, boundary-fixed equivalence, composition, knot-cobordism comparison | same text as KhovanovHomology §7.1 at this head |
| 6.2 | GeometricTopology §§6.1, 6.5 | yes, on `main` | yes: slice genus, link cobordisms | unchanged |
| 6.2 | Tau Ceti `KnotCobordism`, `.genus`, `SmoothSliceSurface`, `IsSmoothlySlice`, `sliceGenus` | yes, at the pin | yes | unchanged |
| 7.3 | LinkDiagrams §3.3 | yes | yes: point at infinity, chart, avoidance of its cylinder | |
| 7.3 | LinkDiagrams §3.4 | yes | yes: local events, movies, realization as cobordisms | |
| 7.3 | KhovanovHomology 7.5 | yes, at this head | yes: presentation and completeness by movies | on its own §7.1, the same text as LinkDiagrams §3.1 |
| 7.3 | KhovanovHomology 7.6 | yes, at this head | yes: `#births − #saddles + #deaths = χ(Σ)` | |
| 7.3 | GeometricTopology 6.5 | yes, on `main` | yes | unchanged |
| 7.3 | TangentialBordism 2.1 | yes, on `main` | yes: relative transversality | unchanged |
| 1.3 (closing paragraph) | LinkDiagrams §3.2 | yes | yes: collar straightening, cylindrical ends | not a need of 1.3 |
| Conventions 5 and 10 | LinkDiagrams Conventions 2 | yes | yes | |
| Scope and contracts | LinkDiagrams Layer 3; KhovanovHomology 7.5, 7.6 | yes | yes | |

- Source locators checked against the text: 0. No changed passage cites a source; of the seeded sample only 6.2 and 7.3 lie in changed text and neither carries a locator; the README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.KnotCobordism` (`TauCeti/KnotTheory/Cobordism/Basic.lean`), `TauCeti.IsSmoothlySlice` (`TauCeti/KnotTheory/Slice/Basic.lean`), `TauCeti.SmoothSliceSurface` and `TauCeti.sliceGenus` (`TauCeti/KnotTheory/Slice/Genus.lean`).
- Cross-roadmap citations resolved: 12 rows above, at this head and on `main`.
- Record: no layer, heading or item removed or renumbered; one heading added (the LinkDiagrams contract); in `Suggested.lean` one docstring line changed and no declaration.
- Dependency check: `depcheck: 52 roadmaps, 183 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; no `set_option`, no `lemma`.
- Changes outside the folders this pull request owns: none.
- The branch: `347687e..d931e16` (nine later commits) do not change this folder; `6596a41` among them turns KhovanovHomology §§7.1–7.4 into units "Owned by LinkDiagrams §3.x" and makes its §7.5 need LinkDiagrams §§2.4–2.6, 3.1–3.4.

Overlap check: read KnottedSurfaceMovies (on `main` and at #7143's head), FourDimensionalTorusSurgery and SkeinLasagnaModules (open), GeometricTopology and CerfTheory (on `main`); nothing shared with this roadmap's own objects. The link-cobordism carrier is not this roadmap's: LinkDiagrams Layer 3 owns it, KhovanovHomology §7.1 states the same text at this head (cross-referenced to LinkDiagrams at the branch's later commits), and GeometricTopology 6.5's link cobordisms are compared in 6.2, not owned here. #6433 merges cleanly with this head; #7143 conflicts in this README, and the description says so.

Source independence: changed passages only. 11 changed passages read, none cites a source, so 0 passages compared with sources; largest share hirsch1976, 9 of the 12 locators outside the references, unread and untouched by the change; contents not compared, since no layer is added, removed or reordered.

Research link: the README's targets are prerequisites of the SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies roadmaps (README, Downstream consumers). Through KhovanovHomology 7.5–7.6, section 7.3 ties neat surfaces to the movie presentation behind the functoriality of Khovanov homology (Jacobsson 2004, as KhovanovHomology cites it). This rests on the READMEs.

Scope: mainstream mathematics — Hirsch, Differential Topology (Springer, GTM, 1976) and Gompf–Stipsicz, 4-Manifolds and Kirby Calculus (AMS, GSM 20, 1999), verified by their Crossref records; Massey, Pacific J. Math. 31 (1969), verified on its first page. The change adds no section, target or source.

## Not verifiable

- Nothing in the change.
- In untouched text: Hirsch 1976 (recorded as uncertified), Rolfsen, Chapter 5, §D, and Gompf–Stipsicz, Proposition 1.2.3 (both waived) were not read.

## Source issues

- none

## For the human reviewers

- At `347687e`, `TauCetiRoadmap/KhovanovHomology/README.md` states §§7.1–7.4 in full and never names LinkDiagrams, so the carrier this README credits to LinkDiagrams §3.1 has two texts; commit `6596a41` of the same branch makes them cross-references. This folder is identical at the branch tip `d931e16`.
- Not tested: Hirsch 1976 carries 9 of the README's 12 locators outside the references, and neither its text nor its contents page could be read. The change adds no locator and does not rely on it.
