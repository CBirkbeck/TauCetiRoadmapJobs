# Review of ClassicalCalculusOfVariations (pull request #3557 at 288a746)

**Verdict:** accepted

**Summary.** Accepted: the restatement on Tau Ceti's action `TauCeti.lagrangianAction` and its piecewise `C¹` predicate changes no result, and a fresh pass over the twelve statements, their routes, every Check and the new equivalence between `TauCeti.IsPiecewiseC1On` and `IsC1OnPartition` found no false statement, missing hypothesis or unsupported step. There is one small correction, carried over from the last review (the pointwise Euler–Lagrange equation is stated only for weak minima, although its route proves it for every extremal), and four format notes, none blocking. Four points are left for the human reviewers: the classical scope with one textbook source, a second source that could not be read, the outside Lean repositories named as prior work, and the preliminary copy the page numbers refer to.

## C01 — The pointwise Euler–Lagrange equation is stated only for weak minima, although the route of 1.3 proves it for every extremal

The second conclusion of 1.3 is derived from `IsExtremal` alone: "`L_z(t, y(t), y′(t)) = c + ∫ₐᵗ L_y` holds on a neighbourhood of `x`, and the right side has derivative `L_y(x, y(x), y′(x))`" (route of 1.3, lines 216–219). A reader who has an extremal but no minimum cannot quote it: the extremal in the hypothesis of 2.5, a stationary curve obtained from 1.2, or the comparison the Scope itself makes at lines 711–713 between "the second conclusion of 1.3" and Tau Ceti's `TauCeti.isActionStationary_iff_eulerLagrange`, which is a statement about stationary curves, not minima. The passage from the integrated to the differentiated equation is then owned by no target.

The statement with `IsExtremal L a b y` in place of the weak minimum, under the hypotheses of 1.2 without `a ≤ b`, elaborates against this head's definitions (appended to a copy of `Suggested.lean`; `sorry` is the only warning):

```lean
theorem hasDerivAt_partialZ_of_isExtremal {L : ℝ → E × E → ℝ} {a b : ℝ} {y : ℝ → E}
    {U : Set (ℝ × E × E)} (hU : IsOpen U) (hL : ContDiffOn ℝ 1 (uncurry L) U)
    (hyU : ∀ x ∈ Icc a b, (x, y x, deriv y x) ∈ U) (hy : ContDiff ℝ 1 y)
    (hext : IsExtremal L a b y) :
    ∀ x ∈ Ioo a b,
      HasDerivAt (fun t => partialZ L t (y t) (deriv y t)) (partialY L x (y x) (deriv y x)) x
```

