# Review of ComplexComparisonPartII (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1622 changed lines since `d2ef351`. Accepted: the statements the change adds (§C-1.5, C0.1a, C5.4a–C5.4j, Layer C7 and the nine new declarations of `Suggested.lean`) were recomputed on degenerate and normalising instances, their supplier sections were opened at this head, and 58 source locators were read in the cached texts; no statement was found false or unsupported, and the previous review's correction on C3.2d.3 is repaired. There is no finding; two small corrections and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The supplier contract places `TauCeti.leviForm` in a module that the pinned Tau Ceti does not have

A reader who follows the entry "Levi forms, used by C5.4a and C7.2" under *From Tau Ceti (pinned)* (README line 6578) to "`TauCeti.leviForm` in `TauCeti.Analysis.Complex.LeviForm`" finds no such module: at the pin, `TauCeti/Analysis/Complex/LeviForm/` is a directory, and `leviForm` is declared in `TauCeti/Analysis/Complex/LeviForm/Basic.lean`. `Suggested.lean` already imports `TauCeti.Analysis.Complex.LeviForm.Basic` (line 5); the README line was not changed with it.

Write `TauCeti.Analysis.Complex.LeviForm.Basic` in that entry. The second module it names, `TauCeti.Geometry.Manifold.Complex.LeviForm`, exists and holds `manifoldLeviForm` and `IsManifoldStrictlyPlurisubharmonicAt`.

## C02 — The description's list of corrected `*Needs:*` lines omits C3.2d.3 of this roadmap

The paragraph "Corrections to `*Needs:*` lines" of the description names eight sections in other roadmaps and says of three roadmaps that they "are changed in these lines only". This head also changes the `*Needs:*` line of C3.2d.3 here (README line 1787): SchemeAndStackFoundations §1.20 (properness from DVR lifts, which assumes a locally Noetherian target) is replaced by Mathlib's `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion`. A reader of the description does not learn that a supplier citation of an existing section of this roadmap was dropped.

Add to that paragraph, for instance: "ComplexComparisonPartII C3.2d.3 (the valuative criterion is Mathlib's `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion`, which needs no Noetherian base, in place of SchemeAndStackFoundations §1.20)".

## N01 — "Given the continuity of evaluation, both are Hilbert-space theory" (C7.9, line 5538)

Carried from the previous review. Separability does not come from the continuity of evaluation: it is inherited from the ambient `L²(B, e^{−φ}dλ)`, as the *Needs:* line indicates by naming `MeasureTheory.Lp`. The sentence could read "separability is inherited from `L²`; the kernel identity is Parseval for the evaluation functional".

## Previous findings

