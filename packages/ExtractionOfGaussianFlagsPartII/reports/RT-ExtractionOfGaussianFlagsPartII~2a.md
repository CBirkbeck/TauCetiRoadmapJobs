<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46582#issuecomment-8097696880 -->
Red team round 2 pass a (claude) of 7cacae9

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics. Sections 1.1–5.26 and three headlines are carried by the OpenAI collection (openai/math, Lean, commit 25d68c0, nine files opened; manuscript an unrefereed preprint, venue read from its own text), which the maintainers' decision 1 covers. The fourth headline, 4.27 with the structure `MidpointPseudometric`, is the roadmap's own: that development does not state it and no refereed source is cited for it. The sources' author (OpenAI) is not the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 17 passages compared with 2 sources (the 12 locators of OAI26TSF beside the README's Comparison sentences; the statement of Gossip, the statement and route of 4.15(b), the statements of 5.26(a)–(b), the route of 3.11 and the docstring of the Lean theorem beside OAI26lib), none shared beyond standard names, formulas and the titles of paragraphs given as locators; largest share OAI26lib, 27 of 43 locators; contents compared with OAI26lib as far as its two folders DAG and Transport and the nine files opened show, and with OAI26TSF §§13.2.3 and 13.2.8: independent, five layers against two folders, each section grouping one to seven files, in the order the Needs lines force (2.3 → 2.5 → 2.6 → 2.7 → 2.8 → 3.9 → 3.10 → 3.11; 4.12 → 4.13 → 4.14 → 4.15; 5.16 → … → 5.26). The full file list of OAI26lib was not read.

**Research link:** Writes, Gossip and Carries are three inputs of the first half of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5; OpenAI, 2026, unrefereed), which the collection applies to finiteness of Tate–Shafarevich groups and to zeros and ranks of elliptic L-functions; rests on the README Summary and on OAI26TSF §13, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the fourth headline (4.27, the structure `MidpointPseudometric`) is the roadmap's own and no source, refereed or formal, states it. No finding in this round. Every finding, small correction and format note of round 1 that the repair applied is repaired at this head, and no repair introduced an error; the one note the repair disputed stays settled. The full pass was run again: the 27 sections, their routes and their 52 Checks were recomputed, the pinned declarations and the supplier sections reopened, the manuscript's twelve locators reread and nine files of the collection's Lean development opened. Accepted; one small correction and two format notes, none blocking.

## Round 1, finding by finding

| Round 1 remark | State at this head | Witness |
| --- | --- | --- |
| Pass a F01 and pass b F01 (P2): the structure restated Mathlib's `PseudoMetric` | repaired | `Suggested.lean`, the structure: "`structure MidpointPseudometric (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K] (M : Type*) extends PseudoMetric M K where`", with the two fields `μ` and `d_mid`; README 4.27: "a pseudometric d on M with values in K, in the sense of Mathlib's bundled `PseudoMetric M K`"; `PseudoMetric` and `PseudoMetric.nonneg` are in "From Mathlib" and on the Needs line of 4.27. At the pin `PseudoMetric` has the fields `toFun`, `refl'`, `symm'`, `triangle'` under `[Zero R] [Add R] [LE R]`, and `PseudoMetric.nonneg` asks `[AddCommMonoid R] [LinearOrder R] [AddLeftStrictMono R]`, which a linearly ordered field has (`Mathlib/Topology/MetricSpace/BundledFun.lean`). The elaborated type on record for the theorem at this head reads the distance as `P.toPseudoMetric` and keeps every binder. |
| Pass b F02 (P2): the docstring said that the hypothesis at any t < n forces r ≥ 0 | repaired | docstring of `MidpointPseudometric.exists_seeds_consensus`: "the hypothesis at any `t < n` and any vertex `i` forces `r ≥ 0`, and when `n = 0` or `I` is empty the conclusion asks nothing". Tested on the refuting instance: I empty, n = 1, r = −1; the sentence now claims nothing there, and the theorem holds (σ exists as S is nonempty, the conclusion is empty). |
| Pass a C01: "x ≲ y means x ≤." | repaired | Conventions, "Comparisons up to tiny errors": "for x, y ∈ R_G, x ≲ y means x ≤ y". |
| Pass a C02: the Summary called 4.27 the general form of the consensus step of Gossip | repaired | Summary, fourth headline: "the consensus step of midpoint iteration in its form for finite averages in any pseudometric space with midpoints; the residue form that Gossip uses is a statement of its own with the same route". Agrees with the Comparison of 4.27. |
| Pass a C03 and pass b C01: the Check "A common seed is no substitute" showed one bad seed only | repaired | the Check now has S = I = {1, …, 10}, n = 1, a = b = id, x₀ = 0, Y(1, i, s) = 10 for s = i and 0 otherwise. Recomputed: every average is 10/10 = 1, so r = 1 and the bound is 5; a common seed s₀ has error 10 at i = s₀; g(1, i, i) = 9·10/10 = 9 and g(1, i, s) = 10/10 = 1 for s ≠ i, so the minimiser avoids s = i and the error is 0. The title now holds. |
| Pass a C04 and pass b N01: 4.27 had no locator | repaired | status line of 4.27: "Route: that of OAI26lib, X/DAG/Consensus.lean (consensus), the collection's proof of the residue form 4.15(b)". Opened: that declaration defines g as the average distance to the other seeds, bounds its average through the propagation lemma, takes a minimising σ and ends with the triangle bound, with the factor 1 + 4·res n. |
| Pass a C05 and pass b C02: the clause Z(0, i) = x₀(i) of the conclusion held for every σ | repaired | the conclusion of 4.27 and of the Lean theorem is the bound alone; the route says "Z(0, i) = x₀(i) holds for every σ, by the hypothesis on Y(0)", and `hY₀` stays as the hypothesis the route uses for g(0, i, s) = 0. |
| Pass a N01: mid(X, Y) listed under §4.13(a) of HyperfiniteLengthCategoriesPartVI | repaired | supplier contract: "§4.13(a)–(b): … (its (a)); mid(X, Y) = scale(X + Y, 1/2) (its (b))". That section's clause (b) opens with this definition. |
| Pass a N02: the second Check of 1.2 uses 1.1(g) | repaired | Needs line of 1.2: "1.1 (for the second Check only)"; Dependencies of Layer 1: "The second Check of 1.2 alone uses 1.1(g). The first Check of 1.2 alone uses HyperfiniteLengthCategories §4.13." 1.1 needs nothing of 1.2, and the section check reports no cycle. |
| Pass b N02: signed citations on the Needs lines | not applied (disputed), settled | the reason given holds: the six suppliers concerned have no text on main or at an open head, and a signed citation of them on a Needs line cannot be resolved today. The Conventions bullet "Needs lines and Dependencies" explains the device. Not raised again. |
| Pass b N03: every CN space is an instance | repaired | Comparison of 4.27. Recomputed with p = m(x, y), q = m(x, b): (CN) at x for (x, y) gives d(p, x)² ≤ d(x, y)²/4; (CN) at b for (x, y) gives d(p, b)² ≤ (d(b, x)² + d(b, y)²)/2 − d(x, y)²/4; (CN) at p for (x, b) then gives d(p, q)² ≤ d(x, y)²/8 + (d(b, x)² + d(b, y)²)/4 − d(x, y)²/8 − d(x, b)²/4 = d(y, b)²/4. The second half, d(m(x, b), m(a, b)) ≤ d(x, a)/2, needs no symmetry of m: (CN) at m(x, b) for (a, b), with (CN) at b and at a for (x, b). ℓ¹ on ℝ²: d(0, (1/2, 1/2))² = 1 against (1 + 1)/2 − 2²/4 = 0. |

