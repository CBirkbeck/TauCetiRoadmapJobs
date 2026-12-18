# Review of QuasiconformalDeformationsOfRationalMaps (pull request #7223 at 1f19518)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the derivative of the deformed maps (3.2), the straightening theorem (4.4) and the `8d − 8` finiteness clause of 5.5 are headline theorems that can be stated at the pins against carriers `Suggested.lean` already imports, yet they are absent and the docstring does not say why. I found no mathematical error: every check I recomputed is true, the arguments of §§5.1–5.4 are correct as written, and all 63 supplier citations state what is used. There are four small corrections and five format notes, none blocking. Nothing on scope is left for a human, but McMullen's course notes, the most-cited source, could not be read from a legal place.

## R01 (P2) — Two headline theorems are statable at the pins but missing from `Suggested.lean`, and the docstring does not explain their absence

The Summary lists "Deformations" and "Straightening" among the headline theorems. The acceptance test states neither. The module docstring (lines 15–18) only says that "the deformed maps of Layer 3 and the polynomial-like maps of Layer 4 have no declarations here". It does not say they are not statable, or which carrier is missing. Both can be stated now. In a scratch copy of the file, the following elaborates with only the `sorry` warning. It uses only `IsQuasiconformalOn` and `qcVectorField` from the PlanarQuasiconformalMaps file the module already imports, together with this file's `pullbackCoefficient` and `coboundary`:

```lean
theorem hasDerivAt_conj_eq_coboundary {P Q : ℂ[X]} (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (hd : 2 ≤ max P.natDegree Q.natDegree) {μ : ℂ → ℂ} (hμ : AEStronglyMeasurable μ volume)
    {C : ℝ} (hC : ∀ᵐ z ∂volume, ‖μ z‖ ≤ C)
    (hinv : pullbackCoefficient (fun z => P.eval z / Q.eval z) μ =ᵐ[volume] μ) {φ g : ℂ → ℂ → ℂ}
    (hφ : ∀ᶠ t in 𝓝 (0 : ℂ), IsQuasiconformalOn ⊤ (φ t) (fun z => t * μ z) ∧ φ t 0 = 0 ∧ φ t 1 = 1)
    (hg : ∀ᶠ t in 𝓝 (0 : ℂ), ∀ z, Q.eval z ≠ 0 → g t (φ t z) = φ t (P.eval z / Q.eval z))
    {z₀ : ℂ} (hz₀ : Q.eval z₀ ≠ 0) :
    HasDerivAt (fun t => g t z₀) (coboundary (fun z => P.eval z / Q.eval z) (qcVectorField μ) z₀) 0
```

The straightening theorem (4.4(a)) also elaborates. It needs a four-line `IsPolynomialLike d g U V` predicate built the way ArithmeticDynamics §2.28b builds quadratic-like maps (`Homeomorph` to the disc, `IsProperMap` of the restriction, `∑ᶠ … analyticOrderAt … = d`) and the filled Julia set `{z | ∀ n, g^[n] z ∈ U}`. The conclusion is then: a polynomial `P` with `natDegree = d`, and an open `W ⊇ K` with `IsQuasiconformalOn W φ μ`, `μ =ᵐ 0` on `K`, conjugating `g` to `P` on `W`. The finiteness clause of the 5.5 headline ("at most `8d − 8` cycles") has the same form as `card_le_of_isHermanRing`. The smallest repair is to add these three statements. If the author holds that one of them cannot be stated, the docstring should name it and the carrier it lacks.

## C01 — The Summary's dimension bound quantifies over a "vector space of invariant Beltrami coefficients", and the only such space is zero

§2.1 defines invariant Beltrami coefficients as the elements of `M(f)` of norm less than 1. A complex vector space contained in the open unit ball is `{0}`, so the Summary bullet (line 17) taken literally says nothing. §2.3 states it correctly. Would "a complex linear subspace `V` of `M(f)` of dimension greater than `2d − 2`" do?

## C02 — The docstring of `exists_trivial_combination` describes hypotheses and a conclusion the statement does not have

