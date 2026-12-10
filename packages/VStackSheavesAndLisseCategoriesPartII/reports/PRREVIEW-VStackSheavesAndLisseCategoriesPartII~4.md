# Review of VStackSheavesAndLisseCategoriesPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `88b1f7a`. Checked: the two new supplier citations that replace `gap:vs-pii-partial-adjoints` and `gap:vs-pii-restricted-nerves` (EnhancedDerivedSheaves §E3.5, added by this pull request, and AnalyticStacks §0.3 on `main`), checked against what VS7.4–VS7.5 use and against Liu–Zheng and Gulotta–Hansen–Weinstein at the cited locators; the supply direction; the description; and the elaboration. There is no finding. The four small corrections are: the four supplier gaps inherited from `main`; a missing pointer to the three-step gluing argument, needed because the class W of weakly compactifiable maps does not satisfy the factorisation hypothesis of AnalyticStacks §0.3 (2); the right-adjoint locator in Liu–Zheng; and the description's silence on three of this roadmap's declarations. Nothing is left for a human to decide.

## C01 — Four supplier gaps declared on `main` remain: two on EnhancedDerivedSheaves for VS7.4–VS7.5, two on EtaleDualityAndPerverseSheaves for VS9.7–VS9.8

An implementer of VS7.4–VS7.5 and VS9.7–VS9.8 still finds four inputs that no roadmap states: `gap:vs-pii-enhanced-operation-map` and `gap:vs-pii-descent` (README lines 490, 500, 514, 523, 694, 2029–2033) and `gap:vs-pii-scheme-correspondences` and `gap:vs-pii-scheme-local-terms` (lines 1258–1298, 2043–2045). All four were on `main` before this pull request, which removes two others, so this does not block. The repair is the usual one. State each as a new section at the end of Layer E3 of EnhancedDerivedSheaves (after the new §E3.5) or at the end of Layer 6 of EtaleDualityAndPerverseSheaves, and cite it. Alternatively, state it here if it is special to this roadmap. For the first two, the author may also weigh what `main` already states in AnalyticStacks §0.4 (three-functor formalisms as functors out of correspondences), §0.5 (the construction principle by passage to adjoints) and §0.6 (extension to sheaves). The description gives its reason for not citing these for the operation map.

## C02 — The new AnalyticStacks contract cites only Theorem 5.4, but VS7.4 cannot apply it with E₀ = W and needs the three-step argument of Liu–Zheng's Corollary 0.4

The removed contract named Liu–Zheng, *Gluing restricted nerves*, Corollary 0.4. The new line in the AnalyticStacks contract (line 2037) and step 5 of VS7.4 (line 490) cite only §0.3 (2), that is, Theorem 5.4. Applied directly with E₀ = W, E₁ = P, E₂ = I, its factorisation hypothesis fails. Take X = ⊔ₙ Bⁿ → Spa C, the disjoint union of perfectoid balls of every finite dimension. This map is weakly compactifiable. But a factorisation X → Z → Spa C with Z proper (hence strongly compactifiable, of bounded dim.trg) and X → Z a separated local isomorphism would embed open pieces of every Bⁿ into Z. This is the analogue of Liu–Zheng's warning example on p. 4 (a disjoint union of varieties of unbounded dimension). Gulotta–Hansen–Weinstein therefore argue through a square (GHW22, proof of Proposition 3.15, p. 17; GHW22 line 862). It applies §0.3 (2) three times: E₀ = S, E₁ = P, E₂ = I_qc, E₃ = I; then E₀ = E₁ = I, E₂ = I_qc, E₃ = P; then E₀ = W, E₁ = I, E₂ = S (LiuZhengGluing lines 158–177). Each of these steps satisfies the hypotheses of §0.3 (2), so the citation is sufficient, but a reader of the contract line would not know this. Would add to line 2037: "applied three times, as in the proof of Liu–Zheng, *Gluing restricted nerves*, Corollary 0.4, pp. 3–4".

## C03 — Liu–Zheng's Proposition 2.2.4 states partial left adjoints only; the right-adjoint form that VS7.4 uses first is its dual, Remark 2.2.5(1)

