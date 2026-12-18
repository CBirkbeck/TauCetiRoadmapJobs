# Review of KnottedSurfaceMovies (pull request #7143 at a97f99c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 128 changed lines since `84200f8`. Accepted, with no finding: the head is the one the previous review read, and I checked again the schemata and dictionaries that move into §§4.1–4.2 and the comparison with KhovanovHomology §7.4 in §4.5, against Jacobsson §§3.2, 4.2 and 5 and Bar-Natan §8.3, and against KhovanovHomology §§7.1, 7.3–7.5 and 8.4–8.6 at this head; the sections of the two roadmaps form no cycle. Five small corrections and one format note, none blocking; the four small corrections and the note of the previous review stand unrepaired, and the new one is that the description states no order against #7229, which conflicts with this pull request in this README and moves every KhovanovHomology section cited here into a new roadmap. Left to the human reviewers: the order of the two pull requests, and that the two roadmaps now supply each other.

## C01 — The "if" half of completeness for the fifteen schemata has no route in either roadmap

On `main`, KhovanovHomology §7.5 asked for the boundary-relative isotopies of traces that witness the movie relations. At this head that section only states the theorem, and the route of §4.2 (lines 465–495) covers the "only if" half: it presents each Morse relation through generic projections. The "if" half of §4.2 needs, for each schema of §4.1 and each variant, an equivalence between the realizations of its two sides; §1.2 and the "if" half of §2.4 give it for the path, interchange and cancellation relations only. An implementer of §4.2 finds that step planned nowhere.

One sentence in the route of §4.2 would restore it, for example: "For the 'if' half, construct for each schema of §4.1 and each variant an isotopy between the realizations of its two sides, fixed near the boundary of the ball over the unit disc (the unfolding of the corresponding codimension-two normal form gives one), transport it by the chart and extend it by the product over the exterior; for the other relations this is §§1.2 and 2.4."

## C02 — In §4.5 the transported planar-isotopy relation should say that the inducing paths are diffeomorphisms of the disc

In the first bullet of §4.5 (lines 597–598), "with the homotopy relation on inducing paths reduced as in the Check below" does not say whose diffeomorphisms induce the paths once the relation sits on the movies of KhovanovHomology §7.4, which are built from planar isotopies of the plane. The two readings differ: for the two side-by-side circles of the Check, rotating the whole plane by 2π about their midpoint is a path from the identity to the identity that induces the revolving loop, so "equal endpoint diffeomorphisms" read in the plane identifies that loop with the constant path, while on the disc every inducing path ends in the component of `τ = σ² ≠ 1`. KhovanovHomology §7.5 repeats the reduced relation in the same words.

Would "(the inducing paths being paths of diffeomorphisms of the disc fixing its collar)" after "reduced as in the Check below" settle it?

## C03 — The description says the references of both roadmaps are updated, and omits the dropped KhovanovHomology §7.6

"The Summary, scope, supplier contracts and references of both roadmaps are updated": the change touches no line of this roadmap's `## References`. The description also does not say that §4.2 no longer cites KhovanovHomology §7.6 for the movie Euler count, which now comes from §2.3.

Suggested: "The Summary, scope and supplier contracts of both roadmaps, and the references of KhovanovHomology, are updated; KnottedSurfaceMovies §4.2 now takes the movie Euler count from its own §2.3 instead of KhovanovHomology §7.6."

## C04 — The description states no order against #7229, which conflicts with this pull request and takes the opposite direction for §7.5

The open pull request #7229 (extraction of the diagram theory of KhovanovHomology into a new LinkDiagrams roadmap, head `16a3d48`) changes this README and conflicts with this head in it, and in the KhovanovHomology and SurfacesInFourManifolds files (a trial merge of the two heads reports all four). It moves KhovanovHomology §§1.5–1.6, 7.1, 7.3–7.4, 8.1–8.2 and 8.4–8.6 to LinkDiagrams §§1.5–1.6, 3.1, 3.3–3.4, 2.1–2.2 and 2.4–2.6, so every KhovanovHomology section this README cites after this change has another address there. Its copy of this README still takes the schemata from KhovanovHomology: its §§4.1–4.3 and 4.5 each need "KhovanovHomology §7.5", while here KhovanovHomology §7.5 needs §4.5. Combined without reconciliation, §4.5 and KhovanovHomology §7.5 would need each other. The description names #5417 and #6433 and says the pull request "can merge at any point".

A sentence in the description would do, for example: "#7229 also changes KhovanovHomology, KnottedSurfaceMovies and SurfacesInFourManifolds and conflicts with this pull request in all three; whichever merges second is rebased onto the first: after #7229, the KhovanovHomology citations of §§3.1–3.2, 4.2–4.3 and 4.5 here become LinkDiagrams §§1.5–1.6, 2.1–2.2, 2.4–2.6, 3.1 and 3.3–3.4; after this one, #7229 drops its citations of KhovanovHomology §7.5 from KnottedSurfaceMovies §§4.1–4.3 and 4.5." Nothing in the README changes for it: the citations here resolve on `main`, and a roadmap on `main` does not cite one that is still a pull request.

