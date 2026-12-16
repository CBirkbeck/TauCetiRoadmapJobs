# Review of CoarseGeometryOfGroupsDictionary (pull request #6372 at 10e1342)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 139 lines changed since 1903f47 finds the one finding of the previous review repaired and no new one. "Scope and ownership" now names QuasiIsometries, HyperbolicGroups and EndsOfGroups section by section, and each cited section was read at its open head and states what the README says it does; the slim-triangle constant is now `3δ` in both directions, and the new route to it was recomputed and is correct. There are no small corrections and one format note. Which of the two sets of roadmaps finally keeps the shared objects is still for the human reviewers to decide.

## N01 — One line of 1.4 runs to 111 characters

In the route of the Cayley-graph distance, the line beginning "geodesic word (`Group.Generators.exists_isGeodesic`) form a walk" (line 219) was not rewrapped after the inserted sentence.

## Previous findings

- R01 — repaired: "QuasiIsometries, HyperbolicGroups and EndsOfGroups state some of the objects above in sections of their own. Those objects are owned here, and none of the three supplies anything to this roadmap. Object by object: …"; "Not treated here" names their sections.
- C01 — repaired: 3.1 has `IsHyperbolicWith X δ`, "the name and the argument order here are taken from it"; 1.4 has `dist_cayleySimpleGraph`, citing the file `Geometry/Group/CayleySimpleGraph.lean`.
- C02 — repaired: the description lists bornologous maps, coarse embeddings, the count of ends, cellular actions, "uniformly locally finite metric spaces", and has a paragraph "Relation to neighbouring roadmaps".
- N01 — repaired: "On other spaces the two notions can differ" (Summary); 2.2 and the docstring of `IsGeometricAction` say "can differ".
- N02 — repaired: "a quasi-isometry by the Švarc–Milnor lemma (DK18, Theorem 8.37)".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.4 `dist_cayleySimpleGraph` (renamed) | free group, `a` and `ab`; elaborated type | `d(a, ab) = 1 = |a⁻¹·ab|`; type is `(mulCayley (range P.val)).dist g h = P.wordLength (g⁻¹ * h)`, as before the rename | holds | none |
| 3.1 `IsHyperbolicWith X δ` (renamed, arguments swapped) | nonempty `X`, `δ < 0`, `w = x = y = z`; empty `X`; body against HyperbolicGroups §1.1 | `d − δ ≤ d` fails; vacuous; both bodies `min (w|x,y) (w|y,z) − δ ≤ (w|x,z)` | holds | none |
| 3.1 `isHyperbolicWith_two_mul_of_basepoint` | elaborated type | conclusion `IsHyperbolicWith X (2 * δ)`; statement unchanged apart from the name | holds | none |
| 3.3 `isHyperbolicWith_three_mul` | one point, `δ = −1` | `cthickening (−1)` is the closure, hypothesis true, conclusion needs `3δ ≥ 0`: `hδ` present | holds | none |
| 3.3 `isRipsHyperbolicWith_three_mul` (`4δ → 3δ`) | route recomputed; `ℝ`, `δ = 0`; one point, `δ < 0` | `(x|m)_p + (m|y)_p = d(p,m) + (x|y)_p`; both products `≤ (x|y)_p + δ`, so `d(p,m) ≤ (x|y)_p + 2δ`; `(x|y)_q = 0` gives a product `≤ δ`, total `3δ`; `ℝ`: `0`-slim; `δ < 0`: hypothesis false | holds at `3δ` | none |
| 3.3 route, intermediate value step | `m = x`, `m = y` | `(x|x)_p − (x|y)_p = d(p,x) − (x|y)_p ≥ 0`; `(x|y)_p − (y|y)_p = (x|y)_p − d(p,y) ≤ 0` | holds | none |
| 4.3 Švarc–Milnor citation | DK18 Theorem 8.37 | proper geodesic space, geometric action, orbit map a quasi-isometry: the hypotheses of the sentence in 4.3 | supported | none |
| 2.2 "can differ" | `ℚ` on itself; DK18 Example 5.42 | both notions fail on `ℚ`; in the example the action is properly discontinuous and not metrically proper | holds | none |

The rows for the untouched statements stand as in the previous review, of `1903f47`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | QuasiIsometries §§1.1–1.5 | yes, open head | yes: coarse Lipschitz maps, maps at finite distance, quasi-isometric embeddings, quasi-isometries and quasi-inverses, quasi-isometric spaces; constants in `ℝ≥0`, quasi-dense range | comparison, owned here |
| Scope and ownership | QuasiIsometries §2.3 | yes, open head | yes: quasi-geodesics | comparison |
| Scope and ownership | QuasiIsometries §§3.1–3.4, 5.1 | yes, open head | yes: word metric, Cayley graph, change of generators, Lipschitz homomorphisms, `Group.QuasiIsometric` | comparison |
| Scope and ownership | QuasiIsometries §4.1 | yes, open head | yes: metrically proper and cobounded actions | comparison |
| Not treated here | QuasiIsometries §§4.3–4.4 | yes, open head | yes: the Milnor–Schwarz lemma and its topological form | owner named |
| Scope and ownership | HyperbolicGroups §1.1 | yes, open head | yes: `Metric.IsHyperbolicWith X δ`, distance form, one base point with `2δ` | comparison |
| Scope and ownership | HyperbolicGroups §2.2 | yes, open head | yes: `3 * δ` in each direction | constants agree |
| Scope and ownership | HyperbolicGroups §§2.1, 4.1 | yes, open head | yes: realisation of a graph; hyperbolic groups by a finite generating family | comparison |
| Not treated here | HyperbolicGroups §§3.1, 3.2, 4.2 | yes, open head | yes: Morse lemma; invariance for geodesic spaces and for groups | owner named |
| Scope and ownership | EndsOfGroups §§1.1, 2.1 | yes, open head | yes: `numEnds` as a supremum over finite sets, `numEnds_eq_card_end`, ends of a group | comparison |
| Not treated here | EndsOfGroups §§1.3, 2.2 | yes, open head | yes: invariance under quasi-isometry, for graphs and groups | owner named |
| Not treated here | GrowthOfGroups | yes, open head | yes: growth functions (its Layer 1) | owner named |