No repair introduced an error: the changed passages are the rows above, each recomputed, and the unchanged text was compared with the filed text again (below).

## C01 — The Check of 3.10 says that y(t, i) = nil "for every t", and the statement fixes y only up to t = len

In the Check "Lists of size zero" of 3.10, with m = 0, the conclusion "y(t, i) = nil for every t" follows from the recursion only for t ≤ len: y(0, i) = nil and y(t + 1, i) = merge(nil, y(t, i)) = y(t, i) for t < len. Beyond len the statement asks only that y(t, i) be ready of size n(t), and n(t) is any legal value in ZSeg(0, N) there, so y(t, i) need not be nil when N > 0. Write "for every t ≤ len", as the first Check of 3.11 does ("for t ≤ l").

## N01 — Two Checks cite a supplier section that the Dependencies of Layer 2 do not list for their section: the second Check of 2.5 uses the identity arrow of ExtractionOfGaussianFlags §2.3 (Checks), and the second Check of 2.7 uses HyperfiniteLengthCategoriesPartIV §3.11(a). A sentence like the one Layer 1 now has ("The second Check of 2.5 alone uses …") would record them.

## N02 — The first Check of 4.27 names the library declaration for the CAT(0) instance and none for the normed one; the pinned Mathlib has it as `dist_midpoint_midpoint_le` (`Mathlib/Analysis/Normed/Affine/AddTorsor.lean`), which could be named beside it.

## Verified sound

Counts: 2 declarations and 1 proved example read in `Suggested.lean`; 27 sections read in the README with every clause, route and Check; 52 Checks recomputed; 12 locators into OAI26TSF reread at their pages; 9 files of OAI26lib opened (declarations checked in them: consensus, mid_dist, d_via, Gossip, Vertical.gossip, Equipped.gossip, chart, carry, Equipped.carries, iter_mod, Equipped.writes); 86 supplier citations checked (table below); 19 comparison citations checked; 8 pinned declarations opened.

**Headlines.** Exact prefix sums and Writes (3.11), Gossip (4.15(c)–(d)), Carries (5.26(c)), consensus in a midpoint pseudometric (4.27). The first three are not statable at the pins: length categories at a scale, flags, legal families, vertical arrows, stacks, equipment and depth completeness are in neither pinned library, and the module docstring names each of the three with the carriers it lacks. The fourth is stated. Nothing in the file is padding by the one-tactic probe: the theorem needs an induction on t, an exchange of two averages and a choice of minimisers; the `example` is a proved inhabitant on ℝ.

**Declarations of `Suggested.lean` and the README's statement of each.**

