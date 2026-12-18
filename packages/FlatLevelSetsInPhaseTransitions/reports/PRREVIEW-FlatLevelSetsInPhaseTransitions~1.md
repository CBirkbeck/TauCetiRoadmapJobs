# Review of FlatLevelSetsInPhaseTransitions (pull request #7207 at d33daa9)
**Verdict:** needs changes

**Summary.** Changes are needed, for four findings. The main one is in 1.1: the touching conditions are the wrong way round. As a result `harmonicOnNhd_of_viscosity` is vacuous, the stated converse is false, and §3.2 and §3.4, which use the correct orientation, cannot call on it. The other three: the closing step of the route of 2.3 (the Harnack inequality) gives no contradiction and omits the energy input that Savin's proof uses; the headline of 4.3 can be stated at the pins but is missing from `Suggested.lean`; and a Check in 2.2 is false. There are five small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## R01 (P1) — In 1.1 the touching conditions have the wrong signs, so `harmonicOnNhd_of_viscosity` is vacuous and the stated converse is false

The README and the Lean file both make the same sign error. As written, no continuous function on a nonempty open set in positive dimension satisfies the hypotheses. So the Lean theorem asks an implementer for nothing, and §3.2 and §3.4 cannot use 1.1. Both of those sections exclude a quadratic `P` with `ΔP > 0` touching from below, which is the correct orientation.

Here is why the hypotheses are never satisfied. The Conventions say that "from above" means `P ≥ w`. Take any continuous `w` and any `x₀ ∈ A` with `B̄_r(x₀) ⊆ A`, and choose `M` with `M r² > osc w`. Then `w − M‖x − x₀‖²` attains its maximum at an interior point `x₁`. So `P = M‖x − x₀‖² + c` touches `w` from above at `x₁` with `ΔP = 2Mn > 0`. This contradicts the first condition of 1.1 (line 72) and `habove` (Suggested.lean, lines 44–45).

The same example refutes the converse "a harmonic function has the two properties" (lines 78–79): take `w = 0` and `P = ‖y‖²`. I checked this instance in Lean at the pins:

```lean
example : ¬ (∀ P : ℝ → ℝ, ContDiff ℝ 2 P → ∀ y ∈ (Set.univ : Set ℝ), P y = (fun _ => (0:ℝ)) y →
      (∀ᶠ z in 𝓝 y, (fun _ => (0:ℝ)) z ≤ P z) → Laplacian.laplacian P y ≤ 0) := by
  intro h
  have h2 := h (fun z => z ^ 2) (by fun_prop) 0 trivial (by simp)
    (Filter.Eventually.of_forall fun z => by positivity)
  rw [laplacian_eq_iteratedDeriv_real] at h2
  simp at h2
  norm_num at h2
```

The first Check (lines 88–89) is false for the same reason. Near any point with `y₁ ≠ 0`, `|y₁|` is linear, and `|y₁| + ‖y − y₀‖²` touches it from above with positive Laplacian. Savin's survey (§5, p. 16) uses the opposite orientation: a viscosity harmonic function cannot be touched from below by a strictly subharmonic quadratic, nor from above by a strictly superharmonic one.

The repair has four parts:
- **Statement.** "No `P` with `ΔP < 0` touches `w` from above, and none with `ΔP > 0` touches `w` from below."
- **Route.** Use `w − h + ε‖x − x₀‖²` and the Taylor polynomial of `h − ε‖x − x₀‖²`, increased by `ε'‖x − x₁‖²` with `ε' < ε`. This polynomial has negative Laplacian.
- **Lean.** Conclude `0 ≤ Laplacian.laplacian P y` in `habove` and `Laplacian.laplacian P y ≤ 0` in `hbelow`. I elaborated this version.
- **Check.** `|y₁|` has the first property and fails the second: `P = y₁²/2` touches it from below at `0` with `ΔP = 1`.

## R02 (P2) — The closing step of the route of 2.3 gives no contradiction, and the energy input it needs is not cited

