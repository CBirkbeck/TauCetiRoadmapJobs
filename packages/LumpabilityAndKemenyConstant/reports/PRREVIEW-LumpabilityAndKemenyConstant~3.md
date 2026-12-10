# Review of LumpabilityAndKemenyConstant (pull request #3196 at 65ba2cb)

**Verdict:** accepted

**Summary.** Accepted: no statement of the roadmap was found false, unsupported or unowned, and the finding of the previous review (the three matrix definitions copied from the library) is repaired. Every numerical Check was recomputed exactly, the theorems 3.1–3.4, 1.4 and 2.1 were tested on random chains, and all thirteen source locators that can be read agree with the texts. There are two small corrections (1.2 and 1.3(a) are the pinned lemmas after a three-line translation; one sentence of the description is out of date) and one format note, none blocking; three points are left for the human reviewers.

## C01 — 1.2 and 1.3(a) are the pinned lemmas once `IsLumping` is rewritten as equality of rows, and 1.2 is stated for fewer initial measures than the library proves

As targets, 1.2 and part (a) of 1.3 ask an implementer for one translation and nothing else, and the restriction of 1.2 to finite `ν` (README line 98, `[IsFiniteMeasure ν]` in `Suggested.lean` line 57) suggests a hypothesis that is not needed.

On a copy of `Suggested.lean` with `TauCeti.Probability.MarkovChain.MarkovProperty` imported, I proved in three lines that `IsLumping κ f κ'` gives `(κ x).map f = κ' (f x)` for every `x` (`Measure.ext_iff_singleton`, `Measure.map_apply`). With it, 1.2 for an arbitrary measure `ν` is one `exact` with `Measure.markovChainLaw_map_comp`, and 1.3(a) one `exact` with `Kernel.Invariant.map_of_map_apply`; both elaborate. The Scope section already says these are short corollaries, so nothing is misstated.

The smallest change: in 1.2 say "for every measure `ν`" and drop `[IsFiniteMeasure ν]`, since the route's own lemma "holds for every initial measure" (line 103). It would also help to name the translation itself (`IsLumping κ f κ'` exactly when `(κ x).map f = κ' (f x)` for all `x`) as the fact 1.2–1.4 rest on, and to mark 1.2 as the form of the library statement for `IsLumping`.

## C02 — The description still reports an addition to the route of 1.2 that this head does not contain

Under "AI use" the description says the final check "added to the route of 1.2 the case of a word with a letter outside the image of `f`". At this head the route of 1.2 (README lines 100–103) has no argument on words: it is the equality of rows followed by `Measure.markovChainLaw_map_comp`. The text that would be right: "the route of 1.2 is now the pinned path law of a function of a chain; no statement changed".

## N01 — The `*Needs:*` line of 3.3 lists HittingAndCoverTimes §2.3 without saying that only a Check uses it

Line 331; the layer's Dependencies (line 382) already say "(in a Check of §3.3)". Saying the same on the `*Needs:*` line keeps an implementer of 3.3 from waiting on that roadmap.

## Previous findings