| declaration | context | Lean side | README side | result |
| --- | --- | --- | --- | --- |
| `MidpointPseudometric` (structure) | no section variable; binders `(K) [Field K] [LinearOrder K] [IsStrictOrderedRing K] (M)`; parent `PseudoMetric M K` | fields `toFun`, `refl'`, `symm'`, `triangle'` of the parent, `μ : M → M → M`, `d_mid : ∀ x y a b, toFun (μ x y) (μ a b) ≤ (toFun x a + toFun y b) / 2` | 4.27: a `PseudoMetric M K` with μ : M × M → M and d(μ(x, y), μ(a, b)) ≤ (d(x, a) + d(y, b))/2, K a linearly ordered field | equal; ℝ with the absolute value and (x + y)/2 satisfies it (|(x − a) + (y − b)|/2), μ(x, y) = x + y fails it at x = 1, y = a = b = 0 (1 against 1/2), a constant μ satisfies it (0 ≤ …), as the Checks say |
| `MidpointPseudometric.exists_seeds_consensus` (theorem) | every binder in the signature: `P`, `{S} [Fintype S] [Nonempty S]`, `{I}`, `n : ℕ`, `r : K`, `a b`, `x₀`, `Y`, `hY₀`, `hY`; none lost in the elaborated type on record | `hY`: for t < n and i, `(∑ s, d (Y (t+1) i s) (μ (Y t (a t i) s) (Y t (b t i) s))) / Fintype.card S ≤ r`; conclusion `∃ σ, ∀ t < n, ∀ i, d (Y (t+1) i (σ (t+1) i)) (μ (Y t (a t i) (σ t (a t i))) (Y t (b t i) (σ t (b t i)))) ≤ (1 + 4 * n) * r` | 4.27, Consensus: the same hypothesis with avg the uniform average over the finite nonempty S, the same conclusion for Z(t, i) = Y(t, i, σ(t, i)) | equal and true as typed: the card is positive in a field of characteristic 0; with G(t) = sup_i avg_s g(t, i, s): G(0) = 0, G(t + 1) ≤ 2r + G(t), so G(t) ≤ 2t·r; error at (t, i) ≤ 2(t + 1)r + r + 2t·r = (4t + 3)r ≤ (4n − 1)r ≤ (1 + 4n)r; n = 0 or I empty: empty conclusion; I nonempty, n ≥ 1: `hY` gives r ≥ 0 |

**Pinned declarations.** `PseudoMetric` and `PseudoMetric.nonneg` (`Mathlib/Topology/MetricSpace/BundledFun.lean`), `Finite.exists_min` (`Mathlib/Data/Fintype/Lattice.lean`), `Finset.sum_comm` (the additive form of `Finset.prod_comm`, `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`), `Real.log_le_sub_one_of_pos` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`), `TauCeti.IsSubmodular.isSublattice_minimizers` (`TauCeti/Order/Lattice/Submodular.lean`, under `AddLeftMono`, `AddRightMono`, `AddLeftReflectLE`, `AddRightReflectLE`, as the contract says), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`: dist(γ t, σ t) ≤ (1 − t)·dist(x, x′) + t·dist(y, y′) for t ∈ [0, 1], so t = 1/2 is the midpoint inequality), `dist_midpoint_midpoint_le` (N02). Neither library has a structure of a pseudometric with a midpoint map nor a statement of the form of 4.27 (searched by object: `PseudoMetric`, midpoint inequalities, the near-matches on record).

