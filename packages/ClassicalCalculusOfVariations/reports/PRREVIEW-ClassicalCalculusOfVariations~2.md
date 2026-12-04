# Review of ClassicalCalculusOfVariations (pull request #3557 at 3c77c15)

**Verdict:** accepted

**Summary.** Accepted: the earlier finding (everything fixed to one real unknown) is repaired, and a fresh pass over all twelve statements, their routes and every Check, now for curves in a normed space and Lagrangians regular on an open set of jets, found no false statement, missing hypothesis or unsupported step. There is one small correction (the pointwise Euler–Lagrange equation is stated only for weak minima, although the route proves it for every extremal) and two format notes, none blocking. Three points are left for the human reviewers: the classical scope with one textbook source, a second source that could not be read, and the outside Lean repositories named as prior work.

## C01 — The pointwise Euler–Lagrange equation is stated only for weak minima, although the route of 1.3 proves it for every extremal

The second conclusion of 1.3 (for `x ∈ (a, b)`, `t ↦ L_z(t, y(t), y′(t))` has derivative `L_y(x, y(x), y′(x))` at `x`) is derived in the route from `IsExtremal` alone: "`L_z(t, y(t), y′(t)) = c + ∫ₐᵗ L_y` holds on a neighbourhood of `x`" and the right side is differentiated (README, route of 1.3, lines 202–205). As stated, a reader who has an extremal but no minimum cannot quote it: the extremal in the hypothesis of 2.5, a stationary curve obtained from 1.2, or the chart case of SymplecticGeometry/IntegrableSystems §3.2, which is phrased with the differentiated equations `d/dt(∂L/∂v) = ∂L/∂q` and which the Summary names as a use of 1.1–1.2. The link between the integrated form and the differentiated one is then owned by no target.

The statement with `IsExtremal L a b y` in place of the weak minimum, under the hypotheses of 1.2 without `a ≤ b`, elaborates against the file's definitions (I wrote it after the last declaration of a copy of `Suggested.lean`; `sorry` is the only warning):

```lean
theorem hasDerivAt_partialZ_of_isExtremal {L : ℝ → E → E → ℝ} {a b : ℝ} {y : ℝ → E}
    {U : Set (ℝ × E × E)} (hU : IsOpen U) (hL : ContDiffOn ℝ 1 (onJets L) U)
    (hyU : ∀ x ∈ Icc a b, (x, y x, deriv y x) ∈ U) (hy : ContDiff ℝ 1 y)
    (hext : IsExtremal L a b y) :
    ∀ x ∈ Ioo a b,
      HasDerivAt (fun t => partialZ L t (y t) (deriv y t)) (partialY L x (y x) (deriv y x)) x
```

The smallest change would be one sentence in 1.2 or 1.3 saying that this conclusion holds for every extremal whose jets lie in `U` (with the converse by the fundamental theorem of calculus where `L_z` along `y` is continuous on `[a, b]`), so that 1.3 reads as its corollary. The Lean file need not change.

## N01 — The module docstring of `Suggested.lean` still says the file "states every numbered target of the README"

It now names the eight headlines and calls the other four theorems steps of their routes, which is the information wanted; the opening sentence could say that the file states the headline theorems and four steps (1.1, 2.1, 2.3, 2.4) they rest on.

## N02 — Four `*Needs:*` lines omit a declaration or section their route cites by "as in"

1.2 uses `ContDiffOn.continuousOn_fderiv_of_isOpen` (continuity of `A`, `B` "as in 1.1"); 2.1 and 3.1 use `IsCompact.exists_thickening_subset_open` (the radius `r` "as in 1.1"); 2.4 uses the continuity of `P` and `Q` from the Reduction step of 2.3. Each is a pinned declaration or an earlier section, so nothing is unowned; listing them would let an implementer read each `*Needs:*` line alone.

## Verified sound

Earlier findings at this head:

