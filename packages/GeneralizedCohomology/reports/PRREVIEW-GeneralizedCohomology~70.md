# Review of GeneralizedCohomology (pull request #5273 at c5f5a3e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `9862bad`. The change is one paragraph of §2.11 that cites the three Parts of InfinityCategoryTheory added by the same pull request; all 33 section citations in it were opened at this head and exist, the four comparisons it asserts (Mathlib's nerve against Kerodon's, the two definitions of categorical equivalence, the cone definition of covariant equivalences, `QC` against `SSet.catInfty`) were recomputed and hold, and the Lean file, which the change does not touch, elaborates. Accepted with no finding; four small corrections and one format note, none blocking. Three points are left for the human reviewers: ownership of the shared statements passes from a roadmap on main to the new family, the two roadmaps now cite each other, and the cited sections rest on Parts of ModelCategoryTheory that are not on main.

## C01 — Scope and ownership still says that G2.11 owns "the model structures" and all quasicategorical foundations, and no list of suppliers names the family the new paragraph cites

A reader who starts from the bookkeeping sections learns nothing of the new paragraph: "G2.11 owns the model structures, straightening and the theorems about these objects, not the objects" (Scope and ownership, line 4690) and "G2.11's enriched, quasicategorical, straightening, coherent-diagram, stable and operadic foundations are owned here" (line 4715) were written before the paragraph and now disagree with it for the Joyal, covariant, contravariant and marked model structures, which the paragraph (lines 1038–1064) hands to Parts InfinityCategoryFoundations and CartesianFibrations. Likewise the Layer 2 Dependencies (line 1964: "G2.11 uses G2.1–2.5 and G2.9 and precedes G5.7") and `## Exact supplier contracts` (no subsection for InfinityCategoryTheory; the family is named only at lines 1038–1041) do not mention it.

The smallest change is one clause in each of the two Scope sentences, for instance "except the statements that §2.11 cites from InfinityCategoryTheory". The author would also either add the three Parts, with the sections the paragraph lists, to the Dependencies line and the supplier contracts, or say in the paragraph that it records a boundary and that §2.11's own routes stay as written; which of the two is meant is the point under "For the human reviewers".

## C02 — The paragraph cites "§7.9.1, §7.9.3, §7.10.2" for the fibrant objects of the Joyal model structure, which are in §7.9.4

"the Joyal model structure, its fibrations and fibrant objects (§7.9.1, §7.9.3, §7.10.2)" (lines 1045–1047). In Part InfinityCategoryFoundations, §7.9.1 constructs the structure, §7.9.3 describes its fibrations and factorizations, and §7.10.2 is the pushout-product property; the statement that the fibrant objects are exactly the ∞-categories, and the description of fibrations over an ∞-category that §2.11 also plans (lines 1448–1457), is §7.9.4 (a) and (b), which is not cited. Write "its fibrations, fibrant objects and pushout-product property (§7.9.1, §7.9.3, §7.9.4, §7.10.2)".

## C03 — Two statements of §2.11 that the Parts also state are missing from the list, although the paragraph says the coinciding statements cite them

"the statements of this item that coincide with them cite them" (lines 1040–1041). §2.11 also plans that a map of quasicategories is a categorical equivalence exactly when it is fully faithful and essentially surjective (lines 1413–1415), which is Part InfinityCategoryFoundations §12.4.2, and that Cartesian edges over `Δ[0]` are exactly the equivalences (lines 1431–1432), which is the case of a point of Part CartesianFibrations §1.1.3. Neither section is in the list. Add them, or replace "the statements of this item that coincide with them" by "the following statements of this item".

## C04 — The sentence on Part Straightening drops the size hypothesis and names only coCartesian fibrations for three sections

