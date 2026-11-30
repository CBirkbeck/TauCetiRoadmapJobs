# Review of GowersUniformityNorms (pull request #3266 at 5178f29)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The Haar-direction formula of 2.3 now carries `k ≥ 1` in the README and `(hk : 1 ≤ k)` in `Suggested.lean`, which excludes the `k = 0` counterexample, and the formula was recomputed for `k ≥ 1`. Both earlier format notes are repaired; there are no small corrections and no format notes. The two points left for the human reviewers stand.

## Previous findings

- R01 — repaired: "for `k ≥ 1`, if every `ν_i` is a Haar direction, then `dirBoxNorm μ ν f ^ 2^k = …`" (2.3, line 321); the theorem takes `(hk : 1 ≤ k)` (`Suggested.lean`, line 156).
- N01 — repaired: the spans of `h : Fin k → G` (Conventions, line 75) and of `K : Fin s → Measure G` (Layer 7, line 633) are each on one line.
- N02 — repaired: the module docstring lists for Layer 2 "Gowers–Cauchy–Schwarz, the Haar-direction formula and the smoothing inequality".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.3 Haar-direction formula, `dirBoxNorm_pow_of_isHaarDirection`, with `1 ≤ k` | `k = 0`, trivial group, `f = i`; `k = 1`, `ν = δ₀`; `k = 1`, `ν = μ`; general `k ≥ 1` | `k = 0`: left `0`, right `i`, now excluded by `hk`; `δ₀`: `‖f‖₂²` both sides; `μ`: `‖∫f‖²` both sides | holds |
| 2.3, general `k ≥ 1`, change of variables | vertex `x + Σ y⁰_i + ω·(y¹ − y⁰)`; shift of `x` by `Σ y⁰_i` | inner product of the constant family real and `≥ 0` (1.2), so root and power cancel; `y¹_i − y⁰_i` has law `ν_i ∗ (ν_i).neg = ν_i` | holds |
| 2.3 integrability under `MemLp f (2^k) μ` | law of `x + ω·h` under `μ ⊗ Measure.pi ν` | `μ ∗ ν = μ` for each vertex (0.2), so 0.3 applies with `2^k` factors in `L^{2^k}` | holds |

The rows for the untouched statements stand as in the previous review, of `a9b1e5d`.

- Source locators checked against the text: none; the diff changes no locator and no sourced statement (the formula of 2.3 carries no locator; it follows from the alternative formula of the same section).
- Library declarations: none new cited by the change; pins unchanged (Mathlib `1b1ccf4b`, Tau Ceti `2fd255d`, as the description says).
- Seeded sample: of the sampled targets none falls in the changed passages; 2.3, which does change, is the rows above.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `TauCetiRoadmap/GowersUniformityNorms/Suggested.lean`: 27 `sorry` warnings and nothing else; no `set_option`, no sorried data, single `import Mathlib`.
- Elaborated type of the changed theorem (`#check @…` on a copy): `{k : ℕ} (μ) [IsProbabilityMeasure μ] [μ.IsAddLeftInvariant], 1 ≤ k → ∀ ν, (∀ i, IsProbabilityMeasure (ν i)) → (∀ i, IsHaarDirection (ν i)) → ∀ f, MemLp f (2 ^ k) μ → …`; it agrees with the README bullet, no binder lost.
- The automatic checks all passed on this head; no change outside the roadmap folder.
- The pull request's title and description were read against this head: Layer 2's line ("Gowers–Cauchy–Schwarz, difference laws, Haar directions, smoothing") and the supplier sentence still describe it; nothing contradicted or left unstated.

Overlap check: read GowersInverseTheorem, AlmostPeriodicityAndBohrSets, NilsequenceEquidistribution, NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups, BooleanFunctionAnalysis; the compact Fourier transform and Parseval are owned by AlmostPeriodicityAndBohrSets §5.1 and cited; nothing else shared, and the change adds no shared object.

Source independence: changed passages only; 2 passages (the bullet of 2.3, the docstring line for Layer 2) compared with 0 sources, since neither states a sourced result, none shared; largest share Green–Tao 2010, 9 of 22 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 7 adapts Lemma 6.1 of Kravitz–Kuca–Leng (2024); Layers 3, 4 and 6 are the Gowers-norm prerequisites of the quasi-polynomial inverse theorem of Leng–Sah–Sawhney (2024), and Layers 1, 3, 5 state Appendix B of Green–Tao (2010) and Proposition 1.7 of Green–Tao (2008) in measure-theoretic form. Rests on the README's references and the three texts read in an earlier review.

## Not verifiable

- The openai/math repository named under Provenance was not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** The Provenance section of the README says the roadmap was extracted from a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0). That repository was not opened; `Suggested.lean` was not compared with it.
- **Scope.** Theorem 7.3 in its stated form (degree `2^k − 1`, bad-pair mass) appears in no cited text; it is derived here from Lemma 6.1 of arXiv:2407.08636v3, a preprint. The derivation was rechecked for `k = 1, 2` in an earlier review.