In the EnhancedDerivedSheaves contract (line 2027), the parenthesis attributes "partial right and left adjoints" to "Proposition 2.2.4, pp. 79–80". That proposition (printed p. 79; LiuZhengEnhanced line 3906) assumes that edges have left adjoints and that squares are left adjointable. The dual statement for right adjoints, which VS7.4 needs for the proper direction, is Remark 2.2.5(1) on p. 81 (LiuZhengEnhanced line 3978). Write "Proposition 2.2.4, p. 79, and its dual, Remark 2.2.5(1), p. 81".

## C04 — The description accounts for three of this roadmap's six declarations on the base and is silent on the other three

The description says "Of the 98 requests in this area, 45 are not closed; the table below says why for each." It closes `gap:vs-pii-partial-adjoints` and `gap:vs-pii-restricted-nerves` and lists `gap:vs-pii-enhanced-operation-map` as not closed. `gap:vs-pii-descent` is declared on the same supplier and used by the same sections, but it does not appear anywhere. Neither do `gap:vs-pii-scheme-correspondences` and `gap:vs-pii-scheme-local-terms`, which are declared on EtaleDualityAndPerverseSheaves. Add rows for them to the "not closed" table with their reasons, or say that this batch did not take them up.

## Previous findings

- The earlier review (of the pull request that added this roadmap) raised no finding. Its deferred point D01, a second owner of CoCorr_S in IgusaVarietiesAndTorsionConcentration §7.9b, is settled on `main`. That roadmap now imports CoCorr_S (VS8.7), the trace classes (VS8.10) and VS9.1–VS9.6 from this roadmap (its README line 2176).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Overview, line 15: EnhancedDerivedSheaves "is asked for two extensions" | gap tokens on that supplier at `88b1f7a` and at `bcc3230` | Base: 4 (operation map, partial adjoints, restricted nerves, descent). Head: 2 (operation map, descent); line 2033 says "These two". | Agrees | none |
| VS7.4 step 3: partial adjoints from EnhancedDerivedSheaves §E3.5 | directions {P, I, all}: J = {P}, then J = {I}; J = ∅; the ℤ → ℤ/p square | J = {P}: Rp_* exists and the squares (P,I), (P,all) are right-adjointable (VS7.3). J = ∅ gives g = f. ℤ → ℤ/p: mate not invertible, so (2) is needed. | §E3.5 covers both passes | C03 |
| VS7.4 step 1: gluing from AnalyticStacks §0.3 (2) | E₀ = W on ⊔ₙ Bⁿ → Spa C; E₀ = S, E₁ = P, E₂ = I_qc, E₃ = I | W: no P∘I factorisation (dim.trg unbounded on X, bounded on proper Z). S: GHW22 Prop 3.15 factorisation holds; a 1-category makes every map 0-truncated. | Holds through three applications | C02 |
| Line 2037: "a Check there verifies these hypotheses for proper maps and open immersions of qcqs schemes" | the Checks of AnalyticStacks §0.3 | That Check has k = 2, E₀ separated finite type, E₁ proper, E₂ open immersions; Nagata, right cancellation, 0-truncated | True | none |
| Line 2027 locator for §E3.5 | LiuZhengEnhanced v4 | Prop 2.2.4 on printed p. 79 (line 3906): left adjoints only. Right adjoints: Remark 2.2.5(1), p. 81 (line 3978). | Partly | C03 |
| VS7.5 (seeded): Rf_! for fine maps with (1)–(4) and a right adjoint | f = id_X; GHW22 Theorem 1.4 (1)–(5) | id: Rf_! = id, projection formula and base change trivial. Source (1)–(5) = README (1)–(4) plus right adjoint; Λ killed by n prime to p on both sides. | Agrees; pp. 3–4 correct | none |
| VS7.5 locators | GHW22 Thm 2.6, §§4.2–4.6, Thm 4.9, Lemmas 4.10–4.11, Props 4.12–4.13; HKW22 Thm 4.1.8 | p. 12; pp. 26–30; p. 27; p. 28; pp. 29 and 30; HKW22 p. 24. All as cited. | Agrees | none |
| VS7.4 locators | GHW22 Thm 3.14, Prop 3.15, Prop 3.16 | Thm 3.14 and Prop 3.15 p. 17, proof to p. 18; Prop 3.16 p. 19 | Agrees | none |
| Scope, line 1975: "the rest is required of EnhancedDerivedSheaves through the two supplier gaps" | contract, lines 2027–2037 | Two contract paragraphs remain for that supplier; partial adjoints are cited from §E3.5 and the gluing from AnalyticStacks §0.3 | Agrees | none |
| Description: "2 of sections that `main` already had (… `gap:vs-pii-restricted-nerves` on AnalyticStacks §0.3 …)" | AnalyticStacks at the merge base and at the head | §0.3 present at both; the pull request changes 0 lines of that folder | True | none |
| Description: "the table below says why for each" | this roadmap's declarations at the base: 6 | 2 closed, 1 explained (operation map), 3 not mentioned (descent and the two scheme gaps) | Incomplete | C04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.4 | EnhancedDerivedSheaves §E3.5 | yes, added by this pull request (README line 1247 there) | yes: partial right and left adjoints with edge adjointability and invertible mixed-square mates | new; C03 |
| 7.4 | AnalyticStacks §0.3 | yes, on `main` (line 82 there) | yes: item (2), any ∞-category with pullbacks, k ≥ 2, opposites in L ⊆ {3, …, k} | new; three applications, C02 |
| 7.4 | EnhancedDerivedSheaves §E3.4 | yes (line 1195) | yes: coherent mates | unchanged item |
| 7.4 | EnhancedDerivedSheaves §E5:abstract.1 | yes (line 1437) | yes: symmetric monoidal ∞-categories | unchanged item |
| 7.4 | EnhancedDerivedSheaves §E3.2 | yes (line 1119) | yes: adjoints | unchanged item |
| 7.4 | EnhancedDerivedSheaves §E2.6 | yes (line 2344) | yes: hypercover descent | unchanged item |
| 7.4 | DiamondSixOperations §S4.1 | yes (line 638) | yes: criteria over strictly totally disconnected bases, C⁰(S, Λ), used by the Checks on T × Spa C | unchanged item |
| 7.5 | EnhancedDerivedSheaves §E3.5 | yes | yes, through VS7.4 | new |
| 7.5 | AnalyticStacks §0.3 | yes | yes, through VS7.4 | new |
| 7.5 | DiamondSixOperations §S2.3 | yes (line 420) | yes: Rf_! by hypercovers | unchanged item |
| 7.5 | DiamondSixOperations §S2.4 | yes (line 473) | yes: properties of Rf_! | unchanged item |
| 7.5 | DiamondSixOperations §S3.1 | yes (line 522) | yes: Rf^! and change of rings | unchanged item |
| 7.5 | EnhancedDerivedSheaves §E3.2 | yes | yes: adjoint functor theorem for Rf^! | unchanged item |
| 7.5 | VStackSheavesAndLisseCategories §VS0.2 | yes (line 74) | yes: enhanced smooth descent | unchanged item |

