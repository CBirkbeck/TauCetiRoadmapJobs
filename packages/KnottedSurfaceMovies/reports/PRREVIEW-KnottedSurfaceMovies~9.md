# Review of KnottedSurfaceMovies (pull request #3921 at 3c1114d)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The nine lines changed since `ea0ea68` repair the one mathematical point left open: in 1.3 the corner collar now lies inside the image of the collar `c_M` of the rounded `M`, so that Conventions 2 and 4 keep every tangle and cobordism out of it and the independence of the rounding follows. The description now names TangentialBordism §2.1 and Foams §7.1, and every sentence of the title and description holds at this head. Roseman 1998 and Smale 1959 still could not be read legally, which is left to the human reviewers.

## Previous findings

The previous report (of `ea0ea68`) had no finding (no R-numbered remark). Its two small corrections at this head:

- C01 (independence of the rounding in 1.3) — repaired: "in a collar of the corner that lies in the image of the collar `c_M` of the rounded `M` (chosen to contain it) and is disjoint from `E` and its collar … therefore, by Conventions 2 and 4, fixes every tangle and cobordism rel `E`".
- C02 (description does not name the two added suppliers) — repaired: the description reads "on TangentialBordism §2.1 for corner rounding and on Foams §7.1 for the canopolis structure".

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result |
|---|---|---|---|
| 1.3 independence of the rounding (changed) | two balls glued along a disc `S ⊊ ∂M_i`, tangle `T` rel `E`, corner collar `N ⊂ im c_M` | "fixes every tangle" / `T ∩ im c_M = c_M(E × [0,1))` (Convention 2), `N` misses it, so `T ∩ N = ∅`; diffeomorphism is the identity off `N` | sound (repaired) |
| 1.3, cobordisms (changed) | `Σ` in `W = M × [0,1]`, corner collar `N × [0,1]` | "fixes every … cobordism" / Convention 4: `Σ = c_M(E × [0,1)) × [0,1]` on the vertical collar, so `Σ ∩ (N × [0,1]) = ∅` | sound |
| 1.3, the earlier counterexample | tangle through an interior point of the corner collar outside `im c_M` | excluded: `N ⊂ im c_M` / no such point exists; earlier instance (collar exceeding `im c_M`) no longer admitted | sound |
| 1.3, existence of the collar "chosen to contain it" | glued points `E_i ∩ S_i`; `S` a union of components; `E = ∅` | a collar of rounded `M` containing `N` / `E_i ∩ ∂S_i = ∅`, so through-arcs lie at positive distance from `∂S`; small `N` fits; no corner in the second case | sound |
| 1.3, supplier statement | TangentialBordism §2.1, corner rounding bullet and API line | "independent … up to a diffeomorphism fixed away from the corner collar" / supplier: gluing along part of a boundary, "fixed away from a collar of the corner"; "Rounding is fixed off the corner collar" | agrees |
| 4.4 "independent of the rounding as in §1.3" (depends on the change) | two discs glued along an arc, `c_F` in place of `c_M` | independent / same argument with Convention 5's collar `c_F × id`: diagrams are radial on `im c_F`, corner collar disjoint from `p(E)` and its collar | sound |

The rows of the previous review for untouched statements stand as in that review, of `ea0ea68`.

- Source locators checked against the text: 0; the changed passage cites roadmaps only, and no target of the seeded sample has a source locator in it.
- Library declarations opened at the pin: none; the change touches no Lean statement.
- Cross-roadmap citations resolved in and around the changed passage: 5, all present on main (TangentialBordism §2.1 corner rounding and its API line; GeometricTopology §1.3; CerfTheory §1.3; Foams §7.1 "Canopolis structures"; the supplier contract for TangentialBordism in this README agrees with 1.3).
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not yet listed in the merge order and is placed after its last supplier (not a defect). No change outside the folder against the base.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/KnottedSurfaceMovies/Suggested.lean`: no error and no warning (three definitions with real bodies, no `sorry`, no theorem to probe); signatures `MorseEvent : Type`, `MorseEvent.index : MorseEvent → ℕ`, `morseEulerCount : List MorseEvent → ℤ`, unchanged and in agreement with 2.2.
- Title and description read against this head, sentence by sentence: the title is right (the roadmap is new, 818 added lines, three Lean declarations); the Morse movie theorem and its four relations, the fifteen Carter–Saito moves, the Roseman form, the canopolis and annular closure, the four specializations, the Hughes–Kim–Miller method (2.4), KhovanovHomology §§7.5 and 8.4–8.6, CerfTheory, SurfacesInFourManifolds, TangentialBordism §2.1, Foams §7.1 and the two consumers are each as the README has them. The "builds on" sentence is not a complete list (DiagrammaticCoherence §1.3 and DifferentialGeometry Layer 2 are in the supplier contracts only), which it does not claim to be.

Overlap check: read SurfacesInFourManifolds, GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, EquivariantKhovanovHomology, KhovanovHomology, CerfTheory, DiagrammaticCoherence, and the suppliers TangentialBordism and Foams of the changed passage; corner rounding stays with TangentialBordism and the canopolis structure with Foams; no other open pull request changes this roadmap and none drops an id it cites; nothing shared.

Source independence: changed passages only: 1 passage (the rounding paragraph of 1.3) compared with 0 sources, since it cites roadmaps only (its wording was set beside TangentialBordism §2.1 and is its own); largest share Bar-Natan 2005, 6 of about 38 locators, contents independent as in the previous reviews (no layer added, removed or reordered). Roseman 1998, Smale 1959 and the two Carter–Saito texts could not be read.

Research link: Layers 2–4 are the movie presentation and completeness theorems (Carter–Saito 1993; Roseman 1998) that Jacobsson (2004) and Bar-Natan (2005) use for functoriality of Khovanov homology, Ehrig–Tubbenhauer–Wedrich (2018) for colored link homologies, Queffelec–Wedrich (2021) in thickened surfaces, Hughes–Kim–Miller (2020) for surfaces in 4-manifolds; rests on the README's references and the texts read.

## Not verifiable

- Smale 1959, Theorem B (Check of 4.5): the DOI's landing page at the publisher refuses access; no legal copy found (not in a changed passage).
- Roseman 1998, Theorem 1 and §§1–2 (4.2, 4.3): the DOI resolves to a host in no licence class (not in a changed passage).
- Carter–Saito 1993; Carter–Saito, *Knotted surfaces and their diagrams*; Carter–Rieger–Saito 1997; Swenton 2001; Kearton–Kurlin 2008: not readable, as in the previous reviews; not in a changed passage.

## Source issues

- none

## For the human reviewers

- Licence: Roseman 1998 (Banach Center Publ. 42) resolves to a host the sources service does not classify, and Smale 1959 to a page that refuses access; their locators (README §§4.2–4.3, Check of 4.5, References) were not checked against the text.
