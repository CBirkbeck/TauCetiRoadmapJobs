# Review of DimensionalStability3Plus1 (pull request #3910 at bf032c8)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the repair of 1.4 now calls the bare potential `U(r) = -k / ((d - 2) r^(d - 2))` the effective potential and asserts `U' = -G` and a minimum at `r₀`, which is false (the centrifugal term is missing; `U` has no critical point). The other repairs are correct: the sharp constant `−k²/4`, the `C_c^∞(ℝ^d \ {0})` wording, QuantumFoundations §8.1 and the affinely regular hexagon all check. There are two small corrections and three format notes, none blocking; the scope question stays with the human reviewers.

## R01 (P2) — In 1.4 the function called the effective potential is the bare potential, so "`U' = -G`" and "nondegenerate minimum" are false as written

The `d = 3` bullet of 1.4 (line 35) says "`r₀` is a nondegenerate minimum of the effective potential `U(r) = -k / ((d - 2) r^(d - 2))` (`U' = -G`)". For this `U`, `U'(r) = k r^(1−d) > 0` for every `r > 0`, so `U` is strictly increasing and has no critical point, let alone a minimum; and `−G(r) = k r^(1−d) − L²/r³`, which differs from `U'` by `L²/r³` (at a circular orbit `L² = k r₀^(4−d) ≠ 0`). An implementer who applies IntegrableSystems §4.2 to the function written finds nothing to apply it to. §4.2 is about `V_ℓ = ℓ²/(2mr²) + V`, and BertrandsTheoremAndTheKeplerProblem 1.2 separates `U` from `U_ℓ` in the same way (`U_ℓ″(r₀) = (3U′(r₀) + r₀U″(r₀))/r₀`).

The smallest change: "`r₀` is a nondegenerate minimum of the effective potential `U_L(r) = L² / (2 r²) + U(r)`, where `U(r) = -k / ((d - 2) r^(d - 2))` (`U_L' = -G`, and `U_L″(r₀) = (3U′(r₀) + r₀U″(r₀))/r₀ = (4 − d) k r₀^(−d)`)". With that, the instance `m = 1`, `ℓ = L`, `3U' + rU'' = (4 − d) k r^(1−d)` is correct (at `d = 3`: `k r^(−2) > 0`; at `d = 5`: `−k r^(−4) < 0`), and it serves the `d ≥ 5` bullet as well.

## C01 — The stability notion is named for `d = 3` only, and attributed to a supplier that does not name it

`IsLyapunovStable` of LyapunovStabilityOfODEs 1.2 now appears in the `d = 3` bullet, attached to IntegrableSystems §4.2. That section says "Lyapunov-stable elliptic equilibrium" and names no predicate; the predicate is named by BertrandsTheoremAndTheKeplerProblem 1.2 (for the Hamiltonian field on `ℝ × ℝ`), which the `d ≥ 5` bullet cites without it. The `d = 4` drift ("unstable") and the conjunction of 4.1 still name no notion. One sentence in the lead of 1.4 would cover all three cases and 4.1: stability throughout is `IsLyapunovStable` of LyapunovStabilityOfODEs 1.2 for the field `(r, v) ↦ (v, radialForce L k d r)` on `ℝ × ℝ` (the notion is local at `(r₀, 0)` and asks no regularity of the field at `r ≤ 0`).

## C02 — LyapunovStabilityOfODEs is a supplier again, but neither the supplier contracts nor the description list it

The summary (line 5) and 1.4 now cite LyapunovStabilityOfODEs 1.2. `## Exact supplier contracts` has no entry for it, and the description's "Suppliers:" line names five roadmaps without it, after saying the LyapunovStabilityOfODEs citations were replaced. Add a contract line ("LyapunovStabilityOfODEs 1.2: the definition `IsLyapunovStable f x₀`") and the name to the description's supplier list. The description also leaves this round's changes unstated; one sentence would do (sharp-constant remark in 3.4, `C_c^∞(ℝ^d \ {0})` wording, QuantumFoundations §8.1, the notion in 1.4).

## N01 — Line 109 reads "`C_c^∞(ℝ^d \ {0})` Hardy inequality on `C_c^∞(ℝ^d \ {0})`"

The replacement of `H¹(ℝ^d)` left the space twice; "`d`-dimensional Hardy inequality on `C_c^∞(ℝ^d \ {0})`" says it.

## N02 — `coulombForm_three_ge` is stated for every smooth compactly supported `u` on `ℝ³`, wider than the README's `C_c^∞(ℝ³ \ {0})`

True (`1/|x|` is locally integrable in `ℝ³`); a clause in 3.4 saying so would match prose and Lean.

## N03 — The Gołąb and Landau–Lifshitz citations have no page, statement number or edition

Unchanged from the previous review.

## Questions for the author

- Which source states the `d`-dimensional classification of 3.2 and 3.3 (Tangherlini §3?); Landau–Lifshitz §35 treats, as far as I recall, `−β/r²` in three dimensions. I could read neither text.
- Which year does the printed volume 20 of the Amsterdam Proceedings carry (1917 or 1918)? I could not read it.

## Previous findings

