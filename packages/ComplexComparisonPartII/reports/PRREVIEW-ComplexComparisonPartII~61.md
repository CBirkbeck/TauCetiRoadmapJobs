# Review of ComplexComparisonPartII (pull request #6706 at bc395f8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1622 changed lines since `2eed295`. I read every added section (§C-1.5, §C0.1a, §§C5.4a–C5.4j and Layer C7) and every edited line, elaborated the nine new Lean declarations at the pins and compared them with the README, checked the source locators of the new sections, and checked every new supplier citation; I found no mathematical error and no Lean statement that differs from its README statement. One finding blocks: §§C5.4a–C5.4j and Layer C7 take over, as this roadmap's own, sections that SingularHermitianMetricsAndL2Methods owns on `main`, and this part of the split does not make that roadmap defer, so `main` would have two owners for them. There are two small corrections and no format notes; the human reviewers decide whether the split may land the two halves of this ownership change separately.

## R01 (P2) — §§C5.4a–C5.4j and Layer C7 state, as this roadmap's own, the sections that SingularHermitianMetricsAndL2Methods owns on `main`, and neither roadmap cites the other

If this merges as it stands, `main` has two owners, with near-identical statements and no cross-reference, for these results: Hörmander's theorem, Skoda's division theorem, the Ohsawa–Takegoshi theorem, Nadel's theorems, strong openness, Demailly's approximations and Siu's theorem. The work would then be scheduled and done twice. The other roadmap's `Suggested.lean` would also still say that none of these headlines can be stated, although this folder's `Suggested.lean` states five of them against the same pins.

The `## Scope and ownership` of TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SingularHermitianMetricsAndL2Methods/README.md opens "This roadmap owns, by layer:" (line 2460) and lists its Layers 0–4 and 6–8. This README's `## Scope and ownership` (lines 5993–6002) now claims the same list, beginning "In Layer C7: the extensions of C1.4's weighted theorem to plurisubharmonic weights on pseudoconvex domains". The sections correspond as follows:

- C5.4a–C5.4d ↔ its §§0.1–0.6
- C5.4e ↔ §§1.1–1.3
- C5.4f ↔ §§2.1–2.4 and 2.6
- C5.4g, C5.4h ↔ §§6.1, 6.3
- C5.4i, C5.4j ↔ §§7.6, 7.5
- C7.1–C7.6 ↔ §§3.1, 3.8, 3.2, 3.3, 3.5, 3.10
- C7.7, C7.8 ↔ §§4.1, 4.2
- C7.9–C7.12 ↔ §§6.2, 6.4–6.6
- C7.13–C7.15a ↔ §§7.1–7.4
- C7.16–C7.18 ↔ §§8.1–8.3

The statements agree almost word for word. Compare C7.1 (line 5170) with its §3.1 (line 703), and C7.7 (line 5428) with its §4.1 (line 1246). Its `Suggested.lean` says at line 8: "None of them is statable at the pins, so nothing is stated here." This README never names that roadmap. This pull request's supplier additions outside the folder are in the same position: PDE §3.4a duplicates its §0.3a, and ComplexKahlerGeometry §§3.5a and 4.2a duplicate its §§3.4 and 3.2a.

That roadmap already builds on this one (it cites C-1.1, C1.4 and C5.4). This roadmap therefore comes first, and it is the right owner of the general forms. #3027 at its head makes exactly that change: its sections there read "Corollary of: ComplexComparisonPartII §C5.4a", and so on. This part, however, changes only one line of that roadmap.

The smallest change is to make SingularHermitianMetricsAndL2Methods defer, in this pull request, which already edits its README:

- give each section listed above a line citing its general form here, keeping the section's id and statement;
- say in its `## Scope and ownership` that ComplexComparisonPartII owns these general forms;
- correct the first paragraph of its `Suggested.lean`. The carriers that paragraph calls missing (plurisubharmonic weights with values in `[−∞, ∞)`, pseudoconvex domains, the Green function) are now defined in this folder's `Suggested.lean`.

