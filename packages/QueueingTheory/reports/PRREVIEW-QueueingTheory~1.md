# Review of QueueingTheory (pull request #3913 at c00a042)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings, all P2, and no stated identity was found false. The limiting Little theorem assumes that the residual term vanishes, which follows from its other two hypotheses, so the headline as stated is a five-line corollary of the finite identity and the theorem of the literature is missing; the arrival times and arrival counts of a queue with nonnegative gaps are already in the pinned Tau Ceti and are built again here; and the deterministic Lindley recursion is also owned by the open roadmap LindleyRecursionAndQueueRuinDuality. There are two small corrections and three format notes. The human reviewers have three questions (scope, the licence of the unpublished prototype, sources that could not be read).

## R01 (P2) — The limiting Little theorem assumes `R(T)/T → 0`, which follows from `λ_T → λ` and `W_T → W`, so the headline is a corollary of the finite identity and the real theorem is not stated

Layer 4 says "assume exactly `λ_T → λ`, `W_T → W` and `R(T)/T → 0`" and "Require the boundary limit explicitly" (README lines 92 and 94), and `little_law` and `little_law_ae` in `Suggested.lean` carry the third hypothesis `hr`. With it the theorem asks an implementer for nothing beyond the finite identity: in a scratch copy, `little_law` closes from `little_law_finite` by `(ha.mul hw).sub hr`, a `congr'` and `eventually_ge_atTop 0`, five lines, with no error. A roadmap states the general theorem, and the general theorem here has two hypotheses.

The third hypothesis is redundant for every trace of Layer 1 and all finite `λ, W`. If `λ = 0`: `0 ≤ L_T = λ_T W_T − R(T)/T` and `R(T) ≥ 0` give `0 ≤ R(T)/T ≤ λ_T W_T → 0`. If `λ > 0`: put `V_m = ∑_{k<m} v_k`, so `S(T) = V_{A(T)}`. Consecutive values `m' < m''` of `A` satisfy `m''/m' → 1` (both are `λT(1+o(1))` at the same jump time), and `V` is nondecreasing, so `V_m/m → W` for every `m`, hence `v_k/k → 0`. Fix `ε > 0` and `λ' > λ`; for large `T`, `A(T) ≤ λ'T` and `v_k ≤ εk` for `k ≥ K`. Every customer `K ≤ k < A(T(1 − ελ'))` has `d_k ≤ a_k + εk ≤ T(1 − ελ') + ελ'T = T`, so it contributes all of `v_k` to the integral: `∫_{[0,T)} N ≥ V_{A(T(1−ελ'))} − V_K`. Dividing by `T`, `liminf L_T ≥ λW(1 − ελ')`, while `L_T ≤ S(T)/T → λW`. Hence `L_T → λW` and `R(T)/T → 0`.

The smallest change: drop `hr` from `little_law` and `little_law_ae`, and in Layer 4 replace "assume exactly … `R(T)/T → 0`" by the two hypotheses, with "the residual term then tends to zero" as part of the conclusion; the three-hypothesis form may stay as a stated lemma on the way. The two-hypothesis statement elaborates against the file's own definitions (a scratch copy with `hr` deleted gives only the `sorry` warning). This is the sample-path theorem usually attributed to S. Stidham, *A last word on L = λW*, Operations Research 22 (1974), 417–421; I could not open that paper, so check its hypotheses and give its theorem number when you cite it.

## R02 (P2) — The arrival times and arrival counts of Layers 2 and 3 are already in the pinned Tau Ceti, for arbitrary nonnegative gaps, and are constructed again here

