# Review of KhovanovHomology (pull request #7143 at da62248)
**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `a97f99c`, together with the pull request's title and description. Accepted, with no findings: the crossing variants are back in the lists of §§7.5 and 7.7, §7.6 now names KnottedSurfaceMovies §4.2 as the place of the movie normal forms (and no section needs one that needs it after the new edge), and the description now states the order against pull request #7229, with a section dictionary that I checked against that head. There are two small corrections, both in untouched text and neither blocking: a Tau Ceti declaration name the pin lacks, and a Dependencies line of Layer 8 in the form this change repaired in Layer 7. No format notes. The question of the mutual supply of the two roadmaps stays with the human reviewers.

## C01 — Untouched text: §5.3 and the Tau Ceti supplier list name `TauCeti.koszulBraiding`, which the pin does not declare

A reader who searches the library for the name finds nothing. §5.3 (lines 1350 and 1359) and the homological-algebra entry of the Tau Ceti supplier list (line 2300) name `TauCeti.koszulBraiding`; a search of the pinned Tau Ceti finds no such declaration. The signed interchange there is `HomologicalComplex.tensorBraiding` (`TauCeti/Algebra/Homology/Monoidal/Tensor/Symmetry.lean`), installed as the braiding by `TauCeti.koszulBraidedCategory` and `TauCeti.koszulSymmetricCategory`, which the same lines already name. Replace the name with `HomologicalComplex.tensorBraiding`. This pull request does not touch the text, so the repair can go in a separate one.

## C02 — Untouched text: the Dependencies of Layer 8 still list DifferentialGeometry's sections after a layer, without the roadmap's name

The Dependencies paragraph of Layer 8 (lines 1067–1068) has "DifferentialGeometry Layer 2 and §§3.2, 3.3, 3.5". This roadmap has sections 3.2, 3.3 and 3.5 of its own, so the section ids after "Layer 2 and" can be read as this roadmap's, and the edge to DifferentialGeometry's flows is then lost from the paragraph (the *Needs:* line of §8.5, line 1001, carries it correctly). This head rewrote the same phrase in the Dependencies of Layer 7 as "DifferentialGeometry Layers 2 and 5, DifferentialGeometry §§3.2, 3.3 and 3.5"; the same form here would be "DifferentialGeometry Layer 2 and DifferentialGeometry §§3.2, 3.3 and 3.5".

## Previous findings

The previous review, of `a97f99c`, raised no finding (no R-numbered point). Its four small corrections:

