# Review of QueueingTheory (pull request #3913 at e919d70)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason only: `Suggested.lean` contains a `set_option`, which no roadmap file may carry; deleting the line leaves the file elaborating as before. The three findings of the previous review are repaired, and no mathematical error was found: every statement of Layers 0–6 and all six worked examples were recomputed, and the main theorem is proved in the file. There are five small corrections and four format notes, none blocking; the human reviewers have four questions (the unpublished Lean project the proofs come from, a reference linked on a third party's page, and the main source, which could not be read).

## R01 (P2) — `Suggested.lean` sets an option, which the acceptance file may not do

Line 43 of `TauCetiRoadmap/QueueingTheory/Suggested.lean` reads `set_option autoImplicit false`. A roadmap's Lean file must elaborate under the project's defaults with no option override of any kind, so that every roadmap is tested against the same settings; a file-level option is refused whatever it sets.

The line does nothing here: on a scratch copy with only that line removed, the file elaborates with the same `sorry` warnings and no error. The smallest change is to delete line 43.

## C01 — The README and the module docstring describe the supplier as an unmerged pull request and the local recursion as a temporary stand-in

LindleyRecursionAndQueueRuinDuality is on main, with §1.1, §2.3, the Layer 4 Examples and a scope paragraph that names this roadmap as the owner of the joint comparison, the service-sum bound, the FIFO queue and Little's law. The paragraph "Required supplier" (README line 248) and the docstring (lines 17–31) still say the dependency is unresolved: "it does not resolve the external dependency. Replace that mirror with the supplier import when available", "The supplier has no importable implementation at this pin".

A roadmap's Lean file never imports another roadmap's file, so the local copy of the recursion is permanent, not a placeholder; a reader is told to wait for something that will not happen. Say instead that the supplier is LindleyRecursionAndQueueRuinDuality §1.1, that the local definition repeats that roadmap's `lindley` equation for equation (it does: `0 ↦ w`, `n + 1 ↦ max (lindley w ξ n + ξ n) 0` on both sides) so that the statements elaborate, and drop "when available" and "unresolved".

## C02 — The probability-measure instance for the waiting-time law is admitted, though the pinned Mathlib provides it with no hypothesis

`waitingTimeLaw_isProbabilityMeasure` (lines 345–347) is an `instance` whose body is `sorry`. On a scratch copy it closes by `unfold waitingTimeLaw; infer_instance`: at the pin Mathlib has an unconditional instance `IsProbabilityMeasure (map f μ)` for a probability measure `μ` (`Mathlib/MeasureTheory/Measure/Typeclasses/Probability.lean`). So the declaration asks for nothing, an admitted instance sits in the instance cache for no reason, and the sentence of §2.3 "supplied by Mathlib once measurability is known" (README line 68) is not what the pin says: no measurability is needed.

