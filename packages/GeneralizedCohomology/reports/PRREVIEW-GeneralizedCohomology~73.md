# Review of GeneralizedCohomology (pull request #5314 at 963e02f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 145 changed lines since `8671a3a`. The change adds G2.12 (left and right properness of the Kan–Quillen model) and G5.8 (finite p-local spectra and p-local Spanier–Whitehead duality), and updates one guide sentence, two Dependencies lines, the downstream consumers and the AlgebraicTopology supplier entry; the folder's text is the same as at the head the previous review read. Both proof routes were recomputed step by step and hold, the supplier sections and the six library declarations G2.12 cites were opened and state what is used, and the seven Checks are true. Accepted with no finding and one small correction (the one the previous review made, still open), not blocking; one ownership fact is left for the human reviewers.

## C01 — The supplier contracts do not list the library declarations that G2.12 cites

A reader who looks under `## Exact supplier contracts` for what the roadmap takes from Mathlib and Tau Ceti does not find G2.12's inputs. Its *Needs:* line (lines 1981–1984) cites Mathlib `SSet.anodyneExtensions_eq_retracts_transfiniteCompositions` and Tau Ceti `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`, `SSet.exists_lift_cylinder_ι₀_of_mono`, `SSet.exists_lift_cylinder_ι₁_of_mono` and `SSet.Homotopy.toTop`; none of them, and no description of them, appears under `### From Mathlib` (line 4864) or `### From Tau Ceti` (line 4891), whereas the AlgebraicTopology Stage 4.5 entry was added (line 5061).

The smallest change is one entry under each heading, for example "the anodyne extensions as the retracts of transfinite compositions of pushouts of coproducts of horn inclusions, for G2.12's right properness" and "Whitehead's theorem for spaces of CW type, the covering homotopy extension for left and right fibrations along a monomorphism, and the realization of a simplicial homotopy, for G2.12".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| G2.12 left properness | A = ∅; Δ[1] → Δ[0] along the edge 01 of Δ[2] | A = ∅ forces A′ = ∅, map B → B. Δ[2] with an edge collapsed: a disc, π_* trivial both sides. | Holds |
| G2.12 left route (gluing) | diagrams \|A\| ← \|A\| → \|B\| and \|A′\| ← \|A\| → \|B\|, map (\|f\|, id, id) | Square commutes: \|f\|∘id = \|f\|. Pushouts \|B\| and \|B ⊔_A A′\|; legs \|i\| CW subcomplex inclusions; three components homotopy equivalences (Whitehead on \|f\|). | Matches AlgebraicTopology §4.5 |
| G2.12 right properness | E = Δ[1]×K over Δ[1], g = vertex 0; E = ∅ | Pullback K → Δ[1]×K, a homotopy equivalence on realizations; ∅ → ∅. | Holds |
| G2.12 route: homotopy h | n = 1, 2; v = n and v = 0 | v = n: (i,0)↦i, (i,1)↦n monotone, identity at end 0 (ι₀, left fibration). v = 0: (i,0)↦0, (i,1)↦i, identity at end 1 (ι₁). (v,t)↦v both. | As written |
| G2.12 route: retraction | lift H with H∘ι₀ = id, H = projection on E_v×Δ[1] | q∘H∘ι₁ = v, so r lands in E_v; r restricted to E_v is the identity; H is a homotopy id ≃ incl∘r. | E_v → E weak equivalence |
| G2.12 route: union of faces, horn | Λ[2,1] = {0,1} ∪ {1,2}; Λ[1,k] = {k} | Intersection {1}, one face containing 1; E_X = E_(X₁) ⊔ E_σ over E_(X₁∩σ) since base change preserves unions. Λ[1,k]: m = 1, a 0-face. | Holds |
| G2.12 route: class M | coproduct, pushout, transfinite composition, retract | Each base change is a mono and a weak equivalence, so a trivial cofibration; retract: e ↦ (s(q(e)), e) maps E to B′×_B E over s. | Closed; contains anodyne maps |
| G2.12 route: factorization | g = t∘j | Base change of t is a trivial fibration; base change of j lies along the Kan fibration C×_B E → C, so in M; composite is B′×_B E → E. | Holds |
| G2.12 Check 1 | {1} → Δ[1], pulled back along {0} → Δ[1] | Λ[1,1] = {1} against id of Δ[1]: no lift. Pullback ∅: π₀ has 0 elements against 1. | True |
| G2.12 Check 2 | e : Δ[1] → Δ[1]/∂Δ[1] | e surjective, pushout a point; π₁ of the circle ℤ against 0. | True |
| G2.12 Check 3 | edge 01 of Δ[2] collapsed | Quotient of a disc by a boundary arc: a disc. | True |
| G5.8 p-local, closure | p = 2: S/2, Hℤ, Hℚ; wedge, X∧Y, F(V,X) | π₂(S/2) = ℤ/4, odd integers invertible; 3 not invertible on ℤ; ℚ fine. X∧Y ≃ X∧S_(p)∧Y; m acts invertibly on F(V,X). | Consistent |
| G5.8 finite ⇒ dualizable ⇒ compact | V = S_(p), S/p | [S_(p),X] = π₀X for local X; [V,⋁X_i] = ⊕[S_(p),D_(p)V∧X_i]. | Holds |
| G5.8 compact ⇒ retract | class of Z with D_(p)V∧Z_(p) ≃ F(V,Z_(p)); V = S_(p) as telescope of S | Class contains S, closed under shifts, cofibres, wedges, so all X_n and the telescope. For S_(p): colim [V,(P_α)_(p)] = ℤ_(p) = [V,V]. | Holds |
| G5.8 duality needs local target | V = S_(p), X = Hℤ; V = S/p, X = HF_p | Hom(ℤ_(p),ℤ) = 0 against ℤ_(p). S/p: π₀ F_p = F_p, π₋₁ F_p = F_p. | Hypothesis needed and present |
| G5.8 Checks 3, 4 | S/p; ⋁_(j≥0) S_(p) | D(S/p) = fibre of p = Σ⁻¹S/p, groups killed by p². Identity of the wedge is nonzero on each summand. | True |
| Guide sentence (lines 64–68) | heading order | 2.11 before 2.12, 2.12 the last unit of Layer 2 before Examples. | True |
| Downstream consumers (lines 4762–4765) | EtaleHomotopyTypes §§0.2, 0.3, 6.2; ChromaticHomotopyTheory Layer 0 | EtaleHomotopyTypes §§0.2 and 0.3 on main name Kan–Quillen properness in their Needs; ChromaticHomotopyTheory lines 79 and 458 at this head cite G5.8. | True |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.12 (G2.12) | AlgebraicTopology §4.5 | yes | yes | gluing comparison for a commuting map of attachment diagrams that is a homotopy equivalence on all three terms, closed-cofibration legs; CW inclusions as closed cofibrations |
| §2.12 (G2.12) | AlgebraicTopology §4.7 | yes | yes | realization is a CW complex; sub-simplicial inclusions are CW subcomplexes |
| §2.12 (G2.12) | GeneralizedCohomology §G2.1 | yes | yes | `kanQuillen_modelCategory` with the three classes as stated |
| §5.8 (G5.8) | GeneralizedCohomology §§G2.4, G3.4, G3.7, G3.9, G5.1 | yes | yes | compact generator, cell approximation, filtered presentation; telescope as cofibre of 1−shift; compactness of finite cell spectra; smashing prime localization with its universal property; `DP∧ᴸE ≃ Fᴿ(P,E)` |