- R01 (one real unknown): repaired. The file opens `variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]`, and 1.1–1.4, 2.1, 2.2, 3.1–3.3 are for `L : ℝ → E → E → ℝ`; 2.3–2.5 keep `E = ℝ` on the general definitions, and the scope paragraph "Jacobi's condition for several unknowns is not treated" says what the vector case needs (I rederived its accessory equation, below).
- C01 (one source, "follows"): repaired. "The statements are located in Liberzon, Chapter 2 and §3.1" stands in the References; a second source is listed (not readable, see below).
- C02 (regularity on all of `ℝ³`): repaired. Every theorem takes `ContDiffOn` on an open set of jets (`U`, or `{p | (p.1, p.2.1) ∈ V}` in Layer 3).
- C03 (no use named): repaired. The Summary's last paragraph names IntegrableSystems §3.2 and OptimalControlAndHamiltonJacobi Layer 6; C01 above bears on the first.
- N01: partly (N01 above). N02: repaired (both declarations are under "From Mathlib"). N03: repaired (domination on the ball `‖α‖ < r`, strict differentiability at `0` from `hasStrictFDerivAt_of_hasFDerivAt_of_continuousAt`).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 first variation | `E = ℝ²` Check on `[0, 1.3]`, `[1.3, 0]`, `[0.7, 0.7]`; `L = |z|` | Simpson: `δJ = 10.6191934`, central difference `10.6191901`; reversed `−10.61919`; degenerate `0 = 0`; `J(αη) = 2|α|` | true | none |
| 1.2 iff extremal | `a = b`; `a = 1, b = 0`; `y = (eˣ, eˣ)`; `y = (x, 0)`; length | `c = B(a)`; `∫₁⁰ 2x(1−2x) = 1/3 ≠ 0`; `L_z − ∫L_y = (1, 1)`; `∫(x² − x³) = 1/12`; `z/√(1+‖z‖²)` injective | true; `a ≤ b` needed | none |
| 1.3 weak min ⇒ extremal | `a > b`; `L = y z²`; competitor `(x, −0.05x(1−x))` | `Icc`, `Ioo` empty; `J(αη) = 2πα³/3`; `0.5 + 0.000417 − 0.004167 = 0.49625` | true | C01 |
| 1.4 multiplier rule | `a > b`; `a = b`; abnormal `M = √(1+z²)`, `L = y`; `ℝ²` variant; normal case | `(1, 0)` works; `(0, 1)` with `c = M_z(a)`; `0 = c + μx` forces `μ = 0`; `(μ, 3μ)x + c = 0`; `y₁″ = −6 = λ` | true | none |
| 2.1 second variation | `E = ℝ²` Check on `[0, 1.1]`, `[1.1, 0]` | Simpson `2.6562414`, second difference `2.65629`; reversed `−2.65624`; mixed terms counted once: `4.37363` | true; factor as in Lean | none |
| 2.2 Legendre | `a = b`, `L = −z²`; `e = (1, −1)`; bump `φ = (1−s²)²` | actions `0`, `L_zz = −2`; `2 + 2 − 6 = −2`, action `−∫β′²`; `δ²J(η_ε) = ε(R(x̄)k + o(1))`; eigenvalues `1, 3` | true; `a < b` needed | none |
| 2.3 coercivity | `a = b`; `L = z² − y²`, `v = cos(x − T/2)` | `0 ≤ 0`; `(Pv′η²/v)′ = Qη² + 2Pgηη′ − Pg²η²`; `(η/v)′ = f/v`; `K = 2 + 2G²(V/m)²(b−a)²`; `(2v′)′ = −2v` | true | none |
| 2.4 positive solution | `b ≤ a`; `L = z² − y²`; restriction to `[a, c]` | `v = 1`, derivative within `{a}` holds for any value; `h = sin(x)/2`, zeros `π, 2π`; `v ≥ min(ε/2, m − εK)` | true | N02 |
| 2.5 Jacobi | `a ≥ b`; `T < π`, `T = π`, `T > π`; `L = z²(1 − z²)` | vacuous; `J(α sin) = 0`; `α²(π² − T²)/(2T) < 0`; `G″ ≥ (c₀ − θ(1 + (b−a)²))∫η′² = (c₀/2)∫η′²`; `P = 2`, `Q = 0` | true | none |
| 3.1 broken extremal | `n = 0`; Example 3.1 curve; corner junk of `deriv` | no open piece; `L_z = 2y²(z−1) = 0`, `L_y = 0` on both pieces, `c = 0`; corners finite, measure `0` | true | N02 |
| 3.2 Weierstrass | `y²(z−1)²`; `ℝ²` Check; `‖z‖²(1 − ‖z‖²)`, `w = (2, 0)` | excess `y²(w−z)²`; `(‖w‖²−1)²` with `L_z = (1, 2)`; `4(1−4) = −12`; `∫((d−x)L_y(u) − L_z(u)) = −(d−x̄)L_z(x̄)(u)` | true | none |
| 3.3 corner conditions | Example 3.1 at `0`; `ℝ²` Check; `L = z³`, slopes `∓1` | `L_z = 0`, `y²(z−1)(z+1) = 0`; `(1, 2)` and `0` both sides; `L_z = 3` both, `2p³ = ∓2`; `(w−1)²(w+2) = −16` at `−3` | true | none |
| Definitions (`IsExtremal`, `IsConjugatePoint`, `IsPiecewiseC1On`, `IsStrongLocalMin`) | `a > b`; `n = 0`; non-integrable competitor; dual of incomplete `E` | `Icc` empty; `a = b`; junk integral `0` only weakens a hypothesis, routes use integrable competitors; `StrongDual ℝ E` complete | as README says | none |
| Scope: accessory equation for `ℝⁿ` | integrand `η′ᵀPη′ + 2η′ᵀCη + ηᵀRη` | `∂/∂η′ = 2(Pη′ + Cη)`, `∂/∂η = 2(Cᵀη′ + Rη)`; `C` symmetric gives `(Pη′)′ = (R − C′)η` | as README says | none |
| Layer 1 example | semicircle `R = 2, x₀ = 1`; parabola `1 − x²/2` | residual `d/dx L_z − L_y`: `−2·10⁻⁹`, `−2·10⁻⁹`; parabola `0.350` at `x = 0.5` | true | none |

