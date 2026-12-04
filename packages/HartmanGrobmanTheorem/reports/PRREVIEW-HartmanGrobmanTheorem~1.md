# Review of HartmanGrobmanTheorem (pull request #3555 at 0e18df3)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the three layers was recomputed (degenerate cases, the routes line by line, every Check) and each of the eight sampled targets was read against Teschl's text and errata at its locator; all agree, and `Suggested.lean` elaborates with `sorry` as the only warning. There are no small corrections and two format notes, neither blocking. Two points are left for the human reviewers: the roadmap rests on one textbook, and its two subspace definitions share their names with a public formalisation I could not open.

## N01 — The matrix form of hyperbolicity in the Conventions needs one more library lemma than it names

In the Conventions (Hyperbolicity, lines 53–56) the roots of `LinearMap.charpoly A` are identified with `spectrum ℂ (M.map (algebraMap ℝ ℂ))` by `LinearMap.charpoly_toMatrix` and `Matrix.mem_spectrum_iff_isRoot_charpoly`. The second lemma is about the characteristic polynomial of the complex matrix, so the passage from the real matrix also uses `Matrix.charpoly_map`. Naming it there would make the sentence complete.

## N02 — The *Needs:* line of 3.2 omits two declarations its route uses

The route of 3.2 (lines 424–427) proves `φ(0) = 0` with `TauCeti.forall_flowOfLipschitz_eq_self_iff` and the invertibility of `A` from `LinearMap.det_eq_sign_charpoly_coeff` (by reference to the second Check of 3.1), and bounds the cut-off field with `TauCeti.norm_radialRetraction`. The *Needs:* line (lines 448–451) lists none of the three, and `LinearMap.det_eq_sign_charpoly_coeff` is also absent from the Mathlib supplier contracts. Adding them would let an implementer see the full input list in one place.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `IsHyperbolic`, `IsHyperbolicMap` (Conventions, 1.1, 1.2) | `E = 0`; `A = 0` on `ℝ`; rotation generator; `[[−1,1],[0,1]]` | `E = 0`: charpoly `1`, hyperbolic (proved in a scratch file). `A = 0`: charpoly `X`, root `0`, not hyperbolic (proved). Rotation: roots `±i`. Saddle: `(λ+1)(λ−1)`. | holds | none |
| 1.1 `exists_exponential_dichotomy` | `E = 0`; saddle `[[−1,1],[0,1]]`; rotation | `E = 0`: `⊥ = ⊤`, `IsCompl` holds. Saddle: `exp(tA) = [[e^(−t), sinh t],[0,e^t]]`, `(A − I)(1,2) = 0`. Rotation: both subspaces `0`. Rate `2C e^(−(log 2/T)t)` from `2^(−k) ≤ 2·2^(−t/T)`. | holds | none |
| 1.2 `exists_discrete_dichotomy` | `E = 0`; `diag(2,1/2)`; `diag(2,1)`; `exp A` for the saddle | `diag(2,1/2)`: `K = 1`, `λ = 1/2` on both pieces. `diag(2,1)`: root `1`. `exp A`: roots `e^(−1)`, `e`; `A`: roots `±1`, on the circle. `λ = 2^(−1/N)` from `n = kN + j`. | holds | none |
| 1.3 `exists_homeomorph_isSemiconjugacy_flow` | `E = F = 0`; `A = −1`, `B = 1` on `ℝ`; `ℝ` against `ℝ²`; route in the contracting case | `N_A` is `(K/α)`-Lipschitz; `n(t) ≥ ‖x‖·abs t/K` for `t ≤ 0`; `N_B(z) ≥ ∫₀¹ e^(−s‖B‖)‖z‖ ≥ e^(−‖B‖)‖z‖`; `τ_B(h x) = τ_A(x)`, `h′(h x) = x`. Stable sets `ℝ` against `{0}`. | holds | none |
| 2.1 `exists_conjugacy_of_lipschitz` | `E = 0`; `λ = 0` (forces `E = 0`); `K < 1` (forces the piece to be `0`); `A = 2`, `g = 0`; `g = −(3/2)·clamp` | Adapted norm: `‖x‖ ≤ ‖x‖ₛ ≤ K‖x‖`, shift gives factor `μ`. Inverse of `L` bounded by `1/(1−μ)` on both pieces (`μ/(1−μ)` on the second). Fixed points of `2x − (3/2)clamp x`: `−3/2, 0, 3/2`. | holds | none |
| 2.2 `hartman_grobman_map` | `f = x − x³`; cut-off constants | `g̃` is `2·(ε/2) = ε`-Lipschitz, bounded by `εδ/2`; equals `g` on the closed `δ`-ball. `x − x³ ≠ x` for `x ≠ 0`. | holds | none |
| 3.1 `existsUnique_isSemiconjugacy_flowOfLipschitz` | `g = 0`; `E = 0`; route | `G = Φ₁ − exp A` bounded by `M₁C_g`, Lipschitz constant `M₁ε e^(‖A‖+ε) ≤ ε₀`; displacement of `φ_s` bounded by `e^((‖A‖+ε)·abs s)·C + abs s·M_s·C_g`. `g = 0`: identity. | holds | none |
| 3.2 `hartman_grobman` | `T = 0`; Teschl's field (9.36); `f = −x³` | With `ψ = (x₁ + x₂², x₂)`: both sides of the first component equal `−e^(−t)x₁ + cosh t·x₂ + 2e^(2t)x₂²`. `−x³`: `γ = (1/10)(1+t/50)^(−1/2)` from `x₀/√(1+2x₀²t)`, not constant. `T = 0`: `γ 0 = γ 0`. | holds | none |
| 3.3 `exists_local_conjugacy` | `T = 0`; `f₁ = −x`, `f₂ = x` | `ψ⁻¹(ρ/2)` bounded by `e^(−n)·r → 0`, so equals `ψ⁻¹(0)`, against injectivity. `T = 0`: derivative within `{0}` holds for every curve. | holds | none |
| Errata claims (2.1, 3.1, 3.2 Check) | the three entries cited | Errata, printed p. 266: commutation with `f` replaces `A⁻¹`; p. 268: displacement decomposition replaced; p. 268: (9.38) is `(x₁ + x₂², x₂)`; p. 265: bounded continuous maps. | agree | none |

