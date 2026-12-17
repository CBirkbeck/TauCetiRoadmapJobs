# Review of ComplexComparisonPartII (pull request #6706 at 45d8174)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1622 changed lines since `2eed295`. I read every added section (§C-1.5, §C0.1a, §§C5.4a–C5.4j, Layer C7) and every edited line, recomputed the normalisations and degenerate cases of the nine new Lean declarations against the pinned libraries, resolved every supplier citation of the changed sections, and checked the locators of the added text that the available sources allow. I found no false or unsupported statement and no Lean statement that differs from its README statement, so the folder is accepted: no finding, no small correction, one format note. Both small corrections of the previous review are repaired. The one earlier finding (two owners, with SingularHermitianMetricsAndL2Methods, for C5.4a–C5.4j and Layer C7) is deferred and still stands; when the two halves of that ownership change land is for the human reviewers.

## N01 — §C7.12 is also added by #3027, with a different `*Needs:*` line

#3027 at its head adds the same §C7.12, where the `*Needs:*` line reads "…germs), §C-1.5 (the curve selection lemma…" (a comma); this head has a semicolon there (line 5613). The second of the two to merge takes the other's text. The description already fixes this order (this part first; #3027 then merges `main` and no longer carries the file), so nothing needs to change here.

## Previous findings

- R01 — not repaired: deferred (D01).
- C01 — repaired. The overview (lines 50–52) now reads "Most of the others need objects missing from the libraries it is written against, such as analytic spaces, coherent analytic sheaves, Kähler manifolds and forms of every bidegree with distribution coefficients".
- C02 — repaired. The description now says: "It also changes the *Needs:* line of the existing §C3.2d.3 … it cites Mathlib's valuative criterion `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion` … in place of SchemeAndStackFoundations §1.20".

## Deferred findings

- D01 — stands

## Verified sound

