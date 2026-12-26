# Review of SurfacesInFourManifolds (pull request #7229 at 5df2edb)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review (of `347687e`), which had no finding, so this round reads the pull request's title and description against this head and reads the README's citations again against LinkDiagrams and KhovanovHomology as the twenty later commits leave them. Every sentence of the description that bears on this folder is true at this head, and every repointed citation still finds a section that states what is used: the folder is accepted, with no finding. Two small corrections and one format note are carried over, none blocking; the corrections concern untouched text and are for a separate pull request. For a human: Hirsch 1976, which carries most of the roadmap's locators, is unread; the change does not rely on it.

## C01 — Untouched text: README, the *Needs:* lines of 3.2 and 3.3 (lines 646 and 712) need each other, with a longer cycle through 2.4 and 4.1 (lines 532–535, 779)

3.2 needs "Layer 3.3 (intersections and linking numbers)" and 3.3 needs "§§3.1–3.2"; in addition 2.4 needs "Layers 3.1–3.2 for the surface case", 3.2 needs 4.1, and 4.1 needs 2.4. These sections cannot be put in an order of work. The text is on `main` and the change does not touch it; the repository's section check reports nothing new against `main`.

3.3 uses only the closed normal Euler number of 3.1. One repair: write "§3.1" for "§§3.1–3.2" on 3.3's line; then move 2.4's surface bullet into a new section at the end of Layer 3, with needs 2.4 and 3.1–3.2, and drop "Layers 3.1–3.2 for the surface case" from 2.4's line.

## C02 — Untouched text: README, three lists of GeometricTopology sections carry no section sign, on lines whose other citations this change rewrote

The lists are "GeometricTopology 6.1, 6.5" on 6.2's *Needs:* line (line 1045), "GeometricTopology 1.2, 1.3, 6.1, 6.5" in the Layer 6 Dependencies (line 1149) and "GeometricTopology 1.3.1 and 6.5" in the Layer 7 Dependencies (line 1241). A bare id after the first of a list is read by the repository's tools as possibly this roadmap's own, and this roadmap has its own 1.3 and 6.1: a section 6.5 added here later would silently take GeometricTopology 6.5 away from 6.2. The change did not write these lists. "GeometricTopology §§6.1, 6.5", "GeometricTopology §§1.2, 1.3, 6.1, 6.5" and "GeometricTopology §§1.3.1 and 6.5" would fix them.

## N01 — On the rewritten lines 1231 and 1241, "KhovanovHomology 7.5–7.6" lacks the "§§" that the LinkDiagrams citations beside it carry; "KhovanovHomology §§7.5–7.6" would match.

## Previous findings

The previous review (of `347687e`) had no finding. Its other remarks, at this head:

- C01, C02, N01 — not repaired (the folder is unchanged); raised again above under the same numbers.
- Its first bullet for the human reviewers (KhovanovHomology stating §§7.1–7.4 in full without naming LinkDiagrams) no longer applies: at this head each of KhovanovHomology §§7.1–7.4 ends "Owned by LinkDiagrams §3.x" with that section as its only need, and §7.5 is stated for "the decorated category of LinkDiagrams §3.1".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.2, "a link cobordism … in the sense of LinkDiagrams §3.1" (1013–1017) | LinkDiagrams §3.1 at this head; cylinder `K × [0, 1]` | here `∂ = −K ⊔ K`; §3.1: "`∂Σ = −L₀ ⊔ L₁`", its Check rejects `L₀ ⊔ L₁` for the cylinder | agree | none |
| 6.2, knot-cobordism comparison (1021–1023) | LinkDiagrams §3.1, second paragraph | connected link cobordism between one-component links extends along collars to `TauCeti.KnotCobordism`; converse by restriction | covers the use | none |
| 7.3, affine chart of LinkDiagrams §3.3 (1223–1227) | inverse chart at `r = ‖y‖`; `r = 0`, `r = 1` | `4r² + (r² − 1)² = (1 + r²)²`; `r = 0 ↦ (0, −1)` south pole, `r = 1 ↦ w = 0` equator | lands on `S³` | none |
| 7.3, "which KhovanovHomology 7.5 presents by a movie" | KhovanovHomology §7.5 at this head | "presentation and completeness for the decorated category of LinkDiagrams §3.1"; needs LinkDiagrams §§2.4–2.6, 3.1–3.4 | covers the use; one carrier | none |
| 7.3, movie Euler count equals Morse count (1227–1228) | sphere, pair of pants, torus | KhovanovHomology §7.6 Checks: `1−0+1 = 2`, `0−1+0 = −1`, `1−2+1 = 0`; `χ`: 2, −1, 0 | agree | none |
| Description: "KhovanovHomology keeps every moved unit as a cross-reference unit … §§7.1–7.4" | headings of KhovanovHomology Layer 7 at head | 7.1–7.4 present, each "Owned by LinkDiagrams §3.x", *Needs:* that section only; 7.1 lacks the plain-surface comparison, as the description says | true | none |
| Description: citations repointed in "SurfacesInFourManifolds (README and `Suggested.lean`)" | diff against the merge base | README 106 lines, `Suggested.lean` 1 docstring line (line 53: "LinkDiagrams §3.1's link cobordisms"); 1 heading added, 0 declarations changed | true | none |
| Description: DifferentialGeometry "lists SurfacesInFourManifolds as a consumer of orientations, flows, boundary orientation and faces" | DifferentialGeometry consumers list; this README's citations | list: "2, 3, 5.1's boundary orientation and 5.5b's faces"; this README cites Layer 3 (322, 374), 5.1 (1097), 5.5b (1139) | true | none |
| Description: #7143 conflicts in this README; "this pull request merges first; #7143 (a draft)" | trial merge of this head with #7143's head `551a20b` | conflicts: KhovanovHomology README and `Suggested.lean`, KnottedSurfaceMovies README, this README; #7143 is a draft | true for this folder | none |
| Needs of 2.4, 3.2, 3.3, 4.1 | the four lines | 3.2 → 3.3 (646), 3.3 → 3.2 (712), 2.4 → 3.2 (535), 4.1 → 2.4 (779) | cycle, on `main` | C01 |

