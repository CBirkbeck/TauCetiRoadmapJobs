# Review of NormalizedLinksAndModelFunctions (pull request #4796 at 2a6a106)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new problem. The route of 5.8 now derives the invariance of the punctured tube from the constancy of the values `|T_i|` and gives a correct instance showing that supports are not preserved; the comparison `i_X` as a morphism of analytic spaces is a bullet of 2.7, and 2.4 states that the image of the generic fibre of a model is a compact analytic domain. There is one format note, not blocking, and nothing is left for a human to decide beyond the final approval.

## N01 — The instance in the route of 5.8 uses a chart at a point outside `Supp D`, while the route builds its charts at closed points of `Supp D`.

In the route of 5.8 (line 1480) the chart is "`γ = u` on `𝔾_{m,k}`, the parameter `u − 1` at the point `u = 1` shifted to the unit `u`". The computation is right (`u − 1` has the coefficients `u − 1` and `u`, so `|u − 1|(H(t, y)) = max(0, t) = t`), and the same point `y` lies in the chart `γ = u` on `𝔸¹_k` at the origin, which is one the route does construct; naming that chart would spare the reader the question of which charts are allowed.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: "`H` keeps, for every `t`, the values `|T_i|` of the coordinates of the chart … so `H` preserves `T(X, Supp D)` … It does not preserve supports", with the instance `|u − 1|(H(t, y)) = t`.
- R02 — repaired: 2.7 has the bullet "*comparison* (1.7): … a morphism of `k`-analytic spaces … an isomorphism onto an analytic domain of `X^an` exactly when `X` is separated"; 2.4 states "a compact analytic domain of `X^an`".
- C01 — repaired: the Check of 2.6 adds that the two sets cover `RZ(X, x)`, so both are open and closed and the map to the two-point discrete space separates the rings.
- C02 — not repaired: deferred (D01)
- N01 — repaired: "From Tau Ceti" names `TauCeti.AlgebraicGeometry.IsRegular` with its file, for the regular schemes of 5.3–5.8.
- N02 — repaired: the Scope paragraph and the docstrings name IntegralClosureOfIdealsAndReductions (Conventions and §1.1) as declaring the two definitions, Part II as repeating them.
- N03 — repaired: the route of 1.7 builds the discrete valuation ring with two centres from the join of the two local rings and IntegralClosureOfIdealsAndReductionsPartII §7.1 (c), now on the `*Needs:*` line.

## Verified sound

| Statement | Instances tried | README side | Computed | Result |
|---|---|---|---|---|
| 1.7 route, `i_X` not injective for `X` not separated | line with doubled origin; a lift with `ζ₁ = ξ`; two lifts with one closed image | DVR dominating the localized join has centres `ζ₁ ≠ ζ₂` | doubled origin: join `k[u]_{(u)}`, `ord_u` at both origins; `ζ₁ = ξ` forces `𝔪_{ζ₂}` units of `V`, so `ζ₂ = ξ`; equal closed images force equal lifts (`V ⊆ L`) | holds |
| 2.4 image of `𝒳̂_η` a compact analytic domain | `Spec R[x]`; `Spec R[x, y]/(xy − ϖ)`; model with empty special fibre | affinoid `{|b_j| ≤ 1}` on each affine, finitely many | disc `{|x| ≤ 1}`; `|x| ≤ 1`, `|y| = e⁻¹/|x| ≤ 1` gives `e⁻¹ ≤ |x| ≤ 1`; empty union; MN (2.2.1), (2.2.2) read (MN lines 187–212) | holds |
| 2.6 Check, normality needed | `z² = u²(u + 1)`, `char k ≠ 2`; `char k = 2` | the two sets are disjoint, cover, clopen | `(t − 1)(t + 1) = u ∈ 𝔪_R`; `(t + 1) − (t − 1) = 2` a unit; in characteristic `2`, `t² − 1 = (t − 1)²`, one branch: excluded by the hypothesis | holds |
| 2.7 comparison bullet | `𝔸^n_k`; `𝔾_m ⊆ 𝔸¹` (separated, not proper); doubled origin; infinite disjoint union of points | isomorphism on each `U^ℶ`; onto an analytic domain iff separated; onto `X^an` iff proper, `X` of finite type | `M(k[T]) ≅ {|T_i| ≤ 1}`; `𝔾_m^ℶ = {|u| = 1}`, a proper domain of `𝔾_m^an`; two points over `ord_u`; finite type excludes the union; Th 1.10 (1), (2) read (Th lines 771–800) | holds |
| 5.8 route, invariance of `T(X, Supp D)` | `f = T_i`; `f = u − 1` at the trivial point of `u = 1`; chart with `r < d` components | `|T_i|` constant in `t`; tube is `0 < |T_1 ⋯ T_d| < 1`; supports move | `max(|T_i|, t·|T_i|) = |T_i|` for `t ≤ 1`; `max(0, t·1) = t`, support generic for `0 < t < 1`; `|T_j| = 1` on `U^ℶ` for the shifted units, product is `|z_1 ⋯ z_r|`; Th 3.22 (1), 3.27 read (Th lines 1993, 2140–2156) | holds |
| `IsIntegralOverIdeal`, `idealIntegralClosure` (docstrings changed) | bodies against the base roadmap's and Part II's `Suggested.lean` on main | same bodies, declared under §1.1 of the base roadmap | `∃ p, p.Monic ∧ (∀ i, p.coeff i ∈ I ^ (p.natDegree − i)) ∧ p.eval x = 0` and `Ideal.span {x | …}` in all three files | agree |