The smallest change would be one sentence in 1.2 or 1.3 saying that this conclusion holds for every extremal whose jets lie in `U`, so that 1.3 reads as its corollary; the Lean file need not change. (Tau Ceti's `ContinuousOn.contDiffOn_one_Icc_of_integral_deriv_smul_add_eq_zero`, in the file of the du Bois-Reymond lemma, is the closed-interval form of the same step: it makes `L_z` along `y` of class `C¹` on `[a, b]` when the first variation vanishes.)

## N01 — The module docstring of `Suggested.lean` still opens with "It states every numbered target of the README"

It goes on to name the eight headlines and to call the other four theorems steps of their routes, which is the information wanted; the opening sentence could say that the file states the headline theorems and the four steps (1.1, 2.1, 2.3, 2.4) they rest on.

## N02 — Five `*Needs:*` lines omit a declaration or section their route uses

1.2 uses `ContDiffOn.continuousOn_fderiv_of_isOpen` (continuity of `A`, `B` "as in 1.1"); 2.1 and 3.1 use `IsCompact.exists_thickening_subset_open` (the radius `r` "as in 1.1"); 2.4 uses the continuity of `P` and `Q` from the Reduction step of 2.3 and, for the initial conditions at `t = a`, Tau Ceti's `TauCeti.dysonSeriesLeft_zero`. Each is a pinned declaration or an earlier section, so nothing is unowned; listing them would let each `*Needs:*` line be read alone.

## N03 — The boundaries do not name EllipticSystemsAndElasticity, which names this roadmap

EllipticSystemsAndElasticity (on main) §1.2 states Hadamard's necessary condition for `C¹` maps and says, in its own boundaries, that 2.2 here implies its case `d = 1` for a Lagrangian `F(y′)`. A bullet under "Boundaries with other roadmaps" saying the same from this side (2.2 is for curves, Lagrangians `L(x, y, z)` and weak local minima on the closed interval; §1.2 there is for maps on open sets of `ℝᵈ` and integrands `F(∇u)`) would let a reader of either roadmap find the other.

## N04 — The open roadmap GeometricalOpticsAndPerfectImaging still uses the declarations this head deleted

That roadmap (pull request #4684) cites 1.3 here and copies "verbatim" an `actionIntegral` for Lagrangians `ℝ → E → E → ℝ`, with regularity on `onJets`; this head has neither (the action is `TauCeti.lagrangianAction`, the Lagrangian `ℝ → E × E → ℝ`, regularity is asked of `Function.uncurry L`). Nothing here needs to change; its Fermat principle (1.1 there) has to be restated on this head's shape before it can quote 1.3.

## Verified sound

The last review's remarks at this head (it had no findings):

- C01 (pointwise Euler–Lagrange equation only for weak minima): not taken up; "then `y` is an extremal, and for every `x ∈ (a, b)` the function `t ↦ L_z(t, y(t), y′(t))` has derivative" still stands under the weak minimum alone. Raised again as C01.
- N01 (docstring): not taken up (N01). N02 (`*Needs:*` lines): not taken up (N02).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 first variation | `E = ℝ²` Check on `[0, 1.3]`, `[1.3, 0]`, `[0.7, 0.7]`; `L = |z|` | Simpson `10.6191934`, central difference `10.6191934`; reversed `−10.6191934`; `0 = 0`; `J(αη) = 2|α|` | true | none |
| 1.2 iff extremal | `a = b`; `a = 1, b = 0`; `y = (eˣ, eˣ)`; `y = (x, 0)`; length | `c = B(a)`; `∫₁⁰ 2x(1 − 2x) = 1/3`; `L_z − ∫L_y = (1, 1)`; `∫(x² − x³) = 1/12`; `z/√(1+‖z‖²)` injective | true; `a ≤ b` needed | none |
| 1.3 weak min ⇒ extremal | `a > b`; `L = y z²`; competitor `(x, −0.05x(1−x))` | `Icc`, `Ioo` empty; `π²α³·2/(3π) = 2πα³/3`; `0.5 + 0.000417 − 0.004167 = 0.49625` | true | C01 |
| 1.4 multiplier rule | `a > b`; `a = b`; abnormal `M = √(1+z²)`, `L = y`; `ℝ²` variant; normal case | `(1, 0)` works; extremal condition at one point; `0 = c + μx` forces `μ = 0`; `(μ, 3μ)x + c = 0`; `y₁″ = −6 = λ` | true | none |
| 2.1 second variation | `E = ℝ²` Check on `[0, 1.1]`, `[1.1, 0]` | Simpson `2.6562414`, second difference `2.6562419`; reversed `−2.6562414`; mixed terms once: `4.3736347` | true | none |
| 2.2 Legendre | `a = b`, `L = −z²`; `e = (1, −1)`; bump `(1−s²)²` | actions `0`, `L_zz = −2`; `2 + 2 − 6 = −2`, action `−∫β′²`; `δ²J(η_ε) = ε(R(x̄)k + o(1))`; eigenvalues `1, 3` | true; `a < b` needed | none |
| 2.3 coercivity | `a = b`; `L = z² − y²`, `T = 2` | `0 ≤ 0`; `(Pv′η²/v)′ = Qη² + 2Pgηη′ − Pg²η²`; `(η/v)′ = f/v`; `K = 2 + 2G²(V/m)²(b−a)²`; best constant `2(1 − 4/π²) = 1.189 > 0` | true | none |
| 2.4 positive solution | `b ≤ a`; `L = z² − y²`; restriction to `[a, c]` | `v = 1`; `h = sin(x)/2`, zeros `π, 2π`; `v ≥ min(ε/2, m − εK)`; initial value from `dysonSeriesLeft_zero` | true | N02 |
| 2.5 Jacobi | `a ≥ b`; `T = π`, `T > π`; `L = z²(1 − z²)` | vacuous; `J(α sin) = 0`; `α²(π² − T²)/(2T) < 0`; `G″ ≥ (c₀ − θ(1 + (b−a)²))∫η′² = (c₀/2)∫η′²` | true | none |
| 3.1 broken extremal | `n = 0`; Example 3.1 curve; corner junk of `deriv` | no open piece; `L_z = 2y²(z−1) = 0`, `L_y = 0` on both pieces, `c = 0`; corners: measure `0` | true | none |
| 3.2 Weierstrass | `y²(z−1)²`; `ℝ²` Check; `‖z‖²(1 − ‖z‖²)`, `w = (2, 0)` | excess `y²(w−z)²`; `(‖w‖²−1)²` with `L_z = (1, 2)`; `4(1−4) = −12`; `∫((d−x)L_y(u) − L_z(u)) = −(d−x̄)L_z(x̄)(u)` | true | none |
| 3.3 corner conditions | Example 3.1 at `0`; `ℝ²` Check; `L = z³`, slopes `∓1` | `y²(z−1)(z+1) = 0`; `(1, 2)` and `0` both sides; `L_z = 3` both, `2p³ = ∓2`; `(w−1)²(w+2) = −16` at `−3` | true | none |
| Conventions: `TauCeti.IsPiecewiseC1On z a b` iff some `IsC1OnPartition z t`, `a ≤ b` | `a = b`; `a < b` both directions; `[c, d]` with `c ≥ d` | `uIcc a a = {a}`, `C¹` on a singleton always (proved in scratch); `n = 0` always; last `t_i ≤ c` gives `d ≤ t_{i+1}`; statement elaborates | as README says | none |
| Definitions (`IsExtremal`, `IsConjugatePoint`, `IsStrongLocalMin`, `partialY`, `partialZ`) | `a > b`; `a = b`; unfolded against Tau Ceti's Euler–Lagrange equation | `Icc` empty; `partialZ L t (y t) (y′ t)` is `fderiv ℝ (fun u ↦ L t (y t, u)) (y′ t)`, Tau Ceti's momentum | as README says | none |
| Scope: 1.1 for `C²` data from `TauCeti.hasDerivAt_lagrangianAction` | `Q s t = y t + s η t` | integrand `fderiv ℝ (L t) (y, y′) (η, η′) = L_y(η) + L_z(η′)`; hypotheses `C²` family, `L` `C¹` at the jets | as README says | none |
| Layer 1 example | semicircle `R = 2, x₀ = 1`; parabola `1 − x²/2` | residual `d/dx L_z − L_y` at `0.5`: `−2·10⁻⁹`; parabola `0.350` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary; Scope, boundaries | SymplecticGeometry/IntegrableSystems §3.2 | yes, on main | yes: first variation for smooth variations with endpoint term, `C²` curves stationary iff Euler–Lagrange | boundary, not a supplier |
| Summary; Scope, boundaries | OptimalControlAndHamiltonJacobi Layer 6 | yes, on main | yes: Pontryagin's principle, fixed time, free final state, measurable controls | boundary |
| Scope, boundaries | RiemannianGeometry R3 | yes, on main | yes: conjugate points, no conjugate point in `(a, b]` strictly locally minimizing | boundary |
| Scope, boundaries | VariationalMethods; LocalVariationalFieldTheory | yes, on main | yes: direct method on reflexive spaces; jets, Euler operator, Noether | boundary |
| Scope, boundaries | RegularSturmLiouvilleProblems | yes, open head | yes: `−(p u′)′ + q u = λ r u`, Prüfer angle, oscillation, comparison, expansion | boundary; no `*Needs:*` line cites a roadmap |

- Downstream use: Jacobi's sufficient condition (2.5; Summary), 5 clauses: `C³` on open jets → `Function.uncurry`, Mathlib `ContDiffOn`; `C²` extremal → `IsExtremal`; `P > 0` → `accessoryP`; no conjugate point in `(a, b]` → `IsConjugatePoint`; strict weak minimum → `IsStrictWeakLocalMin` on `TauCeti.lagrangianAction`. All in `Suggested.lean`.
- Downstream use: Weierstrass and corner conditions (3.2, 3.3; Summary), 5 clauses: `C¹` on `V × E` → `ContDiffOn` on `{p | (p.1, p.2.1) ∈ V}`; partition → `IsC1OnPartition`; strong minimum → `IsStrongLocalMin` over `TauCeti.IsPiecewiseC1On`; excess → `excess`; one-sided slopes → Mathlib `derivWithin`. All in `Suggested.lean`.
- Downstream use: Euler–Lagrange equation at a weak minimum, as GeometricalOpticsAndPerfectImaging 1.1 (open) uses it, 4 clauses: `C¹` on open `U` of jets → `ContDiffOn`; weak minimum → `IsWeakLocalMin`; extremal → `IsExtremal`; pointwise derivative on `(a, b)` → second conclusion of 1.3 (for extremals without a minimum: route only, C01; that statement elaborates).
- Source locators checked against the text: the 12 sampled targets and the locators of the Checks, Scope and References, 30 in all (Liberzon2012 lines 1338–1345, 1387–1405, 1503–1509, 1526–1534, 1563–1586, 1602–1605, 2040–2058, 2179–2240, 2300–2320, 2376–2400, 2417–2436, 2460–2496, 2497–2548, 2645–2676, 2790–2822, 2850, 2903, 2930–2958); printed pages are the file's pages minus 10; all agree.
- Library declarations opened at the pins: the 24 Mathlib names of the `*Needs:*` lines, each present in the file the README gives, 5 read with their hypotheses; Tau Ceti: `lagrangianAction` (`Geometry/Symplectic/Hamiltonian/LagrangianAction.lean:122`), `hasDerivAt_lagrangianAction` (`:233`), `isActionStationary_iff_eulerLagrange` (`:534`), `IsPiecewiseC1On` and `.of_breakpoints` (`Analysis/Calculus/ContDiff/PiecewiseC1On.lean:100`, `:133`), the two du Bois-Reymond lemmas (`Analysis/Distribution/DuBoisReymond.lean:154`, `:382`), `hasDerivAt_dysonSeriesLeft_apply` (`Analysis/ODE/DysonSeries.lean:657`). Signatures as the README describes; no Tau Ceti file states a second variation, Legendre, Jacobi, Weierstrass or corner condition.
- Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (12). One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`) on a copy: 0 of 12 close. The 27 elaborated signatures compared with the README statements: no hypothesis lost, generality equal.
- Automatic checks: all passed. No change outside the roadmap folder. Title and description agree with the head (new roadmap, 12 theorems, 15 definitions, two Tau Ceti modules, no roadmap supplier).
- Overlap check: read GeometricalOpticsAndPerfectImaging, RegularSturmLiouvilleProblems, OptimalControlAndHamiltonJacobi, NonlinearProgrammingOptimality, EllipticSystemsAndElasticity; nothing shared (GeometricalOpticsAndPerfectImaging consumes 1.3, N04; EllipticSystemsAndElasticity §1.2 is the multidimensional Hadamard condition and assigns 2.2 to this roadmap, N03). Searches by object (Euler–Lagrange equation, du Bois-Reymond form, second variation, accessory equation, conjugate point, excess function, corner conditions, isoperimetric multiplier) over main and the open heads found no second owner; among the open pull requests whose files were given, none touches these objects.

Source independence: 14 passages compared with 1 source, none shared beyond formula (3.6) and two marked quotations of six and three words; largest share Liberzon2012, 25 of 26 locators; contents compared with Liberzon2012: independent (Layer 1 ↔ §2.3.1, §2.3.3, §2.5.1 without §2.3.4–§2.4; Layer 2 ↔ §2.6 split along the roadmap's own proof; Layer 3 ↔ §3.1 reordered; Layer 1 before Layer 2 is forced by the `*Needs:*` lines of 2.2 and 2.5). The second source (Loewen) could not be read.

Research link: none found. The README links 3.2–3.3 to Pontryagin's principle (OptimalControlAndHamiltonJacobi Layer 6) and Layer 1 to Tau Ceti's Hamilton's principle; Liberzon 2012, §3.1, presents the Weierstrass condition as the step toward the maximum principle. Both rest on the README and the source, not on a research paper.

## Not verifiable

- P. D. Loewen, *IV. The Second Variation* (Theorem B.2, p. 3), listed in the References: the sources service refused the address as not shown to be the author's own page; nothing in the layers depends on it.
- The "Prior formalization" paragraph (physlib, PDEAtlas, lean-CKMA, LeanPool, atlas-lean: files, declarations, what each proves): the outside repositories were not opened.
- The page numbers of the published Princeton edition: only the author's preliminary copy of August 9, 2011 was read; the README says its pages are that copy's.

## Source issues

- none

## For the human reviewers

- Scope: the headline theorems are classical (Legendre 1786, Jacobi 1837, Weierstrass 1879, as dated in Liberzon2012 pp. 50, 51, 64); every locator in the layers points to one textbook, and the README names no research result that uses them.
- Licence: the second source in the References (Loewen, UBC Math 402 lecture notes, dated 2026) is unpublished and could not be read through the sources service; it is cited once, for Legendre's condition.
- Licence: the "Prior formalization" paragraph (README, Scope and ownership) says nothing is taken from five public Lean repositories; they were not opened, so `Suggested.lean` was not compared with them.
- Not tested beyond one text: 25 of 26 locators point to the author's preliminary copy on his own page (Liberzon2012); the published edition's numbering was not compared.
