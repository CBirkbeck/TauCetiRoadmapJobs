# Review of DimensionalStability3Plus1 (pull request #3910 at 65b77a1)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. The stability step 1.4 applies two theorems of LyapunovStabilityOfODEs to the radial field on `(0, ∞) × ℝ`, but that roadmap assumes a field that is `C¹` on the whole space and says it does not treat fields on an open subset; and `Suggested.lean` states only scalar calculus, while the form classification of 3.4, which is the roadmap's statement about an operator, is statable against Mathlib and absent. Most of the previous review's findings are repaired. There are five small corrections and two format notes, none blocking; the scope question stays with the human reviewers.

## R01 (P2) — Item 1.4 applies LyapunovStabilityOfODEs 3.1 and 5.3 to a field that is not `C¹` on the whole space, which both theorems require

An implementer who follows 1.4 cannot apply either cited theorem. LyapunovStabilityOfODEs fixes in its Conventions a field `f : E → E` with `ContDiff ℝ 1 f` on all of `E` and says "Fields defined only on an open subset are not treated"; `isLyapunovStable_of_lyapunov` and `not_isLyapunovStable_of_re_pos` both carry the hypothesis `hf : ContDiff ℝ 1 f`. The field of 1.4 (line 34) is `(r, v) ↦ (v, L²/r³ − k r^(1−d))` on `(0, ∞) × ℝ`. For `L ≠ 0` it is unbounded as `r → 0⁺`, so it has no `C¹` extension to `ℝ²`; the total function `radialForce` takes the value `0` at `r = 0` and is discontinuous there. The `d ≥ 5` case cites 5.3 only, so it has no applicable supplier at all. 1.4 also does not say which notion of Lyapunov stability is meant for an equation on an open set.

Two repairs are available. Either state the localisation here as a target: `IsLyapunovStable f x₀` (which is defined for any `f : E → E`) is unchanged when `f` is replaced by a `C¹` field that agrees with it on a ball about `x₀`, and apply 3.1 and 5.3 to such a modification of the radial field. Or drop the two citations and cite the owners that work on `r > 0`: SymplecticGeometry, IntegrableSystems §4.2 for `d = 3` (a nondegenerate minimum of the effective potential gives a Lyapunov-stable equilibrium of the reduced system on `T*ℝ_(>0)`), and BertrandsTheoremAndTheKeplerProblem 1.2 for `d ≥ 5` (instability at a maximum; its Check with `U = −1/r³` is the case `d = 5`). The `d = 4` case needs no supplier: with `L² = k` the force vanishes for every `r`, and `(r₀ + εt, ε)` is a solution.

## R02 (P2) — `Suggested.lean` states the scalar calculus only; the classification of 3.4 is statable at the pins and absent, and the Layer 4 theorem is a stand-in for the statement 4.1 makes

All eleven theorems of the file are about real numbers: none mentions a function on `ℝ^d`, an integral, a solution of an equation or a form. `spacetime_four_of_stability` follows from `allCircularOrbitsStable_iff` and `bddBelowAllCouplings_iff` by rewriting and `omega` (checked on a copy of the file), so it tests nothing beyond them, and 4.1 itself calls it "the scalar counterpart" of the statement it makes. The statement of 3.4 needs only Mathlib. On a copy of the file the following elaborates, and so does the `d ≥ 5` statement (for every `C` there is a smooth `u` with compact support away from `0` whose form value is below `−C ∫ u²`):

```lean
theorem coulombForm_three_ge {k : ℝ} (hk : 0 < k) (u : EuclideanSpace ℝ (Fin 3) → ℝ)
    (hu : ContDiff ℝ ⊤ u) (hc : HasCompactSupport u) :
    -(k ^ 2 / 4) * ∫ x, u x ^ 2 ≤
      (∫ x, ‖fderiv ℝ u x‖ ^ 2) - k * ∫ x, u x ^ 2 / ‖x‖ := by
  sorry
```