The text at #3027's head would serve. Then add that roadmap to this README's `## Downstream consumers`. Alternatively, move §§C5.4a–C5.4j and Layer C7 into the part of the split that revises SingularHermitianMetricsAndL2Methods.

## C01 — The overview says that every result left out of the Lean file needs objects missing from the libraries, which is no longer true for C5.4e

The overview (lines 49–51) says that the results other than the nine stated "need objects missing from the libraries it is written against". After this change, that is not true of C5.4e (g)–(k): Skoda's integrability theorem and the bounds on the complex singularity exponent. They are statements on open subsets of `ℂⁿ`. They need only `IsPlurisubharmonicOn`, Lebesgue measure and a `liminf` in `EReal` for the Lelong number, all of which exist at the pins or in this folder's `Suggested.lean`. A reader planning the Lean work is told otherwise. Would "Most of the others need …" do, or would you rather state these too?

## C02 — The description does not mention that the `*Needs:*` line of §C3.2d.3 changes supplier

The `*Needs:*` line of §C3.2d.3 (line 1787) no longer cites SchemeAndStackFoundations §1.20 (properness from DVR lifts). It now cites Mathlib's `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion`, applied to the base change of the diagonal along each test scheme, which is a quasi-compact immersion. The new citation exists at the pin (Mathlib/AlgebraicGeometry/ValuativeCriterion.lean, line 232) and covers the use. The change also drops an edge to another roadmap. The description lists the repairs carried over from #3027, but not this one. Add a sentence for it.

## Verified sound

| target | test | computed | result |
| --- | --- | --- | --- |
| `dbarDistribution` (C7.1) | Wirtinger values on `z̄`, `z` in `ℂ` | `½(∂ₓ + i∂ᵧ)` gives 1 on `z̄`, 0 on `z`; sign variants give 0/1 or 2/0 | it is `∂/∂z̄` |
| `hormanderL2` (C7.1 (a)) | auxiliary weight `2log(1+\|z\|²)` of the route | `i∂∂̄` of it ≥ `2(1+\|z\|²)^{−2}·i∂∂̄\|z\|²`, giving constant ½ ≤ 1 | bound holds |
| `hormanderL2` | `n = 0` | `u = 0`; both sides 0 | holds |
| `hormanderL2_strict` (C7.1 (b)) | `Ω = ℂ`, `φ = \|z\|²`, `c = 1`, `g = dz̄` | minimal `u = z̄` (orthogonal to `zᵏ`); `∫\|z\|²e^{−\|z\|²} = π = ∫e^{−\|z\|²}` | equality; normalisation pinned |
| `hormanderL2_leviNorm` (C7.2) | same data | `\|dz̄\|²_θ = 1`; both sides `π` | equality |
| `skodaDivision` (C7.6) | translation from Demailly VIII.9.10, `m = min(n, r−1)` | `α = 1+ε/m`: `αm+1 = m+1+ε`, `αm = m+ε`, `α/(α−1) = 1+m/ε` | matches |
| `skodaDivision` | `p = 1`; `p = 0`; `n = 0` | exponents −1, 0, `h = f/g` by `L²` removability; `p = 0` vacuous; point: `h = f·ḡ/\|g\|²` | holds |
| `ohsawaTakegoshi` (C7.7) | disc of radius `r` | Perron solution of `log\|ζ\|` is `log r`; `π·e^{2log r} = πr²` | matches README |
| `ohsawaTakegoshi` | `Ω = Δᵐ × Δ`, `F = 1` | `∫_Ω 1 = π·vol(Δᵐ) = π·∫_H 1` | equality; `π` optimal |
| `ohsawaTakegoshi` | Perron family of continuous subsolutions against Błocki's Green function | `log\|ζ\| − h` is negative, subharmonic, log pole, so ≤ Błocki's `G_D`; constant ≥ `π/c_D(0)²` | follows from Błocki |
| `strongOpenness` (C7.12) | `φ ≡ −∞` near `x` | both integrability conditions hold iff `F ≡ 0` near `x` | holds |
| `IsPlurisubharmonicOn` (C5.4a) | continuous majorants against the mean in `[−∞, ∞)` | usc `u` is a decreasing limit of continuous `g`; monotone convergence: inf of `circleAverage g` is the mean of `u` | Demailly I.5.1 |
| C5.4e (k) | `c·log\|z\|²`, `c·log\|z₁\|²` in `ℂⁿ` | `ν = 2c`; exponents `n/c = 2n/ν` and `1/c = 2/ν` | both bounds attained |
| C5.4e (g)–(i) | weight against *Analytic Methods* Lemma 5.6 | `u = 2φ`: `ν(φ) < 1 ⇔ ν(u) < 2`; `ν(φ) ≥ n+s ⇔ ν(u) ≥ 2(n+s)` | matches |
| C5.4h | `n = 1`, `J(c·log\|z\|²)` | `\|z\|^{2k−2c}` integrable iff `k > c−1`, so `𝔪^{⌊c⌋}` | matches |
| §C-1.5 | `f = z₂²`, `g = z₂² − z₁³`, cusp `(t², t³)` | `g∘γ = 0`, `f∘γ = t⁶`: the curve of (b); no `C` works near 0 | consistent |
| C7.13 | normalisation against *Analytic Methods* Th. 14.2 | weight `e^{−mφ}` here, `e^{−2mφ}` there: `ν − n/m` becomes `ν − 2n/m` | matches |
| C7.15 | `ℙ¹`, `α + i∂∂̄φ = 2π[x]` | `ν(φ, x) = 2`, `φ_m(x) = −∞` | consistent |
| C7.10 | hypersurface step through C7.7 | polydisc `P′ × Δ_r`: constant `πr²` | finite, as used |
| C5.4j (a) | hypotheses of Błocki–Kołodziej Theorem 1 | compact manifold, positive continuous `ω`, no Kähler condition | as stated |
| C7.3 (b) | non-complete `ω` with `q ≥ 2` | eigenvalues (−1, 3) of `θ` for `ω`; for `ω + εω̂` the pair sum can turn negative | restriction to `q = 1` is needed |

