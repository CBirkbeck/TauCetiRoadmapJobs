# Review of CATZeroCubeComplexes (pull request #7208 at b7ec817)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no new finding arises from the 29 changed lines. The second statement of rank rigidity in §7.6 now asks for two unbounded factors, says where it departs from Caprace–Sageev, Theorem 6.3, and the deduction of Theorem A is rewritten to match. The previous small correction (the uncited Druțu–Kapovich entry) and format note (section signs in §0.7) are repaired too. There are no small corrections and no format notes; nothing is left for a human to decide beyond the deferred `core = true` line.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §7.6, lines 1146–1151, now reads "either X is a product of two unbounded cube subcomplexes or every hyperplane of X is skewered by a contracting isometry in Γ", with a sentence on what Theorem 6.3 omits.
- C01 — repaired: the Druțu–Kapovich entry is gone from the References, and the key DK18 occurs nowhere in `README.md` or `Suggested.lean`.
- N01 — repaired: §0.7, lines 316–319, now writes "its §6.1", "its §§7.1–7.3" and "its §§8.1–8.2 and 9.1–9.2"; the Conventions say "§0.7 below".
- The earlier small correction on `core = true` — not repaired: deferred (D01).

## Verified sound

Incremental re-review of the 29 lines changed since `22767a3`. Values are computed on the instances named; they are tests, not proofs.

| statement | instances tried | computed on the roadmap's side | compared with | result / change |
|---|---|---|---|---|
| §7.6 rank rigidity, second statement | ℤ on the line; `ℤ²` on the plane; X a point; `X = X × point` | line: no two hyperplanes cross, translation skewers all; plane: line × line; point: no hyperplane; trivial factor is bounded | second alternative; first; second, vacuously; no longer a witness of the first | agree (previous R01 repaired) |
| §7.6 "a factor that is not a single vertex … is unbounded" | `X = X₁ × X₂`, ĥ a hyperplane of X₁; essential action | halfspaces of `ĥ × X₂` are Γ-deep; distance to `ĥ × X₂` equals distance to ĥ in X₁, unbounded | X₁ unbounded; "product without a point factor" equals "two unbounded factors" | agree |
| §7.6 deduction of Theorem A | `Z = Z₁ × Z₂` unbounded, C bounded; `ℤ/2 × ℤ` on the strip | `Y = Z₁ × (Z₂ × C)`, both factors unbounded; strip: Z a line, irreducible, C an edge, translation contracting on Y | Theorem A's first alternative; its second | agree |
| §7.6 against CS11 | Theorem A; Theorem 6.3 and its proof | Theorem A says "two unbounded cube subcomplexes" (CS11 line 107); Theorem 6.3 says "two cube subcomplexes" (line 1337); proof opens with X irreducible (line 1341) | the README's sentence on the omission | agree |
| §0.7 supplier prose | the eleven sections of GromovHyperbolicGroups named | headings 4.1, 4.3, 4.4, 6.1, 7.1–7.3, 8.1, 8.2, 9.1, 9.2 present at its open head with the subjects the prose gives | the `*Needs:*` line of §0.7, unchanged | agree |

The rows of the previous review for the untouched statements stand as in that review, of `22767a3`.

Supplier citations of the two changed sections, read at main or at the open head of the roadmap that adds each:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.7 | GromovHyperbolicGroups §4.1 | yes | yes | ray model |
| 0.7 | GromovHyperbolicGroups §4.3 | yes | yes | boundary extension |
| 0.7 | GromovHyperbolicGroups §4.4 | yes | yes | boundary of a hyperbolic group |
| 0.7 | GromovHyperbolicGroups §6.1 | yes | yes | elements of infinite order |
| 0.7 | GromovHyperbolicGroups §7.1 | yes | yes | convergence action |
| 0.7 | GromovHyperbolicGroups §7.2 | yes | yes | infinite subgroups |
| 0.7 | GromovHyperbolicGroups §7.3 | yes | yes | limit sets of subgroups |
| 0.7 | GromovHyperbolicGroups §8.1 | yes | yes | quasiconvexity |
| 0.7 | GromovHyperbolicGroups §8.2 | yes | yes | intersections and limit sets |
| 0.7 | GromovHyperbolicGroups §9.1 | yes | yes | height |
| 0.7 | GromovHyperbolicGroups §9.2 | yes | yes | finite width, hence finite height |
| 0.7 | CoarseGeometryOfGroupsDictionary §§3.2, 4.1, 4.2, 4.3, 5.1 | yes (five sections) | yes | boundary, bordification, convergence actions |
| 7.6 | CATZeroSpacesPartII §9.4 | yes | yes | cube complexes as CAT(0) spaces |
| 7.6 | CATZeroSpacesPartII §10.1 | yes | yes | classification of isometries |
| 7.6 | CATZeroSpacesPartII §10.2 | yes | yes | axes |
| 7.6 | CATZeroSpacesPartII §12.1 | yes | yes | visual boundary by rays |
| 7.6 | CATZeroSpaces §3.3 | yes | yes | nearest-point projections |