- R01 (previous, P2), the three definitions copied from the library and "Nothing at the pins treats lumping or the fundamental matrix": repaired. `Suggested.lean` imports `TauCeti.Probability.MarkovChain.FundamentalMatrix` and states 1.4 and 3.1–3.4 on `κ.transitionMatrix`, `π.stationaryMatrix`, `κ.fundamentalMatrix π`; the Scope now reads "Nothing at the pins treats the Kemeny–Snell criterion, lumping from one initial law, reversibility or irreducibility of a lumped chain, or `trace Z`", and lists the matrices as library objects.
- C01 (previous), route of 3.1: repaired; the route is `Matrix.charpoly_add_vecMulVec_of_mulVec_eq_smul` with `u = 𝟙`, `c = 1`.
- C02 (previous), invertibility in 3.2: repaired; the route cites `Kernel.isUnit_one_sub_transitionMatrix_add_stationaryMatrix` "for any nonzero finite `π`".
- C03 (previous), scope on matrix lumpability: repaired; both EquitableOperatorReduction (Layer 5) and DiscreteQuantumWalks (Layer 4) are named with what they plan and how the forms agree.
- C04 (previous), description: repaired for the two suppliers and the library search; one other sentence is now out of date (C02 above).
- N01–N03 (previous): repaired; the misplaced Mathlib name is no longer cited, every locator of the References is used in the text, and the dated parenthesis is gone.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 (Check), Conventions, contracts | HittingAndCoverTimes §2.3 `sum_mul_meanHittingTime_eq_trace` | yes, on main | yes: irreducible finite chain, stationary probability `π`, `Σ_y π {y} E_x τ_y = trace Z` for every `x` | used for the rotation with uniform `π`: `(1/n) Σ_{k<n} k = (n − 1)/2`; hitting times there count from time `0` (its Check gives `6/5 = trace Z` for the two-state chain) |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Kemeny–Snell criterion | lazy walk on `{0,1}²` by number of ones; `P` of the second Check; `S` empty; `t` outside the image | lumped matrix `[[1/2,1/2,0],[1/4,1/2,1/4],[0,1/2,1/2]]`; `P(1,{0}) = 1/2`, `P(2,{0}) = 0`; empty `S`: both sides true; converse: word `(f x, t)` has mass `κ x (f⁻¹{t}) = κ'(f x){t}` | holds | none |
| 1.2 lumped path law | lazy square from `(0,0)`, block words of length ≤ 4; proof attempt at the pin | all word masses equal; closes from `Measure.markovChainLaw_map_comp` for every measure `ν` | holds, wider than stated | C01 |
| 1.3 inheritance | (a) proof attempt; (b) empty fibre `a`; (c) inclusion `{0,1} → {0,1,2}` with `κ' 2 = δ_2` | (a) one `exact`; (b) both sides `0`, else `Σ_{x∈f⁻¹a, y∈f⁻¹b} π{x} κ x {y}` symmetric; (c) `2` reaches only `2` | holds; onto needed | C01 |
| 1.4 divisibility | cube; 6-cycle; non-onto inclusion; 34 random lumpable chains | quotients `X⁴ − 2/9 X² + 1/81 = (X² − 1/9)²` and `X² − 1/4`, remainder `0`; non-onto `X(X−1)` against `X(X−1)²`; random: remainder `0` | holds | none |
| 2.1 lumping through the reversal | three-state `P`; 34 random chains whose reversal is strongly lumpable; a state with `π {y} = 0` | `π = (1/5,2/5,2/5)`, reversal `[[0,1,0],[1/4,0,3/4],[1/4,1/2,1/4]]`, block words ≤ 6 agree with `[[0,1],[1/4,3/4]]` from `(1/5,4/5)`; random: words ≤ 4 agree with `κ' a {b} = π̂(b) c(b,a)/π̂(a)`; zero mass: both sides `0` | holds | none |
| 2.2 Burke–Rosenblatt | `P = [[1/2,1/2,0],[1/2,1/2,0],[1,0,0]]`, `π = (1/2,1/2,0)`; the chain of 2.1 | detailed balance holds, block words ≤ 6 are `1/2ⁿ`, `P(1,{0}) = 1/2 ≠ 1 = P(2,{0})`; chain of 2.1: fluxes `1/10 ≠ 1/5` | holds; both hypotheses needed | none |
| 3.1 `(X−1) χ_(P−Π) = X χ_P` | two-state chain with `π = (3/5,2/5)` and `(1,0)`; 24 random irreducible chains, `n = 2..5`, arbitrary `π` with zeros | `χ_P = X² − 7/6 X + 1/6`, `χ_(P−Π) = X² − 1/6 X` for both `π`; random: identity exact | holds | none |
| 3.2 eigenvalue formula | two-state; exchange; triangle `2/3, 1/3`; identity; one state; 24 random chains | `6/5 = 1/(1 − 1/6)`; `1/2`; roots `−1/2 ± 0.2887 i`, `9/7`; identity: `trace Z = −1`, sum `0`; one state: `0 = 0`; random: `q(1) ≠ 0`, trace equals sum to `10⁻⁷`, same for stationary and arbitrary `π` | holds; irreducibility needed | none |
| 3.3 Hunter's bound and equality | rotations `n = 1,3,4,5`; exchange; 24 random chains; route of the equality case | `0, 1, 3/2, 2`; `1/2`; random: `trace Z ≥ (n−1)/2`, equality only for permutation rows; `1 = |det P| ≤ Σ_{bij} Π P(x, g x) ≤ 1` | holds | none |
| 3.4 lumping lowers `trace Z` | 6-cycle; cube; biased `ℤ/4` by parity; non-onto; identity to a point; 34 random | `35/6 − 19/6 = 8/3 ≥ 1`; `29/4 − 11/4 = 9/2 ≥ 2`; `23/10 − 1/2 = 9/5 ≥ 1`; non-onto `5` (for three choices of `π`) against `1`; `0 + 1/2 > −1`; random: difference `≥ (n−m)/2` | holds; onto and irreducibility needed | none |
| Conventions: junk value, irreducibility, roots | identity kernel; `reaches_def` at the pin | `1 − P + Π = Π` singular, `Z = −Π`; reachability is `∃ n, 0 < (κ ^ n) x {y}`, `n ≥ 0` | as written | none |

