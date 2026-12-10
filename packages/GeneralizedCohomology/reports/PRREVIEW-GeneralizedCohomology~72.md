# Review of GeneralizedCohomology (pull request #5273 at 06da7f0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `c5f5a3e`: the paragraph of §2.11 that cites the three Parts of InfinityCategoryTheory was rewritten for their regrouped numbering and now also cites the pushout-product property, the invariance of slices and the recognition of equivalences. All 37 section citations in it were opened at this head; each exists and states what the paragraph says of it, and the statements behind them were recomputed on small instances. Accepted with no finding; three small corrections and one format note carried over from the previous review, none blocking. The four points for the human reviewers stand.

## C01 — Scope and ownership still says that G2.11 owns "the model structures" and all quasicategorical foundations, and no list of suppliers names the family the paragraph cites

A reader who starts from the bookkeeping sections learns nothing of the paragraph: "G2.11 owns the model structures, straightening and the theorems about these objects, not the objects" (Scope and ownership, line 4707) and "G2.11's enriched, quasicategorical, straightening, coherent-diagram, stable and operadic foundations are owned here" (line 4732) disagree with lines 1038–1081, which cite Parts InfinityCategoryFoundations and CartesianFibrations for the Joyal, covariant, contravariant and marked model structures. The Layer 2 Dependencies (line 1981: "G2.11 uses G2.1–2.5 and G2.9 and precedes G5.7") and `## Exact supplier contracts` do not name the family either.

The smallest change is one clause in each of the two Scope sentences, for instance "except the statements that §2.11 cites from InfinityCategoryTheory". The author would also either add the three Parts to the Dependencies line and the supplier contracts, or say in the paragraph that it records a boundary and that §2.11's own routes stay as written.

## C02 — One statement of §2.11 that Part CartesianFibrations also states is still missing from the list

"the statements of this item that coincide with them cite them" (lines 1040–1041). §2.11 plans that "Cartesian edges over Δ[0] are exactly equivalences" (lines 1448–1449); this is the case `D = Δ[0]` of Part CartesianFibrations §1.1.3, which the list does not cite. (The other statement named in the previous review, the recognition of equivalences, is now cited as §12.3.1.) Add §1.1.3, or write "the following statements of this item cite them".

## C03 — The sentence on Part Straightening still omits that the classification is of essentially small fibrations

"Part Straightening classifies coCartesian fibrations by functors to Kerodon's `QC` (Part Straightening §4.3.11), left fibrations by functors to `𝒮` (Part Straightening §4.3.12) and Cartesian fibrations …" (lines 1071–1076). The three cases are now named, each with its section, but all three sections are bijections for essentially small fibrations only, and §4.3.11 says that the hypothesis cannot be omitted: over `Δ[0]` a coCartesian fibration is an ∞-category, and one that is not essentially small is the fibre of no functor `Δ[0] → QC`. Write "classifies essentially small coCartesian fibrations …".

## N01 — "composition and base change (Part CartesianFibrations §1.3.3, §1.3.11)" gives the two sections in the other order

§1.3.3 is base change and §1.3.11 is composition (lines 1065–1066); "base change and composition" would match.

## Previous findings

The previous review, of `c5f5a3e`, had no finding (no R01); its small corrections and format note are accounted for here.

