# Review of KnottedSurfaceMovies (pull request #7143 at da62248)
**Verdict:** accepted

**Summary.** An incremental re-review of the 13 lines changed since `a97f99c`, and of the title and description against this head. Accepted, with no finding: the route added to §4.2 for the "if" half of completeness is sound (the equivalence of the two sides of a schema fixes a neighbourhood of the boundary of the ball over the unit disc, so it extends by the identity, and the interchanges and planar-isotopy relations do reduce to the relations of §2.4), and the parenthesis added to §4.5 fixes the reading of the transported relation. Three small corrections and one format note, none blocking: KhovanovHomology §7.6 now also needs §4.2 here, which neither this README's consumer lines nor the description say; two points of the previous review stand unrepaired. The order against #7229 is left to the human reviewers.

## C01 — The consumer lines of this README name KhovanovHomology §7.5 only, while §7.6 now needs §4.2 as well

At this head the *Needs:* line of KhovanovHomology §7.6 reads "§§7.4–7.5; KnottedSurfaceMovies §4.2" (it takes the movie normal forms from §4.2), and KhovanovHomology's own contract says so. Here, the contract paragraph `### From TauCetiRoadmap.KhovanovHomology` still says "KhovanovHomology §7.5 consumes §4.5 in return; none of the sections listed here needs it" (line 709), and the KhovanovHomology bullet of `## Downstream consumers` (line 644) names §7.5 alone. A reader checking that the two roadmaps do not supply each other in a circle is told of one return edge where there are two.

The claim itself still holds for both: none of KhovanovHomology §§1.5–1.6, 7.1, 7.3–7.4, 8.1–8.2, 8.4–8.6 needs §7.5 or §7.6 (their *Needs:* lines, read at this head; the section check reports 0 cycles). Suggested: "KhovanovHomology §7.5 consumes §4.5 in return, and §7.6 the movie normal forms of §4.2; none of the sections listed here needs either", and the same clause in the consumer bullet.

## C02 — The description does not say that KhovanovHomology §7.6 now takes the movie normal forms from KnottedSurfaceMovies §4.2

The description gives §7.5 as the one section of KhovanovHomology that consumes this roadmap ("KhovanovHomology §7.5 now states … as the case of a disc … of KnottedSurfaceMovies §4.2, transported … by KnottedSurfaceMovies §4.5"). Since `a97f99c` the *Needs:* line of KhovanovHomology §7.6, the Dependencies of its Layer 7 and its contract cite KnottedSurfaceMovies §4.2 directly. One sentence would do: "KhovanovHomology §7.6 takes the movie normal forms from KnottedSurfaceMovies §4.2."

Every other sentence of the title and description holds at this head (the checks are in the collapsed block).

## C03 — Untouched text: the *Needs:* line of §3.1 omits KhovanovHomology §8.6

Carried from the previous review, not repaired. §3.1 (line 378) defines Reidemeister events "in the normal forms of KhovanovHomology §8.6", and its *Needs:* line (line 380) lists "KhovanovHomology §§1.6, 8.1–8.2" only. §4.1 needs §§2.1–2.2 and 3.1 alone, so the schemata built from those events reach §8.6 through no stated need. Adding KhovanovHomology §8.6 to the line creates no cycle: §8.6 needs KhovanovHomology §§8.1–8.5 and GeometricTopology Layer 4.

## N01 — Two phrases in §4.1 name nothing defined here

Carried from the previous review, not repaired: "elementary movie generators" (line 437) and "Export the numbered classification into fifteen types and all variant transports" (line 448). Would "the letters of diagram movies on the unit disc" and "Assign to each relation its type 1–15 and its variant" do?

## Previous findings

The previous report (of `a97f99c`) had no finding. Its small corrections and its format note, each read against this head:

