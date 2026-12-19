# Review of FlatLevelSetsInPhaseTransitions (pull request #7207 at 11f636f)
**Verdict:** accepted

**Summary.** Accepted: this head repairs all four findings of the previous review (the signs in 1.1, the energy step of the Harnack route in 2.3, the missing headline of 4.3, the false Check of 2.2) and its five small corrections and three format notes, and the full review found no new finding. There is one small correction, a misread constant in the route of 2.4, and two format notes; none blocks. Nothing is left for a human to decide.

## C01 — In the route of 2.4 the paraboloids slid from above have opening `10ε/3`; the source has `10³ε`, and with `10ε/3` the overlap step does not follow

In the route of 2.4 (line 332) the second family is "paraboloids of opening `10ε/3` from above". An implementer who takes that value cannot place the second contact set inside the disc of radius `3/10` about `z'`, so the overlap of the two projections, and the perimeter bound in `B_{1/2}(0)` after it, do not follow.

The computation: a paraboloid `x_n = (a/2)‖x' − y'‖² + c` with `‖y'‖ ≤ 10⁻²` that lies above `∂F` has `c ≥ −a·10⁻⁴/2` because `0 ∈ ∂F`, and a contact point has `x_n ≤ ε`, so `‖x' − y'‖² ≤ 2ε/a + 10⁻⁴`. For `a = 10ε/3` this is `0.6001`, so contact points may lie at distance `0.77` from `y'`, outside `B_{1/2}(0)`. For `a = 10³ε` it is `0.0021`, so `‖x'‖ < 0.056 < 1/10`, and `c ≥ −ε/20` gives the height bound `x_n ≥ −ε/2`. The localisation needs `a > 250ε`, and the height bound needs `a ≤ 10⁴ε`. The Savin survey (proof of Theorem 5.3) has `a = 10³ε` with centres `‖y'‖ ≤ 10⁻²`.

Write "of opening `10³ε` and centres `‖y'‖ ≤ 10⁻²`".

## N01 — The first Check of 3.4 writes `‖ν' − ν‖ ≤ ε`, which is off by a factor `1 + O(ε²)`

In the first Check of 3.4 (line 440), the hypothesis `∂F ∩ B_1(0) ⊆ {|⟪x, ν⟫| ≤ ε}` for the hyperplane `ν'ᗮ` says `sin φ ≤ ε`, with `φ` the angle between `ν` and `ν'`, while `‖ν' − ν‖ = 2 sin(φ/2) = sin φ / cos(φ/2)`. For `sin φ = ε = 0.1` this is `0.10013`. "Slope of order `ε`" or "`‖ν' − ν‖ ≤ ε(1 + ε²)`" would be exact.

## N02 — The References list Caffarelli–Córdoba 1995, which the text does not cite

The text cites only Caffarelli–Córdoba 1993 (in 1.2, 2.4 and 3.4). The density estimate of the 1995 paper is used through AllenCahnPhaseTransitions §4.1, which cites it. Cite it where the density estimate enters (the routes of 1.3 and 2.3), or drop the entry.

## Verified sound

Previous review, finding by finding:

- R01 (signs in 1.1): repaired. 1.1 now reads "no quadratic polynomial `P` with `ΔP < 0` touches `w` from above … and none with `ΔP > 0` touches `w` from below"; the Lean hypotheses conclude `0 ≤ Laplacian.laplacian P y` (above) and `Laplacian.laplacian P y ≤ 0` (below); the route and the Check on `|y₁|` are rewritten to match.
- R02 (closing step of 2.3): repaired. The route now has the overlap "over each point `(x', s)` of the overlap the graph passes at least twice", the lower bound `J(u; Cyl_ξ(r, r)) ≥ (c_W ω_{n−1} + c₃) r^{n−1}` and the comparison with AllenCahnPhaseTransitions §3.4, which is on the *Needs* line.
- R03 (headline of 4.3): repaired. `eq_heteroclinic_of_blowDown_halfSpace` is declared and elaborates.
- R04 (first Check of 2.2): repaired. "the first set projects onto `{‖x'‖ < l} × [−1/4, 1/4]`, half of the strip".
- C01–C05: repaired (Lebesgue measure in 2.2; the Savin 2010 citation is gone from 4.4; 1.3 says "strictly increasing on the interval where its values lie in `(−1 + e^{−c̄₁ l}, 1)`"; the Scope section says "viscosity solutions are outside it"; `∃ η₁ η₂` now precedes `∀ W`).
- N01–N03: repaired (the file imports Mathlib only and restates the two definitions; every name in code font is declared; "§1.2 there" is now `AllenCahnPhaseTransitions §1.2`).
- The previous question (whether `θ ≥ δ` in 1.4 and `θ ≥ θ₀` in 2.3 can be dropped) is settled by an example: in a cylinder of small radius `l` every solution with `|u| ≤ 1` is a minimizer (the energy is convex there by the Poincaré inequality), and `u(x) = l v(x/l)` with `v` a small perturbation of `y_n + ε h(y)`, `h` a harmonic polynomial, has zero set close to the graph of `−ε h(·, 0)`, an arbitrary polynomial profile. So both Checks are true.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 hypotheses | `w = 0`; `P ≥ 0` touching from above at `y` | `P` has a minimum at `y`, `D²P(y) ≥ 0`, `ΔP ≥ 0`: hypotheses hold, not vacuous | true | none |
| 1.1 route | `P = T + ε'‖x − x₁‖²`, `T` Taylor polynomial of `h − ε‖x − x₀‖²` | `ΔP = 2m(ε' − ε) < 0`, touches from above | true | none |
| 1.1 Check `|y₁|` | `P = y₁²/2` at `0` | `y₁²/2 ≤ |y₁|` for `|y₁| ≤ 2`; `ΔP = 1 > 0`; a kink admits no `C¹` function from above | true | none |
| 1.1 interior estimate | `‖y‖ < 2η₂ ≤ 1/4`, `η₁ = 8Cη₂²` | error `≤ 2Cη₂² < η₁/2 = 4Cη₂²`; `η₁ < η₂` iff `8Cη₂ < 1` | true | none |
| 1.2 | half-space; unit ball at the pole | `ψ ≤ 0`, `ψ(0) = 0`: `Δψ(0) ≤ 0`; hemisphere: divergence `−(n−1)`, violates the `F₀` supergraph statement | true | none |
| 1.2 route | downward normal `X` of the graphs | `div X > 0`; `∫_{D_t} div X = area(bottom part) − area(top)` at most, so `P(F ∪ D_t) < P(F)` | true | none |
| 1.3 comparison consequence | `u < α` on `B_{3l/2}`, `Ψ = 0` on the sphere | where `u > Ψ` both lie in `[−1, α]`, `Δ(u − Ψ) > 0`, boundary values `< 0`; `g_l ≥ 0` on `[0, l/2]` | true | none |
| 1.3 vs Savin 2009, Lemma 5.3 | constant for `s ≤ −l/2`, `H_l(1) ≤ l/2`, bound on `H₀ − H_l` | match (Savin2009 lines 431–442, 466–474, 509–517) | true | none |
| 1.4 (Lemma 5.2, Proposition 5.1) | `u = w₀(x_n)`; `l = (δ₀/2)(tr M)^{−1/2}ε^{−1/2}`, `θ = δ₀²/4` | `P₁ ≤ 0` forces `ζ = 0`, `M₁ ≤ 0`; `θ/l² = ε tr M`, `Γ₁ = {x_n = εM(x',x')/2}`, `tr M₁ = 1 > δ` | true | none |
| 2.1 (Proposition 7.1) | `u = w₀(x_n)`, `ζ = ξ` | contact at level `y_{n+1}` above the centre: `B = A`, constant `1`; source: closed `A` in `{|x_{n+1}| ≤ 1/4}`, `μ̄₀|A| ≤ |B|` | true | none |
| 2.2 (Lemmas 9.1, 9.2) | `u = w₀(x_n)` | `H ≤ H₀` on `[s_R, 1]` with equality only at `s₀`; first set `{‖x'‖<l} × [−1/4,1/4]`; `R₀ = l²/(32θ)`, heights `θ/4`, `C̄_*^k θ` match | true | none |
| 2.3 statement (Theorem 2.2) | quantifier order; tilted plane of slope `θ/l` | `η₀` universal, then `ε₀(θ₀)`; heights `η₀θ ≤ (1−η₀)θ` iff `η₀ ≤ 1/2` | true | none |
| 2.3 route (Savin 2009, §10) | rescaling `v(x) = u(rx)`, `ε = 1/r` | `J_{1/r}(v; Cyl(1,1)) = r^{1−n} J(u; Cyl(r,r))`; lower bound `c_W ω_{n−1} + c₃` vs limit `c_W ω_{n−1}`; frontier of `Cyl(1,1)` meets `{x_n = 0}` in a null set | true | none |
| 2.4 statement | `F = {x_n < ε}` | fails without `0 ∈ ∂F`; README has `0 ∈ ∂F` and `B_{1/10}` | true | none |
| 2.4 route, opening of the second family | `a = 10ε/3` vs `a = 10³ε`, `‖y'‖ ≤ 10⁻²` | `‖x' − y'‖² ≤ 2ε/a + 10⁻⁴`: `0.6001` vs `0.0021`; `c ≥ −a·10⁻⁴/2` | slip | C01 |
| 2.4 Check, Simons region | `ξ = Σ c_i v_i`, `v_i` on the cone | `1 = Σ c_i ⟪ξ, v_i⟫ ≤ Cε`: no slab for small `ε` | true | none |
| 3.1 (Claim 1) | `a_k = (θ_k/l_k) b + α_k ξ` | `y_n = −⟪b, y'⟫/α_k → −⟪b, y'⟫`; exponent `log(1−η₀)/log η₀ > 0` | true | none |
| 3.2 (Claim 2) | orientation against 1.1 | excludes `ΔP > 0` from below, as 1.1 now states | true | none |
| 3.3 statement and Lean | `η₂ ≤ 1/8`; tilt `O(θ/l)` | `Cyl_ξ(η₂l, η₂l) ⊆ B_{√2 η₂ l} ⊆ Cyl_ν(l, l)`; `√2 η₂ l < 3η₂ l/2`; `3η₁θ/4 < η₁θ`; `η₁, η₂` before `W` | true | none |
| 3.4 | half-space with normal `ν'` | `sin φ ≤ ε`, `‖ν' − ν‖ = 2 sin(φ/2)`: `0.10013` at `ε = 0.1`; `r₀^α = 1/2` | wording | N01 |
| 4.1 route | steps 1–3; `t⟪a,b⟫ ≥ 2A` | where `u > u^{t,b}` both values lie in one monotone interval of `W'`; on `{⟪x,a⟫ = −A}`: `u ≤ −1+δ ≤ 1−δ ≤ u^{t,b}`; periodic limit contradicts `1−δ > −1+δ` | true | none |
| 4.2 (Lemma 3.3) | iteration of 3.3 | ratio multiplies by `η₁/η₂ < 1`; `l' ≥ θ'/ε ≥ η₁θ₀/ε` | true | none |
| 4.3 statement and Lean | `u ≡ 1` | integral over `K ∩ {⟪ν,x⟫ ≤ 0}` is `2·volume`, not `→ 0`: constants excluded by `hconv`; translation by `x₀/R_k → 0` keeps blow-downs | true | none |
| 4.4, `n = 0` and `n = 1` | Dirac volume; critical level `m` | `W(u 0) = 0`, so `u = ±1`; `u'² = 2(W(u) − W(m))` forbids crossing `m` | true | none |
| 4.5 | `n = 0`; `F + te ⊆ F` | `fderiv u x 0 = 0` makes `hmono` false; direction agrees with MinimalConesAndBernsteinProblem §4.1 (`volume((F + te) ∖ F) = 0`) | true | none |
| 4.6 | `u = tanh((⟪a,x⟫−c)/√2)` | `g' = (1−g²)/√2`, `g'' = g³ − g`; `fderiv u x e = g'⟪a,e⟫` | true | none |
| `IsHeteroclinic` | `W₀`, `tanh(t/√2)`; wrong model `w ≡ 0` | `√(2W₀(w)) = (1−w²)/√2 = w'`; `0 ≠ 1/√2`; `√(2W)` locally Lipschitz, so unique | determines `w₀` | none |
| `IsLocalMinimizer` | integrand off `tsupport v` | zero there; continuous with compact support in `Ω`, integrable; same body as AllenCahnPhaseTransitions' | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PDE §3.1 | main | yes | interior derivative estimates |
| 1.1 | PDE §3.4 | main | yes | Poisson integral on balls |
| 1.2 | MinimalConesAndBernsteinProblem §1.1 | this pull request | yes | definition |
| 1.2 | MinimalConesAndBernsteinProblem §1.2 | this pull request | yes | `F₁`, `F₀`, `∂F` |
| 1.2 | GeometricMeasureTheory §6.1 | main | yes | Gauss–Green |
| 1.3 | AllenCahnPhaseTransitions §1.1 | this pull request | yes | `W'` increasing near `±1` |
| 1.3 | AllenCahnPhaseTransitions §1.2 | this pull request | yes | `w₀` |
| 1.3 | AllenCahnPhaseTransitions §2.1 | this pull request | yes | comparison |
| 1.3 | AllenCahnPhaseTransitions §4.1 | this pull request | yes | density estimate with `β = 0` |
| 1.4 | AllenCahnPhaseTransitions §2.1 | this pull request | yes | comparison of solutions |
| 1.4 | AllenCahnPhaseTransitions §2.2 | this pull request | yes | local minimizers |
| 2.1 | AllenCahnPhaseTransitions §1.2 | this pull request | yes | profile |
| 2.1 | AllenCahnPhaseTransitions §2.1 | this pull request | yes | regularity |
| 2.1 | GeometricMeasureTheory §2.3 | main | yes | tangential area formula |
| 2.2 | AllenCahnPhaseTransitions §2.1 | this pull request | yes | Harnack, estimates |
| 2.2 | AllenCahnPhaseTransitions §4.1 | this pull request | yes | density estimate |
| 2.3 | AllenCahnPhaseTransitions §3.4 | this pull request | yes | energies converge to `c_W P(F; A)` |
| 2.3 | AllenCahnPhaseTransitions §4.1 | this pull request | yes | density estimate |
| 2.3 | AllenCahnPhaseTransitions §4.2 | this pull request | yes | transition layers |
| 2.3 | GeometricMeasureTheory §2.3 | main | yes | area formula with multiplicity |
| 2.4 | MinimalConesAndBernsteinProblem §1.1 | this pull request | yes | competitors |
| 2.4 | MinimalConesAndBernsteinProblem §1.2 | this pull request | yes | density estimates, `P = Hⁿ⁻¹(∂F ∩ U)` |
| 2.4 | GeometricMeasureTheory §2.3 | main | yes | area formula |
| 3.4 | MinimalConesAndBernsteinProblem §1.2 | this pull request | yes | |
| 4.1 | AllenCahnPhaseTransitions §1.1 | this pull request | yes | monotone `W'` |
| 4.1 | AllenCahnPhaseTransitions §1.2 | this pull request | yes | classification with limits `±1` |
| 4.1 | AllenCahnPhaseTransitions §2.1 | this pull request | yes | gradient bound, compactness, comparison |
| 4.1 | PDE §3.2 | main | yes | strong maximum principle |
| 4.2 | AllenCahnPhaseTransitions §4.2 | this pull request | yes | opposite signs on the two sides |
| 4.3 | AllenCahnPhaseTransitions §3.4 | this pull request | yes | blow-down sets |
| 4.3 | AllenCahnPhaseTransitions §4.2 | this pull request | yes | transition layers, uniform limits |
| 4.3 | AllenCahnPhaseTransitions §5.4 | this pull request | yes | `w₀(⟪a,x⟫ − c)` is a minimizer |
| 4.4 | AllenCahnPhaseTransitions §1.2 | this pull request | yes | |
| 4.4 | AllenCahnPhaseTransitions §3.4 | this pull request | yes | |
| 4.4 | AllenCahnPhaseTransitions §4.1 | this pull request | yes | stated for `n ≥ 1`, as the case `n = 1` needs |
| 4.4 | AllenCahnPhaseTransitions §4.2 | this pull request | yes | |
| 4.4 | MinimalConesAndBernsteinProblem §2.5 | this pull request | yes | half-spaces for `n ≤ 7` |
| 4.5 | AllenCahnPhaseTransitions §1.2 | this pull request | yes | |
| 4.5 | AllenCahnPhaseTransitions §3.4 | this pull request | yes | |
| 4.5 | AllenCahnPhaseTransitions §4.2 | this pull request | yes | |
| 4.5 | AllenCahnPhaseTransitions §5.4 | this pull request | yes | limits `±1` give minimality |
| 4.5 | MinimalConesAndBernsteinProblem §4.1 | this pull request | yes | monotone sets, same direction |
| 4.5 | MinimalConesAndBernsteinProblem §4.3 | this pull request | yes | half-spaces for `n ≤ 8` |
| 4.6 | AllenCahnPhaseTransitions §1.1 | this pull request | yes | `W₀` |
| 4.6 | AllenCahnPhaseTransitions §1.2 | this pull request | yes | `w₀ = tanh(·/√2)` |

