# Review of BinomialToBlackScholes (pull request #2961 at af82928)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one correction of the previous review (the first headline of the summary lacked `T > 0`) is repaired, and every statement, Check and supplier citation of this head was recomputed or opened again and holds: the third-order expansion of the risk-neutral probability (exact series at four rational parameter pairs), the limits of the mean, variance and characteristic function of the log-return, and the convergence of put and call prices against the closed forms. Bingham's two lectures were read this time and all five locators agree with the text. There are no small corrections and two format notes, neither blocking; the status of the main source (unpublished course notes) and the restriction to one refinement are left to the human reviewers.

## N01 — The `*Needs:*` line of 2.1 no longer lists the Mathlib lemma of its second route

The last bullet of the route of 2.1 (line 233) uses `Complex.tendsto_pow_exp_of_isLittleO_sub_add_div`, which the supplier contracts list but the `*Needs:*` line of 2.1 (lines 238–242) does not. Adding it there, marked as used by the second route only, keeps the line complete.

## N02 — Tau Ceti's `callValue` would let 3.2 cover `T = 0`

The Check of 3.2 on `T = 0` (line 345) is right that `callPrice s r σ K 0` is `(s − K)/2`. Tau Ceti's `TauCeti.BlackScholes.callValue` (`TauCeti/Probability/Finance/BlackScholes/Extension.lean`) equals `callPrice` for `s, τ > 0` and `(s − K e^(−rτ))⁺` otherwise, so the same limit stated with `callValue` would hold for `T ≥ 0`, like 2.1 and 3.1. This is an option, not a defect; the statement with `callPrice` and `T > 0` is true as it stands.

## Verified sound

