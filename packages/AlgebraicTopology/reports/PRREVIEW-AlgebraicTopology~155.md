# Review of AlgebraicTopology (pull request #6414 at 7cbd246)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 65 changed lines since `a253abd`. The change is one supplier addition, §1.7. It states the kernel of π₁(X,x) → π₁(Y,x) when 2-cells are attached to an arbitrary space along loops at x, and the resulting presentation for a wedge of circles. Its statements, both proof routes, both Checks, its two Hatcher locators and the fourteen library names it cites were checked at the pins, and both statements were written in Lean against the pinned API and elaborate. No finding remains, so the folder is accepted. There are two small corrections (one in the route of §1.7, one in untouched text) and three format notes (one in untouched text), none blocking, and nothing is left for a human to decide.

## C01 — The last sentence of the route of §1.7 runs the argument in the path component of x in Y, but the two open sets live in the thickened space

An implementer who takes the sentence literally applies the two-open theorem to traces in Y itself. There the complement of X is the disjoint union of the open cells, which is not path connected once two cells are attached, so §1.4 does not apply. The strips joining the cells to x are what make that complement contractible, as the first sentence of the route says. The sentence in question is in the route of §1.7, lines 312–313: "the route runs inside the path component of x in Y, with the traces of the two open sets". Read with the sentences before it the intent is clear, but it names the wrong space. Would "inside the path component of x in the thickened space" do? The strips meet X only at x, so the complement of X lies entirely in that component.

## C02 — Untouched text: three Tau Ceti names in Layers 5 and 8 and in the supplier contracts are declared nowhere at the pin

This is in untouched text: §5.0's filtered-space paragraph (lines 1674 and 1678), §8.8 (line 3552), and "From Mathlib and Tau Ceti" (lines 5226, 5505 and 5510). A reader who looks up `TauCeti.singularChainFiltration`, `TauCeti.filteredSpaceAbutmentIso` or `TauCeti.fundamentalGroupFunctor_map_bijective_cellularClassifyingSpace` finds nothing. The pin has `TauCeti.chainFiltration` and `TauCeti.chainFiltrationAbutmentIso` (`AlgebraicTopology/Singular/FilteredSpace/ChainFunctor.lean`), and `TauCeti.fundamentalGroupFunctor_map_bijective_of_cwComplex` (`AlgebraicTopology/ClassifyingSpace/MapsToAspherical.lean`). The open revision #5314 of this folder already makes these three replacements, so no separate pull request is needed if it lands. Whichever of #5314 and this pull request merges second is rebased onto the other; the two heads merge cleanly.

## N01 — The addition records its inputs and its consumer only in its own *Needs:* line

The Layer 1 Dependencies line (line 356) still names only Mathlib and the van Kampen contracts. "From Mathlib and Tau Ceti" lists none of the Tau Ceti declarations §1.7 consumes (`TauCeti.TwoCellAttachment` and its lemmas, `TauCeti.WedgeSum.lift`, `TauCeti.classifyingSpace`, `TauCeti.classifyingSpaceFundamentalGroupMulEquiv`). Downstream consumers does not mention PolyhedralAndCubicalComplexesDictionary 9.2, which uses §1.7. One line in each list would complete the record; this is optional.

## N02 — §1.7 could name the Tau Ceti special case it generalises

The sentence on Tau Ceti's presentation complexes (lines 331–333) describes `TauCeti.PresentationComplex.fundamentalGroupMulEquiv` without naming it. The second route is the proof of `TauCeti.PresentationComplex.fundamentalGroupHom_injective` (`AlgebraicTopology/ClassifyingSpace/PresentationComplex.lean`) carried over to given loops. Naming both would show an implementer what to adapt.

## N03 — Untouched text: `Suggested.lean` uses a deprecated Mathlib name three times

`properStrongDeformationRetract_of_inverse` (lines 489, 492 and 496) writes `continuous_subtype_val`, which the pin deprecates in favour of `continuous_subtypeVal`. Elaboration therefore gives three deprecation warnings besides the `sorry` warnings. The open revision #5314 of this folder already makes the rename.