An implementer who follows the route of the Harnack inequality reaches no contradiction. The route ends: "the two sets are disjoint and their measures exceed the total" (lines 277–278). The two sets of graph points are disjoint, but the measures are those of their projections to `ξᗮ × ℝ`. Along a line in the direction `ξ`, the graph of `u` may cross a level several times, so the projections can overlap without any contradiction.

Savin 2009, §10 (pp. 37–38), argues the other way. The projections overlap on a set of measure `c₁ l^{n−1}/2`, and the graph covers that set twice. With `|∇u|²/2 + W(u) ≥ √(2W(u)) |∂_n u|` and the coarea formula, this gives `J(u; Cyl(l, l)) ≥ ω_{n−1} c_W l^{n−1} + c₃ l^{n−1}`. That contradicts the convergence of the rescaled energies to `c_W` times the perimeter of the flat limit (his Theorem 3.1, which is AllenCahnPhaseTransitions §3.4 here). The *Needs* line (line 280) lists AllenCahnPhaseTransitions §4.1 and §4.2 but not §3.4.

Repair: replace the last clause with the overlap, the energy lower bound and the comparison with AllenCahnPhaseTransitions §3.4, and add that section to the *Needs* line. Section 2.4 already writes the corresponding argument for sets correctly, with the perimeter in place of the energy.

## R03 (P2) — The headline of 4.3 ("flat at infinity implies one-dimensional") can be stated at the pins but is absent from `Suggested.lean`, and the docstring does not say why

The third headline of the Summary (lines 22–23) is 4.3, whose name `eq_heteroclinic_of_blowDown_halfSpace` the README gives in code font. The module docstring does not list it as not statable, yet it is statable with what the file already imports. The following elaborates at the pins, with the blow-down written as convergence in `L¹` on compact sets, as in AllenCahnPhaseTransitions §3.4:

```lean
theorem eq_heteroclinic_of_blowDown_halfSpace (hn : 2 ≤ finrank ℝ E) {W w : ℝ → ℝ}
    (hW : IsDoubleWell W) (hw : IsHeteroclinic W w) {u : E → ℝ}
    (hu : IsLocalMinimizer W univ u) (hb : ∀ x, |u x| ≤ 1)
    {R : ℕ → ℝ} (hR : Tendsto R atTop atTop) {ν : E} (hν : ‖ν‖ = 1)
    (hconv : ∀ K : Set E, IsCompact K → Tendsto (fun k => ∫ x in K,
      |u (R k • x) - (if 0 < inner ℝ ν x then (1 : ℝ) else -1)|) atTop (𝓝 0)) :
    ∃ (a : E) (c : ℝ), ‖a‖ = 1 ∧ ∀ x, u x = w (inner ℝ a x - c) := by
  sorry
```

Repair: add this statement or one of the author's preferred form.

## R04 (P2) — The first Check of 2.2 is false: for `w₀(x_n)` the first-contact set covers only the levels `|s| ≤ 1/4`

The Check (lines 255–256) says that both sets of 2.2 are the whole strip. This is true of the second set only. The surfaces `S(Y, R)` have centres with `|y_{n+1}| ≤ 1/4` (§2.1).

For `u = w₀(x_n)`, Savin 2009, (34), shows that the `s`-level set of `S(Y, R)` is the sphere about `y` of radius `R + H₀(s) − H₀(y_{n+1}) − C̄₀ (s − y_{n+1})²/(2R)`. So `S(Y, R)` lies above the graph exactly when `y_n + R − H₀(y_{n+1}) ≤ C̄₀ (s − y_{n+1})²/(2R)` for every `s`. It can therefore touch only at the level `s = y_{n+1}`.

The first set thus projects onto `{‖x'‖ < l} × [−1/4, 1/4]`, half of the strip `{‖x'‖ ≤ l} × [−1/2, 1/2]`. Repair: say so. The bound `c̄₃ l^{n−1}` of the statement still holds with room to spare.

