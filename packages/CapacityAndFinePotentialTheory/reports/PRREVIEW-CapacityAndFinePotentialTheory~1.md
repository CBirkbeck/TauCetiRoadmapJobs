# Review of CapacityAndFinePotentialTheory (pull request #4871 at 7e84ec7)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. Keldysh's stability theorem in §7.2 is false in one direction as stated (an explicit open set in `ℝ³` is given below), and four headline theorems of the Summary that can be written against the pinned libraries with the file's own definitions are missing from `Suggested.lean`, whose docstring gives a reason for Layer 10 that does not hold at the pin. Every other formula and Check that was recomputed agrees with the text. There are four small corrections and two format notes, none blocking, and three facts are left for the human reviewers.

## R01 (P1) — Keldysh's stability theorem of §7.2 fails in the direction "convergence for every `F` implies stable"

An implementer asked to prove the "exactly when" of the third bullet of §7.2 (line 849) cannot: with "stable" defined as "`ℝⁿ ∖ Ω` and `ℝⁿ ∖ Ω̄` are thin at the same points of `∂Ω`", convergence `H^{V_k}_F → H^Ω_{F|∂Ω}` on `Ω` for every `F` does not imply stability.

In `ℝ³`, take a sequence `(q_i)` dense in `B(0, 1) ∖ {0}` and choose greedily pairwise disjoint closed balls `B̄(c_j, r_j) ⊂ B(0, 1) ∖ {0}`: whenever `q_i` lies in no earlier ball, add a ball centred at `q_i` with `r ≤ 4^{−i}|q_i|²`. Every point of `B(0, 1)` outside the balls is then a limit of balls with radii tending to `0`. Put `Ω = ⋃_j B(c_j, r_j/2)`.

- `0 ∈ ∂Ω`, and `(ℝ³ ∖ Ω̄) ∩ B(0, 1) ⊆ ⋃_j B(c_j, r_j)`. A ball with `r_j ≤ |c_j|/4` meets at most two dyadic shells about `0`, both with `2^k ≤ 4/(3|c_j|)`, so the series of §7.1 is at most `Σ_j 2 · (4/(3|c_j|)) · 4πr_j ≤ (32π/3) Σ_j 4^{−j}|c_j| < ∞`: `ℝ³ ∖ Ω̄` is thin at `0`.
- `ℝ³ ∖ Ω ⊇ B(0, 1) ∖ ⋃_j B(c_j, r_j)` is not thin at `0`, or `B(0, 1)` would be a union of two sets thin at `0` (§6.1). So `Ω` is not stable.
- Yet for `x` in the component `B(c_j, r_j/2)`: the compact shell `{0.6 r_j ≤ |y − c_j| ≤ 0.9 r_j}` misses `Ω̄ = ⋂ V̄_k`, hence misses `V̄_k` for large `k`, so the component of `V_k` containing `x` decreases to `B̄(c_j, r_j/2)` and `H^{V_k}_F(x)` tends to the Poisson integral of `F` on that ball, which is `H^Ω_F(x)`. Convergence holds for every `F ∈ C(ℝⁿ)` at every point of `Ω`.

The README's own formula for the limit gives the true criterion. The limit is `∫ F dε_x` with `ε_x` the sweeping of `ω_x` onto `ℝⁿ ∖ Ω̄`, and it equals `∫ F dω_x` for every `F` exactly when `ω_x` gives measure zero to the set of points of `∂Ω` at which `ℝⁿ ∖ Ω̄` is thin. The smallest change: replace "exactly when `Ω` is stable" by "exactly when, for every `x ∈ Ω`, `ω_x` does not charge the set of points of `∂Ω` at which `ℝⁿ ∖ Ω̄` is thin; this holds in particular when `Ω` is stable", and in the route (line 867) replace the appeal to "two sets have the same balayages exactly when they are thin at the same points" by this argument: §6.2's statement needs the balayages to agree at every point of the ambient set, and here they are only compared at points of `Ω`. The three Checks of §7.2 remain true under the corrected statement, and the example above would serve as a fourth.

## R02 (P2) — Four headline theorems of the Summary are statable at the pins and absent from `Suggested.lean`

