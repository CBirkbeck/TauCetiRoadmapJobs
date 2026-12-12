# Review of GeneralizedCohomology (pull request #5273 at 753287a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `06da7f0` (0 lines), so this round checked the pull request's title and description against this head and re-resolved the 37 section citations of the §2.11 paragraph against the three Parts of InfinityCategoryTheory, which did change. Every cited section still exists under its id and states what the paragraph says of it, and the description's sentences on this roadmap agree with the head. Accepted with no finding; the three small corrections and the one format note of the previous review are not repaired and are written again, none blocking. The four points for the human reviewers stand.

## C01 — Scope and ownership still says that G2.11 owns "the model structures" and all quasicategorical foundations, and no list of suppliers names the family the paragraph cites

A reader who starts from the bookkeeping sections learns nothing of the paragraph: "G2.11 owns the model structures, straightening and the theorems about these objects, not the objects" (Scope and ownership, line 4707) and "G2.11's enriched, quasicategorical, straightening, coherent-diagram, stable and operadic foundations are owned here" (line 4732) disagree with lines 1038–1081, which cite Parts InfinityCategoryFoundations and CartesianFibrations for the Joyal, covariant, contravariant and marked model structures. The Layer 2 Dependencies (line 1981: "G2.11 uses G2.1–2.5 and G2.9 and precedes G5.7") and `## Exact supplier contracts` do not name the family either.

The smallest change is one clause in each of the two Scope sentences, for instance "except the statements that §2.11 cites from InfinityCategoryTheory". The author would also either add the three Parts to the Dependencies line and the supplier contracts, or say in the paragraph that it records a boundary and that §2.11's own routes stay as written.

## C02 — One statement of §2.11 that Part CartesianFibrations also states is missing from the list

"the statements of this item that coincide with them cite them" (lines 1040–1041). §2.11 plans that "Cartesian edges over Δ[0] are exactly equivalences" (lines 1448–1449); this is the case `D = Δ[0]` of Part CartesianFibrations §1.1.3, which the list does not cite. Add §1.1.3, or write "the following statements of this item cite them".

## C03 — The sentence on Part Straightening omits that the classification is of essentially small fibrations

"Part Straightening classifies coCartesian fibrations by functors to Kerodon's `QC` (Part Straightening §4.3.11), left fibrations by functors to `𝒮` (Part Straightening §4.3.12) and Cartesian fibrations …" (lines 1071–1076). All three sections are bijections for essentially small fibrations only, and §4.3.11 says that the hypothesis cannot be omitted: over `Δ[0]` a coCartesian fibration is an ∞-category, and one that is not essentially small is the fibre of no functor `Δ[0] → QC`. Write "classifies essentially small coCartesian fibrations …".

## N01 — "composition and base change (Part CartesianFibrations §1.3.3, §1.3.11)" gives the two sections in the other order

§1.3.3 is base change and §1.3.11 is composition (lines 1065–1066); "base change and composition" would match.

## Previous findings

The previous review, of `06da7f0`, had no finding (no R01); its small corrections and format note are accounted for here.

- C01 (previous) — not repaired: "G2.11 owns the model structures, straightening and the theorems about these objects, not the objects" (line 4707) is unchanged; no supplier list names the family. Written again as C01.
- C02 (previous) — not repaired: "In particular Cartesian edges over Δ[0] are exactly equivalences" (lines 1448–1449) is still not matched by a citation of Part CartesianFibrations §1.1.3. Written again as C02.
- C03 (previous) — not repaired: "Part Straightening classifies coCartesian fibrations by functors to Kerodon's `QC`"; "essentially small" is still absent. Written again as C03.
- N01 (previous) — not repaired: "composition and base change (Part CartesianFibrations §1.3.3, §1.3.11)". Written again as N01.

## Verified sound