## C01 — The first-contact statement of 2.2 measures an `n`-dimensional set with `Hⁿ⁻¹`

On line 240 the projection lies in the `n`-dimensional space `ξᗮ × ℝ`. Its `Hⁿ⁻¹`-measure is infinite as soon as it has interior, so the bound `c̄₃ l^{n−1}` says nothing as written. Savin's Lemma 9.2 and the second bullet of 2.2 itself use Lebesgue measure. Write "Lebesgue measure on `ξᗮ × ℝ`", as §2.1 does.

## C02 — Savin 2010, §3, does not state 4.4 for a `C²` double-well potential

On lines 531–532, 4.4 cites "Savin 2010, §3". That section treats the energy `∫ (|∇u|²/2 + χ_{(−1,1)}(u))` with the discontinuous potential, as announced in its introduction (p. 1). Its theorem that minimizers are one-dimensional for `n ≤ 7` is about that energy. Drop the citation, or mark it as the analogue for the potential `χ_{(−1,1)}`. The other two locators of 4.4 (Savin 2009, Theorem 2.3; the survey, Theorem 10.1) support the statement.

## C03 — 1.3 asks for more monotonicity than Savin's Lemma 5.3 gives

Line 127 requires `g_l` to be strictly increasing on `[−l/2, s_l]`. In Savin's construction (proof of Lemma 5.3, p. 12), `g_l` is constant up to `H_l(e^{−c̄₁ l} − 1)`, a point the proof shows is `≥ −l/2`. Strict increase holds only after that point. Say "strictly increasing where its values lie in `(−1 + e^{−c̄₁ l}, 1)`". The rest of the section uses nothing more.

## C04 — The Scope section credits PDE with viscosity solutions, which PDE excludes

Lines 640–642 say that PDE owns viscosity solutions of fully nonlinear equations with the Krylov–Safonov theory. PDE on main says the opposite: viscosity solutions are outside it (the last bullet of its Scope section, and the end of its §5.5), and its Krylov–Safonov theory is for strong solutions. Write that PDE owns harmonic functions, the Poisson integral and maximum principles, and that this roadmap proves the touching statements it uses. Those are §1.1, §1.2 and the measure estimate in the route of §2.4.

## C05 — In `exists_flatter_cylinder` the constants `η₁ < η₂` may depend on the potential, while 3.3 says they depend only on `n`

On Suggested.lean line 66, `∃ η₁ η₂` comes after `{W} (hW : IsDoubleWell W)`. The docstring discloses this, but the statement is weaker than README 3.3 and Savin's Theorem 2.1. Moving `W` and `hW` inside, after `∃ η₁ η₂ … ,`, states what the README states.

## N01 — `Suggested.lean` imports two other roadmaps' modules, one of them unused

Lines 4–5 import `TauCetiRoadmap.AllenCahnPhaseTransitions.Suggested` and `TauCetiRoadmap.MinimalConesAndBernsteinProblem.Suggested`. The project's rule allows only Mathlib and individual `TauCeti.*` modules. Nothing from the second import is used. Restate `IsDoubleWell` and `IsLocalMinimizer` here with a pointer to AllenCahnPhaseTransitions §1.1 and §2.2, and drop the unused import. The docstring also names `modelPotential`, which the file does not use.

## N02 — Six names in code font are declared nowhere

`div_le_zero_of_subgraph_subset` (1.2), `boundary_subset_of_flat` (2.4), `exists_flatter_ball_of_isLocalPerimeterMinimizer` (3.4), `eq_heteroclinic_of_uniform_limits` (4.1), `zeroSet_eq_hyperplane_of_flat_at_infinity` (4.2) and `eq_heteroclinic_of_blowDown_halfSpace` (4.3) are declared nowhere. Declare them (4.3 is R03), or write them as proposed names in prose.

## N03 — "§1.2 there" in the Conventions (line 50) is a shorthand for another roadmap's section

