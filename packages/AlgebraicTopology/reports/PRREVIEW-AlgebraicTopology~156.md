# Review of AlgebraicTopology (pull request #6414 at 7cbd246)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 65 changed lines since `a253abd`. The change is one supplier addition, §1.7: the kernel of π₁(X,x) → π₁(Y,x) when 2-cells are attached to an arbitrary space along loops at x, and the presentation it gives for a wedge of circles. Its two statements, both routes, both Checks, the two Hatcher locators and the fourteen library names it cites were checked at the pins, and both statements were written against the pinned API and elaborate. No finding remains, so the folder is accepted. There are two small corrections (one in the route of §1.7, one in untouched text) and three format notes (one in untouched text), none blocking, and nothing is left for a human to decide.

## C01 — The last sentence of the route of §1.7 places the two open sets in the path component of x in Y, but they are open sets of the thickened space

An implementer who follows the sentence literally takes traces in Y itself. There the complement of X is the disjoint union of the open cells, which is not path connected as soon as two cells are attached, so the two-open theorem of §1.4 (it asks that both sets and their intersection be path connected) does not apply; the strips of the route's first sentence are what make that complement contractible. The sentence is at lines 312–313: "the route runs inside the path component of x in Y, with the traces of the two open sets". Would "inside the path component of x in the thickened space" do? The strips meet X only along paths to x, so the complement of X lies in that component.

## C02 — Untouched text: three Tau Ceti names in §5.0, §8.8 and the supplier contracts are declared nowhere at the pin

This text is untouched and is not the pull request's to repair. `TauCeti.singularChainFiltration` (line 1674), `TauCeti.filteredSpaceAbutmentIso` (lines 1678 and 5510) and `TauCeti.fundamentalGroupFunctor_map_bijective_cellularClassifyingSpace` (lines 3552 and 5226) name no declaration of the pinned Tau Ceti, so a reader who looks them up finds nothing. The pin has `TauCeti.chainFiltration` and `TauCeti.chainFiltrationAbutmentIso` (`AlgebraicTopology/Singular/FilteredSpace/ChainFunctor.lean`) and `TauCeti.fundamentalGroupFunctor_map_bijective_of_cwComplex` (`AlgebraicTopology/ClassifyingSpace/MapsToAspherical.lean`). A separate pull request would replace the three names.

## N01 — §1.7 records its inputs and its consumer only in its own *Needs:* line

The Layer 1 Dependencies line, the list "From Mathlib and Tau Ceti" and Downstream consumers do not mention the Tau Ceti declarations §1.7 consumes or PolyhedralAndCubicalComplexesDictionary 9.2, which uses it. One line in each would complete the record; optional.

## N02 — §1.7 could name the Tau Ceti special case it generalises

The closing sentence on Tau Ceti's presentation complexes (lines 331–333) describes `TauCeti.PresentationComplex.fundamentalGroupMulEquiv` without naming it, and the second route is the argument of `TauCeti.PresentationComplex.fundamentalGroupHom_injective` carried over to given loops. Naming them would show an implementer what to adapt.

## N03 — Untouched text: `Suggested.lean` uses a deprecated Mathlib name three times

`properStrongDeformationRetract_of_inverse` (lines 489, 492, 496) writes `continuous_subtype_val`; the pin prefers `continuous_subtypeVal`, so elaboration gives three deprecation warnings besides the `sorry` warnings.

## Verified sound

Previous review (of this same head; it had no finding): its remarks C01, C02, N01, N02, N03 are not repaired, the head being unchanged; each was checked again and is restated above under the same number. None blocks.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.7 kernel = normal closure of the classes, any X, any ι | ι empty; X = S¹, loop of degree 2; X = S¹∨S¹, loop a | ι=∅: Y=X, ker 1 = ⟨⟨∅⟩⟩. Degree 2: ker 2ℤ, quotient ℤ/2 = π₁(ℝP²). Loop a: ker ∋ bab⁻¹ ∉ ⟨a⟩, quotient ℤ | holds; "generated subgroup" variant fails on the third | none |
| §1.7 for X not path connected | X = {x}⊔S¹, constant loop; X = S¹⊔{y}, degree-1 loop at a point of S¹ | first: Y = S²⊔S¹, both groups 1, ker 1. Second: Y = D²⊔{y}, ker ℤ = ⟨⟨1⟩⟩, π₁Y = 1 | holds | none |
| §1.7 reduction to the path component | path from x through cell centres; intervals of centre-free times | each interval with a centre endpoint has r∘p on γ_i(I) ⊆ X₀ near it; the interval through 0 starts at x; so all of r∘p in X₀ | argument sound, also with infinitely many intervals | none |
| §1.7 two-open step | hypotheses of §1.4 (`TauCeti.ker_vanKampenLift`) | needs A, B, A∩B path connected; Y∖X = ⊔ open cells, disconnected for ≥ 2 cells; with strips contractible | route sound in the thickened space only | C01 |
| §1.7 "Tau Ceti proves" surjective, kills classes | signatures at the pin | `surjective_map_incl`, `map_incl_fromPath`: only `[TopologicalSpace X]`, any ι, no connectedness | as stated | none |
| §1.7 wedge presentation | S={a,b}, loop a,b,a⁻¹,b⁻¹; S={a}, loop twice round; ι empty | ⟨a,b ∣ b⁻¹a⁻¹ba⟩ = ℤ²; ⟨a ∣ a²⟩ = ℤ/2; free group on S | holds | none |
| Second route, injectivity | G presented group; composite G → π₁(Y) → π₁(BG) ≅ G on a generator | s ↦ class of s-th circle ↦ s: identity on generators; f∘γ_i has class image of w_i = 1 in G, so the extension exists | sound | N02 |
| Check 1, product order | `FundamentalGroup.mul_def` at the pin: p * q is q then p | path a, b, a⁻¹, b⁻¹ has class b⁻¹·a⁻¹·b·a | matches | none |
| Check 1, ⟨w⟩ not normal | a w a⁻¹; lengths of wⁿ | a b⁻¹ a⁻¹ b, reduced, length 4; w cyclically reduced so ∣wⁿ∣ = 4∣n∣; length-4 elements w, w⁻¹ = a⁻¹b⁻¹ab; neither equals it | true | none |
| Check 2 | X = {x}⊔S¹, constant loop | Tau Ceti's square has one edge on γ, three on x: whole boundary to x, a 2-sphere; π₁(X,x) = π₁(Y,x) = 1 | true | none |
| Hatcher locators | Prop 1.26 (a); Cor 1.28 | hatcher line 2266 under running head "50"; line 2353 under "52"; 1.26 assumes X path connected and paths to x₀ (line 2255–2262) | match, and the README states the source's narrower hypotheses | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7 | AlgebraicTopology §1.3 | yes | yes: surjection from the free product when pairwise intersections are path connected | this roadmap's own section |
| §1.7 | AlgebraicTopology §1.4 | yes | yes: two-set kernel, sets and intersection path connected | this roadmap's own section |
| §1.7 | AlgebraicTopology §1.5 | yes | yes: wedge-of-circles free-group equivalence | this roadmap's own section |
| §1.7 | another roadmap | none cited | — | only this roadmap and the pinned libraries are cited |

