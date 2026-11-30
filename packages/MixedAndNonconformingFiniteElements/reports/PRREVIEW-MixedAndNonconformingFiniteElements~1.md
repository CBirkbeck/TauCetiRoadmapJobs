# Review of MixedAndNonconformingFiniteElements (pull request #3262 at ca393a7)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The bounded commuting projection of 6.2 is false as stated (an `L²`-bounded operator cannot have the broken `L²` projection of `div τ` as its divergence, and the cited theorem commutes with a different projection); the Lean statement of the divergence on `RT_k` is false for `d = 0`; and 4.2 and 6.1 rest on a divergence theorem on a simplex that Mathlib does not have at the pin. There are four small corrections and two format notes, none blocking. Two cited books could not be read, and the printed page numbers could not be checked; both are left to the human reviewers.

## R01 (P1) — No `L²`-bounded operator into the global `RT_k` has the broken `L²` projection of `div τ` as its divergence, so the commuting projection of 6.2 does not exist

The first bullet of 6.2 (README lines 493–498) and `exists_boundedCommutingProjection_div` (`Suggested.lean` lines 718–731) ask for `J_h` bounded on `L²(Ω)^d`, with values in the global `RT_k`, such that `∫_K (div J_h τ) q = ∫_K (div τ) q` for all `q ∈ P_k` whenever `τ` has a weak divergence in `L²`. An implementer cannot prove this. Take one mesh, one cell `K` with barycentre `x_K`, and `q = 1`. On the finite-dimensional space `RT_k` restricted to `K`, the functional `v ↦ ∫_K div v` is bounded by a constant times `‖v‖_{L²(K)}`, so `|∫_K div J_h τ| ≤ c_K ‖J_h‖ ‖τ‖_{L²}`. Now let `τ_m = ψ_m · (x − x_K)` with `ψ_m` smooth, equal to `1` on `∂K` and supported within distance `1/m` of `∂K`. Then `τ_m` is smooth, `∫_K div τ_m = ∫_{∂K} (x − x_K)·n = d |K|` for every `m`, and `‖τ_m‖_{L²(K)} → 0`. The required identity gives `d |K| ≤ c_K ‖J_h‖ ‖τ_m‖ → 0`, a contradiction. The hypotheses are satisfiable (an open triangle with the one-cell mesh repeated), so the Lean statement is false.

The source does not claim it. In Ern–Guermond I, Theorem 23.12 (ErnGuermondI lines 10985–10998), the diagram commutes with `J_h^b`, the operator of the same mollification construction onto the broken `P_k` (lines 10975–10981); it is `L^p`-stable and leaves the broken `P_k` pointwise invariant, but it is not the orthogonal projection. The proof of Lemma 51.10 (ErnGuermondII lines 15316–15322) uses exactly `div J_h^d ς = J_h^b(div ς) = q_h` for `q_h` in the broken `P_k`.

The smallest change: state the pair. There are `C` and, for each mesh, linear maps `J_h` on `L²(Ω)^d` and `J_h^b` on `L²(Ω)`, both of norm at most `C`, with values in the global `RT_k` and the broken `P_k`, each the identity on its range, and `div J_h τ = J_h^b (div τ)` whenever `τ` has a weak divergence in `L²`. In Lean, add `∃ Jb` with these properties and replace the moment identity by `div (v i) = Jb h` almost everywhere on each cell. The proof route of the inf-sup condition and of 6.3 is unchanged, since it only uses `J_h^b q = q` on the broken `P_k`. The second Check of 6.2 ("consistent with the projection of `div τ ∈ P_k`") then reads with `J_h^b` in place of the `L²` projection.

## R02 (P2) — `map_polyDiv_raviartThomas` is false for `d = 0`: the Lean statement lacks the hypothesis `d ≥ 1` that the README states

The README says the statements of 4.1 hold for `d ≥ 1` (line 307), and `finrank_raviartThomas` carries `[NeZero d]`, but `map_polyDiv_raviartThomas` (`Suggested.lean` lines 481–483) is stated for every `d`. For `d = 0` the type `Fin 0 → MvPolynomial (Fin 0) ℝ` has one element, so `raviartThomas 0 k = ⊥` and its image under `polyDiv 0` is `⊥`, while `MvPolynomial.restrictTotalDegree (Fin 0) ℝ k` contains `1`. I proved the negation of the first conjunct at `d = 0`, `k = 0` on a copy of the file (the element `1` lies in the right side; any preimage is `0` by `Subsingleton.elim`), and it elaborates.

The smallest change: add `[NeZero d]` to `map_polyDiv_raviartThomas`. The other statements of Layer 4 are unaffected (`polynomial_deRham_exact` is in three variables; the normal-trace statement holds trivially at `d = 0`).

