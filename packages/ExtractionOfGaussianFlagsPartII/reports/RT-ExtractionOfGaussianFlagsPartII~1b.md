<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46582#issuecomment-8095985759 -->
Red team round 1 pass b (claude) of 46138e9

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The fourth headline, 4.27, and its notion, the midpoint pseudometric, are the roadmap's own ("written here"), stated in no refereed source and in neither formal development. The other headlines (3.11, 4.15, 5.26) and all central notions are carried by the OpenAI collection's Lean development (openai/math, unrefereed; venue read from the manuscript's own text and the manifest), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers. Field: mathematics. No cited author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 17 passages compared with 2 sources (the 12 locators of OAI26TSF and five further passages: the routes of 3.11, 4.14(a), 5.18(b), 5.20 and the docstring of the theorem), none shared beyond the titles of paragraphs quoted as locators; largest share OAI26lib, 26 of 41 locators; contents compared with OAI26lib only through X/DAG/Writes.lean, the one file of it available to this pass: the route of 3.11 follows the steps of that proof in the roadmap's own words; the order of the sections is forced by the Needs lines (2.3 → 2.5 → 2.6 → 2.7 → 2.8 → 3.9 → 3.10 → 3.11; 4.12 → 4.13 → 4.14 → 4.15; 5.16 → … → 5.26). The folder listing of OAI26lib could not be read.

**Research link:** Writes, Gossip and Carries are three ingredients of the first half of the extraction theorem for Gaussian flags, the manuscript's Theorem 13.5 (OpenAI, 2026), which the collection applies towards its statements on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups; README Summary and OAI26TSF §13.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The structure `MidpointPseudometric` declares again, field for field, the pseudometric with values in an ordered additive structure that the pinned Mathlib already has as `PseudoMetric X R`.

   An implementer who builds 4.27 as written adds a second carrier for an object the library owns, and none of the library's lemmas on it (nonnegativity, the order and suprema of pseudometrics, coercion to a function) applies to the new one; the README then proves d ≥ 0 by hand in its route, which the library has. Mathlib's `PseudoMetric` (`Mathlib/Topology/MetricSpace/BundledFun.lean`) is a structure over any `R` with `Zero`, `Add` and `LE`, with the fields `toFun : X → X → R`, `refl'` (zero on the diagonal), `symm'` and `triangle'`: these are exactly `d`, `d_self`, `d_comm` and `d_triangle` of `Suggested.lean` (lines 60–68) and the first sentence of the definition in 4.27 (README line 406). The same file has `PseudoMetric.nonneg`. The pinned Tau Ceti already builds on it in this way: `TauCeti.LambdaMetric` (`TauCeti/GroupTheory/LambdaTree/Basic.lean`) is declared as `extends PseudoMetric X Λ` with one further field. The sentence of the Conventions that the Lean file needs "the one structure" (README line 40) and the supplier contracts (README lines 703–707), which list no pseudometric, are therefore incomplete.

   The smallest repair keeps the name, the midpoint map and the theorem: declare `structure MidpointPseudometric (K) … (M) extends PseudoMetric M K` with the two fields `μ` and `d_mid` (stated with the coercion of `PseudoMetric` to a function), import `Mathlib.Topology.MetricSpace.BundledFun`, write `P x y` (or `P.toPseudoMetric x y`) for the distance in `exists_seeds_consensus`, and build the real-line `example` with `toFun`, `refl'`, `symm'`, `triangle'`, `μ`, `d_mid`. In the README, 4.27 then reads "a Mathlib `PseudoMetric M K` together with a map μ such that …", its route cites `PseudoMetric.nonneg` for d ≥ 0, and `PseudoMetric` with its file joins "From Mathlib" and the Needs line of 4.27. The statement of the theorem, tested on the real line with d(x, y) = |x − y| and on the instance of the Check with ten seeds, is unchanged by this.

2. **F02** (P2) The docstring of `exists_seeds_consensus` says that the hypothesis at any t < n forces r ≥ 0, which is false when the vertex type is empty.

   A reader of the Lean file alone is told a fact about the hypothesis that does not hold, and may use r ≥ 0 where it is not available. In `Suggested.lean`, lines 92–93, the sentence reads "No sign condition on `r` is needed: the hypothesis at any `t < n` forces `r ≥ 0`". Take I empty, n = 1 and r = −1: the hypothesis `hY` quantifies over i ∈ I and holds vacuously, and r < 0. The theorem itself is true in that case (its conclusion quantifies over I as well), and the README says it correctly in the route of 4.27 (line 410): the hypothesis at any t < n and any i bounds an average of nonnegative terms by r, and for n = 0 or I empty the conclusion asks nothing beyond the start. The repair is the README's wording in the docstring: "the hypothesis at any `t < n` and any vertex `i` forces `r ≥ 0`, and when `n = 0` or `I` is empty the conclusion asks nothing beyond the start".

**Summary.** Possibly out of scope: the fourth headline (4.27), the only one stated in Lean, is the roadmap's own generalisation, carried by neither formal development nor a refereed source. Two findings (both P2, both in 4.27 and its Lean file), two small corrections and three format notes. Sections 1.1–5.26 were recomputed statement by statement and Check by Check and no error was found in them; every supplier citation resolves and states what is used; the filed text is carried without departure.

## C01 — The Check "A common seed is no substitute" of 4.27 exhibits one bad seed, while in its own example a common seed does work.

In the Check (README line 417) the vertex type is one point and n = 1, so every choice σ is a common seed; the seed s = 2 has error 0, and only the seed s = 1 fails. The example therefore shows that an arbitrary seed can violate the bound, not that one seed for all vertices cannot be found. An instance that does show it: S = I = {1, …, 10}, n = 1, a = b = id, x₀ = 0 in ℝ, Y(1, i, s) = 10 if s = i and 0 otherwise. The hypothesis holds with r = 1 (each average is 10/10); every common seed s₀ has error 10 at the vertex i = s₀, above (1 + 4n)·r = 5; and g(1, i, i) = 9 while g(1, i, s) = 1 for s ≠ i, so σ(1, i) ≠ i, with error 0. Either replace the example by this one or retitle the Check ("An arbitrary seed can fail").

## C02 — The first clause of the conclusion of 4.27, Z(0, i) = x₀(i), holds for every σ by the hypothesis Y(0, i, s) = x₀(i).

In the README statement (line 408) and in the Lean conclusion (`Suggested.lean` line 101) the clause follows from `hY₀` by one rewriting, as the route itself says ("which holds for every σ"), so as part of the target it asks an implementer for nothing. If it is kept to mirror the shape of Gossip (4.15(c), Y(0) = X), a word saying so in the docstring would do; otherwise the conclusion can be the bound alone.

## N01 — 4.27 carries no locator of its own.

Its status line says "written here". Naming beside it the declaration it abstracts, as the Comparison already does in words (OAI26lib, X/DAG/Consensus.lean (consensus), the locator of 4.15), would let a reader find the collection's form from 4.27.

## N02 — The Needs lines point to the Dependencies for the sections of ExtractionOfGaussianFlags and of HyperfiniteLengthCategories and its Parts.

The Conventions explain the device, and the same form is used by ExtractionOfGaussianFlags. Once those roadmaps have text in the roadmap repository, the signed citations of each layer's Dependencies would stand on the Needs lines themselves.

## N03 — The Comparison of 4.27 with CN spaces could say that every CN space is an instance.

Two uses of the CN inequality give d(m(x, y), m(x, b)) ≤ d(y, b)/2 (apply it at z = m(x, y) to the pair x, b, with d(m(x, y), x) = d(x, y)/2 by MetricPoincareInequalities §2.4(b), and at z = b to the pair x, y: the terms in d(x, y)² and d(x, b)² cancel and d(y, b)²/4 remains), and the triangle inequality through m(x, b) gives the midpoint inequality. So "asks instead" (README line 422) understates the relation: a midpoint pseudometric is the weaker notion.

## Verified sound

Counts: 2 declarations and 1 proved example of `Suggested.lean` read; 27 sections read, every lettered clause of each; 52 Checks recomputed; 16 source locators verified (12 of OAI26TSF, 4 declarations of OAI26lib in X/DAG/Writes.lean); 85 supplier citations checked (table below); 9 comparison citations checked; 5 library declarations and their files opened at the pins.

**Declarations of `Suggested.lean`.**

| declaration | section and context | README statement | values compared | result |
| --- | --- | --- | --- | --- |
| `MidpointPseudometric` (structure) | namespace `TauCetiRoadmap.ExtractionOfGaussianFlagsPartII`; no `variable`; own binders `K`, `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`, `M` | 4.27, definition | fields d, μ, d_self, d_comm, d_triangle, d_mid against the four conditions of line 406: equal. Example satisfying it: ℝ, |x − y|, (x + y)/2. Example failing it: μ(x, y) = x + y at x = 1, y = a = b = 0 gives 1 > 1/2. Constant μ passes (said in the docstring and a Check) | true as typed; duplicates `PseudoMetric` (R01) |
| `example : MidpointPseudometric ℝ ℝ` | same | Check 1 of 4.27 | |(x + y)/2 − (a + b)/2| = |(x − a) + (y − b)|/2 ≤ (|x − a| + |y − b|)/2 | true; one example, tests that the structure is inhabited |
| `MidpointPseudometric.exists_seeds_consensus` | same; binders `K`, the three instances, `M`, `P`, `S`, `[Fintype S] [Nonempty S]`, `I`, `n r a b x₀ Y hY₀ hY` all in its own signature; elaborated type compared with README line 408 | 4.27, Consensus | n = 0: conclusion is the start clause, true for every σ. I empty: vacuous. S a point: error ≤ r. General: with g(t, i, s) = avg_u d(Y(t, i, s), Y(t, i, u)), avg_s g(t + 1, i, s) ≤ 2r + (avg g(t, a) + avg g(t, b))/2, so avg_s g(t, i, ·) ≤ 2t·r; minimiser σ has g ≤ 2t·r; error at (t, i) ≤ 2(t + 1)r + r + 2t·r = (4t + 3)r ≤ (4n − 1)r ≤ (1 + 4n)r, as r ≥ 0 when some t < n and some i exist. Ten-seed instance of the Check: g = 9 at the bad seed, 1 elsewhere, error 0 ≤ 5 | true as typed, at the README's generality; docstring sentence R02; clause C02 |

No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder; imports are single modules that exist at the pin. The module docstring names the three headlines that are not statable (3.11, 4.15(c)–(d), 5.26(c)) with their missing carriers, and none of those carriers is in the pinned Mathlib or Tau Ceti. The file was not elaborated again in this pass: the elaborated types on record were compared with the README.

**Adversarial pass, one row per statement.**

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| 1.1(a)–(g) | each clause against the gaps of HyperfiniteLengthCategoriesPartII §5.14(b)–(d) | (c): iterCap·Slack_680000000 = Slack_680000000² ≤ Slack_600000000 by the gap for 600000000 < 680000000; (d): Q_0·Q_509999900ⁿ ≤ Q_509999999^(n+1) < Slack_680000000; (e): Q_(K+1) > Q_K^(n+1) ≥ 1 + Q_Kⁿ and Q_0 > (log Q_(K+1))² ≥ 2ⁿ·log Q_(K+1); Check: Cloud_0 = exp(Q_K) against H ≤ exp(Q_K^c) + 1, c < 1 | holds |
| 1.2(a)–(d) | constant family; illegal family 0/1 on standard/nonstandard i; n = ⌈v(H)⌉ not G-moderate; f(t) = res(min(t, n))·r; I empty; r < 0 | Check 1: steps 0, f(n) − f(0) = 1; Check 2: steps res_H(1/n) with G-tiny value, total 1; (d) from (c): F(t, j) = f(t, j) − a − res(min(t, n))·r has F(t + 1) ≤ p when F(t) ≤ p; equality in Check 3 | holds |
| 2.3(a)–(d) | identity arrow; I empty; pair(⊤, ⊥); illegal family in join | toll(x ⊓ y) + toll(x ⊔ y) ≤ toll x + toll y + n(x ⊓ y) + n(x ⊔ y) with n tiny; D(a ⊔ b, w) = dim(a ⊔ b ⊔ w) − dim w = D(a, b ⊔ w) + D(b, w); empty join (⊥, ⊥) ≥ south only if south = (⊥, ⊥); for an illegal family join = (⋁hi, ⋁hi) or (·, ⊤), still ≥ every x_i | holds |
| 2.4(a)–(c) | s the full sector; e the identity | D(b.lo, a.hi) ≤ D(north.lo, south.hi); pass′ = e ∘ down_s ∘ pass keeps differences of dim on [s.lo, s.hi] | holds |
| 2.5(a)–(c) | nil; list of size N + 1 on the identity arrow | bill(nil, i) = res_H(min(i, N))·toll(south); Check 2: bill(x, N + 1) = Σ_(0<j≤N) toll(north) = 0 while slack x(N + 1) = dim V | holds |
| 2.6(a)–(e) | n = N = 1; nil at (0, 0); shifted convention | form(1, z)(1) = join of south (j = 0) and (z_1 ⊓ north) ⊔ south (j = 1); step family of (c): f(a) = pass(north) = ⊤, f(z) = pass(south) = ⊥ for z > a + n; shifted convention gives const_(−1) | holds |
| 2.7(a)–(b) | m = 0; x = y the list of const_1; general lattice (no distributivity used) | merge(x, x)(k) = x(k) ⊔ x(k − 1) = x(k − 1), north for k ≤ 2: const_2; weave_j(k) ⊓ c(k) ≤ x(j + 1) ⊓ y(k − j) = c(k + 1) ≤ weave_j(k) ⊓ c(k) | holds |
| 2.8 | m = 0; j = m − 1; k = j + 1 + n ≤ N | F(t + 1) − F(t) = toll(a ⊔ c) + toll(a ⊓ c) − toll a − toll c at t + 1; F(0) = toll(x(j + 1) ⊓ north); c(k + 1) = x(j + 1) ⊓ south = south; bill(a, k) = bill(a, j + n) + toll(south) | holds |
| 3.9(a)–(c) | d = 0; table (⊤ at off, ⊥ at on) | gath gives pair(⊤, ⊥) = (⊥, ⊥); read has lo = w(off) ⊓ w(on) | holds |
| 3.10 | m = 0; len = 0 | y(t, i) = nil; bill(y(a + 1), n(a + 1)) ≲ bill(x(a), m) + bill(y(a), n(a)) needs N ≥ m + n(a) = n(a + 1) ≤ N | holds |
| 3.11(a)–(b) | l = 0; F = const_r; route against X/DAG/Writes.lean | a(t) = min(t, l)·r, n = 2a, sizes 2r and 2lr, offset −r, index I × [l + 1]; X(i, t) = const_(tr), at t = l on [−lr, lr] and within no [c, e] with e < lr; (b) from (a) with d = iterCap, G-moderate as ledgerD ≤ G | holds |
| 4.12(a)–(c) | m = 1, x = nil, y the list of const_1, b = 0 and 1 | 2k − b ≤ 0 iff k ≤ 0; 2k − b > 2m iff k > m; {2j + 2 − b, 2j + 1 + b} = {2j + 1, 2j + 2}; readings const_0 and const_1, both at (1/2)·√(dim O) from const_(1/2) | holds |
| 4.13(a)–(c) | n = 0; n = 2 | keep_1(1, 1) = (1, 0), keep_0 ∘ flip_0 = keep_0; y(t + 1, i, s) = run(t + 1)(i, keep_(t+1) s) uses keep_t ∘ keep_(t+1) = keep_t and bit(keep_(t+1) s, t) = bit(s, t); 2ⁿ ≤ exp(iterCap) | holds |
| 4.14(a)–(c) | S = [2], f = (1, −1); f independent of s | avg f = 0, avg of the indicator is k/2, zero only for k = 0; flip pairing gives avg bill(y(t + 1)) ≲ (avg bill(y(t, a)) + avg bill(y(t, b)))/2; avg d ≤ √(dim O) + max(M − √(dim O), 0)·0 | holds |
| 4.15(a)–(d) | X = A = B = const_0, Y = const_2; one seed; n = 0 | both sides √(dim O); (b) as in the Lean row with res_G(t) for t; (d): steps of scale(U, 1/m) ≤ res(1/m)·(r + (s + s)/2) ≤ ε for m ≥ (r + s)/ε, first step through the floors | holds |
| 4.27 | see the Lean rows; factor 1 in place of 1/2 | G(t + 1) ≤ 2r + 2G(t) gives (2^(t+1) − 2)·r | holds; R01, R02, C01, C02 |
| 5.16(a)–(c) | identity arrow with unit 1; arguments of raw exchanged; dim O = 0 | flow = D(u, w)/dim O against (dim u − dim w)/dim O, equal iff w ≤ u; exchanged: 0 against a positive number; raw submodular: both sides equal dim(A ⊓ B) + dim(A ⊔ B) − dim(l.hi ⊓ l′.hi) − dim(l.hi ⊔ l′.hi) up to the stated inequality | holds |
| 5.17(a)–(d) | |J| = 1; one token | |K_d| = 2^(2^(d+1) − 1)·|J|^(2^d): 8 at d = 1, 2⁶³·|J|³² at d = 5; |Script| ≤ exp(iterCap·Slack_680000000) ≤ Cloud_600000000 | holds |
| 5.18(a)–(c) | no clip; depths 4, 5, 8 | res_H(1/v(H)) ≠ 0 with G-tiny value; κ ≤ 2^d/1000: 16/1000 < 1, 32/1000 ≤ 1/4, 256/1000 > 1/4 | holds |
| 5.19(a)–(c) | x = 0, 1/1000, 2, 5; x = −3; time = iterCap | tariff: 0, (4999/10⁶)·fineRate, 6·fineRate, 0; tariff(x) − fineRate·x = fineRate·x(4 − x); nodeBill = fineRate at the cap; load < fineRate/10⁴ from 10⁶·log Q_(K+1) < Q_0/2 | holds |
| 5.20 | the roots (north, south) | p = q = 0, score = load(flow(north, south)) < fineRate/10⁴; at the minimum fineRate·p ≤ tariff(p) < fineRate/10⁴, so p, q ≤ 1/1000 and the node bills are below fineRate | holds |
| 5.21(a)–(c) | the numbers of (a); tariff identity | mass h ≥ 0.999, mass l ≤ 0.001, F ≥ 0.998; tariff(y) − tariff(x) = slope(x)(y − x) − fineRate·(y − x)²; A, B ∈ [4.998, 5]·fineRate | holds |
| 5.22 | three lines of a plane; the sum of (i)–(iv) redone | masses 0 + 1/2 + 1 = 3/2 on both sides of (iv); the sum leaves A(1 − mass(a ⊔ b ⊔ c)) + B·mass(a ⊓ b) + B·mass((a ⊔ b) ⊓ c) + 6·rent; right side B/2 + 6·rent in the example | holds |
| 5.23(a)–(c) | F = 1/2, F = 0.998 | coef = 3 and < 2.003; drop = coef·(volume(s) − volume(x)); coef·B ≤ 15·fineRate = 0.15·res_G(Q_0) | holds |
| 5.24(a)–(d) | x = south, x = north; variant down((h ⊔ x).lo) | up(image south) = l.hi, up(image north) = h.lo ⊔ l.hi; the variant sends south to ⊤; live witness (h ⊓ x) ⊔ l has lo ⊔ l.hi = up(image x) | holds |
| 5.25(a)–(d) | x = 1, y = −1, z = 1; two lines of a plane; c = south in (b) | (x + y)/z = 0 while x/z = 1; apart = 0 and 2; with c = south the third mass is mass(south) = 0; k₁ ⊓ k₂ ≤ b ⊓ b′ and (k₁ ⊔ k₂) ⊓ a′ ≤ a ⊓ a′ | holds |
| 5.26(a)–(c) | I empty; n = 2r, a = −r | tiles south and north; I × ZSeg(0, n + 1) small at shelf; Carries with the bounds QS_100 and QS_509999900 of ExtractionOfGaussianFlags §2.7(e) | holds |

**Library declarations at the pins.** `Finite.exists_min` (`Mathlib/Data/Fintype/Lattice.lean`), `Finset.sum_comm` (the additive form of `Finset.prod_comm`, `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`), `Real.log_le_sub_one_of_pos` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`), `TauCeti.IsSubmodular.isSublattice_minimizers` (`TauCeti/Order/Lattice/Submodular.lean`, with the order hypotheses the README states), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`, for t ∈ [0, 1]): all present with the stated content.