Delete the instance (inference finds Mathlib's), or keep it with the one-line proof, and drop "once measurability is known".

## C03 — Eight admitted statements close in one step from the definitions or from a neighbouring statement

On a scratch copy: `waitingTime_zero` is `rfl`; `waitingTime_succ` and `arrivalTime_succ` close by `simp` with the definitions (the second with Tau Ceti's `arrival_succ`); `waitingTime_nonneg` by `cases n <;> simp` with the definitions (it is the supplier's nonnegativity); `serviceStart_succ` from those two by `max_add_add_left` (already marked a sanity check); `waitingTime_le_sum_service` is `(lindley_le_sum_service _ _ _ hs n).2`; `little_law_finite_ae` is `little_law_finite_all_ae` at one `T`; `meanWaiting_not_tendsto_of_overload` is `load_le_one_of_mean_limits` with `not_le`. `sojournTime_zero_hasLaw_mm1` is marked as a check already.

As targets these ask an implementer for nothing. Mark them as sanity checks in their docstrings as was done for `serviceStart_succ`, or leave them to the README, where §2.2 and §5.2 already state them in prose.

## C04 — The description does not name RuinTheory as a supplier and still presents the Lindley roadmap as a pull request

"while PR #3277 supplies the shared Lindley recursion and the waiting-tail result used by the M/M/1 sojourn application": the README's supplier contracts list a third supplier, RuinTheory §4.2 (the exponential ruin formula behind the waiting tail), and LindleyRecursionAndQueueRuinDuality is now on main. Text that would be right: "LindleyRecursionAndQueueRuinDuality (on main) supplies the recursion (§1.1) and, with RuinTheory §4.2, the M/M/1 waiting-tail limit used in §6.3."

## C05 — The reference to Little's 2011 article has the wrong title and links to a copy on another person's course page

The References entry (README line 300) calls the article "Little's Law: A Revisit" and cites p. 541. The article of John D. C. Little that contains p. 541 is "Little's Law as Viewed on Its 50th Anniversary", Operations Research 59 (2011), no. 3, 536–549, doi 10.1287/opre.1110.0940 (publisher's record). The link goes to a copy on a third party's teaching page, which is not a place the project can point readers to. Give the title and journal data above and link the DOI.

## N01 — TeX delimiters in Layers 5 and 6

Lines 124–208 write mathematics with `$…$` and `$$…$$` (`$[a_n,b_n)$`, the displays of §5.2, §5.3, §6.2, §6.3, `\Pr`, `\tfrac`), and line 102 has `V_{A(T)}`. Layers 0–4 already use Unicode and code spans; the same form is wanted here.

## N02 — Pull-request numbers, links and process words

The supplier is cited nine times as "#3277" or through a pull-request link (lines 28, 178, 225, 227, 231, 242, 248, 275, 288), and the Lean namespace is `Dependency3277`; cite "LindleyRecursionAndQueueRuinDuality §1.1" and so on, and give the namespace a mathematical name. "The retained proofs", "the local prototype project is not imported", "unresolved waiting-tail bridge" and "Distinct contribution relative to …" narrate the contribution's history, not the mathematics.

## N03 — The Lean file carries a proof development

About twenty-five declarations are proved in full, among them helper lemmas with no docstring (`tendsto_shift_div`, a statement about an arbitrary `f : ℝ → ℝ`; `prefix_bounds`; `count_mono`; `totalSojourn_div`; `area_eq_sum`; `population_eq_sum`). The file is the roadmap's acceptance test: the statements suffice, and the proofs with their helpers belong to the library contribution. About twenty declarations have no docstring.

## N04 — Needs lines and locators

Each layer has one `*Needs:*` line for all its sections (Layer 2's covers §§2.1–2.3, Layer 4's §§4.1–4.3), §0.2 names its supplier only as "its supplier", and §§1.1–1.2, 2.1, 2.3, 3.1–3.2, 5.1, 5.3, 6.1–6.2 carry no locator. Where a statement is proved here from the definitions with no source, saying so in the section would tell a reader not to look for one.

## Previous findings

- R01 (the limit theorem assumed `R(T)/T → 0`) — repaired: §4.2 now reads "assume only λ_T → λ and W_T → W … The residual limit is a conclusion of the theorem"; `CustomerPath.little_law` has two hypotheses and is proved in the file through `residual_div_tendsto_zero`.
- R02 (arrival times and counts rebuilt) — repaired: `QueueInput.arrivalTime` is the real coercion of `TauCeti.Probability.arrival`, `QueueInput.arrivalCount` is `renewalCountNat … + 1`, and `### From Tau Ceti` lists the declarations; all thirteen named there exist at the pin.
- R03 (the recursion owned twice) — repaired: §0.1 reads "Use §1.1 of LindleyRecursionAndQueueRuinDuality … there is one library recursion", the scope section assigns the recursion, nonnegativity and initial-value monotonicity to that roadmap, and that roadmap's own scope paragraph on main states the same split.
- C01 (description of another head) — repaired, except as in C04. C02 (no locators) — repaired for §§0.1, 2.2, 4.1, 4.3, 5.2, 6.3. C03 (three empty targets) — marked as sanity checks; see C02 and C03 above for what remains.
- N01 — partly: Layers 0–4 are in Unicode, Layers 5–6 are not (N01). N02, N03 — sections are numbered and names agree; the process words remain (N02).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 `lindley_mono_input`, prefix dependence | n=1: u=(1),v=(0),s=r=(2),c=e=0; non-nonnegative inputs | left `max(0+2−1,0)=1`, right `max(0+2−0,0)=2`; induction uses only `s−u ≤ r−v`, `c ≤ e` | true | none |
| 0.1 supplier recursion | supplier's file on main | both: `0 ↦ w`, `n+1 ↦ max(lindley w ξ n + ξ n) 0`; here ξ = s − u | same function | C01 |
| 0.2 `0 ≤ wₙ ≤ ∑ sᵢ`; `s ≤ u ⇒ w = 0` | n=0; u=(0,0), s=(2,3); s=(1,1), u=(1,2) | n=0: `0 ≤ 0 ≤ 0`; `w₂ = 5 ≤ 5`; second: `w₁ = w₂ = 0` | true | none |
| 1.1 `count_spec`, all real T | T<0; ties a₀=a₁=0, T=0 | T<0: count 0, no `aₙ ≤ T`; ties: count 2, `n<2 ⇔ aₙ ≤ 0` | true (proved) | none |
| 1.2 `N(T) = A(T) − D(T)` | example 2 at T=1, T=2, T=3 | T=1: 1−0=1; T=2: 1−1=0; T=3: 2−2=0 (zero-length stay) | true | none |
| 2.1 inputs, `arrivalTime` | Tau Ceti `arrival` at the pin | `arrival T n = ∑_{i<n} T i`, `arrival 0 = 0`; no independence assumed | matches conventions | none |
| 2.2 physical order, disjoint services | example 4 (u₀=0, s₀=2, sₙ=0) | a=(0,0), b=(0,2), d=(2,2); `d₀ ≤ b₁`; `[0,2) ∩ [2,2) = ∅` | true | none |
| 2.2 `serviceStart_succ` | scratch proof | closes from the definitions for all inputs, no hypothesis | sanity check | C03 |
| 2.3 integrability; law instance | services integrable, gaps arbitrary | `0 ≤ wₙ ≤ ∑_{i<n} sᵢ` a.e.; instance by `infer_instance` | true; instance empty | C02 |
| 3.1 `arrivalCount` | explosive path; T<0; example 4 at T=0 | explosive: `renewalCountNat = 0` at all times, count 1; T<0: 0; example: 1+1=2 | as conventions say | none |
| 3.2 observables, trace bridge | T=0; T<0 for `cohortSum` | T=0: all quotients `x/0 = 0` both sides; T<0: empty cohort both sides | true | none |
| 4.1 conservation, finite identity | example 2 at T=1; T=0 | `∫=1`, `S−R = 2−1`; `L=1 = 1·2 − 1`; T=0: `0 = 0·0 − 0` | true (proved) | none |
| 4.2 residual limit | δ-bound; λ=0 (example 5) | `aₙ ≤ T/(1+δ)`, `vₙ ≤ δaₙ ⇒ dₙ ≤ T`; bound → `c − c/(1+δ)`; example 5: `R/T ≤ 1/T` | true (proved) | none |
| 4.3 `CustomerPath.little_law` | example 5; example 6 | (0,1,0); (1,½,½) and (½,3⁄2,¾): `L = λW` each time | true (proved, two hypotheses) | none |
| 4.3 `little_law_ae` | explosive path without `NonExplosive` | there count ≡ 1, rate → 0: junk, so the hypothesis is used | true | none |
| 5.1 `N = N_q + B`, `B ∈ {0,1}` | example 4 at t=0 | `N=2`, `N_q=1`, `B=1` | true | none |
| 5.2 three limits, load bound | D/D/1, c ≤ 1 and c > 1 | c ≤ 1: `(λw, λs, L) = (0, c, c)`; c > 1: busy fraction → 1 ≠ λs = c, `wₙ = n(c−1)` | true; `hw` needed | none |
| 5.3 `D(T)/T → λ`, `N(T)/T → 0` | sandwich; example 5 | `A(T/(1+δ)) − K ≤ D(T) ≤ A(T)`; limits `λ/(1+δ)` and λ; example: `N ≤ 1` | true | none |
| 6.1 input law, uniqueness in law | λ ≤ 0 | `expMeasure` is zero there, `IsMM1` unsatisfiable under a probability measure: vacuous, not false | true | none |
| 6.2 transient tail | n=0; W ≥ 0 used | `P(0 > t−s)=0` on `[0,t]`, tail `e^{−μt}`; `S>t ⇒ W+S>t` needs `W ≥ 0`, which holds | true | none |
| 6.3 sojourn limit | general λ<μ; λ=1, μ=2, t=1 | `e^{−μt} + e^{−(μ−λ)t}(1 − e^{−λt}) = e^{−(μ−λ)t}`; values `e^{−1}`, `½e^{−1}`, mean ½ | true | none |
| 6.3 waiting-tail supplier | RuinTheory 4.2 with c=1, δ=μ | condition `λ < μ`; value `(λ/μ)e^{−(μ−λ)u}`; mean of ξ `1/μ − 1/λ < 0` | hypotheses covered | none |
| `set_option` line | file without line 43 | elaborates, `sorry` warnings only | redundant | R01 |
| Eight one-step statements | scratch copy | each closes as listed in C03 | padding | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1, 0.2, 2.2 | LindleyRecursionAndQueueRuinDuality §1.1 | yes, on main | yes: recursion, nonnegativity (n ≥ 1, or w ≥ 0), monotone in w | cited as a pull request (C01, N02) |
| 6.1 | LindleyRecursionAndQueueRuinDuality §3.3 | yes, on main | boundary only: invariant-law uniqueness stays there | not used |
| 6.3 | LindleyRecursionAndQueueRuinDuality §2.3 | yes, on main | yes: `P{u < Wₙ} → ruinProb P ξ u`, i.i.d. increments of negative mean, any measurable W₀ ≥ 0 | used at W₀ = 0 |
| 6.3 | LindleyRecursionAndQueueRuinDuality, Layer 4 Examples | yes, on main | yes: `P(Wₙ > u) → (λ/μ)e^{−(μ−λ)u}`, u ≥ 0, i.i.d. pairs, B₀ independent of A₀ | an Examples paragraph, not a numbered unit |
| 6.3 | RuinTheory §4.2 | yes, on main | yes: `ruinProb_eq_of_exponential_claims_and_waiting_times`, `λ < cδ` | c = 1, δ = μ |
| scope | MarkovChainsAndRenewal; ContinuousTimeMarkovChains | yes, on main | boundaries only | not used |

- Source locators checked against the text: 2 (Adan–Resing (4.13), printed p. 34, in §4.4; (4.9), printed p. 32, in §4.3); the other 13 are in texts that could not be read.
- Library declarations opened at the pin: `TauCeti/Probability/Renewal/Basic.lean` (`arrival`, `arrival_zero`, `arrival_succ`, `monotone_arrival`, `measurable_arrival`, `renewalCount`, `measurable_renewalCount`, `natCast_le_renewalCount_iff`, `tendsto_arrival_atTop_iff`); `TauCeti/Probability/Renewal/Count.lean` (`renewalCountNat`, `renewalCountNat_eq_zero_of_not_tendsto`, `natCast_renewalCountNat`, `le_renewalCountNat_iff`, `renewalCountNat_eq_iff`, `measurable_renewalCountNat`); `TauCeti/Probability/Distributions/Exponential/Basic.lean` (`measure_Ioi_expMeasure`, `integral_id_expMeasure`, `integrable_pow_expMeasure`); Mathlib `iIndepFun_infinitePi`, `iIndepFun_iff_map_fun_eq_infinitePi_map`, `strong_law_ae`, `HasLaw`, `TendstoInDistribution`, the pushforward probability instance.
- Cross-roadmap citations resolved: 7 (table above), all on main. No Lindley recursion or Little theorem exists in the pinned Mathlib or Tau Ceti.
- Elaboration: `lake env lean` on `Suggested.lean` gives 66 `sorry` warnings and nothing else; each elaborated signature was compared with its README statement: no lost binder, no difference of generality.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder is changed.
- Automatic checks: the option line is R01, the admitted instance C02, the TeX delimiters N01, the pull-request number N02; none was set aside.
- Headline theorems (all stated): `CustomerPath.little_law`, `QueueInput.little_law_ae`, `QueueInput.little_law_queue_and_utilization_ae`, `QueueInput.load_le_one_of_mean_limits`, `CustomerPath.departureRate_tendsto`, `QueueInput.sojournTime_tail_tendsto_mm1` with `sojournTime_tendstoInDistribution_mm1`.

Downstream use: `CustomerPath.little_law`, 6 clauses: trace → §1.1 `CustomerPath`; A(T) → §1.1 `count`; λ_T, W_T → §1.2; L_T → §1.2 with Mathlib's set integral; residual limit → §4.2; limit arithmetic → Mathlib. Proved in the file.

Downstream use: `QueueInput.little_law_ae`, 5 clauses: inputs → §2.1 with Tau Ceti `arrival`; waiting times → LindleyRecursionAndQueueRuinDuality §1.1; nonexplosion and count → §3.1 with Tau Ceti `renewalCountNat`; trace bridge → §3.2; trace theorem → §4.3.

Downstream use: `QueueInput.sojournTime_tail_tendsto_mm1`, 5 clauses: exponential inputs → §6.1 with Mathlib `iIndepFun`, `expMeasure`, `HasLaw`; own-service independence → §6.2; transient tail → §6.2; waiting-tail limit → LindleyRecursionAndQueueRuinDuality §2.3 and Layer 4 Examples with RuinTheory §4.2; dominated convergence → Mathlib.

Overlap check: read LindleyRecursionAndQueueRuinDuality, QueueingModels, QueueingNetworksAndReversibility (main), and MarkovChainsAndRenewal (main; the open revision that touches it was not read); the Lindley recursion is shared with LindleyRecursionAndQueueRuinDuality, which owns it and is cited; QueueingModels and QueueingNetworksAndReversibility place path statements, sojourn laws and Little's law outside their scope; nothing else shared.

Source independence: 6 passages compared with 1 source (Adan–Resing §§4.3–4.4 against §6.2, §6.3 with its Check, the M/M/1 convention, the References entry and one docstring), none shared: the source derives the sojourn tail from arrival-state probabilities and Erlang sums, the README from the wait-plus-service convolution. Largest share: Sigman's notes, 7 of 15 locators; its text and contents could not be read, nor Weiss's excerpt or Little's article, so wording and arrangement were not compared with them.

Research link: Layer 4 is the sample-path `L = λW` attributed to Stidham (1974), in the form of Sigman (2009) and Little (2011), by the README's References (texts not read); Layer 6 reaches the M/M/1 sojourn law of Adan–Resing (2015), (4.13), read. LindleyRecursionAndQueueRuinDuality on main supplies the waiting law.

## Not verifiable

- Sigman, *Notes on Little's Law*: the sources service did not accept the address as an author's page; Theorem 1.1, Lemma 1.1, equations (8)–(10) and the discussion after Theorem 1.1 were not checked.
- Weiss, excerpt of *Scheduling and Control of Queueing Networks*: the publisher's excerpt host has no licence class in the sources service; equations (1.1)–(1.2), p. 5, and Example 1.1, p. 6, were not checked.
- Little 2011 (doi 10.1287/opre.1110.0940): paywalled; §3.1.1, p. 541, was not checked. Only the publisher's record (title, pages) was read.
- Stidham 1974 and Lindley 1952: paywalled; cited for attribution only.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says the proofs come from the proposer's unpublished local Lean project and that the proposer authorizes their reuse; `Suggested.lean` contains about twenty-five complete proofs from it. No repository and no licence is stated.
- **Licence.** README line 300 links Little's 2011 article to a copy on another person's course page (C05).
- **Not tested.** Sigman's lecture notes hold 7 of the 15 locators and state the main theorem; they could not be read, so wording and arrangement were not compared with them. They are unpublished course notes; the published attribution is Stidham (1974).
- **Scope.** Classical queueing theory with refereed sources (Stidham 1974, Little 2011, Lindley 1952). The main theorem of Layer 4 is already proved inside `Suggested.lean` in about 300 lines.
