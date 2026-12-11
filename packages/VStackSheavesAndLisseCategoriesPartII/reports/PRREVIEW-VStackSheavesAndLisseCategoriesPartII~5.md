# Review of VStackSheavesAndLisseCategoriesPartII (pull request #5304 at 2c3a763)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `88b1f7a`. Checked: the two supplier citations that replace `gap:vs-pii-partial-adjoints` and `gap:vs-pii-restricted-nerves` (EnhancedDerivedSheaves §E3.5 as this pull request now states it, and AnalyticStacks §0.3 on `main`), each against what VS7.4–VS7.5 use and against Liu–Zheng and Gulotta–Hansen–Weinstein at the cited locators; the counts in the overview, scope and contract; the supply direction; the description; the elaboration. There is no finding. The folder's text is unchanged since the previous review, so its four small corrections stand: the four supplier gaps inherited from `main`; the three applications of the gluing theorem that the new AnalyticStacks contract does not mention; the Liu–Zheng locator for right adjoints, which now also differs from the one §E3.5 itself gives; and the description's silence on `gap:vs-pii-descent`. Nothing is left for a human to decide.

## C01 — Four supplier gaps declared on `main` remain: two on EnhancedDerivedSheaves for VS7.4–VS7.5, two on EtaleDualityAndPerverseSheaves for VS9.7–VS9.8

An implementer of VS7.4–VS7.5 and VS9.7–VS9.8 still meets four inputs that no roadmap states: `gap:vs-pii-enhanced-operation-map` and `gap:vs-pii-descent` (README lines 490, 500, 514, 523, 694, 2029–2031) and `gap:vs-pii-scheme-correspondences` and `gap:vs-pii-scheme-local-terms` (lines 1262, 1287, 2043–2045). All four were on `main` before this pull request, which closes two others, so this does not block. The repair is the usual one: state each as a new section at the end of Layer E3 of EnhancedDerivedSheaves (after §E3.5) or at the end of Layer 6 of EtaleDualityAndPerverseSheaves, and cite it; or state it here if it is special to this roadmap.

## C02 — The AnalyticStacks contract cites the gluing theorem once, but VS7.4 cannot apply it with E₀ = W and needs it three times

The contract line (line 2037) and step 5 of VS7.4 (line 490) cite AnalyticStacks §0.3 (2), which is Liu–Zheng's Theorem 5.4; the contract on `main` also named their Corollary 0.4, and the new line drops it. Applied directly with E₀ = W, E₁ = P, E₂ = I the factorisation hypothesis of §0.3 (2) fails: for X = ⊔ₙ Bⁿ → Spa C (perfectoid balls of every finite dimension), which is weakly compactifiable, a factorisation X → Z → Spa C with Z proper forces Z strongly compactifiable (VS7.3: proper and weakly compactifiable implies strongly compactifiable), hence of bounded dim.trg, while a separated local isomorphism X → Z would place open pieces of every Bⁿ in Z. This is Liu–Zheng's own warning after Corollary 0.4 (*Gluing restricted nerves*, p. 4; LiuZhengGluing line 155). Gulotta–Hansen–Weinstein therefore argue through a square (proof of Proposition 3.15, p. 17; GHW22 line 862), which uses §0.3 (2) three times: E₀ = S, E₁ = P, E₂ = I_qc, E₃ = I; then E₀ = E₁ = I, E₂ = I_qc, E₃ = P; then E₀ = W, E₁ = I, E₂ = S (LiuZhengGluing lines 158–177). Each application satisfies the hypotheses of §0.3 (2), and step 1 of the sketch already states the factorisation for strongly compactifiable maps only, so the citation suffices; the contract line alone does not tell a reader so. Would add to line 2037: "applied three times, as in the proof of Liu–Zheng, *Gluing restricted nerves*, Corollary 0.4, pp. 3–4".

## C03 — The contract gives Proposition 2.2.4, pp. 79–80, for partial right and left adjoints; the right-adjoint form is Remark 2.2.5(1), p. 81, as §E3.5 itself now cites it

