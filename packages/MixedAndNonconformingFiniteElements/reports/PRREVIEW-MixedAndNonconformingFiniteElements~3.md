# Review of MixedAndNonconformingFiniteElements (pull request #3262 at c6f473d)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 147 lines changed since `ca393a7` finds that all three earlier findings are repaired and that the repairs introduce no new problem. The commuting projections of 6.2 are now the pair `J_h`, `J_h^b` of the cited theorem, the divergence statement on `RT_k` carries `d ≥ 1`, and the divergence theorem on a simplex is a stated target of 4.2 with an owner for its input. There are no small corrections and no format notes. Left to the human reviewers, as before: two books that could not be read, the printed page numbers, and the prior formalization named in the README.

## Previous findings

- R01 — repaired: 6.2 now asks for "linear maps `J_h` on `L²(Ω)^d` and `J_h^b` on `L²(Ω)` … each the identity on its range, such that `div J_h τ = J_h^b (div τ)`"; the Lean statement has `∃ Jb` with these properties.
- R02 — repaired: `theorem map_polyDiv_raviartThomas [NeZero d] (k : ℕ)`; the README bullet reads "for `d ≥ 1`, `div` maps `RT_k` onto `P_k`".
- R03 — repaired: 4.2 states `integral_div_eq_sum_facet` with a route through GeometricMeasureTheory §6.2 (on main, which states the divergence theorem for compactly supported `C¹` fields on a bounded Lipschitz domain); 6.1 cites 4.2.
- C01 — repaired: "*Needs:* … Mathlib's Hahn–Banach theorem `exists_extension_norm_eq` and `NormedSpace.inclusionInDoubleDual` for the lifting", with the route written out in the Lifting bullet.
- C02 — repaired: "Ern–Guermond II, Remark 54.6, p. 426 (MINI), and Remark 54.10, p. 429 (Taylor–Hood)".
- C03 — repaired: `exists_lift_of_infSup` no longer takes `hQ`; 1.1 says "the lifting uses only the reflexivity of `V`".
- C04 — repaired: `SimplicialMesh.cellOpen_le_domainOpens` is gone from `Suggested.lean`, its module docstring and the supplier contracts.
- N01 — repaired: the docstring of `SimplicialMesh.neighbor` says the cell across an interior facet is unique, "so the choice is harmless".
- N02 — repaired: the three Checks give the values without naming a tool.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 lifting, without `Q` reflexive | Hahn–Banach route rederived; `b = 2vq` on ℝ | `|g q| ≤ ‖g‖ ‖B.flip q‖/β`; extension `φ ∈ V''`, `u` with `B u q = g q`, `‖u‖ ≤ ‖g‖/β`; `β = 2`, `u = g/2` | true; elaborated type has no `hQ` |
| 4.1 divergence on `RT_k` | `d = 0` now excluded by `[NeZero d]`; `d = 1`, `k = 0` | `RT_0 = P_1`, `div` onto `P_0`, kernel `P_0` | true |
| 4.2 divergence theorem on a simplex | reference triangle, `u = x`; `d = 1`, `K = [0,1]`, `u = x²`; inward normals | `2·½ = 1` against `(1/√2)·√2 + 0 + 0 = 1`; `1 = u(1) − u(0)` with `μHE[0] = μH[0]` counting; inward gives `−1` | true; `facetNormal` points from vertex `a` to its altitude foot, outward |
| 6.1 conformity (route now through 4.2) | `φ v_K` on a cell is smooth | divergence theorem of 4.2 applies cellwise; interior facet terms cancel by normal continuity | true |
| 6.2 commuting projections | one cell, `q = 1`, `τ_m = ψ_m(x − x_K)`; `τ` in global `RT_k` | old identity would force `d|K| ≤ c‖τ_m‖ → 0`; new one only `div J_h τ = J_h^b(div τ)`, and `J_h^b q = q` on broken `P_k` | true; ErnGuermondI lines 10985–11001 (items (i)–(iii)) |
| 6.2 discrete inf-sup (route) | `v = J_h τ / C'`, `div τ = q` | `div v = J_h^b q / C' = q/C'` | true; ErnGuermondII lines 15316–15321 |
| 7.2 convergence rates (citation) | Remark 54.6 against MINI, 54.10 against Taylor–Hood | order `h` at ErnGuermondII line 16919–16921; `h²` at line 17035 | true |