Write `AllenCahnPhaseTransitions §1.2`.

## Questions for the author

- 2.3, second Check, and 1.4, second Check: what is the example, or the source, showing that `θ ≥ θ₀` (respectively `θ ≥ δ`) cannot be dropped with a constant independent of it? I found no statement of this in Savin 2009 or the survey, and I did not construct a counterexample.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 touching conditions | `w = 0` on ℝ, `P = z²` at 0 | `Δ(z²)(0) = 2 > 0`, so the README hypothesis fails for a harmonic function (Lean `example` closes) | false | R01 |
| 1.1 Check on `\|y₁\|` | at `y₀` with `y₁ ≠ 0`: `P = w + ‖y − y₀‖²` | `ΔP = 2m > 0`, touching from above, so the first property fails | Check false | R01 |
| 1.1 interior estimate Check | `‖y‖ < 2η₂ ≤ 1/4` | error `≤ C·4η₂²/2 = 2Cη₂² < η₁/2 = 4Cη₂²`; `η₁ < η₂` iff `8Cη₂ < 1` | true | none |
| 1.2 Checks | unit ball at the pole, `ψ` = hemisphere | divergence `−(n−1)`: first statement `≤ 0` holds; `F₀` supergraph needs `≥ 0`, fails | true | none |
| 1.3 (Lemma 5.3) | Savin p. 12: constant up to `H_l(s_l−1) ≥ −l/2` | README asks for strict increase from `−l/2` | overstated | C03 |
| 1.3 Check 2 | `f = w₀(r − l)` | `Δf = W'(w₀) + (n−1)w₀'/r > W'(w₀)`: subsolution | true | none |
| 1.4 Check 3 (Prop 5.1 ↔ Lemma 5.2) | `l = (δ₀/2)(tr M)^{−1/2}ε^{−1/2}`, `θ = δ = δ₀²/4` | `θ/l² = ε tr M`, `Γ₁ = {x_n = εM(x',x')/2}`, `tr M₁ = 1 > δ` (Savin p. 11) | true | none |
| 2.1 Check | `u = w₀(x_n)`, `H(s) = H₀(s) − C̄₀(s−s₀)²/2R` | contact at level `s₀ = y_{n+1}`, `x' = y'`: `B = A` | true | none |
| 2.2 first Check | `u = w₀(x_n)` | first set projects to `{‖x'‖<l} × [−1/4, 1/4]`, half the strip | false | R04 |
| 2.2 first contact | set with interior in `n`-dim `ξᗮ × ℝ` | `Hⁿ⁻¹ = ∞`; Lemma 9.2 uses Lebesgue measure | slip | C01 |
| 2.3 route (Theorem 2.2) | Savin §10: overlap `c₁l^{n−1}/2` | energy `≥ ω c_W l^{n−1} + c₃l^{n−1}` vs limit `ω c_W l^{n−1}` | route gap | R02 |
| 2.3 Check 3 | slope `θ/l` | heights `η₀θ` over `‖x'‖ < η₀l`; `η₀θ ≤ (1−η₀)θ` iff `η₀ ≤ 1/2` | true | none |
| 2.3 Lean | `η₀`, `ε₀(θ₀)` order; `cyl ξ (η₀l) l ⊆ cyl ξ l l` | matches Theorem 2.2 | true | none |
| 2.4 | `F = {x_n < ε}` | `∂F = {x_n = ε}` in the slab, not in the `(1−η₀)ε`-slab; README adds `0 ∈ ∂F` and uses `B_{1/10}`, as the survey's proof does | true | none |
| 3.1 Check | `a_k = (θ_k/l_k)b + α_kξ` | `y_n = −⟨b,y'⟩/α_k → −⟨b,y'⟩`; `‖x_n‖ < θ_k/(2α_k) < θ_k` | true | none |
| 3.1 Hölder exponent | `(η₀^m)^β = (1−η₀)^m` | `β = log(1−η₀)/log η₀ > 0` | true | none |
| 3.3 Lean vs Theorem 2.1 | quantifier order | `η₁, η₂` after `W` in Lean; only on `n` in source | weaker | C05 |
| 3.4 | half-space with normal `ν'` | slope `‖ν' − ν‖ ≤ ε`; `r₀^α = 1/2` gives `C ε r₀^{k(1+α)}` | true | none |
| 4.1 Check 3 | `g = tanh(t/√2)` | `g' = (1−g²)/√2`, `g'' = −√2 g g' = g³ − g` | true | none |
| 4.2 (Lemma 3.3) | iterate 3.3 | ratio `(η₁/η₂)θ/l ≤ ε`, `l' ≥ ε⁻¹η₁θ₀` (Savin p. 7) | true | none |
| 4.3 headline | Lean probe | statement elaborates with imported carriers | absent | R03 |
| 4.4 Lean `n = 0` | `volume` = unit mass at 0 | minimality gives `W(u 0) = 0`, so `u ≡ ±1`; the disjunction holds | true | none |
| 4.4 `n = 1` route | critical point at level `m ∈ (−1,1)` | first integral: `u'² = 2(W(u) − W(m))`; `u ≤ m` everywhere, contradicting surjectivity | true | none |
| 4.4 citation Savin 2010 §3 | its potential | `χ_{(−1,1)}`, not `C²` | wrong object | C02 |
| 4.5 Lean `n = 0` | `e = 0` | `fderiv u x 0 = 0`, so `hmono` fails: vacuous | true | none |
| 4.5 Check `n = 9` | dPKW 2011; MinimalCones §4.3 Check | monotone, limits `±1`, not 1-D | true | none |
| 4.6 | `u = tanh((⟨a,x⟩−c)/√2)` | `Δu = ‖a‖² g'' = u³ − u`; `fderiv u x e = g'·⟨a,e⟩ > 0` iff `⟨a,e⟩ > 0` | true | none |
| `IsHeteroclinic` | `W₀`, `w = tanh(t/√2)`; wrong model `w ≡ 0` | `deriv = (1−w²)/√2 = √(2W₀(w))`; `0 ≠ √(2W₀(0)) = 1/√2` | determines `w₀` | none |
| `cyl` | `ξ = e_n` | `{‖x'‖ < l, ‖x_n‖ < h}` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PDE §3.1 | main | yes | interior derivative estimates |
| 1.1 | PDE §3.4 | main | yes | Poisson integral on balls (pinned) |
| 1.2 | MinimalConesAndBernsteinProblem §1.1 | this PR | yes | definition |
| 1.2 | MinimalConesAndBernsteinProblem §1.2 | this PR | yes | `F₁`, `F₀`, `∂F` |
| 1.2 | GeometricMeasureTheory §6.1 | main | yes | Gauss–Green |
| 1.3 | AllenCahnPhaseTransitions §1.1 | this PR | yes | `W'` increasing near `−1` |
| 1.3 | AllenCahnPhaseTransitions §1.2 | this PR | yes | `w₀`, `H₀` |
| 1.3 | AllenCahnPhaseTransitions §2.1 | this PR | yes | comparison |
| 1.3 | AllenCahnPhaseTransitions §4.1 | this PR | yes | `β = 0` gives `C₂` |
| 1.4 | AllenCahnPhaseTransitions §2.1, §2.2 | this PR | yes | comparison, minimizers |
| 2.1 | AllenCahnPhaseTransitions §1.2, §2.1 | this PR | yes | profile, regularity |
| 2.1 | GeometricMeasureTheory §2.3 | main | yes | tangential area formula |
| 2.2 | AllenCahnPhaseTransitions §2.1, §4.1 | this PR | yes | |
| 2.3 | AllenCahnPhaseTransitions §4.1, §4.2 | this PR | yes | §3.4 also needed (R02) |
| 2.4 | MinimalConesAndBernsteinProblem §1.1, §1.2 | this PR | yes | density estimates |
| 2.4 | GeometricMeasureTheory §2.3 | main | yes | area formula for ABP |
| 3.4 | MinimalConesAndBernsteinProblem §1.2 | this PR | yes | |
| 4.1 | AllenCahnPhaseTransitions §1.1, §1.2, §2.1 | this PR | yes | monotone `W'`, classification, compactness |
| 4.1 | PDE §3.2 | main | yes | strong maximum principle |
| 4.2 | AllenCahnPhaseTransitions §4.2 | this PR | yes | uniform limits, signs |
| 4.3 | AllenCahnPhaseTransitions §3.4, §4.2, §5.4 | this PR | yes | blow-downs, transition layers, minimality |
| 4.4 | AllenCahnPhaseTransitions §1.2, §3.4, §4.1, §4.2 | this PR | yes | |
| 4.4 | MinimalConesAndBernsteinProblem §2.5 | this PR | yes | half-spaces `n ≤ 7` |
| 4.5 | AllenCahnPhaseTransitions §1.2, §3.4, §4.2, §5.4 | this PR | yes | §5.4 limits `±1` ⇒ minimizer |
| 4.5 | MinimalConesAndBernsteinProblem §4.1, §4.3 | this PR | yes | monotone sets, `n ≤ 8` |
| 4.6 | AllenCahnPhaseTransitions §1.1, §1.2 | this PR | yes | `W₀`, `w₀ = tanh(·/√2)` |