**Adversarial pass, one row per statement.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(g) | indices 0, 100, 509999900, K − 1, K, K + 1; 600M, 680M, 685M | Slack_680M ≤ Slack_0 = Q_K; Cloud_685M^c = exp(c·Slack_685M) < exp(Slack_680M); Slack_680M² ≤ Slack_600M from 2·log Slack_680M < log Slack_600M; Q_0·Q_509999900^n ≤ Q_(K−1)^(n+1) < Slack_680M; 2^21 ≥ 2·10^6 in (e); Cloud_0 = exp(Q_K) > exp(Q_K^c) + 1 | holds; the supplier defines Q_i for every standard i, so Q_(K+1) exists | none |
| 1.2(a)–(d) and Checks | indicator of the nonstandard numbers; f(i) = res_H(min(i, n)/n), n = ⌈v(H)⌉; f(t) = res(min(t, n))·r | steps 0 and total 1 (not legal: an internal approximation would cut out the standard numbers); steps res_H(1/n) and total 1 (n not G-moderate); equality in (d) | holds | none |
| 2.3(a)–(d) | pair(⊤, ⊥); empty I; identity arrow | (⊥, ⊥); join = (⊥, ⊥), above south only if south = (⊥, ⊥); toll = slack, tight = diagonal | holds; D(a ⊔ b, w) = D(a, w) for b ≤ w from the supplier's identity | none |
| 2.4(a)–(c) | new south l, north u = l ⊔ u′ | pass′(l) = e(down(s.lo)) = ⊥, pass′(u) = ⊤; lift (x_i ⊓ u) ⊔ l has pass (up(e⁻¹y_i) ⊓ s.hi) ⊔ s.lo = up(e⁻¹y_i); tight sectors between two tight sectors of [l, u] are the same for v and v′, so live cuts agree | holds | none |
| 2.5(a)–(c) and Checks | nil; identity arrow, x(N + 1) = (⊥, ⊤) | bill(nil, i) = res_H(min(i, N))·toll(south); bill(x, N + 1) = 0 with slack x(N + 1) = dim V | holds; n ≤ N needed | none |
| 2.6(a)–(e) and Checks | n = N = 1; nil at (0, 0); shifted convention | form(1, z)(1) = (z_1 ⊓ north) ⊔ south; cuts ⊤ at 0, ⊥ at 1; const_(−1) | holds | none |
| 2.7(a)–(b) and Checks | x reading const_1; m = 0 | merge(x, x)(k) = x(k) ⊔ x(k − 1) = x(k − 1): const_2 at (2, 0); weave_0(k) = north ⊓ y(k) = y(k) | holds | none |
| 2.8 | F(t + 1) − F(t); F(0); k = j + 1 + n | toll(a ⊔ c) + toll(a ⊓ c) − toll a − toll c; toll(x(j + 1) ⊓ north); c(k + 1) = south and a(k) = south | holds | none |
| 3.9(a)–(c) and Checks | table (⊤ at off, ⊥ at on); d = 0 | pair(⊤, ⊥) = (⊥, ⊥); only y(0) = x | holds | none |
| 3.10 and Check | m = 0; t > len | merge(nil, z) = z, nil for t ≤ len; beyond len only "ready of size n(t)" | statement holds; the Check overreaches | C01 |
| 3.11(a)–(b) and Checks | l = 0; F = const_r | X(i, 0) = 0; offsets −a(t) − r = −a(t + 1), sizes n(t) + 2r = n(t + 1); X(i, t) = const_(tr), on [−a(t), a(t)] | holds | none |
| 4.12(a)–(c) and Check | b = 0, 1; x = nil, y reading const_1 | {2j + 2 − b, 2j + 1 + b} = {2j + 1, 2j + 2}; y(2k) north iff k ≤ 0, y(2k − 1) north iff k ≤ 1; distances √(dim O)/2 | holds | none |
| 4.13(a)–(c) and Checks | n = 2; n = 0 | keep_1(1, 1) = (1, 0), keep_0(flip_0(1, 0)) = (0, 0) = keep_0(1, 0); y(t + 1, i, s) = run(t + 1)(i, keep_(t+1) s) unfolds to the recursion by keep_t ∘ keep_(t+1) = keep_t and bit(keep_(t+1) s, t) = bit(s, t) | holds | none |
| 4.14(a)–(c) and Checks | S = [2], f = (1, −1); f constant in s | average 0, ok forced everywhere, f(i, 0) = 1; ok true | holds; f ≥ 0 needed | none |
| 4.15(a)–(d) and Checks | X = A = B = const_0, Y = const_2; one seed; n = 0; dim O = 0 | √(dim O) on both sides; factor 1; constant family; s = r = 0, m = 1 | holds; the collection's consensus and Gossip have these hypotheses and the factor 1 + 4·res n | none |
| 4.27 and Checks | n = 0; I empty with r = −1; one seed; ten seeds and ten vertices; μ = sum; μ constant; CN spaces; ℓ¹ | as in the tables above; factor 1 in place of 1/2 gives G(t) ≤ (2^(t+1) − 2)·r | holds | none |
| 5.16(a)–(c) and Checks | identity arrow, h = (u, u), l = (w, w); arguments exchanged; dim O = 0 | raw = dim u − dim(u ⊓ w), mass difference (dim u − dim w)/dim O, equal exactly when w ≤ u; 0 for w < u; every mass 0 | holds | none |
| 5.17(a)–(d) and Checks | code counts; the forest recursion | 2·(2^(2^(d+1) − 1)·J^(2^d))² = 2^(2^(d+2) − 1)·J^(2^(d+1)): 8 at d = 1, 2^63·J^32 at d = 5; y(t + 1, (j, u)) = trim(f(c)(y(t, (j, w)))) | holds | none |
| 5.18(a)–(c) and Checks | cut on tiles, on nodes; depth 5, depth 8 | cut ∈ [−η, η] on tiles, ≥ −η on nodes; 32/1000 ≤ 1/4, 256/1000 > 1/4, 16/1000 < 1 | holds | none |
| 5.19(a)–(c) and Checks | x = 0, 1/1000, 2, 5, −3; time = iterCap | tariff 0, 4999·10⁻⁶, 6, 0 in units of fineRate; logF(−3) = 0; nodeBill = fineRate; 10^6·log Q_(K+1) < Q_0/2 gives load < fineRate/10000 | holds | none |
| 5.20 and Check | the roots; the minimiser | p = q = 0, score = load(flow(north, south)) < fineRate/10000; then fineRate·p_i < fineRate/10000, κ(y(i)) ≤ p_i, μ(i) = mass | holds | none |
| 5.21(a)–(c) and Checks | tariff identity; the three bounds | fineRate·(y − x)·((5 − 2x) − (5 − x − y)) = fineRate·(y − x)²; 0.999 − 0.001 = 0.998 | holds | none |
| 5.22 and Check | sum of (i)–(iv); three lines of a plane | left side leaves A(1 − m(a ⊔ b ⊔ c)) + B·m(a ⊓ b) + B·m((a ⊔ b) ⊓ c) + 6·rent; depths 3, 4, 5 stay within the range of the submodularity and of the bounds; masses 0 + 1/2 + 1 = 3/2 | holds | none |
| 5.23(a)–(c) and Check | F = 1/2, F = 0.998 | coef 3 and 2.002…; coef·B ≤ 15·fineRate ≤ 100·fineRate = res(Q_0); Qfee(l ⊔ a) − Qfee(l) ≤ Qfee(a) − Qfee(l ⊓ a) ≤ mass a | holds | none |
| 5.24(a)–(d) and Check | image at south and north; the variant (h ⊔ x).lo; the witness of liveness | up = l.hi and h.lo ⊔ l.hi; ⊤ at south; ((h ⊓ x) ⊔ l).lo ⊔ l.hi = up(image x), which is the supplier's definition of a live cut | holds | none |
| 5.25(a)–(d) and Checks | x = 1, y = −1, z = 1; two lines; the triple a, a′, south | 0 against 1; apart 0 and 2; mass((a ⊔ a′) ⊓ south) = 0 and image(south) = ⊥ | holds; apart and bad as the supplier defines them | none |
| 5.26(a)–(c) and Check | I empty; a = −r, n = 2r | tiles south and north; x(i)(0) = north, x(i)(n + 1) = south; the collection's chart, carry and Equipped.carries have these hypotheses | holds | none |