- C01 (previous) — not repaired: "G2.11 owns the model structures, straightening and the theorems about these objects" (line 4707) is unchanged; no supplier list names the family. Written again as C01.
- C02 (previous) — repaired: "its fibrations and fibrant objects (Part InfinityCategoryFoundations §7.6.1, §7.6.3, §7.6.4)"; the pushout-product property is cited separately as §7.7.2.
- C03 (previous) — partly repaired: the recognition of equivalences now cites §12.3.1; Cartesian edges over `Δ[0]` (Part CartesianFibrations §1.1.3) are still not listed. Written again as C02.
- C04 (previous) — partly repaired: coCartesian, left and Cartesian fibrations are named with §4.3.11, §4.3.12, §7.3.3 and `Bᵒᵖ → QC`; "essentially small" is still absent. Written again as C03.
- N01 (previous) — not repaired: "composition and base change (Part CartesianFibrations §1.3.3, §1.3.11)". Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Sampled target §2.11: categorical equivalences (FND §7.3.3) agree with the rigidification definition (FND §12.4.12) | `Λ[2,1] → Δ[2]`; fold `Δ[0]⊔Δ[0] → Δ[0]` | Horn: `Hom(0,2)` is `Δ[0] → Δ[1]`, weak equivalence; `π₀` bijective (trivial Kan fibration). Fold: hom `∅ → Δ[0]` fails; `π₀` map 2 → 4 for `C = Δ[0]⊔Δ[0]` fails. | Agree |
| "Mathlib's `SimplicialNerve` is `N^hc` of the conjugate simplicial category, the same §1.0.3" | text of §1.0.3 | §1.0.3: `N^hc(C)` realized as `SimplicialNerve (C^c)`, and `N^hc(C^c) ≅ SimplicialNerve C`; 2-simplex is an edge `f₂₁∘f₁₀ → f₂₀`. | Holds |
| Joyal "fibrations and fibrant objects (§7.6.1, §7.6.3, §7.6.4)" | `Λ[2,1]`; `{0} → J` | §7.6.4 (a): fibrant iff ∞-category; `Λ[2,1]` is not. §7.6.3 (a): fibrations are isofibrations; `{0} → J` inner fibration, `0 → 1` does not lift: not a fibration, as a non-invertible trivial cofibration must be. | Holds |
| "pushout-product property of the Joyal structure (§7.7.2)" | `i = ∅ → Δ[0]`; `i = {0} → J`, `j = ∂Δ[1] → Δ[1]` | First: pushout-product is `j`. Second: source `J ∪ Δ[1] ∪ J` and target `J × Δ[1]` both equivalent to `Δ[1]`; categorical equivalence. | Holds |
| "invariance of slices under equivalence (§10.3.10)"; §2.11 lines 1451–1452 | `G = {0} → J`, `F` the vertex 0 | `Δ[0]_{/0} = Δ[0]`; `J_{/0}` has objects `0 → 0`, `1 → 0` and is a contractible Kan complex: equivalence. §2.11 states the same with HTT 1.2.9.3, which §10.3.10 cites. | Agree |
| "recognition of equivalences as the fully faithful and essentially surjective functors (§12.3.1)"; §2.11 lines 1430–1432 | `Δ[0] → J`; `∂Δ[1] → Δ[1]` | First: fully faithful, `1 ≅ 0`: equivalence. Second: essentially surjective, `Hom(0,1)` is `∅` against a point: not fully faithful, not an equivalence. | Agree |
| "`Path ⊣ N^hc` as a Quillen equivalence (§12.4.10, §12.4.13)" | the two sections | §12.4.10: counit a weak equivalence for locally Kan `C`. §12.4.13: Quillen equivalence, Joyal against Dwyer–Kan. | Holds |
| "composition and base change (§1.3.3, §1.3.11)" | the two sections | §1.3.3: base change, with Cartesian edges detected by the pullback. §1.3.11: composition, edge `(q∘p)`-Cartesian iff `p`-Cartesian over a `q`-Cartesian edge. | N01 |
| "classifies coCartesian fibrations by functors to Kerodon's `QC` (§4.3.11)" | `C = Δ[0]`; a large ∞-category | `π₀(QC^≃)` = classes of small ∞-categories = classes of essentially small ones; an ∞-category not essentially small has no classifying vertex. | C03 |
| "left fibrations by functors to `𝒮` (§4.3.12)" | `C = Δ[0]` | `π₀(𝒮^≃)` = homotopy types of small Kan complexes = classes of essentially small left fibrations over a point. | Holds up to C03 |
| "Cartesian fibrations over a simplicial set `B` by functors `Bᵒᵖ → QC` (§7.3.3)" | `B = Δ[1]` | Cartesian lifts with given target give a functor from the fibre over 1 to the fibre over 0, a functor `Δ[1]ᵒᵖ → QC`; variance as written. | Holds up to C03 |
| "Cartesian edges over Δ[0] are exactly equivalences" (line 1448) | CF §1.1.3 | §1.1.3: for `D = Δ[0]` the `q`-Cartesian edges, `q`-coCartesian edges and isomorphisms coincide; not in the list. | C02 |

The rows of the previous review for statements the change does not touch stand as in the previous review, of `c5f5a3e`.

Supplier citations of the changed passage (all at this head; "FND" = Part InfinityCategoryFoundations, "CF" = Part CartesianFibrations, "STR" = Part Straightening):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.11 | FND §1.0.3 | yes | yes | `N^hc`, realized as `SimplicialNerve (C^c)` |
| §2.11 | FND §1.0.5 | yes | yes | `Path ⊣ N^hc` |
| §2.11 | FND §7.3.3 | yes | yes | categorical equivalences, `π₀` of cores |
| §2.11 | FND §12.4.12 | yes | yes | equivalent to `Path[f]` a weak equivalence |
| §2.11 | FND §7.6.1 | yes | yes | Joyal model structure |
| §2.11 | FND §7.6.3 | yes | yes | fibrations are the isofibrations |
| §2.11 | FND §7.6.4 | yes | yes | fibrant objects are the ∞-categories |
| §2.11 | FND §7.2 | yes | yes | core; names `SSet.core` |
| §2.11 | FND §9.1.4 | yes | yes | contravariant structure over `A` |
| §2.11 | FND §9.1.5 | yes | yes | covariant structure over `A` |
| §2.11 | FND §9.6.5 | yes | yes | cone criterion, both directions |
| §2.11 | FND §9.7 | yes | yes | §9.7.2: simplicial model categories |
| §2.11 | FND §12.4.10 | yes | yes | counit a weak equivalence |
| §2.11 | FND §12.4.13 | yes | yes | Quillen equivalence |
| §2.11 | FND §7.7.2 | yes | yes | pushout-product; cartesian monoidal model category |
| §2.11 | FND §10.3.10 | yes | yes | slices and coslices under an equivalence |
| §2.11 | FND §12.3.1 | yes | yes | equivalence iff essentially surjective and fully faithful |
| §2.11 | CF §1.2.1 | yes | yes | morphism-space criterion |
| §2.11 | CF §2.2.3 | yes | yes | fiberwise equivalence theorem |
| §2.11 | CF §1.3.3 | yes | yes | base change |
| §2.11 | CF §1.3.11 | yes | yes | composition |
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
| §2.11 | STR §4.3.11 | yes | yes, for essentially small fibrations | C03 |
| §2.11 | STR §4.3.12 | yes | yes, for essentially small fibrations | left fibrations, values in `𝒮` |
| §2.11 | STR §7.3.3 | yes | yes, for essentially small fibrations | Cartesian fibrations, `Cᵒᵖ → QC` |
| §2.11 | STR §3.0.1 | yes | yes | `SSet.catInfty ≅ QC` by `X ↦ Xᵒᵖ` |

