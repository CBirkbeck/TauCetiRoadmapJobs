# Review of RandomWalksConditionedToStayPositive (pull request #5672 at dab38ba)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed on the fair sign walk or by a direct argument (harmonicity at the entrance point for both conventions, the convolution identity at `n = 1, 2`, the constant `θ`, the Rayleigh fixed-point integral, the orders of the barrier bounds), and the locators into Aïdékon, Aïdékon–Shi, Boutaud–Maillard, Caravenna and Caravenna–Chaumont agree with the texts. There are no small corrections and two format notes, neither blocking. The locators into Shi's lecture notes could not be checked, and the copy the README links to is for a human to look at (last section).

## N01 — Two key conventions have a ready two-term witness that the README does not record

The convolution identity of §2.3 has two plausible wrong variants (the free block restricted to the other half-line, or to the closed one in the strict case) and no Check. For fair signs at `n = 2`: closed, `2 D₂ = ½δ₀ + ½δ₂`, and the right side is `¼δ₂ + (½δ₀ + ¼δ₂)`; strict, `2 D₂ = ½δ₂ = ¼δ₂ + ¼δ₂`, and restricting to `[0,∞)` instead would add `½δ₀`. Likewise the constant of §3.1: for fair signs `θ = √(2/π)` (closed) and `½√(2/π)` (strict); at `n = 100` the survival probabilities are `0.0796` and `0.0398` against `0.0798` and `0.0399`, and exchanging the two mean depths would exchange them. Either would make a Check.

## N02 — The layer comments of the Lean file carry other titles than the README's layers

`Suggested.lean` has "Layer 1. Killed walks and descending ladders", "Layer 2. Harmonic functions, conditioning and fluctuation identities", "Layer 3. Survival and local limits" and "Layer 4. Endpoints under a barrier and occupation estimates"; the README's layers are titled differently. One set of titles would let a reader match the two files at sight.

## Questions for the author