The Lean file is the roadmap's acceptance test, and it does not test the "Function spaces" and "Bounded measurable coefficients" headlines at all, nor the planar half of the first one. Each of the following elaborates (with `sorry` as the only warning) when appended to a copy of the file, using only its definitions and pinned declarations:

- the planar criterion of the Summary and §4.2, `IsGreenian Ω ↔ ¬ IsPolar Ωᶜ` for an open `Ω : Set (EuclideanSpace ℝ (Fin 2))`;
- §9.1, existence of a quasi-continuous representative: `∀ u : H1 n, ∃ w, QuasiContinuous w ∧ w =ᵐ[volume] ⇑(W1p.value u)` (uniqueness up to a set of `sobolevCapacity` zero is one more line);
- "the `Ḣ¹` capacity is the Newtonian capacity": either `rieszCapacity n 1 A = outerGreenCapacity Set.univ A` for `3 ≤ n` (§8.2's identification, with the file's definitions), or the `Ḣ¹` form on `TauCeti.D1p0 volume ⊤ 2` with `TauCeti.D1p0.sobolevEmbeddingL` (`TauCeti/Analysis/Sobolev/D1p0/Basic.lean`);
- §10.1, the Grüter–Widman Green function with its upper bound:

```lean
theorem exists_greenFunction_le (hn : 3 ≤ n) (Ω : Opens (EuclideanSpace ℝ (Fin n)))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin n))))
    (a : EuclideanSpace ℝ (Fin n) → Matrix (Fin n) (Fin n) ℝ) {lam Lam : ℝ}
    (ha : TauCeti.PDE.UniformlyEllipticOn (Ω : Set (EuclideanSpace ℝ (Fin n))) a lam Lam)
    (hm : AEStronglyMeasurable a (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin n))))) :
    ∃ K : ℝ, ∀ y ∈ Ω, ∃ g : W1p0 (volume : Measure (EuclideanSpace ℝ (Fin n))) Ω 1,
      (∀ φ : EuclideanSpace ℝ (Fin n) → ℝ, ContDiff ℝ (⊤ : ℕ∞) φ → HasCompactSupport φ →
        tsupport φ ⊆ Ω → ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin n))),
          dotProduct (Matrix.mulVec (a x) (W1p.gradient (g : W1p volume Ω 1) x).ofLp)
            (gradient φ x).ofLp = φ y) ∧
      ∀ᵐ x ∂(volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin n)))),
        0 ≤ W1p.value (g : W1p volume Ω 1) x ∧
        W1p.value (g : W1p volume Ω 1) x ≤ K * ‖x - y‖ ^ (2 - (n : ℝ)) := by
  sorry
```

The module docstring says that Layer 10 "needs Sobolev functions of `W^{1,1}_0` with a pole" (line 61); `TauCeti.W1p0 volume Ω 1` and `TauCeti.PDE.UniformlyEllipticOn` (`TauCeti/Analysis/PDE/Ellipticity/Basic.lean`) are at the pin, and the PDE roadmap's `Suggested.lean` already states its §5.4 and §5.5 theorems with them. The smallest change: state these four (the dependence of `K` on `n, λ, Λ` only, as in §10.1, by quantifying `K` before `Ω` and `a`), and for each headline that stays out, name in the docstring the carrier that is missing. For §12.3 the docstring gives no reason either; `TauCeti.Wkp` carries `W^{2,n}` at the pin, so the same applies if Landis's lemma is meant as a headline.

## C01 — No result carries a theorem or page locator, and seventeen sections carry no source at all

A reader cannot check any statement against a source in minutes: the text cites chapters only (twelve places, such as "Armitage–Gardiner, Chapter 5"), and §§1.1–1.3, 2.1, 3.1, 3.3, 4.1, 4.2, 4.4, 5.3, 6.1, 7.2, 8.1, 11.1, 12.1 and 12.2 name no source at their statements. The description says the locators were not checked against the sources.