- Change: 1622 lines (1583 added, 39 removed) in `README.md` and `Suggested.lean`. Headings: 0 removed, 33 added (31 sections, the Layer C7 heading and its Dependencies). No layer of `2eed295` is missing or retitled.
- Lean: 9 declarations added (3 definitions, 6 theorems), none removed or restated. The file elaborates at the pins with only `declaration uses sorry` warnings, on its 10 theorems. The elaborated types of the 9 new declarations were compared with the README.
- Source locators: 35 distinct Demailly locators in the added text, in demailly-agbook and demailly-analytic-methods. Also guan-zhou-strong-openness Theorem 1.1, Theorem 2.8 and Lemma 2.11 (pp. 1–2, 8, 9); blocki-kolodziej-regularization Theorems 1–2 (pp. 2089–2090); Demailly–Kollár §1, property (8); Demailly 2015, Lemma 3.6, (3.10) and Propositions 3.11–3.12. All are where cited.
- Supplier citations: 22 distinct sections in 6 roadmaps, all found on `main` or in this pull request, all stating what is used.
- Library declarations opened at the pins:
  - Mathlib: `IsCoveringMap.liftPath` and `liftHomotopy` (Mathlib/Topology/Homotopy/Lifting.lean, lines 261, 316); `UniversallyClosed.eq_valuativeCriterion` (Mathlib/AlgebraicGeometry/ValuativeCriterion.lean, line 232); `Distribution.lineDerivCLM` and `ofFun` (Mathlib/Analysis/Distribution/Distribution.lean, lines 234, 302); `Real.circleAverage` (Mathlib/MeasureTheory/Integral/CircleAverage.lean, line 55); `EReal.exp` (Mathlib/Analysis/SpecialFunctions/Log/ERealExp.lean, line 42).
  - Tau Ceti: `TauCeti.leviForm` (TauCeti/Analysis/Complex/LeviForm/Basic.lean, line 129); `manifoldLeviForm` and `IsManifoldStrictlyPlurisubharmonicAt` (TauCeti/Geometry/Manifold/Complex/LeviForm.lean, lines 123, 456); `perronSolution` and `harmonicOnNhd_perronSolution` (TauCeti/Analysis/PDE/Perron/Basic.lean, lines 170, 477).
- Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Open pull requests changing this folder: #3027 (conflicts; its description fixes the order, this part first), #5417 and #6636 (both merge cleanly). No id this README cites is dropped by any of them.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| C3.2d.3 | EnhancedDerivedSheaves E1.9 | yes | yes | *perfect_proper_pushforward*: perfect, base-change-compatible `Rf_*` for finitely presented maps of spaces, no Noetherian base |
| C3.2d.3 | SchemeAndStackFoundations §§1.8, 1.9 | yes | yes | fibre products of spaces and representable properties (§1.8); `QuasiCompactSpace`, `LocallySeparatedSpace`, `IsSeparatedSpace` (§1.9) |
| C5.4 | ComplexKahlerGeometry K3 (§3.2), K4 (§§4.2, 4.5), K5a (§§5.1, 5.5, 5.11), K6.1 (§6.4) | yes | yes | Weierstrass preparation; Chern connection, K4.P; bundle tests, distributions, `L¹` comparison, operator action; Lelong finite mass, `V_reg` integral as de Rham functional |
| C5.4 | DifferentialGeometry Layers 0–2, 5, 8 | yes | yes | forms, `d`, orientations, integration and Stokes, the de Rham theorem (`deRhamEquiv`) |
| C5.4 | GeometricCurrents G1 | yes | yes | test forms from K5a's bundle tests, currents as `BundleDistribution`, boundary by dual `d`, mass |
| C5.4 | ComplexManifolds Milestone 1 | yes | yes | realification of complex manifolds and atlas transport |
| C5.4 | CharacteristicClasses C1.5, C3, C4.1–C4.2 | yes | yes | line classes, first Chern class as Euler class, Chern–Weil forms and their integral comparison |
| C5.4 | SmoothBundlesConnections B6.2 | yes | yes | first Chern class of circle and line bundles, sign fixed by B6.1's pairing |
| C5.4 | SchemeAndStackFoundations §§5.1–5.3, 5.6 | yes | yes | Chow groups, proper pushforward, first Chern class, intersection products on smooth varieties |
| C5.4 | AlgebraicModuliForArithmeticGeometry §1.1 | yes | yes | projective bundles `P_S(E)` with every twist `O(n)` |
| C5.4a, C5.4b, C5.4c, C5.4f, C5.4j, C7.9, C7.13 | PDE §3.2a | yes (added here) | yes | usc subharmonic functions in `[−∞, ∞)`, `L¹_loc`, sphere and ball means, maximum principle |
| C5.4b, C5.4e | PDE §3.4a | yes (added here) | yes | Riesz representation on balls; Hartogs' lemma |
| C7.7 | PDE §3.4 | yes | yes | Perron's method, `TauCeti.perronSolution`; Green kernel `(2π)^{−1}log(1/\|x\|)` matches "−2π times" |
| C5.4b | ComplexHessianEquations §5.4 | yes | yes | `L¹` bound for `C²` quasi-plurisubharmonic functions |
| C5.4e | ComplexHessianEquations §7.1 | yes | yes | local estimate with `α(n, A)`, `C(n)` |
| C5.4a | ComplexKahlerGeometry §3.1 (K3.0) | yes | yes | several-variable calculus, realified atlas |
| §C-1.5, C0.1a, C5.4c, C5.4f, C5.4h, C7.4, C7.9, C7.12, C7.14 | ComplexKahlerGeometry K3 (§§3.4, 3.5) | yes | yes | local parametrisation, irreducible components, singular locus, Riemann extension, coherence |
| C7.5, C7.8 | ComplexKahlerGeometry §3.5a | yes (added here) | yes | `L²_loc` `∂̄`-equations across nowhere dense analytic sets |
| C7.6 | ComplexKahlerGeometry §4.2a | yes (added here) | yes | curvature of sub-bundles and quotients |
| C7.3 | ComplexKahlerGeometry K5b.0, K6.0 | yes | yes | Bochner–Kodaira–Nakano identity |
| C7.8 | ComplexKahlerGeometry K4 | yes | yes | holomorphic bundles and Chern curvature |
| C7.15 | ComplexKahlerGeometry §7.2 (K7.2) | yes | yes | Fubini–Study form |
| C7.17 | ComplexKahlerGeometry K2 | yes | yes | Dolbeault resolution by fine sheaves |
| C5.4f | AlgebraicModuliForArithmeticGeometry §§1.5–1.6 | yes | yes | `bigLineBundle` (§1.6) |
| C5.4h | AlgebraicModuliForArithmeticGeometry §9.10 | yes | yes | `algebraicMultiplierIdeal` |
| C5.4h | ResolutionOfSingularitiesCharacteristicZero §§5.1–5.2 | yes | yes | principalisation, embedded resolution |
| C7.1, C7.2, C7.3, C7.4, C7.8 | RealAnalyticGeometry R3.1 | yes | yes | weighted `L²` estimate for smooth weights |