The rows of the previous review for the other statements stand as in that review, of `347687e`: the folder is unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | LinkDiagrams §3.1 | yes, at this head | yes: carrier, boundary-fixed equivalence, composition, knot-cobordism comparison | sole owner at this head |
| 6.2 | GeometricTopology §§6.1, 6.5 | yes, on `main` | yes | unchanged |
| 7.3 | LinkDiagrams §§3.3–3.4 | yes | yes: point at infinity, chart, cylinder avoidance; local events, movies, realization | |
| 7.3 | KhovanovHomology 7.5–7.6 | yes, at this head | yes: movie presentation; `#births − #saddles + #deaths = χ(Σ)` | 7.5 stated on LinkDiagrams §3.1 |
| 7.3 | GeometricTopology 6.5; TangentialBordism 2.1 | yes, on `main` | yes | unchanged |
| 1.3 (closing paragraph) | LinkDiagrams §3.2 | yes | yes: collar straightening, cylindrical ends | not a need of 1.3 |

- Source locators checked against the text: 0. The folder is unchanged; no changed passage cites a source and the README flags no locator as unverified.
- Library declarations opened at the pin: none new; those of the previous review stand.
- Cross-roadmap citations resolved: the rows above, at this head and on `main`.
- Record: no layer, heading or item removed or renumbered against the merge base `992c940`; one heading added (the LinkDiagrams contract); no Lean declaration changed.
- Fingerprints: 43 units of this folder recorded editorial and read so; the change repoints citations and alters no hypothesis or conclusion (statements compared in the previous review; folder unchanged since).
- Dependency check: `depcheck: 139 roadmaps, 688 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; no `set_option`, no `lemma`.
- Changes outside the folders this pull request owns: none. Filed text: none found.

Overlap check: read KnottedSurfaceMovies (on `main` and at #7143's head), FourDimensionalTorusSurgery and SkeinLasagnaModules (open), GeometricTopology and CerfTheory (on `main`); nothing shared. The link-cobordism carrier is LinkDiagrams Layer 3's and is cited here, not owned. #6433 and #6810 merge cleanly with this head; #7143 conflicts in this README, and the description states the order.

Source independence: changed passages only. No passage changed since `347687e`, so 0 passages compared with sources; largest share hirsch1976, 9 of the 12 locators outside the references, unread; contents not compared, since no layer is added, removed or reordered.

Research link: the README's targets are prerequisites of the SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies roadmaps (README, Downstream consumers). Through KhovanovHomology 7.5–7.6, section 7.3 ties neat surfaces to the movie presentation behind the functoriality of Khovanov homology (Jacobsson 2004, as KhovanovHomology cites it). This rests on the READMEs.

Scope: mainstream mathematics — Hirsch, Differential Topology (Springer, GTM, 1976) and Gompf–Stipsicz, 4-Manifolds and Kirby Calculus (AMS, GSM 20, 1999), verified by their Crossref records; Massey, Pacific J. Math. 31 (1969), verified on its first page. The change adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- Nothing in the change.
- In untouched text: Hirsch 1976 (recorded as uncertified), Rolfsen, Chapter 5, §D, and Gompf–Stipsicz, Proposition 1.2.3 (both waived) were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976 carries 9 of the README's 12 locators outside the references, and neither its text nor its contents page could be read. The change adds no locator and does not rely on it.
