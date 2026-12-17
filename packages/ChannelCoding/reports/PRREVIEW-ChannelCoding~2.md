# Review of ChannelCoding (pull request #6730 at 86d3484)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 218 changed lines since `5f5a1c8`. Accepted: no finding. The change rewrites no theorem; the one definition it touches, `finiteMutualInformation`, is equal by `rfl` to its form on `main`; every Tau Ceti declaration it now names exists at the pin with the hypotheses the text gives; and all 24 declarations of outside libraries named in the new Prior formalization paragraph were read at the snapshots the description lists and say what the README says of them. There are five small corrections (two of them on untouched text, carried over from the previous review) and one format note, none blocking. Two points are left to the humans: the licence line of one credited library, and the resemblance of some declaration names to an outside library's.

## C01 — The Prior formalization paragraph says what outside libraries prove and lack without saying at which revision

The paragraph in "Scope and ownership" (README lines 544–652) asserts that five repositories prove certain statements and that three statements were "not found" in them. Those repositories change, so a reader who opens them later cannot tell whether a mismatch is an error of the README or a later commit; the "not found" sentences in particular become false the day one of the libraries adds the statement. The revisions are known: the pull request's description lists one commit per repository, and at those commits every positive claim checks out (see C02 for one omission).

The smallest change is to put the commit beside each repository's name where it is first mentioned in the paragraph (for example "google-deepmind/formal-papers, at commit 6fbdced"), and to let the closing sentence read "Not found in these libraries at those commits: …".

## C02 — The credit for 2.2 and 2.3 omits the deterministic-decoder Feinstein bound of formal-papers-2026