In the EnhancedDerivedSheaves contract (line 2027) the parenthesis attributes "partial right and left adjoints" to "Proposition 2.2.4, pp. 79–80". That proposition (printed p. 79; LiuZhengEnhanced line 3906) assumes left adjoints of edges and left adjointable squares and concludes with left adjoints only; the dual for right adjoints, which VS7.4 uses first (the proper direction), is Remark 2.2.5(1) on p. 81 (LiuZhengEnhanced line 3978). EnhancedDerivedSheaves §E3.5 at this head cites exactly these two locators, one per adjoint form, so the consumer's line now disagrees with the section it cites. Write "Proposition 2.2.4, p. 79, and its dual, Remark 2.2.5(1), p. 81".

## C04 — The description says the table explains every declaration that is not closed, and has no row for `gap:vs-pii-descent`

The description says "Of the 98 requests in this area, 44 are not closed; the table below says why for each." For this roadmap it closes `gap:vs-pii-partial-adjoints` (on §E3.5) and `gap:vs-pii-restricted-nerves` (on AnalyticStacks §0.3) and has a row for `gap:vs-pii-enhanced-operation-map`. `gap:vs-pii-descent`, declared on the same supplier (nine rows of the table are declared on EnhancedDerivedSheaves) and needed by the same sections, appears nowhere; nor do `gap:vs-pii-scheme-correspondences` and `gap:vs-pii-scheme-local-terms`, declared on EtaleDualityAndPerverseSheaves, a supplier the table does not mention at all. Add a row for the descent declaration with its reason, and either rows for the other two or a sentence that declarations against EtaleDualityAndPerverseSheaves are outside this batch.

## Previous findings

