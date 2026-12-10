# Review of AnalyticToricGeometryPartII (pull request #4246 at 78e9b88)

**Verdict:** accepted

**Summary.** An incremental re-review of the 21 lines changed since `08eb500`: §0.1 now rests on the pinned Tau Ceti declarations for normal, geometrically integral toric field fibres and for the invariant Weil divisor map, instead of a section added to ShimuraCompactifications. Every declaration the change names exists at the pin with hypotheses that cover a field and a nonempty finite fan, the character-divisor route computes correctly, and the one statement left to prove (the order of χᵘ along D_i) is not yet in the library. There is no finding; four small corrections and four format notes, none blocking. Nothing is left for a human to decide.

## C01 — The scope paragraph lists §0.1's own divisor map among the objects that "are not constructions of this roadmap"

The scope paragraph of `## Scope and ownership` now counts "the map from rays to prime Weil divisors" with the library objects that are not this roadmap's. On `main`, §0.1 has that map as its own item ("Construct the injective homomorphism from integer ray coefficients to the native scheme Weil divisors"), and the pinned `TauCeti/Geometry/Toric/Algebraic/BaseChange/InvariantDivisor.lean` realises exactly it. A reader of the record would conclude that §0.1 was never this roadmap's work. The statement itself is kept in §0.1, so nothing is lost; the smallest change is to drop that clause from the scope list (normality and geometric integrality, which `main` asked of a supplier, can stay there) and to end §0.1 with a line ``*In Tau Ceti:* `TauCeti.Toric.Fan.rayGenericPoint`, `TauCeti.Toric.Fan.invariantWeilDivisor`, `TauCeti.Toric.Fan.invariantWeilDivisor_injective`, `TauCeti.Toric.Fan.mem_range_invariantWeilDivisor_iff` ``.

## C02 — Another open pull request changes the same README and the two heads conflict

Pull request #5304 adds §0.8 and §0.11 to Layer 0 of this roadmap and rewrites lines this change also touches; the two heads do not merge. Neither description says which is rebased on the other. One sentence in the description would settle it (the second to merge rebases; #5304 keeps the field-fibre supplier contract that this change replaces by the library declarations, so its text of §0.1 follows this one).

## C03 — The description does not say that this pull request revises AnalyticToricGeometryPartII

The description's only sentence on this folder is "The toric pairs use Tau Ceti's finite-fan and invariant-divisor declarations, which AnalyticToricGeometryPartII also uses for character divisors." It is true at this head, but a reader does not learn that the README is changed: the declared supplier contract for toric field fibres (asked of ShimuraCompactifications on `main`) is removed and §0.1 is rewritten against the library. A sentence such as "AnalyticToricGeometryPartII §0.1 is revised to use these declarations in place of its field-fibre supplier contract; no section or Lean declaration is added or removed" would be right.

## C04 — Untouched text: six supplier contracts remain declared as "must provide"

Inherited from `main` and not written by this pull request: split-torus divisors, operational Chow groups with finite orbits and ample generic cuts (SchemeAndStackFoundations), perfected cone algebras and homogeneous cone approximation (PerfectoidSpaces), and cup-product pullback along geometric morphisms (ClassicalAdicEtaleCohomology). The repair, for a separate change, is the one made here for field fibres: cite the library where it now has the statement, else state each in its supplier as a new section at the end of the layer whose subject it is and cite that section. For the split-torus contract, the pinned `TauCeti.Toric.Fan.exists_eq_algebraMap_mul_functionFieldCharacter` (in `TauCeti/Geometry/Toric/Algebraic/BaseChange/FunctionField.lean`) already gives the units statement on the toric scheme.

## N01 — Two steps of the new route of §0.1 are already declarations at the pin and could be named

"On the open torus it is a unit" is `TauCeti.Toric.Fan.ord_functionFieldCharacter`, for the rational character `TauCeti.Toric.Fan.functionFieldCharacter` (both in `BaseChange/FunctionField.lean`), and the coefficient vector u ↦ (⟨u,vᵢ⟩)ᵢ is `TauCeti.Toric.Fan.characterDivisor` (`Fan/Divisor/Weights.lean`). Naming them in the `From Tau Ceti` paragraph for §0.1 tells an implementer that only the order at the ray generic points remains.

