# Review of ParametricApproximationAndModelReduction (pull request #3325 at cef6aeb)

**Verdict:** needs changes

**Summary.** Changes are still needed: this head adds one sentence to §2.3 and repairs neither finding of the previous review, so the greedy empirical-interpolation theorem of §4.3 is still false on the empty space with `M = 0`, and the Besov headline of §8.2 still has an exponent that is undefined at `τ = p` and unsupported for `τ > p`. There are four small corrections (two carried over, two about the new sentence) and four format notes, none blocking. The texts of [BGW], [QMN], [Su] and [LPS] remain unread, and that with one licence fact is left to the human reviewers.

## R01 (P2) — The greedy construction of §4.3 is false when the space `X` is empty and `M = 0`

An implementer cannot prove `exists_eim_greedy` as stated, and the prose has the same gap ("For a compact set G of continuous functions whose span has dimension at least M", README line 327, on "a compact space X", line 294). The theorem asks for points `t : ℕ → X` whatever `M` is. Take `X = Empty`, `G = ∅`, `M = 0`: `G` is compact, the rank hypothesis reads `0 ≤ 0`, and no map `ℕ → Empty` exists. Rechecked at this head and at the pins: from `exists_eim_greedy (X := Empty) (G := ∅) isCompact_empty (M := 0) (by simp)` one obtains `t`, and `(t 0).elim` proves `False` without error.

For `M ≥ 1` the statement is sound, since the rank hypothesis forces a nonzero residual and so a point of `X`. The smallest repair is the binder `[Nonempty X]` on `exists_eim_greedy` (or the hypothesis `0 < M`), with "nonempty compact space" in §4.3.

## R02 (P2) — The Besov headline of §8.2 is stated for all `τ`, but its exponent `β` divides by `s − δ = d/τ − d/p`

The headline (README lines 532–536) allows `0 < q, τ ≤ ∞`, `1 ≤ p ≤ ∞`, `δ = s − d/τ + d/p > 0` and sets `β = max(1, 2d/(s − δ))`. At `τ = p` one has `s − δ = 0`, so `β` is undefined; for `τ > p` the quotient is negative and the formula gives `β = 1` for every `s`.

The source does not support that range: its proof assumes `τ < p` at the outset (DHP line 3645) and the exponent arises as `2λ` with `λ = (1/τ − 1/p)⁻¹` (DHP lines 3795–3813). For `τ ≥ p` the only route is the embedding into a space with some `τ' < p`, which gives an exponent above `2d/s`, larger than 1 when `s < 2d`. The smallest repair is the hypothesis `τ < p` in the headline; if `τ ≥ p` is wanted, state it separately with the exponent the embedding gives.

## C01 — The module docstring does not name the Besov headline as not statable

Carried over unchanged. The docstring of `TauCetiRoadmap/ParametricApproximationAndModelReduction/Suggested.lean` says only that "the README's other headlines are targets of the same standing, stated in prose" (lines 13–14). One sentence would do: the Besov-class rate of §8.2 is not stated because Besov spaces on the cube do not exist at the pins.

## C02 — The "negative control" in the Checks of §8.1 does not show that the hypothesis is needed

Carried over unchanged. For the data `y_i = i`, the affine function `S(t) = 16 t` interpolates at the nodes `i/16`, moves by exactly 1 between consecutive nodes and is a ReLU network of any depth, so the conclusion holds although hypothesis (i) fails. Call it an example of excluded data, or replace it by data for which no network of the stated size exists.

## C03 — The sentence added to §2.3 identifies two statements that differ in their constant and their range

"Its finite case p = 1 is CompressedSensingRecovery 2.2" (README line 227). The finite case `p = 1` of the inequality stated here has the factor `(n + 1)^(1/q − 1)` and needs `q > 1`; CompressedSensingRecovery §2.2 has the weaker factor `s^(1/q − 1)` with `s = n ≥ 1`, and also covers `q = 1`. On `x = (4, 3, 2, 1)`, `n = s = 2`, `q = 2` the tail norm is `√5 ≈ 2.236`, the bound here is `10 · 3^(−1/2) ≈ 5.774` and the bound there `10 · 2^(−1/2) ≈ 7.071`. So the cited statement follows from this one for `q > 1` and is not the same statement; a reader comparing the two would look for a slip. A wording that is exact: "Its finite case p = 1 implies CompressedSensingRecovery §2.2 for q > 1, where the factor is weakened to s^(1/q − 1) at s = n."