- C01 (crossing variants missing from §7.5) — repaired: §7.5 has "oriented, mirrored, crossing, time-reversed and strand-position variants", and §7.7 "oriented, mirrored, crossing, time-reversed and strand-placement variant".
- C02 (§7.6's movie normal forms without a place) — repaired: "using the movie normal forms of KnottedSurfaceMovies §4.2"; the *Needs:* line, the Layer 7 Dependencies and the supplier contract name §4.2.
- C03 (`TauCeti.koszulBraiding`) — not repaired: lines 1350, 1359 and 2300 are as before; written again as C01 above.
- C04 (no order stated against pull request #7229) — repaired: the description's second paragraph states it, with the dictionary of sections.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
| --- | --- | --- | --- | --- |
| §7.5: variants of the fifteen moves | Jacobsson §3.2 Remark; KnottedSurfaceMovies §4.1 | head: oriented, mirrored, crossing, time-reversed, strand-position / Jacobsson: two directions, varying crossing information, mirror image, strand positions for moves 6 and 15 | agrees | none |
| §7.7: variants for the relation homotopies | against §7.5 at this head | five classes / five classes ("strand-placement" for "strand-position") | agrees | none |
| §7.6: movie normal forms of KnottedSurfaceMovies §4.2 | §4.2 at this head | §7.6: normal forms used for the handle attaching maps / §4.2: codimension estimates, finite determinacy, coordinate reductions "for every movie normal form" | stated there | none |
| §7.6 *Needs:* gains KnottedSurfaceMovies §4.2 | needs of §4.2 at this head | §4.2 needs its §§2.3–2.4, 3.2, 4.1, KhovanovHomology §§8.4–8.6, GeometricTopology §§1.7, 3.1, 3.3 / sections of §§7.5–7.9 among them: none; its Euler count is by its own §2.3 | no cycle | none |
| §7.6 Check (affected) | sphere; pants | `1 − 0 + 1 = 2`; `0 − 1 + 0 = −1` / `χ = 2`, `−1`; §4.2's count `χ − |E|/2` with `E = ∅` | agrees | none |
| Layer 7 Dependencies | *Needs:* lines of §§7.1–7.3, 7.5–7.6 | paragraph: KnottedSurfaceMovies §§4.2, 4.5; DifferentialGeometry Layers 2, 5 and §§3.2, 3.3, 3.5 / lines: Layers 2 and 5 (§7.1), §§3.2, 3.3, 3.5 (§7.2), Layer 2 (§7.3), §4.5 (§7.5), §4.2 (§7.6) | agrees | none |
| Supplier contract: "§7.6 also takes the movie normal forms from §4.2" | §7.6 at this head | contract / §7.6 text and *Needs:* | agrees | none |
| KnottedSurfaceMovies §4.5 (changed clause, cited by §7.5) | disc with collar fixed | inducing paths fix the collar: group contractible, equal endpoints ⇒ homotopic / §7.5: "equality of the endpoint diffeomorphisms of the inducing paths" | consistent | none |
| `TauCeti.koszulBraiding` | pinned Tau Ceti | not declared / `HomologicalComplex.tensorBraiding` is | name absent | C01 |
| Layer 8 Dependencies | own §§3.2, 3.3, 3.5 exist | ids after "Layer 2 and" carry no roadmap name / Layer 7 paragraph repeats the name | ambiguous form | C02 |

The rows for untouched statements stand as in the previous review, of `a97f99c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.6 | KnottedSurfaceMovies §4.2 | yes, at this head | yes: codimension estimates, finite determinacy and coordinate reductions for every movie normal form, identified with the schemata of §4.1 | new *Needs:* item |
| §7.5 | KnottedSurfaceMovies §4.5 | yes, at this head | yes: identification over a disc, comparison of movies, transport of §4.2; inducing paths fix the collar | unchanged item, supplier text changed |
| §7.5 (prose) | KnottedSurfaceMovies §§4.1–4.2 | yes | yes: "their time reversals, mirror and crossing variants" in §4.1 | — |
| Layer 7 Dependencies | KnottedSurfaceMovies §§4.2 and 4.5 | yes | yes | — |
| Layer 7 Dependencies | DifferentialGeometry Layers 2 and 5, §§3.2, 3.3, 3.5 | yes, on `main` | yes: orientations and boundary orientation; the maximal flow, completeness, time-dependent flows | re-signed, same content |
| Layer 7 Dependencies | AlgebraicTopology §§4.3 and 7.1; GeometricTopology Layer 1 | yes, on `main` | yes, as the previous review found | unchanged content |
| Supplier contracts | KnottedSurfaceMovies §§4.1, 4.2, 4.5 | yes | yes | — |

- Source locators checked against the text: 1, Jacobsson §3.2 Remark (Jacobsson04 lines 354–359). The seeded sample falls in no changed passage except §7.5 and §7.6's surroundings.
- Library declarations searched at the pin: `koszulBraiding` (absent), `HomologicalComplex.tensorBraiding` (`TauCeti/Algebra/Homology/Monoidal/Tensor/Symmetry.lean`).
- Cross-roadmap citations resolved: the 7 rows above; the needs of KnottedSurfaceMovies §§4.2 and 4.5 at this head.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 45 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line. The repository's section check on the three changed READMEs against `main`: 0 CYCLE, 0 UNRESOLVED.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings (lines 57, 70, 81, 112, 143) and nothing else; the file did not change since `a97f99c`.
- Record: no layer or section id removed or retitled; no heading changed since `a97f99c`.
- Title and description against this head: every sentence of the prose agrees with it. Checked in particular: KnottedSurfaceMovies §4.2 no longer cites §7.6 here and evaluates the Euler count by its §2.3; its contract still lists §§1.5–1.6, 7.1, 7.3–7.4, 8.1–8.2, 8.4–8.6; the dictionary for #7229 (LinkDiagrams §§1.5–1.6, 3.1, 3.3–3.4, 2.1–2.2, 2.4–2.6) matches the headings at that head; the SurfacesInFourManifolds changes are as described.
- Files outside the three folders: none changed.

Overlap check: read KnottedSurfaceMovies (this head), LinkDiagrams (the head of pull request #7229), SurfacesInFourManifolds (the changed passages); nothing newly shared. Movie theorem and normal forms: owner KnottedSurfaceMovies §§4.1–4.2, stated for links in §7.5 here. Movie Euler count for link cobordisms: §7.6 here. The order against #7229 is stated in the description.

Source independence: changed passages only: 5 passages (the two variant lists, the sentence of §7.6, the Layer 7 Dependencies, the supplier-contract sentence) compared with 1 source (Jacobsson §3.2), none shared; largest share Khovanov's 1999 paper (Kho99), about 11 of 30 parenthetical locators in the layers, as the previous review counted; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: functoriality of Khovanov homology up to sign (Jacobsson 2004; Bar-Natan 2005), here drawn from the movie theorem of Carter–Saito (1993) through KnottedSurfaceMovies, is the input of cobordism-map applications of Khovanov homology. Rests on the README's references and on Jacobsson's and Bar-Natan's texts as read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Khovanov, Duke Math. J. 101 (2000); Bar-Natan, Algebr. Geom. Topol. 2 (2002) and Geom. Topol. 9 (2005); Jacobsson, Algebr. Geom. Topol. 4 (2004). Jacobsson's venue read from the cached text's first page; the others as the previous review verified them.

## Not verifiable

- Carter–Saito, J. Knot Theory Ramifications 2 (1993): paywalled and not in the manifest; the variants were checked as Jacobsson's §3.2 Remark gives them.
- Smale, Theorem B, used through the Check of KnottedSurfaceMovies §4.5: not opened; it is that roadmap's citation.

## Source issues

- none

## For the human reviewers

- KhovanovHomology and KnottedSurfaceMovies supply each other: §§7.5 and 7.6 need KnottedSurfaceMovies §§4.5 and 4.2, which need §§1.5–1.6, 7.1, 7.3–7.4 and 8.1–8.6 here. No section needs one that needs it (verified), but neither roadmap is wholly before the other.
- §7.5, and with it the functoriality headline §7.8, waits on KnottedSurfaceMovies Layers 1–4 and through them on sections of CerfTheory, SurfacesInFourManifolds, Foams, DiagrammaticCoherence and TangentialBordism, none of which it needed at the merge base.
