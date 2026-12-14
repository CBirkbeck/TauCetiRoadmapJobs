# Review of InverseGaloisAndArithmeticFundamentalGroupsPartII (pull request #5314 at 28c861e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `c153c4a`, so this round read the pull request's title and description against the head and re-checked the supplier sections this roadmap cites in GeometricTopology, which changed outside the folder. Every sentence of the description about this folder agrees with the head, and the previous correction on the unstated locator rewrite is repaired by a new bullet under "Notes for review". No finding; two small corrections remain, both on untouched text and both carried from the previous review, and no format notes. Nothing is left for the human reviewers.

## C01 — Untouched text: four supplier gaps declared on main remain

`gap:reductive-salvetti-homotopy-type` (ReductiveGroups Layer 11B), `gap:algtop-borel-construction` (AlgebraicTopology Layer 5), `gap:geomtop-arc-isotopy-extension` (GeometricTopology §3.3) and `gap:dga-graded-tor-spectral-sequences` (DGAInfinity Layer 5) are still open contracts (the four paragraphs "What … must provide" of the supplier contracts, lines 1866, 1906, 1940 and 1962). Each would be stated in its supplier as a new section at the end of the named layer, or here if it is special to this roadmap, and cited in place of the token. The description says that the second stays as it is and why the third is kept.

## C02 — Untouched text: three passages describe a §5.16 of ArithmeticStatisticsPartVIII that it does not have

"Downstream consumers" (line 1549) says that ArithmeticStatisticsPartVIII takes the étale Betti bound "from its own §5.16 (*Uniform Betti numbers of Hurwitz schemes*)"; "Scope and ownership" (lines 1647–1653) says that its §5.16 states the component-ring stability, the graded `Tor` spectral sequences, the K-complex bound, the arc spectral sequence and the stability theorems, and that "it imports nothing from this roadmap"; the DGAInfinity contract (lines 1969–1971) says that its §5.16 states the same spectral sequences. On `main`, ArithmeticStatisticsPartVIII §5.16 is "Top-degree traces and the uniform trace estimate", and that README takes the uniform étale Betti bound from §5.3 of this roadmap.

The three passages would say instead that ArithmeticStatisticsPartVIII consumes §0.2 and §5.3 of this roadmap and states none of its theorems. This is for a separate pull request: the change under review does not touch these lines.

## Previous findings

The review of `c153c4a` had no finding; its three small corrections are accounted for.

- C01 (description silent on the locator rewrite) — repaired: the description's note "Source locators in InverseGaloisAndArithmeticFundamentalGroupsPartII" says each line locator "now gives the source's own numbering or printed page instead … No statement changes."
- C02 (four inherited gaps) — not repaired (untouched text): C01 above.
- C03 (ArithmeticStatisticsPartVIII §5.16) — not repaired (untouched text): C02 above; line 1549 still reads "from its own §5.16 (*Uniform Betti numbers of Hurwitz schemes*)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.1 against GeometricTopology §3.12, §3.13 at this head | `n = 1`, `n = 2` marked points | `Diff(D, ∂D)` weakly contractible gives `π₀ Diff(D, P; ∂D) ≅ π₁ UConf_n`: trivial for `n = 1`, `ℤ` for `n = 2`; `B_1 = 1`, `B_2 = ℤ` | agrees; §§3.12, 3.13 untouched since `c153c4a` | none |
| Arc contract (supplier contracts, line 1940) against the description's note | derivative `[[1, a], [0, b]]`, `b > 0`, at a point of `∂F` | direction of angle `θ` goes to `cot θ′ = (cot θ + a)/b`: one affine map, two parameters, three arcs not independent | description and contract agree | none |
| Description: gaps of this folder converted | tokens removed against `main` | 4 removed (two on GeometricTopology → §§3.12, 3.13; two on AlgebraicTopology → §§5.10, 8.21); 4 kept | agrees with the "New units" table and the "not closed" table | none |
| Description: §2.1, fat realization, §2.6, `Suggested.lean` notes | the diff against `main` | "weak homotopy equivalence" replaced by weak contractibility in the route and one Check; `TauCeti.fatRealization.skeleton` named; "Two steps are proved here"; `LinearEquiv.coe_toLinearMap` | agrees | none |
| Description: locator note | README and `Suggested.lean` searched for "line(s) N" | 0 occurrences; "the notation after Lemma 4.5" at §1.2, "pp. 621, 624" at §2.1 | agrees | none |
| Title and scope of change | folder diff against `main` | 349 lines, 0 headings, 0 layers, 0 declarations added or removed; the roadmap is revised, not added | description states no removal and none exists | none |
| `Suggested.lean` | elaboration at this head | exit 0; warnings: `sorry` at two declarations only | holds | none |

