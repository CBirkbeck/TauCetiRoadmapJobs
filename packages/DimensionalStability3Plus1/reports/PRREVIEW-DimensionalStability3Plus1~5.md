# Review of DimensionalStability3Plus1 (pull request #3910 at 6dc7ed7)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired. Item 1.4 now rests on suppliers that work on `r > 0` (SymplecticGeometry, IntegrableSystems §4.2 for `d = 3`; BertrandsTheoremAndTheKeplerProblem 1.2 for `d ≥ 5`), and `Suggested.lean` states the form classification of 3.4 and the quantum half of 4.1 on smooth compactly supported functions; the four new statements are true and elaborate. There are five small corrections and four format notes, none blocking; the scope question stays with the human reviewers.

## C01 — The `d = 3` bound of 3.4 is now `−k² ‖u‖²`, four times weaker than the sharp bound

The statement and its route now agree, and the statement is true, but `coulombForm_three_ge` no longer records the constant a library would want. The sharp bound is `−(k²/4) ‖u‖²`: for `u = e^(−k|x|/2)` one has `∫|∇u|² = (k²/4)‖u‖²` and `∫u²/|x| = (k/2)‖u‖²`, so the form equals `−(k²/4)‖u‖²`. It follows from `∫u²/|x| ≤ ‖u‖ ‖∇u‖`, which is HardyAndRellichInequalitiesInSeveralVariables 1.1 at `p = 1`, `s = 0`, `n = 3` (constant `1/2`) applied to `u²`. Either state the sharp constant with that instance in the route and the supplier contract, or say in 3.4 that `−k²` is not sharp and give the sharp value.

## C02 — 3.4, the summary, the supplier contract and the module docstring still say `H¹(ℝ^d)`, while every statement is on smooth compactly supported functions

The heading of 3.4 ("`H¹(ℝ^d)` quadratic-form classification"), the summary (line 3), the contract (line 109, "`H¹(ℝ^d)` Hardy inequality on `C_c^∞(ℝ^d \ {0})`") and the module docstring ("state the `H¹` quadratic-form headline targets") name a space on which no target is stated; for `d ≥ 5` the form is not defined on all of `H¹` (`u = |x|^(−a)` cut off, `1 ≤ a < d/2 − 1`, has infinite potential integral). Say `C_c^∞(ℝ^d \ {0})` in these four places, or add one sentence that for `d = 3` and for `d = 4`, `k ≤ 1`, the bounds extend to `H¹` by density. Also, `coulombForm_three_ge` is stated for all smooth compactly supported `u` on `ℝ³` (no condition at the origin), which is true and wider than the README's `C_c^∞(ℝ³ \ {0})`; say so in 3.4.

## C03 — QuantumFoundations is still cited without a section

Lines 5, 74, 78 and 105 cite QuantumFoundations for the dilation group and the scaling of the kinetic and potential forms. It is §8.1 (coordinate changes and flow pullbacks: the unitary `(U_T f)(y) = |det T|^(−1/2) f(T⁻¹y)`). Cite §8.1.

## C04 — The unit ball of the norm in 2.1 is not a regular hexagon

Line 44 says the unit ball of `max(|x|, |y|, |x − y|)` "is the regular hexagon with vertices `±(1, 0), ±(1, 1), ±(0, 1)`". Its Euclidean side lengths are `1, 1, √2` (from `(1,0)` to `(1,1)`, from `(1,1)` to `(0,1)`, from `(0,1)` to `(−1,0)`), so it is an affine image of a regular hexagon, not a regular one. Write "the hexagon with vertices …" or "affinely regular hexagon". The self-perimeter `6` and the parallelogram computation `1 + 4 = 5 ≠ 4` are correct.

## C05 — 1.4 and 4.1 do not say which notion of Lyapunov stability is meant, and the `d = 4` case has no supplier to borrow it from

The `d = 3` and `d ≥ 5` cases inherit a notion from their suppliers, but the `d = 4` drift argument and the conjunction in 4.1 are this roadmap's own. BertrandsTheoremAndTheKeplerProblem 1.2 states instability as the negation of `IsLyapunovStable` of LyapunovStabilityOfODEs 1.2 for the field on `ℝ × ℝ` (a notion defined for any field, and local at the equilibrium). Name that notion in 1.4, and give the instance the suppliers are applied at: mass `m = 1`, `ℓ = L`, potential `U(r) = −k/((d − 2) r^(d−2))`, for which `3U′ + rU″ = (4 − d) k r^(1−d)`.

## N01 — The parenthesis on the linearization in 1.4 holds for `d = 3` only

