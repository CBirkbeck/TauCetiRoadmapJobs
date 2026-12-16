# Review of BranchingRandomWalkStoppingLines (pull request #6629 at f4f5906)

**Verdict:** accepted

**Summary.** Accepted: every statement of the four layers was recomputed (the antichain and masking of Layer 1, the marked law and stopped identities of Layer 2, the limit formula of §3.2 with and without missed lines, the exponential and killed weights of Layer 4) and none was found false, missing a hypothesis or unsupported; `Suggested.lean` elaborates with `sorry` as its only warning and agrees with the README statement by statement. There are three small corrections (the relation to the open CriticalBranchingRandomWalks roadmap is not stated, several targets carry no locator although the listed references give one, one Lean theorem is a three-line corollary of the others) and four format notes, none blocking. Two facts are left for the human reviewers: the limit formula for lines the spine can miss is stated in none of the cited sources, and the README links two public Lean developments.

## C01 — The marked law of §4.2 at the renewal function is the law that CriticalBranchingRandomWalks §2.2 constructs, and neither the Scope section nor the description says so

A reader of the two roadmaps finds the same probability law on fields and selected slots built twice, here by Kolmogorov extension from the path weight `w_n(x_n) h(a+x_n)/h(a) 1{min(a+x_j) ≥ 0}` (§2.1 with §4.2), there by inserting conditioned family–slot pairs into an ordinary field, and cannot tell which one a later roadmap should cite. At `t = 1`, `m(1) = 1` and `h` the renewal function, the fixed-address identity of §2.1 for the killed weight is word for word the identity that CriticalBranchingRandomWalks §2.2 proves, with weight `1{u ∈ G_n(a)} e^{-V(u)} R(y_u)/R(a)`; its Scope section says that any construction with this identity has the same joint law. The Scope section here names only BranchingRandomWalks, KestenStigumAndCriticalBranching and RandomWalksConditionedToStayPositive, and the description calls the proposal independent of that roadmap.

One sentence in Scope and ownership would settle it: this roadmap owns existence and uniqueness of the marked law for a general harmonic path weight; CriticalBranchingRandomWalks owns the coupling with whole families along the conditioned spine; for the renewal function at the critical tilt the two laws agree on fields and slots by the uniqueness of §2.1.

## C02 — Sections 1.3, 2.3 and 4.2 state classical results without a locator, although the listed references give one

An implementer who wants to compare the statement with the literature has nothing to open. The references already in the list supply them, and I read each: [BK, §6, p. 557] records that the branching property extends to optional lines (attributed there to Jagers); [AHZ, Proposition 3 (iii)] is the stopped many-to-one identity of §2.3 for strict upper crossings under almost sure hitting; [A, §5, p. 47] is the convergence of the upper-line sums of the killed weight that §4.2 proves, there deduced from [BK, Theorem 6.1 and Lemma 6.1]. Adding these three at the claims (with "compare", since the hypotheses here are weaker) is enough. Sections 3.1 and 3.3 are the roadmap's own routes and need none beyond what §3.2 already cites.

## C03 — `killed_upper_limit` is proved in the file in three lines from `killed_spine`, `existsUnique_spine`, `killed_unbounded` and `upper_limit`, so as a target it asks an implementer for nothing

The description says so, but the file does not: its docstring reads like the other targets'. If it is kept as a check that the interfaces of Layers 2–4 compose (which it does test: it would not elaborate if `upper_limit` or `killed_unbounded` had the wrong shape), say in the docstring that it is a derived corollary.

## N01 — The README writes all its mathematics in TeX (`$…$`, `$$…$$`, `\mathcal`, `\widehat`, subscripts with `_{…}`), several hundred places; the house style is Unicode, with formulas in code spans or indented code blocks.

## N02 — `Suggested.lean` imports the module of the BranchingRandomWalks prototype (and all of Mathlib), so its statements are written against carriers that exist only in another roadmap's file, not at the pinned libraries; a revision of that file can break this one. The file's docstring says this; the usual form is to state against the pins, or to keep in this file the few definitions a headline needs.

## N03 — The README names none of the declarations of `Suggested.lean` (the docstrings carry the section numbers, which is how I matched them); naming the headline declarations at their statements would let a reader match prose to formal statement directly.

