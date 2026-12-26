<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46582#issuecomment-8095939843 -->
Red team round 1 pass a (claude) of 46138e9

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: mathematics. Sections 1.1–5.26 and three headlines are carried by the OpenAI collection (openai/math, Lean, commit 25d68c0, files opened; unrefereed), in scope by the maintainers' decision 1. The fourth headline, 4.27 with the structure `MidpointPseudometric`, is the roadmap's own: that development does not state it and the README cites no refereed source for it. The sources' author (OpenAI) is not the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 18 passages compared with 2 sources (12 of OAI26TSF at its cited pages, 6 statements of OAI26lib), none shared beyond standard names and formulas; largest share OAI26lib, 26 of 42 locators; contents compared with OAI26lib (its folders DAG and Transport, 42 files) and with OAI26TSF §§13.2.1–13.2.9: independent, five layers against two folders, sections grouping one to seven files, in the order the Needs lines force.

**Research link:** Writes, Gossip and Carries are three inputs of the first half of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5; OpenAI, 2026, unrefereed), which the collection applies to finiteness of Tate–Shafarevich groups and to zeros and ranks of elliptic L-functions; rests on the README Summary and on OAI26TSF §13, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The pseudometric half of `MidpointPseudometric` is Mathlib's `PseudoMetric M K`, which the roadmap restates instead of using

   An implementer who follows 4.27 as written builds a second bundled pseudometric with values in an ordered structure, beside the one the pinned Mathlib already has, and nothing proved for the library's notion applies to it. In the first paragraph of 4.27 (README line 406) and in the structure of the Lean file (`Suggested.lean` line 57) a midpoint pseudometric is a function d with d(x, x) = 0, d(x, y) = d(y, x) and the triangle inequality, together with μ and the midpoint inequality. The first three fields are, one for one, the structure `PseudoMetric X R` of `Mathlib/Topology/MetricSpace/BundledFun.lean` at the pin (fields `toFun`, `refl'`, `symm'`, `triangle'`, under `[Zero R] [Add R] [LE R]`, with a `FunLike` coercion), which a linearly ordered field satisfies. The supplier contracts list three Mathlib declarations and not this one, and the roadmap's only Lean definition is the place where the acceptance test should stand on a native carrier.

   The smallest change: in 4.27 say "a pseudometric d on M with values in K (Mathlib `PseudoMetric M K`) together with a map μ : M × M → M such that d(μ(x, y), μ(a, b)) ≤ (d(x, a) + d(y, b))/2"; in the Lean file let the structure extend `PseudoMetric M K` (or carry one as a field) and keep only `μ` and `d_mid` as its own fields; add `PseudoMetric` with its file to "From Mathlib". Tested by hand on the instance of the file's own example: on ℝ, d(x, y) = |x − y| gives a `PseudoMetric ℝ ℝ` by the same three facts the example now proves (`abs_sub_comm`, `abs_sub_le`, |x − x| = 0), and the statement and route of the consensus theorem use d only through those three laws and the coercion. I ran no Lean, so the new signature has to be elaborated by the repair.

**Summary.** Possibly out of scope: the fourth headline (4.27, the structure `MidpointPseudometric`) is the roadmap's own and is stated by no source. One finding (P2), on the one definition of the Lean file, which restates a Mathlib structure; five small corrections and two format notes, none blocking. The 26 sections carried from the filed text were recomputed and their locators opened: no statement was found false, and no departure from the filed text.

## C01 — The convention on ≲ in R_G breaks off after "x ≤"

In the Conventions bullet "Comparisons up to tiny errors" (README line 35) the sentence reads "for x, y ∈ R_G, x ≲ y means x ≤." The right-hand side is missing; 1.2(d), 4.14 and 5.16 use the convention. Write "means x ≤ y".

## C02 — The Summary calls 4.27 the "general form" of the consensus step of Gossip, and 4.27 itself says that step is not an instance of it

The last sentence of the fourth headline (README line 10) says that 4.27 is "the consensus step on which midpoint iteration rests, in its general form". The Comparison of 4.27 (line 422) says, correctly, that 4.15(b) "is not an instance", because its averages are residue averages over testable types and its families are legal families of flags; 4.15(d) uses 4.15(b), not 4.27. A reader of the Summary expects Gossip to follow from the Lean statement. The wording the Lean docstring and the Comparison of 4.15 already use is accurate: "its form for finite averages in any pseudometric space with midpoints".

## C03 — The Check "A common seed is no substitute" exhibits one bad common seed, while another common seed works in the same example

In the second Check of 4.27 (line 417), with S = {1, …, 10}, one vertex, n = 1 and Y(1, ·, s) = 10 for s = 1 and 0 otherwise, I recomputed g(1, ·, 1) = 90/10 = 9 and g(1, ·, s) = 10/10 = 1 for s ≠ 1, error 10 at the seed 1 and 0 at every other seed, against the bound (1 + 4)·1 = 5: the numbers are right. But the seed s = 2, used as one history for all, has error 0, so the example does not show what its title says; it shows that an arbitrary seed can exceed the bound and that the minimiser of g avoids it. Retitle it ("Not every seed works"), or give an example with two vertices whose good seeds are disjoint.

## C04 — Section 4.27 has no locator, though its route is that of a located declaration

4.27 ends with "Status: T1, written here" and nothing else (line 424), the only section without a Locator line. Its Comparison says the route of 4.15(b) "is this one"; that route is the declaration consensus of X/DAG/Consensus.lean (the function g, the bound through propagate, the minimising σ), which I opened. Name it on the status line as the origin of the route, as 3.11(a) names Equipped.writes.

## C05 — The first clause of the conclusion of the consensus theorem holds for every σ

In 4.27 and in `MidpointPseudometric.exists_seeds_consensus` the conclusion begins with Z(0, i) = x₀(i), in Lean `∀ i, Y 0 i (σ 0 i) = x₀ i`, which is the hypothesis `hY₀` at s = σ 0 i; the route says so itself ("which holds for every σ"). The clause asks an implementer for nothing. It can go from both texts, or the README can say that it is recorded for the reader only.

## N01 — The supplier contract for HyperfiniteLengthCategoriesPartVI lists mid(X, Y) under §4.13(a); that section defines it in its clause (b).

## N02 — The second Check of 1.2 uses 1.1(g), and 1.2 does not list 1.1; say that the Check alone uses it, as the supplier contracts do for HyperfiniteLengthCategories §4.13.

## Verified sound

Counts: 2 declarations and 1 proved example read in `Suggested.lean`; 27 sections read in the README, with every clause, route and Check; 52 Checks recomputed; 12 locators into OAI26TSF and 341 declaration names in 42 files of OAI26lib verified; 85 supplier citations checked against the suppliers' current texts; 5 pinned declarations opened.

- **Declarations.** `MidpointPseudometric` (structure, binders `(K) [Field K] [LinearOrder K] [IsStrictOrderedRing K] (M)`, no section variable): fields d, μ, d_self, d_comm, d_triangle, d_mid as in 4.27 (R01). `MidpointPseudometric.exists_seeds_consensus`: every binder is explicit in the signature (`P`, `S` with `[Fintype S] [Nonempty S]`, `I` arbitrary, `n : ℕ`, `r : K`, `a b`, `x₀`, `Y`, `hY₀`, `hY`); the elaborated type the worker recorded equals the README statement, and no binder is lost. True as typed: d ≥ 0 from 0 = d(x, x) ≤ 2·d(x, y); for n = 0 or I empty the second clause is empty; otherwise `hY` forces r ≥ 0; the division by `Fintype.card S` is by a positive number. The example on ℝ is a proved, nontrivial inhabitant. No `set_option`, no sorry'd data, `theorem` only, one module docstring naming the three headlines that are not statable with their missing carriers.
- **Headlines.** Prefix sums and Writes (3.11), Gossip (4.15(c)–(d)), Carries (5.26(c)): not statable at the pins, since length categories at a scale, flags, legal families, vertical arrows and depth completeness are in neither pinned library (grep of both for the carriers: nothing); each is named in the module docstring. 4.27: stated. Nothing in the file is padding by the one-tactic probe.
- **The route of 4.27, recomputed.** With g(t, i, s) = avg_u d(Y(t, i, s), Y(t, i, u)): avg_s g(t + 1, i, s) ≤ 2r + (avg g(t, a) + avg g(t, b))/2, so avg_s g(t, i, s) ≤ 2t·r; the error at (t, i) is at most g(t + 1, i, σ) + r + (g(t, a, σ) + g(t, b, σ))/2 ≤ (4t + 3)·r ≤ (4n − 1)·r for t ≤ n − 1. The same computation gives 4.15(b) with 2·res(t)·r, and the declaration consensus of X/DAG/Consensus.lean has the hypotheses and the factor 1 + 4·res n of 4.15(b).
- **Status of the collection's proofs.** All 42 files named on the Locator lines were opened at commit 25d68c0 through the sources service: each of the 341 declaration names is declared in the file the README names, and no file contains `sorry`, `axiom` or `native_decide`. Equipped.writes takes its arrow from the focus lemma and then uses only depth completeness, l ≤ iterCap and the moderateness of l, as 3.11(a) and its Comparison say. Vertical.gossip, Equipped.gossip, typical, chart, carry and Equipped.carries have the hypotheses of 4.15(d), 4.14(a), 5.26(a)–(c).
- **Pinned declarations.** `Finite.exists_min` (`Mathlib/Data/Fintype/Lattice.lean`), `Finset.sum_comm` (the additive form of `Finset.prod_comm`, `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`), `Real.log_le_sub_one_of_pos` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`), `TauCeti.IsSubmodular.isSublattice_minimizers` (`TauCeti/Order/Lattice/Submodular.lean`, with the four monotonicity classes the contract describes), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`, two segments with four endpoints, t ∈ [0, 1], so t = 1/2 gives the midpoint inequality).
- **Comparison citations.** GraphConnectivityAndFlows §4.1 and CATZeroSpaces §2.1 on main; SamplingFromExpandingNets §§2.14(a), 2.15(a), 2.15(d) and MetricPoincareInequalities §§2.4, 2.7(d) at their open heads; HyperfiniteLengthCategoriesPartVI §§2.6(d), 4.13(b)–(d), 4.14(d), 4.15, HyperfiniteLengthCategoriesPartIV §§1.4(a), 1.4(e), 3.10, HyperfiniteLengthCategoriesPartIII §2.22(c) and HyperfiniteLengthCategoriesPartV §1.2 in their designs: each exists and says what the README says of it.
- **Policy.** The pull request changes only the package folder; `additions.json` is empty and the README holds no gap, no "must provide", no pull-request number, no machine path, no line number of a source.
- **Ownership.** Searched main and the open heads for midpoint pseudometrics, consensus by choice of seeds, tight sectors, merges of lists, forests, guards and plateaus: no other owner. Board packages of other pull requests: none are listed as under review, so nothing further to compare.
- **Fidelity.** Filed §3 lists GraphConnectivityAndFlows §4.1 on its Needs line; the package keeps that citation by name and section as the Comparison of 2.3 and cites the closure of tight sectors from its owner, ExtractionOfGaussianFlags §2.3(d). "S internally finite" of filed §§14(a) and 15(b) is contained in "testable" (HyperfiniteLengthCategories §3.8(b)). The statuses are carried as filed, and the named development bears them out. The end goal of the filed text opens the Summary.

Filed text: 26 sections compared; departures: none

### Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(g) | indices 0, 100, 509999900, K − 1, K, K + 1; 600M, 680M, 685M | Slack_i ≤ Slack_0 = Q_K; Cloud_685M^c = exp(c·Slack_685M) < exp(Slack_680M); Slack_680M² ≤ Slack_600M; 2^21 ≥ 2·10^6 for (e); Cloud_0 = exp(Q_K) > exp(Q_K^c) + 1 ≥ horizon | holds | none |
| 1.2(a) and its two Checks | f the indicator of the nonstandard numbers; f(i) = res_H(min(i, n)/n), n = ⌈v(H)⌉ | steps 0 and f(n) − f(0) = 1; steps res_H(1/n) with G-tiny value and total 1 | both Checks fail the conclusion only because the dropped hypothesis fails | none |
| 1.2(d) | f(t) = res(min(t, n))·r, a = 0; r < 0; I empty | equality at every t; f = a + t·r still admissible; empty | holds without a sign on r | none |
| 2.3(c)–(d) | pair(⊤, ⊥); empty I; illegal family | (⊥, ⊥); join = (⊥, ⊥), tight only if south = (⊥, ⊥); ⋁ = ⊤ so join = (⊤, ⊤) ≥ x_i | holds; nonemptiness needed | none |
| 2.5(c) and its Check | identity arrow, x(N + 1) = (⊥, ⊤) | bill(x, N + 1) = 0 while slack x(N + 1) = dim V | n ≤ N needed | none |
| 2.6 Checks | nil at (0, 0); shifted convention; form(1, z) | cuts ⊤ at 0, ⊥ at 1; const_(−1); (z_1 ⊓ north) ⊔ south | hold | none |
| 2.7(a) | weave_j(k) ⊓ c(k) against c(k + 1) | c(k + 1) ≤ x(j) ⊓ y(k − j) and ≤ c(k); weave_j(k) ≤ y(k − j), c(k) ≤ x(j + 1) | equality with antitone x, y only, no distributivity | none |
| 2.7 Check | x reading const_1 | merge(x, x)(k) = x(k) ⊔ x(k − 1) = x(k − 1): const_2 at (2, 0) | holds | none |
| 2.8 | F(t + 1) − F(t); F(0); the end k = j + 1 + n | toll(a ⊔ c) + toll(a ⊓ c) − toll a − toll c; toll x(j + 1); c(k + 1) = south, bill(a, k) = bill(a, j + n) + toll(south) | holds | none |
| 3.11(a)–(b) | l = 0; F = const_r | X(i, 0) = 0 only; X(i, t) = const_(tr), box attained at t = l | holds; D unused | none |
| 4.12 Check | x = nil, y reading const_1, b = 0, 1 | y(2k) north iff k ≤ 0; y(2k − 1) north iff k ≤ 1; distances √(dim O)/2 | holds | none |
| 4.13 Check | n = 2 | keep_1(1, 1) = (1, 0); keep_0 ∘ flip_0 = keep_0 at (1, 0) | holds | none |
| 4.14(a) Check | S = [2], f = (1, −1) | avg = 0; avg of [not ok] = 0 forces ok everywhere; f(i, 0) = 1 | f ≥ 0 needed | none |
| 4.15(d) | step at t = 0 and at t ≥ 1 | r + (s + s)/2 and r, times res(1/m) ≤ ε | holds | none |
| 4.27 | n = 0; I empty; S a point; r < 0; constant μ; μ(x, y) = x + y | empty conclusion; empty; factor 1; excluded by `hY` when asked; inequality 0 ≤ …; 1 against 1/2, recursion 2^(t+1) − 2 | holds | C03, C05 |
| 5.16 Checks | identity arrow, h = (u, u), l = (w, w) | raw = dim u − dim(u ⊓ w); mass difference (dim u − dim w)/dim O; reversed arguments give 0 for w < u | holds | none |
| 5.17 Check | recursion of code counts | 2·(2^(2^(d+1) − 1)·J^(2^d))² = 2^(2^(d+2) − 1)·J^(2^(d+1)); 8 at d = 1, 2^63·J^32 at d = 5 | holds | none |
| 5.18(b)–(c) | cut on tiles, on nodes, clipped | cut ≤ η on tiles, ≥ −η on nodes; κ < 1 gives slack = η·cut; 2^5/1000 = 0.032 ≤ 1/4 | holds | none |
| 5.19(a) and Checks | x = 0, 1/1000, 2, 5; x = −3 | tariff 0, 4999·10⁻⁶, 6, 0 (in units of fineRate); logF(−3) = 0; 10^6·log Q_(K+1) < Q_0/2 | holds on [0, 4] | none |
| 5.20 | the roots; the minimum | p = q = 0, score = load(flow(north, south)) < fineRate/10000; then p_i < 1/10000 and κ ≤ p_i | holds | none |
| 5.21 | tariff identity | slope(x)(y − x) − (tariff y − tariff x) = fineRate·(y − x)² | exact | none |
| 5.22 | the sum of (i)–(iv); three lines of a plane | left side leaves A(1 − m(a ⊔ b ⊔ c)) + B·m(a ⊓ b) + B·m((a ⊔ b) ⊓ c) + 6·rent; masses 3/2 = 3/2, right side B/2 + 6·rent | holds | none |
| 5.23 | F = 1/2, F = 0.998 | coef 3 and < 2.003; coef·B ≤ 15·fineRate ≤ res(Q_0) | holds | none |
| 5.24 | image at south and north; the variant (h ⊔ x).lo; the witness of liveness | up = l.hi and h.lo ⊔ l.hi; ⊤ at south; a = (h ⊓ x) ⊔ l with a.lo ⊔ l.hi = up(image x) | holds; matches ExtractionOfGaussianFlags §2.3(c) | none |
| 5.25(c)–(d) | x = 1, y = −1, z = 1; z = 0; two lines | 0 against 1; all quotients 0; apart 0 and 2 | holds | none |
| 5.26 | I empty; a = −r, n = 2r | tiles south and north; window of positive dimension | holds; matches chart and carry | none |

### Supplier citations

ExtractionOfGaussianFlags and HyperfiniteLengthCategories with its Parts II, III, IV and VI were read in their accepted designs on the board (they are in the merge order, before this roadmap, and have no package or pull request yet); GlobalAndLocalRegisters at its open head. The sections of the README cite them in the Dependencies paragraph of each layer, which the Needs lines point to.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExtractionOfGaussianFlags §2.5 | yes | yes | design: (b) equipment with ledgerD ≤ G, G < H; constants and (C2), (C4) in its Conventions |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | design: (b) of, v; (c) order; (d) moderate, tiny and their monotonicity in the scale |
| 1.1 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | design: (b) lifts; (d) small types, testable |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | design: (b) Q_i; (c) horizon, QS_i; (d) Slack_i, Cloud_i; Check on Cloud_0 |
| 1.2 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | design: (b) lifts; (d) small types, testable |
| 1.2 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | design: (a) ε_G; (e) attained extrema; (f) approximations and legal selections |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | design: (a) small types; (b) residue sums; (d) averages, reindexing by a bijection |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | design: (b) sums of terms tiny at a smaller scale; (c) telescoping over predicates, both forms; (e) over [n] |
| 2.3 | ExtractionOfGaussianFlags §2.3 | yes | yes | design on the board: (a) bands and tight, (b) arrows with bound and width, (c) windows and live cuts, (d) sublattice, Checks: identity arrow |
| 2.3 | HyperfiniteLengthCategories §2.5 | yes | yes | design: transfer |
| 2.3 | HyperfiniteLengthCategories §4.10 | yes | yes | design: (b) plot over a probe iff legal |
| 2.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | design: (b) sums of terms tiny at a smaller scale; (c) telescoping over predicates, both forms; (e) over [n] |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | design: (a) D = 0 iff ≤; (d) modular law |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | design: (a) monotonicity of D; (b) D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | design: (c) dim and D on subobjects |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes | design: (b) leakage of subobjects |
| 2.3 | HyperfiniteLengthCategoriesPartIII §4.16 | yes | yes | design: (d) joins, ⊤ on illegal families, ⋁U ≤ W iff all U_i ≤ W |
| 2.4 | ExtractionOfGaussianFlags §2.3 | yes | yes | design on the board: (a) bands and tight, (b) arrows with bound and width, (c) windows and live cuts, (d) sublattice, Checks: identity arrow |
| 2.4 | ExtractionOfGaussianFlags §2.4 | yes | yes | design: stacks through O^I, I small at ledgerD and G |
| 2.4 | ExtractionOfGaussianFlags §2.5 | yes | yes | design: (b) equipment with ledgerD ≤ G, G < H; constants and (C2), (C4) in its Conventions |
| 2.4 | GlobalAndLocalRegisters §4.11 | yes | yes | open pull request head: programs, depth completeness for t < D, reindexing, cases, substitution; Check "Depth 0" |
| 2.4 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | design: (a) monotonicity of D; (b) D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) |
| 2.4 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | design: (c) isomorphisms keep dim, ⊓ and the order |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | design: (a) up, down, through, dim obj(through(a, b)) = D(b.lo, a.hi) |
| 2.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | design: (a) small types; (b) residue sums; (d) averages, reindexing by a bijection |
| 2.5 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | design: (b) sums of terms tiny at a smaller scale; (c) telescoping over predicates, both forms; (e) over [n] |
| 2.6 | ExtractionOfGaussianFlags §2.3 | yes | yes | design on the board: (a) bands and tight, (b) arrows with bound and width, (c) windows and live cuts, (d) sublattice, Checks: identity arrow |
| 2.6 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | design: (a) step families; (b) sums and the join formula; (c) floors; (d) d through codes |
| 2.7 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | design: (d) cuts of X + Y, shift, scale |
| 2.7 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | design: (a) step families; (b) sums and the join formula; (c) floors; (d) d through codes |
| 3.9 | GlobalAndLocalRegisters §4.11 | yes | yes | open pull request head: programs, depth completeness for t < D, reindexing, cases, substitution; Check "Depth 0" |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.16 | yes | yes | design: (d) joins, ⊤ on illegal families, ⋁U ≤ W iff all U_i ≤ W |
| 3.10 | GlobalAndLocalRegisters §4.11 | yes | yes | open pull request head: programs, depth completeness for t < D, reindexing, cases, substitution; Check "Depth 0" |
| 3.11 | ExtractionOfGaussianFlags §2.4 | yes | yes | design: stacks through O^I, I small at ledgerD and G |
| 3.11 | ExtractionOfGaussianFlags §2.5 | yes | yes | design: (b) equipment with ledgerD ≤ G, G < H; constants and (C2), (C4) in its Conventions |
| 3.11 | ExtractionOfGaussianFlags §2.7 | yes | yes | design: (c) Writes, (d) apart, bad, flag transfer, (e) Carries, with the hypotheses of 3.11(b), 5.25, 5.26(c) |
| 3.11 | GlobalAndLocalRegisters §4.11 | yes | yes | open pull request head: programs, depth completeness for t < D, reindexing, cases, substitution; Check "Depth 0" |
| 3.11 | HyperfiniteLengthCategoriesPartIV §3.11 | yes | yes | design: (a) X + Y = Y + X, 0 + X = X |
| 4.12 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | design: (d) cuts of X + Y, shift, scale |
| 4.12 | HyperfiniteLengthCategoriesPartIV §3.8 | yes | yes | design: (d) codes of sums, shifts and scalings |
| 4.12 | HyperfiniteLengthCategoriesPartIV §3.9 | yes | yes | design: joint frame of two flags |
| 4.12 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | design: (a) step families; (b) sums and the join formula; (c) floors; (d) d through codes |
| 4.12 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | design: (a) pseudometric, d of sums and scalings; mid is defined in its (b) |
| 4.13 | GlobalAndLocalRegisters §4.11 | yes | yes | open pull request head: programs, depth completeness for t < D, reindexing, cases, substitution; Check "Depth 0" |
| 4.13 | HyperfiniteLengthCategories §2.5 | yes | yes | design: transfer |
| 4.14 | GlobalAndLocalRegisters §4.11 | yes | yes | open pull request head: programs, depth completeness for t < D, reindexing, cases, substitution; Check "Depth 0" |
| 4.14 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | design: (a) ε_G; (e) attained extrema; (f) approximations and legal selections |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.10 | yes | yes | design: (b) unif(S), internal means; (d) laws |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.11 | yes | yes | design: (c) residue integrals with the junk value; (d) approximation |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | design: (a) small types; (b) residue sums; (d) averages, reindexing by a bijection |
| 4.15 | ExtractionOfGaussianFlags §2.4 | yes | yes | design: stacks through O^I, I small at ledgerD and G |
| 4.15 | ExtractionOfGaussianFlags §2.5 | yes | yes | design: (b) equipment with ledgerD ≤ G, G < H; constants and (C2), (C4) in its Conventions |
| 4.15 | GlobalAndLocalRegisters §4.11 | yes | yes | open pull request head: programs, depth completeness for t < D, reindexing, cases, substitution; Check "Depth 0" |
| 4.15 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | design: (a) ε_G; (e) attained extrema; (f) approximations and legal selections |
| 4.15 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | design: (d) cuts of X + Y, shift, scale |
| 4.15 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | design: (a) step families; (b) sums and the join formula; (c) floors; (d) d through codes |
| 4.15 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | design: (a) pseudometric, d of sums and scalings; mid is defined in its (b) |
| 5.16 | ExtractionOfGaussianFlags §2.3 | yes | yes | design on the board: (a) bands and tight, (b) arrows with bound and width, (c) windows and live cuts, (d) sublattice, Checks: identity arrow |
| 5.16 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | design: (a) R_G, val; (b) res, 0 off the moderate elements |
| 5.16 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | design: (b) lifts; (d) small types, testable |
| 5.16 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | design: (a) D = 0 iff ≤; (d) modular law |
| 5.16 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | design: (a) monotonicity of D; (b) D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) |
| 5.16 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | design: (c) dim and D on subobjects |
| 5.17 | GlobalAndLocalRegisters §4.11 | yes | yes | open pull request head: programs, depth completeness for t < D, reindexing, cases, substitution; Check "Depth 0" |
| 5.17 | HyperfiniteLengthCategories §2.5 | yes | yes | design: transfer |
| 5.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | design: (a) small types; (b) residue sums; (d) averages, reindexing by a bijection |
| 5.18 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | design: (a) R_G, val; (b) res, 0 off the moderate elements |
| 5.18 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | design: (b) lifts; (d) small types, testable |
| 5.18 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | design: (a) ε_G; (e) attained extrema; (f) approximations and legal selections |
| 5.19 | HyperfiniteLengthCategories §2.5 | yes | yes | design: transfer |
| 5.19 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | design: (a) R_G, val; (b) res, 0 off the moderate elements |
| 5.19 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | design: (b) lifts; (d) small types, testable |
| 5.20 | GlobalAndLocalRegisters §4.11 | yes | yes | open pull request head: programs, depth completeness for t < D, reindexing, cases, substitution; Check "Depth 0" |
| 5.20 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | design: (a) ε_G; (e) attained extrema; (f) approximations and legal selections |
| 5.24 | ExtractionOfGaussianFlags §2.3 | yes | yes | design on the board: (a) bands and tight, (b) arrows with bound and width, (c) windows and live cuts, (d) sublattice, Checks: identity arrow |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | design: (a) R_G, val; (b) res, 0 off the moderate elements |
| 5.24 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | design: (a) monotonicity of D; (b) D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) |
| 5.24 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | design: (a) up, down, through, dim obj(through(a, b)) = D(b.lo, a.hi) |
| 5.25 | ExtractionOfGaussianFlags §2.7 | yes | yes | design: (c) Writes, (d) apart, bad, flag transfer, (e) Carries, with the hypotheses of 3.11(b), 5.25, 5.26(c) |
| 5.26 | ExtractionOfGaussianFlags §2.3 | yes | yes | design on the board: (a) bands and tight, (b) arrows with bound and width, (c) windows and live cuts, (d) sublattice, Checks: identity arrow |
| 5.26 | ExtractionOfGaussianFlags §2.4 | yes | yes | design: stacks through O^I, I small at ledgerD and G |
| 5.26 | ExtractionOfGaussianFlags §2.5 | yes | yes | design: (b) equipment with ledgerD ≤ G, G < H; constants and (C2), (C4) in its Conventions |
| 5.26 | ExtractionOfGaussianFlags §2.7 | yes | yes | design: (c) Writes, (d) apart, bad, flag transfer, (e) Carries, with the hypotheses of 3.11(b), 5.25, 5.26(c) |
| 5.26 | GlobalAndLocalRegisters §4.11 | yes | yes | open pull request head: programs, depth completeness for t < D, reindexing, cases, substitution; Check "Depth 0" |
| 5.26 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | design: (a) step families; (b) sums and the join formula; (c) floors; (d) d through codes |

### The two mechanical checks

The dependency check, run on the README with the merge order, printed:

    depcheck: 156 roadmaps, 815 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The section check printed:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee)
    sections: 0 finding(s) against cd39e1a767dd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Not verifiable

- The seven suppliers ExtractionOfGaussianFlags and HyperfiniteLengthCategories with its Parts II, III, IV and VI have no package and no pull request: the 75 citations of them were checked against their accepted designs, whose section ids and clause letters may still move when they are packaged. The citations then follow.
- The Comparison of 2.8 names a section that HyperfiniteLengthCategoriesPartIV plans to add at the end of MatroidOptimization Layer 4. MatroidOptimization on main ends its Layer 4 at 4.6 and has no such section; only the plan in that design could be read. The README uses it as a comparison alone.
- The Lean file was not elaborated in this pass (no build is permitted here). The elaborated types the worker recorded were compared with the README; the repair of R01 changes a signature and has to be elaborated.
- Whether the consumers ExtractionOfGaussianFlagsPartIII and ExtractionOfGaussianFlagsPartIV use exactly what "Downstream consumers" says was checked only by the ids their designs cite (1.2(d), 3.11, 4.15(c)–(d), 5.26(c)), which agree.

Source independence: 18 passages compared with 2 sources (12 of OAI26TSF at its cited pages, 6 statements of OAI26lib), none shared beyond standard names and formulas; largest share OAI26lib, 26 of 42 locators; contents compared with OAI26lib (its folders DAG and Transport, 42 files) and with OAI26TSF §§13.2.1–13.2.9: independent, five layers against two folders, sections grouping one to seven files, in the order the Needs lines force.

Research link: Writes, Gossip and Carries are three inputs of the first half of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5; OpenAI, 2026, unrefereed), which the collection applies to finiteness of Tate–Shafarevich groups and to zeros and ranks of elliptic L-functions; rests on the README Summary and on OAI26TSF §13, which I read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics. Sections 1.1–5.26 and three headlines are carried by the OpenAI collection (openai/math, Lean, commit 25d68c0, files opened; unrefereed), in scope by the maintainers' decision 1. The fourth headline, 4.27 with the structure `MidpointPseudometric`, is the roadmap's own: that development does not state it and the README cites no refereed source for it. The sources' author (OpenAI) is not the pull request's author.

## Source issues

- none

## For the human reviewers

- **Scope.** The package names 4.27 as a fourth headline (README lines 10 and 40); its status line (line 424) says it is not a statement of the collection's development, and no source is cited. The design reviews recorded it as "not a headline".
- **Licence.** `MidpointPseudometric.exists_seeds_consensus` is the finite-average counterpart of the declaration consensus in XTR/DAG/Consensus.lean of openai/math (Apache-2.0 per `sources.toml`); the binder names n, r, a, b, Y, σ agree, the declaration name differs.
- **Suppliers not yet written.** Seven suppliers exist only as accepted designs on the board; the README cites them through each layer's Dependencies paragraph, the section check being unable to resolve them on Needs lines.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "46138e93524b1a33724f30d4a5d9d7b62450e335", "job": "RT-ExtractionOfGaussianFlagsPartII~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x75"} -->
