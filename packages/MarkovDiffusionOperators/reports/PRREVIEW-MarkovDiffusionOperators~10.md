# Review of MarkovDiffusionOperators (pull request #5290 at 2b945d2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `e63e000`. Accepted: the one new declaration, `prekopa_secondOrder`, was recomputed on degenerate and quadratic instances and against its proof route, and it says what the Layer 11 item of the README says, with the same hypotheses; the file elaborates with `sorry` as its only warning, and the description agrees with the head. There are two small corrections and one format note, none blocking, and one question for the author. The locator [Brascamp–Lieb 1976, Theorem 4.2] could not be read legally, which is left to the human reviewers.

## C01 — The module docstring says the Helffer–Sjöstrand representation "needs the Friedrichs extension `𝐀` (UnboundedOperators UO-D06), a construction", but the pinned Tau Ceti already has the Friedrichs extension

A reader takes the sentence to mean that the Friedrichs extension is the missing carrier. It is not: at the pin, `LinearPMap.friedrichsExtension` (`TauCeti/Analysis/InnerProductSpace/LinearPMap/Friedrichs/Basic.lean`) builds it for every densely defined `S : E →ₗ.[𝕜] E` with a proof of `S.IsSymmetricBoundedBelow γ`. What is missing is its argument: the operator `M − L⃗` on `C_c^∞(ℝᵈ; ℝᵈ)` as a partial operator on `L²(μ_V; ℝᵈ)`, well defined on classes, with the proof that it is symmetric and nonnegative, which is a target of Layer 11. The representation is therefore still rightly left unstated; only the reason is off. It would be right as: "it needs the operator `𝐀`, the Friedrichs extension (UnboundedOperators UO-D06) of `M − L⃗`, whose symmetry and nonnegativity are targets of Layer 11". The description's sentence on the same point would change with it.

## C02 — The docstring of `prekopa_secondOrder` cites Brascamp–Lieb 1976, Theorem 4.2, while the README item it points to cites [CorderoErausquin2005, p. 402]

At this head the two files give different sources for one statement, so a reader who follows the docstring's "`README.md`, Layer 11" finds another locator there (README, Layer 11, the item "A quantitative Prékopa inequality from the Brascamp–Lieb inequality", line 259). The open revision of the README that the description mentions changes that item to [BrascampLieb, Theorem 4.2], and the two heads merge cleanly; if that revision merges first, nothing is to do. Otherwise the docstring would cite both, or the README item would gain the locator here.

## N01 — The README item does not name `prekopa_secondOrder`

The Brascamp–Lieb item of Layer 11 names its declaration (`Suggested.lean`: `gibbs_brascampLieb`); the Prékopa item names none, so the prose statement is not tied to its formal one. The description says this is added after the open revision of that line merges, which is a sound order.

## Questions for the author

- The docstring says that Brascamp and Lieb "show by an example" that the domination hypothesis does not follow from log-concavity. Is that example in the paper, and where (which remark or page after Theorem 4.2)? The article is behind the publisher's paywall and no legal copy was found, so the sentence could not be checked; if the paper only assumes locally uniform convergence of the integrals without giving an example, the parenthesis would say that instead.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `prekopa_secondOrder`, quadratic `W = x²/2 + btx + at²/2`, `m = d = 1` | `a > b²`; `a = b²`; `a < b²` | `Λ'' = a − b²`; `R = a − b·1·b`; `0 ≤ a − b² ≤ a − b²`. `a < b²`: `hpos`, `hdom` hold, `∫R < 0`, `hconv` fails | true; `hconv` needed | none |
| same, non-quadratic | `W = x²/2 + t⁴`; `W = (x − t)²/2` | `Λ'' = 12t²`, `R = 12t²s²`; `Λ'' = 0`, `R = 1 − 1 = 0` | equality both | none |
| same, `m = 0` | `ℝ⁰` a point, `s = 0` | `Λ` constant, `Ws = 0`, `R = 0`: `0 ≤ 0 ≤ 0` | true | none |
| same, `d = 0` | volume is the point mass; `hpos` vacuous | `Λ(τ) = W(τ, 0)`; `R = ∂²ₛW ≥ 0` by `hconv`; `∫R = ∂²ₛΛ` | true | none |
| same, junk values | `K = {t}` in `hdom`; empty `K` | `e^{−W(t,·)} ≤ g`: integrable, `Z > 0`, `gibbsMeasure (W t)` a probability, `log` not at `0`; `hpos` makes `invHessian` the true inverse | no junk reached | none |
| `Λ` is `C²` under `hdom` | integrands of `F'`, `F''` | `|∂ₛW| e^{−W} ≤ ‖s‖ g`; `|(∂ₛW)² − ∂²ₛW| e^{−W} ≤ ‖s‖² g`; continuity of `F''` by dominated convergence on a compact neighbourhood | `C²` | none |
| Route `∂²ₛΛ = E[∂²ₛW] − Var(∂ₛW)` | `Λ = −log F` | `Λ'' = −F''/F + (F'/F)² = E[∂²ₛW] − E[(∂ₛW)²] + E[∂ₛW]²` | agrees | none |
| Use of `gibbs_brascampLieb` with `f = ∂ₛW(t,·)` | its hypotheses | `f² e^{−W} ≤ ‖s‖² g`, `‖∇f‖² e^{−W} ≤ ‖s‖² g`: both in `L²(μ)`; `W t` smooth, `e^{−W t}` integrable | applies | none |
| Schur complement, `0 ≤ R ≤ ∂²ₛW` | Hessian of `W` on `(s, y)`, `y = −H⁻¹b`, `b = ∇ₓ∂ₛW` | minimum `∂²ₛW − ⟨H⁻¹b, b⟩ ≥ 0`; `⟨H⁻¹b, b⟩ ≥ 0`; `∂²ₛW e^{−W} ≤ ‖s‖² g` | `R` integrable, lower integral equals Bochner | none |
| README hypothesis (sums over `i`, `j`, a supremum) against `hdom` (operator norms, a dominating `g`) | norms on `ℝᵐ` | operator norm² ≤ sum of squares ≤ `m`·operator norm²; supremum of a continuous family is measurable | equivalent up to a constant in `g` | none |
| Lean encoding of `R` and `Ws` | read term by term | `fderiv (fderiv (τ ↦ W τ x)) t s s = ∂²ₛW`; `fderiv Ws x (H⁻¹ ∇Ws) = ⟨H⁻¹∇Ws, ∇Ws⟩`; `invHessian (W t)` is the `x`-Hessian | as the README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| `Suggested.lean`, module docstring (Layer 11) | UnboundedOperators UO-D06 | `TauCetiRoadmap/OperatorTheory/UnboundedOperators/README.md`, §4.7 | yes: closed forms and the Friedrichs extension | C01: the pin already has `LinearPMap.friedrichsExtension` |