Downstream use: `hormanderL2` (C7.1 (a)), 5 clauses: Ω pseudoconvex → `IsPseudoconvex` (here); φ plurisubharmonic → `IsPlurisubharmonicOn` (here); `∂̄g = 0`, `∂̄u = g` → `dbarDistribution` on Mathlib `Distribution.ofFun`; weight → Mathlib `EReal.exp`; `dλ` → Mathlib `volume` on `EuclideanSpace ℂ (Fin n)`.

Downstream use: `hormanderL2_strict` (C7.1 (b)), 1 further clause: `φ − c|z|²` plurisubharmonic → `IsPlurisubharmonicOn` (here).

Downstream use: `hormanderL2_leviNorm` (C7.2), 2 further clauses: smoothness → Mathlib `ContDiffOn`; `i∂∂̄φ` → Tau Ceti `TauCeti.leviForm`.

Downstream use: `skodaDivision` (C7.6), 4 clauses: Ω pseudoconvex → `IsPseudoconvex`; φ plurisubharmonic, `≢ −∞` → `IsPlurisubharmonicOn` and a filter condition; `g`, `f`, `h` holomorphic → Mathlib `DifferentiableOn ℂ`; powers in `[0, ∞]` → Mathlib `ENNReal` rpow.

Downstream use: `ohsawaTakegoshi` (C7.7), 4 clauses: `D` bounded domain containing 0 → Mathlib `IsOpen`, `IsConnected`, `Bornology.IsBounded`; Ω pseudoconvex domain → `IsPseudoconvex`, `IsConnected`; φ plurisubharmonic → `IsPlurisubharmonicOn`; `c_D(0)` → Tau Ceti `TauCeti.perronSolution` (PDE §3.4).

Downstream use: `strongOpenness` (C7.12), 2 clauses: φ plurisubharmonic → `IsPlurisubharmonicOn`; local integrability → Mathlib integrability on a neighbourhood.

Downstream use: Nadel vanishing (C7.17), 3 clauses: `J(h)` coherent → C7.9; cohomology of `K_X ⊗ L ⊗ J(h)` → C0's coherent modules with ComplexKahlerGeometry K2; weakly pseudoconvex Kähler manifold → C1.5 and ComplexKahlerGeometry K6.0. It cannot be stated at the pins, as the module docstring says.

