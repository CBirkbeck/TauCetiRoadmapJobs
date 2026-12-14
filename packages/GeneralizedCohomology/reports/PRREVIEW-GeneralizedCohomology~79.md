# Review of GeneralizedCohomology (pull request #5314 at 28c861e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `c153c4a` (0 lines), so this round read the pull request's title and description against the folder's change and this head. Every sentence of the description about GeneralizedCohomology holds at this head: the two new units §2.12 (G2.12) and §5.8 (G5.8), the changed sentence of "How to read the build", the route of G2.12's right properness, and the consumers named for the two units. Accepted with no finding and no small correction; one format note carried from the previous review, one question on the counts in the title, and one ownership fact left for the human reviewers, as before.

## N01 — Two citations of §4.0 in *Dependencies* lines do not say that only its topological block is used

In the *Dependencies* of Layer 4 ("G4.6 uses G2.9, §4.0 and …") and of Layer 5 (line 4730, "G5.0 uses G2.9, G3.10, §4.0, …"), "§4.0" also covers the smooth block G4.0b, while §4.0 itself says classifier consumers need only G4.0a. "§4.0 (its block G4.0a)" would read exactly. These lines are main's text, not this pull request's change: an offer for whichever change next touches them.

## Questions for the author

- The title says "Close 19 declared supplier gaps". The description counts 19 *new units*, and of declarations: 17 that become citations, 9 that have their statement and keep their token, 2 that ChromaticHomotopyTheory now states itself, and "of the 33 requests … 10 are not closed" (so 23). Which of these is the title's 19? If it is the number of new units, "Add 19 supplier units closing declared gaps" would say so. I could not settle it: the counts run over ten folders, and the description as I received it is cut before its end.

## Previous findings

- The previous review (of `c153c4a`) had no finding (no R01) and no small correction. Its format note N01 concerns main's text, which this head leaves as it was; it is written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Description: "GeneralizedCohomology §2.12 (G2.12), §5.8 (G5.8)" in the table of new units | headings added against main | Two headings added, `### 2.12 … (G2.12)` and `### 5.8 … (G5.8)`; none removed or retitled; 156 insertions, 4 deletions, no Lean declaration changed. | Holds |
| Description: "G2 closes with the properness of the Kan–Quillen model in G2.12" | README line 66–68 | Head reads "…foundations of G2.11 …, and closes with the properness of the Kan–Quillen model in G2.12". | Holds |
| Description: G2.12 derives right properness without "realization of a Kan fibration is a Serre fibration" | route of §2.12 | Route: cylinder lifts over Δ[n], union-of-faces induction, class M of monomorphisms, anodyne retracts, factorization; realization used only for homotopies (`SSet.Homotopy.toTop`). | Holds |
| Description: G5.8 closes for ChromaticHomotopyTheory; G2.12 for EtaleHomotopyTypes, token kept | tokens at merge base and head | Chromatic `gap:p-local-finite-duality`: 2 at merge base, 0 at head, replaced by "§G5.8" (lines 79, 484). EtaleHomotopyTypes `gap:kan-quillen-properness` still at lines 75, 83, 835, 1018; folder unchanged. | Holds |
| Description: Chromatic Layer 5 Dependencies list "GeneralizedCohomology Layer 2 and §G3.9" | ChromaticHomotopyTheory README line 424 | Line reads "…GeneralAlgebraicKTheoryPartII §1.3; GeneralizedCohomology Layer 2 and §G3.9; ModularCurves…". | Holds |
| G2.12 Checks (the statement the description cites) | vertex 1 → Δ[1] pulled back at vertex 0; C = Δ[1]/∂Δ[1]; Δ[1] ⊂ Δ[2] | Pullback empty vs Δ[0]: π₀ of sizes 0 and 1. Pushout of Δ[1] → Δ[0] along e is Δ[0]; π₁\|C\| = ℤ ≠ 0. Δ[2] with an edge collapsed: a disc, contractible. | Checks true, separate the hypotheses |
| G5.8 Check "the target must be p-local" | V = S_(p), X = Hℤ | `π₀Fᴿ(S_(p),Hℤ) = Hom(ℤ_(p),ℤ) = 0`; `π₀(S_(p)∧Hℤ) = ℤ_(p)`; differ. S/2: π₂ = ℤ/4, killed by p² = 4, not by 2. | True |