## C04 — The description does not mention CompressedSensingRecovery

The head now cites CompressedSensingRecovery §2.2, and that roadmap in turn names §2.3 here as owner of the general inequality and says that it comes earlier in the merge order. The description lists suppliers on main and "Suppliers in family PRs" and names neither the cross-reference nor that the other roadmap is not a supplier. One line would do, for example: "Cross-reference, not a supplier: CompressedSensingRecovery §2.2 states the finite case p = 1 of Stechkin's inequality (§2.3), which this roadmap owns."

## N01 — TeX-style subscripts and superscripts stand outside code spans in about 85 places

Unchanged; for example `∏_{i=1}^{k} σ_{N+i}²` (line 154) and `e_{n−1}` (line 124). The house style is Unicode, or ASCII inside a code span.

## N02 — Several Checks quote digits from unnamed random data

Unchanged (§§1.2, 1.3, 3.1, 3.2, 5.1–5.3, 6.1–6.3, 7.2): a small explicit instance would be a test a reader can recompute.

## N03 — Checks in §§3.2 and 4.1 are written as names of Lean declarations, and "family roadmap" is undefined

Unchanged: `residual_bounds`, `errorEstimator_bounds` and `eimMatrix_spec` appear as Check bullets; Checks are prose.

## N04 — The new sentence of §2.3 carries a pull-request number

"(#3315)" at README line 227: a roadmap is cited by name and section, and the number means nothing once the pull request is merged. Write "CompressedSensingRecovery §2.2".

## Questions for the author

- The README cites [DHP] Theorem 3.13, Theorem 3.12 and Proposition 3.9; the arXiv version (v1) numbers them Theorem 3.10, Theorem 3.9 and Proposition 3.6, while the equation numbers agree. Are the README's numbers those of the printed Acta Numerica text? I could not read the printed version.
- In the same preprint, Theorem 8.10 has `β = max{1, ⌈2d/(s − δ)⌉}` with a ceiling (DHP line 3642); the README has none, which is a stronger claim. Does the printed version drop the ceiling? Same obstacle.

## Previous findings

- R01 — not repaired: "theorem exists_eim_greedy {G : Set C(X, ℝ)} (hG : IsCompact G) {M : ℕ} (hM : (M : Cardinal) ≤ Module.rank ℝ (Submodule.span ℝ G))", no `[Nonempty X]`; the Lean file is unchanged since cba2635.
- R02 — not repaired: "For s > 0, 0 < q, τ ≤ ∞, 1 ≤ p ≤ ∞ and δ = s − d/τ + d/p > 0 … β = max(1, 2d/(s − δ))" (README lines 532–534), no `τ < p`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.3 `tsum_rpow_compl_le` against CompressedSensingRecovery §2.2 `restrictedLpNorm_compl_le` | `x = (4,3,2,1)`, `n = s = 2`, `p = 1`, `q = 2`; `q = 1`; `n = 0` | tail `√5 ≈ 2.236`; here `≤ 5.774`, there `≤ 7.071`; `q = 1` excluded here (`p < q`), allowed there; `n = 0` allowed here, `s ≥ 1` there | both true; not the same statement | C03 |
| 4.3 `exists_eim_greedy` | `X = Empty`, `G = ∅`, `M = 0` | hypotheses hold (`0 ≤ 0`), no `t : ℕ → Empty`; `False` derived in Lean at this head | false at the empty space | R01 |
| 8.2 Besov headline | `τ = p`; `τ > p` | `s − δ = 0`, `β = 2d/0`; quotient negative, `β = 1`; source proof uses `λ = (1/τ − 1/p)⁻¹`, `τ < p` | unsupported for `τ ≥ p` | R02 |

The rows for every other statement stand as in the previous review, of `cba2635`; no Lean statement changed.