- C01 (C3.2d.3 cites a DVR criterion that needs a locally Noetherian target) — repaired: "Mathlib `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion` (valuation-ring criterion for quasi-compact morphisms of schemes, applied to the base change of the diagonal along each test scheme … no Noetherian base is needed)" (line 1787). The Mathlib statement is `UniversallyClosed = ValuativeCriterion.Existence ⊓ QuasiCompact`, over arbitrary valuation rings; the diagonal of an algebraic space is representable by schemes, and a universally closed quasi-compact immersion is a closed immersion.
- N01 (C7.9, "both are Hilbert-space theory") — not repaired: the sentence stands at line 5538; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| C7.1 (b) `hormanderL2_strict`, constant `1/c`, norm `|dz̄_j| = 1` | `Ω = ℂ`, `φ = |z|²`, `c = 1`, `g = dz̄` | least-norm solution `z̄` (orthogonal to all `z^k`): `∫|z|²e^{−|z|²} = π`; right side `∫e^{−|z|²} = π` | equality; constant cannot be lowered |
| C7.1 (a) `hormanderL2` from (b) | weight `φ + 2log(1+|z|²)`; `n = 0`; `φ ≡ −∞` on a component | Levi form gain `2(1+|z|²)^{−2}`, so bound `½∫|g|²e^{−φ}` ≤ stated; `n = 0`: empty sum, `u = 0`; `φ ≡ −∞`: `g = 0` a.e., `u = 0` | holds |
| C7.2 `hormanderL2_leviNorm`, normalisation of `TauCeti.leviForm` | `φ = |z|²` on `ℂ`, `v = dz̄` | pin: diagonal `(D²φ(ξ,ξ)+D²φ(iξ,iξ))/4 = |ξ|²`; `|v|²_θ = 1`; both sides `π`. A Levi form twice as large would give `π/2 < π`: false | holds with the pinned normalisation |
| C7.2, division in `[0, ∞]` | `θ(ξ,ξ) = 0` with `Σv_kξ̄_k = 0`, and with `≠ 0` | `0/0 = 0`, `a/0 = ∞` in `ℝ≥0∞`, as the README's convention | agrees |
| C7.6 `skodaDivision` | `p = 1`; `p = 0`; `n = 0`; common zeros of `g` | `p = 1`: `q = 0`, `h = f/g`, left `= I ≤ α/(α−1)·I`; `p = 0`: `hg_ne` forces `Ω = ∅`; `0^(negative) = ∞` in `ℝ≥0∞` on a null set | holds; no junk from `p − 1` in `ℕ` |
| C7.6 against the source | demailly-agbook line 19138 (VIII.9.10, p. 392) | `m = q`, `m + ε = αq`: `1 + m/ε = 1 + q/((α−1)q) = α/(α−1)`; exponents `−2(m+1+ε) = −2(αq+1)` | as stated |
| C7.7 `ohsawaTakegoshi`, constant `π·e^{2h(0)}` | disc of radius `r`; disc minus a point `p ≠ 0`; unit polydisc, `φ = 0`, `f = 1`; `m = 0` | `h ≡ log r`, constant `πr²`; Perron family still gives `log r` off `p`; `∫|F|² ≥ πⁿ`, equality at `F = 1`; `m = 0`: `π e^{2h(0)}|f|²e^{−φ(0)}` | holds; constant sharp |
| C7.12 `strongOpenness`, both directions | `φ = c·log|z|²`, `F = 1` on `ℂⁿ`; `φ ≡ −∞` near `x` | integrable iff `c < n`, and then `(1+ε)c < n` for small `ε`; `←`: `φ` bounded above near `x`, so `e^{−φ} ≤ Ce^{−(1+ε)φ}`; `−∞`: both sides say `F = 0` | iff holds |
| `IsPlurisubharmonicOn`, `IsPseudoconvex` | `ξ = 0`; `u ≡ ⊥`; `Ω = ∅`; `u = log|z|` on `ℂ` | constant disc: majorant mean `≥ u(a)`; `⊥` passes; empty set pseudoconvex with `K = ∅`; `log|z|` at `a = 0`: `−∞ ≤` any mean | definitions admit the intended objects |
| `dbarDistribution` | `z̄` and `z` on `ℂ` | `½(1 + i·(−i)) = 1`, `½(1 + i·i) = 0`; with `−i`: `0` and `1`; without `½`: `2`, `0` | Check of C7.1 true and discriminating |
| C5.4e (k) and its Check | `u = c·log|z|²` and `c·log|z₁|²` on `ℂⁿ` | `ν = 2c` for both; integrable iff `tc < n`, resp. `tc < 1`; exponents `n/c = 2n/ν`, `1/c = 2/ν` | both bounds attained |
| C5.4e (g)–(i), C5.4g (d) against the source | demailly-analytic-methods lines 1666–1676 (Lemma 5.6, pp. 35–36), weight `e^{−2φ}` | source thresholds `1`, `n + s`, `E_n ⊂ V ⊂ E_1`; doubled for `e^{−u}`: `2`, `2(n+s)`, `{ν ≥ 2n} ⊆ V ⊆ {ν ≥ 2}` | as stated |
| C5.4e (c), normalisation of `T = (i/π)∂∂̄u` | `u = log|z|²`, `n = 1` | `T = 2δ₀`, denominator `r⁰π⁰/0! = 1`, limit `2 = ν(log|z|², 0) = 2·ord` | consistent |
| C5.4f (b) and the Check of C7.15 | `O(1)` on `ℙ¹`, Fubini–Study `h`, `s` with a simple zero at `x` | `i∂∂̄log‖s‖² = 2π[x] − iΘ_h`, so `α + i∂∂̄φ = 2π[x]`; `ν(φ, x) = 2`; `ν(φ_m, x) ≥ 2 − 2/m > 0`, so `φ_m(x) = −∞` | Check true |
| C7.13 (b), C7.14 | upper bound of (a) at `r = |z − x|`; `φ_m = (1/m)log Σ|σ_k|²` | `φ_m ≤ (ν − 2n/m)log r + C`; `ν(φ_m, x) = (2/m)·min ord σ_k ≥ a` iff derivatives of order `< ma/2` vanish; intersection over `m` gives `ν ≥ c` both ways | holds |
| C7.9, evaluation bound and zero space | `φ ≤ M_K` on the `r`-neighbourhood; `φ ≡ −∞` | `|f(z)|² ≤ (πⁿr^{2n}/n!)^{−1}e^{M_K}∫|f|²e^{−φ}`; `H = {0}`: empty sum `0 = sup` over `{0}` | holds |
| §C-1.5, second Check | `f = z₂²`, `g = z₂² − z₁³`; lines `z₂ = az₁`; curve `(t², t³)` | `|f/g| = |a|²/|a² − z₁| ≤ 2` for `|z₁| ≤ |a|²/2`; on the curve `g = t⁶ − t⁶ = 0`, `f = t⁶` | Check true: lines do not suffice |
| C5.4i, regularised maximum, `k = 1` | convolution of `t + h` with `θ(h/η)/η`, mean zero | `∫(t + h)θ(h/η)/η dh = t` | `M_η(t) = t` |
| C3.2d.3, changed *Needs:* line | Mathlib at the pin, `AlgebraicGeometry/ValuativeCriterion.lean` | `UniversallyClosed = ValuativeCriterion.Existence ⊓ QuasiCompact`, no Noetherian hypothesis | cited for what it states |
| `CurrentCalculus` and `closedCurrentExtension` (sampled; lines changed by a cross-reference) | demailly-agbook lines 498, 593, 818, 1095, 6463, 6611, 6761, 6781, 6885, 6928 | §2.A p. 13, §2.B p. 15, §2.D.3 p. 19, (3.20) p. 25, III (1.1) p. 130, (1.14) p. 133, (1.21)–(1.22) pp. 135–136, (2.2)–(2.3) pp. 138–139 | locators agree (III (1.1) is on p. 130, inside the cited range) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §C-1.5 | ComplexKahlerGeometry §3.4, §3.5 | yes | yes | components, finite projections, dimension; Riemann extension |
| C0.1a | ComplexKahlerGeometry K3 | yes | yes | analytic subsets |
| C3.2d.3 | EnhancedDerivedSheaves E1.9 | yes | yes | `perfect_proper_pushforward` |
| C3.2d.3 | SchemeAndStackFoundations §§1.8, 1.9 | yes | yes | immersions, quasi-compactness, separatedness of spaces |
| C5.4 | ComplexKahlerGeometry K5a (§§5.1, 5.5), K6.1 (§6.4), K4 (§4.2), K3 (§3.2), §4.5 (K4.P) | yes | yes | bundle tests, distributions, density bundle, `L¹` integration; Lelong local finite-mass estimates; Chern connection; Weierstrass preparation; `Pic_hol` and the exponential comparison |
| C5.4 | DifferentialGeometry Layers 0–2, 5 and 8 | yes | yes | forms, exterior derivative, orientation; integration and Stokes; the de Rham theorem with `deRhamEquiv` |
| C5.4 | GeometricCurrents conventions, G1 | yes | yes | `TestForm k M` as K5a's real bundle tests, with the supplier's LF topology |
| C5.4 | CharacteristicClasses C1.5, C3, C4.1–C4.2 | yes | yes | line classes and the comparison with SmoothBundlesConnections B6 on smooth bases; rank-one singular/de Rham comparison |
| C5.4 | SmoothBundlesConnections B6.2 | yes | yes | first Chern class of circle bundles through the exponential sequence |
| C5.4 | SchemeAndStackFoundations §§5.1–5.3, 5.6 | yes | yes | cycles, degrees of zero-cycles, first Chern class, intersection products on smooth varieties |
| C5.4 | AlgebraicModuliForArithmeticGeometry §1.1 | yes | yes | `P_S(E)` with `O(1)`, any base |
| C5.4a | PDE §3.2a | yes | yes | values in `[−∞, ∞)`; `L¹_loc`, null `−∞` set, monotone means, maximum principle |
| C5.4a | ComplexKahlerGeometry §3.1 (K3.0) | yes | yes | charts and several-variable calculus |
| C5.4b | PDE §3.4a (b), §3.2a | yes | yes | Hartogs' lemma with the `limsup` clause |
| C5.4b (statement) | ComplexHessianEquations §5.4 | yes | yes | `C²` case, any continuous form, Hermitian `ω` |
| C5.4c | PDE §3.2a; ComplexKahlerGeometry K3 | yes | yes | |
| C5.4e | PDE §3.4a (a) | yes | yes | Riesz representation on balls of `ℝⁿ`, used for `n = 2` |
| C5.4e | ComplexHessianEquations §7.1 | yes | yes | `α(n, A)`, `C(n)` for `C²` functions, as (j) extends |
| C5.4f | PDE §3.2a; ComplexKahlerGeometry K3, §7.2 | yes | yes | ball means; Fubini–Study form |
| C5.4f | AlgebraicModuliForArithmeticGeometry §§1.5–1.6 | yes | yes | Hilbert polynomials; `bigLineBundle` is defined in §1.6 |
| C5.4h | AlgebraicModuliForArithmeticGeometry §9.10 | yes | yes | `J(a^c) = π_*O_Y(K_{Y/X} − ⌊cF⌋)`, independence of `π` |
| C5.4h | ResolutionOfSingularitiesCharacteristicZero §§5.1–5.2 | yes | yes | principalization with SNC exceptional boundary |
| C5.4h | ComplexKahlerGeometry K3 | yes | yes | |
| C5.4j | PDE §3.2a | yes | yes | |
| C7.1, C7.2 | RealAnalyticGeometry R3.1 | yes | yes | weighted estimate on complete Kähler manifolds |
| C7.3 | ComplexKahlerGeometry K6.0, K5b.0 | yes | yes | Bochner–Kodaira–Nakano identity; formal adjoint |
| C7.3 | RealAnalyticGeometry R3.1 | yes | yes | graph-norm density |
| C7.4 | RealAnalyticGeometry R3.1; ComplexKahlerGeometry K3 | yes | yes | |
| C7.5 | ComplexKahlerGeometry §3.5a | yes | yes | `u ∈ L²_loc`, `v ∈ L¹_loc`, nowhere dense analytic `Z` |
| C7.6 | ComplexKahlerGeometry §4.2a, K6.0, §3.5a | yes | yes | second fundamental form; `L²_loc` holomorphic extension |
| C7.7 | PDE §3.4 | yes | yes | Perron's method, Green kernels |
| C7.8 | RealAnalyticGeometry R3.1; ComplexKahlerGeometry K4, §3.5a | yes | yes | |
| C7.9 | PDE §3.2a; ComplexKahlerGeometry K3 | yes | yes | |
| C7.12, C7.14 | ComplexKahlerGeometry K3 | yes | yes | |
| C7.13 | PDE §3.2a | yes | yes | |
| C7.17 | ComplexKahlerGeometry K2 | yes | yes | §2.5, Dolbeault theorem and fine resolutions |

