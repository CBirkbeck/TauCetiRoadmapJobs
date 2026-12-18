# Review of KnottedSurfaceMovies (pull request #7143 at a97f99c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 128 changed lines since `84200f8`. Accepted, with no finding: I checked the two-parameter movie analysis, the fifteen schemata and their dictionaries that move into §§4.1–4.2, and the comparison with KhovanovHomology §7.4 in §4.5, against Jacobsson §3.2 and Bar-Natan §8.3 (Jacobsson's move 7 is Bar-Natan's MM10, the quadruple-point move) and against KhovanovHomology at this head; the sections of the two roadmaps form no cycle. Four small corrections and one format note, none blocking: the "if" half of completeness for the schemata has lost its route in the move, the transported planar-isotopy relation should say whose diffeomorphisms it uses, the description is out of date, and an untouched *Needs:* line omits a section; left to the human reviewers is that the two roadmaps now supply each other at the level of roadmaps.

## C01 — The "if" half of completeness for the fifteen schemata no longer has a route anywhere

On `main`, KhovanovHomology §7.5 constructed the isotopies of traces that witness each movie relation, and §4.1 took its relations from there. At this head, KhovanovHomology §7.5 only states the theorem. The route of §4.2 (lines 465–495) proves only the "only if" half: it presents each Morse relation through generic projections. Nothing now plans the isotopy between the realizations of the two sides of a schema, which is needed for the "if" half of §4.2 (completeness). The other relations are covered by §1.2 (homotopic paths have equivalent traces) and by the "if" half of §2.4. The sentence "identify the normal forms of codimension two with the fifteen local schemata" implies this only if it is read as a bijection.

The smallest repair is one sentence in the route of §4.2. For example: "For the 'if' half, construct for each schema of §4.1 and each variant an isotopy between the realizations of its two sides, fixed near the boundary of the ball over the unit disc (the unfolding of the corresponding codimension-two normal form gives one), transport it by the chart and extend it by the product over the exterior; for the other relations this is §§1.2 and 2.4."

## C02 — In §4.5 the transported planar-isotopy relation should say that the inducing paths are diffeomorphisms of the disc

In the first bullet of §4.5 (lines 597–598), "with the homotopy relation on inducing paths reduced as in the Check below" does not say which diffeomorphisms induce the paths. KhovanovHomology §7.4 builds its movies from planar isotopies of the whole plane: its §8.2 transports diagrams under plane ambient isotopies, and `TauCeti.Diffeotopy` has no support condition.

In the plane, take the two side-by-side circles of the Check. Rotating the whole plane by 2π about their midpoint is a path from the identity to the identity, and it induces the loop in which the circles revolve about each other. So "equal endpoint diffeomorphisms", read in the plane, identifies that loop with the constant path. On the disc, every path that induces the loop ends in the component of `τ = σ² ≠ 1` in `B₂`, by the Check, so the transported relation does not identify them. KhovanovHomology §7.5 repeats the reduced relation without saying whose diffeomorphisms it means.

Would "(the inducing paths being paths of diffeomorphisms of the disc fixing its collar)" after "reduced as in the Check below" settle it?

## C03 — The description says the references of both roadmaps are updated, and it omits the dropped KhovanovHomology §7.6

The description says: "The Summary, scope, supplier contracts and references of both roadmaps are updated". The diff changes no line of this roadmap's `## References`; only KhovanovHomology's references change. The description also does not say that §4.2 no longer cites KhovanovHomology §7.6 for the movie Euler count, which now comes from §2.3.

Suggested text: "The Summary, scope and supplier contracts of both roadmaps, and the references of KhovanovHomology, are updated; KnottedSurfaceMovies §4.2 now takes the movie Euler count from its own §2.3 instead of KhovanovHomology §7.6."

## C04 — Untouched text: the *Needs:* line of §3.1 omits KhovanovHomology §8.6

§3.1 (line 378) defines Reidemeister events "in the normal forms of KhovanovHomology §8.6", but its *Needs:* line (line 380) lists only KhovanovHomology §§1.6 and 8.1–8.2. Before this change, §4.1 reached §8.6 through KhovanovHomology §7.4 and §7.1. Now §4.1 needs only §§2.1–2.2 and 3.1, so neither §3.1 nor the schemata built from its events depend on §8.6.

Adding KhovanovHomology §8.6 to the *Needs:* line of §3.1 creates no cycle: §8.6 needs only KhovanovHomology §§8.1–8.5 and GeometricTopology Layer 4.

## N01 — Two phrases in §4.1 carry KhovanovHomology's wording and name nothing defined here

"Elementary movie generators" (line 437) and "Export the numbered classification into fifteen types and all variant transports" (line 448) are not defined in this README. Would "the letters of diagram movies on the unit disc" and "Assign to each relation its type 1–15 and its variant" do?