| target | test | computed | result |
| --- | --- | --- | --- |
| `dbarDistribution` (C7.1) | `z̄`, `z` on `ℂ`; sign of Mathlib's `lineDerivCLM` | `½(1 + i·(−i)) = 1`, `½(1 + i·i) = 0`; `lineDerivCLM v T f = −T(∂_v f)`, the distributional derivative | it is `∂/∂z̄` |
| `hormanderL2` (C7.1 (a)) | weight `φ + 2log(1+\|z\|²)`; `n = 0`; `φ ≡ −∞` | Levi form `≥ 2(1+\|z\|²)^{−2}`, constant ½ ≤ 1; `n = 0`: no equations, `u = 0`; `φ ≡ −∞` forces `g = 0` a.e., `u = 0` | holds |
| `hormanderL2_strict` (C7.1 (b)) | `Ω = ℂ`, `φ = \|z\|²`, `c = 1`, `g = dz̄` | `u = z̄` is orthogonal to every `zᵏ`; `∫\|z\|²e^{−\|z\|²} = π∫₀^∞ se^{−s}ds = π = ∫e^{−\|z\|²}` | equality; `1/c` sharp |
| `hormanderL2_leviNorm` (C7.2) | diagonal of `TauCeti.leviForm` for `\|z\|²`; `ξ = 0`; `θ(ξ,ξ) = 0` | `(D²φ(ξ,ξ) + D²φ(iξ,iξ))/4 = (2+2)\|ξ\|²/4 = \|ξ\|²`; `0/0 = 0`, `a/0 = ∞` in `[0, ∞]`; both sides `π` | matches README; no factor 4 |
| `skodaDivision` (C7.6) | Demailly VIII.9.10 with `m = q`, `m + ε = αq` | `ε = (α−1)q`, `1 + m/ε = α/(α−1)`, `m + 1 + ε = αq + 1` | matches |
| `skodaDivision` | `p = 1`; `p = 0`; `n = 0` | `q = 0`: `h = f/g`, `∫\|h\|²e^{−φ} = I ≤ αI/(α−1)`; `p = 0`: `hg_ne` forces `Ω = ∅`; point: `h = fḡ/\|g\|²`, `\|h\|² = \|f\|²/\|g\|²` | holds |
| `ohsawaTakegoshi` (C7.7) | disc of radius `r`; `m = 0`; empty slice | `h ≡ log r`, `πe^{2h(0)} = πr²`; `m = 0`: right side `(π/c_D(0)²)\|f(0)\|²e^{−φ(0)}`; empty slice: `F = 0` | matches README |
| `ohsawaTakegoshi` | Tau Ceti's Perron family (continuous subsolutions) for `log\|ζ\|` | `max(log\|ζ\|, −M)` lies in it, so `h ≥ log\|ζ\|`; `log\|ζ\| − h` negative, subharmonic, log pole, so `≤ G_D`; hence `= G_D` | constant is Błocki's |
| C7.7 Check | unit polydisc, `φ = 0`, `f = 1` | `∫_Δ\|F(z′,·)\|² ≥ π\|F(z′,0)\|²`, so `∫\|F\|² ≥ π·vol(Δ^{n−1})` | equality at `F = 1` |
| `strongOpenness` (C7.12) | direction `⇐`; `φ ≡ −∞` near `x` | `φ ≤ M` near `x` gives `e^{−φ} ≤ e^{εM}e^{−(1+ε)φ}`; `φ ≡ −∞`: both sides iff `F = 0` a.e. | holds |
| `IsPlurisubharmonicOn` (C5.4a) | `ξ = 0`; mean as infimum over continuous majorants | `ξ = 0`: `u(a) ≤` every majorant's value; usc `u` is a decreasing limit of continuous `g`, means converge monotonically | Demailly I.5.1 |
| C5.4c | `E` only pluripolar, not complete | `v` usc with `v = −∞` on `E` gives `u + εv → −∞` at `E`; `(sup_ε)^*` equals `u` off the null set `{v = −∞}` | closed pluripolar suffices (I.5.24) |
| C5.4e (c) | `n = 1`, `u = log\|z\|²` | `(i/π)∂∂̄u = 2δ₀`, normalising volume `1`: `ν = 2 = liminf u/log\|z\|` | consistent |
| C5.4e (g)–(i) | against *Analytic Methods* Lemma 5.6, `u = 2φ` | `ν(φ) < 1 ⇔ ν(u) < 2`; `ν(φ) ≥ n+s ⇔ ν(u) ≥ 2(n+s)`; `∫_Γ r^{2(k−s)−1}dr = ∞` for `k ≤ s` | matches |
| C5.4e (k), Check | `c·log\|z\|²`, `c·log\|z₁\|²` | `ν = 2c`; integrable iff `tc < n`, resp. `tc < 1`: exponents `2n/ν`, `2/ν` | both bounds attained |
| C5.4g (a), (b) | monotonicity | `φ₁ ≤ φ₂ + C ⇒ e^{−φ₂} ≤ e^{C}e^{−φ₁}`; `e^{−c′φ} ≥ e^{−(c′−c)M}e^{−cφ}` | inclusions as stated |
| C5.4h (a) | monomial integrability | `∫\|z\|^{2a}` finite iff `a > −1`: `ord(f∘π) + k − cm > −1 ⇔ ord ≥ ⌊cm⌋ − k` | `π_*O(K − ⌊cF⌋)` |
| C5.4f (d), big `L` | curvature of `(h_A ⊗ \|s_E\|^{−2})^{1/m}` | weights `(1/m)(log\|f_E\|² + φ_A)`; `iΘ = (1/m)(iΘ_A + 2π[E]) ≥ (1/m)iΘ_A` | `≥ εω` |
| §C-1.5 Check | `f = z₂²`, `g = z₂² − z₁³` | on `z₂ = az₁`: `\|f/g\| = \|a\|²/\|a² − z₁\| ≤ 2` for `\|z₁\| ≤ \|a\|²/2`; on `(t², t³)`: `g = 0`, `f = t⁶` | as stated |
| C7.4 (ii) | `i∂∂̄(−log ℓ)`, `ℓ = −log\|g\|²` | `= i∂∂̄log\|g\|²/ℓ + i∂ℓ∧∂̄ℓ/ℓ² ≥ −Aω/ℓ + …`, `ℓ > 2` | bound as stated |
| C7.9 | evaluation bound; vanishing order | `vol B(z,r) = πⁿr^{2n}/n!`; `∫_{\|z\|<ρ}\|z\|^{2j−2(n+k)}dλ = ∞` for `j ≤ k` | constants as stated |
| C7.13 | against *Analytic Methods* Th. 14.2 (weight `e^{−2mφ}`) | doubling: `(1/m)log(C₂/rⁿ)` becomes `(1/m)log(C₂²/r^{2n})`, `ν − n/m` becomes `ν − 2n/m`; `C₂ = n!/πⁿ` from the mean value | matches |
| C5.4j (a), (b) | hypotheses of Błocki–Kołodziej Theorems 1, 2 | Th. 1: positive continuous `ω`, compact `M`, no Kähler condition; Th. 2: `γ` continuous, zero Lelong numbers, `γ + ε_jω` | as stated |