## Verified sound

Previous findings: the previous report on this folder (of another pull request) had no finding, small correction or format note, so there is nothing to account for. The previous review's rows for untouched statements stand.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.7 kernel = normal closure of the classes of γ_i, any X, any ι | ι empty; X = S¹ with the loop twice round; X = S¹∨S¹ with the loop a | ι=∅: Y≅X, ker 1 = ⟨⟨∅⟩⟩. z²: ker 2ℤ = ⟨⟨2⟩⟩, π₁Y = ℤ/2. a: ker ∋ bab⁻¹ ∉ ⟨a⟩, π₁Y = ℤ | holds; the variant with the generated subgroup fails on the third | none |
| §1.7 for X not path connected | X = {x}⊔S¹ with the constant loop at x; X = S¹⊔{y} with the degree-1 loop | first: Y = S²⊔S¹, both groups 1. second: Y = D²⊔{y}, ker ℤ = ⟨⟨1⟩⟩, π₁Y = 1 | holds | none |
| §1.7 "Tau Ceti proves" surjective and kills each class | signatures at the pin | `surjective_map_incl` and `map_incl_fromPath` need only `[TopologicalSpace X]`; no path-connectedness | as stated | none |
| §1.7 reduction to path components | path from x reaching X outside X₀, through a cell | radial push of punctured cell lands on γ_i(I) ⊆ X₀; on each centre-free interval r∘p stays in X₀ | argument sound | C01 (wording only) |
| §1.7 route, two-open step | Tau Ceti's `ker_vanKampenLift` hypotheses | needs interiors covering, A, B, A∩B path connected; strips make Z∖X contractible; Y∖X = ⊔ open cells disconnected for ≥2 cells | route sound in the thickened space | C01 |
| §1.7 wedge presentation | S={a,b}, loop a,b,a⁻¹,b⁻¹; S={a}, loop a²; ι empty | w = b⁻¹a⁻¹ba, PresentedGroup ≅ ℤ²; ℤ/2; F(S) | holds | none |
| Product convention (Check 1) | `FundamentalGroup.mul_def` at the pin | p*q is q then p; loop a,b,a⁻¹,b⁻¹ ↦ b⁻¹·a⁻¹·b·a, not a b a⁻¹ b⁻¹ | Check matches the pin | none |
| Check 1: ⟨w⟩ not normal | a·w·a⁻¹; reduced lengths | a w a⁻¹ = a b⁻¹ a⁻¹ b, reduced, length 4; w cyclically reduced, \|wⁿ\| = 4\|n\|; length-4 elements w, w⁻¹ = a⁻¹b⁻¹ab | true | none |
| Check 2 | X = {x}⊔S¹, constant loop at x | square with all four edges sent to x gives S²; Y = S²⊔S¹; π₁(X,x) = π₁(Y,x) = 1 | true | none |
| Second route, injectivity | composite G → π₁(Y) → π₁(BG) ≅ G on generator s, G the presented group | s ↦ [s-th circle] ↦ s, so the identity; based nullhomotopy of f∘γ_i since the image of w_i in G is 1 | sound | N02 (pointer) |
| Hatcher locators | Prop 1.26 (a); Cor 1.28 | hatcher line 2266, printed p. 50; line 2353, p. 52; 1.26 assumes X path connected and paths γ_α to the base point | match the README's stated hypotheses | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7 | AlgebraicTopology §1.3 (this roadmap) | yes, line 205 | yes: surjectivity from the free product when pairwise intersections are path connected | used for π₁ of the intersection |
| §1.7 | AlgebraicTopology §1.4 | yes, line 223 | yes: two-set kernel `TauCeti.ker_vanKampenLift` | interiors covering; A, B, A∩B path connected |
| §1.7 | AlgebraicTopology §1.5 | yes, line 232 | yes: consumes the wedge-of-circles free-group equivalence | arbitrary index type at the pin |
| §1.7 | another roadmap | none cited | — | the section cites only this roadmap and the pinned libraries |

