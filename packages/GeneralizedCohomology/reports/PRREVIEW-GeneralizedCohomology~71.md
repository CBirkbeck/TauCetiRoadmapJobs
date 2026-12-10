# Review of GeneralizedCohomology (pull request #5314 at 1b86216)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 145 changed lines since `8671a3a`. The change adds two sections, G2.12 (left and right properness of the Kan–Quillen model) and G5.8 (finite p-local spectra and p-local Spanier–Whitehead duality), and updates one guide sentence, two Dependencies lines, the downstream consumers and the AlgebraicTopology supplier entry. Both proofs were checked step by step and hold. The two supplier sections G2.12 cites, the eight library declarations the new text names, and the seven Checks were checked as well. The Lean file is unchanged and elaborates. Accepted with no finding and one small correction, which is not blocking. One ownership fact is left for the human reviewers: an open pull request plans Kan–Quillen properness for its own model.

## C01 — The supplier contracts do not list the library declarations that G2.12 cites

A reader who checks what the roadmap takes from Mathlib and Tau Ceti will not find what G2.12 uses. Its *Needs:* line (lines 1981–1984) cites Mathlib `SSet.anodyneExtensions_eq_retracts_transfiniteCompositions` and Tau Ceti `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`, `SSet.exists_lift_cylinder_ι₀_of_mono`, `SSet.exists_lift_cylinder_ι₁_of_mono` and `SSet.Homotopy.toTop`. None of these appears under `### From Mathlib` (line 4864) or `### From Tau Ceti` (line 4891). The change did add the AlgebraicTopology Stage 4.5 entry (line 5061). Mathlib's `sSetTopAdj` is also missing from the list, but G2.1 already used it on `main`. The fix is one entry under each heading, for example "the anodyne extensions as retracts of transfinite compositions of pushouts of coproducts of horn inclusions, for G2.12's right properness" and "Whitehead's theorem, the covering homotopy extension for left and right fibrations, and the realization of a simplicial homotopy, for G2.12". These are additions to the supplier lists, so the supplier-addition rules allow them.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| G2.12 left properness (pushout of a weak equivalence along a monomorphism) | A = ∅; Δ[1] → Δ[0] along the edge 01 of Δ[2] | A = ∅: f weak equivalence forces A′ = ∅, B → B. Δ[2]/edge: realization a disc, contractible; Δ[2] contractible: weak equivalence. | Holds |
| G2.12 left-properness route | the attachment diagrams \|A\| ← \|A\| → \|B\| and \|A′\| ← \|A\| → \|B\| | Pushouts \|B\| and \|B ⊔_A A′\|; legs \|i\| subcomplex inclusions (AT §4.7), closed cofibrations (AT §4.5); componentwise \|f\|, id, id are homotopy equivalences. | Matches AT §4.5's gluing hypotheses |
| G2.12 right properness (pullback of a weak equivalence along a Kan fibration) | E = Δ[1]×K → Δ[1] with K a Kan complex, g = vertex 0 | Pullback K → Δ[1]×K, realization a homotopy equivalence. | Holds |
| G2.12 route, the homotopy h for v = n and v = 0 | n = 1, 2; both end choices | v = n: identity at end 0, constant at end 1 is monotone; the reverse needs n ≤ i, which fails. So ι₀ for v = n and ι₁ for v = 0, as written. | Holds |
| G2.12 route, horn induction | Λ[2,1] = d₀Δ[2] ∪ d₂Δ[2] = {1,2} ∪ {0,1}, k = 1 | Both faces contain 1; intersection {1}; m = 2 step: E₁ → E_{1}, E₁ → E_{01}, E₁ → E_{12} weak equivalences. Λ[1,k] = {k}, m = 1. | Holds |
| G2.12 route, the class M | coproduct, pushout, transfinite composite, retract | Base change preserves colimits and monos (sSet colimits are universal); each base-changed map is a mono and a weak equivalence, so a trivial cofibration of G2.1; retract built over B′ → B. | Holds |
| G2.12 Check 1 | {1} → Δ[1], g = {0} → Δ[1] | Horn Λ[1,1] = {1} with Δ[1] → Δ[1] the identity: no lift to Δ[0]. Pullback ∅ → Δ[0]: π₀ 0 versus 1. | True |
| G2.12 Check 2 | e : Δ[1] → C = Δ[1]/∂Δ[1] | e surjective, so the pushout of Δ[1] → Δ[0] is Δ[0]; \|C\| = S¹, π₁ = ℤ versus 0. | True |
| G2.12 Check 3 | Δ[1] → Δ[2] onto the edge 01 | Δ[2]/Δ[1]: triangle with one edge collapsed, a disc; π_* trivial on both sides. | True |
| G5.8 definition of p-local | p = 2: S/2, Hℤ, Hℚ | π₂(S/2) = ℤ/4, odd integers invertible: p-local. 3 not invertible on ℤ: Hℤ not 2-local. Hℚ: 2-local. | Consistent |
| G5.8 closure of Sp_(p) | ⋁S_(p); X∧Y; F(V,X) | ⊕ℤ_(p)-modules are ℤ_(p)-modules; (X∧Y) ≃ (X∧Y)_(p); m prime to p is an equivalence on X, so also on F(V,X). | Holds |
| G5.8 compact ⇔ dualizable ⇔ finite p-local | S_(p); ⋁_(j≥0)S_(p); S/p | S_(p): [S_(p),X] = π₀X, compact; H₀ = ℤ_(p) not finitely generated, so not compact in Sp. The infinite wedge: identity meets every summand. S/p finite. | Holds |
| G5.8 duality D_(p)V∧X ≃ F(V,X) | V = S/p, X = HF_p; X = Hℤ | π₀: F_p = F_p; π₋₁: F_p = H¹(S/p;F_p) = F_p. Hℤ (not p-local): Hom(ℤ_(p),ℤ) = 0 versus ℤ_(p), as Check 2 says. | Holds; hypothesis needed |
| G5.8 route, compact ⇒ retract | V = S_(p) = hocolim of S under integers prime to p | Each (P_α)_(p) ≃ S_(p), j_α equivalences; colim[V,(P_α)_(p)] = ℤ_(p) = [V,V]. | Holds |
| G5.8 Check 3 | D(S/p) | Dualize S →p S → S/p: D(S/p) = fib(p) = Σ⁻¹S/p; local, since its groups are killed by p². | True |
| How-to-read sentence (line 64–67) | heading order at this head | 2.11 at line 1028, 2.12 at line 1929, Examples at 1998: G2 closes with G2.12. | True |
| Downstream consumers (lines 4762–4765) | EtaleHomotopyTypes §§0.2, 0.3, 6.2; ChromaticHomotopyTheory Layer 0 | EtaleHomotopyTypes lines 75, 83, 835 need Kan–Quillen properness; ChromaticHomotopyTheory lines 79, 458 cite G5.8 at this head. | True |

