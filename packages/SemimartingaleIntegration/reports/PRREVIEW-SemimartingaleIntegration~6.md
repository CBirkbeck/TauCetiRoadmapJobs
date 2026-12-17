# Review of SemimartingaleIntegration (pull request #6410 at 50b31be)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 45 lines changed since `be55eb2`: the three small corrections of the previous review are repaired (the jump times of the §7.3 counterexample, `0 ≤ c` in §3.3, the squared norm in the route of §4.7), two of its four format notes are repaired and the question on Protter's locators is answered in the text; the changes introduce no new problem, and `Suggested.lean` still elaborates with `sorry` as its only warning. Two format notes remain, none blocking. The three points left to the human reviewers are unchanged.

## N01 — `Suggested.lean` still imports the `Suggested` module of GeneralTheoryOfProcesses

Unchanged, and stated in the module docstring: the statements are checked against the other roadmap's prototypes, not against the pinned libraries alone. The import becomes `TauCeti.*` modules when GeneralTheoryOfProcesses is realised.

## N02 — A few citations still carry no locator

"Rao 1969" now has its entry under References and Stricker (1977) is cited in §6.5. Mémin (§§5.5, 7.2, 7.6), Cherny–Shiryaev (§7.4) and Métivier–Pellaumail (§2.6, twice) are still cited by author alone, with no theorem or page.

## Previous findings

