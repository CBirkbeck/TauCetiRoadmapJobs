# Review of RandomWalksConditionedToStayPositive (pull request #6628 at 67c6f8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 145 changed lines since `5ef5b07`. Accepted: no finding. The two new sections (§4.5, the visit bounds and the integral test for occupation sums; §4.6, escape above logarithmic curves), their four Lean statements, the new Summary paragraph and the added contract and reference lines were recomputed step by step from §§1.3, 2.2, 3.1, 4.1 and 4.2, and the three new locators into Boutaud–Maillard and Chen were read at the text. There are no small corrections and two format notes, neither blocking; nothing new is left for a human to decide beyond the link for [S] already on `main`.

## N01 — The Tau Ceti declaration cited for measurable dependence on the start has a closer neighbour

In "From Tau Ceti" the README cites `Kernel.markovChainKernel_apply` "for the measurable dependence of the chain law on its start". That declaration (`ProbabilityTheory.Kernel.markovChainKernel_apply`, in `TauCeti/Probability/Process/MarkovChain.lean`) identifies the path kernel at `x` with the chain law from `x`; the measurability statement itself is the next declaration of the same file, `ProbabilityTheory.Kernel.measurable_markovChainLaw_dirac`. Naming it beside the first would save a reader the search.

## N02 — Claim b) of [BM] is stated on p. 16 and proved on p. 17

§4.6 cites "[BM], p. 17, claim b". The claim is announced on printed p. 16 (after (5.16)) and its proof is on p. 17; "pp. 16–17" would cover both.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.5 upper visit bound | general `x, r ≥ 0`; fair signs `x = r = 0`, both tests | §2.2 weight `R(r)/R(x) ≤ C(1+r)/(1+x)` times §4.2 `C(1+r)(1+min(r,x))`; fair signs: closed `G₀{0} = 2`, strict 1 | holds; strict `Kₙ ≤` closed `Kₙ` | none |
| 4.5 lower visit bound | fixed `x`, `n ≥ n₀(x)` | mass `≥ c₁(1+x)/√n`; below `δ√n`: `C(1+x)δ²/√n`; above `A√n`: `C(1+x)/(A√n−x)`; weight `≥ c₂δ√n/(1+x)`; product `c₁c₂δ/2` | holds; `c` free of `x`, threshold not | none |
| 4.5 (1) finite expectation, limit 0 | layer cake over `{f > t}`, `f = 1_{0}`, `f = (1+y)⁻³` | `∫ℓ(t)² dt = 2I`; dominating `2C(f(0)+2I)`; integrand `→ 0` as `x → ∞`; `1_{0}`: `I = 0`, `G_x{0} ≤ C/(1+x)` | holds; `ℓ(t) < ∞` when `I < ∞` | none |
| 4.5 (2) divergence iff `I = ∞` | truncation at `b`; second moment; zero–one step | `sup_z E S_b ≤ 2C(f(0)+2I_b)`; `E S_b ≥ (c/4)(2I_b − 4r₀²f(0))`; ratio `→ c'/(8C)`; `Eₖ∩{S=∞} ↓ ∅` gives `0 ≥ p P(S ≤ M)` | holds for every `x ≥ 0`, both tests | none |
| 4.5 Checks | fair signs; exponents −2, −3 | closed: `U{0}·U⁺{0} = 1·2 = 2`; strict: 1; `∫y(1+y)⁻² = ∞`; `∫y(1+y)⁻³ = 1 − ½ = ½` | all true | none |
| 4.6 escape above `a log n` | `r = a log n`, integer `a`; `a > 2` | `C(1+r)/(1+x) · C(1+x)(1+r)²/n^{3/2}`; `(1+a log n)³ n^{−3/2} ≤ n^{−5/4}` eventually; `√n (n/2)^{−a/4} → 0` iff `a > 2` | holds | N02 |
| Summary paragraph | against §4.5 (1)–(2) | "finite a.s. exactly when `I` finite", "expected sum tends to zero": both as stated in §4.5 | agrees | none |
| Lean `doob_visits` | quantifier order; `x = r = 0` | `∃ c C, ∀ x ≥ 0`: upper for all `r ≥ 0`, lower `∀ᶠ r`; matches "constants independent of the start, `r` large given `x`" | agrees with README | none |
| Lean `doob_occupation`, `doob_occupation_test` | hypotheses read from the elaborated types | `Measurable f`, `0 ≤ f` and `AntitoneOn f` on `Ici 0`, `∫⁻_{Ici 0} ofReal(y f y)`; `Tendsto potential atTop (𝓝 0)`; iff inside `∀ᵐ` | agrees with README | none |
| Lean `doob_eventually_above_log` | `c` real, `n = 0` | `∀ᵐ w, ∀ c > 0, ∀ᶠ n, c log n < w n`; one null set for all `c` as in README | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5, 4.6 | no other roadmap | n/a | n/a | the `*Needs:*` lines cite §§1.3, 2.2, 3.1, 4.1, 4.2 of this roadmap, Tau Ceti and Mathlib only |