- Downstream use: 4.6 (Savin's theorem for `Δu = u³ − u`, the fifth headline of the Summary), 7 clauses: space → Mathlib `EuclideanSpace`; `C²` → `ContDiff`; equation → `Laplacian.laplacian`; monotone → `fderiv`; limits → `Tendsto`; `W₀`, `tanh` → AllenCahnPhaseTransitions §§1.1, 1.2; proof → 4.5 ← 4.3 ← 4.2 ← 3.3 ← 3.2 ← 1.1, 1.4, and 4.1. Stated in `Suggested.lean`.
- Downstream use: 4.4 (minimizers for `n ≤ 7`), 5 clauses: minimizer → `IsLocalMinimizer` (AllenCahnPhaseTransitions §2.2); potential → `IsDoubleWell` (§1.1); profile → `IsHeteroclinic` (unique, AllenCahnPhaseTransitions §1.2); half-space blow-down → AllenCahnPhaseTransitions §3.4, MinimalConesAndBernsteinProblem §2.5; one-dimensionality → 4.3. Stated in `Suggested.lean`.
- Downstream use: 3.3 (improvement of flatness), 6 clauses: cylinder → `cyl`; minimizer in the cylinder → `IsLocalMinimizer W (cyl ν l l) u`; `|u| ≤ 1` → explicit hypothesis; slab → explicit; `η₁ < η₂` before `W` → 1.1 interior estimate; harmonic limit → 3.2 ← 1.1, 1.4. Stated in `Suggested.lean`.
- Headlines: the five of the Summary (2.3, 3.3, 4.3, 4.4, 4.6) and 4.5 are all stated; none is named as not statable and none is missing.
- Locators checked against the text, 15 sampled targets: Savin 2009 (author's copy) Theorems 2.1–2.4, 3.1, 3.2, Lemma 3.3, proofs of Theorems 2.3 and 2.4, §4, Proposition 5.1, Lemmas 5.2–5.4 and (15), §6 Claims 1–2, (25)–(35), Proposition 7.1, Lemmas 8.1–8.3, 9.1, 9.2, §10; Savin survey (author's copy) §4.3, Theorems 5.2, 5.3, Lemma 5.4, §6 (Proposition 6.1, Lemma 6.2, proof of Theorem 5.3), Corollary 7.2, Theorems 10.1, 10.2, Lemma 10.3; Birindelli–Demengel, proof of Theorem 4.1 (Claims 1, 2); del Pino–Kowalczyk–Wei, abstract.
- Library declarations opened at the pin: Mathlib `InnerProductSpace.HarmonicOnNhd` (`Mathlib/Analysis/InnerProductSpace/Harmonic/Basic.lean`), `Metric.hausdorffDist` (`Mathlib/Topology/MetricSpace/HausdorffDistance.lean`), `BoundedContinuousFunction.arzela_ascoli` (`Mathlib/Topology/ContinuousMap/Bounded/ArzelaAscoli.lean`). A search of the pinned Mathlib and Tau Ceti for the objects (viscosity, touching, heteroclinic, double-well, Allen–Cahn) found no statement of 1.1 or of any other declaration: Tau Ceti's viscosity file (`TauCeti/Analysis/Convex/MongeAmpere/Viscosity.lean`) is about the Monge–Ampère equation, and `TauCeti/Analysis/InnerProductSpace/Harmonic/Subharmonic.lean` has no characterization of harmonic functions by touching polynomials.
- Elaboration: `lake env lean` on `Suggested.lean` gives seven `sorry` warnings and nothing else. `#check @` of the 11 declarations: every binder a statement uses is in its type (`cyl` does not use finite dimension). One-tactic probe (`simp`, `rfl`, `infer_instance`, `trivial`): all seven theorems fail each tactic; no padding.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 49 roadmaps, 170 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No change outside the pull request's own folders.

Overlap check: read PDE, RiemannianGeometry/MinimalSurfaces, GeometricCurrents (main and open heads), and AllenCahnPhaseTransitions and MinimalConesAndBernsteinProblem (this pull request). Shared objects and owners: harmonic functions, the Poisson integral and maximum principles, PDE (which excludes viscosity solutions, so the touching statements of 1.1–1.4 are owned here); perimeter minimizers and minimizing cones, MinimalConesAndBernsteinProblem; the Allen–Cahn foundations and the theorems for `n ≤ 3`, AllenCahnPhaseTransitions; regularity by excess decay, GeometricCurrents G6.3 (3.4 is the distinct statement under Hausdorff flatness). A search of the open roadmap pull requests and of main for "improvement of flatness", "flat level set", "De Giorgi's conjecture" and "viscosity harmonic" found only this pull request.

Source independence: 16 passages compared with 3 sources (Savin 2009, the Savin survey, Birindelli–Demengel), none shared beyond formulas and standard names; largest share Savin 2009, 25 of about 50 locator lines; contents compared with Savin 2009 §§3–10: independent (Layers 1, 2, 3, 4 correspond to §5, §§7–10, §6, §3, an order forced by the *Needs* lines: 3.2 needs 1.4 and 3.1, 3.1 needs 2.3, 4.2 needs 3.3).

Research link: Layers 2–4 are Savin's proof (Ann. of Math. 2009) of De Giorgi's conjecture for `n ≤ 8` under the limits `±1`; del Pino–Kowalczyk–Wei (2011) show the dimension is sharp. Rests on the README's Summary and Checks of 4.1 and 4.5, and on the two abstracts read.

Scope: mainstream mathematics — Savin, Ann. of Math. 169 (2009), 41–78, carries every headline; the set statements are in Savin's survey, Current Developments in Mathematics 2009, International Press (2010). Both DOIs resolve to the publishers' pages. No cited author matches kim-em; lowest rung uses Mathlib's harmonic functions and the pinned Poisson integral.

## Not verifiable

- Caffarelli–Córdoba 1993 (1.2, 2.4, 3.4): not read; the statements were checked in the Savin survey, which the README cites beside it.
- Berestycki–Hamel–Monneau 2000, Barlow–Bass–Gui 2000, Farina 1999 (4.1): not read; the route was checked against Birindelli–Demengel, proof of Theorem 4.1, and recomputed.
- Alberti–Ambrosio–Cabré 2001, §1 (4.1, the attributions): paywalled.
- Savin 2009 and the survey were read in the author's copies, which have their own pagination; the README cites theorem and section numbers only, so no printed page needed matching.

## Source issues

- **Error** in Savin survey at Theorem 5.3, p. 14 of the author's copy: the Harnack inequality for minimal boundaries is stated without `0 ∈ ∂E` and with the conclusion in `B_{1/2}`; it should assume `0 ∈ ∂E` and conclude in `B_{1/10}`, as its proof (p. 22) does, the half-space `{x_n < ε}` being a counterexample; affects a stated result.
- **Misprint** in Savin survey at Theorem 7.1, p. 23 of the author's copy: the conclusion is stated for the zero set in `{|π_ξ x| < η₂ l}` with no bound on `x·ξ`; it should be intersected with `{|x·ξ| < η₂ l}`, as in Savin 2009, Theorem 2.1; affects nothing.
- **Misprint** in Savin 2009 at §6, first paragraph (p. 16 of the author's copy): the contradiction hypothesis is written `θ ≥ θ₀`; it should be `θ_k ≥ θ₀`; affects nothing.

## For the human reviewers

- none
