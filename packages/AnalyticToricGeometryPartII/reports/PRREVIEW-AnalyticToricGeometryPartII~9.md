# Review of AnalyticToricGeometryPartII (pull request #4246 at 08eb500)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `52ce718`. The change replaces the declared supplier gap for normal, geometrically integral toric field fibres by a citation of the new ShimuraCompactifications §0.22 in the route and `*Needs:*` line of §0.1 and in the supplier contract; the cited section was read and states what §0.1 uses, with hypotheses that cover it, and the dependency direction, the elaboration and the pull request's description were checked against the head. There is no finding; three small corrections and three format notes, none blocking (one correction and two notes concern untouched text). Nothing is left for a human to decide.

## C01 — The Layer 0 Dependencies paragraph does not name ShimuraCompactifications §0.22, which §0.1 now needs

A reader who takes the layer's supplier list from its Dependencies paragraph (README line 185) gets "ShimuraCompactifications §0.1 and §§0.4–0.7 …, §0.9 and §§0.16–0.18" and misses the section the change makes §0.1 depend on (line 59: "§§0.16–0.18 and §0.22"). Add "and §0.22 (normal, geometrically integral field fibres and prime ray divisors)" after "§§0.16–0.18" in that paragraph.

## C02 — Another open pull request adds a different section under the id ShimuraCompactifications §0.22

Pull request #5133 adds to the same layer of ShimuraCompactifications a section 0.22 "Formal series on a monoid with finite decompositions" (and a 0.23), while this pull request adds 0.22 "Normality and prime boundary divisors over a field", cited here at README lines 41, 59 and 729. The second to merge renumbers its addition and its citations; if that is this one, the three citations of §0.22 in this folder follow the new id. The description would say so in one sentence.

## C03 — Untouched text: six supplier gaps remain declared (README lines 124, 164, 185, 282, 362, 386, 525, 533, 621, 637, 671, 679 and the contracts at 743–777)

The change closes the field-fibre gap; the README on `main` already carried six others, which this pull request did not write: split-torus divisors and operational Chow groups with finite orbits and ample generic cuts (SchemeAndStackFoundations), perfected cone algebras and homogeneous cone approximation (PerfectoidSpaces), and cup-product pullback along geometric morphisms (ClassicalAdicEtaleCohomology). The repair, for a separate pull request, is the one made here for the first: state each in its supplier as a new section at the end of the layer whose subject it is, and cite that section; or state it in this roadmap if it is special to it.

## N01 — The scope paragraph still lists the field-fibre extension among those with "required supplier contracts"

README line 697: "The field-fibre, cone-algebra, homogeneous-cone, split-torus, operational-Chow, ample-cut and geometric-morphism extensions have the exact required supplier contracts below." After the change the field-fibre statement is a section of ShimuraCompactifications like §0.16; the sentence would read better with "field-fibre" moved to the preceding list of supplier sections ("… ShimuraCompactifications §0.9, §§0.16–0.18 and §0.22").

## N02 — Untouched text: locators of the form "SCH12 line 2381" name a place only in a private text extraction

They occur throughout the README (on 82 lines, among them in the route sentence of §0.1 that the change rewrites, line 41) beside the published locator, which suffices: "SCH12, §8, Definition/Proposition 8.4, p. 304" was checked and is right. A reader holding the article cannot use the line numbers; drop them and keep the theorem and page.

## N03 — Untouched text: the two books §0.7 cites are missing from References

README line 168 cites Fulton, *Introduction to Toric Varieties*, §3.1, and Cox–Little–Schenck, *Toric Varieties*, Theorem 3.2.6; `## References` (line 783) lists SCH12, FS94, FS25 and STACKS only. Add the two entries with publisher and year.

## Previous findings

The previous AI review of this folder read another pull request's head and had no finding and no small correction. Its one format note (the two books missing from References) is not repaired and lies in untouched text; it is N03 above.

