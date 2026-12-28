# Review of GeometricTopology (pull request #6794 at 175b610)
**Verdict:** accepted

**Summary.** An incremental re-review of the 27 lines changed since `b8c1963`: the two comparison targets added to §1.7.3, the transport sentence and the maximal-marking relation list of §9.3.8, and the Layer 9 Dependencies sentence. The three remarks of the previous review are repaired, and the two new comparisons (rays against first jets, boundary-pointwise against base-point-fixed diffeomorphisms) were recomputed and hold as stated. Accepted: no finding; one small correction and no format note, not blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The group that §9.3.8 calls base-point-preserving is the pure mapping class group of the source, not its full group, and the new sentence does not say so

The sentence added to the first paragraph of §9.3.8 (README line 9935) reads "Mapping-class transport uses the base-point-preserving group; it is related to the boundary-pointwise group of §1.7.2 only through the isotopy-class bijection proved in §1.7.3." The bijection of §1.7.3 is stated, correctly, for diffeomorphisms "fixing one base point on each boundary circle". The source's group is larger: in Bakalov–Kirillov, Definition 2.1, a morphism carries marked points to marked points and so may permute the boundary circles, and Definition 2.2 separates the group `Γ(Σ)` of all such classes from its pure subgroup `PΓ(Σ)` of those acting trivially on the set of boundary components. The bijection of §1.7.3 reaches `PΓ(Σ)` only. On the pair of pants the boundary-pointwise group and `PΓ` are both `ℤ³` (the three boundary twists), while `Γ/PΓ` is the symmetric group on the three circles. A reader who takes "base-point-preserving" in the source's sense would read the sentence as identifying `Γ(Σ)` with the group of §1.7.2, which fails there; and the parameterizations of a genus-zero surface by the standard sphere form a torsor over the full `Γ` (the source, after Definition 2.2), not over the pure group.

The smallest change: say which group is meant, for instance "the group fixing each boundary base point (the source's pure group `PΓ`) is identified with the boundary-pointwise group of §1.7.2 by the bijection of §1.7.3; the source's full group `Γ`, which may permute boundary circles, extends it by the permutations of boundary components it realises".

## Previous findings

- C01 — repaired: §1.7.3 now reads "Prove that the inclusion of the diffeomorphisms fixing the boundary pointwise into those fixing one base point on each boundary circle induces a bijection on isotopy classes", with the ray/jet comparison likewise. The repair's sentence in §9.3.8 is C01 above.
- C02 — repaired: §9.3.8 asks for "the complete relation list that Bakalov–Kirillov §5 imposes before Theorem 5.1 … The pentagon, triangle and hexagon relations belong to that list but do not exhaust it."
- N01 — repaired: "Section 9.3.8 needs Layers 1.7, 1.7.2–1.7.3, 9.3 and 11.2.1 and Tau Ceti's native fundamental-groupoid/van Kampen APIs", the inputs of the section's Needs line.

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| §1.7.3: linear maps of the tangent plane preserving orientation and a ray form a contractible group | ray `ℝ₊e₁` | maps `[[a, b], [0, d]]`, `a > 0`, `d > 0`: the set `ℝ₊ × ℝ × ℝ₊`, convex | holds | none |
| §1.7.3: ray-preserving against first-jet-fixed isotopy classes | `S²` one point; `T²` one point | fibre sequence over the contractible group above: `π₀` bijective. `S²`: both trivial. `T²`: both the braid group `B₃`, twist `Δ⁴` central of infinite order | holds | none |
| §1.7.3: boundary-pointwise against base-point-fixed isotopy classes | annulus; pair of pants; disc | `Diff⁺(S¹, pt)` = increasing maps of an interval with matching end jets, convex. Annulus: `ℤ`, `ℤ`. Pants: `ℤ³`, `ℤ³`. Disc: trivial, trivial | holds | none |
| §9.3.8: transport by "the base-point-preserving group" | pair of pants, source's `Γ` and `PΓ` | `PΓ = ℤ³` = boundary-pointwise group; `Γ/PΓ = S₃`; bijection of §1.7.3 covers `PΓ` only | true for the group §1.7.3 defines; unclear against the source | C01 |
| §9.3.8: relation list of the maximal complex | Bakalov–Kirillov §5, the list before Theorem 5.1 | twelve entries: weak associativity, symmetry of F, rotation, disjoint union, cylinder, pentagon, two hexagons, self-duality `A² = id`, triangle, Dehn twist, `g=1,n=1`, `g=1,n=2`; README names three as members, asks for all | holds | none |
| Layer 9 Dependencies sentence for §9.3.8 | against the Needs line of §9.3.8 | sentence: 1.7, 1.7.2–1.7.3, 9.3, 11.2.1; Needs line: §§1.7, 1.7.2–1.7.3, 9.3, 11.2.1 | agree | none |