- Source locators checked against the text: 13 of 13 readable (LPW Lemma 2.5 at LPW line 1706, printed p. 25, and Lemma 12.9 at line 8494, p. 167; CGRW Definitions 2.18 and 2.19, lines 1285 and 1309, p. 25, Theorem 2.23, line 1419, p. 27, Corollary 10.2, line 3408, p. 67; GT Definition 7, line 297, p. 7; Hunter (9), line 256, p. 5, the bound, lines 257–275, pp. 5–6, the minimal value, line 497, p. 9; BHLMT Remark 4.2, line 414, p. 7).
- Library declarations opened at the pins: 19 of Tau Ceti (each in the file the contracts name, hypotheses as described) and 12 of Mathlib; `#check` of the cited names elaborates.
- Cross-roadmap citations resolved: 1 supplier (HittingAndCoverTimes §2.3, on main); EquitableOperatorReduction Layer 5 and DiscreteQuantumWalks Layer 4 read at their open heads for the scope paragraph.
- Dependency check: `depcheck: 30 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder is changed.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else. One-tactic probe (`simp`, `rfl`, `simp` with the definitions, `aesop`) of the ten theorems: none closes. `#check @name` of the 13 declarations compared with the README: generality agrees except the finite `ν` of 1.2 (C01); the three definitions do not mention `MeasurableSingletonClass`, which changes nothing.
- Automatic checks: all passed.
- Downstream use: the Kemeny–Snell criterion, 4 clauses: finite `S`, `T` with measurable singletons → Mathlib; Markov kernel and path law → Tau Ceti `markovChainLaw`; "one kernel for every initial law" → `IsStronglyLumpable` (1.1); block condition → stated in 1.1.
- Downstream use: `trace Z = Σ 1/(1 − λ)` and the bound, 5 clauses: irreducible chain → Mathlib `Kernel.IsIrreducible Measure.count`; `Z` → Tau Ceti `Kernel.fundamentalMatrix`; complex roots with one `1` removed → Mathlib `Polynomial.roots`, `Multiset.erase` (3.2); any probability `π` → 3.1; reading as a mean hitting time → HittingAndCoverTimes §2.3.
- Downstream use: lumping lowers Kemeny's constant, 4 clauses: `IsLumping` → 1.1; onto `f` → hypothesis; irreducibility of the lumped chain → 1.3(c); count of removed roots → 1.4 and 3.2.

Overlap check: read HittingAndCoverTimes, MCMCAsymptoticVariance, MarkovChainMonteCarloGuarantees (main) and RuntimeAnalysisOfEvolutionaryAlgorithms, MetastabilityAndCapacitiesOfMarkovChains, CountableMarkovChainErgodicTheoremAndCLT, CoverTimeBoundsByEffectiveResistance, PerfectSamplingAndMixingTimes (open); random target lemma: HittingAndCoverTimes, cited; fundamental matrix: Tau Ceti, cited; block condition for stochastic matrices: planned by EquitableOperatorReduction and DiscreteQuantumWalks, which declare no statement of 1.1–1.4, kernel form owned here; nothing else shared.

Source independence: 15 passages compared with 5 sources, none shared; largest share CGRW, 5 of 13 locators; contents compared with CGRW (weak lumping of random walks on cosets, strong lumping in its §2.3, duality in its §10): independent.

Research link: Layer 2 states the Burke–Rosenblatt theorem (1958) and a case of the time-reversal duality of Crane, Gutiérrez, Russell and Wildon (2024); Layer 3 states the eigenvalue formula and lower bound for Kemeny's constant of Hunter (2014), taken up by Bini, Hunter, Latouche, Meini and Taylor (2018). Rests on the README's references and the texts read.

## Not verifiable

- Kemeny and Snell (1960) and Burke and Rosenblatt (1958): no open copy found; the README gives no locator into either and credits them through GT Definition 7 and CGRW Theorem 2.23, which were read.

## Source issues

- **Gap** in CGRW at the remark after Theorem 2.23, p. 27: the source says full support may be relaxed to positive weight on each block of at least two states; it should be positive weight on every state of such a block, since with weight on the block only, the three-state chain of the README's Check in 2.2 is a counterexample; affects nothing.

## For the human reviewers

- **Scope.** 3.4, the equality case of 3.3 and the multiplicity statement of 1.4 carry no source locator ("Proved here"); their routes were checked by hand and on random chains, and no refereed statement of them was found in the five sources read.
- **Licence.** CGRW, the source with the largest share of locators (5 of 13), is an arXiv preprint (v1); Kemeny–Snell and Burke–Rosenblatt are cited second-hand; LPW was read from the PDF on its first author's university page.
- **Licence.** The pinned Tau Ceti file `TauCeti/Analysis/Normed/Algebra/MatrixExponential.lean` links a public formalisation with a file on lumping (Axiom Math, CycleCutoff); `Suggested.lean` was not compared with it.
