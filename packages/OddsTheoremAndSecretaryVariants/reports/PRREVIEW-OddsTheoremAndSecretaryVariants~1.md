# Review of OddsTheoremAndSecretaryVariants (pull request #3376 at fa7633a)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route step was found false. All nine theorems were recomputed (exact rational enumeration for Layer 1, backward induction over all rank histories for 2.2 and 2.3, the single-level argument of 3.1 step by step and by quadrature), and the locators into Allaart–Islas, Dendievel, Vanderbei and Bayón et al. were read at the text. There are four small corrections and two format notes, none blocking. Left for a human: Ferguson's text could not be opened, the route of 3.1 is the roadmap's own and not in any cited source, and the scope question below.

## C01 — The Lean statement of 1.2 omits the optimal rule that the README attributes to it

The README (1.2, lines 99–104) says `odds_isGreatest` proves both that `oneSuccessProb p (oddsThreshold p n) n` is the greatest expected reward and that "the rule that stops on the first success from trial `oddsThreshold p n` on attains it". The declaration in `Suggested.lean` (lines 63–70) has only the `IsGreatest` conclusion, so the half of the odds theorem that names the optimal rule is not in the acceptance test, whereas `postdoc_isGreatest` does carry its rule as a second conjunct. Nothing is false: the rule's value follows from 1.1 once route step (a) gives independence. The smallest change is a second conjunct in `odds_isGreatest`, in the shape used in 2.2: the integral of `stoppedValue (lastSuccessReward n I)` at `hittingBtwn I {1} (oddsThreshold p n) (n - 1)` equals `oneSuccessProb p (oddsThreshold p n) n`. Alternatively the README sentence would say that attainment is the route's step (c) and not part of the declared statement.

## C02 — The routes of 1.2, 2.2 and 2.3 use the defining recursion of the Snell envelope, which the supplier contract does not list

Steps 1.2 (e), 2.2 (c) and 2.3 (c) compute the envelope by `U i = max (Z i) (μ[U (i + 1) | 𝓕 i])` with `U (n − 1) = Z (n − 1)`. That recursion is the definition `snellEnvelope` of OptimalStopping 1.1 (its README, lines 74–77 at the open head), but the `*Needs:*` lines and the section "From TauCetiRoadmap.OptimalStopping" name only 1.4 and 2.1. An implementer reading the contract would not know that the definition's unfolding is consumed. Add OptimalStopping 1.1 (`snellEnvelope`, its recursion and its value `Z N` at the horizon) to the three `*Needs:*` lines and to the contract.

## C03 — In 3.1 the hypothesis that `X 0` has no atoms is not used by the route

`exists_stoppingTime_pow_le_bestChoice` assumes `μ {X i = x} = 0` for every `i ≤ n`. The route uses continuity only of `F 1, …, F n` (steps (a), (b)); `X 0` enters through `μ {X 0 > z*} + μ {X 0 ≤ z*} = 1` and through the integral of `∏_{i≥1} F i` against its law in (e), neither of which needs an atomless law. So the route proves the statement with `hcont` restricted to `1 ≤ i ≤ n`. The hypothesis matches the source's standing assumption, so keeping it is defensible; the statement would be stronger with `∀ i, 1 ≤ i → i ≤ n → …`, or a sentence in 3.1 could say that the case `i = 0` is kept only to match Allaart and Islas.

## C04 — The description places four Mathlib lemmas in "the routes of Layers 1 and 3"; two of them are used in Layer 2 and not in Layer 3

The description says "Mathlib's `hittingBtwn`, `Adapted.isStoppingTime_hittingBtwn`, `condExp_indep_eq` and `iIndepFun.indep_comap_natural_of_lt`, used in the routes of Layers 1 and 3". At the head, `condExp_indep_eq` is needed in 1.2, 2.2 and 2.3 and not in Layer 3, `iIndepFun.indep_comap_natural_of_lt` only in 1.2, and the two hitting-time declarations in all three layers. The right text is "used in the routes of Layers 1, 2 and 3".

## N01 — The second conjunct of 1.4 does not depend on `n`

In `oddsValue_uniform_and_isGLB` the `IsGLB` statement quantifies over its own `m` and `q` and uses neither `n` nor `hn`. Two declarations (the uniform value; the greatest lower bound) would each carry exactly its hypotheses.

## N02 — The Check of 2.3 says the formula "is `0`" at `n = 1`, where 2.2 says it "reads `0/0`"

The expression `2⌊n/2⌋(n − ⌊n/2⌋)/(n(n − 1))` at `n = 1` is `0/0`; it is `0` only by Lean's convention for division. Would read "the formula reads `0/0` (`0` in Lean)", as in 2.2.

## Questions for the author