- Source locators checked against the text: 2 (Hatcher Prop 1.26 (a), p. 50; Cor 1.28, p. 52). Both are already given in the consumer's README at 9.2.
- Library declarations opened at the pin: Tau Ceti 9 cited by §1.7 (`FundamentalGroup/TwoCellAttachment.lean` ×5, `FundamentalGroup/WedgeSum.lean`, `Topology/WedgeSum.lean`, `ClassifyingSpace/Basic.lean`, `ClassifyingSpace/EilenbergMacLane.lean`). Also opened: `ker_vanKampenLift`, `Circle.expLoop` and `PresentationComplex`. Mathlib 5: `FundamentalGroup.map`, `fromPath`, `mul_def`, `Subgroup.normalClosure`, `PresentedGroup`. No 2-cell kernel statement exists at the pin: every `normalClosure` in Tau Ceti's topology was searched.
- Probe: the kernel statement and the wedge presentation, written against the pinned API, elaborate with `sorry` only. They needed no instance and no hypothesis beyond the README's.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` gives 22 `sorry` warnings and 3 deprecation warnings (N03, inherited from main), and no error.
- Dependency check: `depcheck: 30 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line; no gap token or "must provide" in the added text. The pull request changes nothing outside this folder and PolyhedralAndCubicalComplexesDictionary.
- Description against the head: 3 sentences about this folder were checked and are true: §1.7 is added; nothing else in the folder changes; and the folder is shared with #5314, #5417 and #2772, which all merge cleanly with this head.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses, GeneralizedCohomology; nothing shared. ClassifyingSpaces item 7 pins Tau Ceti's presentation complex for its own chosen loops, which §1.7 generalises. Also read: FreeGroupsAndLimitGroups §6.0c, which is combinatorial only, and StableHomotopyKTheory, which names AlgebraicTopology as the owner of van Kampen.
- Downstream use: PolyhedralAndCubicalComplexesDictionary 9.2, π₁(S_Γ) ≅ A_Γ, 4 clauses: 2-skeleton ≅ `TwoCellAttachment` → consumer 9.2; classes of the square loops → `circleFundamentalGroupMulEquiv_expLoop` with `mul_def`; presentation by arbitrary loops → §1.7; π₁ of the 2-skeleton = π₁ of S_Γ → consumer 3.3.

Source independence: changed passages only. Seven passages of §1.7 were compared with 1 source, hatcher: the proof of Prop 1.26 (a) and the proof of Cor 1.28. The longest shared run is 4 words ("deformation retracts onto X"), which the mathematics forces. The arrangement was not compared, since no layer is added, removed or reordered; the previous comparison stands (largest share hatcher).

Research link: §1.7 gives the fundamental groups of Salvetti complexes, the right-angled Artin groups, in PolyhedralAndCubicalComplexesDictionary 9.2. That is the setting of Charney (2007) and Haglund–Wise's special cube complexes (2008). §8.5's proper Whitehead theorem feeds FourManifolds (Freedman–Quinn 1990). This rests on the README's downstream-consumer lines and references and on the consumer's README.

## Not verifiable

- The seeded sample of fifteen targets in Layers 2–8: none falls in the changed or affected passages, so no locator of the sample was opened this round.

Automatic checks set aside as false positives: the check that the roadmap's Lean files build with `sorry` as the only warning reported a failed build, but the three warnings it flagged are deprecation warnings for `continuous_subtype_val` in the signature of `properStrongDeformationRetract_of_inverse` (`Suggested.lean` lines 489, 492, 496), not errors. Re-elaborated at this head, `Suggested.lean` exits 0 with no error, 22 `sorry` warnings and these three. The repository's library builds without warnings as errors (`lakefile.toml`), so the build does not fail. The lines are untouched and identical on `main`, and the rename is format note N03.

## Source issues

- none

## For the human reviewers

- none