## Supplier citations of the changed section

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | ShimuraCompactifications §0.1 | yes, on main (README line 152) | yes: the integral face projection | unchanged citation |
| §0.1 | ShimuraCompactifications §§0.4–0.7 | yes, on main (lines 210, 226, 247, 262) | yes: face-complement ideal, stratum quotient algebra, both coefficient changes | unchanged citation |
| §0.1 | ShimuraCompactifications §0.16 | yes, on main (line 497) | yes: finite rational fan, any commutative ring, charts, torus action, coefficient change | unchanged citation |
| §0.1 | ShimuraCompactifications §§0.16–0.18 | yes, on main (lines 497, 524, 548) | yes: as above, support criterion, integral boundary | unchanged citation |
| §0.1 | ShimuraCompactifications §0.22 | yes, added by this pull request at the end of Layer 0 (line 640) | yes: field k, nonempty finite rational fan (salient cones by that roadmap's conventions, line 91); X normal and geometrically integral, D_ρ prime, rays → codimension-one points injective, compatible with field extension | its own needs 0.4–0.5, 0.7, 0.9–0.11, 0.16 all exist; the pinned `TauCeti.Toric.isIntegrallyClosed_addMonoidAlgebra_dualSemigroup` already gives the chart rings integrally closed over a field, the rest is not at the pin |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.1 (route changed): a ↦ Σ aᵢDᵢ is an injective homomorphism into Weil divisors of XΣ,k | zero-cone fan; ℙ¹; first quadrant of ℤ²; cone on (1,0),(1,2); k = 𝔽_p(t) | no rays, source 0; D₊, D₋ at 0, ∞, div(t)=D₊−D₋; generic points (x)≠(y) though axes meet; chart k[a,b,c]/(b²−ac) normal, 2 prime ray divisors; k′[P] stays a domain | holds; §0.22 covers each use | none |
| ShimuraCompactifications §0.22 as cited: normal, geometrically integral, D_ρ prime, distinct generic points | rank 0; zero cone (no rays); ray chart; ρ≠ρ′; non-field ℤ/4 | Spec k; intersection over no rays is k[M], normal; k[x,y^±] with D=(x), height 1; U_ρ∩U_ρ′=torus contains neither generic point; ℤ/4 excluded by "field" | holds; hypotheses equal §0.1's | none |
| Contract sentence (line 729): "§0.22 supplies normality, geometric integrality, and the prime ray orbit closures with distinct codimension-one points over a field, compatibly with field extension" | clause by clause against §0.22 | 5 clauses, each stated in §0.22's first paragraph; removed gap text asked for the same 5, for every nonempty finite rational fan | agrees | none |
| Locator on the changed line: SCH12, §8, Definition/Proposition 8.4, p. 304 | source text at its locator | SCH12 line 2381, printed page 304: rays τᵢ, U_τᵢ ≅ 𝔸¹×𝔾_m^(k−1), Dᵢ closure of {0}×𝔾_m^(k−1), sections ⊕ kχᵘ with ⟨u,vᵢ⟩≥−aᵢ | supports §0.1 over a field | none |
| Description: "ShimuraCompactifications §0.22 states the field-fibre properties … AnalyticToricGeometryPartII and K3Surfaces also cite these sections" | folder diff against main | 3 insertions, 3 deletions, README only; 0 headings, 0 layers, 0 Lean declarations changed; §0.22 cited at 3 places; supplier already one | agrees | none (C02 offers one sentence) |
| `orbit_eq_of_subset_closure_of_subset_closure` (unchanged, the file's one declaration) | ℙ¹ fan; elaborated signature | orbits ℂ×,{0},{∞}: mutual closure containment only for equal orbits; binders Φ, hΦ, q, q′ and both hypotheses present | holds | none |

- Downstream use: §0.1's divisor map, 5 clauses: XΣ,k → ShimuraCompactifications §0.16; normal integral noetherian fibre (needed by the pinned Weil-divisor order system) → §0.22 and finite type; Dᵢ prime with codimension-one generic point → §0.22; injectivity of rays → points → §0.22; divisor carrier → pinned `TauCeti.AlgebraicGeometry.SchemeWeilDivisor`.
- Source locators checked against the text: 1 (SCH12 Definition/Proposition 8.4, p. 304). No target of the seeded sample lies in or depends on the changed passages; none was re-read.
- Library declarations opened at the pin: `TauCeti.Toric.isIntegrallyClosed_addMonoidAlgebra_dualSemigroup` (Geometry/Toric/Algebraic/Normal.lean), `TauCeti.Toric.Fan.isNormalScheme_algebraicRealization` (Geometry/Toric/Algebraic/Fan/Normal.lean, complex only): neither gives geometric integrality or the prime divisors over a field, so §0.22 is no duplicate.
- Cross-roadmap citations resolved: 5 (the table above); none found nowhere.
- Record against the merge base: 7 layers, none removed, retitled or added; no heading and no item removed.
- Elaboration of `Suggested.lean`: one warning, the `sorry` at line 66. Automatic checks: all pass; the bare `import Mathlib` is noted, not raised.
- Dependency check output: `depcheck: 30 roadmaps, 146 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. ShimuraCompactifications is on main.
- Overlaps: #5304 also changes this folder (other lines; the heads merge cleanly, and it leaves the field-fibre gap as on main); #4628 and #4629 conflict with this pull request only in SchemeAndStackFoundations, outside this folder; no id cited here is dropped by an open pull request.

Overlap check: read AnalyticToricGeometry (completed), DeligneWeightsAndPurityPartII, PerfectoidShimuraVarieties; the one object the change touches, normal and geometrically integral toric field fibres with prime ray divisors, is owned by ShimuraCompactifications §0.22 and only cited here; the other two consume this roadmap and own none of it.

Source independence: changed passages only; 3 passages compared with 1 source (SCH12 at Definition/Proposition 8.4), none shared; largest share SCH12, as in the roadmap on main; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 3–6 are the toric tilting comparison, torsion cohomology and approximation theorems of Scholze 2012 (§8, Theorem 8.5 to Corollary 8.8), used there for weight–monodromy of complete intersections and consumed by DeligneWeightsAndPurityPartII. Rests on the README's summary and References.

## Not verifiable

- Fulton, *Introduction to Toric Varieties*, §3.1, and Cox–Little–Schenck, *Toric Varieties*, Theorem 3.2.6 (§0.7, untouched): commercial books, not in the roadmap's source manifest, not opened.
- Lan's locator 6.1.1.7–6.1.2.8 in ShimuraCompactifications §0.22: belongs to that folder's review; not opened here.
- The description's paragraphs on LogCalabiYauPairs, K3Surfaces and SchemeAndStackFoundations §5.13: each belongs to that folder's review.

## Source issues

- none

## For the human reviewers

- none