## C05 — Untouched text: the *Needs:* line of §3.1 omits KhovanovHomology §8.6

§3.1 (line 378) defines Reidemeister events "in the normal forms of KhovanovHomology §8.6", and its *Needs:* line (line 380) lists KhovanovHomology §§1.6 and 8.1–8.2 only. Since §4.1 now needs §§2.1–2.2 and 3.1 alone, the schemata built from those events no longer reach §8.6 through any stated need. Adding KhovanovHomology §8.6 to the line creates no cycle: §8.6 needs KhovanovHomology §§8.1–8.5 and GeometricTopology Layer 4.

## N01 — Two phrases in §4.1 carry KhovanovHomology's wording and name nothing defined here

"Elementary movie generators" (line 437) and "Export the numbered classification into fifteen types and all variant transports" (line 448) are not defined in this README. Would "the letters of diagram movies on the unit disc" and "Assign to each relation its type 1–15 and its variant" do?

## Previous findings

The previous report, at this same head, had no finding. Its four small corrections and its format note are not repaired, the head being unchanged: they are C01, C02, C03, C05 and N01 above, each read again against the text.

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result |
|---|---|---|---|
| 4.1, schema of move 7 (changed) | four sheets in general position | Jacobsson 7 ↔ MM10 / `C(4,2) = 6` crossings, `2·C(4,3) = 8` triple-point passages; Jacobsson §5: move 7 is the quadruple-point move | agrees |
| 4.1, variants (changed) | Jacobsson §3.2, Remark | time reversal, mirror, positions for 6 and 15, reductions of 7, unoriented / Remark lists the same; orientations not needed | agrees |
| 4.1, enlarging a disc (changed) | annulus with two radial strands; annulus with a crossing-free circle | allowed / same event; excluded by "no new components" / larger disc would hold a further component | sound |
| 4.2, Euler count (changed) | sphere; one saddle, `\|E\| = 4`; torus; `ℝP²`; birth then merging saddle | `2`, `−1`, `0`, `1`, `0` / `χ − \|E\|/2` = `2`, `1 − 2`, `0`, `1`, `0` (trace); the five counts evaluated in Lean | agrees |
| 4.2, codimension-two strata (changed) | quadruple point; band passing a crossing; R2 | coincident R3 strata, codim 2; Morse event with an R-stratum; critical point of `t` on double curves | sound |
| 4.2, "if" half of completeness | any schema | merge base: witnessing isotopies asked in KhovanovHomology §7.5 / head: in neither README | C01 |
| 4.5, objects (changed) | unknot with parametrizations `p ≠ p′` | two objects of KhovanovHomology §7.1 / one of `Cob(F × I, ∅)`; same surfaces between them, so an equivalence | sound |
| 4.5, transported relation (changed) | two round circles, revolving loop | disc: inducing path ends at `τ = σ² ≠ 1` / plane: rotation by 2π ends at `id` | C02 |
| 4.5 Check (cited by KhovanovHomology §7.5) | pair of pants, outer boundary fixed, inner circles setwise | components `ℤ³` modulo the two inner twists, with the swap: `ℤ = ⟨σ⟩`, `σ² = τ` / README: `B₂ ≅ ℤ`, `τ = σ² ≠ 1` | agrees |
| Contract: no listed KhovanovHomology section needs §7.5 | §7.4 → §§4.3, 7.1, 8.1–8.3; §7.1 → §§8.1, 8.6; §7.3 → §§7.1–7.2, 8.5; §§8.4–8.6 → Layer 8 and libraries | none needs §7.5 / section check of both roadmaps: 0 cycles | agrees |
| `morseEulerCount` (unchanged) | `[birth, death]`; `[saddle]`; `[birth, saddle, saddle, death]` | `2`; `−1`; `0` by `decide` | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | KhovanovHomology §8.4 | yes | yes: finite-jet and multijet floor, Sard, Baire, collar jets, for compact families of link or surface embeddings | names this §4.2 as its user; strata built here |
| 4.2 | KhovanovHomology §8.5 | yes | yes: ambient extension of compact families fixed on open germs, family version | |
| 4.2 | KhovanovHomology §8.6 | yes | yes: normal forms of planar isotopy and of the three moves | newly listed |
| 4.2 | GeometricTopology §§1.7, 3.1, 3.3 | yes | yes | unchanged by the diff |
| 4.3 | KhovanovHomology §§8.4–8.5 | yes | yes | §7.5 dropped |
| 4.5 | KhovanovHomology §7.1 | yes | yes: labelled parametrized links, collared cobordisms, boundary-fixed equivalence | |
| 4.5 | KhovanovHomology §7.3 | yes | yes: surfaces in `ℝ³ × [0, 1]` through the affine chart | |
| 4.5 | KhovanovHomology §7.4 | yes | yes: local events in changing discs, movies, realization | planar isotopies of the plane (C02) |