The docstring speaks of "more than `2d − 2` linearly independent invariant coefficients" and "a continuous solution `v` of `∂̄v = μ`". The statement has no independence hypothesis, and its conclusion is only that the coboundary vanishes. The statement is still true: take `μ 0 = μ 1` with `c = (1, −1, 0, …)` and `a = 0`. It is the form §5.2 uses, with `c ≠ 0`. Continuity and the weak equation come from the PlanarQuasiconformalMaps theorem on `qcVectorField`. The docstring should say "any `n > 2d − 2` invariant coefficients", and that `c ≠ 0` rather than the combination being nonzero.

## C03 — `fieldsAlong` and `finrank_fieldsAlong` serve no headline

Only `finrank_fieldsAlong` mentions `fieldsAlong`. It is the dimension of `Polynomial.degreeLT ℂ (2d + 1)` carried through the injective map `N ↦ N/Q²` (Mathlib's `Polynomial.degreeLTEquiv` and `Submodule.equivMapOfInjective`), so as a target it asks little. One option is to mark it as a sanity check of the definition. Another is to state, in its place, the holomorphy item of §2.3: for invariant `μ`, the coboundary of `qcVectorField μ` is the restriction of an element of `fieldsAlong Q d`. That statement is what the definition exists for.

## C04 — The Shishikura locator for the sharp bound on nonrepelling cycles is Corollary 1, not Corollary 2

The Scope section names "at most `2d − 2` nonrepelling cycles" among Shishikura's sharp bounds. The References entry gives "§2, Corollary 2 and Theorem 3". In the paper (Ann. Sci. ÉNS 1987, §2, p. 5), Corollary 1 is the nonrepelling bound `n_attr + n_indiff ≤ 2(d − 1)`. Corollary 2 bounds the cycles of periodic Fatou components, Herman rings counted twice. Theorem 3 (p. 6) is `n_HR ≤ d − 2`, as the §5.4 Check says. Cite Corollary 1 for the nonrepelling cycles. If wanted, add that Corollary 2 is the sharp form of the `8d − 8` count of §5.5.

## N01 — Thirteen code spans use TeX `\overline{…}`

Examples are `\overline{f′}/f′` in the Conventions and `\overline{(z − a)}^k` in §5.1. The house style is Unicode with ASCII in code spans, for example `conj(z − a)^k`.

## N02 — `Suggested.lean` imports two other roadmaps' modules

It imports `TauCetiRoadmap.FatouComponentsOfRationalMaps.Suggested` and `TauCetiRoadmap.PlanarQuasiconformalMaps.Suggested`. These files take Mathlib and individual `TauCeti.*` modules. The definitions used (`IsFatouComponent`, the five type predicates, `qcVectorField`) have real bodies and could be restated here, as FatouComponentsOfRationalMaps restates ArithmeticDynamics §2.28a.

## N03 — `letI` in the signature of `exists_iterate_image_connectedComponentIn_eq` (line 140)

An explicit `@UniformEquicontinuousOn _ _ _ uniformSpaceOfCompactR1 …` would avoid it.

## N04 — The README names none of the eleven `Suggested.lean` declarations

Prose and Lean are matched only through the docstrings' "README x.y" pointers. Naming each declaration at its target would let a reader go the other way.

## N05 — Layer 5's Dependencies block contains the sentence "It does not use Layers 3 and 4"

The tooling reads every sentence of that block as a need, so this records a dependency on Layers 3 and 4. Moving the sentence into the layer's prose would avoid that.

## Verified sound

| statement | instances tried | README side | computed side | result | change |
|---|---|---|---|---|---|
| 1.1 `T_f`, `dim = 2d + 1` | `z²`; `1/z²`; non-coprime `X/X` | polynomials of degree ≤ 4; `1/X⁴ ∈ T_f`, `1/X⁵ ∉ T_f`; `1/X²` spurious | dim 5 = 2d+1; `w/f² = 1` at the pole; `1/X²` not in polynomials of degree ≤ 2 | holds | none |
| 1.1 families | `z^d + t`; `z^d/(1 + t z^d)` | derivatives `1`, `−z^(2d)` | `(ṖQ − PQ̇)/Q²` gives both; kernel of `(Ṗ,Q̇) ↦ ṖQ − PQ̇` is `span(P,Q)`, so onto | holds | none |
| 1.2 coboundary, cocycle | `z²` with `v = 1, z, z²`; `φ_t = z + t`; general `g∘f` | `1 − 2z`, `−z²`, `z⁴ − 2z³`; `g_t = (z − t)² + t` | same; `∂_t g_t = 1 − 2z`; cocycle identity expanded term by term | holds | none |
| 1.2 Möbius naturality | general `A` | `A′(f(A⁻¹w))·(δ_f v)(A⁻¹w)` | `δ_g(A_*v)(w) = A′(f z)(v(f z) − f′(z)v(z))`, `z = A⁻¹w` | holds | none |
| 1.3 vanishing on `J`; `δ_f` injective on `𝔰` | `z²` with `z log|z|²`; `2z` with `a = z` | `v = 0` on unit circle; degree-1 failure | `v(z²) = 2z² log|z|² = f′v`; `δ_{2z} z = 0` with `a ≠ 0` | holds | none |
| 2.1 `M(f)` | `z²` with `c z/z̄` and `c`; Möbius transport | invariant; `c z̄/z` | `c(z²/z̄²)(z̄/z) = c z/z̄`; `g^*(A⁻¹)^* = (A⁻¹)^* f^*` | holds | none |
| 2.2 spreading | Koenigs annulus; sector for `z²`; well-definedness | (W) holds; injective only for `n ≤ 3` | angular width `2^(n−1) ≤ 2π ≈ 6.28` iff `n ≤ 3`; disjointness forces `n + m′ = n′ + m` | holds | none |
| 2.3 holomorphy | `z²` with `1_𝔻`; `z/z̄`; `(z−2)²+2` | `(z̄ − z)²`; `D_f = 0`; value `−2 log 4` | `v_μ = z̄ − z` on 𝔻; `∂̄u = f′(f^*μ − μ)` checked; `(−2)·log 4` | holds | none |
| 2.3 dimension bound | `dim V = 2d − 1` | nonzero kernel, `μ ≠ 0` | `dim(V × 𝔰) = 2d + 2 > 2d + 1`; `μ = 0` gives `a = 0` by 1.3 | holds | none |
| 3.1 deformed map | `z²`, `c z/z̄` (real `c`, complex `t`); constant `a` | `f_μ = f`; `(z + a z̄)/(1 + a)` | `φ = z|z|^(α−1)` gives `φ(z²) = φ(z)²` and coefficient `c`; `φ_z̄/φ_z = a` | holds | none |
| 3.2 derivative | first-order expansion; `z`, `1/z` at `±1` | `∂_t f_t = v∘f − f′v` | `f_t(z + tv) = f(z) + t v(f z)` gives it; `z = 1/z` at `±1` | holds | none |
| 4.1 polynomial-like | `z²` on D(0,2)/D(0,4); `z² + 10`, `V = D(0,20)` | `K` = closed disc; `0 ∉ K`, fixed points in `K` | `g(0) = 10 ∉ U` (`|110| > 20`); fixed points `(1 ± i√39)/2`, `|z² + 10| = √10 < 20` | holds | none |
| 4.2 Böttcher | `z^d`; `z² − 2`; normalization | `ωz`; `w + 1/w`; `b^(d−1) = c_d` | `(w + 1/w)² − 2 = w² + w⁻²`; `b c_d = b^d` | holds | none |
| 4.3 hybrid equivalence | `z|z|^(α−1)`; `z²` vs `z² − 2` | not hybrid in either case | coefficient `((α−1)/(α+1)) z/z̄ ≠ 0` on 𝔻; disc not homeomorphic to segment | holds | none |
| 4.4 straightening | `z² + c` vs `z² + c′`; `z³` with `ω = −1`; route (a) invariance | `c = c′`; `Φ` discontinuous; `G^*μ = μ` | `a = 1, b = 0`; jump at `|z| = 1`; on `U_r` `g^*(g^(n−1))^*μ_Ψ = (g^n)^*μ_Ψ` | holds | none |
| 5.1 recognition | continuity of `u_k`; `v = u_0` | `c = 0`; boundary hypothesis needed | `conj(z−a)^(k+1) = ρ^(2k+2)(z−a)^(−k−1)` on circle; `q` degree ≤ n vanishing to order n+1 | holds | none |
| 5.2 wandering component | `2z` on `{1<|z|<2}`; count | not a component; `2d − 1` vs `2d − 2` | `F(2z)` = sphere minus `{0}`, one component; `2d − 1 + 3 > 2d + 1` | holds | none |
| 5.3 Sullivan | `z²`; `z² − 1`; Herman's entire map | `(0,1)`; `(1,2)`; wandering | `f(1) = 0`, components of `0`, `−1` swap; `N(2πik) = 2πik`, `N(z+2πi) = N(z)+2πi` | holds | none |
| 5.4 Herman rings | `u` on annulus; rotation invariance; Siegel case | `∂̄u = cσ`; no contradiction for discs | `∂̄(w log(|w|²/s²)) = w/w̄`; `u` continuous at `s`, `s′`; `H = −cκw` | holds | none |
| 5.5 finiteness, plain form | `z²`; `z + 1` | 2 cycles ≤ 8; `Φ = ℂ` | `(2d−2)+(4d−4)+(2d−2) = 8d−8`; `J(z+1) = {∞}` since `z = −n ↦ 0` | holds | none |
| Lean `exists_trivial_combination` | dependent family `μ 0 = μ 1` | independence in docstring | `c = (1,−1,…)`, `a = 0` satisfies conclusion; statement true | docstring off | C02 |
| Lean `eq_zero_of_coboundary_eq_zero` | `z²`, `a = z`; poles | `a = 0` | `δ(z) = −z² ≠ 0`; junk at poles excluded by `Q(z) ≠ 0` | holds | none |
| Lean `exists_iterate_image_connectedComponentIn_eq` | `X²/1` | `Φ` = complement of circle | `hΦ` set equals `fatouSet` of FatouComponents verbatim | holds | N03 |
| Headlines Deformations, Straightening (Lean) | scratch statements | absent | both elaborate against `IsQuasiconformalOn`, `qcVectorField`, `IsProperMap`, `analyticOrderAt` | statable, absent | R01 |
| Summary dimension bound | coefficients of norm < 1 | "vector space of invariant coefficients" | only `{0}` lies in the open unit ball as a subspace | slip | C01 |
| Shishikura locator | Corollaries 1, 2, Theorem 3 | Corollary 2 | Cor 1: `n_attr + n_indiff ≤ 2(d−1)`; Thm 3: `n_HR ≤ d − 2` | locator off | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FatouComponentsOfRationalMaps §0.1 | yes | yes | coprime formula, degree |
| 1.2 | FatouComponentsOfRationalMaps §0.1 | yes | yes | |
| 1.3 | ArithmeticDynamics §2.14 | yes | yes | cycle multiplier |
| 1.3 | ArithmeticDynamics §2.23a | yes | yes | repelling class |
| 1.3 | ArithmeticDynamics §2.35 | yes | yes | density of repelling points |
| 1.3 | ArithmeticDynamics §2.47 | yes | yes | `J` nonempty, perfect |
| 2.1 | PlanarQuasiconformalMaps §4.1 | yes | yes | pullback, pushforward |
| 2.2 | PlanarQuasiconformalMaps §4.1 | yes | yes | functoriality |
| 2.2 | FatouComponentsOfRationalMaps §4.1 | yes | yes | Check only |
| 2.2 | FatouComponentsOfRationalMaps §5.1 | yes | yes | bijective on rotation domains |
| 2.3 | PlanarQuasiconformalMaps §5.1 | yes | yes | `v_μ`, change of variable, inversion |
| 3.1 | PlanarQuasiconformalMaps §2.3 | yes | yes | |
| 3.1 | PlanarQuasiconformalMaps §3.2 | yes | yes | uniqueness up to Möbius |
| 3.1 | PlanarQuasiconformalMaps §4.1 | yes | yes | |
| 3.1 | PlanarQuasiconformalMaps §4.3 | yes | yes | conjugation theorem with degree |
| 3.1 | FatouComponentsOfRationalMaps §0.1 | yes | yes | |
| 3.1 | FatouComponentsOfRationalMaps §3.1 | yes | yes | |
| 3.1 | FatouComponentsOfRationalMaps §5.1 | yes | yes | |
| 3.1 | FatouComponentsOfRationalMaps §5.2 | yes | yes | |
| 3.1 | ArithmeticDynamics §2.18 | yes | yes | transport by uniform equivalence |
| 3.1 | ArithmeticDynamics §2.28 | yes | yes | |
| 3.1 | ArithmeticDynamics §2.28a | yes | yes | |
| 3.2 | PlanarQuasiconformalMaps §3.4 | yes | yes | holomorphic dependence |
| 3.2 | PlanarQuasiconformalMaps §5.2 | yes | yes | first variation |
| 3.2 | FatouComponentsOfRationalMaps §0.1 | yes | yes | |
| 4.1 | ArithmeticDynamics §2.28b | yes | yes | same definition at `d = 2` |
| 4.1 | FatouComponentsOfRationalMaps §0.1 | yes | yes | `2d − 2` critical points |
| 4.1 | FatouComponentsOfRationalMaps §0.2 | yes | yes | |
| 4.2 | FatouComponentsOfRationalMaps §0.2 | yes | yes | |
| 4.2 | FatouComponentsOfRationalMaps §4.2 | yes | yes | Böttcher germ |
| 4.3 | PlanarQuasiconformalMaps §2.2 | yes | yes | |
| 4.3 | PlanarQuasiconformalMaps §2.3 | yes | yes | |
| 4.3 | PlanarQuasiconformalMaps §4.1 | yes | yes | |
| 4.4 | PlanarQuasiconformalMaps §2.3 | yes | yes | |
| 4.4 | PlanarQuasiconformalMaps §3.2 | yes | yes | |
| 4.4 | PlanarQuasiconformalMaps §4.1 | yes | yes | |
| 4.4 | PlanarQuasiconformalMaps §4.2 | yes | yes | quasiregular maps of the sphere |
| 4.4 | PlanarQuasiconformalMaps §4.3 | yes | yes | |
| 4.4 | PlanarQuasiconformalMaps §6.1 | yes | yes | including the quasiregular item |
| 4.4 | PlanarQuasiconformalMaps §6.2 | yes | yes | Rickman |
| 4.4 | PlanarQuasiconformalMaps §6.3 | yes | yes | analytic boundaries |
| 4.4 | FatouComponentsOfRationalMaps §1.2 | yes | yes | Schwarz–Pick |
| 4.4 | FatouComponentsOfRationalMaps §1.3 | yes | yes | shrinking balls |
| 5.2 | FatouComponentsOfRationalMaps §3.1 | yes | yes | boundary in `J` |
| 5.2 | PlanarQuasiconformalMaps §5.1 | yes | yes | |
| 5.3 | FatouComponentsOfRationalMaps §3.1 | yes | yes | |
| 5.3 | FatouComponentsOfRationalMaps §3.3 | yes | yes | Baker's lemma |
| 5.3 | ArithmeticDynamics §2.28 | yes | yes | Möbius conjugacy |
| 5.3 | ArithmeticDynamics §2.28a | yes | yes | dichotomy |
| 5.4 | FatouComponentsOfRationalMaps §0.2 | yes | yes | |
| 5.4 | FatouComponentsOfRationalMaps §3.1 | yes | yes | preimage degrees add to `d` |
| 5.4 | FatouComponentsOfRationalMaps §5.1 | yes | yes | annulus coordinate |
| 5.4 | PlanarQuasiconformalMaps §4.1 | yes | yes | |
| 5.4 | PlanarQuasiconformalMaps §5.1 | yes | yes | change of variable |
| 5.4 | ArithmeticDynamics §2.28 | yes | yes | |
| 5.5 | FatouComponentsOfRationalMaps §0.1 | yes | yes | |
| 5.5 | FatouComponentsOfRationalMaps §3.1 | yes | yes | |
| 5.5 | FatouComponentsOfRationalMaps §5.1 | yes | yes | |
| 5.5 | FatouComponentsOfRationalMaps §5.2 | yes | yes | |
| 5.5 | FatouComponentsOfRationalMaps §5.4 | yes | yes | `2d − 2`, `4d − 4` |
| 5.5 | ArithmeticDynamics §2.18 | yes | yes | |
| 5.5 | ArithmeticDynamics §2.28a | yes | yes | |
| 2.3 (prose) | TeichmullerGeometry §7.4 | yes | yes | prose; edge goes through PlanarQuasiconformalMaps §3.4 |

- Source locators checked against the text: 21 (Douady–Hubbard §I.1 pp. 294–296, Theorem 1, §I.4 Proposition 5, §I.5 Proposition 6, Lemmas 1–2, Corollaries 2–3; Milnor Theorem 17.3; Zakeri §§1–4; Bergweiler §4.5; Shishikura Corollaries 1–2, Theorem 3; Ye §3; Li–Luo §§2–3). The Li–Luo signatures were checked on GitHub.
- Library declarations opened at the pin: `TauCeti.HasWeakConjWirtingerDerivOn` (Wirtinger/Weak.lean), `.differentiableOn` (Wirtinger/Weyl.lean), `integral_ball_smul_conjWirtingerDeriv_add_eq_circleIntegral` (Wirtinger/Green.lean), `riemannMapping`, `blaschkeProduct`, `norm_blaschkeProduct_eq_one`, `RiemannSurface.degree`, Conformal/Reflection/Circle/Principle.lean. Fourteen Mathlib names were `#check`ed.
- Cross-roadmap citations resolved: 63, all present and stating what is used.
- Dependency check: 44 roadmaps, 151 edges, 0 problems; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: eight `sorry` warnings, nothing else. `#check @` of all eleven declarations matched the README. The file has no section `variable`s, so nothing changed.
- One-tactic probe on `finrank_fieldsAlong` (`simp`, `rw` with library lemmas) did not close it (C03).

Downstream use: Sullivan's theorem (5.3, the roadmap's stated goal), 5 clauses: holomorphic self-map → Tau Ceti `OnePoint` manifold + Mathlib `MDifferentiable`; degree ≥ 2 → `TauCeti.RiemannSurface.degree`; Fatou component → FatouComponentsOfRationalMaps `IsFatouComponent` (ArithmeticDynamics §2.28a); images → Mathlib; route → §§2.2, 2.3, 5.1, 5.2, FatouComponentsOfRationalMaps §§3.1, 3.3, ArithmeticDynamics §§2.28, 2.35, 2.47.