Locators read for this review, which could go in as they stand: the Keldysh–Deny theorem of §7.3 is Deny, Théorème 5; the Littman–Stampacchia–Weinberger theorem of §10.2 is their Corollary (9.1), and the comparison of Green functions is their Theorem (7.1); the duality solution of §10.3 is Stampacchia, Définition 9.1 and Théorème 9.1, with the Green function in Définition 9.2 and Théorème 9.4; the isolated regular point of §12.3 is Miller, Theorem 3 (ellipticity constant below `1/(n − 1)`, which is `b > n − 2` here), and "regular for the Laplacian and irregular for some `L`" is his Theorem 5 (`n = 3`); Miller's article is pp. 315–330. Where a route is said to "follow" a chapter, the theorem numbers of that chapter would replace the phrase.

## C02 — Five definitions of `Suggested.lean` serve no statement

`besselKernel`, `rieszKernel`, `kernelCapacity`, `besselCapacity` and `rieszCapacity` (lines 455–481) are used by no theorem of the file, so they test nothing and an implementer cannot tell which of their properties is wanted. Stating §8.2's identifications with them (`rieszCapacity n 1 = outerGreenCapacity Set.univ` for `3 ≤ n`, and `besselCapacity n 1 = sobolevCapacity`) would give them a purpose and covers part of R02; otherwise they belong in the README alone.

## C03 — The `Ḣ¹` space of §8.1 is described without the pinned carrier

§8.1 (line 932) introduces the homogeneous space by "`u ∈ L^{2n/(n−2)}` and `∇u ∈ L²`", and the supplier contracts do not mention that Tau Ceti has it: `TauCeti.D1p0` with `TauCeti.D1p0.sobolevEmbeddingL` and `TauCeti.D1p0.hasWeakFDerivOn_sobolevEmbeddingL` (`TauCeti/Analysis/Sobolev/D1p0/Basic.lean`). A reader would build a second copy. Name it in §8.1's `*Needs:*` line and under "From Tau Ceti". The same holds, more mildly, for `TauCeti.Wkp` (the `W^{2,n}` of §12.3) and `TauCeti.PDE.UniformlyEllipticOn` (the coefficient hypotheses of Layers 10 and 12), which the PDE roadmap's Lean file uses for the same hypotheses.

## C04 — `greenCapacity_closedBall` is a computed value that mirrors a Check, and the Check names it

The first Check of §3.2 (line 393) carries the Lean name, and the theorem computes one value. As a target it is a normalisation test rather than a headline. If it is kept as the test that pins `−ΔΦ = δ₀` with no further factor, its docstring could say so, and the name would move from the Check to a bullet of §3.2.

## N01 — Pull-request numbers, links and a library revision stand in the text

Twelve places cite "PR 3027", "PR 3343" or "PR 3488" (lines 53, 105, 284, 1548, 1558, 1586, 1595, 1597, 1601, 1715, 1724, 1734), and seven say "from revision `f98bd9c3c20` on". A reader a year from now cannot use either. Cite the roadmap and its section (PDE §3.2a, NewtonianPotentialAndKelvinTransform §1.2), and state the Tau Ceti contract by declaration and file alone.

## N02 — Layer 10 uses PDE §4.1 without listing it