**Comparison citations.** GraphConnectivityAndFlows §4.1 (submodular functions and the sublattice of minimisers), CATZeroSpaces §2.1 (Busemann convexity), MetricPoincareInequalities §§2.4, 2.4(a) and 2.7(d), SamplingFromExpandingNets §§2.14(a), 2.15(a) and 2.15(d), HyperfiniteLengthCategoriesPartVI §§2.6(d) and 4.13(b)–(c): each exists and says what the README says of it. All are earlier in the merge order or on main, and none is used as a supplier.

**Ownership.** No roadmap on main, no open roadmap pull request and no other package on the board states a midpoint pseudometric or a choice of seeds for consensus; tolls, lists, merges, trails, forests, guards, plateaus and windows occur only in this family. The consumers ExtractionOfGaussianFlagsPartIII and ExtractionOfGaussianFlagsPartIV cite §§1.2(d), 3.11, 4.15(c)–(d) and 5.26(c) of this roadmap, all of which exist with those subjects.

**Supplier citations.** The Needs lines cite GlobalAndLocalRegisters §4.11 directly and the other suppliers through each layer's Dependencies; both are listed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExtractionOfGaussianFlags §2.5 | yes | yes | recipients and equipment (ledgerD ≤ G, G < H, arrows at ledgerD onto O^I from an object depth complete at iterCap); the constants and (C2), (C4) stand in its Conventions |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | scales, v, the order (c), moderate and tiny elements with their monotonicity in the scale (d), of(x) (b) |
| 1.1 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | lifts of legal families (b); small types are testable, and so is |I|ₕ ≤ H (d) |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | Q_i, QS_i, Slack_i, Cloud_i and every gap used in 1.1 (clauses (b)–(d)); Cloud_0 above the horizon in its Checks |
| 1.2 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | lifts of legal families (b); small types are testable, and so is |I|ₕ ≤ H (d) |
| 1.2 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | ε_G (a), attained extrema (e), internal approximations and legal selections of maximisers (f) |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | small types (a), residue sums and their termwise laws (b), averages over testable types and reindexing by a legal bijection (d) |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | sums of terms tiny at a smaller scale (b), telescoping over internal predicates, exact and up to a smaller scale (c), telescoping over [n] (e) |
| 2.3 | ExtractionOfGaussianFlags §2.3 | yes | yes | bands, tight sectors, vertical arrows with the unit and width axioms, windows and live cuts, clause (d) on the sublattice of tight sectors, and the identity arrow of its Checks |
| 2.3 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer and the quotation ★ |
| 2.3 | HyperfiniteLengthCategories §4.10 | yes | yes | (b): a family over a probe is a plot exactly when it is legal |
| 2.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | sums of terms tiny at a smaller scale (b), telescoping over internal predicates, exact and up to a smaller scale (c), telescoping over [n] (e) |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | D = 0 exactly when U ≤ V (a); modularity of dim (d) |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | monotonicity of the leakage (a); D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) (b) |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | subobjects, dim, both forms of the leakage (c) |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes | the leakage laws for subobjects (b) |
| 2.3 | HyperfiniteLengthCategoriesPartIII §4.16 | yes | yes | joins: ⊤ on illegal families, U_i ≤ ⋁U always, ⋁U ≤ W exactly when every U_i ≤ W for legal U (d) |
| 2.4 | ExtractionOfGaussianFlags §2.3 | yes | yes | bands, tight sectors, vertical arrows with the unit and width axioms, windows and live cuts, clause (d) on the sublattice of tight sectors, and the identity arrow of its Checks |
| 2.4 | ExtractionOfGaussianFlags §2.4 | yes | yes | stacks: obj(s) ≅ W for a sector s of O^I, I small at ledgerD and at G |
| 2.4 | ExtractionOfGaussianFlags §2.5 | yes | yes | recipients and equipment (ledgerD ≤ G, G < H, arrows at ledgerD onto O^I from an object depth complete at iterCap); the constants and (C2), (C4) stand in its Conventions |
| 2.4 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, depth completeness at D ∈ ℕˢ, closure under reindexing, cases and substitution; depth 0 in its Checks |
| 2.4 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | monotonicity of the leakage (a); D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) (b) |
| 2.4 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | isomorphisms keep dim, ⊓ and the order of subobjects (c) |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | sectors, obj, up, down, through, up(down U) = (U ⊓ hi) ⊔ lo, dim obj(through(a, b)) = D(b.lo, a.hi) (a) |
| 2.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | small types (a), residue sums and their termwise laws (b), averages over testable types and reindexing by a legal bijection (d) |
| 2.5 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | sums of terms tiny at a smaller scale (b), telescoping over internal predicates, exact and up to a smaller scale (c), telescoping over [n] (e) |
| 2.6 | ExtractionOfGaussianFlags §2.3 | yes | yes | bands, tight sectors, vertical arrows with the unit and width axioms, windows and live cuts, clause (d) on the sublattice of tight sectors, and the identity arrow of its Checks |
| 2.6 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | ZSeg, integral flags on [a, b], step families (a), the join formula for X + Y (b), floors (c), d through codes and d(floor X, X)² ≤ dim V (d) |
| 2.7 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | (X + Y)_t ≤ c exactly when X_a ⊓ Y_b ≤ c for t ≤ a + b; shift and scale (d) |
| 2.7 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | ZSeg, integral flags on [a, b], step families (a), the join formula for X + Y (b), floors (c), d through codes and d(floor X, X)² ≤ dim V (d) |
| 3.9 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, depth completeness at D ∈ ℕˢ, closure under reindexing, cases and substitution; depth 0 in its Checks |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.16 | yes | yes | joins: ⊤ on illegal families, U_i ≤ ⋁U always, ⋁U ≤ W exactly when every U_i ≤ W for legal U (d) |
| 3.10 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, depth completeness at D ∈ ℕˢ, closure under reindexing, cases and substitution; depth 0 in its Checks |
| 3.11 | ExtractionOfGaussianFlags §2.4 | yes | yes | stacks: obj(s) ≅ W for a sector s of O^I, I small at ledgerD and at G |
| 3.11 | ExtractionOfGaussianFlags §2.5 | yes | yes | recipients and equipment (ledgerD ≤ G, G < H, arrows at ledgerD onto O^I from an object depth complete at iterCap); the constants and (C2), (C4) stand in its Conventions |
| 3.11 | ExtractionOfGaussianFlags §2.7 | yes | yes | Writes (c), apart, bad and flag transfer (d), Carries (e), with the same quantifiers and bounds as 3.11(b) and 5.26(c) |
| 3.11 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, depth completeness at D ∈ ℕˢ, closure under reindexing, cases and substitution; depth 0 in its Checks |
| 3.11 | HyperfiniteLengthCategoriesPartIV §3.11 | yes | yes | X + Y = Y + X and 0 + X = X (a) |
| 4.12 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | (X + Y)_t ≤ c exactly when X_a ⊓ Y_b ≤ c for t ≤ a + b; shift and scale (d) |
| 4.12 | HyperfiniteLengthCategoriesPartIV §3.8 | yes | yes | frames and codes; codes of sums, shifts and scalings (d) |
| 4.12 | HyperfiniteLengthCategoriesPartIV §3.9 | yes | yes | the joint frame of two flags |
| 4.12 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | ZSeg, integral flags on [a, b], step families (a), the join formula for X + Y (b), floors (c), d through codes and d(floor X, X)² ≤ dim V (d) |
| 4.12 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | d is a pseudometric, subadditive under + and homogeneous under scale; mid (a)–(b) |
| 4.13 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, depth completeness at D ∈ ℕˢ, closure under reindexing, cases and substitution; depth 0 in its Checks |
| 4.13 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer and the quotation ★ |
| 4.14 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, depth completeness at D ∈ ℕˢ, closure under reindexing, cases and substitution; depth 0 in its Checks |
| 4.14 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | ε_G (a), attained extrema (e), internal approximations and legal selections of maximisers (f) |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.10 | yes | yes | internal measures and unif(I) (b), monotone and homogeneous internal means (d) |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.11 | yes | yes | residue integrals with their fixed value on illegal data (c), approximation (d) |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | small types (a), residue sums and their termwise laws (b), averages over testable types and reindexing by a legal bijection (d) |
| 4.15 | ExtractionOfGaussianFlags §2.4 | yes | yes | stacks: obj(s) ≅ W for a sector s of O^I, I small at ledgerD and at G |
| 4.15 | ExtractionOfGaussianFlags §2.5 | yes | yes | recipients and equipment (ledgerD ≤ G, G < H, arrows at ledgerD onto O^I from an object depth complete at iterCap); the constants and (C2), (C4) stand in its Conventions |
| 4.15 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, depth completeness at D ∈ ℕˢ, closure under reindexing, cases and substitution; depth 0 in its Checks |
| 4.15 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | ε_G (a), attained extrema (e), internal approximations and legal selections of maximisers (f) |
| 4.15 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | (X + Y)_t ≤ c exactly when X_a ⊓ Y_b ≤ c for t ≤ a + b; shift and scale (d) |
| 4.15 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | ZSeg, integral flags on [a, b], step families (a), the join formula for X + Y (b), floors (c), d through codes and d(floor X, X)² ≤ dim V (d) |
| 4.15 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | d is a pseudometric, subadditive under + and homogeneous under scale; mid (a)–(b) |
| 5.16 | ExtractionOfGaussianFlags §2.3 | yes | yes | bands, tight sectors, vertical arrows with the unit and width axioms, windows and live cuts, clause (d) on the sublattice of tight sectors, and the identity arrow of its Checks |
| 5.16 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | R_G, val, res and their laws (a)–(b) |
| 5.16 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | lifts of legal families (b); small types are testable, and so is |I|ₕ ≤ H (d) |
| 5.16 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | D = 0 exactly when U ≤ V (a); modularity of dim (d) |
| 5.16 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | monotonicity of the leakage (a); D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) (b) |
| 5.16 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | subobjects, dim, both forms of the leakage (c) |
| 5.17 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, depth completeness at D ∈ ℕˢ, closure under reindexing, cases and substitution; depth 0 in its Checks |
| 5.17 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer and the quotation ★ |
| 5.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | small types (a), residue sums and their termwise laws (b), averages over testable types and reindexing by a legal bijection (d) |
| 5.18 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | R_G, val, res and their laws (a)–(b) |
| 5.18 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | lifts of legal families (b); small types are testable, and so is |I|ₕ ≤ H (d) |
| 5.18 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | ε_G (a), attained extrema (e), internal approximations and legal selections of maximisers (f) |
| 5.19 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer and the quotation ★ |
| 5.19 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | R_G, val, res and their laws (a)–(b) |
| 5.19 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | lifts of legal families (b); small types are testable, and so is |I|ₕ ≤ H (d) |
| 5.20 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, depth completeness at D ∈ ℕˢ, closure under reindexing, cases and substitution; depth 0 in its Checks |
| 5.20 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | ε_G (a), attained extrema (e), internal approximations and legal selections of maximisers (f) |
| 5.24 | ExtractionOfGaussianFlags §2.3 | yes | yes | bands, tight sectors, vertical arrows with the unit and width axioms, windows and live cuts, clause (d) on the sublattice of tight sectors, and the identity arrow of its Checks |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | R_G, val, res and their laws (a)–(b) |
| 5.24 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | monotonicity of the leakage (a); D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) (b) |
| 5.24 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | sectors, obj, up, down, through, up(down U) = (U ⊓ hi) ⊔ lo, dim obj(through(a, b)) = D(b.lo, a.hi) (a) |
| 5.25 | ExtractionOfGaussianFlags §2.7 | yes | yes | Writes (c), apart, bad and flag transfer (d), Carries (e), with the same quantifiers and bounds as 3.11(b) and 5.26(c) |
| 5.26 | ExtractionOfGaussianFlags §2.3 | yes | yes | bands, tight sectors, vertical arrows with the unit and width axioms, windows and live cuts, clause (d) on the sublattice of tight sectors, and the identity arrow of its Checks |
| 5.26 | ExtractionOfGaussianFlags §2.4 | yes | yes | stacks: obj(s) ≅ W for a sector s of O^I, I small at ledgerD and at G |
| 5.26 | ExtractionOfGaussianFlags §2.5 | yes | yes | recipients and equipment (ledgerD ≤ G, G < H, arrows at ledgerD onto O^I from an object depth complete at iterCap); the constants and (C2), (C4) stand in its Conventions |
| 5.26 | ExtractionOfGaussianFlags §2.7 | yes | yes | Writes (c), apart, bad and flag transfer (d), Carries (e), with the same quantifiers and bounds as 3.11(b) and 5.26(c) |
| 5.26 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, depth completeness at D ∈ ℕˢ, closure under reindexing, cases and substitution; depth 0 in its Checks |
| 5.26 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | ZSeg, integral flags on [a, b], step families (a), the join formula for X + Y (b), floors (c), d through codes and d(floor X, X)² ≤ dim V (d) |

