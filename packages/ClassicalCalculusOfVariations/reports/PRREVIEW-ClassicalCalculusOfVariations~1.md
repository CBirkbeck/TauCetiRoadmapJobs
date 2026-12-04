# Review of ClassicalCalculusOfVariations (pull request #3557 at 5813bb6)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason of generality: every definition and theorem is fixed to one real unknown (`L : ℝ → ℝ → ℝ → ℝ`), although the cited source states the Euler–Lagrange and Legendre conditions for several unknowns and the suppliers the routes use are already vector-valued. The mathematics as stated was recomputed and no false statement, Check or route step was found; all twelve sampled locators agree with Liberzon's text. There are three small corrections and three format notes, none blocking. Two questions are left for the human reviewers (a single textbook source; the classical scope).

## R01 (P2) — The whole roadmap is stated for one real unknown, below what its source states and what its suppliers already give, so the definitions would have to be replaced to treat curves in `ℝⁿ`

Every carrier in `Suggested.lean` is `L : ℝ → ℝ → ℝ → ℝ` with curves `ℝ → ℝ` (`onJets`, `partialY`, `partialZ`, `actionIntegral`, `IsExtremal`, `IsWeakLocalMin`, `IsStrongLocalMin`, lines 23–62 and 193–210), and the scope section says "Everything is for one unknown real function of one real variable" (README line 547). A reader who needs the Euler–Lagrange equation for a mechanical system with two coordinates, or the chart form of the first-variation formula that SymplecticGeometry/IntegrableSystems §3.2 on main asks for (curves in a manifold `Q`, `L(t, q, v)`), cannot use any statement here, and a later extension could not build on these definitions: it would restate all eighteen with a new carrier. The project plans general libraries, and a statement is not narrowed below what its sources support.

How I know the general form is within reach. The source states the vector case: the Euler–Lagrange equation componentwise for `n` unknowns ((2.21), p. 32; Liberzon2012 line 1532), Legendre's condition as positive semidefiniteness of the matrix `L_{y′y′}` (p. 50; line 2319), the excess function in a form "written to suggest multiple degrees of freedom" (p. 61; line 2819), and the matrix accessory equation `Q V = (P V′)′` with conjugate points where `V` becomes singular (p. 54; lines 2537–2548). The suppliers are already at that generality: Tau Ceti's `ContinuousOn.exists_eqOn_const_Ioo_of_integral_deriv_smul_eq_zero` and `MeasureTheory.LocallyIntegrableOn.exists_ae_eq_const_Ioo_of_integral_deriv_smul_eq_zero` are stated for `f : ℝ → F` with `F` a complete real normed space (`TauCeti/Analysis/Distribution/DuBoisReymond.lean`), Mathlib's `intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le` takes values in a normed space, and `TauCeti.hasDerivAt_dysonSeriesLeft_apply` is for `M : ℝ → X →L[ℝ] X`. I went through the routes of 1.1–1.4, 2.1, 2.2 and 3.1–3.3 with `y : ℝ → E`, `E` a finite-dimensional real normed space, `L_y` and `L_z` the partial Fréchet derivatives with values in the dual: each step goes through unchanged (in 1.2 the du Bois-Reymond lemma is applied to the dual-valued `B − F`; in 2.2 the bump is `ε φ((x − x̄)/ε) e` and gives `L_zz(e, e) ≥ 0`; in 3.2 the slope `w` ranges over `E`; in 3.3 the two conditions read `L_z(p⁻) = L_z(p⁺)` and `L_z(p⁻) p⁻ − L(p⁻) = L_z(p⁺) p⁺ − L(p⁺)`).

The smallest change: state the definitions and 1.1–1.4, 2.1, 2.2, 3.1–3.3 for curves `ℝ → E` and `L : ℝ → E → E → ℝ` (joint regularity on `ℝ × E × E`, partial derivatives by `fderiv`), with the present scalar statements as the case `E = ℝ` in the Checks. For 2.3–2.5 the scalar routes do not carry over (the positive solution `v` becomes a matrix solution that must stay invertible, and `L_yz` need not be symmetric); either state them with the matrix accessory equation, or keep them for `E = ℝ` on the general definitions and say in the scope section exactly what the vector case still needs.

