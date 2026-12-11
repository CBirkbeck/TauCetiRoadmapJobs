# Review of MarkovDiffusionOperators (pull request #5444 at 757fc49)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `1b22e9f`. Accepted: `Suggested.lean` now takes the Gaussian isoperimetric profile from the pinned Tau Ceti instead of restating it, the library definition has the same formula as the removed one, so `Bobkov`, `gibbs_bobkov` and `gibbs_isoperimetric` are unchanged in meaning, the file elaborates, and the README sentences that follow it (Layer 10, the two supplier paragraphs, the name `prekopa_secondOrder` in Layer 11) agree with the Lean file and with the libraries at the pins. Two small corrections, neither blocking: the merge order with the other open revision of this file is not stated, and one sentence of the description lists a statement that never used the profile. [BGL] remains unread, which is left to the human reviewers.

## C01 — This head and the open CoulombAndRieszGases pull request both edit the import header of `Suggested.lean`, and neither says which merges first

The pull request "Add CoulombAndRieszGases roadmap and its supplier statements" (#5420, same author, open at `27a7651`) inserts `import TauCeti.Analysis.Convex.LogConcave` and `import TauCeti.Probability.Concentration.Poincare.LogSobolev` directly above the line `import TauCeti.Probability.Quantile` of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`; this head replaces that line (line 5). A trial merge of the two heads conflicts in that file and nowhere else (the README merges), so the second to merge must be rebased, and a reader of either description does not learn it.

A sentence in the description saying which goes first would do. The resolution is the union of the import lines: the two of #5420 and `TauCeti.Probability.Distributions.Gaussian.IsoperimetricProfile`, without `TauCeti.Probability.Quantile`.

## C02 — The description lists `gibbs_enlargement` among the statements that used the profile

"so the statements `Bobkov`, `gibbs_bobkov`, `gibbs_isoperimetric` and `gibbs_enlargement` mean the same thing": `gibbs_enlargement` (lines 257–264) is stated through `ProbabilityTheory.cdf (ProbabilityTheory.gaussianReal 0 1)` only and never mentioned the profile, at the merge base or now. The three statements the replacement touches are `Bobkov`, `gibbs_bobkov` and `gibbs_isoperimetric`; naming those three would be exact.

## Previous findings

The previous AI review of this folder read another pull request (#5420 at `27a7651`) and had no finding. Its small correction on the unstated merge order between that pull request and this one concerns both descriptions; this description does not name #5420 either, so it stands here as C01. Its other remarks are about text of #5420 that this head does not contain.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Profile replaced by `TauCeti.Probability.gaussianIsoperimetricProfile` | body at the pin against the removed body | both: `if 0 < u ∧ u < 1 then gaussianPDFReal 0 1 ((gaussianReal 0 1).quantile u) else 0`; `u = 0, 1`: `0` on both; `u = 1/2`: `φ(0)` on both | same function | none |
| `Bobkov` (def, uses the profile) | `f = 0`; `ρ ≤ 0`; half-space indicator limit in `N(0,1)`, `ρ = 1` | `f = 0`: `√ρ·I(0) = 0 ≤ ∫ √0 = 0`. `ρ ≤ 0` excluded by `0 < ρ`. Half-space: both sides `φ(r) = I(Φ(r))` | as README Layer 10 | none |
| `gibbs_isoperimetric` | `A = ∅`; `A = univ`; half-space, `V = ‖x‖²/2` | `∅`, `univ`: `I(0) = I(1) = 0`, so `c < 0` and `c·r ≤ 0`. Half-space: `Φ(a + r) − Φ(a) ≈ φ(a) r ≥ c r` for `c < φ(a)` | true | none |
| Layer 10 list of properties of `I` | each against a pinned theorem | `I(Φ(x)) = φ(x)`: `_cdf`; `I(0) = I(1) = 0`: `_zero`, `_one`; continuity: `continuous_…`; strict concavity on `[0,1]`: `strictConcaveOn_…`; symmetry: `_one_sub`; `I'' = −1/I` on `(0,1)`: `hasDerivAt_deriv_…` | all present with these statements | none |
| `prekopa_secondOrder` (named in Layer 11) | `W = x²/2 − tx + bt²/2`, `m = d = 1`; `d = 0`; `m = 0` | jointly convex iff `b ≥ 1`; `Λ = (b − 1)t²/2 + const`, `∂²Λ = b − 1`; `R = b − (−1)²/1 = b − 1`: equality, `≥ 0`. `d = 0`: `Λ = W`, `R = ∂²ₛW ≥ 0`. `m = 0`: all `0` | true; hypotheses equal the README's (smooth, jointly convex, `∇²ₓW > 0`, local domination) | none |
| `prekopa_secondOrder`, domination hypothesis | Lean `hdom` against the README's sup condition | `∂²(e^{−W}) = e^{−W}(∂W·∂W − ∂²W)`, bounded by the three dominated terms; sup over compact `K` of a continuous function is continuous, so "integrable sup" and "integrable majorant" agree | same hypothesis | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 10 (opening paragraph, *Needs:*) | GaussianIsoperimetryAndClusters §1.1 | on `main`, "1.1 The Gaussian isoperimetric function" | yes: `I(v) = φ(Φ⁻¹(v))` on `(0, 1)`, `0` otherwise, with `I(Φ(s)) = φ(s)`, symmetry, continuity, `I' = −Φ⁻¹`, `I'' = −1/I`, strict concavity | its `Suggested.lean` keeps its own definition with the same formula; no fully qualified name is shared |
| Layer 10 (Gibbs item, Checks) | GaussianIsoperimetryAndClusters §§8.1–8.3, Layer 8 | on `main`: 8.1 Borell–Sudakov–Tsirelson, 8.2 Minkowski-content form, 8.3 Bobkov's inequality | yes | comparison, untouched by the change |
| From TauCetiRoadmap.GaussianIsoperimetryAndClusters | GaussianIsoperimetryAndClusters §1.1 | as above | yes | "imports no file of that roadmap": true, the import is a Tau Ceti module |

- Source locators checked against the text: 0. The change adds none; the seeded sample (1.1, 1.2, 2.1, 2.2, 2.3, 4.1, 4.2) lies wholly in untouched text and cites only [BGL], which is unread.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.Probability.gaussianIsoperimetricProfile` and its theorems `_cdf`, `_zero`, `_one`, `_one_sub`, `continuous_…`, `strictConcaveOn_…`, `hasDerivAt_deriv_…` (`Probability/Distributions/Gaussian/IsoperimetricProfile.lean`); `MeasureTheory.Measure.quantile` (`Probability/Quantile.lean`); `TauCeti.LogConcave.lintegral_prod_right`, `TauCeti.hasPrekopaLeindler_volume` (`MeasureTheory/Integral/PrekopaLeindler/Basic.lean`).
- Cross-roadmap citations resolved: 3 (table above), on `main` at `ca9610f`.
- Elaboration of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`: eleven `sorry` warnings, nothing else; no `set_option`, no sorried data. The elaborated types of `Bobkov`, `gibbs_bobkov` and `gibbs_isoperimetric` name the library profile and keep every binder. The change adds no declaration, so the one-tactic probe had nothing to try.
- Automatic checks at this head: all passed; the only note is the bare `import Mathlib`. Nothing changes outside the folder. Dependency check: `depcheck: 27 roadmaps, 118 edges, 0 problem(s)`; no upward or cyclic line.
- Record: eleven layers at the merge base and at the head, no heading removed, retitled or added. One Lean declaration removed, the restated profile, which the pinned Tau Ceti defines and the README still names (Layer 10 and both supplier paragraphs).
- Other open pull requests changing this roadmap: #5417 merges cleanly; #5420 conflicts in the import header (C01). No cited id is dropped by an open pull request, and this change drops none.

Overlap check: read LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, GaussianIsoperimetryAndClusters; the Gaussian isoperimetric profile is owned by GaussianIsoperimetryAndClusters §1.1 and this roadmap now only uses its Tau Ceti implementation; the change touches nothing shared with the other two.

Source independence: changed passages only; 5 changed passages read (the Layer 10 sentence, the Layer 11 label, the two supplier sentences, the `Bobkov` docstring), 0 compared with a source, since they state library and ownership facts and quote no source; largest share BGL, 80 of the README's bracketed citations, unread; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap develops the Γ-calculus of Bakry, Gentil and Ledoux (2014): curvature-dimension conditions giving Poincaré, logarithmic Sobolev and Bobkov isoperimetric inequalities, with the Brascamp–Lieb inequality and quantitative Prékopa theorem of Brascamp and Lieb (1976). Rests on the README and its reference list; no source read.

## Not verifiable

- [BGL] locators of the seeded sample (1.1, 1.2, 2.1, 2.2, 2.3, 4.1, 4.2) and `[BGL, (8.5.7)]` in the changed Layer 10 sentence: the book is recorded as uncertified and was not read; the sentence's citation is unchanged from `main`.
- [BrascampLieb, Theorem 4.2] on the Layer 11 item that now carries the Lean name: not read in this review; the citation is unchanged from `main`.
- The description's line that `python3 .github/scripts/check_roadmap_topics.py` passes: not run.

## Source issues

- none

## For the human reviewers

- **Not tested.** [BGL] carries most of the README's citations (80) and remains unread; the change adds no citation, so wording and arrangement were not compared with it.
