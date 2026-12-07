# Review of SubspaceTheorem (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `f141f54`. Every changed line repoints a citation of DiophantineApproximationAndTranscendence from §2.1 to §2.9, the section this pull request creates there for the Subspace theorems over `ℚ`, the one-linear-form theorem, bounded-degree approximation and Vojta's exceptional subspace. Each repointed citation names material that §2.9 states at this head, and general position, which stays in §2.1, is still cited as §2.1. The locators in the changed text (Evertse's lecture notes, Theorems 7.7, 7.8 and 7.14) agree with the source. No supplier is cited out of merge order or in a cycle, the automatic text and form checks pass on this folder, and `Suggested.lean` elaborates with `sorry` as its only warning. No finding, no small correction, one format note on untouched text; a licence question and the unread Bombieri–Gubler remain for the human reviewers.

## N01 — Untouched text: README §0.2, lines 242–243, describes the state of a branch

"Tau Ceti's main branch has this, newer than the pinned Tau Ceti, as `AbsoluteValue.instMulAction` …" stops being true as written once the pin moves. At that point it would become the item's `*In Tau Ceti:*` line with the three names. This would go in a separate pull request; nothing in this change touches it.

## Previous findings

- The previous review (of `96d24f3`, another pull request) had no finding. Its one format note is N01 above, and the text is unchanged at the same Tau Ceti pin (`2fd255d997`).

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 7.1 route: `mahlerExponent n α ≤ n` is DAT §2.9's one-linear-form theorem at `1, α, …, α^n` | Tau Ceti `linearFormApproximations` (sup norm over `x₀` and the `xᵢ`, `0 < \|·\|`); `n+1` variables | E19 (7.10): exponent `1−(n+1)−δ = −n−δ`; every `w = n+δ > n` finite, so sup `≤ n`; vanishing excluded by `0 <` | sound |
| same, degenerate | `n = 0`; `α = √2`, `n = 1`; `α = 1/2` | `n=0`: one variable, `0<\|x₀\|≤\|x₀\|^(−w)` finite, `mahlerExponent_zero`; `√2`: box gives `≥1`, §2.9 gives `≤1`; `D=1`: all sides `0` | sound |
| 7.1 headline `mahlerExponent_eq_of_isAlgebraic` (Lean line 465) | `D = natDegree minpoly ≥ 1`; `D − 1` in ℕ | no junk subtraction since `D ≥ 1`; `√2`, `n=3`: `min 3 1 = 1` from 1.2's `≤ D−1`, §2.9 not needed when `n ≥ D` | statement unchanged, route citation correct |
| Layer 7 intro: one linear form and bounded degree are DAT §2.9's (Theorems 7.7, 7.8) | E19 ch. 7 pp. 143–144; DAT README at head | E19 line 228 Thm 7.7, line 265 Thm 7.8; DAT §2.9 `finite_small_linear_form` (7.7, p. 143), `finite_approximation_bounded_degree` (7.8, p. 144); DAT §2.1 at head has neither | true |
| Supplier contract §2.9: Thm 7.7 as "`0 < \|∑ α_i x_i\| ≤ C‖x‖^(1−n−δ)`, finitely many" | `n = 1`; all `αᵢ = 0`; `α = (1, −1/2)` | `n=1`: `\|αx\| ≥ \|α\|` vs `C\|x\|^(−δ)`, finite; zero form: none; rational: `\|x−y/2\| ≥ 1/2` forces bounded `‖x‖` | matches E19 (7.10), line 229 |
| 6.3: `K = ℚ` is Schmidt's theorem at `∞` and finite places, DAT §2.9's targets | Tau Ceti `approxProd` (`∏ᵢ w(Lᵢx)/sup v(xⱼ)`); `L = X ∓ √2Y`, primitive `x` | `approxProd ≤ H^(−2−ε)` iff `\|x²−2y²\| ≤ ‖x‖^(−ε)`, the shape of E19 Thm 7.1; Pell `x=(3,2)`: `1/9 > 3^(−2−ε)` | true; §2.9 holds `subspace_theorem`, `padic_subspace_theorem` |
| Scope table rows: §2.9 subspace theorems, two forms, Roth ↔ 6.3, 6.5, 3.4, 6.6 | DAT README and Suggested.lean at head | §2.9: Thm 7.1, 7.4, 8.7, 8.8, Lem 7.3, Cor 7.2 items; Lean lines 299, 311, 329, 344 | true |
| Vojta's exceptional subspace is §2.9 (Evertse Thm 7.14) | E19 p. 151; DAT §2.9 | E19 line 520: `r > n` forms in general position, fixed effective subspaces; DAT §2.9 cites Thm 7.14, p. 151 | true |
| "general position (§2.1)" | DAT §2.1 at head | opens with `InGeneralPosition` = `TauCeti.InGeneralPosition` | true |
| 7.1 *Needs:* and Layer 7 Dependencies: DAT §2.9 | DAT §2.9 *Needs:* §2.1, §2.8; DAT cites no SubspaceTheorem section | depcheck: 51 roadmaps, 245 edges, 0 problems | no cycle, no upward edge |

