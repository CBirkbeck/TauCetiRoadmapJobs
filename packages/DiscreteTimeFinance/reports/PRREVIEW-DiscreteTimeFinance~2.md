# Review of DiscreteTimeFinance (pull request #2876 at f9a8470)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 138 lines changed since 918cdfb: the previous report had no finding, its small correction (the Summary's binomial criterion) and its format note (addresses of the lecture notes) are both repaired, and the repairs introduce nothing false. The one changed Lean statement, the unique martingale measure of the tree now under `a ≠ −1` instead of `−1 < a`, was recomputed and holds; every changed Check, route step and remark was recomputed as well. There are no small corrections and no format notes. Kevei's notes could now be read and all five citations of them agree with the text; Cuchiero's and Grasselli's notes still could not be read legally, which, with the scope question, is left to the human reviewers.

## Previous findings

- none: the previous report (of 918cdfb) had no finding (no R01).
- C01 — repaired: "In the Cox–Ross–Rubinstein tree with at least one period, a positive initial price, discounted returns `a < b` and every path charged, there is no arbitrage if and only if `a < 0 < b`" (README lines 27–29).
- N01 — repaired: the References give an address for each of the three lecture notes (README lines 943–952); Kevei's was fetched from it and is the version of November 19, 2026.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.3 `crr_equivMartingaleMeasures`, now `a ≠ −1` | `a = −2`, `b = 1`, `T = 3`; `a = −1`, `b = 1/2`, `T = 2`; `T = 0` | prices `S₀·2^u·(−1)^d ≠ 0`, node identity `q − 2(1−q) = 0` forces `q = 2/3 ∈ (0,1)`; at `a = −1`: `4/9+2/9+s/3+(1−s)/3 = 1` for all `s`; Dirac both sides | holds; `a ≠ −1` needed | none |
| Summary, tree sentence (C01) and 4.2 | `T = 0`, `a = 1/10`, `b = 3/10`; `S₀ = 0`; `a = b = 0`; point mass at (up, up) | no arbitrage though `a < 0` fails; gains `0`; gains `0`; gain `S₀ b > 0` | Summary now carries `T ≥ 1`, `S₀ > 0`, as 4.2 and Lean do | none |
| Conventions: finiteness "except 1.5 and 5.3" | binder lists of the 13 theorems | `[Finite Ω]` on 1.3, 1.4, 2.2, 2.3, 3.2–3.5, 5.2; absent on 1.5, 5.3; 4.2, 4.3 on `Fin T → Bool` | agrees with Lean | none |
| Conventions: default market of the Checks | every Check read against the defaults | no Check becomes false; each one departing (`m0 = ⊥`, `P = 0`, null point, `T = 0`, coarse `ℱ 1`) says so | consistent | none |
| 1.3 Check, `ℕ × {±1}` with `P = Q` | masses, integrability | `∑ 2·2^(−n−2) = 1`; `E|gains| = ∑ 2^n·2^(−n−1) = ∞`; integral junk `0 ≠ 1` | holds | none |
| 2.1 Check, atom in the tree with `T ≥ 1` | `ℱ 1 = σ(coin 0, coin 1)` | coin 0 is `0`, coin 1 reads `ω 0`: atom = paths with the same first move | holds | none |
| 2.3 remark, global bound | induction with `ℱ 0` trivial; binomial tree | charged atoms of `ℱ t`: `1, ≤ d+1, …, ≤ (d+1)^T`; tree `2^T` | holds as a consequence of the target | none |
| 3.5 route, Tucker step | vectors `(ΔX_ω, −ΔV_ω)`, `e = (0,1)`, functional `(h, s)` | `s > 0`: `h/s` solves, excluded; `s = 0`: `x_e > 0`, `∑ x ΔX = 0`, `∑ x ΔV = x_e > 0` | matches the pinned Tucker statement | none |
| 3.5 Checks with `V 0 = 0` | increment `(1,0)`, `V 1 = (0,1)`; `X 0 = X 1 = (0,1)`, `V 1 = 1` | (1) vacuous, (2) fails at the point mass, (3) needs `1 ≤ h·0`; no martingale measure (not adapted), (3) needs `1 ≤ 0` | holds | none |
| 5.2 remark, `ℱ 0` almost surely trivial | atom `A` of `ℱ 0` with an equivalent `Q`; two points, `ℱ 0 = ℱ 1` power set, increment `(1,−1)` | `1_A = Q[1_A | ℱ 0] = a` `Q`-a.s., so `Q A ∈ {0,1}`; gains `(h₁, −h₂)` span `ℝ²`, `h = (1,−1)` gains `(1,1)`, no equivalent martingale measure | holds; the measure is needed | none |
| Scope, linear program of 3.2 | `y = (a, h)`, `b = (−1, 0)`, rows `(−1, −G_ω)`, `c = −f` | `min a = −max(−a)`; partner: `∑ x_ω = 1`, `∑ x_ω G_ω = 0`, minimize `−∑ x_ω f ω` | sign now right | none |

The rows of the previous review, of 918cdfb, stand for every statement not listed here.

