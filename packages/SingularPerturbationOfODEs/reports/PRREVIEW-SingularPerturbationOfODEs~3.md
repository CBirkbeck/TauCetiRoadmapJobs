# Review of SingularPerturbationOfODEs (pull request #3490 at 0b1bf33)

**Verdict:** accepted

**Summary.** Accepted: this head repairs all four findings of the previous review (the `T ≥ 0` hypothesis of Layer 2, the cut-off in the route of §3.5, the time reversal for repelling manifolds, and the Lean statement of §4.2), and a full recomputation of the statements, routes and Checks found no new defect. There is one small correction, on a scope sentence that names Tau Ceti material which is not at the pinned commit, and no format note. None of the seven cited books could be read legally, so no locator was compared with its text; that, and one claim about Verhulst's book, are left to the human reviewers.

## C01 — The scope paragraph says four ODE developments "are also formalized in Tau Ceti" without saying that they are not at the pinned commit

In *Not owned here* (README lines 817–821): "Comparison theorems for scalar first-order equations, Green's functions, second-order equations `w'' = q w` and linear boundary value problems on intervals under a disjointness hypothesis are also formalized in Tau Ceti". The sentence follows one about material that is at the pin, and the supplier contracts open with "All at the pinned commit", so a reader looks for these in the pinned library and finds nothing: at the pin `TauCeti/Analysis/ODE/` has no boundary-value, comparison, Green's-function or second-order file (its files are `Caratheodory`, `DysonSeries`, `ExponentialDichotomy`, `Frobenius`, `GlobalSolution`, `Gronwall`, `Inhomogeneous`, `InitialCondition`, `Linear`, `Regularity`, `ScalarLinear`, `SmoothParameter`, `UniformTime`, `Wronskian` and three folders). `TauCeti/Analysis/ODE/BoundaryValue.lean` and `SecondOrder.lean` do exist on Tau Ceti's main branch, as the pull request's description says for the first.