Downstream use: VS7.4, the statement whose suppliers change, 6 clauses. Vsh_qcqs and W → VS7.3. D_ét(X, Λ) symmetric monoidal with ∗-pullbacks → EnhancedDerivedSheaves §E5:abstract.1, §E3.4. Gluing of P and I against W → AnalyticStacks §0.3 (2), three times (C02). Partial adjoints → EnhancedDerivedSheaves §E3.5. Carrier of the enhanced operation map → `gap:vs-pii-enhanced-operation-map`, inherited (C01). ⊗-descent and !-codescent → EnhancedDerivedSheaves §E2.6, DiamondSixOperations §S4.1.

- Source locators checked against the text: 19. GHW22: Thm 1.4 (line 133), Thm 2.6 (586), Thm 3.14 (837), Prop 3.15 (851), Prop 3.16 (928), §§4.2–4.6 (1336–1516), Thm 4.9 (1419), Lemmas 4.10 (1437) and 4.11 (1476), Props 4.12 (1523) and 4.13 (1543). HKW22: Thm 4.1.8 (1165). LiuZhengEnhanced: Prop 2.2.4 (3906), Remark 2.2.5 (3977). LiuZhengGluing: Thm 0.1 (110), Cor 0.2 (120), Cor 0.4 and its proof (145–177), Thm 5.4 (2057), Remark 5.5 (2076). Printed pages read from running heads.
- Library declarations opened at the pins (cited by §E3.5): Tau Ceti `SSet.catInfty` (TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean); Mathlib `SimplexCategory.rev` (Mathlib/AlgebraicTopology/SimplexCategory/Rev.lean).
- Cross-roadmap citations resolved: 14, as in the table above. The resolver reports none unresolved. No other roadmap, on `main` or at an open head, states partial adjoints of multisimplicial diagrams or the gluing of restricted nerves; only this pull request adds an EnhancedDerivedSheaves §E3.5.
- Record: the README at `88b1f7a` and at the head both have 6 layers; none removed, retitled or added; no item removed. The removed text is the two contract paragraphs of the closed declarations. 0 Lean declarations changed.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. AnalyticStacks is on `main` and consumes Part I of this roadmap, not this roadmap, so the new edge closes no cycle. The merge-order file lists AnalyticStacks below this roadmap, which the check accepts because both are on `main`.
- Automatic checks: the worker's run passed every check. Rerun here, every check on this folder is 0. Run without the list of this pull request's own folders, the gate flags the README changes of ten other folders of this pull request as outside the folder; the brief names each of them as this pull request's own, and each has its own review.
- Elaboration of `TauCetiRoadmap/VStackSheavesAndLisseCategoriesPartII/Suggested.lean`: exit 0, no output. The file declares nothing, so there is no signature to compare and no one-tactic probe; the file is unchanged by this pull request.
- Seeded targets outside the changed passages (6.3, 7.3, 7.6–7.8, 8.3, 8.12, 9.1, 9.5, 9.7, 10.3, 11.4, 11.9, 11.12) were not re-read: no changed text cites a statement the change alters. Open pull requests #4628 and #4629 also change this README; the description fixes the order (this one first).