- The previous review (at `bcc3230`) raised no finding. The folder is identical at this head, so its four small corrections are carried as C01–C04: C01 inherited and standing; C02 not repaired; C03 repaired in EnhancedDerivedSheaves §E3.5 (which now gives the locators per adjoint form) but not in this folder's contract line; C04 not repaired (the description's count went from 45 to 44, with no row added for this roadmap).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Overview, line 15: EnhancedDerivedSheaves "is asked for two extensions" | gap tokens on that supplier at `88b1f7a` and at the head | Base: 4 (operation map, partial adjoints, restricted nerves, descent). Head: 2 (lines 2029, 2031); line 2033 says "These two". | Agrees | none |
| Scope, line 1975: "the rest is required … through the two supplier gaps" | contract lines 2027–2037 | Two "must provide" paragraphs remain for that supplier; no token `partial-adjoints` or `restricted-nerves` left anywhere in the README (0 hits each). | Agrees | none |
| VS7.4 step 3: partial adjoints from EnhancedDerivedSheaves §E3.5 | J = ∅; I = J a point, X = Δ[1]; I = {P, I, all} with J = {P} then J = {I}; the ℤ → ℤ/p square | J = ∅: g = f. Point: edge L ↦ edge R reversed. J = {P}: right adjoints Rp_*, squares (P, I), (P, all) by proper base change (VS7.3); then J = {I}: left adjoints, §E3.5 allows successive use. ℤ → ℤ/p: mate not invertible, so (2) is needed. | §E3.5 states both forms used | C03 (locator only) |
| VS7.4 step 1: gluing from AnalyticStacks §0.3 (2) | E₀ = W on ⊔ₙ Bⁿ → Spa C; E₀ = S, E₁ = P, E₂ = I_qc, E₃ = I; the opposite direction "all" | W: no P ∘ I factorisation (dim.trg unbounded on X, bounded on proper Z). S: factorisation holds (GHW22 Prop. 3.15); ordinary category, so every map 0-truncated; §0.3 (2) allows opposites in L ⊆ {3, …, k}. | Holds through three applications | C02 |
| Line 2037: "a Check there verifies these hypotheses for proper maps and open immersions of qcqs schemes" | the Checks of AnalyticStacks §0.3 on `main` | Fourth Check: k = 2, E₀ separated finite type, E₁ proper, E₂ open immersions; Nagata, right cancellation, 0-truncated. | True | none |
| Line 2037: hypotheses "admissibility, factorisation and truncation" of Theorem 5.4 | LiuZhengGluing Theorem 5.4 and Remark 5.5 | Thm 5.4 has conditions (1)–(6); (1) factorisation, (2) truncation, (3) pullback stability; (4)–(6) follow from pullbacks and admissibility (Remark 5.5). §0.3 (2) states exactly this reduction. | Agrees | none |
| Line 2027 locator for §E3.5 | LiuZhengEnhanced v4, printed pages from running heads | Prop. 2.2.4 on p. 79, left adjoints only, proof to p. 81; right adjoints: Remark 2.2.5(1), p. 81. | Partly | C03 |
| Scope bullet, line 1965–1966: EnhancedDerivedSheaves §§E1.4, E2.6, E3.2, E3.4, E3.5, E5:abstract.1; AnalyticStacks §0.3 | headings of both READMEs at the head | All seven headings present (E3.5 at line 1247 there; AnalyticStacks 0.3 at line 82); AnalyticStacks unchanged by this pull request (0 lines). | Agrees | none |
| Description: "`gap:vs-pii-restricted-nerves` on AnalyticStacks §0.3", a section "that `main` already had" | AnalyticStacks at the merge base and on `main` | §0.3 present at both. | True | none |
| Description: "the table below says why for each" | this roadmap's six declarations at the base | 2 closed, 1 with a row, 3 without (descent and the two scheme declarations). | Incomplete | C04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.4 | EnhancedDerivedSheaves §E3.5 | yes, added by this pull request | yes: partial right and left adjoints under edge adjointability and invertible mixed-square mates, usable successively | new; C03 |
| 7.4 | AnalyticStacks §0.3 | yes, on `main` | yes: item (2), any ∞-category with pullbacks, k ≥ 2, opposites in L ⊆ {3, …, k} | new; three applications, C02 |
| 7.4 | EnhancedDerivedSheaves §E3.4 | yes | yes: coherent mates | unchanged item |
| 7.4 | EnhancedDerivedSheaves §E5:abstract.1 | yes | yes: symmetric monoidal ∞-categories | unchanged item |
| 7.4 | EnhancedDerivedSheaves §E3.2 | yes | yes: adjoint functor theorem | unchanged item |
| 7.4 | EnhancedDerivedSheaves §E2.6 | yes | yes: hypercover descent | unchanged item |
| 7.4 | DiamondSixOperations §S4.1 | yes | yes, for the Checks on T × Spa C | unchanged item |
| 7.5 | EnhancedDerivedSheaves §E3.5 | yes | yes, through VS7.4 | new |
| 7.5 | AnalyticStacks §0.3 | yes | yes, through VS7.4 | new |
| 7.5 | DiamondSixOperations §S2.3 | yes | yes: Rf_! by hypercovers | unchanged item |
| 7.5 | DiamondSixOperations §S2.4 | yes | yes: properties of Rf_! | unchanged item |
| 7.5 | DiamondSixOperations §S3.1 | yes | yes: Rf^! | unchanged item |
| 7.5 | EnhancedDerivedSheaves §E3.2 | yes | yes: adjoint functor theorem for Rf^! | unchanged item |
| 7.5 | VStackSheavesAndLisseCategories §VS0.2 | yes | yes: enhanced smooth descent | unchanged item |

Downstream use: VS7.4, the statement whose suppliers change, 6 clauses: Vsh_qcqs and W → VS7.3; D_ét(X, Λ) symmetric monoidal with ∗-pullbacks → EnhancedDerivedSheaves §E5:abstract.1, §E3.4; gluing of P and I against W → AnalyticStacks §0.3 (2), three times (C02); partial adjoints → EnhancedDerivedSheaves §E3.5; carrier of the enhanced operation map → `gap:vs-pii-enhanced-operation-map`, inherited (C01); ⊗-descent and !-codescent → EnhancedDerivedSheaves §E2.6, DiamondSixOperations §S4.1.

