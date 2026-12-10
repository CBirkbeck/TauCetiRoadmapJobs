# Review of EnhancedDerivedSheaves (pull request #5304 at bcc3230)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 109 changed lines since `88b1f7a`. I checked the four added units (§E3.5, §E5:presentability.5, §E5:presentability.6, §E2.9), the four added consumer lines and the added reference against their sources, the pinned libraries and the consumers. One finding blocks: §E3.5 cites Liu–Zheng Proposition 2.2.4 for the right-adjoint form, but that proposition states the left-adjoint form, and the section then derives the left-adjoint form from an opposite-category involution of `Cat∞` that no section, supplier or library declaration provides. The pro-completion, interchange and replete-Postnikov units hold as stated, with correct locators and Checks. There are two small corrections and one format note, and nothing is left for a human to decide.

## R01 (P2) — §E3.5 cites Liu–Zheng Proposition 2.2.4 for the right-adjoint form, which that proposition does not state, and derives the left-adjoint form from an opposite involution of `Cat∞` that nothing provides

An implementer who opens the cited proposition finds it stated for left adjoints, not right ones. The route the section gives for *partialLeftAdjoint* also depends on a construction that has no owner.

In Liu–Zheng (arXiv v4, Proposition 2.2.4, p. 79), hypothesis (1) is that each `f(e)` in a selected direction has a *left* adjoint, and hypothesis (2) is that the mixed squares are left adjointable. Conclusions (2)–(3) make `f_J(e)` and `f_J(τ)` *left* adjoints. The right-adjoint form appears only as the "obvious dual version" of Remark 2.2.5(1), p. 81. Yet after the right-adjoint statement (line 1258) the section says: "The theorem is that source's and is not derived in this section". Its proof route (line 1262) then obtains *partialLeftAdjoint* by "composing f with the covariant opposite-category involution of Cat∞". Nothing here, in BordismFormalGroups F6.5 or in GeneralizedCohomology G2.11 states such an involution, and Tau Ceti's `SSet.catInfty` (`TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`) does not have one. The *Needs:* line (line 1266) names only `SSet.quasicategory_op_iff` and `SSet.opFunctor`, which act on one simplicial set at a time. On mapping spaces the involution would have to send the core of `Fun(C, D)` to the core of `Fun(Cᵒᵖ, Dᵒᵖ) ≅ Fun(C, D)ᵒᵖ`, which is the *opposite* of that core. So it is not `SSet.opFunctor` applied to mapping spaces, and it needs a construction of its own.

The smallest repair is to cite Proposition 2.2.4 (p. 79) as the source's theorem for *partialLeftAdjoint*, and its dual, Remark 2.2.5(1) (p. 81), for *partialRightAdjoint*. The route for whichever form is derived then becomes the dual argument (Cartesian in place of coCartesian fibrations in the proof of Proposition 2.2.4). If the opposite-involution route is kept instead, state the involution as a target with a source and list it in *Needs:*.

## C01 — §E5:presentability.5 cites GeneralizedCohomology §G2.11 directly, but neither the supplier table nor the layer's Dependencies names G2.11

A reader of the contracts cannot see that G2.11 is now used. The *Needs:* line of *proCompletion_universe* cites "GeneralizedCohomology §G2.11", whose change-of-universe comparisons and homotopy (co)limit comparison the route of *spacesUniverse_comparison* uses. Yet the GeneralizedCohomology row of the supplier table (line 3187) lists only G2.1–G2.7 and G3.8–G3.9, and the Dependencies of Layer E5:presentability (line 1849) name only BordismFormalGroups F6.5. Add a table row, or a sentence at the end of the Dependencies line, naming G2.11 for *spacesUniverse_comparison*.

## C02 — The description does not say how this pull request is ordered against #1330, which also changes this README and `Suggested.lean` and does not merge with this head

#1330 (on §E1.6) edits the same two files, and its head conflicts with this one. Its README at the head is also behind `main` throughout its opening sections, so it needs a rebase in any case. One sentence in the description would settle the order, for example "#1330 is rebased onto this once it merges". #3923 merges cleanly and needs nothing.

## N01 — The proposed name *IsCofiltered* (§E5:presentability.5, line 1781) is Mathlib's name for cofiltered categories