- Source locators checked against the text: 15 of 15 in the layers (Theorems 3.4, 9.2, 9.9, 9.10, 10.4, Corollaries 3.6, 9.8, Lemma 9.7, Problems 3.48, 9.14, Lemma 6.9, the openings of §9.3 and the definition on p. 284, equations (9.36)–(9.38)), with printed pages 71, 254, 262–268, 284, 286–287 read from the running heads; 4 errata entries.
- Library declarations opened at the pins: 47 checked by `#check` in a scratch file importing the built module; the four radial-retraction names read in `TauCeti/Analysis/Normed/Module/Ball/Retraction.lean`; `IsIntegralCurveOn`, `Flow.IsSemiconjugacy`, `Flow.stableSet` printed and equal to what the supplier contracts say.
- Cross-roadmap citations resolved on main: LinearSystemsAndControl 5.1 (`IsHurwitz`, `isHurwitz_iff_tendsto_exp`), IterativeMethodsForLinearSystems 1.2 (`tendsto_pow_atTop_nhds_zero_iff_spectralRadius_map_lt_one`), LyapunovStabilityOfODEs 5.2, 5.3 and its list of topics not treated, HyperbolicDynamicsAndThermodynamicFormalism 7.1, PeriodicPointsOfHyperbolicToralAutomorphisms.
- Elaboration: `Suggested.lean` elaborates with eight `sorry` warnings and nothing else. Signature pass: the 12 elaborated types compared with the README statements, no lost binder, same generality.
- One-tactic probe: none of the 8 theorems closes by `rfl`, `simp`, `infer_instance` or `simp_all`; no padding.
- Dependency check output: `depcheck: 2 roadmaps, 0 edges, 0 problem(s)`. No change outside the folder. The automatic checks all passed.
- Duplication by object: no hyperbolic splitting, dichotomy or conjugacy theorem for a general operator in the pinned Mathlib or Tau Ceti (Tau Ceti has the symmetric case in `TauCeti/Analysis/ODE/Linear.lean` and `ExponentialDichotomy.lean`, as the README says); none in a roadmap on main or in an open pull request.
- Downstream use: the Hartman–Grobman theorem (3.2), 7 clauses: finite-dimensional real normed `E` → Mathlib; `f 0 = 0` → hypothesis; strict differentiability → Mathlib `HasStrictFDerivAt`; hyperbolic `A` → 1.1 `IsHyperbolic`; homeomorphism fixing `0` → Mathlib `Homeomorph`; linear orbit → Tau Ceti `ContinuousLinearMap.flow`; solutions on an interval → Mathlib `IsIntegralCurveOn`. Downstream use: local classification (3.3), 3 further clauses: `dim E = dim F` → `Module.finrank`; equal stable dimensions → 1.1 `stableSubspace`; conjugacy of solutions → 3.2 and 1.3.