- 2.1 cites Ferguson "§2.1, p. 2.2, and §2.2, p. 2.4". Which statement of §2.2 is meant, and is §2.2 there about relative ranks? I could not open the text (see Not verifiable), so I could not check either locator.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `integral_lastSuccessReward_hittingBtwn` | all `p` in `{0,1/4,1/3,1/2,2/3,1}^n`, `n ≤ 4`, every `k < n` (5910 cases); `k = n = 3` | enumeration over `2^n` outcomes equals `oneSuccessProb p k n` in all; `oneSuccessProb p 3 3 = 0` vs `1/2` | true; `k < n` needed | none |
| 1.1 Check on measurability | `Ω = Bool`, trivial σ-algebra, `n = 1` | outer measure of `{true}` is `1`; `I 0` not a.e. constant so integral `0`; right side `1` | Check true | none |
| 1.2 `odds_isGreatest` | same grid, `n ≤ 5` (9330 vectors), incl. `p j = 1`; `n = 1`; die `n = 10` | history backward induction equals `oneSuccessProb p (oddsThreshold p n) n` in all; threshold never before last `p = 1`; die: threshold `5`, `3125/7776` | true | C01 |
| 1.2 extended filtration, route (a) | `𝓕 i ⟂ I (i+1)` only | peeling largest `j`: `E ∩ ⋂_{j'<j} B_j' ∈ 𝓕 (j−1)`, independent of `I j`; joint independence follows | route sound | none |
| 1.3 `pow_le_oddsValue` | grid `n ≤ 5`; 200000 random `p` with `n ≤ 7`, incl. `0`, `1`, near `1/(n+1)`; `p = (1, 1/2)`; `p = (1/3)` | grid minima `1/2, 4/9, 27/64, 27/64, 27/64`; random worst ratio value/bound `1`; `1/2 ≥ 4/9`; `1/3 < 1/2` with hypothesis failing | true; hypothesis needed | none |
| 1.3 route maximisation | `(2 − x)(1 + x/(t−1))^{t−1}` on `[0,1]` | stationary point `x = (t−1)/t`, value `((t+1)/t)^t` | agrees with route and source | none |
| 1.4 `oddsValue_uniform_and_isGLB` | `n = 0, …, 8` | threshold `0`; values `1/2, 4/9, 27/64, 256/625, …` equal `(n/(n+1))^n`; `n = 0`: `0` vs `1` | true; `n ≥ 1` needed | N01 |
| Layer 1 example (secretary) | `p i = 1/(i+1)`, `n = 1, …, 10` | `1, 1/2, 1/2, 11/24, 13/30, 77/180, 29/70, 459/1120, 341/840, 3349/8400`; `n = 2` threshold `1` | equals OptimalStopping 2.3 list | none |
| 2.1 `isRelativeRanks_countAbove` | all orderings `n ≤ 8`; `X 0 = X 1 = 0`; laws on `(0,1)`, `(2,3)` | rank map injective onto `∏ {0..i}`; atoms: `μ{R 1 = 0} = 1`; non-identical: `R 1 = 0` always | true; both hypotheses needed | none |
| 2.2 `postdoc_isGreatest` | `n = 2, …, 8`, backward induction over all rank prefixes; the rule | `1/2, 1/3, 1/3, 3/10, 3/10, 2/7, 2/7` for optimum, rule and formula; `n = 1`: `0/0` | true | C02 |
| 2.2 route recursion | `f i`, `g i`, `W` | `f i = (i+1)(n−1−i)/D`, `g i = i(i+1)/D`; `(i W i + g i)/(i+1) = i(n−i)/D` | algebra confirmed | none |
| 2.3 `bestOrWorst_isGreatest` | `n = 2, …, 8`, same induction; the rule | `1, 2/3, 2/3, 3/5, 3/5, 4/7, 4/7` for optimum, rule and formula; source value `⌊(n+1)/2⌋/(2⌊(n+1)/2⌋−1)` equal | true | N02 |
| 3.1 `exists_stoppingTime_pow_le_bestChoice` | steps (a)–(e) by hand; 300 random mixtures of uniforms, `n ≤ 6`; `n = 0, 1` | `μ W₀ ≥ c μ{X 0 > z*}`, `μ W₁ = μ{X 0 ≤ z*} ∏ F i z* ≥ c μ{X 0 ≤ z*}`; smallest margin `−1e−16` | true; route sound | C03 |
| 3.2 `bestChoice_le_pow_of_extremal` | `p' = (1, 1/(n+1), …)`, `n = 0, …, 7`; laws against source shifted by one index | threshold `0` for `n = 0`, else `1`; value `(n/(n+1))^n`; masses sum to `1` | true | none |
| `oddsThreshold` | empty set; `p j = 1`; `n = 0` | `sSup ∅ = 0`; `A k = 0 ≤ B k` for `k ≤ j`; `n = 0` excluded by `hn` or `hodds` | junk values harmless | none |
| `IsRelativeRanks` (copied) | against OptimalStopping `Suggested.lean` line 94 at its open head | body identical | cited, different namespace | none |

