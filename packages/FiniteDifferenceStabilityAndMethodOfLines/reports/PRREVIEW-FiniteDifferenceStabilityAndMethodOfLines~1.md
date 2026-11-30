# Review of FiniteDifferenceStabilityAndMethodOfLines (pull request #3318 at 5427ee8)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the strong stability theorem for convex functionals of §7.3 is also a headline of the open roadmap NonlinearStabilityOfTimeSteppingSchemes (§3.1), which says it owns it, and neither text names the other. Every statement I recomputed is true as written, including the degenerate cases (order 0, the zero space, `ε ≤ 0`, `α ≤ 0`, empty `K`), and `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and two format notes, none blocking. Of the eleven sources only the Neilan–Salgado–Zhang survey could be read (as its preprint), so the book locators are unchecked, and that is left to the human reviewers.

## R01 (P2) — The strong stability theorem of §7.3 is also §3.1 of NonlinearStabilityOfTimeSteppingSchemes, and both roadmaps claim it

An implementer of either roadmap would formalize the same theorem twice, on two incompatible carriers. Scope and ownership here (line 805) says the roadmap owns "positivity and strong stability preservation of Shu–Osher forms", and §7.3 states `shuOsher_explicit_le`: if forward Euler steps do not increase a convex `Φ`, the stages of an explicit Shu–Osher form with `ατ q_ij ≤ p_ij` and rows of `p` summing to `1` satisfy `Φ(vᵢ) ≤ Φ(v₀)`. The open roadmap NonlinearStabilityOfTimeSteppingSchemes (pull request #3304, README §3.1 and its `Suggested.lean`, `ShuOsherForm.convex_le_of_isSSPWith`) states the same theorem: for convex `φ` with `φ(v + τ F v) ≤ φ v`, a form with coefficient `r ≥ 0` and `0 ≤ h ≤ r τ` has `φ(Y i) ≤ φ u`; its Scope says "Owned here: … Shu–Osher forms, their stages and their coefficient, with 3.1 and 3.2". With `α = 1/τ_FE` and `r = min p/q` the two hypotheses coincide for `α > 0`. Neither README names the other roadmap. The conventions also differ: stages indexed by `Fin (s + 1)` with `p i j`, `q i j` for `j < i` here, by `ℕ` with `α i j`, `β i j` for `j ≤ i < s` and a structure `ShuOsherForm` there.

What this roadmap has that the other lacks is the time-dependent field with stage times `t + c_j τ`, the terms with `p_ij = 0` when `α ≤ 0`, and the positivity theorems of §§7.1–7.2, which the other roadmap explicitly leaves out (its Scope lists implicit methods as not treated and describes positivity as "the counterpart of 3.1 for an invariant set"). The smallest change: give the theorem one owner. Either §7.3 cites NonlinearStabilityOfTimeSteppingSchemes §3.1 for the autonomous statement and keeps as its own target only the extension (non-autonomous `F`, `α ≤ 0`), with a line in Scope and ownership saying so, and the positivity statements of §7.2 say how their coefficients `p, q, α τ` correspond to that roadmap's `α, β, r`; or the two authors agree that the theorem lives here, and this README says that NonlinearStabilityOfTimeSteppingSchemes §3.1 is to cite §7.3. In both cases the pull request description should name that roadmap among the open ones it relates to.

## C01 — The Check for `N = 1` in §1.2 gives the wrong reason for the hypothesis `N ≥ 2`

The Check (line 168) says the empty matrix has condition number `0`, "which is why the headline assumes `N ≥ 2`". At `N = 1` the condition-number clause holds: `cot²(π/2) = 0`. So do positive definiteness and the norm, `8 cos²(π/2) = 0`. The clause that fails is the norm of the inverse: it is `0` for the empty matrix, while `h²/(8 sin²(πh/2)) = 1/8`. The Check should name that clause.

## C02 — The guide to the layers says §5.1 uses the logarithmic norm, and its *Needs:* line names §1.1; the text of §5.1 uses neither

"How to read the build" (line 59) says "Layer 5 uses the logarithmic norm of Layer 4 for its semi-discrete headline". The route of the semi-discrete form in §5.1 goes through the continuous functional calculus (`norm_cfc_le`), and no Layer 4 item appears in its *Needs:* line. That line (536) lists §1.1, which none of the three statements of §5.1 uses; §5.3 is the one that needs it, and lists it. Either drop both references or give the route that uses `μ₂`.

## C03 — The forward Euler hypothesis is written `0 ≤ ατ ≤ 1` in the README and `0 ≤ τ`, `ατ ≤ 1` in the Lean statements

For `α < 0` the two differ: `0 ≤ ατ ≤ 1` allows only `τ = 0`, the hypothesis is then empty, and the positivity and stability conclusions would be false for an arbitrary `F`. The next sentence of the same paragraph (line 639), "for `α ≤ 0` the hypothesis holds for every step `τ ≥ 0`", and all four Lean statements of Layer 7 use `τ ≥ 0` and `ατ ≤ 1`, under which the theorems are true (I checked the cases `α > 0`, `α ≤ 0` and `p_ij = 0`). Write `τ ≥ 0` and `ατ ≤ 1` in the introduction of Layer 7 (line 636) and in §7.3 (line 673).

## C04 — The description counts 17 definitions; the file has 16

"`Suggested.lean` has 17 definitions, two structures and 50 theorems" should read 16 definitions: the file has 16 `def`, 2 `structure` and 50 `theorem` declarations, 68 in all, of which 48 are `sorry` targets and two are proved.

## N01 — §7.3 cites [GST] with no locator

The only locator on the strong stability theorem is LeVeque's two-stage case for total variation. For the general statement the paper's Section 2.2 with its Lemma 2.1 is the place (the locator the other roadmap gives; I could not read the paper to confirm it).

## N02 — The `#check` block and one import pin declarations no statement uses

Of the 65 `#check` lines many pin general notions (`deriv`, `ContinuousOn`, `Filter.Tendsto`, `MonotoneOn`, `fderiv`) and not a specific supplier lemma, and `TauCeti.Analysis.Semigroups.BoundedGenerator.Basic` is imported only for two of them: the Conventions say the statements use `NormedSpace.exp` directly, the semigroup `ofBounded` being real-linear. The semigroup bullet of the Conventions and its supplier-contract entry could say that no target consumes it, or go.

## Questions for the author

- §1.5, third Check: the README says that [Is, Theorem 8.2, p. 154] bounds the unscaled Euclidean norm of the error by `O(h²)` and that this is not correct as written. The arithmetic is right (`(N − 1)²` entries of size `h²` give a norm of order `h`), but I could not read the book: does the theorem, or the section's standing notation, define the norm without the factor `h`?
- §8: the numbers cited from [NSZ] (Definitions 2.10, 2.43, 2.47, 2.49, 2.53, 3.1, 3.3, 3.5, Remark 3.2, Theorem 3.7, pp. 153–184) are those of the Acta Numerica version? The preprint has the same items in the same order under other numbers (2.15, 2.62, 2.66, 2.68, 2.73, 3.4, 3.6, 3.8, 3.5, 3.11); its Theorem 3.7 is the Lax–Richtmyer theorem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 eigenpairs, orthogonality | `n = 0, 1, 2` | `n=1`: eigenvalue `a`; `n=2, j=0`: vector `(√3/2, √3/2)`, norm² `3/2`, eigenvalue `a + b` | true | none |
| 1.2 eigenpairs, norm, `κ` | `N = 1, 2, 3, 4, 6` | `N=2`: `[16]`, `κ = 1`; `κ = 3, 5.828, 13.928`; `N=1`: `κ = 0 = cot²(π/2)`, inverse norm `0 ≠ 1/8` | true for `N ≥ 2` | C01 |
| 1.3 M-matrix | order 0, 1, `[[2,−1],[−1,2]]`, `diag(1,1)`, `[[1,−1],[−1,1]]`; `N = 2, 6, 8` | order 0 fails the definition; `1×1` irreducible by its loop; least inverse entries `0.0625`, `7.64e−5`, `1.39e−5` | true | none |
| 1.4 second difference, truncation, maximum principle (sample) | `x⁴` at `0`; `v = −x(1−x)`; barrier; `N = 0, 1` | `2h² = h²·24/12`; `Δ_h v = 2`; `Δ_h φ = −1`, `φ(½,½) = 1/8`; `N ≤ 1`: every point is boundary | true | none |
| 1.5 existence, uniqueness, `h²/96` (sample) | `u = sin(πx)e^y`, `N = 4, 8, 16`; `N = 0` | errors `0.05134`, `0.01319`, `0.003339`; bounds `0.1742`, `0.04354`, `0.01088`; comparison gives `c/8`, `c = h²(Mx+My)/12` | true | none |
| 2.1 three definitions (sample) | zero space, `ε ≤ 0`, Jordan block, `T = 0` on `ℂ` | `σ_min(0.32 − J) = 0.0936`, `σ_min(0.35 − J) = 0.1103`; zero space: both sides empty; index `n` is the least of `n+1` singular values | true | none |
| 2.2 inclusions, normality (sample) | `n = 0`, `z = dᵢ`, `V = [[1,100],[0,1]]`, Jordan block | `κ₂(V) = 10002`; `z = dᵢ` needs `εκ > 0`, holds since the set is empty for `ε ≤ 0`; converse via norm-one projectors | true | none |
| 2.3 shape, components (sample) | `ε = 0`, `diag(0,1)` at `ε = ½`, zero space | `ε = 0`: empty, count `0 ≤ dim`; discs of radius `½` about `0, 1` disjoint, so two components | true | none |
| 3.1 easy half, power-bounded (sample) | `T = 1`, Jordan block, `[[1,1],[0,1]]`, zero space | `𝒦(1) = 1`; `𝒦(J)` values `0.640, 0.946` at `|z| = 2, 10`, bound `1`; both `⊤`; zero space `0 ≤ 0` | true | none |
| 3.2 Spijker's lemma (sample) | `r = z^N`, `N = 0` | length `2πN·1`; constants give `0 ≤ 0` | true (known theorem) | none |
| 3.3 hard half | `N = 0`, `k = 0`, Jordan `N=3, γ=2` | `0 ≤ e·0·𝒦 = 0`; `k=0` needs `𝒦 ≥ 1/(eN)`, and `𝒦 ≥ 1`; power bound `4` | true | none |
| 3.4 exponentials | `T = 0, −1, 1` on `ℂ` | `sup Re z/|z| = 1`; `sup Re z/|z+1| = 1`; `⊤` on both sides | true | none |
| 4.1 logarithmic norm | `diag(−1,−2)`, Jordan block, `t = 0`, zero space | `μ = −1`; `μ₂ = ½`, `μ₁ = μ∞ = 1`; `μ(s·1) = s`; zero space quotient `−1/τ` | true | none |
| 4.2 exponentials, resolvents (sample) | `T = −1`; Jordan block; `T = 1, w = 1, τ = 1` | `‖e^{0.1J}‖ = 1.0512 < 1.0513`; `1.618 < 1.649`; infinite dimension: lower bound `1 − τμ` and continuation in `τ` | true | none |
| 4.3 `ℓ^p` formulas (sample) | `[[−3,1],[2,−4]]`, Jordan block, `diag(−1)` | `μ∞ = −2`, `μ₁ = −1`; `μ₂ = ½`; `−1` against row sum of moduli `1` | true | none |
| 5.1 normal matrices | order 0, swap matrix, `J + ½` | order 0: `0` against `ρ⁰ = 1`, excluded by `n+1`; `‖J+½‖ = 1.2071 > ½` | true | C02 |
| 5.2 von Neumann on `ℓ²(ℤ)` (sample) | upwind, backward Euler, `b = δ₀ − δ₁`, `b = 0` | `|ρ|² = 1 − 4ν(1−ν)sin²(θ/2)`; `ρ_b = 1 + 4μ sin²(θ/2)`; non-`ℓ²` solution `c`, `c − 1`; `b = 0` excluded | true | none |
| 5.3 θ-method | `m = 0, 1, 9`; `θ = 0, ¼, ⅖`; `θ = −1` | `|r| ≤ 1` iff `2 + (1−2θ)z ≥ 0`; thresholds `0.951, 0.975, 0.990`; at `1.05×`: `r^199 = 12651`, `112`, `6.6` | true | none |
| 6.1 local schemes (sample) | `k = 0`, identity | radius `0·r = 0` for the identity | true | none |
| 6.2 CFL necessity | exact shift, `S = 0`, `r = 0` | shift: value `f(−T/μ) = f(−aT)` at `aμ = 1`; `r = 0` forces `a = 0` | true, not vacuous | none |
| 7.1 backward Euler (sample) | `v > 0` path, `v ≥ 0` limit, `α ≤ 0` | at first zero component `F_i = −v_i/τ₀ < 0` against `F_i ≥ 0`; no continuity of `F` needed | true | C03 |
| 7.2 Shu–Osher positivity (sample) | `p_ij = 0` with `α > 0` and `α ≤ 0`; SSPRK3 with `F = −αv` | `α>0`: `τq = 0`; `α≤0`: `F ≥ 0` on the cone; first stage `−0.01` at `τα = 1.01` | true | C03 |
| 7.3 convex functionals | `p_ij = 0`, `α ≤ 0`; comparison with the open roadmap's §3.1 | recession direction argument valid for finite convex `Φ`; same theorem for `α > 0`, `r = min p/q` | true | R01 |
| 8.1 viscosity solutions on a set (sample) | `−|x|` on `(−1,1)`; `x²` on `[0,1]` | `φ = −x²`: `−φ''(0) = 2 > 0`; `φ = x − x²`: `−φ''(0) + 2 = 4 > 0`; sign opposite to the survey's | true | none |
| 8.2 half-relaxed limits | approximate maxima, `L_h δ_h ≤ h`, `δ_h ≤ h` | `S(h, y_h, φ(y_h)+ξ_h, φ+ξ_h) ≤ h`, so `Flow ≤ 0`; `x₀ ∈ K` keeps the filter nontrivial | true | none |
| 8.3 Barles–Souganidis (sample) | `K = ∅`; supersolution property of `ū` | predicate depends on `u` on `K` only, and `ū = u̲` on `K`; survey preprint Theorem 3.11 supports it | true | none |

- Source locators checked against the text: 10, all in the survey of Neilan, Salgado and Zhang (preprint), for content; 0 of the 54 locators into the other ten sources.
- Library declarations opened at the pin: `TauCeti.conditionNumber` (`Analysis/Normed/Ring/StableSequence.lean` 55), `StronglyContinuousSemigroup.ofBounded` and `ofBounded_apply` (`Analysis/Semigroups/BoundedGenerator/Basic.lean` 57, 69), `LinearMap.singularValues` (`Analysis/InnerProductSpace/SingularValues.lean` 95), `Matrix.IsIrreducible` (`LinearAlgebra/Matrix/Irreducible/Defs.lean`), `Quiver.IsSStronglyConnected` (`Combinatorics/Quiver/ConnectedComponent.lean` 94), `IsStarNormal.spectralRadius_eq_nnnorm` (`Analysis/CStarAlgebra/Spectrum.lean` 132), `norm_cfc_le` (`…/ContinuousFunctionalCalculus/Isometric.lean` 103), `Matrix.isHermitian_add_transpose_self` (`LinearAlgebra/Matrix/Hermitian.lean` 219).
- Duplication by object: no pseudospectrum, logarithmic norm, Kreiss constant, tridiagonal Toeplitz matrix, local scheme or second-order viscosity predicate on a set in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 14 (LaxEquivalenceAndFiniteDifferenceSchemes §§2.1, 2.3, 2.5 and the copied `stencilSymbol`; RegularSplittingsAndMMatrices §§1.3, 2.3, 3.1, 3.2 and the copied `IsIrreduciblyDiagDominant`; MatrixFactorizationsAndSparseElimination Conventions, four bullets identical; ConditioningAndPerturbation §3.1; OneStepMethodsForODEs §5.1; BanachAlgebras §2.2; SymmetricHyperbolicSystems §4.2; HamiltonJacobiAndConservationLaws §§4.1–4.2; FiniteVolumeSchemesAndHyperbolicSystems Layer 3).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 48 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 48 closes. Elaborated types compared with the README for all 68 declarations: the two relaxed limits do not carry the inner product instance, which their definition does not need; nothing changed.
- Automatic checks: all passed at this head.
- Numerical Checks recomputed: 1.2, 1.3, 1.5, 2.1, 3.1, 4.2, 5.1, 5.3, all agreeing with the README.

Overlap check: read LaxEquivalenceAndFiniteDifferenceSchemes, FiniteVolumeSchemesAndHyperbolicSystems, NonlinearStabilityOfTimeSteppingSchemes, KrylovSubspaceMethodsAndOptimalRelaxation, MatrixFactorizationsAndSparseElimination, ConditioningAndPerturbation, HamiltonJacobiAndConservationLaws, OptimalControlAndHamiltonJacobi; the strong stability theorem for convex functionals is claimed by NonlinearStabilityOfTimeSteppingSchemes §3.1 and by §7.3 here (R01, no single owner yet); the stencil symbol is owned by LaxEquivalenceAndFiniteDifferenceSchemes and irreducible diagonal dominance by RegularSplittingsAndMMatrices, both cited; FiniteVolumeSchemesAndHyperbolicSystems hands CFL necessity and SSP time stepping to this roadmap; nothing else shared.

Source independence: 7 passages compared with 1 source (the survey of Neilan, Salgado and Zhang), none shared; largest share TE, 19 of 60 locators (HV 16); contents not compared with TE, whose text and table of contents could not be read; by its locators the roadmap draws on TE's sections 2, 14 and 18 only, for Layers 2 and 3.

Research link: Layer 3 is the Kreiss matrix theorem with Spijker's constant as Trefethen and Embree (2005) state it; Layer 8 is the Barles–Souganidis (1991) convergence theorem, which Neilan, Salgado and Zhang (2017) use for schemes for fully nonlinear equations. Rests on the README and on the survey's preprint.

## Not verifiable

- [TE], [HV], [GKO], [Is], [Ha], [LV], [SB], [QSS]: books; the publishers' pages are paywalled, no legal copy found. Every locator into them is unchecked, which covers the sampled targets 1.4, 1.5, 2.1, 2.2, 2.3, 3.1, 3.2, 4.2, 4.3, 5.2, 6.1, 7.1 and 7.2; their statements were checked by computation only.
- [GST], [BS]: the DOI pages refuse access; no legal copy found.
- [NSZ]: read as the arXiv preprint (1610.07992v1), whose numbering and pages differ from the Acta Numerica version cited; the content of each cited item is there, its published number and page are unchecked (sampled targets 8.1 and 8.3).
- The README's report of an error in [Is, Theorem 8.2] (§1.5, third Check): the book could not be read.
- lean-NASC (Prior formalization): not opened; the six credits are unchecked.

## Source issues

- none

## For the human reviewers

- **Not tested.** [TE] has the largest share of the locators (19 of 60) and [HV] the next (16); neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- **Licence.** The README's "Prior formalization" names lean-NASC (Apache-2.0, by the roadmap's author, commit 609a366) as proving six of the targets; `Suggested.lean` was not compared with that repository.