Say where they are, as the description does: "On Tau Ceti's main branch, beyond the pinned commit, comparison theorems … are also formalized (`TauCeti/Analysis/ODE/BoundaryValue.lean` for the last); none of them has …". The conclusion of the sentence (that §4.2 restates none of them) is correct.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Earlier R01 (`T < 0` in §2.3) | `T = −1`, `U = ∅`, `g = −y³` | `(hT : 0 ≤ T)` now in `tikhonov`, `norm_sub_composite_le`, `exists_vasilieva_expansion`; then `ξ = x₀ 0 ∈ U`; README: "let `T ≥ 0`" | repaired | none |
| Earlier R02 (§3.5 cut-off) | `f = y`; `g = y − y³` | `f̄ = χψf` compactly supported; `∂_y ḡ` at `w = 0` is `χ B − (1−χ)γ`; `‖exp‖ ≤ C e^{−γχs} e^{−γ(1−χ)s}` | repaired | none |
| Earlier R03 (repelling) | `t ↦ −t` | system `(−f, −g)`; `ε Dk(−f) = −g` is the same equation; Jacobian `−B` | repaired | none |
| Earlier R04 (§4.2 in Lean) | `exists_bvp_solution_and_unique` | declared, elaborates; README names it; docstring lists six prose targets | repaired | none |
| Earlier C01, C02, N01 | `g = −y + ε sin x`; Markus–Yamabe | `∂ₓg = ε cos x`, `∂_ε g = sin x` bounded on `[0,1]`; sup `0.444158` at `t = 0.001174`; no pull-request number left | repaired | none |
| 1.1 `exists_uniform_exp_bound` | `K = ∅`; route constants | `s = n sᵢ + σ`, `n > s/s* − 1`: `2^{−n} M ≤ 2M e^{−(log 2/s*) s}` | sound | none |
| 1.2 `norm_exp_add_le` | `s = 0`; `F = 0`; `A = [[−1,10],[0,−1]]` | `C ≥ 1` from `s = 0` (or `F = 0`, `C ≥ 0`); `φ ≤ C + C‖D‖∫φ`; `det(A + D) = 0` at `D₂₁ = 0.1` | sound | none |
| 1.3 `norm_le_of_slowlyVarying` | Markus–Yamabe, free and forced | `ε⁻¹∫u e^{−γu/ε} = ε/γ²`; `C = 2.0134044` at `s = 1.997`; `ε = 0.00064671`; forced maxima `0.07159`, `0.06395`, `0.08935` (`t = 0.001655`) | sound | none |
| Markus–Yamabe Checks | trace, determinant, `ε = 1` | trace `−1/2`, det `1/2`: `(−1 ± i√7)/4`; `‖A'‖ = 3/2`; `e² / (2C e^{−1/4}) = 2.356` | sound | none |
| 2.1 `tikhonov` | `T = 0`; `d > T` | `Icc 0 0 = {0}`: slow error `0`; `Icc d T = ∅`; rate split `γ/(4C) + γ/(4C)` gives `e^{−γs/2}` in §1.2 | sound | none |
| 2.2 `norm_sub_composite_le` | linear example of §2.4 | `h x = 3x/4`, `Y = (3/4)(1 − e^{−4τ})`; previous round: suprema `0.3708`, `0.3701` | sound | none |
| 2.3 `exists_vasilieva_expansion` | `x' = y`, `ε y' = −y` from `(0,1)` | `x = ε(1 − e^{−t/ε})`: `a 1 = 1`, `α 1 = −e^{−τ}`; with `α 1 0 = 0`: `1 − e^{−τ} → 1` | sound | none |
| 2.4 Riccati, Chang | `A=1, B=−2, C=3, D=−4` | `D L' = L₀(A − BL₀)`: `(−1/4)(−3/4)(−1/2) = −3/32`; `B + H(D+εLB) = ε(A−BL)H`; `H₀ = −1/2` | sound | none |
| 3.1 `isInvariantGraph_slowFastField_iff` | Kuehn graph; `a = b = 0` | `ε Dk f = −2εx²/(1−2ε) = g`; critical graph defect `−2εx²` | sound | none |
| 3.2 `exists_slowManifold`, smoothness | `x' = 1`, `ε y' = −y + sin x` | `k = (sin x − ε cos x)/(1+ε²)`; others `+ c e^{−x/ε}` unbounded; field Lipschitz for `ε ∈ (0,1]` | sound | none |
| 3.3 correction, expansion | sine; Kuehn; linear | order `ε`: `Dh f = B h₁ + ∂_ε g`; `h₁ = −cos x`; `2x²`; `3x/32` | sound | none |
| 3.4 attractivity, tracking | `T < 0`; `x' = sin y`, `ε y' = −y` | `x − x̃ = −∫_t^∞ sin(y₀e^{−s/ε}) ds ≈ −ε y₀ e^{−t/ε}`: factor `ε` in the slow error | sound | none |
| 3.5 `exists_locallyInvariant_slowManifold` | `K = ∅`; modified system | root `ḡ(x, h̄x, 0) = χ g(x, hx, 0) = 0`; on `K`, `χ = ψ = 1` near the graph, fields agree | sound | none |
| 4.1 comparison, stability | barrier; `w = e^{−kx}v`; `b = επ²` | `Lψ = −aR/α + bψ ≤ −R`; `εk² − αk + B = εk² − 1 ≤ −1/2`; `|v| ≤ e^k(max + 2R)` | sound | none |
| 4.2 `exists_bvp_solution_and_unique` | Holmes; `u'' + u' + (π²+¼)u` | threshold `4/(2·9) = 2/9`; `e^{−x/2} sin πx` solves it; `1/(2·11.1196²) = 0.004044`; `φ 1 = 0` forces `φ' 0 = 0` | sound | none |
| 4.3 `abs_sub_elementaryComposite_le` | `e = u − u₀ − c e^{−x/ε}` | `L e = −ε f'`, `e 0 = 0`, `e 1 = −c e^{−1/ε}`; `e^{−1/ε} < ε` | sound | none |
| 4.4 `outerCoeff_spec`, composite, matched | differentiate the formulas | `u₀' = −(b/a)u₀ + f/a`; `u_{k+1}' = −u_k''/a − (b/a)u_{k+1}`; `u_{k+1} 1 = 0`; `a(0) ≥ α` gives rate `α/2` | sound | none |
| 4.5 Kellogg–Tsan, S-decomposition | constant `a`, `b ≠ 0` | `e^{λx} = e^{−ax/ε} e^{(b/a)x}(1 + O(ε))`; `ε^{q+1} S*⁽ˡ⁾ = O(ε^{q+1−l})` | sound | none |
| `GlobalSlowFastHyp` Check | `g = −y + ε sin x`, `h = 0` | `f = 1`; `B = −1`; all derivatives bounded for `ε ∈ [0,1]`; `ε cos x` unbounded over real `ε` | separates | none |
| Scope sentence on Tau Ceti | pinned `TauCeti/Analysis/ODE/` | 14 files, 3 folders; no `BoundaryValue`, `SecondOrder`, Green or comparison file | misplaced | C01 |