## Previous findings

The previous report, of the pull request that added this roadmap, had no finding, no small correction and no format note. There is nothing to check for repair.

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result |
|---|---|---|---|
| 4.1, schema of move 7 (changed) | four sheets in general position (Jacobsson §5); Bar-Natan MM10 | Jacobsson 7 ↔ MM10, quadruple point / `C(4,2) = 6` crossings, `2·C(4,3) = 8` R3 moves; Bar-Natan §8.3: 6-crossing tangle, 8 R3 moves | agrees |
| 4.1, variants (changed) | Jacobsson §3.2, Remark | time reversal, mirror and crossing, strand positions of 6 and 15, reductions of 7, unoriented / Jacobsson: same list, no orientations needed | agrees |
| 4.1, "fifteen" | Graham Theorem 1.7 numbering | 15 / moves 1–7, 23a, 23b, 25–30: `7 + 2 + 6 = 15` | agrees |
| 4.1, enlarging a disc (changed) | R2 event in `D₁ ⊂ D₂`; annulus with two radial strands; annulus with a crossing-free circle | allowed / same event; excluded by "no new components" / the larger disc would hold a further component | sound |
| 4.2, Euler count (changed) | torus movie on `D²`, `E = ∅`; one saddle on two arcs, `\|E\| = 4`; arc–circle saddle on the annulus, `\|E\| = 2` | `1−2+1 = 0` / `χ = 0`; `−1` / `1 − 2`; `−1` / `(1+0−1) − 1` | agrees |
| 4.2, codimension-two strata (changed) | quadruple point; saddle band passing a crossing; R2 | coincident R3 strata / codim 2; Morse event with an R-stratum / case (b); R2 is a critical point of `t` on double curves (listed twice, harmless) | sound |
| 4.2, "if" half of completeness | schema of move 7 | merge base: witnessing isotopies in KhovanovHomology §7.5 / head: planned in neither roadmap | C01 |
| 4.5, objects (changed) | unknot with parametrizations `p ≠ p′` | two objects of KhovanovHomology §7.1 / one of `Cob(F × I, ∅)`; Hom sets equal (collars fixed pointwise): an equivalence | sound |
| 4.5, transported relation (changed) | two round circles, revolving loop | disc: every inducing path ends at `τ = σ² ≠ 1` in `B₂` / plane: rotation by 2π ends at `id` | C02 |
| 4.5 Check (now cited by KhovanovHomology §7.5) | `Diff(D² rel collar)` | contractible (Smale) / homotopy rel endpoints ⇔ equal endpoint diffeomorphisms | agrees |
| Contract: no listed KhovanovHomology section needs §7.5 | §7.4 → §§4.3, 7.1, 8.1–8.3; §7.1 → §§8.1, 8.6; §7.3 → §§7.1–7.2, 8.5 | none / section check of both roadmaps: 0 cycles | agrees |
| `morseEulerCount` (unchanged) | `[birth, death]`; `[saddle]` | `2 = χ(S²)`; `−1` | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | KhovanovHomology §8.4 | yes | yes: finite-jet and multijet floor, Sard, Baire, collar jets, for compact families of link or surface embeddings | names this §4.2 as its user; movie strata built here |
| 4.2 | KhovanovHomology §8.5 | yes | yes: ambient extension of compact families fixed on open germs | |
| 4.2 | KhovanovHomology §8.6 | yes | yes: local normal forms of planar isotopy and of the three moves | newly listed |
| 4.2 | GeometricTopology §§1.7, 3.1, 3.3 | yes | yes: compact surfaces, topology of `Diff(M)`, isotopy extension | unchanged |
| 4.3 | KhovanovHomology §§8.4–8.5 | yes | yes | §7.5 dropped |
| 4.5 | KhovanovHomology §7.1 | yes | yes: labelled, parametrized links; collared cobordisms; boundary-fixed equivalence | |
| 4.5 | KhovanovHomology §7.3 | yes | yes: the surface category in `ℝ³ × [0, 1]` through the affine chart | |
| 4.5 | KhovanovHomology §7.4 | yes | yes: local events in changing discs, movies, realization | planar isotopies of the whole plane (C02) |