State the three cases of 3.4 in `Suggested.lean` on such functions (the bound for `d = 3`; bounded below iff `k ≤ 1` for `d = 4`; unbounded below for `d ≥ 5`), and state the quantum half of 4.1 with them. The classical half needs a notion of Lyapunov stability, which the pinned libraries do not have (it is declared in LyapunovStabilityOfODEs' own `Suggested.lean`, which cannot be imported): say so in the module docstring, which at present names no headline as not statable. The scalar theorems can stay as the lemmas of Layers 1 and 3; the docstring should then call them that and not "headline".

## C01 — The route of 3.4 gives the bound `−k² ‖u‖²` at `d = 3`, not the stated `−(k²/4) ‖u‖²`

3.4 (lines 74–75) derives the `d = 3` bound from the Hardy constant `(d − 2)²/4 = 1/4` and dilation. Hardy with Cauchy–Schwarz gives `W = ∫|u|²/|x| ≤ ‖u‖ (∫|u|²/|x|²)^(1/2) ≤ 2 ‖u‖ √T`, and then 3.2 gives `−(kW)²/(4T) ≥ −k² ‖u‖²`. The stated constant (true: it is the hydrogen ground-state energy, attained at `e^(−k|x|/2)`) needs `W ≤ ‖u‖ √T`. That inequality is HardyAndRellichInequalitiesInSeveralVariables 1.1 at `p = 1`, `s = 0`, `n = 3` (constant `1/2`) applied to `u²`: `∫u²/|x| ≤ ½ ∫ 2|u||∇u| ≤ ‖u‖ ‖∇u‖`. Name that instance in the route and in the supplier contract, which now lists only `p = 2`.

## C02 — 3.4 names two domains, and on `H¹(ℝ^d)` the form is not defined for `d ≥ 5`

"on `C_c^∞(ℝ^d \ {0})` / `H¹(ℝ^d)`" (line 74) leaves the domain open, and the summary speaks of the "`H¹(ℝ^d)` quadratic form classification". For `d ≥ 5` take `u = |x|^(−a)` near `0`, cut off, with `1 ≤ a < d/2 − 1`: then `u ∈ H¹` (since `2(a + 1) < d`) and `∫|u|²/|x|^(d−2) = ∞` (since `2a + d − 2 ≥ d`). State the three cases on `C_c^∞(ℝ^d \ {0})`, and add that for `d = 3` and `d = 4` (`k ≤ 1`) the bounds extend to `H¹` by density.

## C03 — QuantumFoundations is cited without a section

Lines 5, 74, 78 and the contract (line 105) cite QuantumFoundations for the dilation group and the scaling of kinetic and potential forms without saying where. It is §8.1: the unitary `(U_T f)(y) = |det T|^(−1/2) f(T⁻¹y)` on `L²(ℝⁿ)` for invertible linear `T`, with the transformation of kinetic energy and potentials. Cite §8.1.

## C04 — The two Layer 2 theorems in `Suggested.lean` ask an implementer for nothing and serve no other layer

`ngonPerimeter_lt_two_pi` is Mathlib's `Real.sin_lt` at `π/n` multiplied by `2n` (a five-line proof compiles on a copy of the file), and `ngonPerimeter_tendsto` is the continuity of `Real.sinc` at `0`; the README itself gives these two lemmas as the source. No statement of Layers 1, 3 or 4 uses Layer 2, and the summary does not mention it. Keep them in the README as Checks of 2.2, or mark them in the Lean file as sanity checks; they are not headline theorems.

## C05 — 2.1 does not say which norm the "hexagonal norm" is

"Formalize the planar norms on `ℝ²` whose unit circles have self-perimeters `6` … and `8`" (line 44) is not a statement an implementer can write down. One choice: `‖(x, y)‖ = max(|x|, |y|, |x − y|)`, whose unit ball is the hexagon with vertices `±(1,0), ±(1,1), ±(0,1)`; each side has norm `1`, so the self-perimeter is `6`, and with `u = (1,0)`, `v = (0,1)` one gets `‖u+v‖² + ‖u−v‖² = 1 + 4 = 5 ≠ 4`. Give the formula and say that the parallelogram law fails on this pair.

## N01 — `AllCircularOrbitsStable` names the restoring condition `G'(r₀) < 0`, not stability

The Conventions call it the "stability predicate"; the Lean docstring calls it a restoring predicate. Stability is the content of 1.4. A name such as "all circular orbits restoring" would keep the two apart.

## N02 — The Gołąb and Landau–Lifshitz citations have no page, statement number or edition

2.1 cites Gołąb (1932) by volume only, and Landau–Lifshitz is cited by section without an edition; a reader cannot find the statement about the values `6` and `8`.

## Questions for the author

- Landau–Lifshitz §35 treats, as far as I recall, `−β/r²` in three dimensions (critical constant `1/4` in the normalisation of 3.4). Which source states the `d`-dimensional classification of 3.2 and 3.3, and is it Tangherlini §3? I could read neither text.
- Volume 20 of the Amsterdam Proceedings is usually dated 1918 (communicated 1917). Which year does the printed issue carry? I could not read it.

## Previous findings

- R01 (no `Suggested.lean`) — repaired: the file exists, builds, and defines `radialForce`, `dilationEnergy` and the two predicates with real bodies; the Conventions define the predicates in prose (lines 11–12).
- R02 (linearization contract) — partly repaired: 1.4 now reads "linearization does not apply" and uses the energy function `V(r, v) = v²/2 + U(r) − U(r₀)`, with IntegrableSystems §4.2 cited; the cited theorems of LyapunovStabilityOfODEs need a globally `C¹` field. Now R01.
- R03 (3.4 not a statement) — repaired: 3.4 states the three cases (`−(k²/4)‖u‖²` at `d = 3`; `k ≤ 1` at `d = 4`; unbounded for `d ≥ 5`). The domain and the route to the constant are C01 and C02.
- R04 (Hardy contract) — repaired: the contract carries "absolutely continuous on every `[a, b] ⊂ (0, ∞)` with `F(x) → 0` as `x → 0⁺`" and cites HardyAndRellichInequalitiesInSeveralVariables §1.1, §1.3.
- R05 (Layer 2 values) — repaired: "self-perimeters `6` … and `8`"; "the regular `n`-gon inscribed in the unit circle", `n ≥ 3`.
- R06 (path and bridge claims) — repaired: the summary and scope no longer claim them; scope says "elementary `n`-gon / normed-plane checks".
- R07 (headline about free reals) — partly repaired: 4.1 states the lock on the equation and the form in prose; the Lean file keeps the scalar statement only. Now R02.
- R08 (no locators) — repaired at section level for Ehrenfest, Tangherlini and Landau–Lifshitz; Gołąb has none (N02).
- C01 (natural-number exponent) — repaired: `lam ^ ((d : ℤ) - 2)`.
- C02 (empty description) — repaired: the description says it adds the roadmap and lists the five suppliers.
- N01 (LaTeX) — repaired. N02 (Provenance) — repaired: one line.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `circular_orbit_exists` | general `d`; `d = 0, 1` | `L² = k r₀^(4−d) > 0`; `d=0`: `L² = k r₀⁴`; `d=1`: `L² = k r₀³` | true | none |
| 1.2 `deriv_radialForce_at_orbit` | general; `d = 0, 1, 3, 4, 5` | `−3L²/r₀⁴ + (d−1)k r₀^(−d)` with `L² = k r₀^(4−d)`: `(d−4)k r₀^(−d)`; `d=0`: `−4k`; `d=1`: `−3k/r₀` | true | none |
| 1.3 both statements | `d = 3, 4, 5` | signs `−, 0, +`; for `d ≥ 4` an orbit exists by 1.1 with `G' ≥ 0` | true; holds as `d < 4` without `3 ≤ d` | none |
| 1.4 `d = 3` via supplier 3.1 | field at `r → 0⁺`, `L ≠ 0` | `L²/r³ → ∞`; supplier needs `ContDiff ℝ 1 f` on `E` | supplier not applicable | R01 |
| 1.4 `d = 4` | `L² = k`, start `(r₀, ε)` | `radialForce L k 4 r = k/r³ − k (r³)⁻¹ = 0`; solution `(r₀ + εt, ε)` | true | none |
| 1.4 `d ≥ 5` via supplier 5.3 | linearization `[[0,1],[G',0]]` | eigenvalues `±√G'`, `G' = (d−4)k r₀^(−d) > 0`; same `C¹` hypothesis | true; supplier not applicable | R01 |
| 2.1 self-perimeters | sup norm; `max(|x|,|y|,|x−y|)` | `4 × 2 = 8`; `6 × 1 = 6`; parallelogram `5 ≠ 4` | true; norm unnamed | C05 |
| 2.2 n-gon | `n = 0, 3, 6`; limit | `0`; `3√3 ≈ 5.196`; `6`; `2n·(π/n) = 2π` bound by `sin x < x` | true, one library lemma | C04 |
| 3.2 `d = 3` | all real `λ`, `T > 0` | `T(λ − kW/(2T))² − (kW)²/(4T)` | true | none |
| 3.2 `d = 4` | `kW ≤ T`; `kW > T` | `λ²(T − kW) ≥ 0`; `→ −∞` | true for all real `T, W, k` | none |
| 3.2 `d ≥ 5` | `d = 5`, any `T` | `λ²T − kλ³W → −∞` | true | none |
| 3.3 | `d = 3, 4, 5` | bounded by 3.2; fails at `k = 2T/W`; fails for all `k` | true | none |
| 3.4 `d = 3` | `u = e^(−k r/2)`; Hardy route | `T = k²/4`, `W = k/2`, value `−k²/4` attained; route gives `−k²` | true; route short of constant | C01 |
| 3.4 `d = 4` | Hardy constant | `(4−2)²/4 = 1`; supplier's `(2/(n−2))² = 1` | true on `C_c^∞(ℝ⁴∖{0})` | none |
| 3.4 `d ≥ 5` on `H¹` | `u ~ |x|^(−a)`, `1 ≤ a < d/2 − 1` | `u ∈ H¹`, potential integral `∞` | domain open | C02 |
| Hardy contracts | supplier text | half-line constant `4` at `p = 2` (reciprocal `1/4`); `(2/(d−2))²` at `p = 2, s = 0` | match | none |
| 4.1 scalar | `d = 3, 4, 5` | each conjunct alone ⇔ `d = 3`; proof by two rewrites and `omega` | true; stand-in | R02 |
| 4.1 on carriers | `d = 3, 4, 5` | stable + bounded; drift + `k > 1` fails; eigenvalue `+√G'` + unbounded | true given 1.4, 3.4 | R01, R02 |
| 4.2 | `d = 4`, `d = 5` | as the rows of 1.4 and 3.4 | true | none |

- Downstream use: the lock of 4.1 (README 4.1), 5 clauses: radial equation and equilibrium → 1.1, 1.4; Lyapunov stability → LyapunovStabilityOfODEs 1.2 (definition), theorems not applicable (R01); form `q_k` → 3.4; bounded below for all `k` → 3.4 with HardyAndRellichInequalitiesInSeveralVariables 1.1, 1.3; `d ≥ 3` → Conventions.
- Downstream use in Lean: 3.4 at `d = 3` and `d ≥ 5` written on a copy of the file against Mathlib alone; both elaborate (R02).
- Source locators checked against the text: 0 of the four cited works (none readable); the seeded sample was checked by computation, and against the supplier roadmaps where it cites them.
- Library declarations opened at the pin: `Real.sin_lt` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean), `Real.continuous_sinc` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Sinc.lean); no `IsLyapunovStable` in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: LyapunovStabilityOfODEs Conventions, 1.2, 3.1, 5.3 and its `Suggested.lean` (main); SymplecticGeometry IntegrableSystems §4.2 (main); QuantumFoundations §8.1, §9.5 (main); HardyHilbertAndCarlemanInequalities 2.3 `hardy_deriv_le` (main); HardyAndRellichInequalitiesInSeveralVariables 1.1, 1.3 (open); BertrandsTheoremAndTheKeplerProblem 1.2 (open).
- Dependency check: `depcheck: 51 roadmaps, 246 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` as the only warning; the 16 elaborated signatures were compared with the README statements, no binder lost, nothing changed. One-tactic probes: `simp` closes none of 1.1, 3.2; Layer 2 and 4.1 as in C04 and R02.
- Changes outside the folder: none. Description read against the head: it adds a roadmap, names the five suppliers and the open dependency; no sentence contradicted.
- Overlap check: read HardyAndRellichInequalitiesInSeveralVariables, BertrandsTheoremAndTheKeplerProblem, NBodyProblemAndCentralConfigurations, RigidBodyAndTheEulerTop (the main and results lists are empty); stability at a minimum of the effective potential: SymplecticGeometry IntegrableSystems §4.2; instability at a maximum: BertrandsTheoremAndTheKeplerProblem 1.2; several-variable Hardy: HardyAndRellichInequalitiesInSeveralVariables 1.1; this roadmap owns only the specialisation to `k r^(1−d)`; nothing else shared.