- Source locators checked against the text: 0 of the 15 sampled targets (no cited text is legally readable; see below).
- Library at the pins: Tau Ceti at `2fd255d`, directory `TauCeti/Analysis/ODE/` listed; `ScalarLinear.lean:38, 70` and `Wronskian.lean:31, 42` opened (no comparison or boundary-value theorem); all 18 `#check` lines of `Suggested.lean` elaborate; Mathlib and Tau Ceti searched for Tikhonov, Fenichel, slow manifolds: nothing.
- Cross-roadmap citations resolved: LinearSystemsAndControl §5.1, AsymptoticExpansions Layer 11 (README line 1139 on main), LyapunovStabilityOfODEs, PeriodicAveragingForODEs on main; TurningPointsAndUniformAiryExpansions and StiffStabilityDAEsAndGeometricIntegration exist as open roadmaps; none missing.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: 26 `sorry` warnings, exit 0, nothing else. `#check @name` on all 33 declarations: the 26 theorems keep `FiniteDimensional` where `E` or `F` occurs; the definitions need none; nothing changed.
- One-tactic probe on a scratch copy (`rfl`, `simp`, `infer_instance`, `simp_all`) on all 26 theorems: none closes. The five Lean Checks of the previous head are gone from the file and remain as README Checks.
- No change outside the folder, no `set_option`, no sorried data. Pull-request text against the head: 26 Lean-named headlines, 26 `sorry`, six prose targets, four Tau Ceti imports; no sentence contradicted.
- Overlap check: read LyapunovStabilityOfODEs, PeriodicAveragingForODEs, ExponentialIntegrators (main), PlanarOrientationDynamics, EvolutionaryGameTheory (open), and searched every open head and main for Tikhonov, Fenichel, slow manifolds, singularly perturbed, boundary layers, Kellogg–Tsan, Chang; nothing shared.

Source independence: 0 passages compared with 0 sources (none of the seven cited books is legally readable here); largest share O'Malley 1991, roughly a quarter of about 70 locators; contents not compared (table of contents unread); the four layers draw on five different books and Layer order is forced by the Dependencies lines (Layer 1 before 2 and 3; Layer 4 independent).

Research link: Layer 3 is the attracting case of Fenichel's theorem used in geometric singular perturbation theory (Kuehn 2015); §4.5 gives the Kellogg–Tsan bounds and S-decomposition behind layer-adapted meshes (Roos–Stynes–Tobiska 2008). Rests on the README's source list and Downstream consumers; the books were not read.

## Not verifiable

- Verhulst 2005 (Theorems 8.1, 8.2, Examples 8.6, 8.7; the normalization on p. 104): Springer, paywalled; locators for 1.1, 2.1, 2.2, 2.3, 3.5 unchecked.
- O'Malley 1991 (§§2B, 2D, 2E, 3A): Springer, paywalled; locators for 2.1, 2.2, 2.3, 2.4, 4.4 unchecked.
- Shchepakina–Sobolev–Mortell 2014 (§§2.1, 2.2, 9.2, 9.3): Springer, paywalled; locators for 1.1, 1.3, 3.1–3.5 unchecked.
- Kuehn 2015 (Theorem 3.1.4, Definition 3.1.3, Example 3.1.6): Springer, paywalled; locator for 3.5 unchecked.
- Roos–Stynes–Tobiska 2008 (Lemmas 1.1, 1.8, 1.9, the remark after Lemma 1.1, Theorem 1.4, (1.7), Remark 1.6): Springer, paywalled; locators for 4.1, 4.2, 4.4, 4.5 unchecked.
- Holmes 2013 and Lagerstrom 1988: Springer, paywalled; locators for the matching principle of 4.4 unchecked.
- Numerical Checks not recomputed in any round: the 30-digit quadrature for `a = 1 + x`, `b = x`, and the Kellogg–Tsan ratio `286.8` at `ε = 10⁻⁶`.
- The Tau Ceti files on its main branch named in C01 were confirmed to exist, not read.

Automatic checks set aside as false positives: the section comment "Route tools from Tau Ceti and Mathlib" at the end of `Suggested.lean` was reported as having no declaration under it; it holds 18 `#check` lines that pin library declarations, which is the permitted use.

## Source issues

- none

## For the human reviewers

- **Not tested.** All seven sources are Springer books; each DOI resolves only to a paywalled page. No locator, wording or table of contents was compared with a text; O'Malley 1991 has the largest share of citations.
- **Licence.** The README's "Prior formalization" section names the author's own repository lean-CKMA (Apache 2.0, commit f2c08ab) as provenance and says none of the material is formalized there; the repository was not opened.
- **Source claim.** §2.3 (README lines 266–269 and 276–279) says the normalization printed in Verhulst 2005, p. 104, gives slow layer terms that do not decay; this statement about the book could not be checked against it.
