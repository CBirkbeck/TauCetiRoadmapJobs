# Review of IntervalArithmeticAndVerifiedEnclosures (pull request #3255 at e8479f5)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the 62 changed lines introduce no new problem. The constructive Aubin–Nitsche bounds of 7.2 are now stated in `Suggested.lean` with `0 ≤ C`, the statement was re-derived and its negative control recomputed, and the new locators into Rump's survey (5.2 and 7.1) agree with the text. There are no small corrections and no format notes. The human reviewers are again asked to look at the relation of `Suggested.lean` to the author's own lean-NASC formalisation and at the two sources that could not be read.

## Previous findings

- R01 — repaired: `Suggested.lean` line 639 states `norm_map_sub_starProjection_le` with the hypotheses of the first bullet of 7.2, the bullet carries the name, and the docstring's "not stated here" paragraph no longer lists the bounds.
- C01 — repaired: the Inclusion bullet of 5.2 now reads `[R, (9.3), p. 326; for a point matrix also p. 327]`; (9.3) is on printed p. 326 and the point-matrix sentence on p. 327.
- N01 — repaired: the Sources line of 7.1 adds `[R, Theorem 16.1, p. 417]` with (16.6)–(16.9), p. 415, the two cases on p. 416 and the proof on pp. 418–419, all as in the text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 7.2 `norm_map_sub_starProjection_le` | `X = Y = ℝ`, `D = ⊤`, `A = J = id`, `V = 0`; `V = ⊤`, `C = 0`; `D = Y = 0`, `J = 0`, `C = −1` | hypothesis forces `C ≥ 1`, then `|v| ≤ C|v|`, `|v| ≤ C²|v|`; both sides `0`; `0 ≤ −|v|` fails at `v = 1` | true; re-derived from `‖Je‖² = ⟪z − Pz, e⟫ ≤ C‖Je‖‖e‖` with `Az = Je` | none |
| 7.2 negative-control Check | `X = ℝ`, `V = D = 0`, `Y = 0`, `J = 0`, `C = −1` | `A : 0 → 0` onto; identity `0 = 0`; bound on `D` reads `0 ≤ 0`; conclusion `0 ≤ −1` at `v = 1` | Check true, and separates `C ≥ 0` | none |
| 5.2 inclusion `Mx ∈ CX` | `A = [[2,−1],[1,2]]`, `X = [2,3]×[1,3]`, `x = (2,1)` | `Ax = (3,4) ∈ [1,5]×[4,9]`; [R] (9.3) is for interval matrices, p. 327 for a point matrix | true; locators agree | none |
| 7.1 existence cases against [R, Theorem 16.1] | dual and symmetric case `Y = X′` | symmetry gives dense range (orthogonal complement of the range is `0` by (16.7)), then closed range; so it is a dense-range instance | README sentence true | none |

The rows for the untouched statements stand as in the previous review, of `3870e11`.

- Source locators checked against the text: 8 into [R] ((9.3) p. 326; the point-matrix sentence p. 327; (16.6)–(16.9) p. 415; (16.10) and (16.11)–(16.13) p. 416; the dense-range derivation p. 416; Theorem 16.1 p. 417; proof pp. 418–419), all agree (printed page = author's page + 286).
- Library declarations: `Submodule.starProjection` with `FiniteDimensional ℝ V` elaborates without completeness of `X`; no pinned declaration states the new theorem.
- Cross-roadmap citations resolved: ConditioningAndPerturbation §§1.1–1.2 (now on main, headings 1.1 and 1.2 present; the new relative link is to its README); GalerkinMethodsAndLagrangeFiniteElements §1.4 (unchanged).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (35). One-tactic probe on the new theorem (`simp`, `simp_all`, `aesop`): none closes it.
- Signatures: the elaborated type of `norm_map_sub_starProjection_le` compared with the first bullet of 7.2: same hypotheses and both conclusions; nothing lost.
- Pull request text: read against this head; it names the new theorem, counts 35 `sorry` (35 at this head) and lists ConditioningAndPerturbation as on main; nothing to correct.
- Automatic checks: all passed on this head; no change outside the folder.

Overlap check: read FloatingPointArithmetic, NewtonTypeMethodsAndAlgorithmicDifferentiation, ParabolicAndSpectralGalerkinMethods, EigenvalueApproximationAndAdaptiveFiniteElements; formats and roundings are owned by FloatingPointArithmetic (copied here, cited), the abstract Aubin–Nitsche lemma by GalerkinMethodsAndLagrangeFiniteElements §1.4 (cited); nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source ([R]), none shared; largest share [R]; contents not compared again (no layer added, removed or reordered). [M] and [NPW] could not be read.

Research link: Layers 5–6 are the verification theorems of Rump's 2010 Acta Numerica survey (Theorems 10.6, 13.2, 13.3); Layer 7 is Plum's existence theorem, used for computer-assisted proofs for elliptic boundary value problems (Nakao, Plum and Watanabe 2019; [R] §16). Rests on the README and on [R] as read.

## Not verifiable

- [NPW, Lemma 1.1, p. 7], the locator of the constructive Aubin–Nitsche bounds: paywalled; the statement was checked by proof and computation only.
- Every other locator into [M] and [NPW]: paywalled, as in the previous review.

## Source issues

- none

## For the human reviewers

- Licence/reuse: `Suggested.lean` shares names and shapes with the author's own public lean-NASC, `NASC/VerifiedComputation.lean` (Apache-2.0 per the README): `IntervalExpr`, `eval`, `enclosure`, `Admissible`, `LipschitzOnEnclosures`, `exists_enclosure_width_le`, `intervalMatrix`.
- Not read: [M] and [NPW] (about half of the locators) are paywalled; wording and arrangement were compared with [R] only.