- Seeded sample: of the fifteen sampled targets only §2.11 lies in changed text; the fourteen others are untouched and were not reread.
- Source locators checked against the text: none new; the changed paragraph carries no source locator, and the three HTT locators behind §2.11's definitions stand as in the previous review.
- Library declarations opened at the pin: none new; the change names `SimplicialNerve` and `SSet.catInfty` as before.
- Cross-roadmap citations resolved: the 35 rows of the table (37 section ids, §5.2.2 to §5.2.7 counted singly), at this head; the "cites" lines for GeneralizedCohomology §2.11 in the three Parts' consumer lists give the same section ids as the paragraph.
- Record: against the merge base the README has 45 insertions and no deletion; no layer, item, heading or Lean declaration removed, renumbered or retitled.
- Automatic checks: every check passes at this head. Dependency check output: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the folders the pull request adds, it changes nothing but this README.
- Elaboration of `Suggested.lean`: seven `sorry` warnings (lines 80, 96, 134, 155, 173, 189, 204) and nothing else; the file is unchanged since `c5f5a3e`, so no declaration was probed or compared again with `#check`.
- Pull request text: the title names the new family; the description's sentences on this roadmap (one file touched outside the family, a new paragraph of §2.11 citing the three Parts, the two targets that stay with §2.11) agree with the head.

Overlap check: read StableHomotopyKTheory, TopologicalKTheory and AlgebraicTopology on main (no quasicategorical object in any of them), and the three Parts of InfinityCategoryTheory in this pull request. `Path ⊣ N^hc`, categorical equivalences, the Joyal, covariant, contravariant and marked model structures, slice invariance, the recognition of equivalences, the criteria for Cartesian edges: stated by Parts InfinityCategoryFoundations and CartesianFibrations and cited by §2.11. Marked straightening as a Quillen equivalence and the equivalence with `Fun(S, Cat∞)` natural in the base: owner §2.11, named so in Part Straightening and in the family index. The eight other open pull requests that change this roadmap merge cleanly with this one; no cited id is dropped and none is doubly added.

Source independence: changed passages only; the paragraph is a list of section references in the roadmap's own words and carries no source locator, so no passage was to be compared (0 passages, 0 sources). Largest share as in the previous review: LurieHTT, 28 of about 103 locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 give the stable homotopy category of Hovey, Shipley and Smith (2000); §2.11 gives the quasicategorical enhancements in the sense of Lurie, *Higher Topos Theory* (2009), which BordismFormalGroups and EllipticCohomology consume; G5.5 uses the operator model of KO of Joachim (2001) and Hebestreit–Sagave (2020). This rests on the README's Summary, §2.11 and References.

## Not verifiable

- Kerodon is not among the texts held for this roadmap; what the Parts attribute to it (tags, the convention for `N^hc`) is taken from the Parts' own statements, not from Kerodon's text.
- QuillenHA, ABSClifford, McDuffSegal, SegalCategories and JoachimKO are recorded as uncertified and were not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- **Scope.** `TauCetiRoadmap/GeneralizedCohomology/README.md`, lines 1038–1081: §2.11, on main, cites a family added by this pull request for statements it planned first; ownership passes from a roadmap on main to a new one, and §2.11 keeps its own text.
- **Scope.** The two roadmaps cite each other: Part InfinityCategoryFoundations §6.2.3 needs GeneralizedCohomology §2.1, and §2.11 cites that Part. No layer cycle (§2.11 rests on §2.1); the dependency check reports none.
- **Scope.** Part InfinityCategoryFoundations §12.4.13 takes the Dwyer–Kan model structure from ModelCategoryTheory, Part EnrichedHomotopyTheory, which is not on main (main has Parts AccessibleLimits and WeakFactorizationSystems); §2.11 plans the same structure itself.
- **Scope.** The description says another open pull request adds the same three folders with different texts and is to be rebased or closed; which text stands is not decided in the files.