## R03 (P2) — The interpolant of 4.2 and the conformity of 6.1 need a divergence theorem on a simplex, which the README attributes to Mathlib and which Mathlib does not have at the pin

The *Needs* line of 4.2 (line 350) reads "Mathlib's divergence theorem on a simplex for the commuting property", and that of 6.1 (lines 477–479) "the divergence theorem on a simplex". At the pin Mathlib's divergence theorem is for boxes only (`Mathlib/MeasureTheory/Integral/DivergenceTheorem.lean`, `Mathlib/Analysis/BoxIntegral/DivergenceTheorem.lean`); a search of `Mathlib/MeasureTheory` and `Mathlib/Analysis/BoxIntegral` for simplices finds nothing, and the only simplex measure file is `Mathlib/Geometry/Euclidean/Volume/MeasureSimplex.lean`, which has volumes and no boundary integral. Tau Ceti has the parallelepiped and half-space forms (`TauCeti/MeasureTheory/Integral/DivergenceTheorem/Affine.lean`, `InnerHalfSpace.lean`), not a simplex. So integration by parts on a cell against `μHE[d − 1]` on its facets, used by `exists_raviartThomas_interpolant` and `hasWeakDivergenceOn_of_mem_rtFamilies`, has no owner here.

The smallest change: name an owner. SobolevDifferentialForms §5.2 on main states Green's formula on a bounded Lipschitz domain with the boundary integral against `μHE[n − 1]` (from GeometricMeasureTheory G6); citing it requires that a simplex is a bounded Lipschitz domain with the facet normals of `facetNormal`, which would then be a stated item of 4.2. Alternatively state the divergence theorem for polynomial (or `C¹`) fields on a simplex as a target of 4.2, with its hypotheses, and let 6.1 cite it.

## C01 — The *Needs* line of 1.1 cites "Mathlib's closed range theorem", which Mathlib does not have under that name at the pin

A search of the pinned Mathlib for a closed range theorem for Banach-space adjoints finds none (the nearest are `ContinuousLinearMap.antilipschitz_of_injective_of_isClosed_range` and its neighbours in `Mathlib/Analysis/Normed/Operator/Banach.lean`, lines 345–399, which go from closed range to a lower bound). The lifting of 1.1 needs only Hahn–Banach: the functional `B.flip q ↦ g q` on the range of `B.flip` has norm at most `‖g‖/β` and extends to `V'`, and reflexivity of `V` turns the extension into `u`. Naming Hahn–Banach and `NormedSpace.inclusionInDoubleDual` in the *Needs* line would make it checkable.

## C02 — The convergence rate of the MINI pair is Remark 54.6 of Ern–Guermond II, not Remark 54.10

The third bullet of 7.2 (lines 583–585) cites Remark 54.10 for both pairs. Remark 54.10 (ErnGuermondII line 17035) is the `h²` rate of the Taylor–Hood pair only; the `h` rate of the MINI pair is Remark 54.6 (ErnGuermondII line 16919). Cite both.

## C03 — Reflexivity of `Q` is not used by the lifting `exists_lift_of_infSup`

By the Hahn–Banach argument of C01 the statement holds with `V` reflexive and `Q` any Banach space; the hypothesis `hQ` (`Suggested.lean` line 251) can be dropped from the lifting, or the README can say that it is kept for uniformity with the Babuška–Brezzi theorem, where the source uses it (ErnGuermondII lines 14117–14121).

## C04 — The copied lemma `SimplicialMesh.cellOpen_le_domainOpens` is used by no statement of the file

It is a one-line consequence of `interior_mono` (`Suggested.lean` lines 145–147), copied from the supplier, and nothing in this file refers to it. It asks an implementer for nothing here; it could be left to its owner and removed from the list of copies in the supplier contracts (README line 673).

## N01 — `SimplicialMesh.neighbor` selects its cell by `Classical.choose`

In a conforming mesh the cell across an interior facet is unique (two further cells containing the facet would lie on the same side of its hyperplane and overlap), so the choice is harmless; the docstring would say so, or the definition would take the unique such cell.

## N02 — Two Checks say how a number was obtained ("computed with numpy", "computed with sympy", lines 327, 380, 422)

