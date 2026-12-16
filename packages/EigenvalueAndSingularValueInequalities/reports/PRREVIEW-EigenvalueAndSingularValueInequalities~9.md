# Review of EigenvalueAndSingularValueInequalities (pull request #6682 at 83f1db7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `1d377aa`. The review checked each of the 23 Tau Ceti declarations named by the new *In Tau Ceti* lines against its statement at the pin. All of them exist under the names written, and each states its item or a stronger form of it. The review also checked the two rewritten sentences of Prior formalization, the new paragraph of the `Suggested.lean` docstring, the Gelfand-formula rename and the description. No layer, item or declaration is removed. There is no finding. There is one small correction, that the twenty-one theorems Tau Ceti proves are still restated with `sorry` beside local copies of two Tau Ceti definitions, and one format note; neither blocks. None of the cited books could be read, which is left to the human reviewers.

## C01 — `Suggested.lean` still restates with `sorry` the twenty-one theorems that its new docstring paragraph says Tau Ceti proves, and keeps its own copies of the two definitions Tau Ceti has

A reader who takes the file as the acceptance test sees 34 open targets where 13 remain. The headlines still open about eigenvalue moduli (Lidskii for positive products in 5.3, Yamamoto in 5.4) are stated against the local `eigenvalueModuli`, not Tau Ceti's, so a library proof would not apply to them without unfolding. The count in the new paragraph is right. These restatements each have a Tau Ceti declaration with the same or a stronger statement, named on the matching *In Tau Ceti* line:

- three in 1.1;
- one each in 2.2, 2.3 and 2.4;
- two in 3.1 and one in 3.5;
- Rotfel'd's inequality in 4.1;
- five in 4.2;
- two each in 5.1 and 5.2;
- Oppenheim's chain in 6.1;
- the nilpotent sanity check.

For example, `LinearMap.sum_comp_singularValues_add_le` (Tau Ceti `Analysis/InnerProductSpace/EigenvalueInequalities/SingularValuesAdd.lean`) drops the hypothesis `f 0 = 0`. The local `IsWeaklyLogMajorizedBy` and `eigenvalueModuli` (lines 63 and 95) have the fields and the body of `TauCeti.IsWeaklyLogMajorizedBy` (`Analysis/Convex/LogMajorization.lean`) and `LinearMap.eigenvalueModuli` (`LinearAlgebra/Charpoly/EigenvalueModuli.lean`). This is the half of the previous review's correction on these statements that the change leaves; the README half is done.

The smallest repair would:

- drop the twenty-one restatements and the two local definitions;
- import those two Tau Ceti modules;
- state 5.3, 5.4 and the two sanity checks on `(1, 1/2)` and `diag(1, -2)` against `TauCeti.IsWeaklyLogMajorizedBy` and `LinearMap.eigenvalueModuli`;
- replace the new docstring paragraph by a sentence saying that the README names the Tau Ceti declarations that realise its other items.

The parenthetical Lean names of those README items would then refer to the Tau Ceti declarations. Two of them differ from Tau Ceti's names and would take the name on their *In Tau Ceti* line: `sum_concave_singularValues_add_le` in 4.1 and `re_det_le_norm_det_of_posSemidef` in 4.2.

## N01 — The new docstring paragraph names `IsWeaklyLogMajorizedBy` and `eigenvalueModuli` without their namespaces in a file that declares definitions with the same short names

`Suggested.lean`, lines 42–44, therefore reads as if it were about the declarations below it. `TauCeti.IsWeaklyLogMajorizedBy` and `LinearMap.eigenvalueModuli` would say which ones are meant.

## The previous review

The previous review, of `642a7b0`, had no finding and two small corrections:

- C01 (the deprecated name of Gelfand's formula): repaired. README 5.4 (line 513) and `Suggested.lean` (line 460) now use `spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius`. At the pin, Mathlib `Analysis/Normed/Algebra/GelfandFormula.lean` keeps the old name only as a deprecated alias, and the elaboration now shows no deprecation warning.
- C02 (the statements the pinned Tau Ceti proves): partly repaired. Every such item now ends with "*In Tau Ceti:*" and its declarations: 23 lines, checked one by one below. The restatements with `sorry` remain in `Suggested.lean`, which is C01 above.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weak log-majorization = `TauCeti.IsWeaklyLogMajorizedBy` | `x = (1, 1/2)`, `y = (5/4, 1/4)`; `n = 0` | five fields identical; `1 ≤ 5/4`, `1/2 > 5/16` fails in both; sums `1 ≤ 5/4`, `3/2 ≤ 3/2`; `n = 0`: `1 ≤ 1` | line accurate; Check holds | none |
| 1.1 transfer to `φ`-sums | `x = (1, 1)`, `y = (2, 1)`, `φ = 1/t` with `φ 0 = 0` | hypotheses identical; sums `1, 2` against `1/2, 3/2`, `2 > 3/2`; `φ 1 = 1 > φ 2 = 1/2` excludes it | Check holds | none |
| 1.1 products and weak majorization | `x = u = (2, 1/2)`, `y = v = (2, 1)` | `xu = (4, 1/4)`, `yv = (4, 1)`: `4 ≤ 4`, `1 ≤ 4`; sums `2 ≤ 2`, `5/2 ≤ 3` | identical to Tau Ceti's | none |
| 2.1 `eigenvalueModuli` = `LinearMap.eigenvalueModuli` | `diag(1, -2)`, `i = 0, 1, 2`; `[[0,1],[0,0]]` | same body: `2, 1, 0`; nilpotent `0, 0` against `s = (1, 0)` | Tau Ceti needs only a `ℂ`-module | none |
| 2.2 invariant form, Tau Ceti over any field | `diag(1, 2)`, `s = {2}`, `s = ∅`; rotation of `ℝ²` | `V = ℂe₂`, charpoly `t − 2`; `V = 0`, charpoly `1`; no real roots, only `s = ∅` | Tau Ceti stronger | none |
| 2.3 compression bound | `A = diag(3,2,1)`, `v = w = (e₁, e₂)`; `k = 0` | `6 ≤ 3·2`; empty determinant `1 ≤ 1` | identical, true | none |
| 2.4 norm of `⋀ᵏA` | `diag(3,2,1)`, `k = 2`; `k = 0`; rank one, `k = 2` | `6 = 3·2`; `1 = 1`; `0 = 0` | identical, true | none |
| 3.1 Wielandt, both halves | `T = diag(3, 1)`; `i = (1)`; `i = (0, 1)` | max-min Rayleigh `1 = λ₁`; every orthonormal pair sums to `tr T = 4 = λ₀ + λ₁` | identical, true | none |
| 3.5 normal Hoffman–Wielandt | `T = diag(1,0)`, `S = diag(0,1)`; `[[0,1],[0,0]]`, `0` | matchings `0`, `2`, distance `2`; non-normal: matchings `0`, distance `1` | identical; normality needed | none |
| 4.1 Rotfel'd; Tau Ceti drops `f 0 = 0` | `f ≡ 1`; `f = √t`, `A = I`, `B = −I`; `f = −t` | `n ≤ 2n`; `0 ≤ 2n`; `−t` excluded by `f ≥ 0` | stronger: `f − f(0) ≥ 0` reduces it | none |
| 4.1 Rotfel'd–Thompson | `G = H = diag(1,0)`; `G = diag(1,0)`, `H = diag(0,1)` | `(1,0,1,0)` against `(2,0,0,0)`: `1≤2, 2≤2, 2≤2, 2=2`; against `(1,1,0,0)`: equal sorted | identical, true | none |
| 4.2 Fan–Hoffman; comparison by a unitary | `T = [[0,1],[0,0]]`, `H = [[0,½],[½,0]]` | `λ(H) = (½, −½) ≤ s(T) = (1, 0) = λ(|T|)` | identical, true | none |
| 4.2 Ky Fan real parts; Tau Ceti over `𝕜` | same `T` over `ℂ`; rotation by `π/2` over `ℝ` | `(0,0) = ½(½,−½) + ½(−½,½)`; `t² + 1` has no real roots, hypothesis unsatisfiable | Tau Ceti stronger | none |
| 4.2 Thompson's triangle inequality | `A = [[1,0],[0,0]]`, `B = [[0,1],[0,0]]` | `|A| + |B| = I`; `|A+B| = [[1,1],[1,1]]/√2`; eigenvalue `1 − √2 < 0` | unitaries needed, as stated | none |
| 4.2 Ostrowski–Taussky, `‖det H‖` against `det H` | `A = [[1,1],[−1,1]]`; `A = 1+i` on `ℂ¹`; `A = 0` | `H = I`: `1 ≤ 2`; `1 ≤ √2`; `0 ≤ 0`; `H ⪰ 0` gives `‖det H‖ = det H` | equivalent | none |
| 5.1 Weyl majorant and `φ`-sums | `T = [[1,1],[0,1]]` | moduli `(1,1)`, `s = ((1+√5)/2, (√5−1)/2)`: `1 ≤ 1.618`, `1 = 1`; `φ = id`: `2 ≤ √5` | identical, true | none |
| 5.2 Horn; Thompson product, Tau Ceti rectangular | `A = diag(2,i)`, `B = [[0,1],[1,0]]`; `A = I`, `B = [[0,1],[0,0]]` | `s(AB) = (2,1)`: `2 ≤ 2`, `2 ≤ 2`; `s(H) = (½,½)` against `(1,0)`: `½ ≤ 1`, `1 ≤ 1` | identical or stronger | none |
| 5.4 Gelfand formula under its new name | `[[0,1],[0,0]]`; `2I` | `‖Tᵐ‖₊^(1/m) = 0` for `m ≥ 2`, `ρ = 0`; `2 → 2 = ρ` | current name at the pin | none |
| 6.1 Oppenheim chain | `A = B = [[2,1],[1,2]]` | `9 ≤ 12 ≤ 15 ≤ 16` | identical, true | none |
| Prior formalization: neither library has Lidskii's majorization, Gelfand–Naimark inequalities, completions | names and text searched at both pins | no Lidskii, Gelfand–Naimark inequality, chordal or partial positive definite declaration in Mathlib or Tau Ceti | true | none |
| Docstring: Tau Ceti proves twenty-one theorems | the 34 `sorry` declarations | 21 with a Tau Ceti counterpart, 13 without (5.3, 5.4, Lidskii, Lidskii–Mirsky, completions, …) | count right | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1, opening paragraph and Layer 4 Dependencies | SpectralSteepestDescent §2.1 | yes, on main ("Singular-value perturbation in Ky Fan norms") | yes: Lidskii's inequality and the Ky Fan bound on `|σᵢ(A) − σᵢ(B)|`, rectangular, every unitarily invariant `N` | section changed only by *In Tau Ceti* lines |
| 6.1, Schur's lower bound | SchattenClassesAndSchurMultipliers §6.1 | yes, on main ("The Schur product theorem") | yes: the norm of the Schur multiplier of a positive semidefinite matrix | ownership pointer, not a supply |

- Library declarations opened at the pin: the 23 Tau Ceti declarations of the new lines, in 16 files. Each has the namespace written, and each was compared clause by clause with its item. Their modules are not built in this checkout. Also Mathlib's Gelfand formula and its deprecated alias.
- Source locators checked against a text: 0. The change adds no locator.
- Record against the merge base: 7 layers at both ends, and no heading, item or Lean declaration removed. No change lies outside the four folders the pull request owns.
- Pull-request text: the sentence about this folder matches the diff. This head equals #6303's head on this folder, except for the consumer note that the description says stays there.
- Automatic checks: all passed. The only note, a bare `import Mathlib`, is not a remark.
- Elaboration: `lake env lean` gave exit 0 with 34 `sorry` warnings and no other diagnostic. The elaborated types of `IsPartiallyPosDef` and `IsPatternCompletion` lack the section's `[Fintype V]` and `[DecidableEq V]`, which their bodies do not need; they are untouched text.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`.
- None of the 23 Tau Ceti names occurs in another roadmap on main or at any open head. No id of this roadmap is dropped. TraceInequalitiesAndQuantumEntropy and DenseEigenvalueAlgorithms cite this roadmap, and every id they use is kept.

Overlap check: read OperatorTheory/Majorization, MeansMajorizationAndDiscreteInequalities, OperatorMonotoneFunctionsAndMatrixMeans, TraceInequalitiesAndQuantumEntropy, DenseEigenvalueAlgorithms; the change adds no object, none of them owns weak log-majorization or any item the new lines record, and the last two consume this roadmap; nothing shared.

Source independence: changed passages only. 4 changed prose passages (the docstring paragraph, the two sentences of Prior formalization, the comment before the `#check` lines) and 23 record lines of declaration names; none cites or paraphrases a source, so 0 passages were compared with 0 sources; largest share Bhatia 1997, 37 of 95 mentions of a source by name; contents not compared, because no layer is added, removed or reordered and Bhatia's text could not be read.

Research link: by the README, 2.4 is the input to the Oseledets multiplicative ergodic theorem in SubadditiveAndMultiplicativeErgodicTheorems, 1.1 and 3.3 feed TraceInequalitiesAndQuantumEntropy, and Layer 7 is the Grone–Johnson–Sá–Wolkowicz positive definite completion theorem (Bakonyi–Woerdeman 2011, Thm 2.2.4). Rests on the README only.

## Not verifiable

- The seeded sample falls on lines the change does not touch. In 1.1, 2.1, 2.2, 3.1, 4.1, 4.2, 5.1, 5.2, 5.4 and 6.1 the change only appends *In Tau Ceti* lines; 3.2, 3.3, 5.3, 6.2 and 7.1 are untouched. None of their books could be read:
  - Bhatia 1997 and Marshall–Olkin–Arnold 2011 are settled in the manifest as paywalled, cited by locator only.
  - Horn–Johnson 1985 and 1991 and Bakonyi–Woerdeman 2011 are not in the manifest and exist only as publisher editions.
- The 23 Tau Ceti declarations were compared by reading their source at the pin, not by elaborating them beside the file, because their modules are not built here.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bhatia 1997 has the largest share of the citations (37 of 95 mentions). Neither it nor the other four books could be read, so wording and arrangement were never compared with them. This change adds no sourced text.