The rows for the untouched statements stand as in the previous review, of `10a993b`.

- Filed text: none found.
- Source locators checked against the text in the changed passages: Th Proposition 1.10 (1)–(3), Remarque 3.22 (1), Corollaire 3.27 (1), (2) with its proof; MN (2.2.1), (2.2.2). All at their numbers.
- Library declarations opened at the pin: Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular` in `TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean`.
- Cross-roadmap citations resolved on main for the changed lines: TropicalAndBerkovichArithmetic §§0.15, 0.19 (rational and affinoid domains), 0.21 (analytic atlases and morphisms), 0.22; IntegralClosureOfIdealsAndReductionsPartII §7.1 (c); IntegralClosureOfIdealsAndReductions Conventions and §1.1.
- Dependency check: `depcheck: 102 roadmaps, 470 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. All other automatic checks passed. Nothing outside the folder changes.
- Elaboration of `Suggested.lean`: nine `sorry` warnings and nothing else; the change touches only docstrings, so the elaborated types are those of the previous review.
- Title and description read against the head: the description already names 2.6, 2.7 and 5.8 and the suppliers; no sentence is contradicted by the change.
- Wording: the five changed passages (routes of 1.7, 2.4, 2.7, 5.8, Check of 2.6) compared with Th 1.10 and its proof, Th 3.22, 3.27 and MN (2.2.2); nothing shared beyond formulas and standard names.

Overlap check: read LocalUniformization, ToroidalEmbeddings, ToroidalSemistableReduction; nothing shared beyond the objects the previous review lists with their owners (monomial valuations: LocalUniformization, cited; cone complexes, blow-ups of strata and étale charts: ToroidalEmbeddings, cited), and the change adds no object.

Source independence: changed passages only; 5 passages compared with 2 sources (Th, MN), none shared; largest share Th, as in the previous review (33 of about 152 locator mentions); the change adds, removes or reorders no layer, so the contents were not compared again: independent.

Research link: Layers 1–2 build the spaces of Thuillier 2007 and Fantini 2018 and de Felipe's 2019 comparison with Zariski–Riemann spaces; Layers 4–5 are the density, retraction and limit theorems that Jonsson–Mustaţă 2012, Boucksom–de Fernex–Favre–Urbinati 2015, Mustaţă–Nicaise 2015, Boucksom–Favre–Jonsson 2016 and Boucksom–Jonsson 2022 use for multiplier ideals, weight functions and pluripotential theory. Rests on the README's consumers and the sources read.

Scope: in scope by a maintainers' decision — the maintainers' decision on this pull request, not a numbered one, meets the published-mathematics test for the density theorems 4.1 and 4.2 on Noetherian schemes, which BFJ08 and BJ state in special settings. Field: algebraic geometry. Sources refereed (manuscripta math. 2007, Trans. AMS 2018, Ann. Inst. Fourier 2012, J. Algebraic Geom. 2016; Th from its running head, others per earlier reviews). No cited author is the pull request's author.

## Not verifiable

- ZS2 Chapter VI §17: settled as uncertified, cited only in the scope paragraph; not read.
- MultiplierIdealsOfPairsAndPointSeparation §9.10a ("Compared, not imported"): untouched by the change and not opened in this round.
- The venues of the sources were not looked up again in this round.

## Source issues

- **Error** in Th at the proof of Corollaire 3.27 (2), p. 436: the source says each `H(t, ·)`, `t < 1`, stabilises the fibres of both `ρ` and `r`; it should be the fibres of `r` and the values of the chart coordinates, since supports can move; affects the proof.
- **Error** in Th at Proposition 1.10 (2), p. 399: the source says `i_X` is an isomorphism onto `X^an` exactly when `X` is proper, for every locally algebraic `X`; it should assume `X` of finite type (an infinite disjoint union of points is a counterexample); affects a stated result.

## For the human reviewers

- none