- Do the numbers cited from [S] (§4.2 (4.4), §4.7, (A.1)–(A.5), (A.9), Lemmas A.1–A.5 and A.7–A.10, pp. 129–138) agree with the published volume (Lecture Notes in Mathematics 2151)? I could read neither: the publisher's copy is behind a paywall and the notes were not found on their author's own page, so every locator into [S] is unchecked. If the numbering differs, a reader holding the book needs the book's numbers beside these.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 killing, `q₁`, `q₂` | fair signs from 0, both tests | closed `q₁ = ½`, `q₂ = ½` (paths ++, +−); strict `q₁ = ½`, `q₂ = ¼` | Check true | none |
| 1.1 `killed_add` | `m = 0`; negative `x` | `K₀(x,·) = δₓ`, both sides `Kₙ(x,A)`; no sign condition needed | holds | none |
| 1.2 ladder epochs | Lean `ladderTime` against Mathlib `hittingAfter` (search from `m+1`, `⊤` if empty) | weak: first `j > Tₖ` with `Sⱼ ≤ S_{Tₖ}`; strict `<`; matches `Bᶜ` | consistent | none |
| 1.3 record reversal | `Sᵢ' = Sₙ − S_{n−i}` | record `Sₙ ≤ S_{n−i}` iff `Sᵢ' ≤ 0`; `Sₙ' = Sₙ` | holds | none |
| 1.3 ties and `R` | fair signs | weak depth 0 or 1 with prob ½, `ζ = ½`; closed `R = 1+⌊x⌋`; strict `R = 2⌈x⌉`, `R(0)=1`, `U_weak{0} = 2` | Check true | none |
| 1.3 `m a = σ²/2` | fair signs, both pairings | strict desc 1 × weak asc ½ = ½; weak desc ½ × strict asc 1 = ½; `σ²/2 = ½` | holds; Lean pairs `weak` with `!weak` | none |
| 2.1 harmonicity | fair signs, `x = 0, 1`, both tests | closed: `½R(1) = 1 = R(0)`, `½(R(2)+R(0)) = 2 = R(1)`; strict: `½R(1) = 1 = R(0)` | holds; forces `R(0)=1` in strict case | none |
| 2.1 one-step route | `j = 0`; `x = 0` | entrance terms sum to `P(L<∞) = 1`; remaining terms `R(x) − 1`, empty at `x = 0` | route sound | none |
| 2.2 Doob transform | fair signs from 0 and 1 | from 0 step up prob 1 in both; from 1 down: closed `R(0)·½/R(1) = ¼`, strict 0 | Check true; `n = 0` of prefix law gives `δₓ` | none |
| 2.3 convolution identity | fair signs, `n = 1, 2`, both tests | `n=2` closed `½δ₀+½δ₂` both sides; strict `½δ₂` both sides | holds | N01 |
| 2.3 route | induction step | `(δD)J + D(δJ) = DJP⁺ + DJP⁻`; lower terms cancel; `B+B ⊆ B`, `Bᶜ+Bᶜ ⊆ Bᶜ` in both conventions | route sound | none |
| 2.3 expected maximum | `n = 1`, fair signs | `E M₁ = ½`; `E S₁⁺/1 = ½` | holds | none |
| 3.1 survival constant | fair signs | closed `q_n ∼ √(2/(πn))`, `θ = √(2/π)·1`; strict `½√(2/(πn))`, `θ = √(2/π)·½`; `x=1` strict: `θR(1) = √(2/π)` | holds | N01 |
| 3.1 survival route | `Aₙ ∼ E Mₙ/a` | `σ√(2n/π)/a = 2m√(2n/(πσ²)) = 2θ√n`, so `qₙ ∼ θ/√n` | consistent | none |
| 3.1 Rayleigh endpoint | mixture weights and fixed point | weights sum to 1; limit `ds/(2√s)` has mass 1; integral identity = hitting density ∗ Gaussian kernel = `e^{−t²/2}`; contraction factor `∫√s ds/(2√s) = ½` | holds | none |
| 3.1 against Tau Ceti | `chiPDFReal 2 1 x` | `2⁰/Γ(1)·x·e^{−x²/2}` for `x > 0`, 0 otherwise | is the Rayleigh density | none |
| 3.2 nonlattice local limit | limit profile integrated with `ds/√s` | `∫₀ᵗ dw ∫ w e^{…}/√(2π s³(1−s)) ds = t e^{−t²/2}`; small-index terms `O(√ε + 1/√n)` | holds; `r < 0` both sides 0 | none |
| 3.3 lattice local limit | fair signs | `c = 1`, `d = 2`; odd `n`: mass 0 at even points; span 1 would predict `g > 0` there | Check true; `hmax` excludes larger spans | none |
| 4.1 unit and cumulative bounds | `1+x, 1+r ≥ √n`; `1+r ≥ √n` only | product of three `n^{−1/2}` factors capped: `n^{−1/2}`; cumulative: `w(x)·n/n^{3/2} = w(x)/√n` | orders consistent | none |
| 4.1 after a rise | reversed last block | `Yⱼ − Yₙ ≥ y − (y+b) = −b`; cover width `b−a` by `≤ 1+⌊b−a⌋` unit windows | holds; includes Aïdékon (2.9) (smaller event) | none |
| 4.2 Green measure | `n = 0` term; `x = 0` | `K₀(x,[0,r]) = 1{x ≤ r} ≤ C`; at `x=0` reduces to weak ascending record measure | holds; Lean uses strict desc × weak asc | none |
| 4.3 lower bound | `v ∼ √n`; grid sum; `n = 1` control | `(√n/δ)·c(1+v)/n·c/n = c(1+v)/n^{3/2}`; law on `{±2, ±√2}`: `P(S₁∈[0,1]) = 0` | holds for large `n` only, as stated | none |
| 4.4 uniform endpoint | tail `i ≥ εn` | `(1+x)²(εn)^{−3/2}·C√n·√n/R(x) ≤ C(1+x)/(ε^{3/2}√n) → 0` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | StableLocalLimitTheorems §3.1 | yes, on main | yes | closed windows under (DA); (F) gives (DA) with `aₙ = σ√n`, `bₙ = 0` |
| 3.2 | StableLocalLimitTheorems §4.1 | yes, on main | yes | constant depends on the width, as the README writes `Cₕ` |
| 3.3 | LocalLimitTheorems §1.5 | yes, on main | yes | real lattice law, maximal span, drifting coset `n b + hℤ` |
| 4.1 | StableLocalLimitTheorems §4.1 | yes, on main | yes | lattice or not |
| 4.3 | MathematicalStatisticsHigherOrderAndResampling §3.1 | yes, on main | yes | stated in the definition bullet as a sentence, not as a named target |


Downstream use: prefix convergence to the Doob chain (Summary), 5 clauses: walk and start → §1.1; survival event → §1.1; `R` → §1.3; chain and its law → §2.2 with Tau Ceti `markovChainLaw`; limit → §3.1.


Downstream use: conditional local limit (Caravenna, Theorems 1 and 2), 4 clauses: (F) → Conventions; nonlattice or maximal span → Tau Ceti `Measure.IsLatticeLaw`, written out in the lattice case; conditional law → §3.1; density → Tau Ceti `chiPDFReal`.


