# Review of SurfacesInFourManifolds (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 108 changed lines since `992c940`. I checked each repointed citation against its target. LinkDiagrams §§3.1–3.4 are the former KhovanovHomology §§7.1–7.4 word for word apart from section numbers, and KhovanovHomology 7.5–7.6 were read as they stand at this head. I also checked the two conventions now attributed to LinkDiagrams, the ownership sentences against the scope sections of LinkDiagrams, KhovanovHomology and KnottedSurfaceMovies at this head, the record (no layer, item or heading removed), the supply direction and the elaboration. Every changed statement is true and no stated result moves, so this folder is accepted. There are four small corrections and one format note, none blocking: one sentence of the change still credits KhovanovHomology Layer 7 with link cobordisms; the description does not state an order against the other open revision of this README; and two remarks concern untouched text, for a separate pull request. For a human: Hirsch 1976, which carries most of the roadmap's locators, is unread, but the change does not rely on it.

## C01 — The closing sentence of Downstream consumers still says 6.2 compares KhovanovHomology Layer 7's link cobordisms with the neat surfaces here, but Layer 7 no longer has any

A reader looking for the carrier 6.2 compares with is sent to KhovanovHomology, which no longer has it. The rewritten sentence (lines 1262–1264) reads "LinkDiagrams Layer 3, KhovanovHomology Layer 7 and GeometricTopology 6.1 and 6.5 are suppliers, not consumers: 6.2 proves the comparisons of their link cobordisms and slice surfaces". At this head KhovanovHomology Layer 7 starts at §7.5, and its §7.5 works on "the decorated category of LinkDiagrams §3.1". The *Needs:* line of 6.2 (line 1045) cites LinkDiagrams §3.1 and GeometricTopology 6.1 and 6.5, and nothing from KhovanovHomology. This roadmap uses KhovanovHomology only in 7.3 (its §§7.5–7.6).

Possible wording: "LinkDiagrams Layer 3 and GeometricTopology 6.1 and 6.5 are suppliers, not consumers: 6.2 proves the comparisons of their link cobordisms and slice surfaces with the neat surfaces here. KhovanovHomology 7.5–7.6 are suppliers of 7.3."

## C02 — The description does not say that pull request #7143 rewrites the same two sentences of this README in another way, or which of the two merges first

#7143, which derives KhovanovHomology's movie theorem from KnottedSurfaceMovies, rewrites two passages of this README that this pull request also rewrites. The first is the overview's ownership sentence (lines 57–59 here). The second is the Scope and ownership item on link cobordisms and movies (lines 1291–1294 here). At #7143's head these give KhovanovHomology the carrier and only the statement of the presentation theorem, and give KnottedSurfaceMovies Layer 4 the theorem with its moves. This head gives the carrier to LinkDiagrams. The two heads conflict in this README, and also in KhovanovHomology and KnottedSurfaceMovies. Whoever merges second must merge the sentences by hand. The description names neither the other pull request nor an order.

A sentence for the description: "This conflicts with #7143 in SurfacesInFourManifolds, KhovanovHomology and KnottedSurfaceMovies. <One> merges first and the other is rebased on it. The merged ownership text gives the carrier, collars and movies to LinkDiagrams Layer 3, the presentation theorem in `ℝ³ × [0, 1]` to KhovanovHomology 7.5, and the theorem with its moves in thickened surfaces to KnottedSurfaceMovies Layer 4."

## C03 — Untouched text: README, the *Needs:* lines of 3.2 and 3.3 (lines 646 and 712) need each other, with a longer cycle through 2.4 and 4.1 (lines 532–535, 779)

3.2 needs 3.3, and 3.3 needs §§3.1–3.2. In addition, 2.4 needs 3.1–3.2 "for the surface case", 3.2 needs 4.1, and 4.1 needs 2.4. The repository's section check prints the cycle 3.2 → 3.3 → 3.2. Against `main` it reports nothing new. This text is on `main` and the change does not touch it.

3.3 uses only the closed normal Euler number of 3.1. One repair: write "§3.1" for "§§3.1–3.2" on 3.3's line. Then move 2.4's surface bullet into a new section at the end of Layer 3, with needs 2.4 and 3.1–3.2, and drop "Layers 3.1–3.2 for the surface case" from 2.4's line.

## C04 — Untouched text: README, three lists of GeometricTopology sections carry no section sign, on lines whose other citations this change rewrote

The three lists are:

- "GeometricTopology 6.1, 6.5" on 6.2's *Needs:* line (line 1045);
- "GeometricTopology 1.2, 1.3, 6.1, 6.5" in the Layer 6 Dependencies (line 1149);
- "GeometricTopology 1.3.1 and 6.5" in the Layer 7 Dependencies (line 1241).

The repository's reader parses 6.2's line correctly today: it gives GeometricTopology 6.1 and 6.5. Still, a bare id after the first one is read as possibly this roadmap's own. A section 6.5 added here later would silently take GeometricTopology 6.5 away from 6.2, and this roadmap already has its own 1.3 and 6.1. The change did not write these lists. Writing "GeometricTopology §§6.1, 6.5", "GeometricTopology §§1.2, 1.3, 6.1, 6.5" and "GeometricTopology §§1.3.1 and 6.5" would fix them.