Source independence: 0 passages compared with 0 sources: none of the four cited texts (Ehrenfest, Tangherlini, Gołąb, Landau–Lifshitz) could be read; largest share Ehrenfest and Tangherlini, 5 each of 15 locators; contents not compared (the four layers are not a run of sections of one paper as far as the locators show: Ehrenfest §1–2 is cited in Layer 1 only).

Research link: none found. The README calls the results classical (Ehrenfest 1917, Tangherlini 1963, Landau–Lifshitz §35) and names no later research that uses its targets. Rests on the README.

## Not verifiable

- Ehrenfest 1917 (the Amsterdam Proceedings host is in no licence class), Tangherlini 1963 (paywalled), Gołąb 1932 and Landau–Lifshitz §35 (no legal copy found): locators not checked against the texts.
- The external formalization named under Provenance was not opened; no statement of the review relies on it.

## Source issues

- none

## For the human reviewers

- **Scope.** The Lean statements are elementary calculus on real scalars; the sources are two physics papers (1917, 1963), a textbook section and a 1932 paper used for two examples. No later theory using the targets is named.
- **Scope.** "3 + 1" is a physical reading: the README takes the temporal axis "by construction" (lines 3, 9, 96); the mathematical content is `d = 3` among `d ≥ 3`.
- **Licence.** The README's Provenance section (line 113) says the scalar layers were formalized in an outside repository of the author's; its licence was not read and the Lean file was not compared with it.
- **Not tested.** None of the four references could be read, so wording and arrangement were not compared with any source.