- Downstream use: 4.6 (Savin's theorem for `Δu = u³ − u`), 7 clauses: space → Mathlib `EuclideanSpace`; `C²` → `ContDiff`; equation → `Laplacian.laplacian`; monotone → `fderiv`; limits → `Tendsto`; `W₀`, `w₀ = tanh` → AllenCahnPhaseTransitions §1.1, §1.2; general case → 4.5 ← 4.3 ← 4.2 ← 3.3 ← 3.2 ← 1.1, and 1.1 fails to supply this (R01).
- Downstream use: 4.4, 5 clauses: minimizer → AllenCahnPhaseTransitions `IsLocalMinimizer` (§2.2); potential → `IsDoubleWell` (§1.1); profile → `IsHeteroclinic` (unique by `existsUnique_heteroclinic`); blow-down a half-space → AllenCahnPhaseTransitions §3.4 and MinimalConesAndBernsteinProblem §2.5; one-dimensionality → 4.3.
- Downstream use: 3.3, 6 clauses: cylinder → `cyl`; minimizer → `IsLocalMinimizer W (cyl ν l l) u`; `|u| ≤ 1`; slab; `η₁ < η₂` (C05); harmonic limit → 3.2 ← 1.1 (R01).
- Locators checked against the text: 15 sampled targets. Savin 2009 (author's copy): Theorems 2.1–2.4, Lemma 3.3, proofs of Theorems 2.3/2.4, Proposition 5.1, Lemmas 5.2–5.4, (15), (25)–(35), §6 Claims 1–2, Proposition 7.1, Lemmas 8.1–8.3, 9.1, 9.2, §10. Survey (author's copy): §4.3, Theorems 5.2, 5.3, Lemma 5.4, §6 (Proposition 6.1, Lemmas 6.2–6.4), Corollary 7.2, Theorems 10.1, 10.2, Lemma 10.3. Savin 2010 §3. Birindelli–Demengel, proof of Theorem 4.1 (Claims 1–2).
- Library declarations opened at the pin: Mathlib `InnerProductSpace.HarmonicAt`/`HarmonicOnNhd` (`Analysis/InnerProductSpace/Harmonic/Basic.lean`), `laplacian_eq_iteratedDeriv_real` (`Analysis/InnerProductSpace/Laplacian.lean`); AllenCahnPhaseTransitions `IsDoubleWell`, `IsLocalMinimizer`, `existsUnique_heteroclinic`; MinimalConesAndBernsteinProblem `IsLocalPerimeterMinimizer`, `measureBoundary`.
- Cross-roadmap citations resolved: 26 rows above (PDE, GeometricMeasureTheory on main; AllenCahnPhaseTransitions, MinimalConesAndBernsteinProblem, GeometricCurrents G6.3 in this PR); PDE's Scope section read for C04.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. A probe file with `#check @` of all eight declarations showed every binder in the declaration's own type. The witness of R01 closes, and the statements of R03 and of the corrected 1.1 elaborate.
- One-tactic probe: no declaration closes in one tactic. `harmonicOnNhd_of_viscosity` is vacuous rather than trivial (R01).
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The only other automatic-check failure is the imports rule (N01). No change outside the PR's own folders.
- Overlap check: read PDE, RiemannianGeometry/MinimalSurfaces, GeometricCurrents (main and open heads), and AllenCahnPhaseTransitions and MinimalConesAndBernsteinProblem (this PR). The objects they share with this roadmap: harmonic functions and maximum principles, owned by PDE; perimeter minimizers and minimizing cones, owned by MinimalConesAndBernsteinProblem; the Allen–Cahn foundations and the `n ≤ 3` theorem, owned by AllenCahnPhaseTransitions; excess-decay regularity, owned by GeometricCurrents G6.3. The flatness regularity of 3.4 is a distinct statement (Hausdorff flatness in place of excess). Searching "Allen–Cahn", "improvement of flatness", "De Giorgi's conjecture" and "heteroclinic" found no other owner among the open roadmap pull requests.

Source independence: 20 passages compared with 4 sources (8-word runs shared: only titles and one formula fragment); largest share Savin 2009, about 24 of 47 locators. Contents compared with Savin 2009 §§3–10: the layers follow the dependency order (§5, §§7–10, §6, §3), which the *Needs* lines force (3.2 needs 1.4 and 3.1, 3.1 needs 2.3, 4.2 needs 3.3); Savin's own order puts §3 first. Result: independent.

Research link: Layers 2–4 are Savin's proof (Ann. of Math. 2009) of De Giorgi's 1978 conjecture for `n ≤ 8` under the limits `±1`, and the sharpness for `n ≥ 9` is del Pino–Kowalczyk–Wei (2011). This rests on the README's Summary and the §4.1 Checks, and on Savin 2009's abstract.

Scope: mainstream mathematics — Savin, Ann. of Math. 169 (2009) 41–78 (DOI landing page annals.math.princeton.edu/2009/169-1/p02) carries every headline; the set statements come from Savin's survey in Current Developments in Mathematics 2009, International Press (DOI 10.4310/cdm.2009.v2009.n1.a3). No author matches kim-em.

## Not verifiable

- Caffarelli–Córdoba 1993 and 1995 (cited in 1.2, 2.4, 3.4): not fetched (Differential Integral Equations, CPAM). The same statements were checked in the Savin survey.
- Berestycki–Hamel–Monneau 2000, Barlow–Bass–Gui 2000, Farina 1999 (4.1): not read. The route was checked against Birindelli–Demengel, proof of Theorem 4.1.
- Alberti–Ambrosio–Cabré 2001, §1 (4.1): the DOI resolves only to a paywalled Springer page (uncertified).
- Savin 2009 and the survey were read in the author's copies on his own page. These have their own pagination, so only theorem and lemma numbers, not printed pages, were matched to the README.

## Source issues

- **Error** in Savin survey at Theorem 5.3, p. 14: the survey states the Harnack inequality for minimal boundaries without assuming `0 ∈ ∂E`, concluding in `B_{1/2}`; the half-space `{x_n < ε}` violates it. It should assume `0 ∈ ∂E` and conclude in `B_{1/10}`, as the proof on p. 22 does; affects a stated result.
- **Misprint** in Savin 2009 at §6, p. 16: the contradiction hypothesis is written `θ ≥ θ₀`. It should be `θ_k ≥ θ₀`; affects nothing.

## For the human reviewers

- none
