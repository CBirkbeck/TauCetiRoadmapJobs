# Review of GowersUniformityNorms (pull request #3266 at 5178f29)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `5178f29`, which accepted it with no remark, and this round read the pull request's title and description against the head and found every sentence of them supported by it. There are no findings, no small corrections and no format notes. The two points left for the human reviewers stand.

## Previous findings

- none: the previous report, of this same head, raised no finding, small correction or format note; its three repaired points (the `k ≥ 1` hypothesis of 2.3 and two format notes) are unchanged in the text.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 Fourier identity for `U^2`, `gowersNorm_two_pow_four_finite` (the description's Layer 4 line) | `G = ℤ/2`, uniform measure, `f = 1_{0}` | Left: cube product is `1` only at `x = h₁ = h₂ = 0`, so `1/8`. Right: both coefficients `1/2`, sum `2 · 1/16 = 1/8`. An unnormalised transform gives `2`. | holds |
| 4.3 definiteness "for `k ≥ 2`" (same line), `gowersNorm_eq_zero_iff` with `2 ≤ k` | `G = ℤ/2`, `f` the nontrivial character, `k = 1` and `k = 2` | `k = 1`: `‖f‖_{U^1} = abs(𝔼 f) = 0` with `f ≠ 0`, excluded by `hk`. `k = 2`: `Σ_ψ abs(f̂(ψ))^4 = 1`. | holds |
| Description: "builds against the pinned Mathlib (`1b1ccf4b`) and Tau Ceti (`2fd255d`) with only `sorry` warnings" | manifest pins; elaboration of the file | Manifest revisions begin `1b1ccf4b08`, `2fd255d997`; 27 `sorry` warnings, nothing else | true |
| Description: the layer list 0–7, against the README's headings | each of the eight lines against Layers 0–7 and sections 0.1–7.3 | every item named has its section (for example "control of the cut norm" is 1.4, "many large derivatives" 3.4, "the coset bound" 4.4); no layer missing or extra | true |
| Description: suppliers and consumer | AlmostPeriodicityAndBohrSets at its open head; GowersInverseTheorem | §5.1 there is "Characters and the compact Fourier transform", with `cft`, Parseval and the convolution identity; the pull-request numbers quoted are those of the two open roadmaps | true |

The rows for the untouched statements stand as in the previous review, of `5178f29`.

- Source locators checked against the text: none; the folder did not change, so no locator and no sourced statement changed, and none of the seeded sample falls in a changed passage.
- Library declarations opened at the pin: `MeasureTheory.measure_eq_div_smul` (Mathlib `MeasureTheory/Group/Prod.lean`, line 331), whose additive form is the `measure_eq_sub_vadd` that 0.2 cites; the citation resolves.
- Cross-roadmap citations resolved: AlmostPeriodicityAndBohrSets §5.1 at its open head; no citation found nowhere.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `TauCetiRoadmap/GowersUniformityNorms/Suggested.lean`: 27 `sorry` warnings and nothing else; no `set_option`, no sorried data, single `import Mathlib`.
- The automatic checks were run again on this head and all passed; no change outside the roadmap folder.
- Title and description read sentence by sentence against the head: new roadmap, topic `math.CO`, eight layers, one open supplier, the pins, the provenance statement (the README's Provenance section says the same of openai/math at `adc7f124`); nothing contradicted, nothing a reader must know left unstated.

Overlap check: read GowersInverseTheorem, AlmostPeriodicityAndBohrSets, NilsequenceEquidistribution, NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups, BooleanFunctionAnalysis; the compact Fourier transform and Parseval are owned by AlmostPeriodicityAndBohrSets §5.1 and cited; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; largest share Green–Tao 2010, 9 of 22 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 7 adapts Lemma 6.1 of Kravitz–Kuca–Leng (2024); Layers 3, 4 and 6 are the Gowers-norm prerequisites of the quasi-polynomial inverse theorem of Leng–Sah–Sawhney (2024), and Layers 1, 3, 5 state Appendix B of Green–Tao (2010) and Proposition 1.7 of Green–Tao (2008) in measure-theoretic form. Rests on the README's references and the three texts read in an earlier review.

## Not verifiable

- The openai/math repository named under Provenance and in the description was not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** The Provenance section of the README says the roadmap was extracted from a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0). That repository was not opened; `Suggested.lean` was not compared with it.
- **Scope.** Theorem 7.3 in its stated form (degree `2^k − 1`, bad-pair mass) appears in no cited text; it is derived here from Lemma 6.1 of arXiv:2407.08636v3, a preprint. The derivation was rechecked for `k = 1, 2` in an earlier review.
