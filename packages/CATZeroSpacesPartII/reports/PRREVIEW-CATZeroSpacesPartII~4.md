# Review of CATZeroSpacesPartII (pull request #7160 at ad3b18f)
**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review is the list of downstream consumers, which now names six roadmaps and the sections each cites, and no statement, target or source changed. Five of the six entries agree with the named roadmaps at their open heads; the entry for CubicalHierarchiesAndCombination names sections that roadmap does not state, and the description still names a consumer the README no longer lists. Two small corrections, no format notes, none blocking. Two things are still left for a human: the Bridson–Haefliger text could not be read, and the placement of Layers 10–12.

## C01 — The consumer entry for CubicalHierarchiesAndCombination names mapping cylinders and §13.4, which that roadmap does not state

A reader who follows the entry expects CubicalHierarchiesAndCombination to restate trees of CAT(0) spaces with group actions, and finds nothing. The entry (Downstream consumers, line 1661) reads "states as inputs, from Layers 2, 6, 9 and 13, the metric on graphs of NPC spaces and mapping cylinders (§13.3) and trees of CAT(0) spaces (§13.4)". At its open head that roadmap's §0.10, the one section it says "belongs to CATZeroSpacesPartII, Layers 2, 6, 9 and 13", states four things: the Alexandrov angle (BH I.1.12; §2.1 here), the Cartan–Hadamard theorem (BH II.4.1; §6.3), the cube complex criterion and local isometries of cube complexes (BH II.5.20, Leary C.9; §9.4), and simple local gluing, gluing with a tube and graphs of spaces of curvature at most 0 (BH II.11.6, II.11.13; §13.3). It states no mapping cylinder and no `G`-tree of CAT(0) spaces, and cites neither II.11.18 nor II.11.21.

A wording that matches: "**CubicalHierarchiesAndCombination** states as inputs, from Layers 2, 6, 9 and 13, the Alexandrov angle (§2.1), the Cartan–Hadamard theorem (§6.3), the cube complex criterion (§9.4) and local gluing, tubes and graphs of NPC spaces (§13.3)."

## C02 — The description names right-angled Artin groups as a consumer; the README no longer does, and names three it leaves out

The description says "Roadmaps on CAT(0) cube complexes, cubical hierarchies, cubulated hyperbolic groups and right-angled Artin groups would use its link condition, Cartan–Hadamard theorem and gluing theorems." This head removes the consumer entry on right-angled Artin groups and special cube complexes (RightAngledArtinGroupsAndSpecialCubeComplexes cites this roadmap nowhere at its open head), and adds RelativelyHyperbolicGroupsAndDehnFilling, GeometricallyFiniteKleinianGroups and TamenessAndTheCoveringTheorem. A sentence that fits the head: "CATZeroCubeComplexes, RelativelyHyperbolicGroupsAndDehnFilling, CubulatedHyperbolicGroupsAreVirtuallySpecial, CubicalHierarchiesAndCombination, GeometricallyFiniteKleinianGroups and TamenessAndTheCoveringTheorem use its Cartan–Hadamard theorem, local isometries, cube complex criterion, isometries and gluing theorems."

## Questions for the author

- §7.1 and `IsLocalIsometry.injective_fundamentalGroup_map` assume that Y is a length space of curvature at most 0. My recollection of BH II.4.14 is that Y need only be complete, connected and locally a length space, and that nonpositive curvature of Y is a conclusion. Is the narrower hypothesis intended? I could not read the book. (Carried from the earlier rounds; the passage is unchanged.)

## Previous findings

- The previous report, of `1d111ba`, has no finding, small correction or format note: nothing to account for. Its one question to the author is carried above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.5 Hadamard manifolds, as GeometricallyFiniteKleinianGroups cites it for `ℍ³` | `ℍ³`, κ = −1; flat torus, κ = 0; κ = −1 against κ = 0 | K ≡ −1 ≤ −1, complete, simply connected: CAT(−1), and CAT(0) by §3.3 (D_κ = ∞ both); torus: two geodesics between antipodes, not CAT(0), excluded by simple connectivity | §6.5 gives what the consumer uses | none |
| 13.3 and 13.4, as the consumer entry describes CubicalHierarchiesAndCombination §0.10 | the four items of §0.10 against §§2.1, 6.3, 9.4, 13.3, 13.4 | angle ↔ 2.1; BH II.4.1 ↔ 6.3; BH II.5.20, Leary C.9 ↔ 9.4; BH II.11.6, II.11.13 ↔ 13.3; nothing ↔ 13.4, no mapping cylinder | entry names two things not stated there | C01 |
| consumer entries for the other five roadmaps | every citation of this roadmap at the five open heads | CATZeroCubeComplexes: 7.1, 9.4, 10.1, 10.2, 12.1; RelativelyHyperbolic…: 9.3, 9.4, 10.3, 11.1; Cubulated…: 6.3, 6.4, 7.1, 9.4, 10.2, 10.3, 13.5; Kleinian: 6.5; Tameness: 3.1, 6.3, 6.5 | each list equals the sections the roadmap cites; every id is a heading here with the title the entry gives | none |