## N02 — Pointers in the changed lines that are incomplete

The Layer 0 Dependencies paragraph lists ShimuraCompactifications "§0.1 and §§0.4–0.7 …, §0.9 and §§0.16–0.18" but not §0.10, which the `*Needs:*` line of §0.1 now cites for the lattice splitting. In the new `From Tau Ceti` paragraph, `AddSubmonoid.faceIdeal_map` has no file (it is in `TauCeti/Algebra/MonoidAlgebra/Face.lean`) and `BaseChange/InvariantDivisor.lean` is not the full path.

## N03 — Untouched text: locators of the form "SCH12 line 2381" name a place only in a private text extraction

They remain on 78 lines, among them the first paragraph of §0.1 that the change rewrites (the rewritten route sentence has dropped its own). The published locator beside each suffices; drop the line numbers.

## N04 — Untouched text: the two books §0.7 cites are missing from References

§0.7 cites Fulton, *Introduction to Toric Varieties*, and Cox–Little–Schenck, *Toric Varieties*; `## References` lists SCH12, FS94, FS25 and STACKS only.

## Previous findings

The previous review, of `08eb500`, had no finding. Its small corrections and format notes at this head:

- C01 (Dependencies did not name ShimuraCompactifications §0.22) — no longer applies: §0.22 is not cited; the paragraph now names "Tau Ceti toric field-fibre, invariant-divisor and Weil-divisor modules". See N02 for §0.10.
- C02 (two pull requests adding §0.22 to ShimuraCompactifications) — no longer applies: this pull request adds nothing to ShimuraCompactifications.
- C03 (six inherited supplier gaps) — not repaired: C04 above.
- N01 (scope sentence listed the field-fibre extension among required contracts) — repaired: "The cone-algebra, homogeneous-cone, split-torus, operational-Chow, ample-cut and geometric-morphism extensions have the exact required supplier contracts below."
- N02 (private line locators) — not repaired: N03 above.
- N03 (two books missing from References) — not repaired: N04 above.

## Supplier citations of the changed section

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | ShimuraCompactifications §0.1 | yes, on main | yes: the integral face projection | unchanged citation |
| §0.1 | ShimuraCompactifications §§0.4–0.7 | yes, on main | yes: face-complement ideals, stratum quotient algebras, their coefficient change | unchanged citation |
| §0.1 | ShimuraCompactifications §0.10 | yes, on main ("Integral regular coordinates") | yes: for a regular cone of dimension r in rank n, R[P_σ] ≅ R[x₁..x_r, y^±]; a ray with its primitive generator is the case r=1, giving the boundary coordinate and the splitting | new citation |
| §0.1 | ShimuraCompactifications §§0.16–0.18 | yes, on main | yes: finite-fan scheme over any ring, charts, torus action, coefficient change | unchanged citation |

ShimuraCompactifications is unchanged by this pull request at this head; the section 0.22 that the previous head added to it is gone, and no citation of it remains in this folder.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.1: `invariantWeilDivisor` is the injective homomorphism a ↦ Σ aᵢDᵢ over a field | pinned signature; rank 0; zero-cone fan; ℙ¹ | needs domain and Noetherian ring: a field has both; no rays gives source 0 → injective; ℙ¹: (2,0) ≠ (1,0), coefficient 2 at D₊ | holds | none |
| §0.1: range description for invariant divisors | pinned `mem_range_invariantWeilDivisor_iff`; rank 0; ℙ¹ | hypothesis ⊥ ∈ cones holds for a nonempty fan; rank 0: no codimension-one points, range = 0 = all; ℙ¹: [1] not in range, lies in torus | holds | none |
| §0.1: div(χᵘ) has coefficient ⟨u,vᵢ⟩ at ray i (the route) | ℙ¹ with u=1; ray chart with ⟨u,v⟩<0; torus | N=ℤv⊕N′: χᵘ = x^⟨u,v⟩·unit; t: ⟨1,1⟩=1, ⟨1,−1⟩=−1, so D₊−D₋, equal to the Check; negative exponent gives a pole of that order; torus order 0 | holds; not at the pin (only the torus order is) | none |
| "Tau Ceti's normality and geometric integrality instances" | pinned instances; singular cone on (1,0),(1,2); empty fan | normal needs integrally closed domain: field yes; chart k[a,b,c]/(b²−ac) normal; geometric integrality needs nonempty cones: the conventions assume it | holds | none |
| Scope sentence: Tau Ceti has "the map from rays to prime Weil divisors" | pinned `rayGenericPoint`, `rayGenericPoint_injective` | ray ↦ codimension-one point, injective by chart membership (ρ ≤ ρ′ and ρ′ ≤ ρ) | true as a library fact; ownership wording is C01 | C01 |
| Locator on the changed lines: SCH12, §8, Definition/Proposition 8.4, p. 304 | source text | SCH12 line 2381, printed page 304: rays τᵢ, U_τᵢ ≅ 𝔸¹×𝔾_m^(k−1), Dᵢ closure of {0}×𝔾_m^(k−1); sections ⊕ kχᵘ with ⟨u,vᵢ⟩ ≥ −aᵢ | supports §0.1 over a field | none |