The lead sentence of 1.4 (line 34) says the eigenvalues `±i√(−G′(r₀))` have zero real part; for `d ≥ 5` they are `±√(G′(r₀))`, real, as 4.2 says. Move the parenthesis into the `d = 3` bullet.

## N02 — The Layer 2 theorems are called "supporting lemmas" in the module docstring, but nothing uses them

`ngonPerimeter_lt_two_pi` and `ngonPerimeter_tendsto` follow from `Real.sin_lt` and the continuity of `Real.sinc`, and no statement of Layers 1, 3 or 4 uses them. "Sanity checks" would describe them.

## N03 — `AllCircularOrbitsStable` names the restoring condition `G′(r₀) < 0`, not stability

The Conventions call it the "stability predicate"; stability is the content of 1.4.

## N04 — The Gołąb and Landau–Lifshitz citations have no page, statement number or edition

A reader cannot find the statement about the values `6` and `8`.

## Questions for the author

- Landau–Lifshitz §35 treats, as far as I recall, `−β/r²` in three dimensions. Which source states the `d`-dimensional classification of 3.2 and 3.3, and is it Tangherlini §3? I could read neither text.
- Volume 20 of the Amsterdam Proceedings is usually dated 1918 (communicated 1917). Which year does the printed issue carry? I could not read it.

## Previous findings

- R01 — repaired: 1.4 reads "`IntegrableSystems` §4.2 gives a Lyapunov-stable (non-asymptotic) equilibrium of the reduced system on `T*ℝ_(>0)`" and "`BertrandsTheoremAndTheKeplerProblem` 1.2 gives instability"; both sections state this. The unnamed notion is C05.
- R02 — repaired: `coulombForm_three_ge`, `coulombForm_four_nonneg_iff`, `coulombForm_unbounded_of_five_le`, `QuantumCoulombStable`, `quantumCoulombStable_iff` are stated; the docstring names the classical statement of 1.4 as not statable from Mathlib.
- C01 — repaired by weakening: "bounded below by `-k² ‖u‖²` for every `k > 0`", which the stated route proves. The lost sharp constant is C01.
- C02 — partly repaired: the body of 3.4 says "on `C_c^∞(ℝ^d \ {0})`"; the heading, summary, contract and docstring keep `H¹`. Now C02.
- C03 — not repaired: "`QuantumFoundations` (unitary dilation scaling of kinetic and homogeneous potential forms)", no section. Now C03.
- C04 — partly repaired: the docstring says "Layers 1.1–1.3, 2.2, and 3.1–3.3 are supporting lemmas". Now N02.
- C05 — repaired: "the hexagonal norm `‖(x, y)‖ = max(|x|, max(|y|, |x - y|))`" with the pair `u = (1, 0)`, `v = (0, 1)`. The word "regular" is C04.
- N01 — not repaired (N03). N02 — not repaired (N04).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 `d = 3` via IntegrableSystems §4.2 | `U = −k/r`, `m = 1` | `U_ℓ″(r₀) = −G′(r₀) = k r₀^(−3) > 0`: nondegenerate minimum; §4.2 states Lyapunov stability of `(r₀, 0)` on `T*ℝ_(>0)` | applies | none |
| 1.4 `d = 4` | `L² = k` | `G(r) = k/r³ − k r^(−3) = 0` for `r > 0`; `(r₀ + εt, ε)` solves | true | C05 (notion) |
| 1.4 `d ≥ 5` via Bertrand 1.2 | `U = −k/((d−2)r^(d−2))`; `d = 5`, `k = 3` | `3U′ + rU″ = 3k r^(1−d) + (1−d)k r^(1−d) = (4−d)k r^(1−d) < 0`; `d = 5`: `U = −1/r³`, `−3/r⁴` | applies | none |
| 2.1 hexagonal norm | sides; `u = (1,0)`, `v = (0,1)` | norms of sides `(0,1), (−1,0), (−1,−1)`: `1, 1, 1`, perimeter `6`; Euclidean sides `1, 1, √2`; `‖u+v‖ = 1`, `‖u−v‖ = 2`, `5 ≠ 4` | true; not regular | C04 |
| 3.4 `coulombForm_three_ge` | `u = e^(−k r/2)`; Hardy route; `x = 0` | `T = (k²/4)N`, `W = (k/2)N`, form `−(k²/4)N ≥ −k²N`; route: `s² − 2k√N s ≥ −k²N`; `u²/‖0‖ = 0`, `1/|x|` locally integrable in `ℝ³` | true, not sharp | C01 |
| 3.4 `coulombForm_four_nonneg_iff` | `k ≤ 1`; `k > 1` | Hardy constant `(4−2)²/4 = 1`: `∫|∇u|² ≥ ∫u²/|x|²`; supplier 1.3: for `c < 1` a `u` with `c∫|∇u|² < ∫u²/|x|²`, take `c = 1/k` | true both ways | none |
| 3.4 `coulombForm_unbounded_of_five_le` | `u_λ = λ^(d/2) u(λx)`; `C < 0`; `d = 5` | `λ²T − kλ^(d−2)W`, `d − 2 ≥ 3`: `→ −∞`, `∫u_λ² = ∫u²`; `d − 2` in ℕ is `3` at `d = 5`, no truncation | true | none |
| `QuantumCoulombStable`, `quantumCoulombStable_iff` | `d = 3, 4, 5` | `d = 3`: `M = k²`; `d = 4`, `k = 2`: a `u` with form `< 0`, dilation scales form by `λ²`, norm fixed: unbounded; `d ≥ 5`: previous row | true | none |
| 4.1 in prose | `d = 3, 4, 5` | stable and bounded; drift and `k > 1` fails; unstable and unbounded | true given 1.4, 3.4 | C05 |