- Downstream use: KhovanovHomology §7.5 (presentation and completeness for movies of plane diagrams), 5 clauses: link-cobordism category → KhovanovHomology §§7.1, 7.3; movies and realization → KhovanovHomology §7.4; comparison with disc movies → §4.5; relations → §4.1 transported by §4.5 (planar-isotopy clause: C02); theorem → §4.2 (its "if" half: C01).
- Source locators checked against the text: 5. Jacobsson §3.2 (moves, Figures 4–6 and the Remark on variants), §5 (move 7 is the quadruple-point move, printed pp. 1239–1240) and §4.2 (Theorem 2 and the Carter–Saito reformulation); Bar-Natan §8.3 (MM1–MM15; MM10 has 8 R3 moves on a 6-crossing tangle, printed p. 1475); Graham §1 and Theorem 1.7.
- Library declaration opened at the pin: `TauCeti.Diffeotopy` (`TauCeti/Geometry/Diffeomorphism/Diffeotopy/Basic.lean`), a level-preserving diffeomorphism of `I × M` with no support condition.
- Cross-roadmap citations resolved at this head: 17. KhovanovHomology §§1.5, 1.6, 7.1, 7.3, 7.4, 7.5, 8.1, 8.2, 8.4, 8.5 and 8.6; GeometricTopology §§1.7, 3.1 and 3.3; the SurfacesInFourManifolds ownership line; GlNLinkHomologyFunctoriality §5.1; AnnularKhovanovHomology's citations of §§3.1, 3.2 and 4.2.
- Dependency check: `depcheck: 41 roadmaps, 140 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The repository's section check of KhovanovHomology and KnottedSurfaceMovies finds 0 cycles, and 0 new findings against `84200f8` across the three changed READMEs. One cycle inside SurfacesInFourManifolds (§3.2 ↔ §3.3) predates this change.
- Record: no heading, layer or item removed or renumbered; the four layers keep their ids and subjects; nothing outside the three folders the pull request owns changed.
- Automatic checks: all passed. Elaborating `TauCetiRoadmap/KnottedSurfaceMovies/Suggested.lean` gives no error and no warning (unchanged; three definitions with real bodies, no theorem to probe). The signatures of `MorseEvent`, `MorseEvent.index` and `morseEulerCount` agree with §2.2.
- Title and description read against this head, sentence by sentence. All hold except the sentence of C03. The section check finds no cycle among the two roadmaps named.

Overlap check: read GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, SurfacesInFourManifolds (on main and at its open head), KhovanovHomology, SkeinLasagnaModules and CerfTheory. The movie theorem, the schemata and the MM1–MM15 dictionary are owned here (§§4.1–4.2). GlNLinkHomologyFunctoriality §5.1 cites KhovanovHomology §7.5 for that dictionary, and that section now points to §4.1, so the citation still resolves. Plane diagrams, their movies and the general-position floor stay with KhovanovHomology. No other open pull request changes this roadmap or drops an id it cites. Nothing is shared.

Source independence: changed passages only. I compared 5 passages (the relation list and the dictionary sentence of 4.1, the new route of 4.2, the new text of 4.5, the Summary paragraph) with 2 sources (Jacobsson §§3.2, 4.2; Bar-Natan §8.3). The longest shared run is 4 words ("moves 6 and 15"). The largest share of locators is Bar-Natan 2005, 4 of 17 in the body. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 4 is the movie theorem (Carter–Saito 1993; Roseman 1998). Jacobsson (2004) and Bar-Natan (2005) prove the functoriality of Khovanov homology on it, Ehrig–Tubbenhauer–Wedrich (2018) that of colored link homologies, and Queffelec–Wedrich (2021) that in thickened surfaces; Layer 2 follows Hughes–Kim–Miller (2020). This rests on the README's references and on Jacobsson and Bar-Natan, which I read.

Scope: mainstream mathematics — the change moves into §§4.1–4.2 and 4.5 the Carter–Saito movie moves and theorem (J. Knot Theory Ramifications 2, 1993), in the numberings of Jacobsson (Algebr. Geom. Topol. 4, 2004) and Bar-Natan (Geom. Topol. 9, 2005); the last two venues were verified from their running heads; no source author matches the pull request's author.

## Not verifiable

- Smale 1959, Theorem B (the Check of §4.5, which KhovanovHomology §7.5 now cites): the DOI's landing page refused access, and the arXiv search was rate-limited.
- Carter–Saito 1993 (the theorem behind §4.2): not read; checked only as Graham restates it in Theorem 1.7.
- Carter–Rieger–Saito 1997 (the word-presentation dictionary of §4.1): not read; the change adds no locator into it.
- Roseman 1998 (untouched §§4.2–4.3): not read, as in the previous reviews.

## Source issues

- none

## For the human reviewers

- KhovanovHomology and KnottedSurfaceMovies now supply each other: KhovanovHomology §7.5 needs §4.5 here, and this roadmap needs KhovanovHomology §§1.5–8.6. The sections are acyclic (repository section check: 0 cycles), and main already has 34 roadmap pairs that cite each other this way.
- Licence and access: the texts of Smale 1959 (AMS, landing page refused) and Roseman 1998 (Banach Center Publ. 42) were not read, so their locators in §§4.2–4.3 and in the Check of §4.5 were not checked against the text.