**Supplier citations.** ExtractionOfGaussianFlags and HyperfiniteLengthCategories with its Parts II, III, IV and VI are earlier in the merge order and exist as accepted designs on the board (unchanged since round 1); GlobalAndLocalRegisters at its open head. The Needs lines cite GlobalAndLocalRegisters §4.11 directly and the others through each layer's Dependencies; both are listed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExtractionOfGaussianFlags §2.5 | yes | yes | design, reread: (b) equipment (ledgerD ≤ G, G < H, arrow at ledgerD onto O^I from an object depth complete at iterCap, windows in P); constants and (C2), (C4) in its Conventions |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | design, reread: (b) scales, v; (c) the order; (d) moderate and tiny |
| 1.1 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | design, reread: (b) lifts; (d) small types |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | design, reread: (b) Q_i for every standard i, increasing; (c) QS_i; (d) Slack_i, Cloud_i = exp(Slack_i), decreasing gaps; Check on Cloud_0 |
| 1.2 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | design, reread: (b) lifts; (d) small types |
| 1.2 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | design, reread: (a) ε_G; (e) attained extrema over a nonempty testable type; (f) legal selections |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | design, reread: (a) small types; (b) residue sums; (d) averages |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | design, reread: (b) sums of terms tiny at a smaller scale; (c) telescoping over predicates; (e) over [n] |
| 1.2 (Check) | HyperfiniteLengthCategories §4.13 | yes | yes | design: countable saturation, overspill; used by the first Check of 1.2 only |
| 2.3 | ExtractionOfGaussianFlags §2.3 | yes | yes | accepted design on the board, reread: (a) bands and tight sectors, (b) arrows with the unit and the width bound, (c) windows and live cuts, (d) sublattice; Check: the identity arrow |
| 2.3 | HyperfiniteLengthCategories §2.5 | yes | yes | design: transfer and the quotation ★ |
| 2.3 | HyperfiniteLengthCategories §4.10 | yes | yes | design, reread: (b) a family over a probe is a plot exactly when it is legal |
| 2.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | design, reread: (b) sums of terms tiny at a smaller scale; (c) telescoping over predicates; (e) over [n] |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | design, reread: (a) D = 0 exactly when ≤; (d) the modular law, D(U, V) = dim(U ⊔ V) − dim V |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | design, reread: (a) monotonicity of D; (b) D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | design, reread: (c) dim and D on subobjects, D(U, V) = dim U − dim(U ⊓ V) |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes | design, reread: (b) D on subobjects satisfies §2.8(a)–(c) |
| 2.3 | HyperfiniteLengthCategoriesPartIII §4.16 | yes | yes | design, reread: (d) joins, ⊤ on illegal families, ⋁U ≤ W exactly when every U_i ≤ W |
| 2.4 | ExtractionOfGaussianFlags §2.3 | yes | yes | accepted design on the board, reread: (a) bands and tight sectors, (b) arrows with the unit and the width bound, (c) windows and live cuts, (d) sublattice; Check: the identity arrow |
| 2.4 | ExtractionOfGaussianFlags §2.4 | yes | yes | design, reread: W is a stack if obj(s) ≅ W for a sector s of O^I, I small at ledgerD and at G |
| 2.4 | ExtractionOfGaussianFlags §2.5 | yes | yes | design, reread: (b) equipment (ledgerD ≤ G, G < H, arrow at ledgerD onto O^I from an object depth complete at iterCap, windows in P); constants and (C2), (C4) in its Conventions |
| 2.4 | GlobalAndLocalRegisters §4.11 | yes | yes | open head, reread: programs (reads, constants, ⊓, ⊔, small joins), depth completeness for t < D, legality, reindexing, cases, substitution; Check "Depth 0" |
| 2.4 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | design, reread: (a) monotonicity of D; (b) D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) |
| 2.4 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | design, reread: (c) isomorphisms keep dim, D, ⊓ and the order |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | design, reread: (a) up, down, up(down U) = (U ⊓ hi) ⊔ lo, through |
| 2.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | design, reread: (a) small types; (b) residue sums; (d) averages |
| 2.5 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | design, reread: (b) sums of terms tiny at a smaller scale; (c) telescoping over predicates; (e) over [n] |
| 2.6 | ExtractionOfGaussianFlags §2.3 | yes | yes | accepted design on the board, reread: (a) bands and tight sectors, (b) arrows with the unit and the width bound, (c) windows and live cuts, (d) sublattice; Check: the identity arrow |
| 2.6 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | design, reread: (a) step families; (b) sums and the join formula; (c) floors; (d) d through codes, d(floor X, X)² ≤ dim V |
| 2.7 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | design, reread: (d) X + Y, shift, scale and their cuts |
| 2.7 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | design, reread: (a) step families; (b) sums and the join formula; (c) floors; (d) d through codes, d(floor X, X)² ≤ dim V |
| 3.9 | GlobalAndLocalRegisters §4.11 | yes | yes | open head, reread: programs (reads, constants, ⊓, ⊔, small joins), depth completeness for t < D, legality, reindexing, cases, substitution; Check "Depth 0" |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.16 | yes | yes | design, reread: (d) joins, ⊤ on illegal families, ⋁U ≤ W exactly when every U_i ≤ W |
| 3.10 | GlobalAndLocalRegisters §4.11 | yes | yes | open head, reread: programs (reads, constants, ⊓, ⊔, small joins), depth completeness for t < D, legality, reindexing, cases, substitution; Check "Depth 0" |
| 3.11 | ExtractionOfGaussianFlags §2.4 | yes | yes | design, reread: W is a stack if obj(s) ≅ W for a sector s of O^I, I small at ledgerD and at G |
| 3.11 | ExtractionOfGaussianFlags §2.5 | yes | yes | design, reread: (b) equipment (ledgerD ≤ G, G < H, arrow at ledgerD onto O^I from an object depth complete at iterCap, windows in P); constants and (C2), (C4) in its Conventions |
| 3.11 | ExtractionOfGaussianFlags §2.7 | yes | yes | design, reread: (c) Writes, (d) apart, bad, literals, flag transfer, (e) Carries for locPrice ≤ T ≤ locTier; same hypotheses as 3.11(b), 5.25(c), 5.26(c) |
| 3.11 | GlobalAndLocalRegisters §4.11 | yes | yes | open head, reread: programs (reads, constants, ⊓, ⊔, small joins), depth completeness for t < D, legality, reindexing, cases, substitution; Check "Depth 0" |
| 3.11 | HyperfiniteLengthCategoriesPartIV §3.11 | yes | yes | design, reread: (a) X + Y = Y + X, 0 + X = X |
| 4.12 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | design, reread: (d) X + Y, shift, scale and their cuts |
| 4.12 | HyperfiniteLengthCategoriesPartIV §3.8 | yes | yes | design, reread: (d) codes of sums, rescorings |
| 4.12 | HyperfiniteLengthCategoriesPartIV §3.9 | yes | yes | design, reread: joint frame of two flags |
| 4.12 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | design, reread: (a) step families; (b) sums and the join formula; (c) floors; (d) d through codes, d(floor X, X)² ≤ dim V |
| 4.12 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | design, reread: (a) pseudometric, d of sums and scalings; (b) mid = scale(X + Y, 1/2) |
| 4.13 | GlobalAndLocalRegisters §4.11 | yes | yes | open head, reread: programs (reads, constants, ⊓, ⊔, small joins), depth completeness for t < D, legality, reindexing, cases, substitution; Check "Depth 0" |
| 4.13 | HyperfiniteLengthCategories §2.5 | yes | yes | design: transfer and the quotation ★ |
| 4.14 | GlobalAndLocalRegisters §4.11 | yes | yes | open head, reread: programs (reads, constants, ⊓, ⊔, small joins), depth completeness for t < D, legality, reindexing, cases, substitution; Check "Depth 0" |
| 4.14 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | design, reread: (a) ε_G; (e) attained extrema over a nonempty testable type; (f) legal selections |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.10 | yes | yes | design, reread: (b) internal measures; (d) laws of the internal mean |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.11 | yes | yes | design, reread: (c) residue integrals; (d) approximation |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | design, reread: (a) small types; (b) residue sums; (d) averages |
| 4.15 | ExtractionOfGaussianFlags §2.4 | yes | yes | design, reread: W is a stack if obj(s) ≅ W for a sector s of O^I, I small at ledgerD and at G |
| 4.15 | ExtractionOfGaussianFlags §2.5 | yes | yes | design, reread: (b) equipment (ledgerD ≤ G, G < H, arrow at ledgerD onto O^I from an object depth complete at iterCap, windows in P); constants and (C2), (C4) in its Conventions |
| 4.15 | GlobalAndLocalRegisters §4.11 | yes | yes | open head, reread: programs (reads, constants, ⊓, ⊔, small joins), depth completeness for t < D, legality, reindexing, cases, substitution; Check "Depth 0" |
| 4.15 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | design, reread: (a) ε_G; (e) attained extrema over a nonempty testable type; (f) legal selections |
| 4.15 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | design, reread: (d) X + Y, shift, scale and their cuts |
| 4.15 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | design, reread: (a) step families; (b) sums and the join formula; (c) floors; (d) d through codes, d(floor X, X)² ≤ dim V |
| 4.15 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | design, reread: (a) pseudometric, d of sums and scalings; (b) mid = scale(X + Y, 1/2) |
| 5.16 | ExtractionOfGaussianFlags §2.3 | yes | yes | accepted design on the board, reread: (a) bands and tight sectors, (b) arrows with the unit and the width bound, (c) windows and live cuts, (d) sublattice; Check: the identity arrow |
| 5.16 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | design, reread: (a) R_G and val; (b) res |
| 5.16 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | design, reread: (b) lifts; (d) small types |
| 5.16 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | design, reread: (a) D = 0 exactly when ≤; (d) the modular law, D(U, V) = dim(U ⊔ V) − dim V |
| 5.16 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | design, reread: (a) monotonicity of D; (b) D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) |
| 5.16 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | design, reread: (c) dim and D on subobjects, D(U, V) = dim U − dim(U ⊓ V) |
| 5.17 | GlobalAndLocalRegisters §4.11 | yes | yes | open head, reread: programs (reads, constants, ⊓, ⊔, small joins), depth completeness for t < D, legality, reindexing, cases, substitution; Check "Depth 0" |
| 5.17 | HyperfiniteLengthCategories §2.5 | yes | yes | design: transfer and the quotation ★ |
| 5.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | design, reread: (a) small types; (b) residue sums; (d) averages |
| 5.18 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | design, reread: (a) R_G and val; (b) res |
| 5.18 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | design, reread: (b) lifts; (d) small types |
| 5.18 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | design, reread: (a) ε_G; (e) attained extrema over a nonempty testable type; (f) legal selections |
| 5.19 | HyperfiniteLengthCategories §2.5 | yes | yes | design: transfer and the quotation ★ |
| 5.19 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | design, reread: (a) R_G and val; (b) res |
| 5.19 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | design, reread: (b) lifts; (d) small types |
| 5.20 | GlobalAndLocalRegisters §4.11 | yes | yes | open head, reread: programs (reads, constants, ⊓, ⊔, small joins), depth completeness for t < D, legality, reindexing, cases, substitution; Check "Depth 0" |
| 5.20 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | design, reread: (a) ε_G; (e) attained extrema over a nonempty testable type; (f) legal selections |
| 5.24 | ExtractionOfGaussianFlags §2.3 | yes | yes | accepted design on the board, reread: (a) bands and tight sectors, (b) arrows with the unit and the width bound, (c) windows and live cuts, (d) sublattice; Check: the identity arrow |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | design, reread: (a) R_G and val; (b) res |
| 5.24 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | design, reread: (a) monotonicity of D; (b) D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) |
| 5.24 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | design, reread: (a) up, down, up(down U) = (U ⊓ hi) ⊔ lo, through |
| 5.25 | ExtractionOfGaussianFlags §2.7 | yes | yes | design, reread: (c) Writes, (d) apart, bad, literals, flag transfer, (e) Carries for locPrice ≤ T ≤ locTier; same hypotheses as 3.11(b), 5.25(c), 5.26(c) |
| 5.26 | ExtractionOfGaussianFlags §2.3 | yes | yes | accepted design on the board, reread: (a) bands and tight sectors, (b) arrows with the unit and the width bound, (c) windows and live cuts, (d) sublattice; Check: the identity arrow |
| 5.26 | ExtractionOfGaussianFlags §2.4 | yes | yes | design, reread: W is a stack if obj(s) ≅ W for a sector s of O^I, I small at ledgerD and at G |
| 5.26 | ExtractionOfGaussianFlags §2.5 | yes | yes | design, reread: (b) equipment (ledgerD ≤ G, G < H, arrow at ledgerD onto O^I from an object depth complete at iterCap, windows in P); constants and (C2), (C4) in its Conventions |
| 5.26 | ExtractionOfGaussianFlags §2.7 | yes | yes | design, reread: (c) Writes, (d) apart, bad, literals, flag transfer, (e) Carries for locPrice ≤ T ≤ locTier; same hypotheses as 3.11(b), 5.25(c), 5.26(c) |
| 5.26 | GlobalAndLocalRegisters §4.11 | yes | yes | open head, reread: programs (reads, constants, ⊓, ⊔, small joins), depth completeness for t < D, legality, reindexing, cases, substitution; Check "Depth 0" |
| 5.26 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | design, reread: (a) step families; (b) sums and the join formula; (c) floors; (d) d through codes, d(floor X, X)² ≤ dim V |