- Source locators read this round, in the changed passages: DK18 Theorem 8.37 (DK18 line 12462), Lemma 11.22 (line 17138), Exercise 11.23 (line 17154), Lemma 11.27 (line 17171), Lemma 11.28 (line 17186, stating `2δ`, with the "we can assume" step at line 17199), Example 5.42 (line 6864): 6 of 6 found at their numbers.
- Library at the pins: `TauCeti.IsGeodesicSegment` (`TauCeti/Topology/MetricSpace/Length.lean`); neither `IsHyperbolicWith` nor `cayleySimpleGraph` occurs in the pinned Mathlib or Tau Ceti, so the README's "does not relate the two at the pin" stands.
- The two Mathlib pull requests were opened: both are open and add `Mathlib/Topology/MetricSpace/Hyperbolic.lean` and `Mathlib/Geometry/Group/CayleySimpleGraph.lean`, the files the README names.
- Elaboration: `Suggested.lean` elaborates with ten `declaration uses sorry` warnings and nothing else; no `set_option`, no sorried data, no `variable` block. The elaborated types of the four renamed theorems and two reordered definitions agree with the README.
- One-tactic probe on a copy (`rfl`, `simp`, `simp_all` with the two definitions unfolded, `infer_instance`) for the four changed theorems: none closes.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 130 edges, 0 problem(s)`. No change outside the folder.
- No old name is left: the README and the Lean file contain no `IsGromovHyperbolicWith`, no `four_mul`, no `4δ` and no predicate with the arguments in the former order.
- The pull request's title and description were read against this head: the constants, the names, the list of notions and the relation to the three neighbours agree with it, and none of the three cites this roadmap, as the description says.

Overlap check: read QuasiIsometries, HyperbolicGroups, EndsOfGroups, GrowthOfGroups, AsymptoticDimension, HigherTeichmullerTheoryDictionary, BallQuotientsAndComplexHyperbolicLattices, CATZeroSpaces; quasi-isometries, quasi-geodesics, word metric and Cayley distance, change of generators, metrically proper and cobounded actions: stated by this roadmap and by QuasiIsometries, owner declared here, in the merge order; Gromov and Rips hyperbolicity, hyperbolic groups: this roadmap and HyperbolicGroups, owner declared here, constants now equal; number of ends: this roadmap and EndsOfGroups, owner declared here; AsymptoticDimension uses coarse embeddings as hypotheses of its §2.1 and owns none of 1.6; the others share nothing, as in the previous review.

Source independence: changed passages only; 5 passages compared with 1 source (DK18: the route of 3.3 against the proof of Lemma 11.28, the statements of 3.3, the sentences of 2.2 and 4.3, the docstring of `isRipsHyperbolicWith_three_mul`), none shared: the route of 3.3 is not the source's argument; largest share DK18, 68 of 119 locators in the layers (the previous count and the added Theorem 8.37); no layer added, removed or reordered, so the arrangement stands as compared in the previous review: independent.

Research link: Layers 1, 2 and 4 fix the hypotheses of Llosa Isenrich–Py 2024, Tsouvalas 2026 and Stadler 2024, Layers 5–6 the relative hyperbolicity of Blayac–Viaggi 2025 (Definition 6.7), Layers 1 and 7 the setting of Špakula–Willett 2013 and Martínez–Vigolo 2025 (Theorem A). Rests on the README's consumer table and on BV25, SpW13 and MV25 read at those locators.

## Not verifiable

- Consumer-table locators of Lin25, LR24, MT26, GT24, OP25, Choi25, GLW26 and OS24: not opened; they support no statement of the layers and the change does not touch them.
- The diffs of the two Mathlib pull requests: their titles, states and file lists were read, not the declarations inside the files.
- DehnFunctions, named by HyperbolicGroups: not available to read here; ownership against it was not checked.

## Source issues

- **Gap** in DK18 at Lemma 11.28, p. 370: the source says Gromov's inequality with constant δ gives 2δ-slim triangles, and Part 1 of its proof assumes one of two cases without justification; it should treat both cases, which the roadmap's route does with constant 3δ; affects the proof.
- **Error** in DK18 at Example 8.6(1), p. 254: the source says the floor map from the reals to the integers is (0, 1)-coarse Lipschitz; it should be (1, 1)-coarse Lipschitz, since floor(5) − floor(0) = 5 exceeds 1; affects nothing.

## For the human reviewers

- Ownership: QuasiIsometries (#6800), HyperbolicGroups (#6802) and EndsOfGroups (#6803), by another author, state the objects of 1.1–1.5, 2.1–2.2, 3.1, 3.3 and 4.1. This README now declares them owned here; those three do not cite it. Which set keeps them is yours to decide.
- `IsHyperbolicWith` and `dist_cayleySimpleGraph` in `Suggested.lean` take name, argument order and, for the first, body from two open Mathlib pull requests (files `Topology/MetricSpace/Hyperbolic.lean`, `Geometry/Group/CayleySimpleGraph.lean`), by design; Mathlib's licence is yours to read.