Previous review (at 22c09ae): C01, the first headline of the summary needs `T > 0`. Repaired: line 14 now reads "For `T > 0` the up-probability of the tree with `N` periods is …", and line 9 adds "the horizon `T` is nonnegative" to the standing hypotheses.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: no arbitrage iff `r²T < σ²N` | `r=σ=T=1`, `N=1,2`; `r=−1`, `N=1` | `N=1`: `b=0`, `q=1`; `N=2`: `a=−0.7009`, `b=0.2301`, `q=0.7528`; `r=−1`: `a=0`, `q=0` | holds | none |
| Conventions: two-period tree | `σ=log 2`, `T=N=2`, `r=log(5/4)`; `r=0` | `a=−3/5`, `b=3/5`, `q=1/2`; `2log²(5/4)=0.0996 < 0.9609`; `r=0`: `q=1/3` | holds | none |
| Conventions: `crrMeasure` clipped | `N=2`, `q=3/2` | signed masses `9/4,−3/4,−3/4,1/4`; clipped total `5/2` | holds | none |
| Conventions: degenerate parameters | `N=0`; `T=0`; `σ=0` (Lean, `simp`) | `crrRiskNeutralProb = 0` in all three, proved by `simp` on the definitions; `T<0`: `√(T/N)=0`, undiscounted price `s` | holds | none |
| 1.1 (sampled) log-return, mean, variance | `σ=log 2`, `T=N=2`, `r=0` | exponent `σh(k−(N−k))`; masses `1/9,4/9,4/9`; mean `−2/3 = 2(2q−1)`; variance `16/9 = 2·4q(1−q)` | holds | none |
| 1.1 tree call, put, parity | `r=log(5/4)`, `s=K=1` | call `12/25`, put `3/25`, difference `9/25 = 1−16/25` (exact rationals) | holds | none |
| 1.2 (sampled, headline) expansion | exact series, `(r,σ)=(1/20,1/5)`, `(−3/10,1/2)`, `(0,1)`, `(2,1/3)`; numeric `N=10⁴` | `h⁰..h⁴`: `1/2`, `(2r−σ²)/(4σ)`, `0`, `(12r²−4rσ²+σ⁴)/(48σ)`, `0` (e.g. `59/24000`, `577/9600`, `1/48`, `3817/1296`); numeric `0.169996/0.170000`, `1.486110/1.486037` | holds | none |
| 1.2 Checks: simple bank factor; `T=0`; `σ=0` | same four pairs | simple factor `h³`: `−1/1500`, `29/1920`, `1/48`, `−71/1296 = −σ(4r−σ²)/48`; difference `−r²/(4σ)`; `q=0` gives `−N√N/2` | hold | none |
| 2.1 (sampled, headline) law of the log-return | `(r,σ,T)=(0.05,0.2,1)`, `(−0.3,0.5,2)`, `(1,0.3,1.5)`, `N=10⁴`, `t=0.7`; `T=0` | mean `0.030000/0.03`, `−0.849976/−0.85`, `1.432609/1.4325`; variance `0.040000/0.04`, `0.499928/0.5`, `0.134795/0.135`; char. function `0.73269−0.49589i / 0.73267−0.49589i`; `T=0`: both `f(0)` | holds | none |
| 2.1 Lindeberg route against Tau Ceti's theorem | rows `N₀+n`, `ι n = Fin (N₀+n)` | `\|Y\| = 2x(1−q)` or `2xq`, `< 2x`; indicator `{ε ≤ \|Y\|}` empty once `2x ≤ ε`; hypotheses `iIndepFun`, `MemLp 2`, centred, variances `→ v` all met | route sound | none |
| 2.1 Checks: `σ=0`; `T=−1`; mean | as stated | `σ=0`: log-return `0`, limit `δ_(rT)`; `T=−1,r=0,σ=1`: log-return `0`, limit `gaussianReal (1/2) 0`; `E e^Y = e^(rT)` | hold | none |
| 3.1 (sampled, headline) bounded payoffs | put, `s=1,K=1.1`, `N=10²,10³,10⁴`; third set `s=2,K=3` | `0.106885, 0.106768, 0.106753 → 0.106753`; `1.087158, 1.087052, 1.087097 → 1.087098`; `0.000093, 0.000163, 0.000171 → 0.000172`; `T=0`: both `h s` | holds | none |
| 3.1 Checks: unbounded, discontinuous, `s<0` | `e^(x²)`; indicator of tree values; `s=−1` | tree side `≥ e^(−rT)` or `= e^(−rT)`; limit side `0` (Bochner integral of a non-integrable function, or a countable set under a density) | hold | none |
| 3.2 (sampled, headline) call | same three sets | `0.060532, 0.060416, 0.060401 → 0.060401`; `0.082827, 0.082721, 0.082766 → 0.082767`; `1.330703, 1.330773, 1.330781 → 1.330782`; tree parity `= s−Ke^(−rT)` to 8 digits | holds | none |
| 3.2 Checks: `T=0`; `K<0`; `σ<0` | `s=2,K=1`; `s=1,K=−1`; `σ=−1` | `callPrice 2 0 1 1 0 = 1/2` proved in Lean, tree `1`; `Φ(1/2)+Φ(−1/2)=1` against `2`; `d₊=−1/2`, `d₋=1/2`, price `< 0` | hold | none |
| `Suggested.lean` against the README | `#check @` of all four theorems; five one-tactic probes on each | hypotheses `0<σ`, `0<T` / `0≤T`, `0<s`, `0<K`, `ContinuousOn h (Ioi 0)` as in 1.2, 2.1, 3.1, 3.2; `simp`, `rfl`, unfolding `simp`, `tendsto_const_nhds` close none | agree; no padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | DiscreteTimeFinance §4.1 | yes, on main | yes | `crrPrice`, `crrMeasure` bodies identical to the copies |
| Conventions | DiscreteTimeFinance §4.2 | yes | yes | `crr_noArbitrage_iff`: `T ≥ 1`, `S₀ > 0`, `a < b`, as the contract says |
| Conventions, 3.2 | DiscreteTimeFinance §4.3 | yes | yes | `crr_equivMartingaleMeasures`: `a ≠ −1`, `a < 0 < b`; here `a > −1` |
| Conventions | DiscreteTimeFinance §1.3, §2.2 | yes | yes | meaning of the tree price only; no route uses them |
| Scope | DiscreteTimeFinance §5.3 | yes | yes | nondecreasing bank account, `K ≥ 0` |
| Scope | MathematicalStatisticsAsymptotic §1.2 | yes | yes | multivariate Lindeberg–Feller; named only |
| Scope | FinancialMathematics M0.4 | yes | yes | closed forms; named only |