- Downstream use: Jacobi's sufficient condition (2.5; Summary), 5 clauses: `C³` on open jets → `onJets`, Mathlib `ContDiffOn`; `C²` extremal → `IsExtremal`; `P > 0` → `accessoryP`; no conjugate point in `(a, b]` → `IsConjugatePoint`; strict weak minimum → `IsStrictWeakLocalMin`. All in `Suggested.lean`.
- Downstream use: Weierstrass and corner conditions (3.2, 3.3; Summary, bridge to OptimalControlAndHamiltonJacobi Layer 6), 5 clauses: `C¹` on `V × E` → `onJets`; partition → `IsC1OnPartition`; strong minimum → `IsStrongLocalMin`; excess → `excess`; one-sided slopes → Mathlib `derivWithin`. All in `Suggested.lean`.
- Downstream use: stationarity iff Euler–Lagrange in a chart (IntegrableSystems §3.2; Summary), 4 clauses: action and variation → `actionIntegral`, 1.1; stationarity for fixed-endpoint variations → `firstVariation`, 1.2; integrated equation → `IsExtremal`, 1.2; differentiated equation → route of 1.3 only (C01; the statement there elaborates).
- Source locators checked against the text: 12 of 12 sampled targets and the locators of the Conventions, Checks, Scope and References (Liberzon2012 lines 1338–1345, 1387–1405, 1503–1509, 1526–1532, 1563–1584, 1602–1605, 2040–2058, 2085–2097, 2197–2239, 2304–2320, 2356–2386, 2417–2548, 2645–2675, 2789, 2818–2819, 2850, 2903, 2950–2958); pages as printed (offset 10 from the file's pages); all agree.
- Library declarations opened at the pins: 24 Mathlib names of the `*Needs:*` lines and supplier contracts, each present in the file the README gives (`intermediate_value_Icc` in `Mathlib/Topology/Order/IntermediateValue.lean`); 3 Tau Ceti names in `TauCeti/Analysis/Distribution/DuBoisReymond.lean` and `TauCeti/Analysis/ODE/DysonSeries.lean`, with the signatures the README describes (`F` complete, `∫ x, deriv ψ x • f x = 0`; `M : ℝ → X →L[ℝ] X` continuous).
- Cross-roadmap citations resolved: VariationalMethods, SymplecticGeometry/IntegrableSystems §3.2 and Layer 3, LocalVariationalFieldTheory, OptimalControlAndHamiltonJacobi Layer 6, RiemannianGeometry R3 on main; RegularSturmLiouvilleProblems at its open head. Each says what the README reports; none is a supplier.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (12). One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded) on a separate copy: 0 of 12 close. Elaborated signatures compared with the README statements: `onJets` drops the norm instances it does not use; no hypothesis lost, generality equal.
- Automatic checks: all passed. No change outside the roadmap folder. Title and description agree with the head (new roadmap, 12 theorems, 18 definitions, no roadmap supplier).
- Overlap check: read OptimalControlAndHamiltonJacobi, NonlinearProgrammingOptimality, HamiltonJacobiAndConservationLaws, RegularSturmLiouvilleProblems; nothing shared. Searches by object (Euler–Lagrange equation, second variation, accessory equation, conjugate point, excess function, corner conditions, du Bois-Reymond, isoperimetric multiplier) over main and the open heads found no second owner; among the open pull requests whose files were given, none touches these objects.