**Comparison citations (compared, never used).** GraphConnectivityAndFlows §4.1 and CATZeroSpaces §2.1 on main (the two Tau Ceti declarations are named there); MetricPoincareInequalities §§2.4, 2.4(a) and 2.7(d) and SamplingFromExpandingNets §§2.14(a), 2.15(a) and 2.15(d) at their open heads; HyperfiniteLengthCategoriesPartVI §§2.6(d) (which has d(seg(X, Y, t), seg(Z, W, t)) ≤ (1 − t)·d(X, Z) + t·d(Y, W)), 4.13(b)–(d), 4.14(d) and 4.15, HyperfiniteLengthCategoriesPartIV §§1.4(a), 1.4(e), 3.8 and 3.10, HyperfiniteLengthCategoriesPartIII §2.22(c) and the proposition "ready" of HyperfiniteLengthCategoriesPartV in their designs. Each exists and says what the README says of it; all are on main or earlier in the merge order.

**Dependency check.** Output:

    depcheck: 157 roadmaps, 818 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check.** Output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee)
    sections: 0 finding(s) against ff0299a506ce (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Needs lines against routes.** For each of the 27 sections the own sections its route and statement use were set beside its Needs line, and the supplier sections its route cites beside its entry in the layer's Dependencies: every use is listed (the two Check-only uses of N01 aside), no section needs a later one, and 4.27 needs Mathlib alone. The supplier lists in the Dependencies are signed throughout (`Name §§a, b and c`).

**Ownership.** No roadmap on main and no open roadmap pull request states a midpoint pseudometric or a choice of seeds for consensus (search of the roadmaps for the structure, the theorem and "midpoint pseudometric": no match). ArithmeticTensorPricesPartII has a target called Busemann convexity for its wire pseudometrics, a statement about one geometry and not a structure with a midpoint map; MetricPoincareInequalities owns CN spaces (`IsCNMidpoint` in its Lean file), which the Comparison of 4.27 relates correctly. The two declarations of `Suggested.lean` share a fully qualified name with no declaration of a readable roadmap. The consumers ExtractionOfGaussianFlagsPartIII and ExtractionOfGaussianFlagsPartIV cite §§1.2(d), 3.11, 4.15(c)–(d) and 5.26(c) of this roadmap in their designs, all of which exist with those subjects.

**Sources.** OAI26TSF: §13 begins on p. 348 (OAI26TSF line 17357), Theorem 13.5 on p. 350 (line 17455), Definition 13.6 on p. 351 (line 17500), §13.2.3 on p. 356 (line 17761) with the one fair coin for all vertices (line 17773) and the common history (line 17777), the paragraph on repeated midpoint averages on p. 358 (line 17846) with the replacement by the zero-score flag (line 17861), §13.2.8 and Definition 13.15 on p. 375 (lines 18703 and 18712), the paragraphs on direct decompositions (p. 375, line 18728), on the two endpoints (pp. 375–376, line 18737; the invertibility of 2 at line 18755), on the potential (p. 376, line 18769; the bound 100 at line 18774, the potential at line 18779, the running minimum at line 18789) and on the two lengths (p. 377, line 18800; the factor 2C·log d at line 18808). Each supports what the README's Comparison says of it. OAI26lib: the nine files opened contain no `sorry`, `axiom` or `native_decide`, and the declarations named above have the hypotheses and conclusions of 3.11, 4.15(a)–(d) and 5.26(a)–(c); testable types are internally finite by the supplier's definition (HyperfiniteLengthCategories §3.8(b)), so the collection's hypothesis that the seed type is internally finite is contained in "testable" in 4.14(a) and 4.15(b).

**Policy.** The pull request changes only the package folder; `additions.json` is empty, the plan declares no addition, and no supplier is changed. No gap, no "must provide", no pull-request number, no process narrative, no `lemma`, no `set_option`, no machine path and no line number of a source in the README, the Lean file or the manifest.

Filed text: 26 sections compared; departures: none

(Compared again section by section with the filed text, board issue 42164. Sections 1–26 are carried as 1.1–5.26 with every clause, hypothesis and constant; the statuses are carried as filed and the nine files opened bear them out; the filed citation of GraphConnectivityAndFlows §4.1 in section 3 stands as the Comparison of 2.3, and the closure of tight sectors is cited from its owner, ExtractionOfGaussianFlags §2.3(d); the end goal of the filed text opens the Summary. The repairs of round 1 touched one filed convention, restoring it, and one Needs line. Beyond the filed text: the clause 3.11(a), the section 4.27 with its Lean statement, and the Checks.)

## Not verifiable

- The other 33 files of OAI26lib named on the Locator lines were not opened in this pass; the nine opened are X/DAG/{Writes, Consensus, Gossip, Trim, Mean}.lean and X/Transport/{Cargo, Minimum, Network, Potential}.lean. The statement that all 42 files hold no `sorry`, `axiom` or `native_decide` was checked on these nine only. The folder listing of the repository was not read.
- ExtractionOfGaussianFlags and HyperfiniteLengthCategories with its Parts II, III, IV and VI have no text on main and no open pull request; their sections were read in the accepted designs on the board, whose ids and clause letters may move when they are written out. The citations then follow.
- The Comparison of 2.8 names the section on the Lovász extension along chains that HyperfiniteLengthCategoriesPartIV plans to add at the end of MatroidOptimization Layer 4. MatroidOptimization on main ends that layer at 4.6; only the plan in that design could be read. The README compares and does not use it.
- `Suggested.lean` was not elaborated in this pass (no Lean is run here); the elaborated types on record for this head were compared with the README.

Source independence: 17 passages compared with 2 sources (the 12 locators of OAI26TSF beside the README's Comparison sentences; the statement of Gossip, the statement and route of 4.15(b), the statements of 5.26(a)–(b), the route of 3.11 and the docstring of the Lean theorem beside OAI26lib), none shared beyond standard names, formulas and the titles of paragraphs given as locators; largest share OAI26lib, 27 of 43 locators; contents compared with OAI26lib as far as its two folders DAG and Transport and the nine files opened show, and with OAI26TSF §§13.2.3 and 13.2.8: independent, five layers against two folders, each section grouping one to seven files, in the order the Needs lines force (2.3 → 2.5 → 2.6 → 2.7 → 2.8 → 3.9 → 3.10 → 3.11; 4.12 → 4.13 → 4.14 → 4.15; 5.16 → … → 5.26). The full file list of OAI26lib was not read.

Research link: Writes, Gossip and Carries are three inputs of the first half of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5; OpenAI, 2026, unrefereed), which the collection applies to finiteness of Tate–Shafarevich groups and to zeros and ranks of elliptic L-functions; rests on the README Summary and on OAI26TSF §13, which I read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics. Sections 1.1–5.26 and three headlines are carried by the OpenAI collection (openai/math, Lean, commit 25d68c0, nine files opened; manuscript an unrefereed preprint, venue read from its own text), which the maintainers' decision 1 covers. The fourth headline, 4.27 with the structure `MidpointPseudometric`, is the roadmap's own: that development does not state it and no refereed source is cited for it. The sources' author (OpenAI) is not the pull request's author.

## Source issues

- none

## For the human reviewers

- **Scope.** 4.27 and `MidpointPseudometric.exists_seeds_consensus`, the only Lean statement, are named as a fourth headline (README Summary and Conventions, "Formal statements"); the status line of 4.27 says it is not a statement of the collection's development, and no source states it.
- **Licence.** `MidpointPseudometric.exists_seeds_consensus` is the finite-average counterpart of the declaration consensus in XTR/DAG/Consensus.lean of openai/math (Apache-2.0 per `sources.toml`); the binder names n, r, a, b, Y, σ agree, the declaration name and carriers differ.
- **Not tested.** OAI26lib has the largest share of the locators (27 of 43); nine of its 42 named files were opened, so wording and arrangement were compared with those nine and with the folder names only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7cacae9934c2571337f0f69c61fa4d3b4c6c2c96", "job": "RT-ExtractionOfGaussianFlagsPartII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x67"} -->