The supplier contracts name Mathlib only, and the scope paragraph says "the present roadmap's arrival counts are constructed directly for general ordered divergent arrival sequences" (README line 109), with renewal counts handed to MarkovChainsAndRenewal as if they were i.i.d. objects. They are not: `TauCeti/Probability/Renewal/Basic.lean` defines, for any `T : ℕ → Ω → ℝ≥0` with no independence or distribution hypothesis, `TauCeti.Probability.arrival T n ω = ∑ i ∈ Finset.range n, T i ω` (so `a_0 = 0`, exactly the convention of README line 13) and `TauCeti.Probability.renewalCount T t ω = #{n ≥ 1 | arrival T n ω ≤ t}` in `ℝ≥0∞`, and proves `monotone_arrival`, `measurable_arrival`, `measurable_renewalCount`, `natCast_le_renewalCount_iff` (`n ≤ N(t) ↔ arrival n ≤ t`, which is the count specification of Layer 1 with `A(T) = N(T) + 1`) and `tendsto_arrival_atTop_iff` (nonexplosion is finiteness of every count); `TauCeti/Probability/Renewal/Count.lean` adds the natural-valued `renewalCountNat` and `measurable_renewalCountNat`. An implementer following this README would build `QueueInput.arrivalTime`, `QueueInput.arrivalCount`, their measurability and the count specification a second time.

The smallest change: add a `### From Tau Ceti` subsection citing these declarations, and state Layer 2's arrival times and Layer 3's arrival count through them (the count here is `renewalCount + 1` because customer zero is counted), or keep the real-valued variant and say in one clause how it differs (gaps in `ℝ`, nonnegative only almost surely). The deterministic count of Layer 1 for a trace whose arrivals are not partial sums starting at zero remains this roadmap's own. Correct the scope sentence so that it does not suggest the library's counts need independence.

## R03 (P2) — The Lindley recursion on real sequences has two owners: Layer 0 here and Layer 1 of the open roadmap LindleyRecursionAndQueueRuinDuality

Layer 0 defines `w_{n+1} = max(0, w_n + s_n − u_n)` for arbitrary real sequences and an arbitrary initial value and proves nonnegativity and monotonicity in the initial value; the scope section says this roadmap "owns deterministic single-server waiting-time comparison". LindleyRecursionAndQueueRuinDuality (an open pull request adding a new roadmap) defines in its 1.1 `lindley w ξ (n + 1) = max (lindley w ξ n + ξ n) 0` for an arbitrary real sequence, with `ξ n = B n − A n` in the queueing reading (its README lines 48–51 and 78–83), proves nonnegativity and monotonicity in `w` there, and its scope section claims "the Lindley recursion on real sequences" (line 481). The two are the same function: `lindley u s c n` here is its `lindley c (s − u) n`. Two `Suggested.lean` files would give the library two recursions and two copies of the first lemmas.

The smallest change: cite LindleyRecursionAndQueueRuinDuality 1.1 for the recursion, its nonnegativity and its monotonicity in the initial value, and keep in Layer 0 what that roadmap does not state there: the joint comparison in the inputs, the bound `w_n ≤ ∑_{i<n} s_i` and the vanishing when `s_n ≤ u_n`. If you prefer the two-sequence form as the definition, say in one clause that it is that roadmap's recursion at `ξ = s − u`.

## C01 — No statement carries a locator into a source

The two papers are cited only as whole articles under References, and the entry for Little's paper says the roadmap "does not claim to reproduce all hypotheses or conclusions of the original paper", so a reader cannot tell which published statement any target corresponds to. Give the equation of Lindley's paper for the recursion in Layer 0, and for Layer 4 a source that states the sample-path theorem (see R01) with its theorem number; the finite identity, if no source states it in this form, can say so.

## C02 — Three targets ask an implementer for nothing

`serviceStart_succ` has no hypothesis and holds for all real inputs: after unfolding it is `a + max(0, x) = max(a, a + x)` (a `simp` with the definitions reduces it to exactly that). "Define the law of `w_n` by `Measure.map` and prove that it is a probability measure" (Layer 2) is Mathlib's instance for the image of a probability measure under an almost everywhere measurable map (`Measure.isProbabilityMeasure_map_iff` in `Mathlib/MeasureTheory/Measure/Typeclasses/Probability.lean` records it). The "identification form" of Layer 4 is the limiting theorem followed by uniqueness of limits. If these are sanity checks, mark them as such; `serviceStart_succ` could instead be stated together with what does need the physical event, `a_n ≤ b_n ≤ d_n ≤ b_{n+1}`.

## N01 — Mathematics is written with TeX delimiters throughout