"Part Straightening classifies coCartesian fibrations by functors to Kerodon's `QC`, on isomorphism classes and without marked straightening (§4.5.7, §4.5.8, §7.3.3)" (lines 1058–1060). §4.5.7 is a bijection for essentially small coCartesian fibrations only, and says itself that essential smallness cannot be omitted; §4.5.8 is the case of left fibrations with values in `𝒮`, and §7.3.3 that of Cartesian fibrations with functors `Cᵒᵖ → QC`. Write "classifies essentially small coCartesian, left and Cartesian fibrations over a simplicial set `C` by functors from `C` or `Cᵒᵖ` to Kerodon's `QC` and `𝒮`".

## N01 — "composition and base change (§1.4.3, §1.4.11)" gives the two sections in the other order

§1.4.3 is base change and §1.4.11 is composition (line 1054); "base change and composition" would match.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Sampled target §2.11: "Mathlib's `SimplicialNerve` is `N^hc` of the conjugate simplicial category" | the hom-category of `SimplicialThickening`; a 2-simplex | Mathlib `Path i j` is ordered by inclusion of subsets (HTT's order); Kerodon's by reverse inclusion per Foundations §1.0.3. 2-simplex: edge `f₂₁∘f₁₀ → f₂₀` against its reverse. | Holds |
| Categorical equivalence: §7.6.3 against "rigidification is a Dwyer–Kan equivalence" (line 1340), by §12.9.10 | `Λ[2,1] → Δ[2]`; `Δ[0]⊔Δ[0] → Δ[0]`; `{0} → J` | Horn: `Hom(0,2)` is `Δ[0] → Δ[1]`, weak equivalence; `π₀` bijective. Fold: `∅ → Δ[0]` on a hom, fails; `π₀` map 2 → 4 for `C = Δ[0]⊔Δ[0]`, fails. `J`: both hold. | Agree |
| Covariant equivalences: §9.1.5 against the left-cone definition (line 1345), by §9.6.5 | `S = Δ[0]`; handedness | `C◁(X) = X◁/X`, two objects, hom space ≃ `X`: equivalence iff `X → Y` weak homotopy equivalence, as §9.1.7. Left cone with left fibrations on both sides; HTT Def. 2.1.4.5 the same. | Agree |
| "`QC` is isomorphic to `SSet.catInfty` … by an isomorphism acting by C ↦ Cᵒᵖ on vertices (§3.0.1)" | definition at the pin; `K = QCat` | `catInfty = SimplicialNerve CatInftyΔ = N^hc(CatInftyΔ^c)`; `X ↦ Xᵒᵖ` with `Fun(X,Y)ᵒᵖ ≅ Fun(Xᵒᵖ,Yᵒᵖ)`, `(Kᵒᵖ)^≃ = (K^≃)ᵒᵖ` gives `QCat ≅ QCat^c`. | Holds |
| "the Cat∞ of this item" | line 1462 against the pin | README: coherent nerve of small quasicategories with core functor spaces. Pin: hom objects of `CatInftyΔ` are cores of function complexes. | Same object |
| Joyal structure "its fibrations and fibrant objects (§7.9.1, §7.9.3, §7.10.2)" | the three sections and §7.9.4 | §7.9.3 (a): fibrations = isofibrations. §7.10.2: pushout-product. Fibrant objects = ∞-categories: §7.9.4 (a) only. | C02 |
| "classifies coCartesian fibrations by functors to Kerodon's `QC`" | a fibration with a fiber not essentially small | No functor to `QC` has it as fiber; §4.5.7 restricts to essentially small fibrations. | C04 |
| "the case S=Δ[0] with its comparison to the Joyal model (§5.5.2)" | `C` an ∞-category | §5.5.2 (b): `(−)^♭ ⊣ U` Quillen equivalence; §2.11 lines 1485–1492: marking/forgetting comparison, fibrant objects marked at equivalences; `C^♭ → C^♮` anodyne. | Agree |
| "Marked straightening as a Quillen equivalence and the identification with Fun(S,Cat∞) natural in the base are targets of this item" | Straightening Scope; §2.11 lines 1499–1527, 1608–1612 | Straightening: "This roadmap does not restate these"; classification there is on `π₀` only. §2.11 keeps both targets. | Holds |

Supplier citations of the changed passage (all at this head; "FND" = Part InfinityCategoryFoundations, "CF" = Part CartesianFibrations, "STR" = Part Straightening):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.11 | FND §1.0.1 | yes | yes | conjugate of a simplicial category |
| §2.11 | FND §1.0.3 | yes | yes | `N^hc`, realized as `SimplicialNerve (C^c)` |
| §2.11 | FND §1.0.5 | yes | yes | `Path ⊣ N^hc` |
| §2.11 | FND §7.6.3 | yes | yes | categorical equivalences, `π₀` of cores |
| §2.11 | FND §12.9.10 | yes | yes | equivalent to `Path[f]` a weak equivalence |
| §2.11 | FND §7.9.1 | yes | yes | Joyal model structure |
| §2.11 | FND §7.9.3 | yes | yes | fibrations, factorizations |
| §2.11 | FND §7.10.2 | yes | partly | pushout-product; fibrant objects are §7.9.4 (C02) |
| §2.11 | FND §7.3 | yes | yes | core; names `SSet.core` |
| §2.11 | FND §9.1.4 | yes | yes | contravariant structure over `A` |
| §2.11 | FND §9.1.5 | yes | yes | covariant structure over `A` |
| §2.11 | FND §9.6.5 | yes | yes | cone criterion, both directions |
| §2.11 | FND §9.7 | yes | yes | §9.7.2: simplicial model categories |
| §2.11 | FND §12.9.8 | yes | yes | counit a weak equivalence |
| §2.11 | FND §12.9.11 | yes | yes | Quillen equivalence; Dwyer–Kan structure from ModelCategoryTheory |
| §2.11 | CF §1.2.1 | yes | yes | morphism-space criterion |
| §2.11 | CF §2.2.3 | yes | yes | fiberwise equivalence theorem |
| §2.11 | CF §1.4.3 | yes | yes | base change |
| §2.11 | CF §1.4.11 | yes | yes | composition |
| §2.11 | CF §5.2.2 | yes | yes | marked left and right anodyne classes |
| §2.11 | CF §5.2.3 | yes | yes | pushout-product of generators |
| §2.11 | CF §5.2.4 | yes | yes | generated class |
| §2.11 | CF §5.2.5 | yes | yes | marked left fibrations |
| §2.11 | CF §5.2.6 | yes | yes | fibrations and marked edges |
| §2.11 | CF §5.2.7 | yes | yes | agreement with `MarkedSSet.markedAnodyneExtensions` |
| §2.11 | CF §5.3.1 | yes | yes | over every marked base `B⁺` |
| §2.11 | CF §5.3.2 | yes | yes | fibrant objects over `S^♯` |
| §2.11 | CF §5.5.2 | yes | yes | base `Δ[0]`, Joyal comparison |
| §2.11 | CF §5.4.5 | yes | yes | simplicial model category, `K^♯ × −` |
| §2.11 | STR §4.5.7 | yes | yes, for essentially small fibrations | C04 |
| §2.11 | STR §4.5.8 | yes | yes | left fibrations, values in `𝒮` |
| §2.11 | STR §7.3.3 | yes | yes | Cartesian fibrations, `Cᵒᵖ → QC` |
| §2.11 | STR §3.0.1 | yes | yes | `SSet.catInfty ≅ QC` by `X ↦ Xᵒᵖ` |

- Seeded sample: of the fifteen sampled targets only §2.11 lies in changed or affected text; the fourteen others are untouched and not affected, and were not reread.
- Source locators checked against the text: 3, behind the definitions of §2.11 that the paragraph compares (LurieHTT line 3568, Def. 2.1.4.5; line 4478, Thm 2.2.5.1; line 4735, Prop. 2.2.5.8). The paragraph itself carries no source locator.
- Library declarations opened at the pin: `SSet.catInfty` and `SSet.CatInftyΔ` (Tau Ceti, `TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`); `SimplicialThickening` and its `Path` (Mathlib, `Mathlib/AlgebraicTopology/SimplicialNerve.lean`).
- Cross-roadmap citations resolved: the 33 of the table, at this head; the three Parts' "Boundary with GeneralizedCohomology" paragraphs read against §2.11 and agree with the new paragraph section for section.
- Record: the README at the merge base against the head: 28 insertions, 0 deletions; no layer, item, heading or Lean declaration removed, renumbered or retitled.
- Automatic checks: every check passes at this head. Dependency check output: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the folders the pull request adds, it changes nothing but this README.
- Elaboration of `Suggested.lean`: seven `sorry` warnings (lines 80, 96, 134, 155, 173, 189, 204) and nothing else; the file is unchanged, so no declaration was probed or re-compared with `#check`.
- Pull request text: the title names the new family; the description says that outside `TauCetiRoadmap/InfinityCategoryTheory/` one file is touched, that a new paragraph of G2.11 cites the three Parts, and which targets stay with G2.11; each sentence agrees with the head.
- Previous review: of another pull request's head; it raised no finding, small correction or format note, so nothing was to be repaired.

Overlap check: read StableHomotopyKTheory, TopologicalKTheory, AlgebraicTopology and CharacteristicClasses on main (no quasicategorical object in any of them), and the three Parts of InfinityCategoryTheory in this pull request. `Path ⊣ N^hc`, categorical equivalences, the Joyal, covariant, contravariant and marked model structures, the criteria for Cartesian edges: stated by Parts InfinityCategoryFoundations and CartesianFibrations and cited by §2.11 in this pull request. Marked straightening as a Quillen equivalence and the equivalence with `Fun(S, Cat∞)` natural in the base: owner §2.11, named so in Part Straightening. Ownership against open pull requests other than this one was not checked beyond the overlap facts, which list no dropped or doubly added id.

Source independence: changed passages only; 3 passages compared with 1 source (LurieHTT), none shared: the paragraph is a list of section references in the roadmap's own words. Largest share as in the previous review: LurieHTT, 28 of about 103 locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 give the stable homotopy category of Hovey, Shipley and Smith (2000); §2.11 gives the quasicategorical enhancements in the sense of Lurie, *Higher Topos Theory* (2009), which BordismFormalGroups and EllipticCohomology consume; G5.5 uses the operator model of KO of Joachim (2001) and Hebestreit–Sagave (2020). This rests on the README's Summary, §2.11 and References.

## Not verifiable

- Kerodon is not among the texts held for this roadmap; that its path categories are ordered by reverse inclusion is taken from Part InfinityCategoryFoundations §1.0.3 ("HTT … where the conjugate convention is used") and from Mathlib's file, not from Kerodon's text.
- QuillenHA, ABSClifford, McDuffSegal, SegalCategories and JoachimKO are recorded as uncertified and were not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- **Scope.** `TauCetiRoadmap/GeneralizedCohomology/README.md`, lines 1038–1064: §2.11, on main, now cites a family added by this pull request for statements it planned first; ownership passes from a roadmap on main to a new one, and §2.11 keeps its own text.
- **Scope.** The two roadmaps cite each other: Part InfinityCategoryFoundations §6.4.1 needs GeneralizedCohomology §2.1, and §2.11 cites that Part. No layer cycle (§2.11 rests on §2.1); the dependency check reports none.
- **Scope.** Part InfinityCategoryFoundations takes the Dwyer–Kan model structure (§12.9.11) from ModelCategoryTheory, Part EnrichedHomotopyTheory, which is not on main (main has Parts AccessibleLimits and WeakFactorizationSystems); §2.11 line 1081 plans the same structure itself.
- **Scope.** The description says another open pull request adds the same three folders with different texts and is to be rebased or closed; which text stands is not decided in the files.