The rows of the previous review for untouched statements stand as in that review, of `b8c1963`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7.3 | no other roadmap (own §§1.1, 1.7, 1.7.2, 3.3, 11.2.1; Mathlib) | — | — | Needs line unchanged |
| 9.3.8 | no other roadmap (own §§1.7, 1.7.2–1.7.3, 9.3, 11.2.1; Mathlib; Tau Ceti) | — | — | Needs line unchanged |

- Source locators checked against the text: 4 in Bakalov–Kirillov (Definitions 2.1 and 2.2, §5 before Theorem 5.1, Theorem 5.1), all at the cited numbers. The seeded sample falls outside the changed passages.
- Library declarations opened: none; the change touches no Lean statement and cites no new declaration.
- Cross-roadmap citations resolved: none added. The consumer's two changed sentences in `TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/README.md` cite §§1.7.3 and 9.3.8, which state the comparisons they name.
- Record kept: no heading, layer or Lean declaration removed since the merge base; the only lines of the base README that change are the two Dependencies lines, each by an appended sentence.
- Fingerprints: 54 units of this folder recorded `editorial` and read so; 52 change through the Dependencies paragraphs alone and the two layer units through added sections and appended sentences; no statement, hypothesis or id of the base changes. The classification is right.
- Automatic checks: all passed. Dependency check: `depcheck: 168 roadmaps, 1157 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: exit 0, 40 `sorry` warnings, nothing else.
- Other changes of the pull request: only the other roadmap folders it owns and its fingerprint record; `core = true` present. The description's paragraph on this repair agrees with the head.
- Filed text: none found.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs, SurfacesInFourManifolds; nothing shared. The change adds no object; ownership stands as in the previous review.

Source independence: changed passages only; 4 passages compared with 1 source (Bakalov–Kirillov), none shared; largest share of the added locators Bakalov–Kirillov, 15 of 23; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Andersen–Ueno (2012) use sewing of marked surfaces to show modular functors are determined by genus-zero data; Bakalov–Kirillov (2000), Main Theorems 4.9 and 4.24, give the simple connectivity of the marking complex behind that coherence; Andersen–Petersen (2017) construct modular functors from modular tensor categories. Rests on the sources read and the consumer entry of the README.

Scope: mainstream mathematics — surface topology: Bakalov–Kirillov, Transformation Groups 5 (2000), verified at [Springer](https://link.springer.com/article/10.1007/BF01679714); Andersen–Ueno, Quantum Topology 3 (2012), verified at [EMS](https://ems.press/content/serial-article-files/36768); Andersen–Petersen, Travaux Mathématiques 25 (2017), verified from the [published article's title page](https://findresearcher.sdu.dk/ws/portalfiles/portal/156239854/JEA_W.E.Petersen.pdf). No source author matches jcguu95; native manifolds and homology supply the starting objects.

## Filed text

Filed text: none found.

## Not verifiable

- The fifteen targets of the seeded sample (1.5, 2.1, 3.2, 3.4, 4.2.8, 4.4.5, 4.5.5, 4.6, 4.6.6, 4.7.3, 4.9, 5.4.1, 9.1.2, 9.1.3, 11.1a) all lie in text the change neither touches nor affects; they were not checked again.
- Another open pull request, the one adding ScalarCurvatureAndHyperbolicVolume, is reported to conflict with this one in `TauCetiRoadmap/GeometricTopology/README.md`; its head was not available to read, so neither the conflict nor the order of the two was checked.

## Source issues

- **Error** in AP16 at Proposition 5.1.1, printed pp. 11–12 (arXiv v2): the source says the collapse map from the blown-up surface with boundary to the closed surface is an isomorphism on homology; it should be onto on first homology with kernel the boundary classes, an isomorphism only with at most one point per component; affects a stated result.

## For the human reviewers

- none