For formal-papers-2026 the bullet on 2.2 and 2.3 (README lines 598–601) names only `Papers.arxiv_2604_17964.exists_code_feinstein_s`, "for codes decoded at random by a decoding metric". The same file, `ProbabilityBounds.lean`, also proves `Papers.arxiv_2604_17964.exists_det_code_feinstein`: for `n ≥ 1`, `M ≥ 1`, an input law on words of length `n`, any channel on such words and `γ > 0`, there are an encoder and a deterministic maximum-likelihood decoder whose average error is at most the probability that the normalised information density is at most `log M / n + γ`, plus `exp (−n γ)`. Its error quantity is an average over messages (`detErrorProb` in that paper's `Defs.lean`), so the sentence "Feinstein's lemma in the per-message form of 2.2 was not found" stands; but this statement, with an ordinary decoder, is closer to 2.3 than the one credited. Adding it to the bullet would complete the credit.

## C03 — ChannelPolarization, an open roadmap, says it copies `labelEntropy` from ChannelCoding 1.1, which after this change has none of its own

The description states that `Suggested.lean` drops its local `labelEntropy`. It does not say that the open roadmap ChannelPolarization, at its head, lists `labelEntropy` first among the definitions "Copied verbatim from ChannelCoding 1.1" (its README, 1.1) and declares that copy in its own Lean file. Once this change merges, that sentence points at a definition ChannelCoding no longer declares, and its `finiteMutualInformation` no longer has the same body text as the one here (it is still equal to it). Nothing in this folder needs to change; a sentence in the description saying that ChannelPolarization's copy is to follow (import `TauCeti.InformationTheory.LabelEntropy` there as well) would tell a reader of both.

## C04 — Untouched text: the `*Needs:*` line of 2.4 attributes the entropy `log M` of a uniform label to a section that does not state it

README, 2.4, lines 369–370: "ProbabilisticAndMetricNumberTheory §5.1a (the entropy `log M` of a uniform label, the chain rule)". This is C01 of the previous review, not repaired; the change does not touch or affect it. §5.1a on `main` still states the chain rule, the bounds `0 ≤ H(X) ≤ log |A|` and additivity for independent labels, and gives a uniform value only for the fair bit, in a Check; none of the five `TauCeti.labelEntropy` lemmas now listed under "From Tau Ceti" is that fact either. For a separate pull request: "§5.1a (the chain rule); `H(U) = log M` for a uniform label, immediate from the definition".

## C05 — Untouched text: the kernel bullet of 1.1 does not say that Tau Ceti already has the square case

README, 1.1, second API bullet, and the first bullet of "From Tau Ceti". This is C02 of the previous review, not repaired; the change adds a second bullet to "From Tau Ceti" and leaves this one as it was. At the pin, `TauCeti/Probability/Kernel/Matrix/Basic.lean` has `ProbabilityTheory.Kernel.toMatrix_mem_rowStochastic` (the matrix of a Markov kernel on one finite type is row-stochastic) and `Matrix.rowStochastic.toKernel` with its singleton formula, with entries in `ℝ≥0`. For a separate pull request, one clause: "Tau Ceti has the case `A = B` with entries in `ℝ≥0`; the bullet is its rectangular, real-valued form."

## N01 — Untouched text: the route of 1.1 calls the formula `I(p, W) = H(q) − ∑ a, p a · H(W a)` "the second bullet" three times; it is the third

README, 1.1, the Route paragraph (lines 123–133). The second API bullet is the one on Markov kernels. The new paragraph cites the bullet by its formula and is not affected.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `finiteMutualInformation` on `TauCeti.labelEntropy` (changed) | definitional unfolding; a fair bit paired with itself; two independent fair bits | equal by `rfl` to the three sums of `negMulLog` of fibre masses, the body on `main`; `log 2 + log 2 − log 2 = log 2`; `2 log 2 − 2 log 2 = 0` | same object as on `main` | none |
| 1.1 `channelMutualInformation_eq_sum` (rests on the changed definition) | Z channel, uniform input | `q = (3/4, 1/4)`, `H(q) = 0.5623`, `∑ p H(W a) = 0.3466`, `I = 0.2158`; double sum the same | true | none |
| "1.4 here has no nonemptiness hypothesis" | empty `A` with `n ≥ 1`; empty `A` with `n = 0` | no input law, `sSup ∅ = 0 = n · 0`; one word on each side, `I = 0 = 0 · C` | true without `Nonempty A` | none |
| "2.4 here … without `M ≥ 1` and nonempty input alphabet" | `M = 0`; empty `X` | `1 · log 0 = 0 ≤ C + h(0) = C`, and `C ≥ 0`; empty `X` forces `M = 0`, `C = sSup ∅ = 0`, `0 ≤ 0` | true as stated | none |
| Scope: `fano_average` gives `(1 − Pₑ) log M ≤ I(U; Y) + log 2` for `M ≥ 2` | pinned statement `1 − (I + log 2)/log M ≤ Pₑ`, `hM : 2 ≤ M` | multiply by `log M > 0`: `log M − I − log 2 ≤ Pₑ log M` | matches | none |
| Prior formalization 1.1–1.3 (formal-papers) | definitions and four theorems read | `channelMutualInfo = (H(q) − ∑ p H(W x)) / log 2`; double sum in `Real.logb 2`; `PMF.mix` inequality for `a + b = 1` in `ℝ≥0`; `IsGreatest` over `Set.range` with `[Nonempty X]` | as described | none |
| Prior formalization 1.5: bits against nats | `δ = 0.11`; `ε = 0.3` | here `log 2 − h(0.11) = 0.3466` nats; there `1 − h/log 2 = 0.5001` bits `= 0.3466/0.6931`; `(1 − ε) log 2 = 0.4852` nats `= 0.7` bits | consistent | none |
| Prior formalization 2.2/2.3 and 3.1 (formal-papers) | threshold set, variance, Chebyshev and expurgation statements read | set `2^τ q⊗ⁿ(y) < Wⁿ(y | x)`, bound `P[complement] + M 2^(−τ)` for `M ≥ 1`, any real `τ`; complement at `τ = n(I − δ)` at most `V/(n δ²)` for `n ≥ 1`, `δ > 0`, density in `logb 2`; `2M → M` messages, max error `≤ 2 ·` average | as described | none |
| Prior formalization 2.2/2.3 (formal-papers-2026) | `exists_code_feinstein_s`, `stochErrorProb`, `exists_det_code_feinstein`, `detErrorProb` read | both error quantities are averages over messages; `0 < s ≤ 1`; deterministic form in the same file not named | as described; one credit missing | C02 |
| Prior formalization 2.4, 3.2, 3.3 (atlas-lean) | four theorems read | weak converse `(1 − Pₑ) logb 2 M ≤ n C + h(Pₑ)/log 2`, `1 ≤ M`, `[Nonempty α]`; Gallager `4 M^ρ exp(−N E₀)`, `0 < M`, `0 ≤ ρ ≤ 1`; achievability `2^(nR) ≤ M`, every error `≤ ε`; strong converse `ε < 1`, average error `> ε`, via an output weight and a tilt | as described | none |
| Prior formalization 1.3, 3.2, 3.3 (FujiHaruka) | three theorems and their variable blocks read | maximizer on `stdSimplex` of `toReal` of mutual information, both alphabets nonempty; `0 < R < capacity`, `⌈exp(nR)⌉ ≤ M`, errors `< ε`; strong converse with `0 < M n`, full-support output law, rate `≥ capacity + δ` eventually, average error `→ 1`, output alphabet nonempty | as described | none |
| Prior formalization 1.4 (formal-papers-2021, -2026) | both `infoCapacity_dmcExtend` read | `infoCapacity (dmcExtend n W) = n * infoCapacity W`, `[Nonempty X]`, every `n` | as described | none |
| 2.4 `*Needs:*`, uniform label (untouched) | §5.1a on `main`; the five lemmas of the new contract bullet | no statement `H(U) = log M`; fair bit only, as a Check | attribution wrong | C04 |
| Kernel bullet of 1.1 (untouched) | Tau Ceti at the pin | `toMatrix` in `ℝ≥0`, `toMatrix_mem_rowStochastic`, `rowStochastic.toKernel` on one type | square case exists | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary, 1.1 (changed sentences) | ProbabilisticAndMetricNumberTheory §5.1a | yes, on `main` | yes | finite-label entropy, conditional entropy, `0 ≤ H ≤ log |A|`; realised by `TauCeti.labelEntropy` and its lemmas at the pin |
| Summary, 1.1 (changed sentences) | ProbabilisticAndMetricNumberTheory §5.2 | yes, on `main` | yes | the paragraph defining `finiteMutualInformation` as `H(X) + H(Y) − H((X, Y))`, with nonnegativity and `I = H(X) − H(X | Y)` |
| Scope and ownership (changed bullet) | MathematicalStatisticsNonparametric §2.4 | yes, on `main` | yes | `mutualInfoUniform`, `fano_average`; named for comparison only, nothing consumed |
| Scope and ownership (changed bullet) | EntropyAndSourceCoding 1.3 | yes, on `main` | yes | Fano's inequality for a label and any estimate `g : B → A` |
| Exact supplier contracts (changed bullet) | ProbabilisticAndMetricNumberTheory §5.1a | yes, on `main` | yes | its targets `labelEntropy_nonneg_le_log_card` and `labelEntropy_pair_of_indepFun` |

- Earlier findings: the previous review had none. Its C01 and C02 are not repaired and lie in untouched text (C04, C05 here).
- Library declarations opened at the pin (Tau Ceti f98bd9c): `TauCeti.labelEntropy`, `TauCeti.condLabelEntropy`, `TauCeti.labelEntropy_pair_eq_add` (`IsFiniteMeasure`, `Measurable X`), `TauCeti.labelEntropy_nonneg_le_log_card` (`IsProbabilityMeasure`, `Measurable X`), `TauCeti.labelEntropy_pair_of_indepFun` (probability measure, both measurable, `MeasurableSingletonClass B`) in `TauCeti/InformationTheory/LabelEntropy.lean`; `TauCeti.mutualInfoUniform` (`ℝ≥0∞`) and `TauCeti.fano_average` in `TauCeti/Statistics/Minimax/Fano.lean`; `ProbabilityTheory.Kernel.toMatrix`, `ProbabilityTheory.Kernel.ofPMF`. No definition of a finite mutual information, of a channel's mutual information or of a capacity at the pin (`TauCeti.labelEntropy_add_sub_pair_eq_sum_klFun` expresses the gap `H(X) + H(Y) − H((X, Y))` but defines nothing).
- Outside declarations read at the description's commits: 24 of 24 named in the README, in 15 files of 5 repositories, plus the definitions they rest on (`DiscreteChannel`, `channelMutualInfo`, `infoCapacity`, `dmcExtend`, `ChannelBlockCode`, `avgBlockError`, `maxBlockError`, `IsAchievableMaxRate`, `channelInfoDensity`, `channelInfoVariance`, `channelThresholdSet`, atlas-lean's `finiteMutualInformation`, `stochErrorProb`, `detErrorProb`). No `sorry`, `admit` or `axiom` in those 15 files.
- Source locators checked against the text: 0; the change adds or alters no locator into Polyanskiy–Wu or MacKay.
- Cross-roadmap citations resolved: 5 (table above), all on `main`.
- Dependency check output: `depcheck: 39 roadmaps, 137 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: `sorry` the only warning, 11 declarations. `#check` on a probe copy for `finiteMutualInformation`, `channelMutualInformation_eq_sum`, `one_sub_avgErrorProb_mul_log_le`, `exists_errorProb_productChannel_le`: binders as in the README, none lost. The automatic checks all passed. Padding: the 11 theorems are those of `main`, word for word; the previous review's one-tactic probe (0 of 11 close) carries over, since the one changed definition is definitionally the same.
- Pull request text against the head: no target added, removed or renumbered (0 headings changed, layers 1–3 kept); one Lean declaration removed (`labelEntropy`), stated; 11 `sorry` warnings; README lines at most 100 characters; pins as stated. One omission: C03.
- Downstream use: not repeated (a review of the change); the statements the roadmap exists for, 3.2 and 3.3, are untouched and still elaborate.