- Source locators checked against the text this round: 8. LiuZhengEnhanced Prop. 2.2.4 (line 3906, p. 79), Remark 2.2.5(1) (line 3978, p. 81); LiuZhengGluing Cor. 0.4 and its proof (lines 145–177, pp. 3–4), Thm 5.4 (line 2057, pp. 38–39), Remark 5.5 (line 2076); GHW22 Thm 3.14 (line 837, p. 17), Prop. 3.15 and proof (lines 851–873, p. 17). Printed pages read from running heads.
- Library declarations: the changed lines name none; the Lean file is unchanged and declares nothing.
- Cross-roadmap citations resolved: 14, as in the table; the resolver reports none unresolved. On `main`, restricted nerves are stated only in AnalyticStacks (and cited here); partial adjoints of multisimplicial diagrams are stated only in the §E3.5 this pull request adds.
- Record: the README at `88b1f7a` and at the head both have 6 layers; none removed, retitled or added; no item removed; one heading added (`### From TauCetiRoadmap.AnalyticStacks`). The removed text is the two contract paragraphs of the closed declarations.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. AnalyticStacks is on `main` and its README does not name this roadmap, so the new edge closes no cycle.
- Automatic checks: the worker's run passed every check; rerun here, every count on this folder is 0.
- Elaboration of `TauCetiRoadmap/VStackSheavesAndLisseCategoriesPartII/Suggested.lean`: exit 0, no output. The file declares nothing (its docstring names each headline and what it lacks), so there is no signature to compare and no one-tactic probe.
- Seeded targets (6.9, 7.3, 8.7, 8.9, 8.10, 9.3, 9.8, 10.2, 10.5, 10.6, 10.9, 11.2, 11.9, 11.10, 11.12) lie outside the changed and affected passages and were not re-read, except the definitions of VS7.3 used in C02. Open pull requests #4628 and #4629 also change this README; the description fixes the order (this one first).

Overlap check: read DiamondSixOperations, VStackSheavesAndLisseCategories and HeckeStacksAndLocalShtukas (closest on `main`; the open heads listed are of VStackSheavesAndLisseCategories; the third list is empty), and AnalyticStacks and EnhancedDerivedSheaves for the two objects the change moves. Gluing of restricted multisimplicial nerves: owner AnalyticStacks §0.3. Partial adjoints of multisimplicial diagrams: owner EnhancedDerivedSheaves §E3.5. Nothing else shared.

Source independence: changed passages only; 5 passages compared (step 5 of VS7.4, the two contract lines, the scope bullet, the scope paragraph) with 3 sources (LiuZhengEnhanced Prop. 2.2.4, LiuZhengGluing Thm 5.4 and Cor. 0.4, GHW22 Prop. 3.15); longest shared run 3 words ("a categorical equivalence"); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers VS7–VS11 build the six-functor formalism for fine maps of decent v-stacks of Gulotta–Hansen–Weinstein (2022) and the categorical-trace, Lefschetz–Verdier and characteristic-class results that Hansen–Kaletha–Weinstein (2022) use for the Kottwitz conjecture for local shtuka spaces; rests on the README (Summary and scope) and on GHW22 Theorem 3.14 read at its locator.

## Not verifiable

- none

Automatic checks set aside as false positives: run by hand without the list of this pull request's own folders, the check for changes outside the folder reports the README changes of the pull request's other roadmap folders; each is one of the pull request's own folders and has a review of its own.

## Source issues

- **Misprint** in GHW22 at the proof of Theorem 3.14, p. 18: the closing sentence calls the result Proposition 3.14; it should be Theorem 3.14; affects nothing.
- **Misprint** in GHW22 at the proof of Theorem 3.14, p. 18: the reference to the displayed composite map is printed as an unresolved "??"; it should be (3.1); affects nothing.

## For the human reviewers

- none
