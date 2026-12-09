# Review of CombinatorialConvexPolytopes (pull request #4859 at 4eecc1c)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no new finding arises. Scope now names RandomTessellations 3.1 as the owner of the Euclidean Euler relation and says how 2.1 differs from it and why it is kept. The changed passages state nothing false, every citation they make resolves, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction (the description still calls EulerianPosetsAndCdIndex an open pull request; it is on main) and two format notes, none blocking. The questions left to the human reviewers are those of the previous review: three sources that could not be read, and the ownership of the Euler relation.

## C01 — The description calls EulerianPosetsAndCdIndex an open pull request; it is on main

"It builds on EulerianPosetsAndCdIndex (an open pull request, declared below)" and the `depends-on` block ("suppliers still open; they merge first", with the supplier ticked) describe an earlier state: `TauCetiRoadmap/EulerianPosetsAndCdIndex/` is on main, with the Conventions bullet "Eulerian", `IsEulerian` and 2.2 `dehnSommerville` exactly as the README cites them. A reader takes the pull request to be held back by a supplier that has merged. Text that would be right: "It builds on EulerianPosetsAndCdIndex (on main)", with the `depends-on` block regenerated or dropped.

## N01 — Two phrases of Scope date the text

"RandomTessellations 3.1, on main, owns …" (line 443) and "OrderAndChainPolytopes 1.1 (an open pull request)" (line 454) will be out of date when either state changes; the sentences read the same without the two phrases.

## N02 — The label [New.] on 2.1 sits beside a named Lean proof of 2.1

Conventions define [New.] as "no Lean proof of it in an outside library is known", while Prior formalization credits `Kalai5.euler_poincare` with the relation for hulls of finite sets in `EuclideanSpace ℝ (Fin d)`. The distinction intended (a proof repository for one theorem is not a library) is made only there; a clause on the label of 2.1, as 3.2 and 3.4 have, would say it at the target.

## Previous findings

- R01 — repaired: "RandomTessellations 3.1, on main, owns the Euler relation for polytopes in `Eucl d` as a prose target … 2.1 is a separate statement, kept because 2.2–2.5 route through it"; the label "Consumers." is gone.
- C01 — repaired: `CombinatoriallyEquivalent` is no longer declared; Conventions keep the notion in prose, "no target here uses the notion".
- C02 — repaired: the predicate is cited as "EulerianPosetsAndCdIndex, Conventions (Eulerian)" in Conventions, Layer 2 Dependencies, the supplier contract and the docstring.
- C03 — repaired: the description says "Three roadmaps state or use these notions without a carrier for them … None of them cites this roadmap."
- N01 — repaired: Conventions has a bullet "Labels." defining [New.] and [Upstreaming.] (see N02).
- N02 — repaired: "restated in `Suggested.lean` because a roadmap's module is not importable" in all three places.
- N03 — repaired: the entry for Pak reads "Theorems 8.1 and 25.3".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Scope: 2.1 specialises to the count of RandomTessellations' `faces K k` | square, cube in `Eucl d`; the empty face | square: `4, 4, 1` on both sides, sum `1`; cube: `8, 12, 6, 1`, `8−12+6−1 = 1`; `∅` excluded on both sides | agree | none |
| Scope: "2.2–2.5 route through" 2.1 | the four `*Needs:*` lines | 2.2: "1.1, 1.3, 2.1"; 2.3: "1.2, 1.3, 2.1"; 2.4: "1.1, 2.1"; 2.5: "1.1, 1.2, 2.1, 2.4" | true | none |
| 2.2 `isEulerian_face` against the supplier's `IsEulerian` on main | segment `∅ < {a}, {b} < P`; triangle | segment: `μ(∅, P) = −(1 − 1 − 1) = 1 = (−1)^2`; triangle: `μ(∅, P) = −(1 − 3 + 3) = −1 = (−1)^3` | holds; the restated predicate equals the supplier's character for character | none |
| Conventions: combinatorial equivalence in prose | square and a parallelogram in another space | both face posets have `1, 4, 4, 1` elements by rank and are order isomorphic | definition as intended; no target uses it, as stated | none |

The rows of the previous review for the untouched statements stand as in that review, of `e4e47fd`: the diff changes no theorem statement and removes one unused definition.

- Cross-roadmap citations resolved at this round: 6 (EulerianPosetsAndCdIndex on main: Conventions bullet "Eulerian", `IsEulerian`, 2.2 `dehnSommerville`, the "Not treated here" quotation; RandomTessellations 3.1 and its Scope on main, with `faces` in its Lean file; IntegralGeometryOfConvexBodies "Beyond this roadmap"; OrderAndChainPolytopes 1.1 at its open head, both quotations). All agree with the text; no roadmap cites this one.
- Source locators: none added or changed by the diff; the removal of Pak's Theorem 25.1 from References leaves both cited theorems (8.1, 25.3) listed.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing is changed outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else; 30 declarations (16 definitions, 14 theorems), as the description says. The elaborated types are those of the previous review less `CombinatoriallyEquivalent`; `IsEulerian` keeps neither `[Fintype P]` nor `[BoundedOrder P]`, as the supplier's declaration does.

Overlap check: read EulerianPosetsAndCdIndex, MobiusFunctionsOfLattices, DelaunayTriangulations, UnimodularTriangulationsAndKnudsenMumfordWaterman, BernsteinKushnirenkoRootCounts and RandomTessellations; shared objects: `IsEulerian` and Dehn–Sommerville for Eulerian posets, owner EulerianPosetsAndCdIndex (cited); the Euler relation for polytopes in `Eucl d`, owner RandomTessellations 3.1 (named in Scope, with 2.1 kept as a stated variant in any finite-dimensional normed space); nothing else shared.

Source independence: changed passages only; 4 changed passages of prose (Conventions "Face lattice" and "Labels", the two Scope paragraphs) compared with 3 sources (Hlineny2016, Gallier2008, Pak2009), none shared; largest share ZieglerDiscGeoI, 12 of 24 citation sites; its text and table of contents could not be read, so contents were not compared with it; no layer added, removed or reordered.

Research link: 3.6 is McMullen's upper bound theorem (McMullen 1970), proved through line shellings (Bruggesser–Mani 1971); 2.2 supplies polytope face lattices to the Eulerian-poset theory (Stanley, Bayer–Billera, Bayer–Klapper) of EulerianPosetsAndCdIndex. Rests on the README's references and Gallier §7.4.

## Not verifiable

- ZieglerDiscGeoI, BruggesserMani1971 and McMullen1970: not readable from a legal place, as in the previous review; no locator into them changed.
- The declaration names and commits quoted from outside Lean repositories in "Prior formalization": no copy was read; the passage is unchanged.

## Source issues

- none

## For the human reviewers

- Not tested: Ziegler's notes carry half the locators (12 of 24 citation sites) and are unpublished preliminary lecture notes on a university course wiki; neither wording nor arrangement was compared with them.
- Licence: the cited copies of Ziegler's notes (FU Berlin wiki) and of Bruggesser–Mani (`journals.msp.org`) are on hosts the sources service could not classify.
- Licence: the README (Scope, "Relation to PaperLib") says `faceRank` and the condition of `IsShelling` coincide in content with definitions of google-deepmind/formal-papers (Apache-2.0); that repository was not read.
- Scope: the Euler relation is now stated twice with one owner each (RandomTessellations 3.1 in `Eucl d` as prose, 2.1 here in general); whether RandomTessellations should instead cite 2.1 is a decision about a roadmap on main.