Downstream use: the plain form (5.5), 6 clauses: coprime `P, Q` → `IsCoprime`; continuous `g` → FatouComponentsOfRationalMaps §0.1; `Φ` → `UniformEquicontinuousOn` + `uniformSpaceOfCompactR1`; component → `connectedComponentIn`; degree → FatouComponentsOfRationalMaps §0.1; conclusion → Mathlib images.

Downstream use: straightening (4.4, assigned here by ArithmeticDynamics' new scope sentence), 5 clauses: polynomial-like map → §4.1 (no Lean carrier, R01); `K(g, U)` → §4.1; hybrid equivalence → §4.3 with PlanarQuasiconformalMaps `IsQuasiconformalOn`; polynomial of degree `d` → Mathlib; affine uniqueness → §4.2, PlanarQuasiconformalMaps §6.2.

Overlap check: read GeometricallyFiniteKleinianGroups, HyperbolizationOfHakenManifolds, DiscSelfMapsAndDenjoyWolff, ArithmeticDynamics (main and the open revision), TeichmullerGeometry, MathematicalBilliards; searched all open heads and main for polynomial-like maps, straightening, Herman rings, wandering domains and invariant Beltrami coefficients. Nothing is shared. Fatou-component predicates and quadratic-like maps belong to ArithmeticDynamics §§2.28a, 2.28b and are cited here. The Kleinian-group invariant Beltrami differentials of GeometricallyFiniteKleinianGroups are a different object, and the wandering open sets of MathematicalBilliards §4.5 are explicitly not Fatou components.

Source independence: 16 passages compared with 7 sources (Douady–Hubbard, Zakeri, Milnor, Bergweiler, Shishikura, Ye, Li–Luo); nothing shared beyond formulas and standard names. The largest share of locators, about 15 of 40, is McMullen's course notes, which could not be read from a legal place, so neither their wording nor their contents was compared. Layer 4 compared with Douady–Hubbard Ch. I §§1–6: independent (4.2 is from Milnor, and §§I.2–I.3 have no counterpart).

Research link: Layer 5 proves Sullivan's no-wandering-domains theorem (Sullivan 1985) by the infinitesimal argument of Zakeri's notes (2002) and McMullen's notes. Layer 4 is the straightening theorem of Douady and Hubbard (1985), on which renormalization theory rests. The Herman-ring bound is a weak form of Shishikura (1987), Theorem 3. Rests on the README and the texts read.

Scope: mainstream mathematics — the headline targets are in Sullivan, Ann. of Math. 122 (1985) (DOI resolves to JSTOR); Douady–Hubbard, Ann. Sci. ÉNS 18 (1985) and Shishikura, Ann. Sci. ÉNS 20 (1987) (read on Numdam); McMullen–Sullivan, Adv. Math. 135 (1998) (DOI resolves to Elsevier). No cited author is the pull request's author.

## Not verifiable

- McMullen, *Riemann Surfaces, Dynamics and Geometry*: every locator (§§5.9–5.12, Theorems 5.20, 5.27, 5.28, 5.30, 5.33, 5.35, Propositions 5.29, 5.31, Corollary 5.32, Lemma 5.34). The only copy found is on McMullen's Harvard page, and its address does not name him, so it could not be certified as the author's own page. Theorem 5.33 and §§5.10–5.11 are corroborated by Li–Luo's citation of them.
- McMullen–Sullivan, Adv. Math. 135 (1998), §§2 and 6: paywalled (Elsevier).
- Sullivan, Ann. of Math. 122 (1985): JSTOR, not an open host.
- The claim that McMullen's coboundary has the opposite sign (1.2): it needs McMullen's text. Zakeri §3 uses the README's sign.

Automatic checks set aside as false positives: the two machine-path hits on README line 1011 are the URL of McMullen's course notes, whose tilde-prefixed user directory was read as a home directory.

## Source issues

- **Misprint** in DouadyHubbard1985 at §I.5, proof of Corollary 2, p. 303: the source says the glued map Φ was constructed in Proposition 4; it should be the map Φ of Proposition 6, gluing the hybrid and external equivalences; affects nothing.
- **Gap** in DouadyHubbard1985 at §I.5, proof of Corollary 2, p. 303: the source applies Proposition 6 to ψ_Q⁻¹∘ψ_P without checking that its invariant [φ, ψ; P, Q] vanishes; it should replace ψ_P by ωψ_P for the one (d−1)-st root of unity ω making it vanish; affects the proof.

## For the human reviewers

- Not tested: McMullen's course notes, the source with the largest share of locators (about 15 of 40), could not be read from a legal place. Wording and arrangement were not compared against them.
- The README's existing-formalization section describes Li and Luo's Lean development (github.com/will1491/no-wandering-domains, Apache-2.0 according to its page). No `Suggested.lean` declaration matches its `sullivan_no_wandering_domains` or `fatouComponent_isEventuallyPeriodic`.
