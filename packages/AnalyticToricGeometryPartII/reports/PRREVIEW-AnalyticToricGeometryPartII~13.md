# Review of AnalyticToricGeometryPartII (pull request #4246 at 82a4d3a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `78e9b88`: the route of §0.1 now names the pinned order-zero theorem for characters on the torus, the `From Tau Ceti` paragraph names the rational character, its order theorem and the coefficient vector with their files, the Layer 0 Dependencies list ShimuraCompactifications §0.10, and the scope paragraph no longer disowns §0.1's divisor map. Every declaration and section the change names exists where it is cited and states what is used. There is no finding; two small corrections and two format notes, all carried from the previous review and none blocking. Nothing is left for a human to decide.

## C01 — Another open pull request changes the same README and the two heads conflict

Pull request #5304 adds sections to Layer 0 of this roadmap and rewrites lines this change also touches; the two heads still do not merge, and neither description says which is rebased on the other. One sentence in the description would settle it (the second to merge rebases; #5304 keeps the field-fibre supplier contract that this change replaces by library declarations, so its text of §0.1 follows this one).

## C02 — Untouched text: six supplier contracts remain declared as "must provide"

Inherited from `main` and not written by this pull request: split-torus divisors, operational Chow groups with finite orbits and ample generic cuts (SchemeAndStackFoundations), perfected cone algebras and homogeneous cone approximation (PerfectoidSpaces), and cup-product pullback along geometric morphisms (ClassicalAdicEtaleCohomology). The changed Dependencies line of Layer 0 still carries `gap:split-torus-divisors`. The repair, for a separate change, is the one made here for field fibres: cite the library where it now has the statement, else state each in its supplier as a new section at the end of the layer whose subject it is and cite that section.

## N01 — Untouched text: locators of the form "SCH12 line 2381" name a place only in a private text extraction

The first paragraph of §0.1 has dropped its own; they remain on some 79 other lines. The published locator beside each suffices.

## N02 — Untouched text: the two books §0.7 cites are missing from References

§0.7 cites Fulton, *Introduction to Toric Varieties*, and Cox–Little–Schenck, *Toric Varieties*; `## References` lists SCH12, FS94, FS25 and STACKS only.

## Previous findings

The previous review, of `78e9b88`, had no finding. Its small corrections and format notes at this head:

- C01 (scope paragraph disowned §0.1's divisor map) — repaired: the list now reads "the normality and geometric integrality of toric field fibres; its native adic-space category"; §0.1 itself names `TauCeti.Toric.Fan.invariantWeilDivisor`.
- C02 (conflict with #5304, no stated order) — not repaired: C01 above.
- C03 (description did not say the folder is revised) — repaired: "The accompanying revision to AnalyticToricGeometryPartII §0.1 uses those declarations for the character-divisor formula on the toric scheme."
- C04 (six inherited supplier gaps) — not repaired: C02 above.
- N01 (two route steps not named) — repaired: "On the open torus its order is zero by `TauCeti.Toric.Fan.ord_functionFieldCharacter`"; the contracts paragraph names `functionFieldCharacter` and `characterDivisor` with files.
- N02 (incomplete pointers) — repaired: "§§0.9–0.10 and §§0.16–0.18"; `AddSubmonoid.faceIdeal_map` in `TauCeti/Algebra/MonoidAlgebra/Face.lean`; the full path of `InvariantDivisor.lean`.
- N03 (private line locators) — partly repaired: gone from §0.1's first paragraph, kept elsewhere; N01 above.
- N04 (two books missing from References) — not repaired: N02 above.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | ShimuraCompactifications §0.1 | yes, on main ("The integral face projection") | yes | unchanged citation |
| §0.1 | ShimuraCompactifications §§0.4–0.7 | yes, on main | yes: face-complement ideal, stratum quotient algebra, both coefficient changes | unchanged citation |
| §0.1 | ShimuraCompactifications §0.10 | yes, on main ("Integral regular coordinates") | yes: a ray chart is the case r=1, giving the boundary coordinate and the splitting | unchanged citation |
| §0.1 | ShimuraCompactifications §§0.16–0.18 | yes, on main | yes: toric schemes over any ring, relative maps, integral boundary | unchanged citation |
| Layer 0 Dependencies | ShimuraCompactifications §§0.9–0.10 | yes, on main ("Face charts are open subschemes", "Integral regular coordinates") | yes | §0.10 added by this change, matching the `*Needs:*` line of §0.1 |
| Layer 0 Dependencies | SchemeAndStackFoundations §3.4 | yes, on main ("Picard groups: divisor classes, excision, Picard groupoids") | divisor excision and Picard interfaces yes; the split-torus statement is the inherited contract of C02 | unchanged citation |
| Layer 0 Dependencies | AdicSpacesPartIII R2.2, R2.10 | yes, on main | as in the previous review | unchanged citation |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.1 route: "On the open torus its order is zero by `ord_functionFieldCharacter`" | pinned statement; field k; ℙ¹ with u=1; zero-cone fan | needs Noetherian R and ⊥ ∈ cones: a field and a nonempty fan give both; conclusion ord χᵐ x = 0 for x in the ⊥-chart; t on 𝔾_m: order 0 | holds | none |
| §0.1: div(χᵘ) has coefficient ⟨u,vᵢ⟩ at ray i, with `characterDivisor` as the coefficient vector | pinned `characterDivisor_apply`; ℙ¹, u=1; u=0 | library value u(primitive generator): ⟨1,1⟩=1, ⟨1,−1⟩=−1, i.e. D₊−D₋ as in the Check; u=0 gives 0 = div(1) | agrees; the order at ray points is still the target | none |
| Scope sentence: Tau Ceti has normality and geometric integrality of toric field fibres | pinned `isNormalScheme_finiteFanScheme`, `geometricallyIntegral_finiteFanSchemeToSpec` | both present in `BaseChange/FieldFibres.lean`; the clause on the ray map is gone | true | none |

The rows of the previous review for untouched statements stand as in that review, of `78e9b88`.

- Source locators checked against the text: 0 new; the one locator on the changed lines (SCH12, Definition/Proposition 8.4, p. 304) is unchanged and was read by the previous review. No target of the seeded sample lies in or depends on the changed passages.
- Library declarations opened at the pin, 6: `functionFieldCharacter`, `ord_functionFieldCharacter` (`TauCeti/Geometry/Toric/Algebraic/BaseChange/FunctionField.lean`); `characterDivisor`, `characterDivisor_apply` (`TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/Weights.lean`); `AddSubmonoid.faceIdeal_map` (`TauCeti/Algebra/MonoidAlgebra/Face.lean`); `isPullback_finiteFanSchemeMap` (`TauCeti/Geometry/Toric/Algebraic/BaseChange/Fan.lean`). The file `BaseChange/InvariantDivisor.lean` exists under the full path now given.
- Cross-roadmap citations resolved: 7 rows above, all on main. Record against the merge base: no layer or heading removed, retitled or added; no Lean declaration changed.
- Pull request text: the title is unchanged; the description now states the revision of §0.1; nothing in it is contradicted by this head for this folder. Changes outside the four folders named for this pull request: none.
- Elaboration of `Suggested.lean`: one warning, the `sorry` at line 66. Automatic checks: all pass; the bare `import Mathlib` is noted, not raised.
- Dependency check output: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Overlaps: #4628 and #4629 merge cleanly with this head; #5304 conflicts in this README (C01); no cited id is dropped by an open pull request, none is defined only by an open revision.

Overlap check: read AnalyticToricGeometry (completed), DeligneWeightsAndPurityPartII, PerfectoidShimuraVarieties; the objects the change touches, the rational character and its order on a toric field fibre, are in the pinned Tau Ceti and serve §0.1 of this roadmap; the three others own none of them.

Source independence: changed passages only; 2 passages compared with 1 source (SCH12 at Definition/Proposition 8.4), none shared; largest share SCH12, as in the roadmap on main; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 3–6 are the toric tilting comparison, torsion cohomology and approximation theorems of Scholze 2012 (§8, Theorem 8.5 to Corollary 8.8), used there for weight–monodromy of complete intersections and consumed by DeligneWeightsAndPurityPartII. Rests on the README's summary and References.

## Not verifiable

- Fulton, *Introduction to Toric Varieties*, and Cox–Little–Schenck, *Toric Varieties* (§0.7, untouched): commercial books, not in the roadmap's source manifest, not opened.
- The description's paragraphs on LogCalabiYauPairs, K3Surfaces and NeronModelsAndSemistableAbelianVarietiesPartII §6.4: each belongs to that folder's review.

## Source issues

- none

## For the human reviewers

- none