The Conventions (line 121) transfer the ellipticity hypotheses by "PDE §4.1's adapter"; the `*Needs:*` lines of §§10.1–10.3, the Dependencies of Layer 10 and the contract "From TauCetiRoadmap.PDE" do not list §4.1.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1 superharmonic functions | `Φ`, `n = 2`, ball mean; `Φ/k ↓` | mean of `log` over `B(0,r)` = `log r − 1/2`; limit `u`, `û = 0`, differ at `0` only | agree | none |
| §1.3 local Riesz decomposition | `s = −‖x‖²`, `ℝ³`, `V = B(0,1)` | `μ = 6dx`; potential `3 − ‖x‖²` (mass `8π`, value `2` at `r = 1`); `h_V = −3` | agree | none |
| §2.1 Green function | `n = 3` ball; Lean value for `y ∉ Ω` | kernel constant `(n(n−2)ω_n)⁻¹ = 1/(4π)`; minorant sup `⊤` off `Ω` gives `G = 0` | agree with `ballGreenKernel` | none |
| §2.2 Riesz decomposition | `1 − ‖x‖²`; `μ = Σ 2^k δ_{p_k}` | `−Δ = 2n`; terms `2^k · 4^{−k}/(2π)`; criterion `∫ min(1,G)` argued both ways | agree | none |
| §3.2 capacity, Frostman | ball; disc `D_a`; spheroid `b → a` | `4πr` (`n = 3`); `∫ 4·2πρ/(π√(a²−ρ²)) = 8a`; `4πc/log((a+c)/b) → 4πa` | agree | C04 |
| §3.3 outer capacity (Lean) | compact `K ⊄ Ω`; two unit balls | Lean `greenCapacity Ω K = ⊤` when `K ⊄ Ω`, so open `U ⊄ Ω` drop out; energy `(1 + 1/d)/(8π)` | sound for `A ⊆ Ω` | none |
| §4.2 removable sets | `1 − ‖x‖^{2−n}` on punctured ball; `−Φ` | limit `0` on sphere, negative, unbounded below; no extension | agree | none |
| §4.3 Hausdorff criteria | Cantor set, `C × C`; Lean `n = 2` | `log 2/log 3 ≈ 0.63 < 1`, `1.26 > 1`; `ofReal 0 < dimH K` is README's planar case | agree | none |
| §4.4 Bôcher, plane | `log(1/‖x‖)`; `x₁/‖x‖² + C` | `b = 2π` since `Φ = −(2π)⁻¹ log`; second takes large negative values | agree | none |
| §5.2 PWB method | punctured ball datum; annulus; `Ω = ∅`, `univ` | `εΦ` in upper class gives `H̄ ≤ 0`, `0` in lower; Lean filter `⊥` for bounded frontier | agree | none |
| §5.3 harmonic measure | `n = 2`, disc, `x = 0` | circle average `log⁺‖y‖ = 0`, so `G(0,y) = Φ(y)` | agree | none |
| §6.1 thinness | `A = {x}`; interior point | reduced function `1` at `x`, `0` elsewhere, regularised `0 < 1`; interior gives `1` | agree | none |
| §6.2 barriers (Lean) | `ξ ∈ Ω`; `ξ` exterior; `Ω = ∅` | `IsBarrier` omits `ξ ∈ frontier Ω`; interior minimum `0` impossible; exterior complement is a neighbourhood | true | none |
| §7.1 Wiener's criterion | `c⁰_k`; thorn bounds; spine | `(n−2)σ/(2^{k(n−2)}−1)`, `2π/(k log 2)`; `4π√2·3/8 = 3√2π/2`; `√3π/4 ≥ π/4`; profile `(2/e)√(z(1−z))e^{−(c−1)/(2z)}` | agree; Lean index `k+1 ≥ 1` | none |
| §7.2 Keldysh uniqueness | Check's `λ`, `x = e₁/2` | `min P = (3/4)/((3/2)³·4π) = (2/9)/(4π)` | agree | none |
| §7.2 Keldysh stability | `Ω = ⋃ B(c_j, r_j/2)` in `ℝ³` | Wiener sum `≤ (32π/3)Σ 4^{−j}‖c_j‖`; complement of `Ω` not thin at `0`; limits equal Poisson integrals | "exactly when" false | R01 |
| §7.3 harmonic approximation | annulus, `log‖z‖`; Deny | circle means `0` and `log 2`; Deny Théorème 5 states the same thinness criterion | agree | C01 |
| §8.1 Sobolev capacity | ball in `ℝ³`; plane | `4πr³/3 + 4πr²(1 + 1/r)`; `2π/log(R/r) → 0` | agree | C03 |
| §8.2 Bessel, Riesz capacities | `c_{n,2}`; `n = 3` | `Γ((n−2)/2)/(4π^{n/2}) = 1/((n−2)σ)`; `Γ(1/2)/(4π^{3/2}) = 1/(4π)` | agree | C02 |
| §9.1 quasi-continuity | `log log(e/‖x‖)`; `‖x‖^{−β}` | `2π[1/log(e/r)]₀^{1/2} = 2π/log 2e`; `H¹` iff `2β + 2 < n`; `10πλ^{−1/β} ≤ 10πλ^{−2}` | agree | R02 |
| §9.2 Hedberg, obstacles | ball in ball, `ℝ³` | flux `4πr/(1−r)` = condenser value `4π/(r⁻¹ − 1)`; density `1/(r(1−r))` | agree | none |
| §10.1 Grüter–Widman | constant `A`; `A = I + B`; `q = 3/2` | `Λ^{−n/2}λ^{(n−2)/2}Φ ≤ Φ_A ≤ λ^{−n/2}Λ^{(n−2)/2}Φ`; `‖Aξ‖² = (1 + ‖B‖²)‖ξ‖²` bound; `∫ r⁻¹ = ∞` | agree | R02 |
| §10.2 Littman–Stampacchia–Weinberger | source | Corollary (9.1): regular points coincide; Theorem (7.1): Green functions comparable on compact subsets | supports text | C01 |
| §10.3 measure data | shell `S(0, 1/2)` | `(4π)⁻²·4π ∫_{1/2}^1 r⁻² = (4π)⁻¹` | agree | C01 |
| §11.1 Martin kernel | ball; strip `s → +∞` | `(1 − ‖x‖²)/‖x − ζ‖ⁿ = σ_{n−1}·ballPoissonKernel`; `π⁻¹e^{x−s} sin y sin(Im ζ)`, kernel `e^x sin y` | agree | none |
| §11.3 half-space | inversion about `−e_n`; `n = 2, 3` kernels | image ball `B(−e_n/2, 1/2)`; `∫ P_H = 1`; pinned kernel `2⟪v,x⟫(nω_n)⁻¹‖y−x‖^{−n}` valid at `n = 2` | agree | none |
| §12.1 exterior problem | `K` ball, `n = 3`; `n = 2`; thorn boundary | `c + (a − c)r/‖x‖`; Kelvin `x₃‖x‖⁻³`; `r x₁/‖x‖²` | agree | none |
| §12.2 Phragmén–Lindelöf | cylinder; `Ω = univ`; bounded `Ω` | `c ≥ a/2` for `a ≥ 2`; terms `≥ π/(2(k−1) log 2)`; Kelvin factor `2^{−2k(n−2)}` | agree | none |
| §12.3 non-divergence operators | `a = I + b x̂⊗x̂` | `L‖x‖^γ = γ‖x‖^{γ−2}((1+b)γ + n − 2 − b)`; `b > n − 2` iff `λ/Λ < 1/(n−1)` (Miller) | agree | C01 |