## N01 — On the rewritten lines 1231 and 1241, "KhovanovHomology 7.5–7.6" lacks the "§§" that the LinkDiagrams citations beside it carry. "KhovanovHomology §§7.5–7.6" would match. The reader parses it correctly as it stands.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Convention 5, agreement with LinkDiagrams' slice convention (128–129) | `Y × [a, b]` oriented `(∂_t, frame)`, `n = 3` | outward `+∂_t` gives `+Y` at top, `−∂_t` gives `−Y` at bottom; `(−1)³` against `Y` first; LinkDiagrams: `(time, link)`, `dt(u) > 0` | agree | none |
| Convention 10, `∂Σ = −L₀ ⊔ L₁` as LinkDiagrams' (151) | cylinder `K × [0, 1]` of an oriented knot | here `−K ⊔ K`, a cobordism `K → K`; LinkDiagrams Conventions 2 and §3.1 the same; GeometricTopology 6.5 gives `−(K × [0, 1])` | agree | none |
| 1.3, slab case through LinkDiagrams §3.2 (351–354) | LinkDiagrams §3.2 at head | collar straightening for neat surfaces; constant cylindrical ends of product-collared surfaces, `ℝ³ × [0, 1]` into `ℝ³ × ℝ` | stated there | none |
| 6.2, carrier and equivalence (1009–1017) | LinkDiagrams §§3.1–3.4 against KhovanovHomology §§7.1–7.4 at `992c940` | word diff: only `7.x → 3.x`, `8.x → 2.x`, and the based point of Layer 5 now §1.4's marks | same objects | none |
| 6.2, composition by gluing and stacking | `S³ × [0, 2] → S³ × [0, 1]`, `t ↦ t/2` | derivative `1/2 > 0` keeps orientation; `−L₀ ⊔ L₁` and `−L₁ ⊔ L₂` glue to `−L₀ ⊔ L₂` | consistent | none |
| 6.2, knot cobordism comparison (1021–1023) | annulus; genus `g`, two boundary circles | `TauCeti.KnotCobordism.genus = ⌊dim H₁(S; ℚ)/2⌋`: `⌊1/2⌋ = 0`, `⌊(2g+1)/2⌋ = g`; LinkDiagrams §3.1 states the collar extension | true | none |
| 6.2, Check *Identity* (1038–1040) | `L × [0, 1]` | bounded by `−L ⊔ L`; LinkDiagrams §3.1 Check: the identity, and `L₀ ⊔ L₁` would fail for a knot | true | none |
| 7.3, movie Euler count equals Morse count (1227–1228) | sphere, pair of pants, torus | movie: `1−0+1 = 2`, `0−1+0 = −1`, `1−2+1 = 0`; 7.1 with `χ(link) = 0`: `c₀ − c₁ + c₂`, same; `χ`: 2, −1, 0 | agree | none |
| 7.3, avoiding the infinity cylinder (1224–1226) | arc `{∞} × [0, 1]` against a surface in a four-manifold | `1 + 2 = 3 < 4`, generic intersection empty; `L₀`, `L₁` avoid `∞` by hypothesis | consistent | none |
| 7.3, affine chart of LinkDiagrams §3.3 | `y = 0` and general `y` | `‖2y‖² + (‖y‖² − 1)² = (1 + ‖y‖²)²`; south pole: derivative `½·id`; `(−e₃, e₀, e₁, e₂)` positive, so the chart preserves orientation | agree | none |
| 7.3, presentation by KhovanovHomology 7.5 | 7.5 at head | presentation and completeness for LinkDiagrams §3.1's category; needs LinkDiagrams §§2.4–2.6, 3.1–3.4 | covers the use, as on `main` | none |
| Overview ownership sentence (56–60) | scope of LinkDiagrams, KhovanovHomology 7.5, scope of KnottedSurfaceMovies at head | carrier and composition: LinkDiagrams Layer 3; theorem with Jacobsson's numbered moves: 7.5; KnottedSurfaceMovies consumes KhovanovHomology §§7.5–7.6 | true at head | none (C02 for the rebase) |
| Scope item (1291–1294) | the same three | LinkDiagrams Layer 3: carrier, equivalence, composition, collars, ends, movies; KhovanovHomology 7.5–7.8: theorem, count, Khovanov maps | true | none |
| Downstream closing sentence (1262–1264) | KhovanovHomology Layer 7 at head | holds §§7.5–7.9, no link-cobordism carrier; 6.2 cites only LinkDiagrams §3.1 and GeometricTopology 6.1, 6.5 | out of date | C01 |
| `Suggested.lean` docstring, §7.2 not statable (line 53) | LinkDiagrams `Suggested.lean` | declares only `isPlanar_iff_of_reidemeisterEquiv`; no link-cobordism carrier at the pins | docstring right | none |
| Section order of 2.4, 3.2, 3.3, 4.1 | the four needs lines | 3.2 → 3.3 (646), 3.3 → 3.2 (712); section check: 1 cycle, 0 new against `main` | cycle, on `main` | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | LinkDiagrams §3.1 | yes, at this head | yes: carrier, boundary-fixed equivalence, composition, knot-cobordism comparison | former KhovanovHomology 7.1, word for word |
| 6.2 | GeometricTopology §§6.1, 6.5 | yes, on `main` | yes: concordance group; link cobordisms and slice genus | unchanged |
| 6.2 | Tau Ceti `KnotCobordism`, `.genus`, `SmoothSliceSurface`, `IsSmoothlySlice`, `sliceGenus` | yes, at the pin | yes | unchanged |
| 7.3 | LinkDiagrams §3.3 | yes | yes: point at infinity, chart, avoidance of its cylinder | |
| 7.3 | LinkDiagrams §3.4 | yes | yes: local events, movies, realization as cobordisms | |
| 7.3 | KhovanovHomology 7.5 | yes, at this head | yes: presentation and completeness by movies | on LinkDiagrams §3.1's category |
| 7.3 | KhovanovHomology 7.6 | yes, at this head | yes: `#births − #saddles + #deaths = χ(Σ)` | |
| 7.3 | GeometricTopology 6.5 | yes, on `main` | yes | unchanged |
| 7.3 | TangentialBordism 2.1 | yes, on `main` | yes: relative transversality | unchanged |
| 1.3 (closing paragraph) | LinkDiagrams §3.2 | yes | yes: collar straightening, cylindrical ends | applied in the slab; not a need of 1.3 |
| Conventions 5 and 10 | LinkDiagrams Conventions 2 | yes | yes: `(time, link)` slices, `∂Σ = −L₀ ⊔ L₁` | |
| Scope and contracts | LinkDiagrams Layer 3; KhovanovHomology 7.5, 7.6 | yes | yes | |
| Downstream consumers | KhovanovHomology Layer 7 | yes | no link cobordisms there | C01 |