The Check is the value; the tool is process narrative.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 lifting | `b = 2vq` on ℝ; Hahn–Banach route | `β = 2`, `u = g/2`, equality; holds without `Q` reflexive | true; C03 |
| 1.1 Babuška–Brezzi iff | `V = Q = 0`; `a = u₁v₁`, `b = v₁q` on ℝ² | both sides true; `a = 0` on `ker B = span e₂`, `u₂` free | true; matches Thm 49.13 (ErnGuermondII 14092) |
| 1.2 a priori bounds | rederived; `a = u·v`, `b = v₁q`, `f = (1,0)`, `g = 1` | constants `1/α`, `(1+‖a‖/α)/β`, same, `‖a‖(1+‖a‖/α)/β²`; `u = e₁`, `p = 0`, bounds `3`, `4` | true; matches (49.38) |
| 2.1 discrete iff | `V_h = 0, Q_h = 0`; `V_h = 0, Q_h ≠ 0`; `V_h = span e₁, Q_h = 0` | true/true; false/false; `a = 0` on `K_h`, singular | true; Prop 50.1 (ErnGuermondII 14367) |
| 2.2 error bounds | rederived; `V_h = span(e₁+e₂)`, `f = (0,1)`, `g = 0` | `c₁ = 1+‖a‖/α_h`, `c₂ = ‖b‖/α_h`, `c₃ = c₁‖a‖/β_h`, `c₄ = 1+‖b‖/β_h+c₂‖a‖/β_h`; `β_h = 1/√2`, `u_h = 0`, `p_h = 1` | true; Lemma 50.2 (14402) |
| 2.2 constrained best approximation | same example, `w_h = e₁+e₂` | `Z_h = {0}`, `1 ≤ 1+√2` | true |
| 2.3 quasi-optimality | `V_h = span e₁`, `Q_h = 0`, `f = v₂` | `u_h = t e₁` all solve; error `√(1+t²)`, distances `1`, `0` | true; hypothesis needed; Cor. 50.5 (14469) |
| 3.1 existence | all spaces ℝ; `Q = 0, α = 0`; weak limit argument without `Y` reflexive | `u = (g−q_d)/(1+α)`; every pair optimal | true; source unread |
| 3.2 optimality system | scalar example; `α = −1`, `Q = 0` | `p = q_d − ȳ`, `αū = ȳ − q_d`; system holds at `0`, cost unbounded below | true; source unread |
| 3.3 box constraints | `a=0,b=1`: `(α,w) = (1,−2)`, `(2,1)` | `ū = 1`; `ū = 0`, `⟪1,u⟫ ≥ 0` | true; source unread |
| 4.1 dimension, divergence, traces | `d=1,2,3`, `k=0,1,2`; `d = 0` | `k+2`; `3,8,15`; `4,15,36`; at `d=0` image `⊥` against `1 ∈` right side | dimension true; divergence false at `d=0`: R02 |
| 4.2 unisolvence, interpolant | count `d=1,2,3`; `d=1` endpoints and moments | `(d+1)C(k+d−1,d−1)+dC(k+d−1,d)` equals `dim RT_k` | true; needs divergence theorem: R03 |
| 4.3 Nédélec, exactness | `k=0,1,2`; curl-free top part | `6, 20, 45`; ranks `3,3,1` and `9,11,4`; `(k+2)φ_{k+2} = x·s = 0` | true; Lemmas 15.7, 15.10 (ErnGuermondI 6598, 6619) |
| 5.1 coercivity | rederived with weights `1/2`; `η₀ = 0`, `v = x₁` on reference triangle | `det = (η₀−β²)²/(1+η₀)²`; form `= 1/2 − 1 = −1/2` | true; Lemma 38.6 (ErnGuermondII 8098) |
| 5.2 rates | `∇u` against piecewise constants for `sin πx₁ sin πx₂` | leading term `π²h/√18 = 2.326h`: `0.0727` at `N = 32` | consistent; Thms 38.10, 38.12 (8272, 8311) |
| 6.1 conformity | `g = x`; arbitrary values on facets | weak divergence `d`; facets Lebesgue-null | true; R03 for its route |
| 6.2 commuting projection | one cell, `q = 1`, `τ_m = ψ_m(x−x_K)` | `∫_K div τ_m = d|K|`, `‖τ_m‖ → 0` | false: R01 |
| 6.2 discrete inf-sup | lifting form against (51.23) | `β = 1/C` after scaling `v = J_hτ/C` | true; Lemma 51.10 (15301) |
| 6.3 mixed method | pressure bound rederived; `d=1`, `p = x(1−x)` | `‖p−p_h‖ ≤ ‖p−Π_hp‖ + C‖σ−σ_h‖`, no `|div σ|` term; `σ_h = σ = 2x−1` | true; Thm 51.16 (15373–15401) |
| 7.1 divergence onto `L²₀` | `d = 1`; `q = 1` | `v = ∫₀ˣ q`, `β = 1`; no preimage | true; Lemma 53.9 (16170) |
| 7.2 MINI, Taylor–Hood | one triangle; edge-bubble construction | bubbles give `−∫ b ∂_l q ≠ 0`; `P₂ ∩ H¹₀ = 0`; tangents must span | true under the stated span hypothesis; Lemmas 54.5, 54.8, 54.9 |
| 8.1 discrete Poincaré | rederived; `V_h = span(e₁+te₂)`; `v = e₂` | `‖v‖² = ⟪v,π₀z⟫`; equality with `‖π₀‖ = √(1+t²)`; kernel element | true; source unread |