## C01 — The README names one source for everything and the description says the roadmap "follows" it

All 23 source locators of the README point into Liberzon's book, the Summary says "The source is Liberzon's *Calculus of Variations and Optimal Control Theory*, Chapter 2 and §3.1" (line 30), and the description says "It follows Liberzon, … Chapter 2 and §3.1". The layers are in fact not that book's sections (Layer 1 joins §2.3.1, §2.3.3 and §2.5.1 and omits §2.3.4, §2.3.5 and §2.4; 2.3–2.5 split §2.6.2 along the roadmap's own proof; 3.1–3.3 reverse the order of §3.1.1 and §3.1.2), and most routes are written out independently, so the sentence undersells the text and reads as a plan taken from one book. The description would be right as "The statements are located in Liberzon, Chapter 2 and §3.1"; the README sentence could go to the References. A second source with locators for the headline theorems (Legendre, Jacobi, Weierstrass, the corner conditions) would also let a reader check them without the preliminary copy.

## C02 — A Lagrangian must be defined and `Cᵏ` on all of `ℝ³`, and the README does not say how one defined on an open set is handled

The scope section notes that "the brachistochrone Lagrangian `√((1 + z²)/y)` is not defined on all of `ℝ³`" (line 595); the same holds for `√(1 + z²)/y` (hyperbolic length) and for any Lagrangian with a singular locus. With `ContDiff ℝ k (onJets L)` as the only regularity hypothesis, none of the twelve theorems applies to them as stated. Either take `L` of class `Cᵏ` on an open set containing the jets `(x, y(x), y′(x))` (for Layer 3, a set of the form `U × ℝ`), or add a sentence saying that such Lagrangians are outside the statements and what an implementer would have to do to reduce to the global case.

## C03 — The README names no statement outside itself that the roadmap is for