- Downstream use: KhovanovHomology §7.5 (presentation and completeness for movies of plane diagrams), 5 clauses: link-cobordism category → KhovanovHomology §§7.1, 7.3; movies and realization → KhovanovHomology §7.4; comparison with disc movies → §4.5; relations → §4.1 transported by §4.5 (planar-isotopy clause: C02); theorem → §4.2 (its "if" half: C01).
- Source locators checked against the text: 5. Jacobsson04 §3.2 (lines 344–364: the moves, the Remark on variants, moves 6 and 15, move 7, no orientations), §4.2 (lines 929–940: Theorem 2 and the Carter–Saito reformulation), §5 (lines 1076–1109: move 7 is the quadruple-point move, printed pp. 1239–1240); BarNatan05 §8.3 (lines 1481–1490, 1614–1632: MM1–MM15 in Types I–III, MM10 in Type II, printed pp. 1475–1476).
- Cross-roadmap citations resolved at this head: KhovanovHomology §§1.5, 1.6, 7.1, 7.3, 7.4, 7.5, 8.1, 8.2, 8.4, 8.5, 8.6 (each heading present; §§7.1, 7.3–7.5, 8.4–8.6 read in full); the citations of this roadmap in KhovanovHomology (§§4.1–4.2, 4.5) and SurfacesInFourManifolds (Layer 4) resolve.
- Dependency check: `depcheck: 44 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line. The repository's section check of KhovanovHomology with KnottedSurfaceMovies: 0 CYCLE, 0 UNRESOLVED; against `84200f8` over the three changed READMEs: nothing new.
- Record: no heading, layer or item removed or renumbered; the four layers keep their ids and subjects; nothing changed outside the three folders the pull request owns.
- Automatic checks: all passed. `TauCetiRoadmap/KnottedSurfaceMovies/Suggested.lean` elaborates with no error and no warning (unchanged by the diff: three definitions with real bodies, no theorem to probe); the elaborated types of `MorseEvent`, `MorseEvent.index` and `morseEulerCount` agree with §2.2.
- Title and description read against this head: all sentences hold except the one of C03; C04 is what they leave out.

Overlap check: read KhovanovHomology (at this head and at the head of #7229), LinkDiagrams (#7229), SurfacesInFourManifolds, GlNLinkHomologyFunctoriality, AnnularKhovanovHomology and CerfTheory. The movie theorem, the fifteen schemata and the MM1–MM15 dictionary are owned here (§§4.1–4.2); plane diagrams, their movies and the general-position floor are KhovanovHomology's on `main` and LinkDiagrams' at the head of #7229, which still leaves the schemata with KhovanovHomology §7.5 (C04). The ids #7229 drops from KhovanovHomology are cited here as they are on `main`, the only form open to a roadmap on `main`; #7229 repoints them in its own copy of this README. Nothing else is shared.

Source independence: changed passages only; 5 passages compared (the relation list and the dictionary sentence of 4.1, the new route of 4.2, the new text of 4.5, the Summary paragraph) with 2 sources (Jacobsson04 §§3.2, 4.2; BarNatan05 §8.3), none shared, longest common run 4 words ("Moves 6 and 15"); largest share of the locators Bar-Natan 2005; arrangement not compared, no layer being added, removed or reordered.

Research link: Layer 4 is the movie theorem of Carter–Saito (1993) and Roseman (1998), on which Jacobsson (2004) and Bar-Natan (2005) prove the functoriality of Khovanov homology, Ehrig–Tubbenhauer–Wedrich (2018) that of colored link homologies and Queffelec–Wedrich (2021) that in thickened surfaces; rests on the README's references and on Jacobsson and Bar-Natan as read.

Scope: mainstream mathematics — the change moves into §§4.1–4.2 and 4.5 the Carter–Saito movie moves and theorem (J. Knot Theory Ramifications 2, 1993), in the numberings of Jacobsson (Algebr. Geom. Topol. 4, 2004) and Bar-Natan (Geom. Topol. 9, 2005); the last two venues were verified from their running heads; no source author matches the pull request's author.

## Not verifiable

- Smale 1959, Theorem B (the Check of §4.5, untouched, now cited by KhovanovHomology §7.5): not read; no open copy.
- Carter–Saito 1993 and Carter–Rieger–Saito 1997 (the theorem behind §4.2 and the word-presentation dictionary of §4.1): paywalled, not read; the change adds no locator into either.
- Roseman 1998 (untouched §§4.2–4.3): not read.

## Source issues

- none

## For the human reviewers

- #7229 (same author, head `16a3d48`) conflicts with this pull request in `TauCetiRoadmap/KnottedSurfaceMovies/README.md` and keeps the movie schemata in KhovanovHomology §7.5, where this one moves them here; neither description names the other. Which merges first is undecided.
- KhovanovHomology and KnottedSurfaceMovies now supply each other: KhovanovHomology §7.5 needs §4.5 here, and this roadmap needs KhovanovHomology §§1.5–8.6. The sections are acyclic (the repository's section check: 0 cycles).
- Not read, so their locators in §§4.2–4.3 and in the Check of §4.5 were not checked against the text: Smale 1959 (Proc. Amer. Math. Soc.) and Roseman 1998 (Banach Center Publ. 42).
