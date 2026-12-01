# Review of GibbsSpecificationsGeneralSpinAndPseudolikelihood (pull request #3388 at 3991ef3)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 60 lines changed since `ae4e3eb`, and both earlier findings are repaired (the threshold of the negative control in 3.2 is now `|J| < ¼`, and `Suggested.lean` has no `set_option`), as are the three small corrections and both format notes; the repairs introduced no new problem. There are no findings, no small corrections and no format notes. As before, none of the cited texts could be read from a legal place, so the locators, the two public formalisations named in the README and the two defects it asserts in Gaetan–Guyon are left to the human reviewers.

## Previous findings

- R01 — repaired: the Check of 3.2 (README lines 401–405) now reads `1 · 0 + 2 · 2 · 2|J| = 8|J| < 2`, accepted "for every `|J| < ¼`", against `1 · ∞ = ∞` with `oscENNReal`; recomputed, agrees.
- R02 — repaired: `localConvergence` is an `abbrev` (`Suggested.lean` line 349) and the file contains no `set_option`; it elaborates with the 32 `sorry` warnings only.
- C01 — repaired: the overview (README lines 54–58) says "The results of Layers 1–4 are in Georgii … those of Layer 5 in Gaetan–Guyon …"; no layer is said to follow a text.
- C02 — repaired: the module docstring (lines 19–21) lists five prose targets and says "The convexity of the Gibbs set, recalled in 2.2, is DimerModelsAndLozengeTilings 4.5".
- C03 — repaired: *Downstream consumers* (README lines 720–721) names only FiniteGibbsPointProcesses, which is an open roadmap; the roadmap that did not exist is no longer named.
- N01 — repaired: `homogeneousPotential` (lines 567–578) tests `B = {B.min' h}` and `B = {B.min' h, B.min' h + 1}`; no `Exists.choose`, locality proved.
- N02 — repaired: `#check Bool` and the second pin of `Measure.pi` are gone; `#check @MeasureTheory.Measure.pi` remains once (line 881).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.2 negative control for `oscENNReal` (changed Check) | `Φ_{{i}} = x²/4`, `Φ_{{i,i+1}} = −J tanh x_i tanh x_{i+1}` on ℤ | real osc: `1·0 + 2 bonds · |B| 2 · osc 2|J| = 8|J|`, `< 2` iff `|J| < ¼`; extended: `1·∞ + 8|J| = ∞`; README says the same | holds | none |
| 3.2 Checks beside it (cited by the change) | same potential, factor `|B| − 1`; factor `|B|` with `oscENNReal` | `0·∞ + 2·2|J| = 4|J| < 2` iff `|J| < ½`; `1·∞ = ∞` for every `J`; consistent with the changed Check | holds | none |
| `homogeneousPotential` (changed body), 4.3 | `B = {i}`; `B = {i, i+1}`; `B = {3, 5}`; `B = ∅` | proved in a scratch copy: `φ₁(ω i)`; `φ₂(ω i)(ω (i+1))` (`min' = i`, `B ≠ {i}`); `0`; `0` — README 4.3 says the same | holds | none |
| `exists_isPositiveHomogeneousMarkov_iff` (uses the changed definition) | signature after the change | type unchanged: `gibbsKernel (Multiplicative ℤ) (homogeneousPotential φ₁ φ₂) Λ`; potential values as in the row above | holds | none |
| `localConvergence` (`def` → `abbrev`), 2.1 | `#check @localConvergence` at the head | `(Γ I E) → [Group Γ] → [MulAction Γ I] → [TopologicalSpace E] → [MeasurableSpace E] → TopologicalSpace (ProbabilityMeasure (FullShift Γ I E))`; no warning besides `sorry` | holds | none |
| Module docstring, Ising convention (changed sentence) | GibbsMeasuresAndTheIsingModel Conventions on main | main: spins are `Bool`, `spin true = −1` (README line 90); docstring says the same | holds | none |

The rows for the untouched statements stand as in the previous review, of `ae4e3eb`.