The folder's diff since `06da7f0` is empty and changes no statement; the rows are for statements the §2.11 paragraph cites, recomputed against the Parts as they are at this head.

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| "`QC` is isomorphic to `SSet.catInfty` … by an isomorphism acting by C ↦ Cᵒᵖ on vertices (Part Straightening §3.0.1)" | `C` the nerve of the poset `a < b`, `a < c`; `Δ[n]` | `C` has an initial and no terminal object, `Cᵒᵖ` a terminal and no initial one: `C ≇ Cᵒᵖ`, so the isomorphism is not the identity on vertices. `Δ[n]ᵒᵖ ≅ Δ[n]` by `i ↦ n − i`. | Holds; §3.0.1 says the same |
| "classifies coCartesian fibrations by functors to Kerodon's `QC` (§4.3.11)" | base `Δ[0]`; an ∞-category that is not essentially small | `π₀(QC^≃)` is the set of classes of small ∞-categories; a non-essentially-small one has no classifying vertex. §4.3.11 at this head: bijection for essentially small fibrations. | C03 |
| "Cartesian fibrations over a simplicial set `B` by functors `Bᵒᵖ → QC` (§7.3.3)" | `B = Δ[1]` | A Cartesian lift with target given sends the fibre over 1 to the fibre over 0: a functor on `Δ[1]ᵒᵖ`. §7.3.3 at this head: `π₀(Fun(Cᵒᵖ, QC)^≃)`, essentially small. | Holds up to C03 |
| "composition and base change (§1.3.3, §1.3.11)" | the two sections at this head | §1.3.3: stability under base change. §1.3.11: composition theorem, for `p : X ⟶ Y`, `q : Y ⟶ Z`. | N01 |
| "Cartesian edges over Δ[0] are exactly equivalences" (line 1448) | Part CartesianFibrations §1.1.3, `D = Δ[0]` | §1.1.3: isomorphisms are the cartesian edges over isomorphisms; every edge of `Δ[0]` is an identity, so cartesian = isomorphism. Not in the paragraph's list. | C02 |

The rows for untouched statements stand as in the previous review, of `06da7f0`.

Supplier citations of the §2.11 paragraph, resolved again at this head ("FND" = Part InfinityCategoryFoundations, "CF" = Part CartesianFibrations, "STR" = Part Straightening). Each cited section was extracted at `06da7f0` and at this head and the two texts compared; "same" means identical, "reflowed" that only line breaks moved.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.11 | FND §1.0.3 | yes | yes | same; `N^hc`, `SimplicialNerve` of the conjugate |
| §2.11 | FND §1.0.5 | yes | yes | same; `Path ⊣ N^hc` |
| §2.11 | FND §7.3.3 | yes | yes | same; categorical equivalences |
| §2.11 | FND §12.4.12 | yes | yes | same; agreement of the two definitions |
| §2.11 | FND §7.6.1 | yes | yes | same; Joyal model structure |
| §2.11 | FND §7.6.3 | yes | yes | same; fibrations |
| §2.11 | FND §7.6.4 | yes | yes | same; fibrant objects |
| §2.11 | FND §7.2 | yes | yes | same; cores |
| §2.11 | FND §9.1.4 | yes | yes | same; contravariant structure |
| §2.11 | FND §9.1.5 | yes | yes | same; covariant structure |
| §2.11 | FND §9.6.5 | yes | yes | same; comparison with cones |
| §2.11 | FND §9.7 | yes | yes | same (§9.7.1, §9.7.2); simplicial enrichment |
| §2.11 | FND §12.4.10 | yes | yes | same; counit a weak equivalence |
| §2.11 | FND §12.4.13 | yes | yes | same; Quillen equivalence |
| §2.11 | FND §7.7.2 | yes | yes | same; pushout-product |
| §2.11 | FND §10.3.10 | yes | yes | same; slices under equivalence |
| §2.11 | FND §12.3.1 | yes | yes | same; recognition of equivalences |
| §2.11 | CF §1.2.1 | yes | yes | reflowed; morphism-space criterion |
| §2.11 | CF §2.2.3 | yes | yes | reflowed; fiberwise equivalence theorem |
| §2.11 | CF §1.3.3 | yes | yes | same; base change |
| §2.11 | CF §1.3.11 | yes | yes | same; composition |
| §2.11 | CF §5.2.2 | yes | yes | same; marked anodyne classes |
| §2.11 | CF §5.2.3 | yes | yes | same; pushout-product of generators |
| §2.11 | CF §5.2.4 | yes | yes | same; generated class |
| §2.11 | CF §5.2.5 | yes | yes | same; marked left fibrations |
| §2.11 | CF §5.2.6 | yes | yes | same; fibrations and marked edges |
| §2.11 | CF §5.2.7 | yes | yes | reflowed; agreement with HTT's marked anodyne morphisms |
| §2.11 | CF §5.3.1 | yes | yes | same; every marked base |
| §2.11 | CF §5.3.2 | yes | yes | same; fibrant objects over `S^♯` |
| §2.11 | CF §5.5.2 | yes | yes | same; `S = Δ[0]`, Joyal comparison |
| §2.11 | CF §5.4.5 | yes | yes | same; simplicial model category |
| §2.11 | STR §4.3.11 | yes | yes, for essentially small fibrations | same; C03 |
| §2.11 | STR §4.3.12 | yes | yes, for essentially small fibrations | same |
| §2.11 | STR §7.3.3 | yes | yes, for essentially small fibrations | reflowed |
| §2.11 | STR §3.0.1 | yes | yes | reflowed, with a clause added that it has no source locator; statement unchanged |

