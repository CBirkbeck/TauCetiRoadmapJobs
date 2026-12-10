# Review of TightBindingAlphaModel (pull request #4632 at 8dafb93)

**Verdict:** needs changes

**Summary.** Needs changes, for one clause the last revision added: the Conventions now say that `darkRingTransfer κ v` has rank exactly one when `v ≠ 0`, which fails at `κ = -1`, where `softCoupling (-1) = 1 / 0 = 0` and the matrix is zero. Every finding, correction and note of the previous review is repaired, and the statements the revision changed (1.2 for every `d ≥ 4`, 3.2 on an arbitrary index type, 4.2, 4.3) were recomputed and are true. There are two small corrections (the library lemma cited as the route of 3.2 needs a finite index type; the description's supplier line omits §3.5 and §5.3) and no format note. Scope and the reuse of the author's public formalisation remain for the human reviewers.

## R01 (P2) — The Conventions say `darkRingTransfer κ v` has rank exactly one when `v ≠ 0`; at `κ = -1` it is the zero matrix

A reader takes the rank-one description as a property of the definition for every `κ`, and the definition is total in `κ`. In the Conventions (line 12): "the attenuated rank-one coupling through the single mode `v` (rank at most one, exactly one when `v ≠ 0`)". With `softCoupling κ = 1 / (1 + κ)` and division by zero equal to zero, `softCoupling (-1) = 0`, so `darkRingTransfer (-1) v = 0 • Matrix.vecMulVec v v = 0` for every `v`: rank zero. On a copy of the file, `example (v : ι → ℝ) : darkRingTransfer (-1) v = 0 := by simp [darkRingTransfer, softCoupling]` elaborates. The Conventions put no condition on `κ` (3.1 and 3.2 carry `0 ≤ κ` as explicit hypotheses, and 2.2 uses the same junk value deliberately at `N = 0`).

The smallest change: "exactly one when `v ≠ 0` and `κ ≠ -1`", or "for `0 ≤ κ`: rank at most one, exactly one when `v ≠ 0`". The sentence after it (singular for at least two indices) is true for every `κ` and needs no change.

## C01 — The route named in 3.2 uses a library lemma that requires a finite index type, while the statement is now for every index type

3.2 (line 49) proves `(darkRingTransfer κ v).PosSemidef` for "an index type `ι`" by `Matrix.posSemidef_vecMulVec_self_star` and `Matrix.PosSemidef.smul`. At the pin, `Matrix.posSemidef_vecMulVec_self_star` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`) is stated under `[Finite n]`; on a copy of the file the two-lemma proof fails with "failed to synthesize `Finite ι`" and closes once `[Finite ι]` is added. The statement itself is true without finiteness: `Matrix.PosSemidef` at the pin quantifies over finitely supported `x`, and the quadratic form is `softCoupling κ * (∑ x i * v i) ^ 2 ≥ 0` (checked by a direct proof on the copy). Would you either add `[Finite ι]` to the statement and to `posSemidef_darkRingTransfer`, or say in 3.2 that the library lemma covers finite `ι` and the general case is the square above?

## C02 — The description's supplier line does not list §3.5 and §5.3 of the first supplier

The line "Suppliers: `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` (… Conventions, §3.2, §5.1–§5.2, §6.2, §7.1, §10.1, §10.3)" predates this head, whose `*Needs:*` lines of 1.1 and 4.2 add §3.5 and §5.3 (the bullets of the description do name both). The line would read "Conventions, §3.2, §3.5, §5.1–§5.3, §6.2, §7.1, §10.1, §10.3"; for `HorizonThermodynamicsAndUnruh`, "Layer 4" covers the 4.3 that the README cites.

## Previous findings

- R01 — repaired: 1.1 now reads "the velocity band of `c` (§3.5), which, for `2 ≤ d` and `t, a ≠ 0`, is empty exactly at `d = 2, 3`", and the last sentence carries the same hypotheses with the `a = 0` control.
- C01 — repaired: the last bullet of 4.3 says "This conjunct is the hypothesis `a ^ 2 = 4 * ℓ ^ 2 * Real.log 2` multiplied by `2π` and asks for nothing new" and names the Clausius conjunct as the content.
- C02 — repaired: 1.2 is "For `0 < G, hbar, c` and `4 ≤ d`, prove `1 ≤ bitsAvailable G hbar c d A ↔ bitArea G hbar c ≤ A`, and its instance `d = 4`"; 4.3 needs 1.2 and says "Layers 1–3 and 4.2".
- C03 — repaired: "the staggered (Kogut–Susskind) mass `m`, an arbitrary real (the Yukawa mass of the supplier's Layer 6)".
- C04 — repaired: the module docstring lists the nineteen redeclared supplier definitions and points to the second scope bullet; the list agrees with that bullet and with the file.
- C05 — repaired: 4.2 says "`latticeTotalGap N d β = min (latticeUnifiedGap N d) (stringTension β)`" and its `*Needs:*` line has §5.3 (`latticeUnifiedGap_pos`), which exists at the supplier's head.
- N01 — repaired: 4.3 lists `a ≠ 0` among its hypotheses.
- N02 — repaired: item (4) of the Summary names the Clausius coupling, the Planck-scale soft coupling and "the assumed common scale".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, rank of `darkRingTransfer κ v` | κ = −1, v ≠ 0; κ = 0; κ = −2 | κ = −1: 1/0 = 0, matrix 0, rank 0; κ = 0: v vᵀ, rank 1; κ = −2: −v vᵀ, rank 1 | false at κ = −1 only | R01 |
| Conventions, "singular for `v ≠ 0`, at least two indices" | ι = Fin 2, any κ | rank ≤ 1 < 2 | true | none |
| 1.1 band sentence with `2 ≤ d`, `t, a ≠ 0` | a = 0, d = 4; d = 2, 3; d = 4, t = a = 1 | a = 0: c = 0, band (v*, 0] empty; d = 2, 3: empty; d = 4: 3/2 ≤ v* < φ | true; supplier 3.5 states it under the same hypotheses | none |
| 1.2 `one_le_bitsAvailable_iff`, `4 ≤ d` | A = b, b/2, A < 0; d = 4, 5; d = 3 | ⌊1⌋₊ = 1; ⌊½⌋₊ = 0; ⌊neg⌋₊ = 0; CM 4 = 0.01703, CM 5 = 0.03704; d = 3: CM = 0, left side false although b ≤ A | true; `4 ≤ d` needed; proved on a copy given `0 < CM d` | none |
| 3.2 `posSemidef_darkRingTransfer`, any `ι` | κ = 0; v = 0; ι empty; ι infinite | s·(∑ xᵢvᵢ)² ≥ 0 for finitely supported x, s = 1/(1+κ) ≥ 0; zero and empty matrices PSD | true; cited lemma needs `Finite ι` | C01 |
| 4.2 `latticeTotalGap = min (latticeUnifiedGap) (stringTension)` | general; N = 4, d = 4 | min(g, min(m, s)) = min(min(g, m), s) by `min_assoc` (`simp` on a copy); min(1, 0.01703, s) | true | none |
| 4.3 hypotheses and bullets as revised | `a ≠ 0` listed; m free; last conjunct | signature has `ha : a ≠ 0`; `m` unconstrained in Lean; 2π·(4ℓ² log 2) = 8πℓ² log 2 | README equals the Lean signature | none |

The rows for the untouched statements stand as in the previous review, of `51b27b3`.

- Elaboration of `Suggested.lean`: 14 `sorry` warnings (one more than before: `one_le_bitsAvailable_iff`), nothing else; no `set_option`, no sorry'd data. `#check` of `one_le_bitsAvailable_iff`, `darkRingTransfer`, `posSemidef_darkRingTransfer` on a copy: types agree with the README (`ι : Type u_1` implicit, no binder lost).
- Library declarations opened at the pin: `Matrix.PosSemidef` (finitely supported quantifier, no `Fintype`), `Matrix.posSemidef_vecMulVec_self_star` (`[Finite n]`), `Matrix.PosSemidef.smul`, all in `Mathlib/LinearAlgebra/Matrix/PosDef.lean`.
- Cross-roadmap citations resolved at the suppliers' open heads: TightBindingDiscreteLatticeAlphaModelDimensionlessGap §3.5 (band, hypotheses `t, a ≠ 0`, negative control at `a = 0`), §5.3 (`latticeUnifiedGap_pos`, definition in Conventions), §5.2, §6.2, §7.1, §10.1, §10.3; HorizonThermodynamicsAndUnruh 4.3: all exist as cited.
- One-tactic probe on the changed statements: `posSemidef_darkRingTransfer` closes from two library lemmas under `[Finite ι]` (marked a sanity check by the README); `one_le_bitsAvailable_iff` needs the supplier's `massConstantSq_pos`.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Title and description read against the head: the bullets agree with it; the supplier line is C02.
- Overlap check: read TightBindingDiscreteLatticeAlphaModelDimensionlessGap, HorizonThermodynamicsAndUnruh (no roadmap on main is close); shared objects owned by the two suppliers and cited, as in the previous review; `latticeTotalGap` now cites the first supplier's `latticeUnifiedGap` (§5.3).

Source independence: changed passages only: 6 passages (Conventions on the dark-ring matrix, 1.1, 1.2, 4.2, the last bullet of 4.3, the module docstring) compared with the two suppliers' text at §3.5, §5.3 and 4.3 and with no external source (the diff adds no external locator), none shared; largest share unchanged (`Mass.lean` of the cited formalisation, 1 of 1 external locators); the arrangement was not compared again (no layer added, removed or reordered).

Research link: none found. The README says the framework and its definitions are proposed by this roadmap (scope note; 2.2; scope section); its only external source is the author's own unpublished formalisation, and its References list Mathlib declarations only.

## Not verifiable

- The value `12π/Λ` of the de Sitter horizon area was checked by computation (radius `√(3/Λ)`, area `4π·3/Λ`), not against Gibbons and Hawking 1977; the README cites no text for it.
- That the cited formalisation compiles was not checked; its statements were read, not built.

Automatic checks set aside as false positives: three names in `*Needs:*` lines (the positivity of the chain gap, the strict monotonicity of the coherence constant, the positivity of the string tension) were read as this roadmap's own declarations; each is the supplier's theorem, cited with the supplier's name and section.

## Source issues

- none

## For the human reviewers

- **Scope.** The README (scope note, line 5; 2.2; scope section) says its definitions and results are "proposed by this roadmap" with no external source; I found no refereed statement of them and no later theory that uses them.
- **Scope.** The headline 4.3 is a conjunction of ten facts; four are the suppliers' theorems verbatim, one is its own hypothesis (now said so in the README), and six further statements are marked sanity checks. Both suppliers are open pull requests by the same author.
- **Licence.** `effMass`, `gravitationalCoupling` and `gravitationalCoupling_pos` in `Suggested.lean` follow `src/ProperTimeGeneralRelativity/Mass.lean` of `naype888-cloud/Proper-Time-General-Relativity` (Apache 2.0, unpublished; copyright line names Eduardo Nava-Hernandez); one docstring is nearly the same.