## N04 — In `fair_sign_harmonic` the hypothesis `Admissible L t` is implied by the hypothesis on the step law (a non-zero tilted law forces `0 < m(t) < ∞`), and the statement does not use it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 line, antichain, `line_properties` | u strict prefix of v, both on line | path of v through depth \|u\| equals path of u: in `B.test` (u on line) and not in it (v on line) | contradiction, antichain holds | none |
| 1.1 membership is `past`-measurable | u on line / not on line | u on line ⇔ `observe u = none` and no strict prefix hidden; both directions checked by antichain | holds | none |
| 1.1 Checks | root accepted; never accept; fixed generation n; constant zero path | all hidden; all visible; depth ≥ n under absent length-n prefix visible; `upper 0` hits at 0, `lower 0` never | all true | none |
| 1.2 `past_mono` | C ⊆ B, v visible under C | strict prefixes of v visible under C, so first B-hit on path of v is computable; hidden-C ⇒ hidden-B | G_B ⊆ G_C | none |
| 1.2 `past_exhaustion`; Check | children at j·log 2, level k | line at k has all j ≥ k/log 2 (infinitely many, depth 1); fixed address visible once k exceeds its finitely many prefix positions | holds without nesting | none |
| 1.3 `branching_line` | s = ∅; s with comparable vertices; Check with one child w.p. p | both sides P(A)·δ; both sides 0; P(child on line with a child) = p·p | holds | none |
| 1.3 `lintegral_lineProduct` | g ≡ 0; empty line | both sides 0 on nonempty line, 1 on empty line | holds | none |
| 2.1 `IsWeight`, `IsSpine`, `existsUnique_spine` | n = 0; \|u\| ≠ n; u with a zero letter; total mass | H 0 0 = 1; both sides 0; both sides 0; Σ_u ∫ 1{u∈G_n}H(u) dP = 1 by harmonicity; cylinders form a π-system | holds | none |
| 2.2 `exterior_density`, `stopped_density`; Check | fair ±1 step, unit weights, accept at time 1 if positive | Z ∈ {0,1} w.p. ½ each; E Z = ½ = Q(hit); generation sums ≡ 1 | holds | none |
| 2.3 `stopped_manyToOne` | spine misses line | right side summand 0 for every n; left side has no atom on that branch | holds | none |
| 3.1 `line_supermartingale`, `level_limit` | i ≤ j, A ∈ G_i | ∫_A Z_j = Q(T_j ∩ A) ≤ Q(T_i ∩ A) = ∫_A Z_i since T_j ⊆ T_i; equality when Q(T_k) = 1 | holds | none |
| 3.2 `line_limit` | child always at −1, upper levels k ≥ 1; zero-or-two law with root line repeated | Z_k = 0 and ⋂T_k = ∅ gives density 0; Z_k = 1 but density of Q is M_∞ = 0: differs, and escape fails there | formula holds; negative control separates | none |
| 3.2 `line_limit_eq` | E M_∞ = 1 and < 1 | ∫\|Z_k − M_∞\| = 1 + E M_∞ − 2 E min(Z_k, M_∞) → 1 − E M_∞: 0 when E M_∞ = 1, positive otherwise | iff holds | none |
| 3.3 `upper_limit` | b_k ≤ 0; b nondecreasing → ∞ | root on line (0 ≥ b_k); tests nested since b_i ≤ b_j; fixed endpoint < b_k eventually; unbounded ray hits | hypotheses of 3.2 met | none |
| 4.1 `exponential`, `additive_upper_limit`; Checks | children at 0, 2, t = 0; zero-or-two, step 1 | H_0 = 1, ∫H_{n+1} = w_n·m/m; line at level 1: one vertex per depth n ≥ 1, mass Σ2^{-n} = 1; line k = generation k, mean 1, fixed point of (1+s²)/2 is 1 | holds | none |
| 4.2 `killed_spine`, `killed_unbounded`, `fair_sign_harmonic`; Example | h = 1 + ⌊y⌋, a = 0, steps ±1 | 0 ≤ y < 1: ½·0 + ½·2 = 1; y ≥ 1: ½⌊y⌋ + ½(⌊y⌋+2) = 1+⌊y⌋; H_1(0,1) = 1, H_1(0,−1) = 0; H_2(0,1,0) = ¼, H_2(0,1,2) = ¾, sum 1; path 0,−1,0 weight 0 | holds | none |
| C01 object | t = 1, m(1) = 1, h = R | this weight: e^{-V(u)}R(a+V(u))/R(a)·1{survive}; CriticalBranchingRandomWalks §2.2: 1{u∈G_n(a)}e^{-V(u)}R(y_u)/R(a) | equal | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.3, 2.1, 3.1 | BranchingRandomWalks §§1.1–1.2 | yes, on main | yes | presence, paths, product law on all addresses, filtration generating the field σ-algebra |
| 2.1, 4.1, 4.2 | BranchingRandomWalks §2.1 | yes | yes | Campbell identity, admissible tilt, `ν_t` a probability |
| 2.1, 4.1, 4.2 | BranchingRandomWalks §3.3 | yes | yes | slot i ↔ child i+1, marked law with i.i.d. tilted increments |
| 4.1 | BranchingRandomWalks §3.1 | yes | yes | generation sums and liminf version of the limit |
| 4.1 | BranchingRandomWalks §3.4 | yes | yes | joint selection identity on the full generation past |
| Scope | KestenStigumAndCriticalBranching §1.2 | yes | yes | dichotomy for one pair of measures; not a supplier |
| Scope, Summary | RandomWalksConditionedToStayPositive | yes (§1.3, §§2.1–2.2) | yes | renewal function and conditioned walk; not a supplier |