- R01 — repaired (previous round); stands: "`IntegrableSystems` §4.2 … gives a Lyapunov-stable … equilibrium of the reduced system on `T*ℝ_(>0)`". The rewording of the same bullet introduced R01 of this report.
- R02 — repaired (previous round); stands: `coulombForm_three_ge`, `coulombForm_four_nonneg_iff`, `coulombForm_unbounded_of_five_le`, `quantumCoulombStable_iff` unchanged.
- C01 — repaired: "the bound `−k²‖u‖²` is not sharp; the sharp bound is `−(k²/4)‖u‖²`, from `HardyAndRellichInequalitiesInSeveralVariables` 1.1 at `p = 1, s = 0, n = 3` applied to `u²`".
- C02 — repaired: heading, summary, contract and docstring now say `C_c^∞(ℝ^d \ {0})`; the doubled phrase is N01, the wider `d = 3` Lean statement N02.
- C03 — repaired: "`QuantumFoundations` §8.1 (unitary dilation scaling of kinetic and homogeneous potential forms)", also in the summary, the Source line and the contract heading.
- C04 — repaired: "whose unit ball is the affinely regular hexagon with vertices `±(1, 0), ±(1, 1), ±(0, 1)`".
- C05 — partly repaired: the notion and the instance `m = 1`, `ℓ = L` are in the `d = 3` bullet only, with `U` mislabelled. Now R01 and C01.
- N01 — repaired: the eigenvalue parenthesis is inside the `d = 3` bullet.
- N02 — repaired: the docstring says "Layers 1.1–1.3, 2.2, and 3.1–3.3 are sanity checks".
- N03 — repaired: "`AllCircularOrbitsStable d` is the restoring condition".
- N04 — not repaired: now N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 `d = 3` bullet, "effective potential `U`, `U' = -G`" | `U = −k/((d−2)r^(d−2))`; `d = 3`, `k = 1`, `r₀ = 1`, `L² = 1` | `U' = k r^(1−d)`: `1`; `−G(1) = 1 − 1 = 0`; `U' ≠ −G`; `U' > 0` everywhere, no minimum | false as written | R01 |
| 1.4 with `U_L = L²/(2r²) + U` | `d = 3`; `d = 5`, `k = 3` | `U_L' = −L²/r³ + k r^(1−d) = −G`; `U_L″(r₀) = (4−d)k r₀^(−d)`: `k r₀^(−3) > 0`; `3U'+rU'' = (4−d)k r^(1−d)`: `−3/r⁴` | true after repair | R01 |
| 3.4 sharpness remark for `coulombForm_three_ge` | supplier 1.1 at `p = 1, s = 0, n = 3` on `u²`; `u = e^(−k r/2)` | constant `p/(n+s−p) = 1/2`: `W ≤ ½∫|∇u²| ≤ ‖u‖√T`; `s² − k‖u‖s ≥ −k²‖u‖²/4`; extremal: `T = k²N/4`, `W = kN/2`, form `−k²N/4` | true | none |
| 2.1 "affinely regular hexagon" | vertices `(1,0), (1,1), (0,1)` and negatives | `v₂ = v₁ + v₃`, central symmetry: linear image of a regular hexagon; Euclidean sides `1, 1, √2` | true | none |
| `AllCircularOrbitsStable` (docstring changed only) | `d = 3`, `d = 5` | `G'(r₀) = (d−4)k r₀^(−d)`: `−k r₀^(−3) < 0`; `k r₀^(−5) > 0` | statement unchanged | none |

The rows for the untouched statements stand as in the previous review, of `6dc7ed7`.

- Source locators checked against the text: 0 (the changed passages cite roadmaps only; the four cited works remain unreadable).
- Cross-roadmap citations resolved, 5: LyapunovStabilityOfODEs 1.2 (main; defines `IsLyapunovStable f x₀`); SymplecticGeometry IntegrableSystems §4.2 (main; `V_ℓ = ℓ²/(2mr²) + V`, minimum gives a Lyapunov-stable elliptic equilibrium); BertrandsTheoremAndTheKeplerProblem 1.2 (open, new roadmap); HardyAndRellichInequalitiesInSeveralVariables 1.1 (open, new roadmap; `p ≥ 1`, constant `(p/|n+s−p|)^p`); QuantumFoundations §8.1 (main).
- Dependency check: `depcheck: 50 roadmaps, 219 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` as the only warning (15 theorems); the diff changes two docstrings and no statement, so signatures and the one-tactic probe stand as before.
- Changes outside the folder: none. Title and description read against the head: C02.
- Overlap check: read HardyAndRellichInequalitiesInSeveralVariables, NBodyProblemAndCentralConfigurations, BertrandsTheoremAndTheKeplerProblem (the main and results lists are empty); stability at a minimum of the effective potential: SymplecticGeometry IntegrableSystems §4.2; instability at a maximum: BertrandsTheoremAndTheKeplerProblem 1.2; several-variable Hardy: HardyAndRellichInequalitiesInSeveralVariables 1.1; the stability predicate: LyapunovStabilityOfODEs 1.2; nothing else shared.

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