Lines 12–18, 23–31, 37–43, 51–58, 78–92 and the worked examples use `$…$` and `$$…$$` with `\sum`, `\mathbb`, `\frac`; the house style is Unicode, in code spans where ASCII is needed.

## N02 — Form of the Lean file

It imports five `Mathlib.<submodule>` lines instead of the single `import Mathlib` (plus `TauCeti.Probability.Renewal.Basic` if R02 is taken up); most definitions have no docstring; `lindley`, `CustomerPath`, `QueueInput` and the other declared names appear nowhere in the README, so a prose statement cannot be matched to its formal one. The count specification is stated for `T ≥ 0` in the README and for every real `T` in Lean; both are true, use one.

## N03 — Process narrative in the README, and no numbered targets

"this proposal", "must be developed", "a prototype's spelling", the "Prototype provenance" entry (a private project with no public locator) and "Place implementations under …" describe the contribution, not the mathematics; a reader a year from now needs none of it. The layers have no `### k.n` subsections, so a reader cannot cite a single target of this roadmap by number.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Lindley recursion, comparison (`lindley_mono_input`) | induction step; no sign hypotheses | `max(0, w+s−u) ≤ max(0, w'+r−v)` when `w≤w'`, `s≤r`, `v≤u` | true | R03 (owner) |
| `0 ≤ w_n ≤ ∑_{i<n} s_i`, `c=0`, inputs ≥ 0 | n=0,1; u=0 | `w_0=0`; `w_{n+1} ≤ w_n+s_n` | true | none |
| `s_n ≤ u_n ⇒ w_n = 0` | D/D/1, c ≤ 1 | `max(0, 0+c−1)=0` | true | none |
| `count_spec` | T<0; T=a_n; ties a_0=a_1=0 | T<0: count 0, `a_n ≤ T` false; ties at T=0: count 2, n<2 ⇔ a_n ≤ 0 | true for all real T | N02 |
| `N(T)=A(T)−D(T)`, `D ≤ A` | zero service; non-FIFO trace | d_n=a_n: N=0, A=D; `d ≤ T ⇒ a ≤ T` | true | none |
| Conservation `∫_{[0,T)}N = S−R` | example 2 at T=1; a_n=T; T=0 | 1 = 2 − 1; term `min(d,T)−T=0`; 0=0−0 with count possibly >0, S=R | true | none |
| `little_law_finite` | T=0; T>0 with count 0 | 0/0=0 both sides; `0·(0/0) − 0 = 0`, area 0 | true incl. junk values | none |
| `little_law` | λ=0; λ>0; scratch derivation | λ=0: `0 ≤ R/T ≤ λ_T W_T → 0`; λ>0: `liminf L_T ≥ λW(1−ελ')` | true; `hr` redundant | R01 |
| `serviceStart_succ` | arbitrary reals | `a+u+max(0,w+s−u) = max(a+u, a+w+s)` | true, no hypothesis | C02 |
| `integrable_waitingTime` | n=0; u unintegrable | `w_0=0`; a.e. `0 ≤ w_n ≤ ∑ s_i` | true | none |
| `customerPath_exists_ae` | each field | `w_n ≥ 0` always (c=0); a_n ≥ 0, monotone, `s ≥ 0` a.e.; divergence from hypothesis | true | none |
| `jointly_measurable_population` | non-summable points | summability set measurable (finitely many n present); tsum 0 off it | true | none |
| `little_law_finite_ae`, `little_law_ae` | regular ω | cohort tsum = finite sum over `n < A(T)`; `w+s = d−a` | true; `hr` redundant | R01 |
| Example 1 (D/D/1) | c=1/2, c=2 | w=0; `w_n = n` for c=2 = n(c−1) | true | none |
| Example 3 (zero service) | t = a_n | `Ico a a = ∅`, N=0, A=D | true | none |
| Example 4 (simultaneous) | n=1, T=0 | a_0=a_1=0, a_2=1; `w_1=max(0,0+2−0)=2`; A(0)=2 | true | none |
| Arrival times and count (Layers 2–3) | Tau Ceti at the pin | `arrival T n = ∑_{i<n} T i`; `n ≤ N(t) ⇔ arrival n ≤ t`; `A = N+1` | duplicated | R02 |