Overlap check: read MarkovChainsAndRenewal, RenewalTheoryInInfiniteMean, StableLocalLimitTheorems; nothing shared. No roadmap on main or at an open head states an occupation test or a potential bound for a walk conditioned to stay positive; the only other text naming them is CriticalBranchingRandomWalks of this pull request, which cites §§4.5–4.6 as a consumer.

- Earlier review: the previous report for this folder (of another pull request's head) accepted with no finding; nothing to repair.
- Source locators checked against the text: 3 (BM Lemma 5.2, printed p. 13, BM line 993: bounded nonincreasing `f`, closed survival, limit zero and finiteness; Ch Proposition 2.6, printed p. 7, Ch line 320: strict survival from zero; BM Claim b), pp. 16–17, BM lines 1242 and 1338–1361).
- Library declarations opened at the pins: 8 (Tau Ceti `markovChainLaw`, `ProbabilityTheory.Kernel.markovChainKernel_apply`, `ProbabilityTheory.Kernel.measurable_markovChainLaw_dirac` in `TauCeti/Probability/Process/MarkovChain.lean`; Mathlib `measure_limsup_atTop_eq_zero`, `tendsto_measure_iInter_atTop`, `Real.summable_nat_rpow_inv`, `isLittleO_log_rpow_atTop`, `ENNReal.lintegral_mul_le_Lp_mul_Lq`). Neither library states a Markov property at a fixed time for `markovChainLaw`, as the route of §4.5 assumes.
- Cross-roadmap citations resolved: none in the changed sections; the consumer CriticalBranchingRandomWalks cites §4.5 and §4.6 with the content they have.
- Record: no layer, section or declaration of the README at the merge base is removed or retitled; §§4.5–4.6 take new ids at the end of Layer 4.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the two folders of the pull request.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; `#check` of the four new declarations shows no lost binder. One-tactic probe: `simp` closes none of the four.
- Pull request text: its sentences on this folder (§§4.5–4.6 added, every nonnegative start, either convention, four admitted targets) agree with the head.

Source independence: changed passages only; 5 passages compared with 2 sources (BM, Ch), none shared (the README proves the test by a second-moment and zero–one argument of its own, where Ch argues as for the Bessel process, and replaces the invariance principle in BM's Claim b) by Borel–Cantelli); no layer added, removed or reordered, so the arrangement was not compared.

Research link: §§4.5–4.6 are the conditioned-walk inputs of Chen (2015) on the derivative martingale of a branching random walk and of Boutaud–Maillard (2019) on the Seneta–Heyde norming, after Aïdékon (2013) and Aïdékon–Shi (2014); rests on the README's summary and on the two texts read.

## Not verifiable

- none in the changed text. Untouched text: the locators into [S] remain unread, as recorded in the earlier review.

## Source issues

- none

## For the human reviewers

- Licence: unchanged from `main`, the README's link for [S] (Shi's lecture notes) points to a copy on a course page of a person other than their author; the change adds no such link.