The rows for all other statements stand as in the previous review, of `c153c4a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GeometricTopology §3.12, §3.13 | yes | yes | headings present at this head; no hunk of the change since `c153c4a` touches them |
| 2.1, 2.2, 2.5, 2.6 | GeometricTopology §3.3, §1.7.2 | yes | yes, except arc systems | headings present, untouched; arc isotopy extension is the inherited gap, C01 |
| 2.6, 3.2, 3.4 | AlgebraicTopology §8.21, §5.10 | yes | yes | AlgebraicTopology unchanged since `c153c4a` |

- Changes since `c153c4a`: none in the folder; outside it, GeometricTopology (README, `Suggested.lean`) and GeneralAlgebraicKTheoryPartII (README). The GeometricTopology hunks concern the Kirby–Siebenmann theorem, the torus trick, TOP/PL and one Check of 4.5.1; this roadmap cites none of them (no mention of GeometricTopology, Part II, Kirby–Siebenmann or the torus trick in its README or Lean file) and does not cite GeneralAlgebraicKTheoryPartII.
- Description read in full as it stands on the pull request (30,446 characters), including the part after the notes on GeometricTopology; 12 passages name this folder, each compared with the head.
- Library declarations opened at the pin: `IsCombinatorialManifold.notMem_manifoldBoundary_iff` (`TauCeti/AlgebraicTopology/SimplicialComplex/CombinatorialManifold/Boundary.lean`), `TauCeti.fatRealization.skeleton` (`TauCeti/AlgebraicTopology/FatRealization/Skeleton.lean`).
- Cross-roadmap citations resolved: the rows above; the six supplier roadmaps this README names are on `main`; no citation and no Lean name of the README is found nowhere.
- Automatic checks: all passed on this head; the four inherited gaps are C01; the whole-Mathlib import is a note, not a remark. None set aside.
- Elaboration: exit 0, `sorry` the only warning (two declarations).
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Against `main` the pull request changes nothing outside its own ten folders.
- The seeded sample falls in no changed passage (the folder's diff is empty); its sections were read at their locators in the previous review.

Overlap check: read SurfaceBundlesAndMappingClassGroupsOfSpheres, InverseGaloisAndArithmeticFundamentalGroups, GeometricTopology and TeichmullerGeometry, as in the previous review. One shared object, unchanged: the isomorphism of the braid group with the mapping class group of the marked disc, owned by this roadmap's §2.1 on main; SurfaceBundlesAndMappingClassGroupsOfSpheres owes the citation. One tree-wide open pull request also changes this README and merges cleanly with this head; the description's merge-order block names it.

Source independence: changed passages only; the folder's diff since `c153c4a` is empty, so 0 passages were compared; largest share EVW16, 66 of 88 source-key citations, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–4 build the arc resolution, its spectral sequence and the homological stability theorem for Hurwitz spaces of Ellenberg–Venkatesh–Westerland (2016), used for Cohen–Lenstra-type counts over function fields; the arc-complex connectivity is Hatcher–Wahl's (2010). Rests on the README's summary and on EVW16 §§4–6 and HW10 §7 as read.

## Not verifiable

- PAL60, Theorem A, in §2.1: settled as uncertified; cited by its locator alone.
- The description's counts for the whole pull request (19 new units, 17 citations, 33 requests of which 10 not closed): only the part that concerns this folder was checked; the other folders have reviews of their own.

## Source issues

- none

## For the human reviewers

- none