- The previous review, of `be55eb2`, had no finding (no R01); its small corrections and format notes are accounted for here.
- C01 — repaired: "on a one-point space, let `t_k ↑ 1` as in §7.2 and `X_t = ∑_k a_k 1_{t ≥ t_k} e_k` in `ℓ²`" (§7.3; §7.2 has `t_n ↑ 1`). The paragraph now refers to target 3, the target that assumes both control processes.
- C02 — repaired: "if `X` is càdlàg, `X_⊥ = 0`, `0 ≤ c` and `‖X_s‖ ≤ c` for `s < τ`, then `‖X^{τ−}_t‖ ≤ c`" (§3.3 target 3), as in `norm_stoppedProcessBefore_le`.
- C03 — repaired: "`controlNormSq` of `Wₙ − V` is at most `4k‖B‖²` times its squared `L²(ν)` norm" (route of §4.7).
- N01 — not repaired (the import of the other roadmap's module): carried as N01, a format note.
- N02 — partly repaired: Rao (1969) is in the References and Stricker (1977) is cited; Mémin, Cherny–Shiryaev and Métivier–Pellaumail remain without locators: carried as N02.
- N03 — repaired: the attribution example is a fenced block inside its list item again.
- N04 — repaired: "For `M ∈ ℳ²` and `M`-integrable `V ∈ L²(μ_M)`" (§5.2 target 6).
- Question on §6.5 — answered in the text: "Stricker 1977; Protter, Theorem II.4" and "Protter, Theorem II.2"; the sentence on textbook statements assuming equivalence is replaced by "Absolute continuity `Q ≪ P` suffices because boundedness in probability passes from `P` to `Q`."

## Verified sound

### Adversarial table (statements the change touches)

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, **Examples** (`P = 0`) | `P = 0`, any `X`, any predictable `V` | good integrator: `P{C ≤ ‖·‖} = 0 ≤ ε`; `L(X)`: `Z = Yₙ = 0` are semimartingales, a.e. equalities and Émery limit hold as `0 → 0` | sentence true by the Lean definitions | none |
| §3.3 target 3 | `τ = ⊥`, `c = −1`; `c = 0` | `c = −1` now excluded; `c = 0`: `X = 0` before `τ`, `X^{τ−} = X_{τ−} = 0`, norm `0 ≤ 0`; Lean has `hc0 : 0 ≤ c` | README = Lean | none |
| §4.7 route, target 2 | scaling `W ↦ λW` | `controlNormSq` scales as `λ²`, squared `L²(ν)` norm as `λ²`; bound `4k‖B‖²∫‖W‖²dν` from `A_{τ_k−} ≤ k` | consistent | none |
| §5.2 target 6, last sentence | `M ∈ ℳ²`, `V ∈ L²(μ_M)` | the hypothesis is now on `M`, the integrator of the conclusion `∫ B(V, dM)`; `N` no longer free | consistent | none |
| §6.5 targets 1, 2 and remark | `Q ≪ P` finite; `Q = 0` | `P(Aₙ) → 0 ⇒ Q(Aₙ) → 0` (finite measures), so bounded in `P`-probability gives bounded in `Q`-probability; `Q = 0`: trivially a good integrator | remark true; statements unchanged | none |
| §7.3 remark, first counterexample | `t_k = 1 − 1/(k+1)`, `a_k = k⁻²`, `c_k = k` | `∑|a_k| < ∞`; `∑c_k²a_k² = ∑k⁻² < ∞`; variation on `[0,1]` `∑|c_k a_k| = ∑k⁻¹ = ∞`; left limit at `1` exists in `ℓ²` | counterexample valid | none |

The rows for the untouched statements stand as in the previous review, of `be55eb2`.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §3.3 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §3.3 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §3.3 | GeneralTheoryOfProcesses §4.5 | yes | yes | `jumpAt`, `singleJump` defined there |
| §4.7 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §4.7 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §4.7 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §4.7 | GeneralTheoryOfProcesses §3.3 | yes | yes | Doléans measure of an increasing process |
| §4.7 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §5.2 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §5.2 | GeneralTheoryOfProcesses §2.7 | yes | yes | Class D and class DL |
| §5.2 | GeneralTheoryOfProcesses §3.3 | yes | yes | Doléans measure of an increasing process |
| §5.2 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §5.2 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |

§6.5 and §7.3 cite only sections of this roadmap (§6.1, §6.4; §§4.3–7.2), all present.

- Changed passages read in full: 8 (Conventions, §3.3, §4.7 route, §5.2 target 6, §6.5, §7.3 remark, the provenance example, References). Of the seeded sample, §3.3 and §5.2 fall in them; neither changed passage carries a source locator.
- Changes outside the folder since `be55eb2`: GeneralTheoryOfProcesses only (its README and line breaks in four signatures of its `Suggested.lean`); no heading or section id changed, and none of the reworded statements there (announcing sequences on ℕ, uniform integrability hypotheses, `HasRNP` names) is quoted in this roadmap. No change outside the pull request's four folders.
- Elaboration of `Suggested.lean`: exit 0, 198 `sorry` warnings, no other message; `norm_stoppedProcessBefore_le`, `IsGoodIntegrator`, `IsSemimartIntegrable`, `IsSemimartingale` read at this head for the rows above. `Suggested.lean` is unchanged since `be55eb2`, so the one-tactic probe of the previous review stands.
- Dependency check: `depcheck: 38 roadmaps, 134 edges, 0 problem(s)`.
- Pull-request text read against the head: its description of this roadmap (contents, supplier, the build of the four files) agrees with the folder; nothing to correct.
- Overlap check: read StochasticCalculus (main and this head), LevyItoDecomposition, BanachValuedMartingales, LevyProcesses, as in the previous review; the change touches no owned object; StochasticCalculus at this head cites this roadmap for the integral, the brackets and the Itô rules; nothing shared with the others.

Source independence: changed passages only: 8 passages compared, none carries source wording (the new locators are numbers only); largest share Métivier 1982, 83 of about 190 citations, text and table of contents unreadable; arrangement not compared again (no layer added, removed or reordered).

Research link: from the README's sources: the integral on `L(X)` and its maximality are Jacod (1980), Chou–Meyer–Stricker (1980) and Mémin (1980); the Émery topology is Émery (1979); σ-martingales are Émery (1980); the Bichteler–Dellacherie proof follows Beiglböck–Siorpaes (2014); the vector criteria are Cherny–Shiryaev (2002), written for asset pricing.

## Not verifiable

- Protter, Theorems II.2 and II.4 (the new locators of §6.5): the book has no legal open copy; the numbers were not checked against the text.
- Stricker (1977) and Rao (1969), newly cited or listed: not read; they are cited without a locator.
- M. Métivier, *Semimartingales* (1982), He–Wang–Yan, Jacod–Shiryaev, Métivier–Pellaumail, Mémin (1980), Cherny–Shiryaev (2002): as in the previous review, no legal open copy or behind a paywall.

Automatic checks set aside as false positives: the report of `sorry` inside definitions and instances (in all fifteen places the data are written out and `sorry` stands only in proof fields or subtype proofs, or the instance is of a proposition such as completeness or closedness); the report of definitions that pick their datum by choice (the README states each choice with the uniqueness up to indistinguishability that makes it harmless); the report of names in code font that `Suggested.lean` does not declare (the Conventions say that the names of the target lists are proposed names).

## Source issues

- none

## For the human reviewers

- **Scope.** The pull request moves the general integration theory (integral against càdlàg martingales, brackets, semimartingale Itô rules) from StochasticCalculus, a roadmap on main, into this new roadmap, and makes StochasticCalculus cite it (`TauCetiRoadmap/StochasticCalculus/README.md`).
- **Licence.** `Suggested.lean` takes its definitions, by its own comments, from the brownian-motion repository (github.com/RemyDegenne/brownian-motion, commit `3d15729`, Apache 2.0), including files by Etienne Marion and Yongxi Lin; the README's provenance section tells implementers which files to copy.
- **Not tested.** Métivier's *Semimartingales* (1982) has the largest share of the locators (83) and could not be read: neither the wording nor the arrangement was compared with it.