Downstream use: barrier bounds for an arbitrary i.i.d. realisation (Aïdékon (2.7)–(2.10)), 4 clauses: transfer from the canonical space → the proved transfer statement of §1.1; upper bounds → §§3.1, 4.1; lower bound → §4.3 (large `n`); uniform endpoint → §4.4. A probe statement of (2.7) for general `(Ω, P, X)` elaborated against the file with no extra hypothesis beyond measurability, common law and independence.


Overlap check: read MarkovChainsAndRenewal, StableLocalLimitTheorems, RuinTheory (and LocalLimitTheorems, RandomWalkFluctuationTheory, LindleyRecursionAndQueueRuinDuality, ContinuumRandomTrees §5.3, CondensationInRandomTrees); nothing shared. Ladder heights, the Wiener–Hopf identity and conditioning for general real walks have no other owner on main or at the open heads searched; RuinTheory, RandomWalkFluctuationTheory and LindleyRecursionAndQueueRuinDuality exclude them in their scope sections.

- Source locators checked against the text: 17 (Aïdékon (2.7)–(2.15); Aïdékon–Shi (2.10)–(2.12); Boutaud–Maillard Prop. 2.2, Lemma 2.3, Lemmas A.1–A.2, Theorem A.3; Caravenna (1.3), Theorems 1–2, §3.1, (4.7), Appendix B; Caravenna–Chaumont §3.2 (3.5)–(3.12), Lemma 3.1, Prop. 4.1).
- Library declarations opened at the pins: 20 (Tau Ceti `renewalMeasure`, `renewalFunction`, `renewalMeasure_Iic`, `renewalMeasure_Iic_lt_top`, `renewalMeasure_Icc_add_le`, `renewalMeasure_eq_inv_smul_cond_compl_zero`, `tendsto_renewalFunction_div`, `chiMeasure`, `chiPDFReal`, `IsLatticeLaw`, `prefixLaw`, `markovChainLaw`, `markovChainLaw_map_prefix_succ_eq_compProd`, `Measure.eq_markovChainLaw`, `hasLaw_markovChainLaw_partialSums`, the two stopped-value theorems, `iIndepFun_eval_infinitePi`; Mathlib `hittingAfter`, the zero-one law, the central limit theorem, `iteratedDeriv_charFun_zero`, additive `∗`). No ladder, record or conditioning object exists in either library.
- Cross-roadmap citations resolved: 5 supplier citations (table above) and 5 scope citations, all on main.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (35). One-tactic probe: `simp` closes none of the 35 admitted theorems. `#check` of the elaborated types against the README: no binder lost (the transfer statement omits the probability instance on purpose; its hypotheses imply it).

Source independence: 12 passages compared with 5 sources, none shared; largest share S, 7 of 24 locators, whose text and contents could not be read; contents compared with C (5 locators): independent (its sections are introduction, fluctuation background and a two-part proof of one theorem).


Research link: the estimates of Layers 3–4 are the random-walk inputs of Aïdékon (2013) and Aïdékon–Shi (2014) on the minimum and the Seneta–Heyde norming of branching random walks, revisited by Boutaud–Maillard (2019); §§3.2–3.3 are Caravenna's (2005) local limit theorem. Rests on the README's summary and on the texts read.


## Not verifiable

- Every locator into [S] (Shi, Branching Random Walks: §4.2 (4.4), §4.7, (A.1)–(A.5), (A.9), Lemmas A.1–A.5, A.7–A.10, pp. 129–138): the publisher's copy (DOI 10.1007/978-3-319-25372-5) is paywalled, the notes were not found on their author's own page, and the copy the README links to is on another person's course page, which was not read.
- The table of contents of [S], the source with the largest share of the locators.

## Source issues

- **Error** in Aïd11 at (2.10), p. 6: the source says the lower bound of order `n^(−3/2)` holds for every `n ≥ 1` and every centered nonlattice finite-variance walk; it should be for all sufficiently large `n` (for steps uniform on `{−2, −√2, √2, 2}`, `n = 1`, `a = 0`, the probability is 0); affects a stated result.

## For the human reviewers

- Licence: the README's link for [S] (Shi's lecture notes) points to a copy on a course page of a person other than their author; the published version is Springer LNM 2151. Whether the roadmap may link to that copy is yours to decide.
- Not tested: [S] has the largest share of the source locators (7 of 24); its text and table of contents could not be read legally, so wording and arrangement were not compared with it.