The consumers use Mathlib's `CategoryTheory.IsCofiltered` alongside it (`TauCeti.IsCofiltered.exists_cofinite_directed`), so a name in the simplicial-set namespace, next to `SSet.IsCardinalFiltered`, would keep the two apart.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
| --- | --- | --- | --- |
| §E3.5 *multisimplicialDiagonal*, `X^{op_J}` | I = {1,2}, X = Δ^{1,1}, J = {1} | δ*X = Δ[1]×Δ[1]: 4 vertices, 5 edges, 2 triangles; reversed diagonal Δ[1]ᵒᵖ×Δ[1]: same 4 vertices (rev[0] = [0]) | holds |
| §E3.5 *partialRightAdjoint*, J = ∅ | I arbitrary | unselected part is all of X, so g = f is forced / LZ conclusion (1) with J = ∅ | Check true |
| §E3.5, I = J = point, X = Δ[1] | f(0→1) = L ⊣ R | the restriction fixes only the vertices {0,1}; g(1→0) = R / LZ dual conclusion (2) | Check true |
| §E3.5 condition (2) needed | ℤ → ℤ/p self-base-change square | right mate at M = ℤ/p: ℤ/p ⊗ᴸ ℤ/p → ℤ/p, fibre H⁻¹ = Tor₁(ℤ/p,ℤ/p) = ℤ/p ≠ 0 / a Cat∞ square needs an invertible filler | Check true |
| §E3.5 source of right form | LZ v4 Prop 2.2.4, Rem 2.2.5(1) | README: right adjoints / source: left adjoints (p. 79); right form only as dual, p. 81 | R01 |
| §E3.5 route of *partialLeftAdjoint* | providers of op: Cat∞ → Cat∞ | README route uses it / none in this README, BordismFormalGroups F6.5, GeneralizedCohomology G2.11, `CatInfty.lean` | R01 |
| §E5:presentability.5 *proCompletion* | C = Δ[0]; C = ∅ | Ind(Δ[0]) = filtered colimits of ∗ in Spaces ≃ ∗ (filtered ⇒ weakly contractible), so Pro(Δ[0]) ≃ Δ[0]; Pro(∅) = ∅, vacuously cofiltered-complete, no terminal object | Checks true |
| *proCompletion_universal* | dual of HTT 5.3.5.10 | Fun(Pro C, D) ≅ Fun(Ind Cᵒᵖ, Dᵒᵖ)ᵒᵖ; HTT 5.3.5.10 needs C small, target with κ-filtered colimits (printed p. 406) | holds |
| *proCompletion_mapping* | I = J = Δ[0]; J = Δ[0], Y = c; nerve case | Map(ιx,ιy) = Map_C(x,y); Map(X̂,ιc) = colim_{Iᵒᵖ} Map(X_i,c) = Map_{Ind}(yc, colim yX_i); π₀ = lim_j colim_i Hom, as `TauCeti.Pro.homEquiv` (`Pro/Hom.lean`) | holds |
| *proCompletion_universe*, not essentially surjective | T v-small, not u-small; finite S ⊆ T under ⊇ | cofiltered (S₁ ∪ S₂); colim_S Hom({0,1}^S,{0,1}) contains the |T| projections, pairwise distinct at every stage; image objects give u-small colimits | Check true |
| *spacesUniverse_comparison* | u-small Kan A, B | Map(ulift A, ulift B)_n = Hom(Δ[n]×ulift A, ulift B) ≅ Hom(Δ[n]×A, B) (ulift fully faithful on SSet) | holds |
| §E5:presentability.6 spaces | κ = ω, J = N(ℕ), K = discrete ℕ | F(n,k) = ∗ (k<n), ∅ (k≥n): colim_n ∏_k = ∅, ∏_k colim_n = ∗; for κ = ω₁, ℕ unbounded countable, so not ω₁-filtered | Check true; HTT 5.3.3.3 printed p. 394 (PDF p. 412) |
| §E5:presentability.6 Mathlib comparison | J directed preorder, K finite poset | discrete limits/colimits = set ones; `colimitLimitToLimitColimit_isIso` needs `FinCategory`, `IsFiltered` | Check true |
| §E5:presentability.6 spectra | F(n,k) = S (k<n), 0 else | ∏_k F(n,−) = S^{⊕n}; colim = ⊕_ℕ S, π₀ = ⊕ℤ; ∏_ℕ S, π₀ = ∏ℤ ≠ ⊕ℤ; Ω commutes with filtered colimits, so levelwise | Check and route hold |
| §E2.9 *IsReplete.spacePostnikovComplete* | X = Set; MR Ex. 3.17; parallel-arrow topos of E2.5 | Spaces Postnikov complete; Postnikov complete ⇒ hypercomplete (MR Rem. 3.16, p. 9); E2.5 states replete, not locally weakly contractible | Checks true; MR Thm A p. 1, Def. 3.5 p. 8, proof p. 11 |
| §E2.9 effectivity clause | Def. 3.5 vs README | Post⁺ → Post equivalence gives convergence and effectivity / README's two clauses | matches |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E5:presentability.5 | BordismFormalGroups §F6.5 | yes, main, §6.5; ownership note delegates to G2.11 | yes: Ind_ω, Yoneda, filtered-colimit universal property, compact representables, Kan-space model | — |
| §E5:presentability.5 | GeneralizedCohomology §G2.11 | yes, main, §2.11 | yes: change-of-universe comparisons, rectification, homotopy (co)limit comparison | not in supplier table (C01) |
| §E2.9 (Check) | SchemeAndStackFoundations §2.17 | yes, main, §2.17, *isReplete_of_locallyWeaklyContractible* | yes | — |
| §E3.5 (route) | an opposite involution of Cat∞ (no roadmap named) | no | no | R01 |