- Seeded sample: of the fifteen sampled targets only §2.11 lies near the pull request's change; the folder is unchanged since `06da7f0`, so no sampled locator was reread.
- Source locators checked against the text: none; the paragraph carries no source locator.
- Library declarations opened at the pin: none new; no changed passage names one.
- Cross-roadmap citations resolved: the 35 rows above (37 section ids), at this head; the three Parts' consumer lists and "Boundary with GeneralizedCohomology" paragraphs (each under its `## Scope and ownership`) and the family index name §2.11 as the paragraph describes.
- Record: against the merge base the README has 45 insertions and no deletion; no layer, item, heading or Lean declaration removed, renumbered or retitled.
- Automatic checks: every check passes at this head. Dependency check output: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the folders the pull request adds, it changes nothing but this README.
- Elaboration of `Suggested.lean`: seven `sorry` warnings (lines 80, 96, 134, 155, 173, 189, 204) and nothing else; the file is unchanged since `06da7f0`, so no declaration was probed or compared again with `#check`.
- Pull request text: read against this head. The title names the new family. For this roadmap the description says that the pull request touches one file outside the family, that a new paragraph of §2.11 cites the three Parts for the shared statements, that each Part's "Scope and ownership" names §2.11, and that marked straightening as a Quillen equivalence and the identification with `Fun(S, Cat∞)` natural in the base stay targets of §2.11: each agrees with the head, and no section, declaration or supplier of this roadmap is removed. Nothing to correct.

Overlap check: read StableHomotopyKTheory, AlgebraicTopology, TangentialBordism and CharacteristicClasses on main (none states the Joyal, covariant, contravariant or marked model structures, the homotopy coherent nerve or straightening; StableHomotopyKTheory only consumes coCartesian fibrations of ∞-operads from BordismFormalGroups F6.5), and the three Parts of InfinityCategoryTheory in this pull request. `Path ⊣ N^hc`, categorical equivalences, the Joyal, covariant, contravariant and marked model structures, slice invariance, the recognition of equivalences, the criteria for Cartesian edges: stated by Parts InfinityCategoryFoundations and CartesianFibrations and cited by §2.11. Marked straightening as a Quillen equivalence and the equivalence with `Fun(S, Cat∞)` natural in the base: owner §2.11, named so in Part Straightening and in the family index. The nine other open pull requests that change this roadmap merge cleanly with this one; no cited id is dropped and none is doubly added.

Source independence: changed passages only; the folder has no changed passage since `06da7f0`, and the pull request's paragraph is a list of section references in the roadmap's own words with no source locator, so no passage was to be compared (0 passages, 0 sources). Largest share as in the previous review: LurieHTT, 28 of about 103 locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 give the stable homotopy category of Hovey, Shipley and Smith (2000); §2.11 gives the quasicategorical enhancements in the sense of Lurie, *Higher Topos Theory* (2009), which BordismFormalGroups and EllipticCohomology consume; G5.5 uses the operator model of KO of Joachim (2001) and Hebestreit–Sagave (2020). This rests on the README's Summary, §2.11 and References.

## Not verifiable

- Kerodon is not among the texts held for this roadmap; what the Parts attribute to it (tags, the convention for `N^hc`) is taken from the Parts' own statements, not from Kerodon's text.
- QuillenHA, ABSClifford, McDuffSegal, SegalCategories and JoachimKO are recorded as uncertified and were not read; no changed passage cites them.
- The description's sentence that another open pull request adds the same three folders with other texts: that pull request is open and lists folders of these names, but its files were not among those given to this review and were not compared.

## Source issues

- none

## For the human reviewers

- **Scope.** `TauCetiRoadmap/GeneralizedCohomology/README.md`, lines 1038–1081: §2.11, on main, cites a family added by this pull request for statements it planned first; ownership passes from a roadmap on main to a new one, and §2.11 keeps its own text.
- **Scope.** The two roadmaps cite each other: Part InfinityCategoryFoundations §6.2.3 needs GeneralizedCohomology §2.1, and §2.11 cites that Part. No layer cycle (§2.11 rests on §2.1); the dependency check reports none.
- **Scope.** Part InfinityCategoryFoundations §12.4.13 takes the Dwyer–Kan model structure from ModelCategoryTheory, Part EnrichedHomotopyTheory, which is not on main (main has Parts AccessibleLimits and WeakFactorizationSystems); §2.11 plans the same structure itself.
- **Scope.** The description says another open pull request adds the same three folders with different texts and is to be rebased or closed; which text stands is not decided in the files.