Overlap check: read SingularHermitianMetricsAndL2Methods (on `main` and at #3027's head), ComplexKahlerGeometry, RealAnalyticGeometry and EtaleCohomologyFoundations. Shared with SingularHermitianMetricsAndL2Methods: the objects of C5.4a–C5.4j and C7.1–C7.18 (its §§0.1–0.6, 1.1–1.3, 2.1–2.4, 2.6, 3.1–3.3, 3.5, 3.8, 3.10, 4.1–4.2, 6.1–6.6, 7.1–7.6, 8.1–8.3). The owner on `main` is SingularHermitianMetricsAndL2Methods, and this pull request claims them too (R01). ComplexKahlerGeometry and RealAnalyticGeometry: cited, nothing restated. EtaleCohomologyFoundations: nothing shared.

Source independence: changed passages only. 7 passages compared with 4 sources (demailly-agbook, demailly-analytic-methods, guan-zhou-strong-openness, blocki-kolodziej-regularization); the longest shared run is five words of standard terms. The largest share of the locators is demailly-agbook with demailly-analytic-methods, 35 of about 60 distinct locators in the added text. Layer C7's order is not that of *Analytic Methods* (Skoda before Ohsawa–Takegoshi, Nadel vanishing near the end) and follows the `*Needs:*` lines. Result: independent.

Research link: Layer C7 states the `L²` theory behind multiplier ideals: Hörmander 1965, Skoda 1972, Ohsawa–Takegoshi 1987 with Błocki's 2013 optimal constant, Nadel 1990, Siu 1974, Demailly 1992 and Guan–Zhou 2015 (strong openness). SingularHermitianMetricsAndL2Methods uses it for the RiemannHypothesisForDirichletLFunctions family. This rests on the README's references and the cited texts.

## Not verifiable

- Skoda 1972 (Bull.), Proposition 7.1, p. 389, and Skoda 1972 (Ann.), Théorème 1: no copy in the sources cache.
- Błocki 2013, Theorem 1 (p. 150), Theorem 2 and §2 (pp. 152–153), and Guan–Zhou 2015 (Ann. 181): not in the cache.
- Hörmander, *An Introduction to Complex Analysis in Several Variables*, chapter IV, and Hörmander 1965: not in the cache.
- Demailly 1982, Théorème 5.1; Demailly 1992; Demailly 1994, Theorem 1.1: not in the cache.
- Fornæss–Narasimhan 1980, Theorem 5.5, p. 65; Dinew–Kołodziej, Proposition 2.1; Guedj–Zeriahi: not in the cache.
- Lazarsfeld I, §2.2; Demailly–Ein–Lazarsfeld 2000; Nadel 1990; Manivel 1993; Ohsawa–Takegoshi 1987; Siu 1974; Lelong 1957; Richberg 1968; Grauert–Remmert; Hiep 2014: not in the cache, and most are cited as attributions without a locator.

Automatic checks set aside as false positives: the 37 Lean names that the citation check found nowhere all stand in passages this change does not touch.

## Source issues

- **Misprint** in demailly-analytic-methods at Corollary 5.12, p. 40: the source says the target of the surjection involves `K_X + L`, though the line bundle of the statement is `F`; it should be `O(K_X + F)` at each `x_j`; affects nothing.
- **Misprint** in demailly-analytic-methods at Corollary 13.9, p. 132: the source says the submanifold lies in `X`, a space the corollary never introduces; it should say `Y ⊂ Ω`, the bounded pseudoconvex domain; affects nothing.
- **Gap** in Demailly 2015 (arXiv:1510.05230v1) at Proposition 3.11 and its proof, pp. 12–13: the source says the non-complete `ω` case follows for every `q ≥ 1` by monotonicity along `ω + εω̂`; it should restrict that case to `q = 1`, or assume `B > 0` for each `ω + εω̂`, since positivity on `(n,q)`-forms, `q ≥ 2`, depends on `ω`; affects nothing.

## For the human reviewers

- Whether one part of the #3027 split may move the general theory of singular metrics and `L²` methods here before the part that makes SingularHermitianMetricsAndL2Methods defer (R01) is a decision about the split. #3027's head already contains the text for that roadmap that would settle it.
- Locators in about twenty cited works that are not in the sources cache were not checked (listed under Not verifiable).