- Previous review: it reviewed this folder in #7143 at a97f99c and was accepted with no finding, so there was nothing to repair. Its cycle remark still stands, as C03. Its other three remarks concern text that #7143 adds and do not apply to this head.
- Source locators checked against the text: 0. No changed passage cites a source. Of the seeded sample only 6.2 and 7.3 lie in changed text, and neither carries a locator; the README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.KnotCobordism` and `TauCeti.KnotCobordism.genus` (`TauCeti/KnotTheory/Cobordism/Basic.lean`), `TauCeti.IsSmoothlySlice` (`TauCeti/KnotTheory/Slice/Basic.lean`).
- Cross-roadmap citations resolved: 13 rows above, at this head and on `main`. The repository's reader parses the rewritten *Needs:* lines of 6.2 and 7.3 into exactly the cited sections.
- Record: no layer, heading or item removed or renumbered, and one heading added (the LinkDiagrams contract). The README has no section tags. In `Suggested.lean` one docstring line changed and no declaration.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 155 edges, 0 problem(s)`, with no UPWARD or CYCLE line. LinkDiagrams, the new supplier, is added by this same pull request and needs only GeometricTopology, DifferentialGeometry and ConformalMapping; it names this roadmap only among its consumers. Section check: one cycle (C03), none new against `main`.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else. There is no `set_option` and no `lemma`.
- Changes outside the folders this pull request owns: none. No author of a cited source (Hirsch, Gompf, Stipsicz, Rolfsen, Massey) matches the pull request's author.

Overlap check: read FourDimensionalTorusSurgery and SkeinLasagnaModules (open), KnottedSurfaceMovies (on `main` and at #7143's head), GeometricTopology and CerfTheory (on `main`). Nothing is shared with this roadmap's own objects. The link-cobordism carrier is LinkDiagrams' (Layer 3), and GeometricTopology 6.5's link cobordisms are compared in 6.2, not owned here. Two other open pull requests change this folder. #6433 merges cleanly with this head. #7143 conflicts with it in this README (C02).

Source independence: changed passages only. I read 11 changed passages and none cites a source, so 0 passages were compared with sources. The largest share is hirsch1976, 9 of the 12 locators outside the references; it is unread and untouched by the change. Contents were not compared, since no layer is added, removed or reordered.

Research link: the README's targets are prerequisites of the SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies roadmaps (README, Downstream consumers). Through KhovanovHomology 7.5–7.6, section 7.3 ties neat surfaces to the movie presentation behind the functoriality of Khovanov homology (Jacobsson 2004, as KhovanovHomology cites it). This rests on the READMEs.

Scope: mainstream mathematics — Hirsch, Differential Topology (Springer, GTM, 1976) and Gompf–Stipsicz, 4-Manifolds and Kirby Calculus (AMS, GSM 20, 1999), verified by their Crossref records; Massey, Pacific J. Math. 31 (1969), verified on its first page. The change adds no section, target or source.

## Not verifiable

- Nothing in the change.
- In untouched text: Hirsch 1976 (recorded as uncertified), Rolfsen, Chapter 5, §D, and Gompf–Stipsicz, Proposition 1.2.3 (both waived) were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976 carries 9 of the README's 12 locators outside the references, and neither its text nor its contents page could be read. The change adds no locator and does not rely on it.