- Change since `cba2635`: one sentence of README §2.3; `Suggested.lean` and the rest of the folder identical; nothing changed outside the folder.
- Cross-roadmap citation resolved: CompressedSensingRecovery §2.2 at the head of its open pull request (heading "2.2 Stechkin's bound", target `restrictedLpNorm_compl_le`, hypotheses `1 ≤ q`, `1 ≤ s`); its scope section names §2.3 here as owner of the general inequality.
- Seeded sample: of the listed targets only §2.3 falls in the changed passage; its locator [CD, Lemma 3.6, (3.11)] is untouched and stands as checked before.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new citation is a cross-reference, not a `*Needs:*` or supplier line.
- Elaboration: `Suggested.lean` elaborates with 36 `sorry` warnings and the two `#check` outputs, nothing else.
- Automatic checks: two fail, both about form and both real: TeX-style syntax outside code spans (85 places, N01) and a pull-request number in the README (N04).
- Overlap check: read MatrixFunctionsAndMatrixEquations, LinearSystemsAndControl, ReLUNetworkExpressivity, and CompressedSensingRecovery; Stechkin's inequality for `0 < p < q` is owned here (CompressedSensingRecovery says so and keeps only the finite `p = 1` consequence with constant `s^(1/q − 1)`); nothing else shared.
- Source independence: changed passages only; 1 passage compared with 1 source (CD, Lemma 3.6) and with CompressedSensingRecovery §2.2, none shared; largest share tied, CD, QMN and BGW with 15 of 65 locators each; arrangement not compared again (no layer added, removed or reordered).
- Research link: Layer 1 is the width and greedy comparison of DeVore, Petrova and Wojtaszczyk as in Cohen–DeVore 2015, Theorem 8.3; Layer 2 the summability theory of CD Theorem 3.9; Layer 8 Yarotsky's super-convergence as in DeVore–Hanin–Petrova 2021, Theorem 8.11. Rests on the two texts read and the README's references.

## Not verifiable

- [BGW], every locator of Layers 5 and 6: no open copy found; the text has been asked for.
- [LPS], Theorems 9.43, 9.45, 9.46 (§7.2): no legal copy found; the text has been asked for.
- [QMN], every locator of Layers 3 and 4: paywalled book.
- [Su], Theorem 12.13 and Lemma 12.11 (Layer 7): paywalled book.
- Printed page numbers of [CD] and [DHP], and the theorem numbers of [DHP]: both were read as preprints.

## Source issues

- **Misprint** in CD at Lemma 3.6, (3.11) and (3.14), preprint p. 38: the source says the rate exponent is 1/q − 1/p and the tail bound grows like (n+1) to the power q/p − 1; it should be 1/p − 1/q and the power 1 − q/p; affects nothing.
- **Misprint** in CD at (3.13), preprint p. 38: the source says the sum of the rearranged terms runs from index 0 to n + 1; it should be from 1 to n + 1, the rearrangement being indexed from 1; affects nothing.
- **Misprint** in CD at (8.31), preprint p. 127: the source says the chain of inequalities ends in a bound by n to the power −s alone; it should be C times that power; affects nothing.
- **Gap** in DHP at Theorem 8.11, (8.45), preprint p. 92: the source says the bound holds for every n ≥ 1; it should be for even n, since the proof takes n even and at least 4 and n = 2 is trivial; affects a stated result.
- **Gap** in DHP at Theorem 8.10, (8.29), preprint pp. 87–88: the source says the exponent β is defined for all τ, with a quotient by s − δ; it should be restricted to τ < p, which the proof assumes; affects a stated result.
- **Misprint** in DHP at §8.8, preprint p. 95: the source says the class of Theorem 8.11 has 16n + 1 hidden layers; it should be 16n + 2, as in the theorem; affects nothing.

## For the human reviewers

- **Licence.** The README's section "Prior formalization" names lean-NASC, Apache-2.0, by the roadmap's author, as proving several statements; `existsUnique_stochasticGalerkin` has the same name there. I did not open that repository.
- **Not tested.** [QMN] and [BGW], which tie with [CD] for the largest share of locators (15 of 65 each), could not be read: wording and contents were not compared with them.
- **Sources.** [BGW] and [LPS] have been asked for; [QMN] and [Su] are cited by locator alone.