The rows for the untouched statements (1.1–1.3, 2.2, 3.2, 3.3, the scalar 4.1, 4.2, the Hardy contracts) stand as in the previous review, of `65b77a1`.

- Source locators checked against the text: 0 (none of the four cited works is readable); the changed passages cite roadmaps only, and those were read.
- Library at the pin: no `IsLyapunovStable` in the pinned Mathlib or Tau Ceti (the docstring's "not statable" claim holds); no Hardy inequality on `ℝ^d` in either.
- Cross-roadmap citations resolved: SymplecticGeometry IntegrableSystems §4.2 (main: "a nondegenerate minimum r₀ of V_ℓ gives a Lyapunov-stable elliptic equilibrium"); BertrandsTheoremAndTheKeplerProblem 1.2 (open, new roadmap; `not_isLyapunovStable_of_circular`); HardyAndRellichInequalitiesInSeveralVariables 1.1, 1.3 (open, new roadmap); QuantumFoundations §8.1 (main).
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` as the only warning (15 theorems). The elaborated types of the five new declarations were compared with the README: no binder lost. One-tactic probe (`simp`, unfolding, `omega`) closes none of the four new theorems.
- Changes outside the folder: none. Title and description read against the head: it adds the roadmap, names the five suppliers and the replacement of the LyapunovStabilityOfODEs citations; no sentence contradicted.
- Overlap check: read HardyAndRellichInequalitiesInSeveralVariables, NBodyProblemAndCentralConfigurations, BertrandsTheoremAndTheKeplerProblem (the main and results lists are empty); stability at a minimum of the effective potential: SymplecticGeometry IntegrableSystems §4.2; instability at a maximum: BertrandsTheoremAndTheKeplerProblem 1.2; several-variable Hardy: HardyAndRellichInequalitiesInSeveralVariables 1.1; this roadmap owns only the specialisation to `k r^(1−d)`; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the changed passages cite roadmaps and none of the four cited texts (Ehrenfest, Tangherlini, Gołąb, Landau–Lifshitz) could be read; largest share Ehrenfest and Tangherlini, 5 each of 15 locators; contents not compared (no layer added, removed or reordered).

Research link: none found. The README calls the results classical (Ehrenfest 1917, Tangherlini 1963, Landau–Lifshitz §35) and names no later research that uses its targets. Rests on the README.

## Not verifiable

- Ehrenfest 1917 (the Amsterdam Proceedings host is in no licence class), Tangherlini 1963 (paywalled), Gołąb 1932 and Landau–Lifshitz §35 (no legal copy found): locators not checked against the texts.
- The external formalization named under Provenance was not opened; no statement of the review relies on it.

## Source issues

- none

## For the human reviewers

- **Scope.** Most Lean statements are elementary calculus on real scalars; the sources are two physics papers (1917, 1963), a textbook section and a 1932 paper used for two examples. No later theory using the targets is named.
- **Scope.** "3 + 1" is a physical reading: the README takes the temporal axis "by construction" (lines 3, 9, 96); the mathematical content is `d = 3` among `d ≥ 3`.
- **Licence.** The README's Provenance section (line 113) says the scalar layers were formalized in an outside repository of the author's; its licence was not read and the Lean file was not compared with it.
- **Not tested.** None of the four references could be read, so wording and arrangement were not compared with any source.