- Source locators checked against the text: 0 of 1 (Brascamp–Lieb 1976, Theorem 4.2: paywalled). No target of the seeded sample (1.1, 1.2, 2.1–2.3, 4.1, 4.2) lies in changed or affected text.
- Library declarations opened at the pin: `TauCeti.LogConcave.lintegral_prod_right` and `TauCeti.hasPrekopaLeindler_volume` (`TauCeti/MeasureTheory/Integral/PrekopaLeindler/Basic.lean`); `TauCeti.hessianOperator`, `TauCeti.fderiv_gradient` (`TauCeti/Analysis/Calculus/Morse/Linearization.lean`); `LinearPMap.friedrichsExtension` (`TauCeti/Analysis/InnerProductSpace/LinearPMap/Friedrichs/Basic.lean`). No library statement of the second-order Prékopa bound or of the Brascamp–Lieb variance inequality was found.
- Cross-roadmap citations resolved: 1 (UnboundedOperators UO-D06), on `main`. Earlier findings: the previous review of this folder had no finding; its two small corrections concern the README's "From Tau Ceti" list, which this change does not touch and the other open pull request on this roadmap revises.
- Record: the README is unchanged; 11 layers at the merge base and at the head; no declaration removed, one added.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 141 edges, 0 problem(s)`; no upward or cyclic line. Nothing changed outside the folder.
- Elaboration of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`: eleven `sorry` warnings, nothing else; no `set_option`, no sorried data. The elaborated type of `prekopa_secondOrder` keeps `{d m : ℕ}` and all four hypotheses and agrees with the README item. One-tactic probe on a copy: `simp`, `rfl`, `infer_instance`, `exact?` all fail; not padding.
- Headlines: the quantitative Prékopa inequality is now stated; the Helffer–Sjöstrand representation is named in the module docstring as not stated (C01 on the reason). Downstream use: quantitative Prékopa inequality, 5 clauses: `W` smooth and jointly convex → Mathlib `ContDiff`, `ConvexOn`; `∇²ₓW` positive definite → `hpos`; domination → `hdom`; the measure `E_t` → `gibbsMeasure` (Layer 9); `(∇²ₓW)⁻¹` → `invHessian` on `TauCeti.hessianOperator`.
- The other open pull request that changes this roadmap (README only) and this head merge cleanly in a trial merge; no order is needed, and C02 and N01 are settled by it.

Overlap check: read LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, GaussianIsoperimetryAndClusters; nothing shared by the change. LogConcaveFunctionalInequalities puts the Brascamp–Lieb inequality outside its scope; Prékopa's theorem itself is Tau Ceti's and is cited, not restated.

Source independence: changed passages only; 2 passages (the module docstring's Layer 11 lines, the docstring of `prekopa_secondOrder`) read, 0 compared with a source, since the one source they cite (Brascamp–Lieb 1976) could not be read; the wording follows the README's own item; largest share BGL, unread; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 6–8 and 10 are the `Γ₂` results of Bakry–Émery theory as in Bakry, Gentil and Ledoux (2014); Layer 11 is the Brascamp–Lieb inequality and the second-order form of Prékopa's theorem (Brascamp and Lieb, 1976; Cordero-Erausquin, 2005) and the Helffer–Sjöstrand representation (1994). Rests on the README's references, none read.

## Not verifiable

- Brascamp–Lieb 1976, Theorem 4.2, and the example the docstring attributes to the paper: the article resolves only to a paywalled publisher's page; no legal copy.
- [BGL], which carries most of the README's locators: paywalled, as in the earlier reviews; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- **Not tested.** The locator Brascamp–Lieb 1976, Theorem 4.2, and the docstring's sentence that the paper gives an example (`TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`, docstring of `prekopa_secondOrder`) were not read: no legal copy. The statement itself was checked by computation.
- **Not tested.** [BGL] has the largest share of the README's locators; its text and contents remain unread, so wording and arrangement were not compared with it.