- Source locators read against the text this round: 3 in one source (CS11: Theorem A, Theorem 6.3 with its proof, the definition of irreducible after Lemma 2.5).
- Sample: of the 15 seeded sections only §0.7 falls in the changed passages; its change is the wording of supplier citations, checked in the table above.
- Elaboration: `Suggested.lean` is unchanged since `22767a3` and elaborates with 19 `sorry` warnings and nothing else.
- Automatic checks: all passed. Dependency check: `depcheck: 70 roadmaps, 256 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1089c0262fd1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, PolyhedralAndCubicalComplexesDictionary and GromovHyperbolicGroups being read at their open heads. Section signs: `signs: 0 problem(s)`.
- The pull request: adds the folder only; nothing changed outside it. The description's list of corrected statements names Caprace–Sageev, Theorem 6.3, with the two unbounded factors, so title and description agree with this head; no sentence of them mentions the removed reference.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or adds the same id.
- Filed text: none found.

Overlap check: as in the previous review (read RightAngledArtinGroupsAndSpecialCubeComplexes, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial, PolyhedralAndCubicalComplexesDictionary, RelativelyHyperbolicGroupsAndDehnFilling, CoarseGeometryOfGroupsDictionary, GraphsOfSpaces, FreeGroupsAndLimitGroups); the change adds no object, so the owners stand: cube complexes, links, NPC, hyperplane definitions and Salvetti complexes with PolyhedralAndCubicalComplexesDictionary, the rest of the shared objects with this roadmap, relative bounded packing with RelativelyHyperbolicGroupsAndDehnFilling.

Source independence: changed passages only; 3 passages (the rank rigidity item, the deduction of Theorem A, the prose of §0.7) compared with 1 source (CS11), none shared: the rank rigidity clause now departs from the wording of Theorem 6.3 and the two added sentences have no counterpart in the source. No layer was added, removed or reordered, so the arrangement stands as compared in the previous review (largest share HW; independent).

Research link: Sageev's construction and superconvex cores are inputs to the proofs of virtual specialness of cubulated hyperbolic groups (Agol 2013; Agol–Groves–Manning 2016, Lemma 5.13), and the boundary criterion is Bergeron–Wise 2012, Theorem 1.4; this rests on the README's consumers section and on AGM and Agol as read.

Scope: mainstream mathematics — geometric group theory; Hruska–Wise, Compos. Math. 150 (2014) and Geom. Topol. 13 (2009); Bergeron–Wise, Amer. J. Math. 134 (2012); Caprace–Sageev, GAFA 21 (2011); Nica, AGT 4 (2004); Niblo–Reeves, Geom. Topol. 1 (1997); venues as verified in the previous round from mastheads and publisher records, not fetched again.

## Filed text

Filed text: none found.

## Not verifiable

- none in the changed passages; the items of the previous review (the sources the README marks "not consulted", Haglund's semisimplicity paper and Bergeron–Wise) are untouched by this change.

## Source issues

- **Misprint** in CS11 at Theorem 6.3, printed p. 31: the source says the complex is a product of two cube subcomplexes or every hyperplane is skewered by a contracting isometry; it should say a product of two unbounded (nontrivial) subcomplexes, as its proof assumes irreducibility; affects a stated result.

## For the human reviewers

- none