Overlap check: read EntropyAndSourceCoding (on `main`; puts channel coding and capacity outside its scope), ChannelPolarization (open; consumes ChannelCoding 1.1, 1.4, 1.5, 2.1 and copies its definitions, see C03), GaussianChannelsAndWaterFilling (open; owns a divergence-based `mutualInfo` for Gaussian channels, cites `mutualInfoUniform`), InformationTheoreticCryptography and AxiomaticCharacterizationsOfEntropy (on `main`; no channel capacity or code); nothing shared. No other roadmap, open or on `main`, mentions Feinstein's lemma, channel capacity or the noisy-channel coding theorem.

Source independence: changed passages only; 9 passages compared with 5 sources (the docstrings of the outside declarations in formal-papers, formal-papers-2021, formal-papers-2026, atlas-lean and FujiHaruka/information-theory), none shared beyond what a statement forces (longest run 8 words, "every input law has mutual information at most", before a formula); largest share of the README's locators PolyanskiyWu, 19 of 22, in untouched text, not read; the arrangement was not compared, since the diff adds, removes or reorders no layer.

Research link: The headline targets are Shannon's 1948 coding theorem, Feinstein's maximal-coding lemma and Fano's inequality as treated in Polyanskiy–Wu (2024); the README's scope names what builds on them (error exponents, the strong converse, channel dispersion), and its new paragraph names formalizations of them elsewhere. Rests on the README.