Overlap check: read LyapunovStabilityOfODEs, PoincareBendixson, ConesOfRankKAndMonotoneFlows, HyperbolicDynamicsAndThermodynamicFormalism, LienardSystemsAndTheVanDerPolOscillator, SingularPerturbationOfODEs; nothing shared (HyperbolicDynamicsAndThermodynamicFormalism 7.1 states hyperbolicity of a fixed point of a diffeomorphism of a manifold as a hyperbolic set, a different object from the linear dichotomy of 1.2; LyapunovStabilityOfODEs owns the indirect method and lists this theorem as not treated).

Source independence: 13 passages compared with 2 sources (the 8 sampled statements, the Summary, the routes of 1.3, 2.1 and 3.1, the docstring of `hartman_grobman`), none shared (longest common run of words outside the title, the URL and formulas: 6); largest share Teschl's book, 15 of 15 locators; contents compared with Teschl §§3.2, 9.1, 9.3, 10.2, 10.4: independent (1.3 is the last theorem of §9.3 and stands in Layer 1; 2.2 is §10.4 and stands before the flow theorem of §9.3).

Research link: the headline is the Hartman–Grobman linearization theorem, attributed in the README to Hartman (1960) and Grobman (1959) and stated as in Teschl 2012, Theorems 9.9, 9.10 and 10.4; the README names smooth linearization (Sternberg), centre manifolds and structural stability as the adjoining theory it leaves out. Rests on the README and Teschl's text.

## Not verifiable

- The papers of Hartman (1960) and Grobman (1959): the README gives no locator for them and says they were not opened; no statement depends on them.
- The contents of the external repositories credited in the prior-formalization paragraph (atlas-lean, LeanPool, PDEAtlas, lean-CKMA): not opened; the three LeanPool declaration names in code font are not in the pinned libraries, as the README itself says.
- The page numbers of the printed AMS edition: the README cites the author's preliminary version, which is what was read.

## Source issues

- **Misprint** in Teschl, *Ordinary Differential Equations and Dynamical Systems* (author's preliminary version) at proof of Theorem 9.10, p. 267: the source says the expanding case follows by passing to the inverse matrices; it should be the negatives `−A`, `−B`, whose flows are the time reversals; affects the proof.
- **Error** in the same text at proof of Lemma 9.7, p. 264: the source derives that `φ ∘ ϑ` is the identity from a commutation with `A⁻¹` that the earlier identities do not give; it should be the commutation with `f` and a fixed-point argument; affects the proof; corrected in print at the author's errata, entry for printed p. 266.
- **Error** in the same text at proof of Theorem 9.9, pp. 265–266: the source splits the displacement of `Φ_t ∘ φ ∘ e^(−tA)` in a way valid only for linear `Φ_t`; it should use `Φ_t = e^(tA) + G_t` with `G_t` bounded; affects the proof; corrected in print at the author's errata, entry for printed p. 268.
- **Misprint** in the same text at equation (9.38), p. 266: the source gives the map `(x₁ − x₂², x₂)`, the inverse of the conjugacy in the direction of Theorem 9.9; it should be `(x₁ + x₂², x₂)`; affects nothing; corrected in print at the author's errata, entry for printed p. 268.
- **Gap** in the same text at proof of Lemma 9.7, p. 263: the source works in the space of all continuous maps with the supremum norm, which is not a normed space; it should be the bounded continuous maps; affects the proof; corrected in print at the author's errata, entry for printed p. 265.

## For the human reviewers

- Scope: every source locator is to one textbook (Teschl, GSM 140, author's preliminary version, with his errata); the original papers of Hartman and Grobman are named in `TauCetiRoadmap/HartmanGrobmanTheorem/README.md` (References) as not opened.
- Licence: the README credits LeanPool/lean-pool (Apache-2.0), whose `ContinuousLinearMap.isCompl_stableSubspace_unstableSubspace` shares the names `stableSubspace` and `unstableSubspace` with two definitions of `Suggested.lean`; the repository was not opened, so the statements were not compared.