- Source locators checked against the text: 5 of 5 citation sites of Kevei (Theorem 1 at Kevei line 323, in 4.2 and 4.3; §5.2 at line 663 and Theorem 6 at line 699, in 5.1 and 5.2; §5.3 at line 716, in 5.3): hypotheses and conclusions as the README reports them (nonnegative payoffs, a complete arbitrage-free market, a nondecreasing deterministic numéraire, Jensen and induction). The 27 sites of Cuchiero and Grasselli: 0, not readable.
- The reference to Echenim, Guiol and Peltier checked against arXiv:1807.09873v2: unique fair price of a replicable derivative (abstract), the expectation under a risk-neutral probability (§5), the criterion for the risk-neutral Bernoulli probability and completeness (§6), American options as future work (conclusion). All as the README says.
- Library declarations opened at the pin: `TauCeti.exists_nonneg_sum_smul_eq_zero_and_forall_coeff_add_dual_pos` in `TauCeti/Geometry/Convex/Cone/Alternative.lean` (`0 ≤ x`, `∑ x j • a j = 0`, `0 ≤ y (a j)`, `0 < x j + y (a j)`), as the route of 3.5 uses it.
- Cross-roadmap citations resolved: OptimalStopping is now on main; `snellEnvelope` and `optimalStoppingTime` there agree with the copies, and the four cited theorems (`snellEnvelope_supermartingale`, `snellEnvelope_le_of_supermartingale`, `condExp_stoppedValue_optimalStoppingTime`, `isGreatest_integral_stoppedValue`) are declared in its `Suggested.lean`. ConvexAnalysisAndDuality 1.4 and 5.3 are on main, 5.3 with the statement the scope paragraph quotes.
- Dependency check: `depcheck: 50 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `sorry` the only warning (13 theorems). `#check @crr_equivMartingaleMeasures` shows `a ≠ -1 → a < 0 → 0 < b`, as README 4.3; one-tactic probe of it (`rfl`, `simp`, `simp` with the definitions, `infer_instance`) does not close.
- Pull request text: title and description agree with this head (`a ≠ −1` in the tree, the addresses in the References, the Isabelle prior work, 13 theorems and 14 definitions, the branch older than OptimalStopping on main); no file changed outside the folder.

Overlap check: read FinancialMathematics, OptimalStopping, MarketImpact (on main), BinomialToBlackScholes, PortfolioTheory (open); BinomialToBlackScholes cites 4.1 to 4.3 here as the owner of the tree and copies `crrPrice` and `crrMeasure`, PortfolioTheory excludes arbitrage pricing, the Snell envelope is OptimalStopping's and is cited here; nothing has two owners.

Source independence: changed passages only: 7 passages compared with 2 sources (Kevei; Echenim–Guiol–Peltier), none shared (longest common run 4 words); largest share Cuchiero, 23 of 32 citation sites, whose text and table of contents could not be read; the arrangement was not compared again, since the change adds, removes or reorders no layer.

Research link: The README attributes the first fundamental theorem on a finite space to Harrison and Pliska, the optional decomposition to Kramkov, the tree to Cox, Ross and Rubinstein, and names Dalang–Morton–Willinger as the extension to general spaces; it gives no years or locators for them. Rests on the README's References only.

## Not verifiable

- Every locator into Cuchiero's notes, among them the new clause of 4.3 that her model has `−1 < a` (Theorem 3.1.1) and Proposition 2.3.4 in 2.3: the address the README gives is on another person's university page, which is not a place the text may be read from.
- Every locator into Grasselli's notes (Theorem 1.2.7, Corollary 1.2.8, Propositions 1.2.9, 1.2.10): the address is on an institute's site whose status could not be settled.
- The README's three remarks on Cuchiero's proofs (in 2.2, 3.2 and 3.5): as in the previous review, the text could not be read; the two-point example of 3.5 is correct as arithmetic.
- The journal volume and pages of Echenim, Guiol and Peltier (J. Automated Reasoning 64 (2020) 737–765): only the arXiv version was read.
- Agreement of `Suggested.lean` with the Lean library `formal-mathfin` named in the References: not compared.

## Source issues

- none

## For the human reviewers

- **Scope.** All 32 source citations are to three unpublished lecture notes (Cuchiero 2016 draft, Grasselli 2010, Kevei 2026); the refereed literature (Harrison–Pliska, Kramkov, Cox–Ross–Rubinstein) is attributed in prose without locators (README lines 973–976).
- **Licence.** Cuchiero's notes are cited from a PDF on another person's university page (README line 945); Grasselli's, written up by two note-takers, from an institute's site (line 948). Neither host could be classified, and neither text was read.
- **Licence.** The References name a public Apache-2.0 Lean library, `formal-mathfin`, covering the same theorems for one asset; the description says `NoArbitrage` and `IsCompleteMarket` occur there with different statements. This was not compared.
- **Not tested.** Cuchiero (23 of 32 locators) could not be read: wording and arrangement unchecked. By locator numbers, Layers 1–5 ↔ §2.1–2.2, §2.3, §2.4–2.5, §3.1, §4.2; the `*Needs:*` lines force only Layer 1 first and Layer 5 after Layer 2.
- **Licence.** Kevei's notes were read from the author's own page as a version dated November 19, 2026; the file there may change, and the README cites it by theorem and section numbers of that version.