- Source locators checked against the text: 8 of 8 ([BK] §6 pp. 556–557, §12, Lemma 14.1 p. 577, Theorem 6.1, Lemma 6.2, pp. 577–579; [AHZ] §5 (5.7)–(5.11), Proposition 3; [A] v6 §5 pp. 47–48 (5.1)–(5.2)).
- Library declarations opened at the pins: `MeasureTheory.isProjectiveLimit_projectiveLimit` (Mathlib/MeasureTheory/Constructions/KolmogorovExtension.lean), `MeasureTheory.Integrable.tendsto_ae_condExp` (Mathlib/Probability/Martingale/Convergence.lean), `MeasureTheory.Measure.infinitePi` (Mathlib/Probability/ProductMeasure.lean; zero unless all factors are probabilities), `MeasureTheory.lintegral_tsum`, `Option.instMeasurableSpace`, `Option.measurable_some`, `Option.measurable_elim` (TauCeti/MeasureTheory/MeasurableSpace/Option.lean). No branching-random-walk or stopping-line declaration in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 7 rows above, all on main; dependency check output: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)` (no UPWARD, no CYCLE).
- Elaboration: `Suggested.lean` elaborates, 19 `sorry` warnings and nothing else; `#check @name` for all 20 theorems and 4 key definitions on a scratch copy: every theorem carries `[IsProbabilityMeasure L]` and the README's hypotheses, nothing changed. One-tactic probes (`rfl`, `simp`, `exact` with the supplier's lemmas) on `exponential` (third and second clause), `past_mono`, `fair_sign_harmonic`: none closes.
- Automatic checks: three failed, all about form and all real (TeX delimiters, TeX-only syntax, the import of a roadmap module): N01 and N02.
- Headline theorems (README Summary): branching at a line (`branching_line`, `lintegral_lineProduct`), the marked law and stopped density (`existsUnique_spine`, `stopped_density`, `stopped_manyToOne`), the limit along nested escaping lines (`line_limit`, `line_limit_eq`, `upper_limit`), the applications (`additive_upper_limit`, `killed_upper_limit`). All stated; none named as not statable.
- Downstream use: limit of line masses (§3.2), 5 clauses: field law → BranchingRandomWalks §1.1; harmonic weight → §2.1 `IsWeight`; marked law → §2.1 `IsSpine`; nested, escaping rules → §1.2 `Nested`, `Escapes`; density of the absolutely continuous part → Mathlib `Measure.rnDeriv`.
- Downstream use: upper-line convergence for a killed harmonic weight, as [A, §5] uses it, 5 clauses: admissible tilt → BranchingRandomWalks §2.1; harmonic h → §4.2 `IsKilledHarmonic`; weight → `killedWeight`; closed upper line → §1.1 `upper`; generation limit → §3.1 `limitMass`. Written and elaborated: it is `killed_upper_limit`.

Overlap check: read CriticalBranchingRandomWalks (open), SelfSimilarFragmentations (open), BranchingRandomWalks, KestenStigumAndCriticalBranching, RandomWalksConditionedToStayPositive, GrowthFragmentationSpinesAndIntrinsicArea (main). Shared: the marked law at the renewal-function weight — general path-weight law owned here, pair coupling owned by CriticalBranchingRandomWalks, equal by uniqueness (C01); the density dichotomy — KestenStigumAndCriticalBranching §1.2 (its statement does not give the identification with `rnDeriv` that §3.1 proves); renewal function — RandomWalksConditionedToStayPositive; stopping lines of fragmentations in SelfSimilarFragmentations are a different object. BranchingRandomWalks' Scope leaves stopping lines outside.

Source independence: 11 passages compared with 3 sources, none shared; largest share BK, 5 of 8 in-text locators; contents compared with BK (14 sections): independent (Layer 1 draws on its §6, Layer 2 on §§12 and 14, Layer 3 on §§6 and 14, Layer 4 on none; no run in order).

Research link: Layers 3–4 give the convergence of martingale sums on first-passage lines that Aïdékon (2013, arXiv:1101.1810, §5) takes from Biggins–Kyprianou (2004, Theorem 6.1) to prove convergence in law of the minimum, and the stopped spine of Aïdékon–Hu–Zindy (2013, Proposition 3); README Scope and the three texts read.

## Not verifiable

- Jagers (1989), to which [BK, p. 557] attributes the branching property on optional lines, was not opened; the README does not cite it.
- Of the six external Lean declarations linked under "Prior Lean work", two files were read (one in each repository); the other four were not opened.

## Source issues

- none

## For the human reviewers

- Scope: the limit formula of §3.2 when the spine can miss lines (`line_limit`) is stated in none of the three cited sources; [BK, Theorem 6.1] covers only expectation-preserving lines. The README says so itself (§3.2, last sentences); the route is given in §§3.1–3.2.
- Licence: the README links two public Lean developments (maix00/BranchingProcess; igor-kortchemski/random-trees-lean, by the pull request's author; both files read carry Apache 2.0 headers). No statement of `Suggested.lean` agrees with them in name and binders; only the name `IsKilledHarmonic` recurs, with another signature.
- Licence: [BK] was read from a copy on the Warwick page of A. E. Kyprianou, one of its authors.