There is no downstream consumer or motivation paragraph, and the boundary paragraphs each say that nothing is shared (lines 556–585). A reader cannot tell which later statement needs, say, 2.3 in the form given. If the intended uses are the bridge to the maximum principle of OptimalControlAndHamiltonJacobi Layer 6 (the README's own remark on 3.2) and the chart case of IntegrableSystems §3.2, say so in one or two sentences; R01 bears on the second.

## N01 — Module docstring of `Suggested.lean`

It says the file "states every numbered target of the README" (line 6); the file is meant to state the headline theorems, and to say that none is unstatable at the pins. 1.1, 2.1, 2.3 and 2.4 are steps, not headlines; none closes by one tactic, so they are not padding, but the docstring should say which statements are the headlines.

## N02 — Two declarations used in `*Needs:*` lines are missing from the supplier contracts

`MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg` (2.3, 2.5) and `MeasureTheory.Measure.eqOn_open_of_ae_eq` (3.1) exist at the pin (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`, `Mathlib/MeasureTheory/Measure/OpenPos.lean`) but are not listed under "From Mathlib".

## N03 — Route of 1.4, the domination set

The bound is taken on `{|α| ≤ 1}` while the next clause claims the derivative "at every `α`" and then global `C¹`. Either bound on every ball `{|α| ≤ r}`, or conclude only `ContDiffAt` at `0`, which is all `ContDiffAt.hasStrictFDerivAt` needs.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 first variation | `a > b`; `L = z²/2`, `y = x²`, `η = x(1−x)`, `a=1,b=0` | `d/dα J = ∫₁⁰ 2x(1−2x) = 1/3` = `firstVariation`; no order needed | true | none |
| 1.2 iff extremal | `a = b`; `a=1,b=0` Check; length `L = √(1+z²)` | `a=b`: both sides hold, `c = B(a)`. Check: Icc empty, `δJ = 1/3 ≠ 0`. `L_z = z/√(1+z²)` injective ⇒ `y′` const | true; `a ≤ b` needed | none |
| 1.3 weak min ⇒ extremal | `a > b`; `L = y z²`, `y = 0`, `η = sin πx` | `a>b`: Icc, Ioo empty. `J(αη) = α³π²·2/(3π) = 2πα³/3 < 0` for `α<0` | true; Check true | none |
| 1.4 multiplier rule | abnormal Check `M = √(1+z²)`, `L = y`; `a > b` | only competitor `z = 0` on `[0,1]`; condition `0 = c + μx` forces `μ = 0`, `(0,1)` works | true | N03 |
| 2.1 second variation | integrand derivative | `L_yy η² + (∂_z L_y + ∂_y L_z) ηη′ + L_zz η′²`; symmetric for `C²` gives `2 L_yz`; factor matches Lean, twice (2.57) | true | none |
| 2.2 Legendre | `a = b`, `L = −z²`; bump `φ = (1−s²)²` | `a=b`: all actions 0, `L_zz = −2`. Rescaling: `δ²J(η_ε) = ε(R(x̄)k + o(1))`, `k = ∫φ′² > 0` | true; `a < b` needed | none |
| 2.3 coercivity | `a = b`; `L = z² − y²`, `v = cos(x − T/2)` | reduction `∫(Pη′² + Qη²)`; identity `Pη′²+Qη² = P(η′−gη)² + (Pv′η²/v)′` expanded termwise; `(2v′)′ = −2v`, `v>0` for `T<π` | true | none |
| 2.4 positive solution | `b ≤ a`; `L = z² − y²` | `b≤a`: `v = 1`. `h = sin(x)/2`, zeros `π, 2π`; `v = h + εk ≥ min(ε/2, m − εK) > 0` | true | none |
| 2.5 Jacobi | `a ≥ b`; `T<π`, `T=π`, `T>π`; `L = z² − z⁴` | vacuous for `a≥b`. `T=π`: `J(α sin) = 0`. `T>π`: `α²(π²−T²)/(2T) < 0`. `G″ ≥ (c₀ − 2θ(1+(b−a)²))∫η′² = (c₀/2)∫η′²` | true | none |
| 3.1 broken extremal | `n = 0`; Example 3.1 curve | `n=0` vacuous. `L_z = 2y²(z−1) = 0`, `L_y = 2y(z−1)² = 0` on both pieces, `c = 0` | true | none |
| 3.2 Weierstrass | `L = y²(z−1)²`; `L = z² − z⁴`, `y=0`, `w=2` | excess `= y²(w−z)² ≥ 0`; second: `4(1−4) = −12 < 0`; by parts `∫((d−x)L_y − L_z) = −(d−x̄)L_z(x̄)` | true | none |
| 3.3 corner conditions | Example 3.1 at `0`: `p⁻=0`, `p⁺=1` | `L_z = 0` both sides; `zL_z − L = y²(z−1)(z+1) = 0`; two excess inequalities sum to `0` | true | none |
| Definitions (`IsExtremal`, `IsConjugatePoint`, `IsPiecewiseC1On`, `secondVariation`) | `a > b`; singleton `Icc`; corner junk of `deriv` | `Icc` empty ⇒ extremal; `HasDerivWithinAt` in `{a}` always true; corners are finitely many, measure zero | as README says | C02 |
| Generality (R01) | `E = ℝⁿ` in routes 1.1–1.4, 2.1, 2.2, 3.1–3.3 | each step unchanged; suppliers typed for `F` Banach, `X →L[ℝ] X` | scalar carrier narrower than source and suppliers | R01 |

- Downstream use: Jacobi's sufficient condition (2.5), 5 clauses: `C³` Lagrangian → `onJets`, Mathlib `ContDiff`; `C²` extremal → `IsExtremal`; `P > 0` → `accessoryP`; no conjugate point → `IsConjugatePoint`; strict weak minimum → `IsStrictWeakLocalMin`. All in `Suggested.lean`; elaborates.
- Downstream use: Weierstrass condition (3.2), 4 clauses: `C¹` Lagrangian → `onJets`; piecewise `C¹` → `IsC1OnPartition`; strong minimum → `IsStrongLocalMin`; excess → `excess`. All in `Suggested.lean`; elaborates. No consumer outside the roadmap is named (C03).
- Source locators checked against the text: 12 of 12 sampled targets plus the Conventions, Checks and References locators (Liberzon2012 lines 1338–1345, 1386–1411, 1503–1509, 1533–1605, 2013–2058, 2179–2259, 2268–2320, 2343–2529, 2645–2675, 2788–2797, 2818–2958); all agree, pages as printed.
- Library declarations opened at the pins: 18 Mathlib names of the supplier contracts and `*Needs:*` lines, 3 Tau Ceti names (`DuBoisReymond.lean`, `DysonSeries.lean`, with `dysonSeriesLeft_zero` for the initial value); all exist under the names and files given, and the signatures of the Tau Ceti lemmas, the multiplier theorem and `ContDiffAt.hasStrictFDerivAt` match the README's description.
- Cross-roadmap citations resolved: VariationalMethods, SymplecticGeometry/IntegrableSystems §3.2, LocalVariationalFieldTheory, OptimalControlAndHamiltonJacobi Layer 6, RiemannianGeometry R3 on main; RegularSturmLiouvilleProblems at its open head. Each says what the README reports.
- Dependency check: `depcheck: 2 roadmaps, 0 edges, 0 problem(s)`; no UPWARD or CYCLE line. No roadmap is a supplier.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (12). One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on a separate copy of the file: 0 of 12 close. Elaborated signatures compared with the README statements: no binder lost, generality equal.
- Automatic checks: all passed. No change outside the roadmap folder.
- Overlap check: read OptimalControlAndHamiltonJacobi, NonlinearProgrammingOptimality, RegularSturmLiouvilleProblems (also VariationalMethods, IntegrableSystems, RiemannianGeometry R3); nothing shared. Searches by object (Euler–Lagrange, second variation, conjugate point, excess function, corner conditions, du Bois-Reymond, accessory equation) over main and the open heads found no second owner.

Source independence: 11 passages compared with 1 source, none shared beyond formula (3.6) and one marked eight-word quotation; largest share Liberzon2012, 23 of 23 locators; contents compared with Liberzon2012: independent (Layer 1 ↔ §2.3.1, §2.3.3, §2.5.1; Layer 2 ↔ §2.6; Layer 3 ↔ §3.1 reordered; Layer 1 before Layer 2 is forced by the `*Needs:*` lines of 2.2 and 2.5).

Research link: none found in the README. The source (Liberzon 2012, §3.1, pp. 57 and 64–65) presents the Weierstrass condition as the step toward Pontryagin's maximum principle, which OptimalControlAndHamiltonJacobi Layer 6 states; this rests on the source and that README, not on a research paper.

## Not verifiable

- The "Prior formalization" paragraph (physlib, PDEAtlas, lean-CKMA, LeanPool, atlas-lean: file names, declaration names, what each proves): the outside repositories were not opened.
- The page numbers of the published Princeton edition: only the author's preliminary copy of August 9, 2011 was read; the README says its pages are that copy's.
- The remark that Liberzon §2.5.2 states non-integral constraints without proof: not read.

## Source issues

- none

## For the human reviewers

- Scope: the headline theorems are classical (Legendre 1786, Jacobi 1837, Weierstrass 1879, as dated in Liberzon2012 pp. 50, 51, 64) and the only source is one textbook; the README names no research result that uses them.
- Not tested beyond one text: all 23 locators point to the author's preliminary copy on his own page (Liberzon2012); the published edition's numbering was not compared.
- Licence: the "Prior formalization" paragraph says nothing is taken from five public Lean repositories (README lines 597–646); those repositories were not opened, so the Lean file was not compared with them.