The rows for untouched statements stand as in the previous review, of `1d111ba`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | CATZeroCubeComplexes (consumer, no *Needs:*) | yes, at its open head | yes: it cites §§7.1, 9.4, 10.1, 10.2, 12.1 | — |
| Downstream consumers | RelativelyHyperbolicGroupsAndDehnFilling (consumer) | yes, at its open head | yes: §§9.3, 9.4, 10.3, 11.1 in its Layer 12 | — |
| Downstream consumers | CubulatedHyperbolicGroupsAreVirtuallySpecial (consumer) | yes, at its open head | yes: §§6.3, 6.4, 7.1, 9.4, 10.2, 10.3, 13.5 | — |
| Downstream consumers | CubicalHierarchiesAndCombination (consumer) | yes, at its open head | partly: its §0.10 states items of §§2.1, 6.3, 9.4, 13.3, not §13.4 | C01 |
| Downstream consumers | GeometricallyFiniteKleinianGroups (consumer) | yes, at its open head | yes: §6.5 | — |
| Downstream consumers | TamenessAndTheCoveringTheorem (consumer) | yes, at its open head | yes: §§3.1, 6.3, 6.5 | — |

- Source locators checked against text: none; the diff adds no locator, and no sampled target falls in the changed passage.
- Library declarations opened at the pin: none; the diff names no declaration and `Suggested.lean` is unchanged since `1d111ba`.
- Cross-roadmap citations resolved: the six consumer entries, against the 63 lines citing this roadmap at the open heads of the six roadmaps; the README's supplier citations all resolve (on main or at the open heads of the three suppliers the description declares).
- Elaboration: `lake env lean` on `Suggested.lean` gives 23 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 53 roadmaps, 183 edges, 0 problem(s)`; no UPWARD or CYCLE line; the consumer entries make no cycle.
- Section check: `sections: 39 finding(s)`, every one an UNRESOLVED line for LengthSpacesAndPointedLimitsDictionary, PolyhedralAndCubicalComplexesDictionary or GromovHyperbolicGroups, "no roadmap has that name"; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Set aside below.
- Pull request text: one sentence out of date (C02); the rest agrees with the head. Nothing changed outside the folder.
- Overlap check: read PolyhedralAndCubicalComplexesDictionary, CubicalHierarchiesAndCombination, CATZeroCubeComplexes, CubulatedHyperbolicGroupsAreVirtuallySpecial, CoarseGeometryOfGroupsDictionary, CATZeroSpaces, RiemannianGeometry; nothing shared. CubicalHierarchiesAndCombination §0.10 restates four statements and names this roadmap as their owner. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; the 16 added lines are a list of roadmap names and section numbers, compared with 1 source (AKP19), none shared; largest share BH99, 217 of about 260 locators, text and contents page unreadable; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Agol (Doc. Math. 18, 2013), proof of Theorem 3.1, makes `X ∪_Y C_π` an NPC cube orbicomplex by BH II.11.1 and develops it by Haefliger's theorem: Layers 9, 13 and 14 here. Leary (J. Topol. 6, 2013), Appendices A–C, gives the flag and cube criteria in every dimension. Rests on Agol13 lines 181–184 and Leary13 lines 1207–1299.

Scope: mainstream mathematics — headline targets are theorems of Bridson–Haefliger, Grundlehren der mathematischen Wissenschaften, Springer, 1999, and Leary, Journal of Topology 6 (2013), 251–284; both venues verified from the Crossref records of their DOIs. No cited source is the pull request author's.

## Not verifiable

- BH99 (Bridson–Haefliger, Springer): paywalled, as in the earlier rounds. The changed passage cites no locator of it.

Automatic checks set aside as false positives: the section check reports 39 *Needs:* citations of LengthSpacesAndPointedLimitsDictionary, PolyhedralAndCubicalComplexesDictionary and GromovHyperbolicGroups as naming no roadmap, because it reads only this branch's tree; the three are new roadmaps in open pull requests, earlier in the merge order, which the description declares as dependencies, and every cited section exists at their heads. The citation resolver lists `HasCurvatureLE.contractibleSpace_universalCover`, `IsCATSpace.exists_gromovProduct`, `IsCATSpace.hasCurvatureLE` and `IsLocalIsometry.injective_fundamentalGroup_map` as found nowhere, although `Suggested.lean` declares all four.

## Source issues

- none

## For the human reviewers

- Not tested: Bridson–Haefliger carries 217 of about 260 locators, and neither its text nor its contents page could be read. Its wording was not compared with the README.
- Arrangement: Layers 9–13 cite BH II.5, II.6, II.7, II.8, II.11 in that order; no *Needs:* line puts Layers 10–12 before Layer 13. The first round asked to move them; the head keeps the order.
