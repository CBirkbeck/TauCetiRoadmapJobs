# Review of DimensionalStability3Plus1 (pull request #3910 at b773258)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. Section 1.4 now uses the effective potential `U_L(r) = L²/(2r²) + U(r)`, and the identities `U_L' = -G` and `U_L''(r₀) = (4 − d) k r₀^(−d)` are correct; the stability notion is named once for all three cases and for 4.1, and LyapunovStabilityOfODEs has its supplier contract. One format note remains (citations without page or edition), not blocking; the scope and licence questions stay with the human reviewers.

## N01 — The Gołąb and Landau–Lifshitz citations have no page, statement number or edition

Carried from the previous two reviews; the references in 2.1, 3.1, 3.2 and the reference list are as before.

## Questions for the author

- Which source states the `d`-dimensional classification of 3.2 and 3.3 (Tangherlini §3?); Landau–Lifshitz §35 treats, as far as I recall, `−β/r²` in three dimensions. I could read neither text.
- Which year does the printed volume 20 of the Amsterdam Proceedings carry (1917 or 1918)? I could not read it.

## Previous findings

- R01 — repaired: "nondegenerate minimum of the effective potential `U_L(r) = L² / (2 r²) + U(r)`, where `U(r) = -k / ((d - 2) r^(d - 2))` (`U_L' = -G`, and `U_L''(r₀) = … = (4 - d) k r₀^(-d)`)"; the `d ≥ 5` bullet uses `U_L` too.
- C01 — repaired: "stability throughout (for `d = 3`, `d = 4`, `d ≥ 5`, and `4.1`) is `IsLyapunovStable` of `LyapunovStabilityOfODEs` 1.2 for the field `(r, v) ↦ (v, radialForce L k d r)` on `ℝ × ℝ`".
- C02 — repaired: "### From `LyapunovStabilityOfODEs` — `LyapunovStabilityOfODEs` 1.2: the definition `IsLyapunovStable f x₀`"; the description's supplier list names it and states the changes to 1.4, 3.4 and 2.1.
- N01 — repaired: "`d`-dimensional Hardy inequality on `C_c^∞(ℝ^d \ {0})` for `d ≥ 3`".
- N02 — repaired: "in `Suggested.lean`, `coulombForm_three_ge` is stated on all of `C_c^∞(ℝ³)` rather than `C_c^∞(ℝ³ \ {0})`, since `1/|x|` is locally integrable in `ℝ³`".
- N03 — not repaired: the citations are unchanged. Now N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4, `U_L' = -G` | `U_L = L²/(2r²) − k/((d−2)r^(d−2))`, general `d ≥ 3` | `U_L' = −L²/r³ + k r^(1−d)`; `−G = −L²/r³ + k r^(1−d)`; equal | true | none |
| 1.4, `U_L''(r₀) = (3U'+r₀U'')/r₀ = (4−d)k r₀^(−d)` | orbit `L² = k r₀^(4−d)`; `d = 3`, `d = 5` | `U_L'' = 3L²/r₀⁴ + (1−d)k r₀^(−d) = (4−d)k r₀^(−d)`; `3U'+rU'' = 3k r^(1−d) + (1−d)k r^(1−d)`; `d=3`: `k r₀^(−3) > 0`; `d=5`: `−k r₀^(−5) < 0` | true | none |
| 1.4 lead, `IsLyapunovStable` on `ℝ × ℝ` is local | supplier definition; `ε < r₀` | every forward solution from within `δ` must stay within `ε`; the `ε`-ball lies in `r > 0`, where the field is smooth; junk at `r ≤ 0` never read | true | none |
| 1.4 `d = 4` drift, "not `IsLyapunovStable`" | `L² = k`, start `(r₀, ε)`, `ε > 0` | `G(r) = k/r³ − k r^(−3) = 0` on `r > 0`; `γ(t) = (r₀+εt, ε)`, `γ' = (ε, 0) = (v, G)`; distance `≥ εt → ∞` | true | none |
| 1.4 `d ≥ 5` against BertrandsTheoremAndTheKeplerProblem 1.2 | `m = 1`, `ℓ = L`; `d = 5`, `k = 3` | hypotheses `U'(r₀) = ℓ²/(m r₀³)`: `k r₀^(1−d) = L²/r₀³` ✓; `3U'+r₀U'' = (4−d)k r₀^(1−d) < 0` ✓; `U = −1/r³`: `−3/r⁴` | true | none |
| 3.4 clause on `coulombForm_three_ge` (Lean statement unchanged) | `u` smooth compactly supported on `ℝ³`, `u(0) ≠ 0` | `∫_{|x|<1} |x|^(−1) dx = 2π < ∞`; Hardy `∫u²/|x|² ≤ 4∫|∇u|²` holds on `C_c^∞(ℝ³)`; bound `T − 2k‖u‖√T ≥ −k²‖u‖²` | true | none |