- Downstream use: convergence of the tree call price to `callPrice` (summary, fourth headline; 3.2), 5 clauses: tree and measure → 1.1 with DiscreteTimeFinance §4.1; refinement and `q_N` → 1.1; call payoff → Lean lambda; `s, σ, K, T > 0` → 3.2; limit → Tau Ceti `callPrice`. Stated in `Suggested.lean`.
- Downstream use: convergence of tree prices of payoffs continuous and bounded on `(0, ∞)` (third headline; 3.1), 4 clauses: `crrEuropeanPrice` → 1.1; continuity and bound on `(0, ∞)` → 3.1; `s, σ > 0`, `T ≥ 0` → 3.1; limit → Tau Ceti `riskNeutralPrice`. Stated in `Suggested.lean`.
- Source locators checked against the text: 5 of 5 (Bingham, Lecture 17, Lemma p. 2 at bingham-l17 line 58, expansion p. 3 at lines 97–121, simple bank factor p. 2 at line 43; Lecture 18, p. 1 at bingham-l18 lines 9–26, top of p. 2 at line 52); the Cox–Ross–Rubinstein citation carries no locator.
- Library declarations opened at the pin: 21 Mathlib and 5 Tau Ceti Black–Scholes names resolve under the namespaces the README gives (one probe elaboration); `ProbabilityTheory.HasLaw.tendstoInDistribution_sum_of_lindeberg` read in `TauCeti/Probability/CentralLimitTheorem/Lindeberg.lean` (hypotheses as the contract states); `callPrice`, `putPrice`, `riskNeutralPrice`, `terminalSpot`, `putPrice_eq_callPrice`, `riskNeutralPrice_put` read in `TauCeti/Probability/Finance/BlackScholes/Basic.lean`.
- Outside credit: the three formal-mathfin declarations exist in the named files at commit `f2673c31e` with the hypotheses the References give; the licence file is Apache 2.0.
- Duplication: no binomial tree or its limit in the pinned Tau Ceti or Mathlib; no other roadmap, on main or open, names the Cox–Ross–Rubinstein limit; DiscreteTimeFinance excludes it by name.
- Overlap check: read DiscreteTimeFinance, FinancialMathematics, MathematicalStatisticsAsymptotic (MarketImpact has no folder on main; searched the open heads for the tree, no hit). The tree: DiscreteTimeFinance; the closed forms: Tau Ceti and FinancialMathematics M0.4; Lindeberg–Feller: Tau Ceti; the limit of tree prices: this roadmap.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else; no `set_option`, no sorry'd data; no change outside the folder. The pull request's title and description agree with the head.

Source independence: 10 passages compared with 1 source (Bingham's Lectures 17 and 18), none shared beyond a six-word phrase in quotation marks in 3.1; largest share Bingham, 5 of 5 locators; contents compared with Bingham §6 (Lemma, expansion, formulas, call limit, general payoff, closed form): independent, the layers run expansion, law, bounded payoffs, call, as 1.2 → 2.1 → 3.1 → 3.2 force.

Research link: the headline targets are the limit theorem of Cox, Ross and Rubinstein (1979) for their binomial tree, with limit the Black–Scholes–Merton formula; a 2026 Lean formalisation (Coelho, formal-mathfin, arXiv:2606.01356) proves the call case for `|r|√T < σ`. Rests on the README's References.

## Not verifiable

- Cox, Ross and Rubinstein (1979): cited without a locator, so nothing was checked against its text.

## Source issues

- **Error** in Bingham, M345F22 Lecture 17 at the Lemma of §6, p. 2: the source says a row-wise i.i.d. array with `N µ_N → µ` and variance `σ²(1 + o(1))/N` has asymptotically normal row sums; it should assume in addition a Lindeberg-type condition (summands `±σ√N` with probability `1/(2N²)` each, else `0`, give the limit `0`); affects nothing.
- **Misprint** in Bingham, M345F22 Lecture 17 at the Lemma of §6, p. 2: the source says the limit law is `N(µ, σ)`; it should be `N(µ, σ²)`, as Lecture 18, p. 1 writes it; affects nothing.

## For the human reviewers

- Scope: the only source with locators is a set of unpublished 2016 course notes (Bingham, Lectures 17 and 18); Cox–Ross–Rubinstein (1979) is cited without a locator and Black–Scholes and Merton in prose (README, References).
- Licence: the notes were read from an Imperial College address whose path is the user id `~bin06`, taken to be N. H. Bingham's own page; the notes carry no stated licence.
- Scope: the theorems cover one refinement (`u = e^(σ√(T/N))`, bank factor `e^(rT/N)`); the scope section excludes others, which include the cited notes' own tree with the simple bank factor (README, 1.2 and Scope).
- Licence: formal-mathfin (Apache-2.0) proves the call limit for the same tree; the declarations of `Suggested.lean` share neither names nor statements with its files `MathFin/Models/Binomial/CRR*.lean`.