**Dependency check.** Output: `depcheck: 156 roadmaps, 815 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Section check.** Output: `sections: 0 finding(s) against c7070109f2de (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; its first line says that GlobalAndLocalRegisters, which is not on main, was read at the head e7d3cee of the open pull request that adds it.

**Policy.** The pull request changes only the package folder; `additions.json` is empty and no supplier is changed. No pull-request number, process narrative, `lemma`, `set_option`, machine path or extraction line number in the README, the Lean file or the manifest. No section tag was added by hand.

Filed text: 26 sections compared; departures: none. (Section 3 of the filed text, board issue 42164, lists GraphConnectivityAndFlows §4.1 on its Needs line; the package keeps that citation by name and section in the Comparison of 2.3 and cites the closure of tight sectors from its owner, ExtractionOfGaussianFlags §2.3(d). The statement is carried, the cited roadmap is not exchanged for another, and the comparison is mathematically correct: the class of slack modulo the elements of G-tiny value is ≥ 0 and vanishes at south, so the tight sectors are its minimisers on [south, north].)

Source independence: 17 passages compared with 2 sources (the 12 locators of OAI26TSF and five further passages: the routes of 3.11, 4.14(a), 5.18(b), 5.20 and the docstring of the theorem), none shared beyond the titles of paragraphs quoted as locators; largest share OAI26lib, 26 of 41 locators; contents compared with OAI26lib only through X/DAG/Writes.lean, the one file of it available to this pass: the route of 3.11 follows the steps of that proof in the roadmap's own words; the order of the sections is forced by the Needs lines (2.3 → 2.5 → 2.6 → 2.7 → 2.8 → 3.9 → 3.10 → 3.11; 4.12 → 4.13 → 4.14 → 4.15; 5.16 → … → 5.26). The folder listing of OAI26lib could not be read.

Research link: Writes, Gossip and Carries are three ingredients of the first half of the extraction theorem for Gaussian flags, the manuscript's Theorem 13.5 (OpenAI, 2026), which the collection applies towards its statements on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups; README Summary and OAI26TSF §13.

Scope: POSSIBLY OUT OF SCOPE — the fourth headline, 4.27, and its notion, the midpoint pseudometric, are the roadmap's own ("written here"), stated in no refereed source and in neither formal development. The other headlines (3.11, 4.15, 5.26) and all central notions are carried by the OpenAI collection's Lean development (openai/math, unrefereed; venue read from the manuscript's own text and the manifest), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers. Field: mathematics. No cited author matches the pull request's author.

## Not verifiable

- The declarations of OAI26lib named on the Locator lines, other than iter_mod, stamp, stamp_val and Equipped.writes: only X/DAG/Writes.lean is among the texts available to this pass, so the other 41 files, and the statement that they hold no sorry, axiom or native_decide, were not opened.
- The suppliers ExtractionOfGaussianFlags and HyperfiniteLengthCategories with its Parts II, III, IV and VI have no text in the roadmap repository and no open pull request there; their sections were read in the accepted designs on the board at this head. Ids that change when those roadmaps are written out would have to be followed.
- The Comparison of 2.8 with the section on the Lovász extension along chains that HyperfiniteLengthCategoriesPartIV plans to add to MatroidOptimization Layer 4: that section is not written yet; only the description of it in that roadmap's design was read.
- The Comparison of 4.15 with OAI26TSF §13.2.3 on keeping the random array along one history was read at p. 356 only as far as the one fair coin per round; the rest of the sentence was not traced line by line.
- Elaboration of `Suggested.lean`, and of the repair proposed in R01, was not run in this pass.

## Questions for the author

- Is the generality of 4.27 over an arbitrary linearly ordered field used by a consumer? 4.15(b) is not an instance (its averages are residue averages), the Checks are real-valued, and with R01 repaired the codomain could be any ordered field for which `PseudoMetric` is available; the question is only whether a real-valued statement on Mathlib's `PseudoMetricSpace` would serve the consumers equally.

## Source issues

- none

## For the human reviewers

- **Scope.** 4.27 (README line 404) and `MidpointPseudometric.exists_seeds_consensus`, the only Lean statement, are the roadmap's own generalisation of the collection's consensus lemma; no refereed source and neither formal development states them. It was made a headline at the package stage.
- **Licence.** The roadmap restates, file by file and under the library's own names, 42 files of openai/math (lean/OAI/NumberTheory/EllipticRank/XTR); the manifest records Apache-2.0. The LICENSE file itself was not opened in this pass.
- **Not tested.** OAI26lib has the largest share of the locators (26 of 41); only X/DAG/Writes.lean of it could be read, so wording and arrangement were compared with that file alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "46138e93524b1a33724f30d4a5d9d7b62450e335", "job": "RT-ExtractionOfGaussianFlagsPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x74"} -->