- Source locators checked against the text: 3 (E19 ch. 7, Theorems 7.7, 7.8, 7.14 at printed pp. 143, 144, 151; E19-ch7 lines 228, 265, 520). None of the fifteen seeded targets (0.4, 3.6, 4.1, 4.2, 5.1, 5.4, 5.5, 8.1, 8.4, 8.5, 8.7, 9.1, 9.3, 9.4, 9.5) falls in changed or affected text; the README flags no locator as unverified.
- Library declarations opened at the pin: 6 (Tau Ceti `mahlerExponent`, `linearFormApproximations`, `linearFormExponent`, `natCast_le_mahlerExponent` in `NumberTheory/DiophantineApproximation/LinearFormExponent.lean`; `algebraicApproximationExponent` in `AlgebraicExponent.lean`; `NumberField.approxProd` in `Subspace/ApproxProd.lean`).
- Cross-roadmap citations resolved: the 15 DAT citations in the changed lines, against DAT at this head (§2.9 ×13, §2.1 and §1.7 once each). The remaining untouched DAT citations (§0.5, §§1.2–1.7, §§2.3–2.8) name sections whose content the change leaves as it was (only §2.2–§2.4 *Needs:* lines change).
- The record: against the merge base the folder differs by 28 lines, all section numbers in citations; no layer, item or heading is removed, renumbered or retitled.
- Other open pull requests changing this folder (#4186, #4189, #4349, #4355, #4396) carry this head's README unchanged.
- Automatic checks: the worker's run passes every check; a rerun here flags only the check that nothing changes outside the roadmap folder, for the 41 other folders this pull request owns, and the diff outside those folders is empty.
- Elaboration: `lake env lean` on `Suggested.lean` gives 38 `sorry` warnings and nothing else. The file is identical to `main`'s; the six definitions flagged as having dropped binders (`onePointApprox`, `approxSpan`, `IsGeneralPosition`, `generalProd`, `TriangleAdj`, `IsTriangularlyConnected`) do not need `NumberField` or `Fintype` in their types, and every theorem keeps its binders.
- Downstream use (7.1 headline, the route that the change re-cites), 6 clauses: real algebraic `α` → Mathlib `IsAlgebraic`; degree `D` → Mathlib `minpoly`; `mahlerExponent` → Tau Ceti; `algebraicApproximationExponent` → Tau Ceti; `≤ min n (D−1)` → 1.2 and DAT §2.9; `≥` → `TauCeti.natCast_le_mahlerExponent` with 1.2's Wirsing inequality.

Overlap check: read DiophantineApproximationAndTranscendence, HeightsAndUnits (completed), AdelicHeightsAndSuccessiveMinima. The Subspace theorems over `ℚ`, the one-linear-form theorem, bounded-degree approximation and Vojta's subspace belong to DAT §2.9, and SubspaceTheorem cites them and specialises its 6.3 to them. The `K`-minima are SubspaceTheorem §4.2's, cited by AdelicHeightsAndSuccessiveMinima §3.1. The heights are HeightsAndUnits', in Tau Ceti. The change moves no ownership.

Source independence: changed passages only: 11 changed passages compared with 1 source (E19 ch. 7 at Theorems 7.7, 7.8, 7.14). They change only section numbers, and the Theorem 7.7 paraphrase shares only its formula. The largest share is Bombieri–Gubler, with 51 mentions (Schmidt next with 24), and its text could not be read. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 is the Schmidt–Schlickewei Subspace Theorem (1972, 1977) over number fields; Layer 9 is the elementary half of Evertse (2010); 7.3 is Adamczewski–Bugeaud (2007); 8.6 is Corvaja–Zannier and Bugeaud–Corvaja–Zannier (2003). This rests on the README's references and on Evertse2010 §2.

## Not verifiable

- Bombieri–Gubler, *Heights in Diophantine Geometry*: paywalled, no copy held locally. The changed passages cite nothing from it.

Automatic checks set aside as false positives: a rerun of the check that a pull request changes nothing outside its roadmap folder listed the 41 other roadmap folders that this pull request revises as its own; nothing outside them changes.

## Source issues

- **Misprint** in E19-ch7 at the proof of Theorem 7.7, p. 143: the source twice refers to inequality (7.6) for the solutions in the subspaces Tᵢ; it should be (7.10), the inequality being proved; affects nothing.
- **Misprint** in E19-ch7 at the proof of Theorem 7.8, p. 144: the last step invokes Theorem 7.8 with `n = d + 1`; it should be Theorem 7.7, the one-linear-form theorem; affects nothing.
- **Gap** in E19-ch7 at the proof of Theorem 7.8, p. 144: the bound `|α| + |ξ| ≤ |α| + C` assumes `|ξ| ≤ C`, which is not given; it should be `|α + (1−t)(ξ−α)| ≤ |α| + |ξ−α| ≤ |α| + C`; affects nothing.

## For the human reviewers

- **Licence.** README line 2383 and Tau Ceti `Analysis/AbsoluteValue/Action.lean` (module docstring) name `rwst/Subspace-Theorems` at `09835cb` as a related formalisation; `Suggested.lean` was not compared with that repository in this round.
- **Not tested.** Bombieri–Gubler, the source with the largest share of the locators (51 mentions), could not be read legally; the changed passages cite nothing from it.