Downstream use: Nadel vanishing (C7.17), the statement SingularHermitianMetricsAndL2Methods and AlgebraicModuliForArithmeticGeometryPartII cite, 6 clauses: weakly pseudoconvex Kähler manifold → C7.4; singular metric with quasi-plurisubharmonic weights → C5.4f, C5.4b; `iΘ_h(L) ≥ εω` as currents → C5.4 and C5.4f; `J(h)` → C5.4g; its coherence → C7.9; cohomology of a coherent analytic sheaf → C0.1 and C1. Not statable at the pins (no coherent analytic sheaves), as the module docstring says.

- Source locators checked against the text: 58 (demailly-agbook 27, demailly-analytic-methods 26, guan-zhou-strong-openness 3, blocki-kolodziej-regularization 2); all agree with the README.
- Library declarations opened at the pin: `TauCeti.leviForm` (`TauCeti/Analysis/Complex/LeviForm/Basic.lean`), `LinearMap.BilinForm.leviForm`, `TauCeti.manifoldLeviForm`, `TauCeti.IsManifoldStrictlyPlurisubharmonicAt`, `TauCeti.perronSolution`, `TauCeti.harmonicOnNhd_perronSolution`; Mathlib `UniversallyClosed.eq_valuativeCriterion`, `Distribution.lineDerivCLM`, `Distribution.ofFun`, `EReal.exp`, `Real.circleAverage`, `groupCohomologyIso`. The pinned libraries have no plurisubharmonic function beyond the `C²` strict notion and no pseudoconvex domain: the three definitions duplicate nothing.
- Cross-roadmap citations resolved: 36 rows above, all on `main` or in this pull request's own folders at this head; none missing, none cited for what it does not state.
- Record: the head keeps all eight layers of the merge base with their titles and adds Layer C7; the 39 deleted lines are each replaced by an extended line; no item is removed.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else. One-tactic probe on a copy of the file (`simp`, `rfl`, `infer_instance`, `exact?` in place of each `sorry`): none of the ten theorems closes. The nine new declarations carry their binders in their own signatures; each elaborated type was compared with its README statement.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Pull request text: the live description names the additions (plurisubharmonic functions, `L²` estimates, regularisation), §C-1.5, C7.9, the six new theorems with their three definitions, and the suppliers PDE §§3.2a and 3.4a, ComplexKahlerGeometry §§3.5a and 4.2a and ComplexHessianEquations; one omission (C02). No file outside the roadmap folders is changed; the head merges with `main` without conflict in this folder.
- C5.8 and C6.7, which the previous review did not see, are `main`'s text brought in by the merge, not part of this change.