The rows for untouched statements stand as in the previous review, of `c153c4a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.12 (G2.12) | AlgebraicTopology §4.5 | yes | yes | "4.5 Cofibrations and CW transport" owns the homotopy-pushout gluing comparison along closed cofibrations |
| §2.12 (G2.12) | AlgebraicTopology §4.7 | yes | yes | "4.7 Simplicial realizations": realization CW structure, sub-simplicial inclusions are subcomplexes |

- Changed lines read: none in the folder since `c153c4a`; the three files changed since then lie in GeneralAlgebraicKTheoryPartII and GeometricTopology, folders of this pull request with reviews of their own. Outside the ten folders the pull request names, the diff against main is empty.
- Source locators: no passage changed, so none checked this round; of the seeded sample, no target lies in a changed passage.
- Library declarations opened at the pin (4, named by §2.12): Mathlib `SSet.anodyneExtensions_eq_retracts_transfiniteCompositions` (`AlgebraicTopology/SimplicialSet/AnodyneExtensions/Basic.lean`); Tau Ceti `SSet.exists_lift_cylinder_ι₀_of_mono`, `…ι₁_of_mono` and `SSet.Homotopy.toTop` (`AlgebraicTopology/SimplicialSet/PrismRealization.lean`) are present.
- Cross-roadmap citations resolved: 2 rows above, plus the consumers' citations of G5.8 and G2.12 (ChromaticHomotopyTheory lines 79 and 484, EtaleHomotopyTypes lines 75, 83, 835); none missing.
- Automatic checks: all pass. Dependency check: `depcheck: 29 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: seven `sorry` warnings (lines 80, 96, 134, 155, 173, 189, 204), nothing else.
- Pull request text: 6 sentences or table rows about this folder compared with the head (first five rows above and "the other changes to suppliers are entries added to their own lists": the four changed old lines are the "How to read the build" sentence and two *Dependencies* lines that gain a closing sentence); none contradicted, no change of this folder left unstated.

Overlap check: read StableHomotopyKTheory, TangentialBordism and AlgebraicTopology; nothing shared beyond what the earlier reviews recorded (properness of §G2.1's Kan–Quillen model: owner GeneralizedCohomology G2.12; finite p-local spectra and p-local duality: owner GeneralizedCohomology G5.8). No dropped, revision-only or doubly added id; the two other open pull requests that change this roadmap merge cleanly with this one.

Source independence: changed passages only; 0 passages compared with 0 sources (no passage of the folder changed since `c153c4a`); largest share LurieHTT, 28 of about 103 locators (count of the earlier review); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 give Quillen's (1967) Kan–Quillen model and the stable homotopy category of Hovey, Shipley and Smith (2000); G5.8 is the input of ChromaticHomotopyTheory's Layer 0 and G2.12 that of EtaleHomotopyTypes' pro-simplicial model structure (Isaksen). Rests on the README's Summary, §§G2.1, G2.4 and Downstream consumers.

## Not verifiable

- The description beyond the point where the quoted copy is cut (inside "Notes for review", at the bullet on Tau Ceti names in GeometricTopology text): not read, so not checked against the head.
- QuillenHA, ABSClifford, McDuffSegal, SegalCategories and JoachimKO are recorded as uncertified and were not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- **Scope.** The open pull request #4663 (ModelCategoryTheory, Part KanQuillen, README §§1.2 and 2.3.1) states left and right properness for its combinatorial Kan–Quillen structure and, in §6.1.1, identifies it with §G2.1's; G2.12 states properness for §G2.1's.