The rows for the untouched statements stand as in the previous review, of `bf032c8`.

- Source locators checked against the text: 0 (the changed passages cite roadmaps only).
- Cross-roadmap citations resolved, 5: LyapunovStabilityOfODEs 1.2 (main; `IsLyapunovStable f x₀` with the existence clause, `Suggested.lean` definition read); SymplecticGeometry IntegrableSystems §4.2 (main; `V_ℓ = ℓ²/(2mr²) + V`, nondegenerate minimum gives a Lyapunov-stable elliptic equilibrium); BertrandsTheoremAndTheKeplerProblem 1.2 (open, new roadmap; names the predicate, hypothesis `3U′(r₀) + r₀U″(r₀) < 0`); HardyAndRellichInequalitiesInSeveralVariables 1.1, 1.3 (open, new roadmap; headings present); QuantumFoundations §8.1 (main; heading present).
- Dependency check: `depcheck: 52 roadmaps, 228 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. `Suggested.lean` elaborates with `sorry` as the only warning (15 theorems); the change touches no Lean file, so signatures and the one-tactic probe stand as before.
- Changes outside the folder: none. Title and description read against the head: they describe it (new roadmap, six suppliers, the two open ones listed as dependencies).
- Overlap check: read HardyAndRellichInequalitiesInSeveralVariables, NBodyProblemAndCentralConfigurations, BertrandsTheoremAndTheKeplerProblem (the main and results lists are empty); stability at a minimum of the effective potential: SymplecticGeometry IntegrableSystems §4.2; instability at a maximum: BertrandsTheoremAndTheKeplerProblem 1.2; several-variable Hardy: HardyAndRellichInequalitiesInSeveralVariables 1.1; the stability predicate: LyapunovStabilityOfODEs 1.2; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the changed passages cite roadmaps and none of the four cited texts (Ehrenfest, Tangherlini, Gołąb, Landau–Lifshitz) could be read; largest share Ehrenfest and Tangherlini, 5 each of 15 locators; contents not compared (no layer added, removed or reordered).

Research link: none found. The README calls the results classical (Ehrenfest 1917, Tangherlini 1963, Landau–Lifshitz §35) and names no later research that uses its targets. Rests on the README.

## Not verifiable

- Ehrenfest 1917, Tangherlini 1963 (paywalled), Gołąb 1932 and Landau–Lifshitz §35 (no legal copy found): locators not checked against the texts, as in the previous review.
- The external formalization named under Provenance was not opened; no statement of the review relies on it.

## Source issues

- none

## For the human reviewers

- **Scope.** Most Lean statements are elementary calculus on real scalars; the sources are two physics papers (1917, 1963), a textbook section and a 1932 paper used for two examples. No later theory using the targets is named.
- **Scope.** "3 + 1" is a physical reading: the README takes the temporal axis "by construction" (Summary, Conventions, Scope and ownership); the mathematical content is `d = 3` among `d ≥ 3`.
- **Licence.** The README's Provenance section says the scalar layers were formalized in an outside repository of the author's; its licence was not read and the Lean file was not compared with it.
- **Not tested.** None of the four references could be read, so wording and arrangement were not compared with any source.