Supplier citations of the changed sections (at this head; neither section is touched by this pull request's changes to AlgebraicTopology, whose hunks start at lines 104, 121, 1809 and 4471):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.12 (G2.12) | AlgebraicTopology §4.5 | yes | yes | gluing comparison for maps of attachment diagrams that are homotopy equivalences, closed-cofibration legs; CW inclusions as closed cofibrations |
| §2.12 (G2.12) | AlgebraicTopology §4.7 | yes | yes | realization CW structure; sub-simplicial inclusions are CW subcomplexes |
| §G2.12 | GeneralizedCohomology §G2.1 | yes | yes | model axioms, two out of three, trivial cofibrations lift against Kan fibrations |
| §G5.8 | GeneralizedCohomology §§G2.4, G3.4, G3.7, G3.9, G5.1 | yes | yes | compact generator and cell approximation; telescope as cofibre of 1−shift; compactness of finite cell spectra; smashing p-localization with universal property; DP∧E ≃ F(P,E) |

- Previous review: written for another pull request's head (the InfinityCategoryTheory paragraph of §2.11), which is not in this head. It raised no finding, so this head had nothing to repair.
- Record: merge base against head: 141 insertions, 4 deletions. The deletions are the guide sentence and the two Dependencies lines, now extended. No layer, item or heading is removed or retitled, and the ids 2.12 and 5.8 occur nowhere in the README at the merge base.
- Library declarations opened at the pins: Mathlib `sSetTopAdj` (`AlgebraicTopology/SingularSet.lean`) and `SSet.anodyneExtensions_eq_retracts_transfiniteCompositions` (`AlgebraicTopology/SimplicialSet/AnodyneExtensions/Basic.lean`). Tau Ceti `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv` (`AlgebraicTopology/Homotopy/Whitehead.lean`, which assumes CW type on both sides), `SSet.exists_lift_cylinder_ι₀_of_mono` and `SSet.exists_lift_cylinder_ι₁_of_mono` (`AlgebraicTopology/SimplicialSet/AnodyneExtensions/Cylinder.lean`, which assume a left or right fibration and a mono) and `SSet.Homotopy.toTop` (`AlgebraicTopology/SimplicialSet/PrismRealization.lean`). Neither pin has properness of a simplicial model structure or p-local spectra.
- Source locators checked: neither new section carries a locator. Of the seeded sample, G2.1, G2.4, G3.7 and G3.9 are cited by the new sections, and the locators behind what G5.8 uses were checked: SchwedeSymSpec Ch. II Prop. 5.2, printed p. 256 (line 13454); Lemma 5.6, p. 257 (line 13539); Thm 7.4, p. 292 (line 15467); Thm 9.2, p. 300 (line 15958); Thm 9.9, p. 304 (line 16150); HSS2000 Cor. 5.3.8, p. 56 (line 2634). Each supports the statement as written. The other eleven sampled targets lie in untouched, unaffected text and were not reread.
- Automatic checks: every check passes. Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Outside the ten folders this pull request names, nothing changes.
- Elaboration of `Suggested.lean` (unchanged): seven `sorry` warnings (lines 80, 96, 134, 155, 173, 189, 204) and nothing else. The worker's signature listing has two phantom entries, `and` and `of`, read from docstring words at lines 91–92; no declaration has those names.
- Headlines: neither new section is a headline in the Summary. G5.8 is not statable at the pins (there is no stable homotopy category). G2.12 could be stated on the carriers of `kanQuillen_modelCategory`, but the file's practice is headlines only.
- Pull request text: the description's sentences about this folder agree with the head: the table row for GeneralizedCohomology, the note that right properness is derived without the Serre-fibration theorem, the one changed guide sentence, and "every cited roadmap is on main".

Overlap check: read StableHomotopyKTheory, TopologicalKTheory and AlgebraicTopology on main, BordismFormalGroups, ChromaticHomotopyTheory and EtaleHomotopyTypes at this head, and ModelCategoryTheory Part KanQuillen in the open pull request #4663. Properness of G2.1's Kan–Quillen model, whose weak equivalences are defined by realization: owner GeneralizedCohomology G2.12. Part KanQuillen states left properness (§1.2.2) and right properness (§2.3.1) for its own combinatorial structure, whose weak equivalences are `SSet.IsWeakHomotopyEquivalence`, and owns the comparison of the two structures (§6.1.1); see the human reviewers' section. Finite p-local spectra, their compactness and p-local duality: owner GeneralizedCohomology G5.8. BordismFormalGroups uses finite p-local spectra but states neither their compactness nor their duality. Nothing else is shared. Ownership against the other open pull requests was checked through the overlap facts, which list no dropped id and no doubly added id; #5273 also changes this README and merges cleanly with this one.

Source independence: changed passages only; 5 passages compared with 1 source (SchwedeSymSpec: G5.8's definition against Thm 9.2, its first API bullet against Thm 7.4, its dualizable-implies-compact route against the proof of Thm 7.4 (ii)⇒(iii), its first Check against Prop. 5.2, and its compact-generation step against Lemma 5.6), none shared. G2.12's route is not that of any text in the cache. Largest share of locators as in the previous review: LurieHTT, 28 of about 103. The change adds sections inside layers and no layer, so the arrangement was not compared.

Research link: Layers 2–3 give the Kan–Quillen model of Quillen (1967) and the stable homotopy category of Hovey, Shipley and Smith (2000). G5.8's finite p-local spectra and duality are the input ChromaticHomotopyTheory's Layer 0 consumes, and G2.12's properness is the input EtaleHomotopyTypes needs for Isaksen's pro-simplicial model structure. This rests on the README's Summary, §G2.1, §G2.4 and Downstream consumers.

## Not verifiable

- QuillenHA, ABSClifford, McDuffSegal, SegalCategories and JoachimKO are recorded as uncertified and were not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- **Scope.** The open pull request #4663 (ModelCategoryTheory, Part KanQuillen, `README.md` §§1.2.2 and 2.3.1) states left and right properness for its combinatorial Kan–Quillen structure. InfinityCategoryFoundations (#5273, line 1452) cites them. G2.12 states the same for G2.1's structure.