- Change: 1622 lines (1583 added, 39 removed) in `README.md` and `Suggested.lean`; 33 headings added (31 sections, the Layer C7 heading, its Dependencies), none removed; no layer of `2eed295` missing or retitled. Since the previous review only the overview sentence of C01 changed.
- Lean: 9 declarations added (3 definitions with real bodies, 6 theorems), none removed. The file elaborates at the pins with only `declaration uses sorry`, on its 10 theorems. The file has no `variable` line, so no binder can be lost; each new signature was compared with its README statement. Padding was decided by reading: none of the six new theorems is closed by one tactic or restates a definition.
- Source locators checked against the text: demailly-agbook I.5.24 (p. 45), II.3.22 (p. 90), II.4.27 (p. 98), III.2.3, VIII.6.5, VIII.6.9, VIII.9.5, VIII.9.10 (p. 392), VIII.10.7 (p. 396); demailly-analytic-methods Lemma 5.6 (pp. 35–36), Prop. 5.7, Th. 5.11, Cor. 5.12, Th. 13.6, Cor. 13.9, Th. 14.2 (pp. 136–137), Cor. 14.3, Th. 14.12, Th. 15.2; guan-zhou-strong-openness Theorem 1.1, Theorem 2.8, Lemma 2.11; blocki-kolodziej-regularization Theorems 1–2 (pp. 2089–2090). All are where cited; the statements of I.5.24, II.3.22, VIII.6.5, VIII.6.9, VIII.9.10, VIII.10.7, Lemma 5.6, Cor. 13.9, Th. 14.2, Lemma 2.11 and Błocki–Kołodziej Theorems 1–2 were read in full against the README and support it, the others were located by number and title.
- Library declarations opened at the pins: Mathlib `Distribution.lineDerivCLM` (Mathlib/Analysis/Distribution/Distribution.lean), `IsCoveringMap.liftPath`, `IsCoveringMap.liftHomotopy` (Mathlib/Topology/Homotopy/Lifting.lean), `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion` (Mathlib/AlgebraicGeometry/ValuativeCriterion.lean), `Real.circleAverage`, `EReal.exp`; Tau Ceti `TauCeti.leviForm`, `TauCeti.re_leviForm_apply` (TauCeti/Analysis/Complex/LeviForm/Basic.lean), `TauCeti.manifoldLeviForm`, `TauCeti.IsManifoldStrictlyPlurisubharmonicAt` (TauCeti/Geometry/Manifold/Complex/LeviForm.lean), `TauCeti.perronSolution`, `TauCeti.mem_perronFamily`, `TauCeti.harmonicOnNhd_perronSolution` (TauCeti/Analysis/PDE/Perron/Basic.lean).
- Supplier citations of the changed sections: all resolved on `main` or in this pull request (table below). ComplexHessianEquations is on `main` and precedes this roadmap in the merge order.
- Dependency check: `depcheck: 39 roadmaps, 151 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Record: the README at `2eed295` has 8 layers; this head keeps all 8 with their titles and adds Layer C7. No item is removed.
- Open pull requests changing this folder: #3027 (conflicts in this README; order stated in the description, N01), #5417 and #6636 (merge cleanly). No id this README cites is dropped by an open pull request, and this change drops no id.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| C3.2d.3 | EnhancedDerivedSheaves E1.9 | yes | yes | `perfect_proper_pushforward`; citation unchanged by this pull request |
| C3.2d.3 | SchemeAndStackFoundations §§1.8, 1.9 | yes | yes | fibre products and étale-local properties (§1.8); `IsSeparatedSpace`, `LocallySeparatedSpace`, `QuasiCompactSpace` (§1.9) |
| §C-1.5, C0.1a, C5.4c, C5.4f, C5.4h, C7.4, C7.9, C7.12, C7.14 | ComplexKahlerGeometry K3 (§§3.4, 3.5) | yes | yes | Noetherian local rings, irreducible components, local parametrisation, singular locus, coherence (§3.4); Riemann extension (§3.5) |
| C5.4 | ComplexKahlerGeometry K5a (§§5.1, 5.5), K6.1 (§6.4), K4 (§4.2), K4.P (§4.5), K3 (§3.2) | yes | yes | `BundleTest`, `BundleDistribution`, densities and `L¹` integration (K5a); chart-local Lelong finite-mass estimates (§6.4); Chern connection (§4.2); `Pic_hol` and the exponential sequence (§4.5); Weierstrass preparation (§3.2). Citations unchanged by this pull request |
| C5.4 | DifferentialGeometry Layers 0–2, 5, 8 | yes (`main`) | yes | forms, exterior derivative, orientation (0–2); integration and Stokes (5); `deRhamEquiv` (8); unchanged citations |
| C5.4 | GeometricCurrents G1 | yes (`main`) | yes | `TestForm k M` as K5a's real bundle tests, the dual equivalence with `BundleDistribution`, boundary and mass; unchanged citation |
| C5.4 | CharacteristicClasses C1.5, C3, C4.1–C4.2 | yes (`main`) | yes | line classes (§1.5); the first Chern class (C3, §3.0); Chern–Weil forms and their integral comparison (§§4.1–4.2); unchanged citations |
| C5.4 | SmoothBundlesConnections B6.2 | yes (`main`) | yes | exponential first Chern class of circle bundles, Hopf value; unchanged citation |
| C5.4 | SchemeAndStackFoundations §§5.1–5.3, 5.6 | yes (`main`) | yes | Chow groups and degrees (§§5.1–5.2), first Chern class (§5.3), intersection products on smooth varieties (§5.6); unchanged citation |
| C5.4 | AlgebraicModuliForArithmeticGeometry §1.1 | yes | yes | projective quotients and all integer twists `O(d)`; unchanged citation |
| C5.4a | ComplexKahlerGeometry §3.1 (K3.0) | yes | yes | several-variable calculus and the realified atlas |
| C5.4a, C5.4b, C5.4c, C5.4f, C5.4j, C7.9, C7.13 | PDE §3.2a | yes (added here) | yes | usc subharmonic functions in `[−∞, ∞)`: `L¹_loc`, null `−∞` set, monotone ball and sphere means, maximum principle |
| C5.4b, C5.4e | PDE §3.4a | yes (added here) | yes | (a) Riesz representation on balls; (b) Hartogs' lemma |
| C7.7 | PDE §3.4 | yes | yes | planar Green kernels of discs, Perron's method |
| C5.4b | ComplexHessianEquations §5.4 | yes (`main`) | yes | `L¹` bound for `C²` functions with `ω̂ + i∂∂̄ψ ≥ 0`, `ω̂` continuous, no Kähler condition |
| C5.4e | ComplexHessianEquations §7.1 | yes (`main`) | yes | local estimate with `α(n, A)` and `C(n)` for `C²` plurisubharmonic `u ≤ 0` on `B(0, 2)` |
| C5.4f | ComplexKahlerGeometry §7.2 (K7.2) | yes | yes | tautological bundles and the Fubini–Study form |
| C5.4f | AlgebraicModuliForArithmeticGeometry §§1.5–1.6 | yes | yes | Hilbert polynomials (§1.5); `bigLineBundle` (§1.6) |
| C5.4h | AlgebraicModuliForArithmeticGeometry §9.10 | yes | yes | `algebraicMultiplierIdeal a c = π_*O_Y(K_{Y/X} − ⌊cF⌋)` on a principalisation |
| C5.4h | ResolutionOfSingularitiesCharacteristicZero §§5.1–5.2 | yes | yes | principalisation with SNC support; embedded resolution |
| C7.1, C7.2, C7.3, C7.4, C7.8 | RealAnalyticGeometry R3.1 | yes | yes | weighted theorem on complete Kähler manifolds, graph-norm density |
| C7.3 | ComplexKahlerGeometry K5b.0 (§5.9), K6.0 (§6.1) | yes | yes | formal adjoint on compact supports; Kähler identities and the Nakano bound |
| C7.5, C7.6, C7.8 | ComplexKahlerGeometry §3.5a | yes (added here) | yes | `∂̄u = v` with `u ∈ L²_loc` extends across nowhere dense analytic sets; `L²_loc` Riemann extension |
| C7.6 | ComplexKahlerGeometry §4.2a | yes (added here) | yes | sub-bundles, quotients, second fundamental form and their curvature |
| C7.8 | ComplexKahlerGeometry K4 | yes | yes | Hermitian holomorphic bundles and Chern curvature |
| C7.17 | ComplexKahlerGeometry K2 | yes | yes | Dolbeault calculus, fine resolutions, the Dolbeault theorem |

Downstream use (this is a review of a change; the lines cover the new headline statements): `hormanderL2` (C7.1 (a)), 5 clauses: Ω pseudoconvex → `IsPseudoconvex` (this file); φ plurisubharmonic → `IsPlurisubharmonicOn` (this file); `∂̄g = 0`, `∂̄u = g` → `dbarDistribution` on Mathlib `Distribution.ofFun`; weight `e^{−φ}` → Mathlib `EReal.exp`; `dλ` → Mathlib `volume` on `EuclideanSpace ℂ (Fin n)`.

Downstream use: `skodaDivision` (C7.6), 4 clauses: Ω pseudoconvex → `IsPseudoconvex`; φ plurisubharmonic, `≢ −∞` → `IsPlurisubharmonicOn` and a filter condition; `g`, `f`, `h` holomorphic → Mathlib `DifferentiableOn ℂ`; powers in `[0, ∞]` → Mathlib real powers on `ℝ≥0∞`.

Downstream use: `ohsawaTakegoshi` (C7.7), 4 clauses: `D` bounded domain containing 0 → Mathlib `IsOpen`, `IsConnected`, `Bornology.IsBounded`; Ω pseudoconvex domain → `IsPseudoconvex`, `IsConnected`; φ plurisubharmonic → `IsPlurisubharmonicOn`; `c_D(0)` → Tau Ceti `TauCeti.perronSolution` (PDE §3.4).

Downstream use: Nadel vanishing (C7.17), 3 clauses: `J(h)` coherent → C7.9; cohomology of `K_X ⊗ L ⊗ J(h)` → C0's coherent modules with ComplexKahlerGeometry K2; weakly pseudoconvex Kähler manifold → C7.4 and ComplexKahlerGeometry K6.0. Not statable at the pins, as the module docstring says.

Overlap check: read SingularHermitianMetricsAndL2Methods (as this pull request has it), ComplexKahlerGeometry, RealAnalyticGeometry and EtaleCohomologyFoundations. Shared with SingularHermitianMetricsAndL2Methods: the objects of C5.4a–C5.4j and C7.1–C7.18, which its Scope and ownership also lists as its Layers 0–4 and 6–8; this is the deferred finding D01 and is not raised again. ComplexKahlerGeometry and RealAnalyticGeometry: cited, nothing restated. EtaleCohomologyFoundations: nothing shared with the changed passages.

Source independence: changed passages only. 9 passages compared with 4 sources (demailly-agbook, demailly-analytic-methods, guan-zhou-strong-openness, blocki-kolodziej-regularization): the statements of §C-1.5, C0.1a, C5.4c, C5.4e (g)–(i), C5.4j, C7.6, C7.8 (b), C7.13 and the route of §C-1.5; none reproduces the source's wording beyond the hypotheses and formulas the mathematics forces, and the thresholds are restated in this roadmap's own normalisation. The largest share of the locators in the added text is Demailly's two books together. The diff adds one layer, C7: its order (Hörmander, twisted estimate, Skoda, Ohsawa–Takegoshi, multiplier ideals, approximation, vanishing) is not that of *Analytic Methods* (which places Nadel vanishing in §5, extension in §13, approximation in §14) and follows the `*Needs:*` lines. Result: independent.

Research link: Layer C7 states the `L²` theory behind multiplier ideals: Hörmander 1965, Skoda 1972, Ohsawa–Takegoshi 1987 with Błocki's 2013 optimal constant, Nadel 1990, Siu 1974, Demailly 1992 and Guan–Zhou's strong openness theorem. SingularHermitianMetricsAndL2Methods builds on this roadmap. This rests on the README's references and on the cited texts read.

## Not verifiable

- Skoda 1972 (Bull.), Proposition 7.1, p. 389, and Skoda 1972 (Ann.), Théorème 1 and Lemme 1: not among the texts held for this roadmap.
- Błocki 2013, Theorems 1–2 and §2 (pp. 150–157), and Guan–Zhou 2015 (Ann. 181): not among the texts held.
- Hörmander, *An Introduction to Complex Analysis in Several Variables*, chapter IV, and Hörmander 1965: not among the texts held.
- Demailly 1982 (Théorèmes 0.1, 0.2, 1.3, 1.5, 4.1, 5.1, 9.1, Lemme 6.9), Demailly 1992, Demailly 1994 (Theorem 1.1), Demailly 2015 (Lemma 3.6, Propositions 3.11–3.12): not among the texts held.
- Fornæss–Narasimhan 1980 (Theorem 5.3.1, p. 64; Theorem 5.5, p. 65), Guedj–Zeriahi (Propositions 1.3, 1.6, 1.7), Dinew–Kołodziej (Proposition 2.1), Demailly–Kollár 2001 (§1, property (8)): not among the texts held.
- Lazarsfeld I §2.2 and II chapter 9, Demailly–Ein–Lazarsfeld 2000, Nadel 1990, Manivel 1993, Ohsawa–Takegoshi 1987, Siu 1974, Lelong 1957, Richberg 1968, Grauert–Remmert 1956, Hironaka 1964, Hiep 2014: not among the texts held; most are attributions without a locator.

Automatic checks set aside as false positives: the 37 Lean names that the search for backticked names found in no library and no roadmap all stand in passages this change does not touch (Layers C0, C3, C6 and the supplier contracts), where they name targets of other roadmaps.

## Source issues

- none

## For the human reviewers

- The deferred finding stands: C5.4a–C5.4j and Layer C7 are also listed as owned in SingularHermitianMetricsAndL2Methods' Scope and ownership on `main`. Whether this part may merge before the part of #3027 that makes that roadmap defer is a decision about the split.
- Locators in about twenty cited works not held for this roadmap were not checked against their texts (listed under Not verifiable).