The rows of the previous review for untouched statements stand as in that review, of `08eb500`.

- Source locators checked against the text: 1 (SCH12 Definition/Proposition 8.4, p. 304). No target of the seeded sample lies in or depends on the changed passages.
- Library declarations opened at the pin, 12: `isNormalScheme_finiteFanScheme`, `geometricallyIntegral_finiteFanSchemeToSpec` (`BaseChange/FieldFibres.lean`); `rayGenericPoint`, `rayGenericPoint_injective`, `invariantWeilDivisor`, its two coefficient lemmas, `invariantWeilDivisor_injective`, `mem_range_invariantWeilDivisor_iff` (`BaseChange/InvariantDivisor.lean`); `isPullback_finiteFanSchemeMap` (`BaseChange/Fan.lean`); `AddSubmonoid.faceIdeal_map` (`Algebra/MonoidAlgebra/Face.lean`); `ord_functionFieldCharacter` (`BaseChange/FunctionField.lean`). All exist under the names the README gives.
- Duplication: no declaration at the pin gives the order of a character at a ray generic point (searched `ord` with `rayGenericPoint`, and uses of `functionFieldCharacter`), so the remaining target of §0.1 is no duplicate.
- Record against the merge base `52ce718`: 7 layers, none removed, retitled or added; the four API bullets of §0.1 became three prose sentences with the same four statements.
- Cross-roadmap citations resolved: 4 (table above). Changes outside the four folders named for this pull request: none.
- Elaboration of `Suggested.lean`: one warning, the `sorry` at line 66; no declaration changed. Automatic checks: all pass; the bare `import Mathlib` is noted, not raised.
- Dependency check output: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Overlaps: #4628 and #4629 merge cleanly with this head; #5304 conflicts in this README (C02); no cited id is dropped by an open pull request.

Overlap check: read AnalyticToricGeometry (completed), DeligneWeightsAndPurityPartII, PerfectoidShimuraVarieties; the object the change touches, toric field fibres with their invariant Weil divisors, is in the pinned Tau Ceti and realises §0.1 of this roadmap; the three others own none of it.

Source independence: changed passages only; 3 passages compared with 1 source (SCH12 at Definition/Proposition 8.4), none shared; largest share SCH12, as in the roadmap on main; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 3–6 are the toric tilting comparison, torsion cohomology and approximation theorems of Scholze 2012 (§8, Theorem 8.5 to Corollary 8.8), used there for weight–monodromy of complete intersections and consumed by DeligneWeightsAndPurityPartII. Rests on the README's summary and References.

## Not verifiable

- Fulton, *Introduction to Toric Varieties*, and Cox–Little–Schenck, *Toric Varieties* (§0.7, untouched; also cited in the library files' docstrings): commercial books, not in the roadmap's source manifest, not opened.
- The description's paragraphs on LogCalabiYauPairs, K3Surfaces and NeronModelsAndSemistableAbelianVarietiesPartII §6.4: each belongs to that folder's review.

## Source issues

- none

## For the human reviewers

- none