- Downstream use: Wiener's criterion (Summary; `isThinAt_iff_tsum_ne_top`), 6 clauses: arbitrary `A`, `ξ` → `Set`, point; thin → §6.1 `IsThinAt`; outer capacity relative to `B(ξ,1)` → §3.3 `outerGreenCapacity`; ball capacity → §3.2 `greenCapacity`; Green function → §2.1 on `TauCeti.newtonianKernel`; `n ≥ 2` → `hn`.
- Downstream use: regular points (Summary; `tendsto_upperPWB_iff_not_isThinAt`), 5 clauses: bounded open `Ω` → hypotheses; `ξ ∈ ∂Ω` → `frontier`; continuous datum → `C(E, ℝ)`; `H_f` → §5.2 `upperPWB`; thin complement → §6.1.
- Downstream use: Hedberg's theorem (Summary; `mem_H10_iff_quasiContinuous_eq_zero`), 5 clauses: `H¹(ℝⁿ)` → `TauCeti.W1p volume ⊤ 2`; `H¹₀(Ω)` → `TauCeti.W1p0`; inclusion → `TauCeti.W1p0.extendByZeroL`; quasi-continuous → §9.1; quasi-everywhere → §8.1 `sobolevCapacity`.
- Source locators checked against the text: 4 works (Deny; Littman–Stampacchia–Weinberger; Stampacchia; Miller), 9 statements, all supporting the README.
- Library declarations opened at the pins: 24 Mathlib and Tau Ceti names of the supplier contracts, each present in the file named; definitions read for `newtonianKernel`, `ballGreenKernel`, `ballPoissonKernel`, `halfSpaceGreenKernel`, `halfSpacePoissonKernel`, `IsBarrier`, `perronFamily`, `perronSolution`, `SubharmonicOn`, `W1p`, `W1p0`. The six declarations cited after the pin exist at the revision the README names.
- Cross-roadmap citations resolved: PDE §§3.1–3.4, 4.1, 4.2, 5.4, 5.5 on main and §§3.2a, 3.4a at the open revision; NewtonianPotentialAndKelvinTransform §§1.2, 3.1, 4.1 with their three names; StochasticCalculus S6.5.0, S6.5.2; FractalGeometry §3.3 with its converse; Hyperfunctions §2.0a; ConvexAnalysisAndDuality §§6.1, 6.2; ProjectionsSlicesAndKakeya §1.1; ClassicalArithmeticCompletion §§6.18, 6.42, 6.54, 6.56.
- Dependency check: `depcheck: 47 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the roadmap folder.
- Elaboration: the 34 theorems elaborate with `sorry` as the only warning; none closes with `rfl`, `simp` or `infer_instance`; no `set_option`, no sorried data, no `lemma`. The 66 elaborated types were compared with the README statements: no lost binder, generality equal.
- Overlap check: read NewtonianPotentialAndKelvinTransform, PDE (main and its open revision), ProjectionsSlicesAndKakeya, ComplexHessianEquations; nothing shared. The Riesz `s`-capacity of ProjectionsSlicesAndKakeya §1.1 is its own and is compared in Checks; the logarithmic capacities of ArithmeticDynamics, ClassicalArithmeticCompletion and RandomMatrices are different objects.

Source independence: 9 passages compared with 4 sources (two in French), none shared; largest share Armitage–Gardiner, 5 of the 12 chapter locators in the text; its text and contents page were not read, and from its published chapter list the roadmap's order (energy and capacity before polar sets and balayage, function-space capacities and operators added) is not its order.

Research link: Classical potential theory of Wiener (1924), Frostman (1935), Keldysh (1941), Martin (1941) and Choquet (1953–54), as used in elliptic PDE by Littman–Stampacchia–Weinberger (1963), Stampacchia (1965), Hedberg (1972) and Grüter–Widman (1982); rests on the README's references and on the four texts read.

## Not verifiable

- Armitage–Gardiner, Adams–Hedberg, Gardiner, Gilbarg–Trudinger, Carleson, Landis: books behind a paywall; cited by chapter only, so §§2.2, 5.1, 6.2, 7.1, 8.2, 9.1, 9.2, 11.2 of the sample were checked by computation, not against the text.
- Grüter–Widman (§10.1): the DOI resolves only to a paywalled page; the statement was checked from the mathematics and the probe above.
- Martin (§11.1) and Walsh (§7.3): the journal's host refused the request. Kilpeläinen (§9.1): the journal's site is in no known licence class. Axler–Bourdon–Ramey (§11.3): fetched from an author's page, no text could be extracted.
- Keldysh (1941), Brelot (1939), Wiener (1924), Frostman (1935): not located in an open repository; R01 rests on the example and on the README's own limit formula, not on Keldysh's text.
- §§1.1, 2.1, 4.2, 4.4, 5.3, 6.1, 8.1 of the sample cite no source; there was no locator to open.

Automatic checks set aside as false positives: three Tau Ceti names reported as occurring nowhere (the Choquet capacity structure and its two theorems) exist in Tau Ceti at the later revision the README names; they are absent only at the pin, as the README says.

## Source issues

- none

## For the human reviewers

- Layer 1 rests on PDE §3.2a and §3.4a, which exist only at the head of the open revision #3027 of the PDE roadmap, and Layers 1, 4, 11, 12 on the new roadmap of #3343; the description names both.
- `TauCetiRoadmap/CapacityAndFinePotentialTheory/README.md` line 1610 names the public formalisation lean-CKMA (Apache-2.0 header). Its `Capacity.lean` at `a3d5c53` shares one name, `newtonianPotential`, with a different type; the other names and statements differ.
- Not tested: Armitage–Gardiner, the source with the largest share of the locators, was not read (paywalled); wording and arrangement were not compared with its text. The description states that no locator was checked against a source.