- Source locators checked against the text: 2 (Hatcher Prop 1.26 (a), p. 50; Cor 1.28, p. 52); both are given in PolyhedralAndCubicalComplexesDictionary 9.2, as an addition requires.
- Library declarations opened at the pin: Tau Ceti 9 (`AlgebraicTopology/FundamentalGroup/TwoCellAttachment.lean` ×5, `AlgebraicTopology/FundamentalGroup/WedgeSum.lean`, `Topology/WedgeSum.lean`, `AlgebraicTopology/ClassifyingSpace/Basic.lean`, `AlgebraicTopology/ClassifyingSpace/EilenbergMacLane.lean`), plus `PresentationComplex.lean` and `Homotopy/CellAttachment.lean` for duplication; Mathlib 5 (`FundamentalGroup.map`, `fromPath`, `mul_def`, `Subgroup.normalClosure`, `PresentedGroup`). No kernel statement for 2-cell attachment exists at the pin: every `normalClosure` under Tau Ceti's topology folders was read, and `exact?` on the statement found nothing.
- Probe: the kernel statement and the wedge presentation, written against the pinned API, elaborate with `sorry` only, with no instance or hypothesis beyond the README's; neither closes by `simp`, `rfl` or `exact?`.
- Placement: §1.7 follows §1.6 and precedes the layer's Examples; the README on `main` cites no bare §1.7; no record line, gap wording or HTML comment in the added text; no old line changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` exits 0: 22 `sorry` warnings, 3 deprecation warnings (N03), no error.
- Dependency check: `depcheck: 31 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside this folder and PolyhedralAndCubicalComplexesDictionary.
- Description against the head: the sentences about this folder (§1.7 added for the Salvetti computation; new section at the end of a layer; nothing else in the folder changes) are true; the three other open pull requests that change the folder merge cleanly with this head.
- Overlap check: read CharacteristicClasses, ClassifyingSpaces, GeneralizedCohomology; nothing shared. Also read FreeGroupsAndLimitGroups §6.0c (open): combinatorial presented groups only, no topological fundamental group.
- Downstream use: PolyhedralAndCubicalComplexesDictionary 9.2, π₁(S_Γ) ≅ A_Γ, 4 clauses: 2-skeleton as a 2-cell attachment → consumer 9.2; classes of the square loops → `TauCeti.WedgeSum.circleFundamentalGroupMulEquiv` with `mul_def`; presentation for given loops → §1.7; π₁ of the 2-skeleton = π₁(S_Γ) → consumer 3.3.

Source independence: changed passages only: 7 passages of §1.7 compared with 1 source (hatcher, proof of Proposition 1.26 (a) and Corollary 1.28), none shared beyond 4 consecutive words forced by the mathematics; arrangement not compared (no layer added, removed or reordered); largest share hatcher.

Research link: §1.7 computes the fundamental groups of Salvetti complexes, the right-angled Artin groups, for PolyhedralAndCubicalComplexesDictionary 9.2, the setting of Charney (2007) and of special cube complexes; rests on the consumer's README and the README's downstream-consumer lines.

## Not verifiable

- The seeded sample of fifteen targets (Layers 1–8): §1.3 and §1.5 were read as inputs of §1.7 and their cited library names exist at the pin; the other thirteen lie in untouched, unaffected text and their locators were not opened this round.

Automatic checks set aside as false positives: the check that the Lean files build with `sorry` as the only warning listed three deprecation warnings for `continuous_subtype_val` in untouched lines of `Suggested.lean`; they are warnings, not errors, the file elaborates with exit 0, and the rename is format note N03.

## Source issues

- none

## For the human reviewers

- none