- C01 (no route for the "if" half of completeness) — repaired: §4.2 now asks, "for each schema of §4.1 and each variant that the realizations of its two sides are equivalent in `(D² × I) × [0, 1]`", transported by the chart and extended by the identity.
- C02 (whose diffeomorphisms induce the paths in §4.5) — repaired: "(the inducing paths being paths of diffeomorphisms of the disc fixing its collar)".
- C03 (description: references of both roadmaps; dropped §7.6) — repaired: "The Summary, scope and supplier contracts of both roadmaps and the references of KhovanovHomology are updated"; the sentence on §7.6 and §2.3 is there.
- C04 (no order against #7229) — repaired: the description names #7229, the conflict in all three folders, the rebase rule and the LinkDiagrams addresses.
- C05 (§3.1 *Needs:* omits KhovanovHomology §8.6) — not repaired: C03 above.
- N01 (two undefined phrases in §4.1) — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result |
|---|---|---|---|
| 4.2, "if" half for a schema (added) | first Reidemeister move then its inverse against the constant movie, one strand, `\|E\| = 2` | both sides: no Morse event, count `0` / both realizations a disc, `χ − \|E\|/2 = 1 − 1 = 0`; loop null-homotopic, §1.2 traces | agrees |
| 4.2, "if" half, schema with Morse events (added) | Jacobsson's move 9: birth beside a strand, then joining saddle, against the path | counts `1 − 1 + 0 = 0` and `0` / disc on both sides, `1 − 1 = 0`; cancellation of a 0- and 1-handle | agrees |
| 4.2, extension by the identity (added) | equivalence in `(D² × I) × [0, 1]` by Convention 4 | fixes a neighbourhood of the whole boundary / exterior realizations: the same product on both sides, so the glued diffeotopy is smooth | sound |
| 4.2, interchanges and planar-isotopy relations through §2.4 (added) | two Reidemeister events; Reidemeister and Morse; two Morse; conjugation; enlarged disc | §2.4 relation 1 (commuting square of paths); relation 2 with `Φ_1(e) = e`; relation 3; relation 2; same event data, §2.1 independence of the ball | sound |
| 4.5, transported relation (changed) | two round circles, revolving loop | disc: inducing path ends at `τ = σ² ≠ 1`, never at `id` / plane rotation by 2π, ending at `id`, now excluded | agrees with the Check and with KhovanovHomology §7.5 |
| Contract: no listed KhovanovHomology section needs §7.5 or §7.6 | *Needs:* lines of §§1.5, 1.6, 7.1, 7.3, 7.4, 8.1, 8.2, 8.4, 8.5, 8.6 at this head | none names §7.5 or §7.6 / section check of both roadmaps: 0 CYCLE | agrees (C01 for the wording) |

The rows of the previous review for untouched statements stand as in that review, of `a97f99c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | KhovanovHomology §8.4 | yes | yes: relative general position for compact families | untouched since `a97f99c` |
| 4.2 | KhovanovHomology §8.5 | yes | yes: relative ambient extension | untouched since `a97f99c` |
| 4.2 | KhovanovHomology §8.6 | yes | yes: normal forms of the three moves | untouched since `a97f99c` |
| 4.2 | GeometricTopology §§1.7, 3.1, 3.3 | yes | yes: compact surfaces, `Diff(M)`, isotopy extension (used by the added route) | on `main` |
| 4.5 | KhovanovHomology §7.1 | yes | yes: collared link cobordisms | untouched since `a97f99c` |
| 4.5 | KhovanovHomology §§7.3–7.4 | yes | yes: affine chart; local events and movies of plane diagrams | untouched since `a97f99c` |

- Changed passages read in full: 2 (the seven lines added to the route of §4.2; the parenthesis in the first bullet of §4.5). The added route uses §§1.2, 2.1, 2.4 and 4.1 and isotopy extension; §4.2's *Needs:* line covers each (§2.4 needs §§1.1–1.3 and 2.1).
- Seeded sample: of the fourteen sampled sections only 4.2 and 4.5 changed; the added text carries no source locator, so no locator was opened this round.
- Cross-roadmap citations resolved at this head: KhovanovHomology §§1.5, 1.6, 7.1, 7.3, 7.4, 7.5, 7.6, 8.1, 8.2, 8.4, 8.5, 8.6 (headings and *Needs:* lines); GeometricTopology §§1.7, 3.1, 3.3; the citations of this roadmap in KhovanovHomology (§§4.1–4.2, 4.5) and SurfacesInFourManifolds (§4.1, Layer 4).
- Dependency check: `depcheck: 45 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check of KhovanovHomology with KnottedSurfaceMovies: 0 CYCLE, 0 UNRESOLVED; against `origin/main` over the three changed READMEs: nothing new; SurfacesInFourManifolds alone: the one cycle §3.2 ↔ §3.3, as the description says.
- Automatic checks: all passed. `TauCetiRoadmap/KnottedSurfaceMovies/Suggested.lean` is unchanged since `a97f99c` and elaborates with no error and no warning; it has three definitions with real bodies and no theorem to probe.
- Record: no heading, layer or item removed or renumbered; nothing changed outside the three folders the pull request owns.
- Title and description against this head: §4.5 needs KhovanovHomology §§7.1, 7.3–7.4 and not §7.5 (true); §4.2 does not cite KhovanovHomology §7.6 (true); the list §§1.5–1.6, 7.1, 7.3–7.4, 8.1–8.2, 8.4–8.6 matches the contract; the references of KhovanovHomology changed and those of this roadmap did not (true); the three SurfacesInFourManifolds passages changed as described; at the head of #7229, LinkDiagrams §§1.5–1.6, 2.1–2.2, 2.4–2.6, 3.1, 3.3–3.4 exist with those subjects, and its copy of this README cites KhovanovHomology §7.5 in §§4.1–4.3 and 4.5 and §7.6 in §4.2, as stated. Left unstated: C02.

Overlap check: read KhovanovHomology (at this head; at the head of #7229 its copy of this README), LinkDiagrams (#7229), SurfacesInFourManifolds; GlNLinkHomologyFunctoriality, AnnularKhovanovHomology and CerfTheory as in the previous review, the change touching nothing they share. The movie theorem, the fifteen schemata and the MM1–MM15 dictionary are owned here (§§4.1–4.2); plane diagrams, their movies and the general-position floor are KhovanovHomology's on `main` and LinkDiagrams' at the head of #7229. The KhovanovHomology ids #7229 drops are cited here as they are on `main`, the only form open to a roadmap on `main`, and the description now gives their LinkDiagrams addresses and the order. Nothing else is shared.

Source independence: changed passages only; 2 passages read (the added route of 4.2, the parenthesis of 4.5), neither cites a source or restates one, both being routes in this roadmap's own terms (§§1.2, 2.4, 4.1), so no source text was opened again; largest share of the locators Bar-Natan 2005, as in the previous review; arrangement not compared, no layer being added, removed or reordered.

Research link: Layer 4 is the movie theorem of Carter–Saito (1993) and Roseman (1998), on which Jacobsson (2004) and Bar-Natan (2005) prove the functoriality of Khovanov homology, Ehrig–Tubbenhauer–Wedrich (2018) that of colored link homologies and Queffelec–Wedrich (2021) that in thickened surfaces; rests on the README's references and on Jacobsson and Bar-Natan as read.

Scope: mainstream mathematics — the change moves into §§4.1–4.2 and 4.5 the Carter–Saito movie moves and theorem (J. Knot Theory Ramifications 2, 1993), in the numberings of Jacobsson (Algebr. Geom. Topol. 4, 2004) and Bar-Natan (Geom. Topol. 9, 2005); the last two venues were verified from their running heads; no source author matches the pull request's author.

## Not verifiable

- Smale 1959, Theorem B (the Check of §4.5, which the changed sentence of §4.5 points to): not read; no open copy.
- Carter–Saito 1993, Carter–Rieger–Saito 1997 and Roseman 1998 (untouched locators of §§4.1–4.3): not read; the change adds no locator into any of them.

## Source issues

- none

## For the human reviewers

- #7229 (same author) conflicts with this pull request in `TauCetiRoadmap/KnottedSurfaceMovies/README.md` and keeps the movie schemata in KhovanovHomology §7.5; this description now names it and says the second to merge is rebased. Which merges first is undecided.
- KhovanovHomology and KnottedSurfaceMovies supply each other: KhovanovHomology §§7.5 and 7.6 need §§4.5 and 4.2 here, and this roadmap needs KhovanovHomology §§1.5–8.6. The sections are acyclic (section check: 0 cycles).
- Not read, so their locators in §§4.2–4.3 and in the Check of §4.5 were not checked against the text: Smale 1959 (Proc. Amer. Math. Soc.) and Roseman 1998 (Banach Center Publ. 42).