The rows for the untouched statements stand as in the previous review, of `ca393a7`.

- Source locators checked against the text: 4 (Theorem 23.12 of ErnGuermondI; Lemma 51.10, Remarks 54.6 and 54.10 of ErnGuermondII), numbers and content; printed pages not (below).
- Library declarations opened at the pin: `exists_extension_norm_eq`, `Convex.toWeakSpace_closure`, `NormedSpace.isCompact_closure_of_isBounded`, `InnerProductSpace.toDual` (elaborated types read; each says what the *Needs* lines of 1.1 and 3.1 say of it); `MeasureTheory.Measure.euclideanHausdorffMeasure_zero` (`Mathlib/Geometry/Euclidean/Volume/Measure.lean` line 82).
- Cross-roadmap citations resolved: GeometricMeasureTheory §6.2 on main (README lines 839–854), which has the divergence theorem with the outer normal against `Hⁿ⁻¹` as cited.
- Elaboration: `Suggested.lean` elaborates with 33 `sorry` warnings and nothing else (34 theorems, the Euler identity proved). The elaborated types of the three changed theorems were printed with `#check @name` and agree with the README; nothing changed.
- One-tactic probe (`rfl`, `simp`, `exact?`) on the three changed theorems: none closes.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder is changed.
- Pull request text: the description names the pair of commuting projections, the supplier GeometricMeasureTheory §6.2 and 33 `sorry`; all agree with this head.

Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, EigenvalueApproximationAndAdaptiveFiniteElements, ParabolicAndSpectralGalerkinMethods; ownership as in the previous review (Raviart–Thomas spaces and `rtFamilies`: this roadmap; Banach–Nečas–Babuška, meshes, Lagrange spaces: GalerkinMethodsAndLagrangeFiniteElements; weak divergence: IncompressibleFluids §1.1); the divergence theorem on a simplex is stated by no other roadmap, open or on main, and its Lipschitz-domain input is owned by GeometricMeasureTheory §6.2, cited here.

Source independence: changed passages only; 3 passages compared with 2 sources (ErnGuermondI, ErnGuermondII), none shared; largest share ErnGuermondII, 29 of 56 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent. Hinze et al. and Arnold could not be read.

Research link: Layers 1, 2 and 5–7 state the Babuška–Brezzi theory, interior penalty, Raviart–Thomas and Stokes results as in Ern–Guermond 2021; Layer 8 is the discrete Poincaré inequality of finite element exterior calculus (Arnold 2018; Arnold–Falk–Winther 2006, 2010, cited by SobolevDifferentialForms). Rests on the README's sources and the ErnGuermondII text.

## Not verifiable

- Layer 3 (3.1, 3.2, 3.3): Hinze, Pinnau, Ulbrich, Ulbrich 2009 has no legal open copy; its locators were not read (unchanged by this revision).
- 8.1: Arnold 2018 (SIAM) is behind a paywall; Theorems 5.3 and 5.4 were not read (unchanged).
- Printed pages of both Ern–Guermond volumes, including the new "Remark 54.6, p. 426": the texts read are the authors' HAL deposits, whose pagination differs from the Springer pages cited; numbers of theorems and remarks agree.
- Boffi–Brezzi–Fortin, Theorem 8.8.1 (cited only under "Beyond this roadmap"): not read.

Automatic checks set aside as false positives: the rule against choosing a datum in the body of a definition flags `SimplicialMesh.neighbor`; the chosen cell is unique in a conforming mesh and the docstring now says so, so nothing is left to raise.

## Source issues

- none

## For the human reviewers

- Licence: the README ("Prior formalization") and the description name the author's repository lean-NASC as a prior formalization of the inequality behind 5.1; `Suggested.lean` was not compared with it.
- Not tested: Hinze et al. 2009 and Arnold 2018 could not be read, so the wording of Layers 3 and 8 was not compared with them; the Springer page numbers of Ern–Guermond were not checked.
- Scope: the main supplier, GalerkinMethodsAndLagrangeFiniteElements, is itself an open pull request by the same author; this roadmap copies its definitions and merges after it.