Overlap check: read SingularHermitianMetricsAndL2Methods (this head), ComplexKahlerGeometry and RealAnalyticGeometry (this head and `main`). Plurisubharmonic functions, Lelong numbers, multiplier ideals and the `L²` theorems of C7 are owned here; SingularHermitianMetricsAndL2Methods cites §§C5.4a–C5.4j and C7 in its `*Corollary of:*` lines and restates none; the weighted estimate for smooth weights stays RealAnalyticGeometry R3.1's and the sub-bundle curvature ComplexKahlerGeometry §4.2a's. No open pull request drops an id cited here; the eight other open pull requests that touch this pull request's folders do not change this one.

Source independence: changed passages only; 8 passages compared with 4 sources (two read in full, six at their statements), none shared beyond what the statements force; largest share Demailly's two books (demailly-agbook and demailly-analytic-methods); contents compared with demailly-analytic-methods for the new Layer C7: its sections follow §§13, 5, 15, 14, 5 of that text with other sources between them, not its order: independent.

Research link: Layer C7 states the `L²` theory that current work on multiplier ideals and positivity uses: Hörmander 1965, Skoda 1972, Ohsawa–Takegoshi 1987 with Błocki's constant (2013), Nadel 1990, Demailly 1992, Siu 1974, Guan–Zhou 2015. Rests on the README's references and on *Analytic Methods*.

## Not verifiable

- Błocki 2013 (C7.7), Fornæss–Narasimhan 1980 (C5.4d, C5.4j (c)), Hörmander's *Introduction* (C5.4e (j), C7.1 (a)), Lazarsfeld I–II (C5.4f, C5.4h), Guan–Zhou 2015 (Ann. 181): paywalled.
- Not opened in this review, cited by locator only: Demailly 1982 (C7.2, C7.4, C7.5, C7.15a, C7.16), Demailly 1992 and 1994, Demailly 2015 (C7.3), Skoda 1972 (both papers), Guedj–Zeriahi, Dinew–Kołodziej, Demailly–Kollár.

## Source issues

- none

## For the human reviewers

- none