- Source locators checked against the text: 17 (AI15 Theorems 1.1, 2.1, 2.2, Lemmas 2.3, 3.2–3.6, proof of Theorem 1.1; Den12 Theorem 1; Van11 equations (1)–(3), Theorems 1, 2 and the strategy; BAG+17 §4 Theorems 1, 2 and the remark, §5 Theorem 7 and the formula).
- Library declarations at the pin: the cited Mathlib names located by search (28 looked up, all present); opened `hittingBtwn` (`Mathlib/Probability/Process/HittingTime.lean:57`), `Adapted.isStoppingTime_hittingBtwn` (:400), `stoppedValue` (`Process/Stopping.lean:803`), `iIndepFun.indep_comap_natural_of_lt` (`Probability/BorelCantelli.lean:44`), `condExp_indep_eq` (`Probability/ConditionalExpectation.lean:41`); the orientation of `hfut` matches both.
- Cross-roadmap citations resolved: OptimalStopping 1.4 (`isGreatest_integral_stoppedValue`), 2.1 (`IsRelativeRanks`), 2.3 (values for `n ≤ 10`, `secretaryThreshold 2 = 1`) and its out-of-scope list, at the head of its open pull request.
- Duplication: no hit for the odds theorem, the postdoc or best-or-worst problems, or full information in the pinned Mathlib, Tau Ceti, the roadmaps on main or the open roadmap pull requests; OptimalStopping 2.1 treats ranks of a uniformly random permutation, this roadmap ranks of independent identically distributed qualities.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only roadmap supplier is OptimalStopping, an open pull request that adds a new roadmap.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (nine). One-tactic probe (`rfl`, `simp` with the definitions unfolded, `infer_instance`, `norm_num`): none of the nine closes. `#check @name` types compared with the README: no binder lost.
- Automatic checks: all passed at this head; no change outside the roadmap folder.
- Headline theorems (1.2, 1.3, 1.4, 2.1, 2.2, 2.3, 3.1, 3.2) are all stated; none is unstatable.

Overlap check: read OptimalStopping, SequentialAnalysis, DiscreteTimeFinance (open) and MarkovDecisionProcesses (main); nothing shared: the Snell envelope, the classical secretary problem and `IsRelativeRanks` are OptimalStopping's and are cited, the predicate copied under this roadmap's namespace.

Source independence: 9 passages compared with 4 sources, none shared beyond formulas; largest share AI15, 10 of 21 locators; contents compared with AI15 (§2 odds theorem, §3 main proof): independent, Layer 2 has no counterpart and 3.2's use of 1.2 forces Layer 1 before Layer 3. Ferguson's text not read.

Research link: Layer 1 is the odds theorem of Bruss (2000) with the bound of Bruss (2003) sharpened by Allaart and Islas (2016, Theorem 2.2); Layer 3 is their Theorem 1.1; Layer 2 states the results of Vanderbei (2011 preprint) and Bayón et al. (2017). Rests on AI15, Den12, Van11, BAG+17 as read.

## Not verifiable

- Ferguson, *Optimal Stopping and Applications*, §2.1 p. 2.2 and §2.2 pp. 2.4–2.5 (cited in 2.1): the sources service refused the author's UCLA page because its address does not spell the author's name; not read.
- Bruss (2000), Bruss (2003) and Rose (1982): cited only through AI15, Den12, Van11 and BAG+17, which attribute them as the README says; the originals were not opened.
- The prior-formalization paragraph (cslib-frontier, atlas-lean, lean-pool; file and declaration names, commits, licences): outside repositories, not opened.
- The counts in the Checks of 1.2 (400 families with labels), 3.1 (300 families) and the grid at `n = 6`: reproduced on smaller or different samples (grid to `n ≤ 5`, 300 families of my own), not on the author's.

## Source issues

- **Misprint** in Den12 at §1, application 1 (classical secretary problem), p. 2: the source says the odds of a record at time `k` are `1/(1 − k)`; it should be `1/(k − 1)`; affects nothing.
- **Misprint** in Den12 at Theorem 1, p. 2: the source says the sum over `j` from `k` to `n` has summand `r_k`; it should be `r_j`; affects nothing.
- **Misprint** in Van11 at the proof of Theorem 1, second claim, p. 5: the source says the claim is equivalent to `k0(n − n0) ≥ k(k − 1)`; it should be `k0(n − k0) ≥ k(k − 1)`; affects nothing.

## For the human reviewers

- **Scope.** The sources as cited are three arXiv preprints (AI15, Den12, BAG+17), one preprint on its author's page (Van11) and an online text (Ferguson); Bruss's two Annals of Probability papers are cited through them. Subject: secretary-problem variants.
- **Scope.** The route of 3.1 is the roadmap's own; AI15 lines 89–92 say its authors found no more direct proof than their reduction. I checked steps (a)–(e) by hand and numerically and found no gap.
- **Licence.** README lines 495–520 describe three outside Lean libraries and say nothing is taken from them; I did not open those repositories.
- **Not tested.** Ferguson's text (2 of 21 locators) could not be read; AI15, the source with the largest share, was read in full.