- Source locators checked against the text: 11 (Liu–Zheng v4 Prop. 2.2.4, Rem. 2.2.5(1), Defs. 1.3.1 and 1.3.3; Mondal–Reinecke Thm. A, Def. 3.5, Rem. 3.16, proof of Thm. A; HTT 5.3.3.3, 5.3.5.10, 5.3.5.11). Spot-checked from the seeded sample, although §§0.1–0.4 are untouched: Stacks 19.12.6 (tag 079P), HA Props. 1.3.5.9 and 1.3.5.21.
- Library declarations opened at the pins: 16 (`SSet.catInfty`, `SSet.quasicategory_op_iff`, `CategoryTheory.SimplicialObject.diag`, `SimplexCategory.rev`, `SSet.opFunctor`, `SSet.QCat.bicategory`, `SSet.coslice.isColimit_iff_isLimit_op`, `SSet.slice.IsLimit`, `SSet.IsFullyFaithful`, `SSet.IsCardinalFiltered.of_le`, `SSet.IsCardinalFiltered.nonempty`, `SSet.uliftFunctor`, `TauCeti.Pro`, `TauCeti.Pro.homEquiv`, `TauCeti.isReplete_type`, `CategoryTheory.Limits.colimitLimitToLimitColimit_isIso`).
- Cross-roadmap citations resolved: 3 supplier citations (table above) and the 4 added consumer lines (VStackSheavesAndLisseCategoriesPartII §§7.4–7.5, MotivesAndAlgebraicCyclesPartII §0.7, EtaleHomotopyTypes §§6.1–6.3, 6.5, 6.9, SolidAnalyticRings §4.1), each confirmed at the pull request's head.
- Record: 0 lines removed, 0 layers removed or retitled; the 4 units are appended at the ends of Layers E3, E5:presentability and E2 with the next free ids.
- Dependency check: `depcheck: 30 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged by this pull request): exit 0, ten `sorry` warnings and nothing else. Headline theorems (K-injective resolutions, local smallness, étale tensor monoidality, invertible objects, converse of Kunz, perfect dimension bounds, derived-complete comparisons) are unchanged, and the four new units are not headlines.
- The downstream-use check is not run: this is a review of the change.
- Overlap check: read QuasicoherentSheavesOnPrestacks, PresheavesAndCompletions, PresentableInfinityCategories, DerivedInfinityCategories, InfinityCategoryFoundations, HypercompletenessAndCoherence (open); DerivedModuleAlgebra, AnalyticStacks, DiamondEtaleCohomology (main). One object is shared: the interchange of κ-filtered colimits with κ-small limits in spaces (HTT 5.3.3.3), also stated in PresheavesAndCompletions §6.2 at the head of #2270. Its owner is EnhancedDerivedSheaves §E5:presentability.6: a roadmap on main can cite only roadmaps on main, so the open roadmap cites this one. AnalyticStacks §0.3 has bisimplicial restricted nerves, not partial adjoints, so nothing else is shared.

Source independence: 9 passages compared (changed passages only) with 3 sources (Liu–Zheng, Mondal–Reinecke, HTT), none shared beyond forced statements of under a dozen words; largest share HTT, 3 of 7 locators in the changed passages; contents not compared (no layer added, removed or reordered).

Research link: §E2.9 is Mondal–Reinecke's answer (2022/2025) to Bhatt–Scholze's question on replete topoi (2015), and §E3.5 is the partial-adjoint construction behind Liu–Zheng's enhanced six operations (2012). The roadmap serves DiamondSixOperations and adic-coefficient roadmaps. This rests on the README's summary and references, and on Mondal–Reinecke §1.

## Not verifiable

- The journal pagination of Mondal–Reinecke (Homology Homotopy Appl. 27 (2025), 179–196) was not opened; the README's locators use arXiv v2, which was read.
- The conflict with #1330 was judged from its README at its head (behind `main` from its opening sections on); no local merge of its head was available.

Automatic checks set aside as false positives: six "dropped binder" leads for `Suggested.lean` (the category, abelian, Grothendieck and monoidal instance binders are present in each elaborated type; the scanner did not match their namespaced forms).

## Source issues

- none

## For the human reviewers

- none