Source independence: 12 passages compared with 1 source, none shared beyond formula (3.6) and two marked quotations of six and three words; largest share Liberzon2012, 25 of 26 locators; contents compared with Liberzon2012: independent (Layer 1 ↔ §2.3.1, §2.3.3, §2.5.1 without §2.3.4–§2.4; Layer 2 ↔ §2.6 split along the roadmap's own proof; Layer 3 ↔ §3.1 reordered; Layer 1 before Layer 2 is forced by the `*Needs:*` lines of 2.2 and 2.5). The second source (Loewen) could not be read.

Research link: none found. The README links 3.2–3.3 to Pontryagin's principle (OptimalControlAndHamiltonJacobi Layer 6) and 1.1–1.2 to IntegrableSystems §3.2; Liberzon 2012, §3.1, presents the Weierstrass condition as the step toward the maximum principle. Both rest on the README and the source, not on a research paper.

## Not verifiable

- P. D. Loewen, *IV. The Second Variation* (Theorem B.2, p. 3), listed in the References: the sources service refused the address as not shown to be the author's own page; nothing in the layers depends on it.
- The "Prior formalization" paragraph (physlib, PDEAtlas, lean-CKMA, LeanPool, atlas-lean: files, declarations, what each proves): the outside repositories were not opened.
- The page numbers of the published Princeton edition: only the author's preliminary copy of August 9, 2011 was read; the README says its pages are that copy's.

## Source issues

- none

## For the human reviewers

- Scope: the headline theorems are classical (Legendre 1786, Jacobi 1837, Weierstrass 1879, as dated in Liberzon2012 pp. 50, 51, 64); every locator in the layers points to one textbook, and the README names no research result that uses them.
- Licence: the second source in the References (Loewen, UBC Math 402 lecture notes, dated 2026) is unpublished and could not be read through the sources service; it is cited once, for Legendre's condition, and is absent from the sources manifest.
- Licence: the "Prior formalization" paragraph (README, Scope and ownership) says nothing is taken from five public Lean repositories; they were not opened, so `Suggested.lean` was not compared with them.
- Not tested beyond one text: 25 of 26 locators point to the author's preliminary copy on his own page (Liberzon2012); the published edition's numbering was not compared.