Overlap check: read DiamondSixOperations, VStackSheavesAndLisseCategories and HeckeStacksAndLocalShtukas (closest on `main`), the open heads of VStackSheavesAndLisseCategories (#4186, #4189, #4349, #4355, #4396), whose text was searched for the two objects; the third list is empty. Also read AnalyticStacks and EnhancedDerivedSheaves for the objects the change moves. The gluing of restricted multisimplicial nerves is owned by AnalyticStacks §0.3 only. Partial adjoints of multisimplicial diagrams are owned by EnhancedDerivedSheaves §E3.5 only (added here). Everything else stands as in the earlier review.

Source independence: changed passages only; 5 passages compared (route step 5 of VS7.4, the two contract lines, the scope bullet, the scope paragraph) with 3 sources (LiuZhengEnhanced Prop 2.2.4, LiuZhengGluing Thm 5.4 and Cor 0.4, GHW22 Prop 3.15); longest shared run 3 words ("a categorical equivalence"). No layer added, removed or reordered, so the arrangement was not compared again; the earlier comparison (largest share HKW22; contents independent) stands.

Research link: Layers VS7–VS11 build the six-functor formalism for fine maps of decent v-stacks of Gulotta–Hansen–Weinstein (2022, Theorem 1.4), and the categorical-trace, Lefschetz–Verdier and characteristic-class results that Hansen–Kaletha–Weinstein (2022) use for the Kottwitz conjecture for local shtuka spaces. Rests on the README (Summary, line 1975) and on GHW22 Theorem 1.4 and HKW22 Theorem 4.1.8, read at their locators.

## Not verifiable

- none

## Source issues

- **Misprint** in GHW22 at the proof of Theorem 3.14, p. 18: the closing sentence calls the result Proposition 3.14; it should be Theorem 3.14; affects nothing.
- **Misprint** in GHW22 at the proof of Theorem 3.14, p. 18: the reference to the displayed composite map is printed as an unresolved "??"; it should be (3.1); affects nothing.

## For the human reviewers

- none