- Source locators checked against the text: 27 theorem, lemma, remark and equation numbers in ErnGuermondI and ErnGuermondII (numbers and hypotheses; pages not, see below).
- Library declarations opened at the pin: `TauCeti.PDE.IsWeakSolutionDirichlet` (`TauCeti/Analysis/PDE/DirichletProblem.lean` 189), `TauCeti.PDE.UniformlyEllipticOn` (`Ellipticity/Basic.lean` 534), `HasWeakFDerivOn.integral_inner_gradient_eq_neg_integral_smul_trace` (`Sobolev/WeakDeriv/Divergence.lean` 79), `NormedSpace.isCompact_closure_of_isBounded` (`Mathlib/Analysis/Normed/Module/DoubleDual.lean` 145), the divergence-theorem files named in R03.
- Cross-roadmap citations resolved: GalerkinMethodsAndLagrangeFiniteElements §§1.1, 1.2, 1.4, 5.2, 5.3, 6.3 at its open head; SobolevDifferentialForms §§3.6, 5.2, 6.1, 7.4, IncompressibleFluids §1.1 and SobolevPolynomialApproximation §4.1 on main. `HasWeakDivergenceOn` agrees with the copy in `IncompressibleFluids/Suggested.lean` lines 60–62; Tau Ceti has no such declaration.
- Elaboration: `Suggested.lean` elaborates with 32 `sorry` warnings and nothing else. The elaborated types of all 87 declarations were compared with the README; binders are dropped only on definitions whose types do not need them; nothing changed.
- One-tactic probe (`rfl`, `simp`) on all 32 sorried theorems: none closes.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, EigenvalueApproximationAndAdaptiveFiniteElements, ParabolicAndSpectralGalerkinMethods; Raviart–Thomas spaces and `rtFamilies`: owner this roadmap (the eigenvalue roadmap copies and cites §§4.1, 6.1); Banach–Nečas–Babuška, Fortin's criterion, Strang lemmas, meshes, Lagrange spaces: owner GalerkinMethodsAndLagrangeFiniteElements, cited here; weak divergence: owner IncompressibleFluids §1.1, copied here.

Source independence: 14 passages compared with 2 sources (ErnGuermondI, ErnGuermondII), none shared; largest share ErnGuermondII, 28 of 55 locators; contents compared with ErnGuermondII: Layers 1, 2, 6, 7 draw on Ch. 49, 50, 51, 53–54 in that order, each taking one to three results, with Layer 5 (Ch. 38) after them and Layers 3, 4, 8 from other sources; the order is forced by the *Needs* lines (2.1 on 1.1, 6.3 on 2.2, 7.2 on 2.1): independent. Hinze et al. and Arnold could not be read.

Research link: Layers 1, 2 and 5–7 state the Babuška–Brezzi theory, interior penalty, Raviart–Thomas and Stokes results as in Ern–Guermond 2021; Layer 8 is the discrete Poincaré inequality of finite element exterior calculus (Arnold 2018; Arnold–Falk–Winther 2006, 2010, cited by SobolevDifferentialForms). Rests on the README's sources and the ErnGuermondII text.

## Not verifiable

- Layer 3 (3.1, 3.2, 3.3): Hinze, Pinnau, Ulbrich, Ulbrich 2009 has no legal open copy that the sources service found; Assumption 1.42, Theorems 1.43, 1.46, 1.48, Lemma 1.12 and Corollary 1.3 were not read. The mathematics was checked independently.
- 8.1: Arnold 2018 (SIAM) is behind a paywall (the publisher page refuses access); Theorems 5.3 and 5.4 and pp. 38, 56, 59 were not read. The statement was rederived.
- Printed pages of both Ern–Guermond volumes: the texts read are the authors' HAL deposits (hal-03226049, hal-03226050), whose pagination differs from the pages cited (Theorem 49.13 is on p. 296 there against p. 358 cited; Theorem 23.12 on pp. 246–247 against p. 296; Lemma 14.3 on p. 137 against p. 163). Theorem numbers agree throughout; the Springer page numbers were not checked.
- Boffi–Brezzi–Fortin, Theorem 8.8.1 (cited only under "Beyond this roadmap"): not read.

## Source issues

- none

## For the human reviewers

- Licence: the README (line 734) and the description name the author's repository lean-NASC as a prior formalization of the inequality behind 5.1; `Suggested.lean` was not compared with it.
- Not tested: Hinze et al. 2009 and Arnold 2018 could not be read, so the wording of Layers 3 and 8 was not compared with them; the Springer page numbers of Ern–Guermond were not checked.
- Scope: the main supplier, GalerkinMethodsAndLagrangeFiniteElements, is itself an open pull request by the same author; this roadmap copies its definitions and merges after it.