## Not verifiable

- The three "not found" statements (the label-entropy form of 1.1, a per-message Feinstein lemma, a per-message bound of the form of 3.1): a negative about five whole libraries. Checked only in the 15 files the README names and the `Defs.lean` of the 2026 paper, where nothing contradicts them.
- The description's statement that the direct imports of each named file contain no `sorry`, `admit` or `axiom`: the named files were checked, their imports were not.
- The locator kept in the changed sentence of 1.1 (Polyanskiy–Wu, Definition 18.1 and Proposition 18.2, p. 351) and the other 18 locators into that book: untouched by the change; no copy could be read through the project's sources service, as in the previous review.

## Source issues

- none

## For the human reviewers

- **Licence.** The licence file of facebookresearch/atlas-lean opens with a line excluding use to develop ML models, before the Apache text. The README (lines 585–645) describes six of its theorems in words; no code is copied. The other four repositories are Apache-2.0.
- **Licence.** Some names in `Suggested.lean`, unchanged by this pull request, are close to formal-papers' (`one_sub_avgErrorProb_mul_log_le` and `one_sub_avgBlockError_mul_logb_le`; `isGreatest_channelCapacity` and `isGreatest_range_channelMutualInfo`; `productChannel`). Carriers, binders, units and hypotheses differ; which came first was not determined.
- **Scope.** The README now carries a paragraph of about 110 lines crediting formalizations in outside libraries (README lines 544–652). Whether a roadmap should carry such a credit, and in that detail, is for the project to decide.
- **Not tested.** Polyanskiy–Wu carries 19 of the README's 22 locators and was not read; wording and arrangement of the untouched text were not compared with it. The change adds no passage that cites it.