- Previous review (head 1b86216): no finding to repair. Its small correction C01 is not repaired: the passage is unchanged, and it is C01 above.
- Record: merge base against head, 141 insertions and 4 deletions (the guide sentence and two Dependencies lines, each extended). No layer, item or heading removed or retitled; ids 2.12 and 5.8 were free.
- Library declarations opened at the pins (6): Mathlib `sSetTopAdj` (`AlgebraicTopology/SingularSet.lean`), `SSet.anodyneExtensions_eq_retracts_transfiniteCompositions` (`AlgebraicTopology/SimplicialSet/AnodyneExtensions/Basic.lean`, generated by the horn inclusions `modelCategoryQuillen.J`); Tau Ceti `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv` (`AlgebraicTopology/Homotopy/Whitehead.lean`), `SSet.exists_lift_cylinder_ι₀_of_mono` and `…ι₁_of_mono` (`AlgebraicTopology/SimplicialSet/AnodyneExtensions/Cylinder.lean`, left resp. right fibration and a mono), `SSet.Homotopy.toTop` (`AlgebraicTopology/SimplicialSet/PrismRealization.lean`). Neither pin states properness of a simplicial model structure or p-local spectra.
- Source locators: the new sections carry none. Sampled targets the change relies on (G2.4, G3.7, G5.1): SchwedeSymSpec Ch. II Prop. 5.2 (line 13454), Lemma 5.6 (line 13539), Thm 7.4 (line 15467); HSS2000 Cor. 5.3.8 (line 2634); each supports the use. The other sampled targets lie in untouched, unaffected text.
- Automatic checks: all pass. Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the ten folders the pull request names.
- Elaboration of `Suggested.lean` (unchanged by the pull request): seven `sorry` warnings (lines 80, 96, 134, 155, 173, 189, 204), nothing else.
- Headlines: neither new section is a headline of the Summary; G5.8 is not statable at the pins (no stable homotopy category), and the file keeps to headlines.
- Pull request text: the table row for this folder, the note on right properness, the changed guide sentence and "every cited roadmap is on main" agree with the head; this head merges cleanly with `main`.

Overlap check: read StableHomotopyKTheory, TopologicalKTheory and AlgebraicTopology (main, and AlgebraicTopology at this head), ChromaticHomotopyTheory and EtaleHomotopyTypes, and ModelCategoryTheory Part KanQuillen at the head of the open pull request #4663. Properness of §G2.1's Kan–Quillen model: owner GeneralizedCohomology G2.12; Part KanQuillen states properness (its §§1.2, 2.3.1) for its own combinatorial structure and owns the comparison of the two (its §6.1.1). Finite p-local spectra and p-local duality: owner GeneralizedCohomology G5.8. Nothing else shared. The overlap facts list no dropped or doubly added id; the description states the order against #4355 and #4628 and names #5273.

Source independence: changed passages only; 5 passages compared with 1 source (SchwedeSymSpec: G5.8's definition, its first API bullet and its retract step against Thm 7.4 and its proof, its compactness step against Prop. 5.2 and Lemma 5.6), none shared; G2.12's route follows no text in the cache. Largest share LurieHTT, 28 of about 103 locators (count of the previous review; the change adds no locator); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 give Quillen's (1967) Kan–Quillen model and the stable homotopy category of Hovey, Shipley and Smith (2000); G5.8 is the input of ChromaticHomotopyTheory's Layer 0 and G2.12 that of EtaleHomotopyTypes' pro-simplicial model structure (Isaksen). Rests on the README's Summary, §§G2.1, G2.4 and Downstream consumers.

## Not verifiable

- QuillenHA, ABSClifford, McDuffSegal, SegalCategories and JoachimKO are recorded as uncertified and were not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- **Scope.** The open pull request #4663 (ModelCategoryTheory, Part KanQuillen, README §§1.2 and 2.3.1) states left and right properness for its combinatorial Kan–Quillen structure and, in §6.1.1, identifies it with §G2.1's; G2.12 states properness for §G2.1's.