- Source locators checked against the text: 0; the change adds no locator, and no cited text is readable from a legal place (as in the previous review).
- Library declarations opened at the pin: `MeasureTheory.Measure.pi` (pinned by `#check` at line 881, elaborates); no other library name is added or changed.
- Cross-roadmap citations resolved for the changed passages: DimerModelsAndLozengeTilings 4.5 (on main), GibbsMeasuresAndTheIsingModel Conventions (on main, line 90), FiniteGibbsPointProcesses and MarkovRandomFieldsAndAutoModels (open roadmaps). No roadmap on main or at an open head names this roadmap, so "no roadmap … consumes this one" holds.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 32 `sorry` warnings and no other message; no `set_option` in the file. Four proved probes of `homogeneousPotential` on a scratch copy close.
- Pull request text against this head: 37 headlines, 32 with a Lean name and five in prose (§§1.1, 2.1 (two), 5.2, 5.4) agree with the docstring; "compiles with only `sorry` warnings" and "its body uses no choice" hold; the open supplier named is still open; no change outside the folder.
- The automatic checks reported one item, set aside below.

Overlap check: read GibbsMeasuresAndTheIsingModel, DimerModelsAndLozengeTilings, MathematicalStatisticsNonparametric, MarkovRandomFieldsAndAutoModels, FiniteGibbsPointProcesses, ConstructiveFieldTheoryPhi4; nothing shared. The change moves no ownership: finite-spin kernels, potentials and Dobrushin's coefficient stay with GibbsMeasuresAndTheIsingModel, convexity of the Gibbs set with DimerModelsAndLozengeTilings 4.5, finite-volume coding and pseudolikelihood with MarkovRandomFieldsAndAutoModels 5.1.

Source independence: changed passages only — 3 changed prose passages (the overview's sentence on sources, the Check of 3.2, *Downstream consumers*) read; 0 compared with 0 sources, since Georgii, Gaetan–Guyon, Besag and van Lieshout remain unreadable; largest share Georgii, 37 of 49 locators; the change adds, removes or reorders no layer, so the arrangement was not compared again (previous result: independent on the evidence of the README's own locators, table of contents not read).

Research link: Layers 1–3 are the existence and Dobrushin uniqueness theory of Georgii (2011), Layer 5 the coding and pseudolikelihood asymptotics of Besag (1974) and Gaetan–Guyon (2010, Theorems 5.4, 5.6), a prerequisite of the Comets–Janzura normality the README lists as beyond; rests on the README.

## Not verifiable

- Every locator into Georgii, *Gibbs Measures and Phase Transitions* (2nd ed., 2011): no legal copy was found; includes the claims about Example (2.27), the remark after (8.8) and Comment (3.8)(2).
- Every locator into Gaetan–Guyon (2010): paywalled; includes the README's statements about the proof of Lemma 5.1 and the normalisation of `I_n^C` on p. 199.
- Besag (1974), §6.1, pp. 211–212, and van Lieshout (2019), p. 64: not readable.
- The contents of the two public formalisations named under *Prior formalization* were not opened.

Automatic checks set aside as false positives: the section comment before the closing `#check` lines was reported as having no declaration under it; the `#check` pins of library declarations are what stands under it, and they are allowed.

## Source issues

- none

## For the human reviewers

- **Not tested.** Georgii (2011) carries 37 of the README's 49 locators and could not be read: neither the wording nor the table of contents was compared with it. Gaetan–Guyon, Besag and van Lieshout were unreadable too.
- **Licence.** The README's *Prior formalization* says that `IsQuasilocalFun`, `IsNearestNeighbour` and `IsPositiveHomogeneousMarkov` are also names in or4nge19/GibbsMeasure (Apache-2.0 per the README), and that lean-MSSS (the author's) proves variants; neither repository was opened to compare statements.
- **Source claims.** The README asserts two defects in Gaetan–Guyon (proof of Lemma 5.1, p. 194; the normalisation of `I_n^C`, p. 199) and adapts both statements; someone with the book should confirm them before they enter the errata register.