- Source locators checked against the text: 0 (the README has none, and no numbered targets to sample).
- Library declarations opened at the pin: `TauCeti/Probability/Renewal/Basic.lean` (`arrival`, `renewalCount`, `monotone_arrival`, `measurable_arrival`, `measurable_renewalCount`, `natCast_le_renewalCount_iff`, `tendsto_arrival_atTop_iff`), `TauCeti/Probability/Renewal/Count.lean` (`renewalCountNat`, `measurable_renewalCountNat`), Mathlib `Measure.isProbabilityMeasure_map_iff`, `StronglyMeasurable.integral_prod_right'`, `Measurable.ennreal_tsum`.
- Cross-roadmap citations resolved: MarkovChainsAndRenewal and ContinuousTimeMarkovChains exist on main (scope boundaries only); LindleyRecursionAndQueueRuinDuality 1.1 and scope read at its open head.
- Elaboration: `lake env lean` on `Suggested.lean` gives eleven `sorry` warnings and nothing else. Elaborated signatures compared with the README: no section binder lost; the only difference is the range of `T` in the count specification (N02).
- One-tactic probe on a scratch copy: `simp` closes none of `serviceStart_succ`, `count_spec`, `lindley_mono_input`; `fun_prop` does not close joint measurability; `little_law` closes from `little_law_finite` in five lines.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder is changed.
- Automatic checks: TeX delimiters, the import form and the missing numbered targets are real and are N01–N03.
- Downstream use: sample-path Little law (from the title and summary), 5 clauses: trace → `CustomerPath` (Layer 1); `λ_T → λ` → `arrivalRate`; `W_T → W` → `meanSojourn`; `R(T)/T → 0` → not needed (R01); `L_T → λW` → `meanPopulation`. Almost-sure form, 3 further clauses: random inputs → `QueueInput`; nonexplosion → `NonExplosive`; arrival times and count → pinned Tau Ceti (R02).

Overlap check: read LindleyRecursionAndQueueRuinDuality, QueueingModels, QueueingNetworksAndReversibility (open), MarkovChainsAndRenewal, RuinTheory, ContinuousTimeMarkovChains (main); the Lindley recursion on real sequences is shared with LindleyRecursionAndQueueRuinDuality, which owns it (R03); QueueingModels and QueueingNetworksAndReversibility place Little's law and the Lindley recursion outside their scope; renewal counts are Tau Ceti's (R02). Ownership was checked against the open pull requests through the search tool, not only the listed checkouts.

Source independence: 0 passages compared with 0 sources; the README has no locators, so no source has a share; neither cited paper could be read (Lindley 1952, Little 1961), so wording and arrangement were not compared; the five layers are ordered by their dependency lines (0 → 2 → 3, 1 → 3 → 4).

Research link: Layer 0 is the recursion of Lindley (1952) and Layer 4 the sample-path form of `L = λW` of Little (1961), both by the README's References only; neither text was read. The open roadmap LindleyRecursionAndQueueRuinDuality builds the stationary theory on the same recursion.

## Not verifiable

- Lindley 1952 (doi 10.1017/S0305004100027638): the publisher's page is not in a readable licence class; no statement checked against it.
- Little 1961 (doi 10.1287/opre.9.3.383): the publisher's page refused access; no statement checked against it.
- Stidham 1974 (doi 10.1287/opre.22.2.417), named in R01 and not cited by the README: refused access; the redundancy of the third hypothesis rests on the proof in R01, not on the paper.

## Source issues

- none

## For the human reviewers

- **Scope.** The README gives no locator for any target; its two references are cited as whole articles, and one is called historical (README line 124). The limiting headline, as stated, follows from the finite identity in five lines (R01).
- **Licence.** `Suggested.lean` is drafted from the proposer's unpublished Lean project `QueueingTheory` (README line 125; pull request description): no public repository and no licence is stated.
- **Not tested.** Neither cited paper could be read legally from here, so wording and arrangement were not compared with any source.
