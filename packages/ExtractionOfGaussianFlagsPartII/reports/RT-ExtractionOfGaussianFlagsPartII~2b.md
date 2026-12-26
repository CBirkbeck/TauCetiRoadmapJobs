<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46582#issuecomment-8097739708 -->
Red team round 2 pass b (claude) of 7cacae9

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics. Sections 1.1–5.26 and the headlines 3.11, 4.15 and 5.26 are carried by the OpenAI collection (openai/math, Lean, commit 25d68c0; unrefereed; venue read from the manuscript's text and the manifest), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers. The fourth headline, 4.27 with the notion `MidpointPseudometric`, is the roadmap's own ("written here"): neither development states it and no refereed source is cited for it. No cited author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 15 passages compared with 2 sources (12 of OAI26TSF at its cited pages, 3 of OAI26lib in X/DAG/Writes.lean), none shared beyond paragraph titles quoted as locators, formulas and standard names; largest share OAI26lib, 26 of 41 locators; contents compared with OAI26TSF §§13.2.3 and 13.2.8 (two of five layers have a counterpart there, the others none): independent; the folder listing of OAI26lib could not be read, the order of the sections is the one the *Needs:* lines force (2.3 → 2.5 → 2.6 → 2.7 → 2.8 → 3.9 → 3.10 → 3.11; 4.12 → 4.13 → 4.14 → 4.15; 5.16 → … → 5.26).

**Research link:** Writes, Gossip and Carries are three inputs of the first half of the extraction theorem for Gaussian flags, the manuscript's Theorem 13.5 (OpenAI, 2026, unrefereed), which the collection applies towards zeros and ranks of elliptic L-functions and finiteness of Tate–Shafarevich groups; rests on the README Summary and on OAI26TSF §13, read at the cited pages.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the fourth headline, 4.27 with its notion the midpoint pseudometric, is the roadmap's own and is stated in no refereed source and in neither formal development. Accepted on the mathematics: no finding; one small correction and one format note, neither blocking. Every finding of round 1 is repaired at this head and no repair introduced an error.

## Round 1, finding by finding

| Round-1 remark | State at this head | Witness |
| --- | --- | --- |
| pass a F01 and pass b F01 (P2): `MidpointPseudometric` restated Mathlib's bundled pseudometric field for field | repaired | `Suggested.lean`: "structure MidpointPseudometric … (M : Type*) extends PseudoMetric M K where", with the two fields `μ` and `d_mid` only; README 4.27: "in the sense of Mathlib's bundled `PseudoMetric M K`". At the pin `PseudoMetric` (`Mathlib/Topology/MetricSpace/BundledFun.lean`) has the fields `toFun`, `refl'`, `symm'`, `triangle'` over `[Zero R] [Add R] [LE R]`, which a linearly ordered field supplies; the proved example sets exactly these four fields. The class of inputs is unchanged. |
| pass b F02 (P2): the docstring said the hypothesis at any t < n forces r ≥ 0 | repaired | Docstring: "the hypothesis at any `t < n` and any vertex `i` forces `r ≥ 0`, and when `n = 0` or `I` is empty the conclusion asks nothing". Instance I = ∅, n = 1, r = −1: `hY` is vacuous, and so is the conclusion; the sentence is now true there. |
| pass a C01: the convention on ≲ in R_G broke off | repaired | Conventions: "for x, y ∈ R_G, x ≲ y means x ≤ y", agreeing with the route of 1.2(d). |
| pass a C02: the Summary called 4.27 the general form of the consensus step | repaired | Summary: "in its form for finite averages in any pseudometric space with midpoints; the residue form that Gossip uses is a statement of its own with the same route", agreeing with the Comparison of 4.27. |
| pass a C03 and pass b C01: the Check "A common seed is no substitute" had a working common seed | repaired | New example S = I = {1, …, 10}, recomputed below: every common seed fails at one vertex (error 10 > 5), the route's choice has error 0. |
| pass a C04 and pass b N01: 4.27 had no locator | repaired | Status line: "Route: that of OAI26lib, X/DAG/Consensus.lean (consensus), the collection's proof of the residue form 4.15(b)". That file is not among the texts available to this pass (see Not verifiable). |
| pass a C05 and pass b C02: the clause Z(0, i) = x₀(i) of the conclusion held for every σ | repaired | The clause is gone from 4.27 and from the Lean conclusion (now `∃ σ, ∀ t < n, ∀ i, … ≤ (1 + 4 * n) * r`); `hY₀` stays as a hypothesis, which the route uses for g(0, i, s) = 0. |
| pass a N01: mid listed under §4.13(a) of HyperfiniteLengthCategoriesPartVI | repaired | Contract: "§4.13(a)–(b): … (its (a)); mid(X, Y) = scale(X + Y, 1/2) (its (b))"; that roadmap's §4.13(b) opens with this definition. |
| pass a N02: the second Check of 1.2 uses 1.1(g) | repaired | Needs of 1.2: "1.1 (for the second Check only)"; Dependencies of Layer 1 record both Check-only uses. No cycle: 1.1 needs nothing of 1.2. |
| pass b N02: the supplier sections stand in the Dependencies, not on the Needs lines | not applied, with a reason that holds | A format note; the Conventions explain the device, and every section so listed was resolved by hand below. Not raised again. |
| pass b N03: every CN space is an instance | repaired | Comparison of 4.27, derivation recomputed below; the converse example (ℓ¹ on ℝ²) recomputed. |

No repair introduced an error: the new derivation, the new Check and the changed Lean signature are each recomputed in the table of the adversarial pass.

## C01 — The module docstring attributes the named size iterCap to HyperfiniteLengthCategoriesPartII §5.14, which does not name it

A reader who follows the docstring of `Suggested.lean` to find iterCap ("the named size `iterCap` (HyperfiniteLengthCategoriesPartII §5.14)", in the item on Gossip) finds there the sequence Slack_i and no iterCap: the constant iterCap = Slack_680000000 is fixed in the Conventions of ExtractionOfGaussianFlags (its table of constants), as the README's own Conventions say ("ledgerD … and iterCap = Slack_680000000 are the constants of ExtractionOfGaussianFlags"). The word iterCap does not occur in HyperfiniteLengthCategoriesPartII. The smallest change: "the named size `iterCap` = Slack_680000000 (ExtractionOfGaussianFlags, Conventions; HyperfiniteLengthCategoriesPartII §5.14 for Slack_i)".

## N01 — Three uses of supplier sections are missing from the Dependencies paragraphs

ZSeg(a, b) is HyperfiniteLengthCategoriesPartVI §4.12, and the statements of 1.2 and 2.5 use it while their entries in the Dependencies of Layers 1 and 2 do not list that section; the statement of 4.14(c) uses d and mid of flags (HyperfiniteLengthCategoriesPartVI §§4.12 and 4.13), listed for 4.12 and 4.15 only; the second Check of 2.7 cites HyperfiniteLengthCategoriesPartIV §3.11(a), a Check-only use that the Dependencies of Layer 2 could record as Layer 1 does for its Checks. No edge of the merge order changes (each roadmap is already a supplier of the layer).

## Verified sound

Counts: 2 declarations and 1 proved example of `Suggested.lean` read (whole file); 27 sections of the README read (whole file, 765 lines); 12 locators of OAI26TSF and 3 of OAI26lib verified against the texts; 52 Checks recomputed; 53 supplier citations resolved (table below); 5 Mathlib and 2 Tau Ceti declarations opened at the pins.

### Declarations of `Suggested.lean`

| Declaration | Context | Elaborated type against the README | Result |
| --- | --- | --- | --- |
| `MidpointPseudometric` (structure) | no `variable`; `(K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K] (M : Type*)`, extends `PseudoMetric M K` | README 4.27: linearly ordered field K, type M, pseudometric d, map μ with d(μ(x, y), μ(a, b)) ≤ (d(x, a) + d(y, b))/2. Instance ℝ, \|x − y\|, mean: \|(x + y)/2 − (a + b)/2\| ≤ (\|x − a\| + \|y − b\|)/2 holds. Wrong model μ = x + y at x = 1, y = a = b = 0: 1 ≤ 1/2 fails, excluded by `d_mid`. Constant μ: 0 ≤ (…)/2 passes, as the README says on purpose. | agrees |
| example (ℝ) | proved, no `sorry` | tests that the structure is inhabited by its motivating case; one example in the file | kept |
| `MidpointPseudometric.exists_seeds_consensus` (theorem) | all binders in its own signature: K with three instances, M, P, S with `[Fintype S] [Nonempty S]`, I, n, r, a, b, x₀, Y, `hY₀`, `hY`; none lost (elaborated type compared binder by binder) | README 4.27: same data; average = (Σ_s …)/card S, with card S > 0 in K since S is nonempty and K has characteristic 0; conclusion ∃ σ, ∀ t < n, ∀ i, error ≤ (1 + 4n)·r. No hypothesis contains the conclusion; the statement names the roadmap's structure. | agrees; true (proof recomputed below) |

Imports: seven `Mathlib.*` modules, each present at the pin (`Mathlib/Basic/Real/Basic.lean` among them); no Tau Ceti module is needed; no `set_option`, no sorry'd data, `theorem` only. The three headlines 3.11, 4.15(c)–(d) and 5.26(c) are named in the module docstring as not statable, with their missing carriers (length categories at a scale, flags, legal families, vertical arrows, depth completeness: in neither pinned library, grep of both for these carriers finds nothing). The statable headline 4.27 is stated. No padding: one definition, one example, one theorem.

### Adversarial pass (values computed)

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.27 consensus | general; n = 0; I = ∅; S a point; r < 0 with n ≥ 1, I ≠ ∅ | G(t, i) = avg_s g: G(t + 1, i) ≤ 2r + (G(t, a) + G(t, b))/2, so G(t) ≤ 2t·r; g(t, i, σ) ≤ G(t, i); error ≤ 2(t + 1)r + r + 2t·r = (4t + 3)r ≤ (4n − 1)r ≤ (1 + 4n)r, using r ≥ 0, which the hypothesis at t = 0 gives (r ≥ average of terms ≥ 0); n = 0 and I = ∅: nothing asked, σ exists as S ≠ ∅; r < 0: hypothesis unsatisfiable | true | none |
| 4.27 Check, common seed | S = I = {1..10}, n = 1 | averages 10/10 = 1 = r; common seed s₀: error 10 > 5 at i = s₀; g(1, i, i) = 90/10 = 9, g(1, i, s ≠ i) = 10/10 = 1; route's σ: error 0 | true | none |
| 4.27 Check, factor 1/2 | μ = x + y on ℝ; factor-1 recursion | 1 > 1/2 at x = 1, y = a = b = 0; G(t + 1) ≤ 2r + 2G(t) gives 2r, 6r, 14r = (2^(t+1) − 2)r | true | none |
| 4.27 Comparison, CN ⇒ midpoint inequality | p = m(x, y), q = m(x, b) | d(p, x)² ≤ d(x, y)²/4; d(p, b)² ≤ (d(b, x)² + d(b, y)²)/2 − d(x, y)²/4; d(p, q)² ≤ d(x, y)²/8 + (d(b, x)² + d(b, y)²)/4 − d(x, y)²/8 − d(x, b)²/4 = d(y, b)²/4 | true | none |
| 4.27 Comparison, converse | ℓ¹ on ℝ², a = (1, 0), b = (0, 1), z = 0 | d(z, m)² = 1; (1 + 1)/2 − 4/4 = 0 | CN fails, as stated | none |
| 1.1(a)–(g) | against HyperfiniteLengthCategoriesPartII §5.14(b)–(d) and §1.2(c)–(d) | (c): Slack_680² ≤ Slack_600 from 2·log Slack_680 < log Slack_600; Cloud_685^c = exp(c·Slack_685) < exp(Slack_680); (e): Q_(K+1) > Q_K^(n+1) ≥ 1 + Q_K^n, Q_0 > (log Q_(K+1))² ≥ 2^n·log Q_(K+1); (d): Slack_i above every power of Q_(K−1), K − 1 = 509999999 ≥ 509999900 | true | none |
| 1.1 Checks | Cloud_0 | exp(Q_K) > H^n as Q_K > n·Q_K^c + 1; not testable by §1.2(e) of that roadmap | true | none |
| 1.2(a)–(d) and Checks | constant family; n = ⌈v(G)⌉ with the standard-part family; n = ⌈v(H)⌉; f = res(min(t, n))·r | (d) from (c): f − a − res(min(t, n))·r, step p ↦ p; second Check: steps res_H(1/n), total 1; rate attained | true | none |
| 2.3(a) tolls | n(a) = max(−slack a, 0) | toll(x ⊓ y) + toll(x ⊔ y) = slack + slack + n + n ≤ toll x + toll y + two G-tiny terms | true | none |
| 2.3(c)–(d), Checks | empty I; pair(⊤, ⊥); identity arrow | join ∅ = (⊥, ⊥); pair(⊤, ⊥) = (⊥, ⊥); join(u_i, u_i) = (⋁u_i, ⋁u_i); D(a ⊔ b, w) = D(a, b ⊔ w) + D(b, w) = D(a, w) for b ≤ w | true | none |
| 2.4(a)–(c) | window of v′ against window of v | pass u = s.lo ⊔ s.hi = s.hi; pass((x_i ⊓ u) ⊔ l) = up(e⁻¹ y_i); same tight sectors between L and L′ | true | none |
| 2.5 and Checks | nil; the list with x(N + 1) = (⊥, ⊤) | bill(nil, i) = res(min(i, N))·toll(south); bill(x, N + 1) = Σ_(0<j≤N) toll(north) = 0 while slack(⊥, ⊤) = dim V | true | none |
| 2.6 and Checks | nil at (0, 0); shifted convention; n = N = 1 | cuts ⊤ at 0, ⊥ at 1; shifted: ⊤ at −1, ⊥ at 0, that is const_(−1); form(1, z)(1) = south ⊔ ((z_1 ⊓ north) ⊔ south) | true | none |
| 2.7(a)–(b) and Checks | weave step; 1 + 1 = 2; m = 0 | weave_j(k) ⊓ c(k) ≤ x(j + 1) ⊓ y(k − j) = c(k + 1) ≤ (x(j) ⊓ y(k − j)) ⊓ c(k); merge(x, x)(k) = x(k) ⊔ x(k − 1) = x(k − 1), north for k ≤ 2 | true | none |
| 2.8 | F(t) = bill(b, t) − bill(a, t) + toll c(t + 1) | F(t + 1) − F(t) = toll(a ⊔ c) + toll(a ⊓ c) − toll a − toll c at t + 1; F(0) = toll x(j + 1); c(k + 1) = south | true | none |
| 3.9 and Checks | read; join; table ⊤ at off, ⊥ at on | lo of a read = w(off) ⊓ w(on); gath of that table = (⊥, ⊥) | true | none |
| 3.10, 3.11(a)–(b), Checks | F = const_r; l = 0 | offsets: merge reads at (2r + n(t), −r − a(t)) = (n(t + 1), −a(t + 1)); X(i, t) = const_(tr) | true | none |
| 4.12(a)–(c), Check | b = 0, 1; m = 1, x = nil, y north to 1 | {2j + 2 − b, 2j + 1 + b} = {2j + 1, 2j + 2}; Z_t = (X + Y)_(2t−b) = mid_(t−b/2); y(2k) north iff k ≤ 0, y(2k − 1) north iff k ≤ 1; distance² = dim O/4 | true | none |
| 4.13 and Checks | n = 2; n = 0 | keep_1(1, 1) = (1, 0); keep_0 ∘ flip_0 = keep_0 on (1, 0); 2^n ≤ exp(iterCap) | true | none |
| 4.14(a)–(c), Checks | S = [2], f = (1, −1) | c·[z > c] ≤ z gives c·π ≤ β ≤ c², π ≤ c; avg = 0 with no ok possible at s = 0; avg d ≤ √dim O + max(M − √dim O, 0)·avg r | true | none |
| 4.15(a)–(d), Checks | X = A = B = const_0, Y = const_2; one seed; n = 0; dim O = 0 | √dim O on both sides; steps of scale(U, 1/m) ≤ (r + (s + s)/2)/m ≤ ε with m ≥ 1 + (r + s)/ε; dim O = 0 gives m = 1 | true | none |
| 5.16(a)–(c), Checks | identity arrow h = (u, u), l = (w, w); arguments exchanged | D(h.lo ⊔ l.lo, l.hi) = D(h.lo, l.hi); unit·(left side) ≤ dim(A ⊓ B) + dim(A ⊔ B) − dim(l.hi ⊓ l′.hi) − dim(l.hi ⊔ l′.hi) = unit·(right side); flow = D(u, w)/dim O ≥ (dim u − dim w)/dim O, equality iff dim(u ⊓ w) = dim w iff w ≤ u | true | none |
| 5.17 and Checks | \|J\| = 1; the extension step | \|K_d\| = 2^(2^(d+1)−1)·\|J\|^(2^d): 2, 8, …, 2^63·\|J\|^32; y(t + 1, (j, u)) = trim(f(c)(y(t, (j, w)))) | true | none |
| 5.18 and Checks | depths 0 to 5 | κ ≤ 2^d/1000: 16/1000 < 1 at d = 4, 32/1000 ≤ 1/4 at d = 5; cut ∈ [−η, 1]; cut(x ⊓ y) + cut(x ⊔ y) ≤ cut x + cut y when both < 1 | true | none |
| 5.19 and Checks | x = 0, 1/1000, 2, 5; x = −3 | tariff = 0, 4999·fineRate/10^6, 6·fineRate, 0; tariff(x) − fineRate·x = fineRate·x(4 − x); load < res(Q_0)/10^6 = fineRate/10^4; nodeBill at the cap = fineRate | true | none |
| 5.20 and Check | roots (n₀, d₀) | score = load(flow(north, south)) < fineRate/10^4; fineRate·p_i ≤ tariff(p_i) gives p_i < 10^(−4); score(i, j) ≤ score(u, r) gives the 2·rent | true | none |
| 5.21 and Checks | tariff identity | tariff(y) − tariff(x) = fineRate·(y − x)(5 − x − y); slope(x)(y − x) − that = fineRate·(y − x)²; mass h − mass l ≥ 0.998 | true | none |
| 5.22 and Check | sum of the seven inequalities; three lines of a plane | 3·energy(s) cancels; remaining right side A(1 − m(a ⊔ b ⊔ c)) + B·m(a ⊓ b) + B·m((a ⊔ b) ⊓ c) + 6·rent; depths 3, 4, 5 within the range of 5.21(c); masses 0 + 1/2 + 1 = 3/2 | true | none |
| 5.23 and Check | F = 1/2, 0.998 | coef·(volume(s) − volume(x)) = (F − flow x)/F; coef = 3 and < 2.003; coef·B ≤ 15·fineRate ≤ 100·fineRate | true | none |
| 5.24 and Check | south, north; variant down((h ⊔ x).lo) | through(l, h ⊔ l) = (l.hi, h.lo ⊔ l.hi); up(image x) = (h ⊓ x).lo ⊔ l.hi; live witness (h ⊓ x) ⊔ l has lo ⊔ l.hi equal to it; variant sends south to ⊤ | true | none |
| 5.25 and Checks | x = 1, y = −1, z = 1; two lines of a plane | 0 tiny, 1 not; apart = 0 + 2 − 2 = 0 and 1 + 2 − 1 = 2; mass(k₁ ⊓ k₂) ≤ mass(b ⊓ b′), mass((k₁ ⊔ k₂) ⊓ a′) ≤ mass(a ⊓ a′) | true | none |
| 5.26 and Check | I = ∅; n = 2r, a = −r | tiles south, north; I × ZSeg(0, n + 1) small at shelf; a is H-moderate | true | none |

### Supplier citations

Every roadmap cited as a supplier is earlier in the merge order. ExtractionOfGaussianFlags and HyperfiniteLengthCategories with its Parts II, III, IV and VI are accepted designs on the board, read there; GlobalAndLocalRegisters at the head of its open pull request. The *Needs:* lines cite GlobalAndLocalRegisters directly; the other rows are the citations the *Needs:* lines make through the Dependencies of the layer.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExtractionOfGaussianFlags §2.5 | yes | yes | ledgerD, iterCap in equipment; (C2), (C4) in its Conventions |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7 and 5.14 | yes | yes | §5.14(b)–(d) give every gap used; §1.2(c)–(d); §2.7(d) |
| 1.2 | HyperfiniteLengthCategoriesPartII §§2.7, 3.8, 4.12 and 4.13 | yes | yes | §4.13(b), (e); §3.8(f); §4.12(a) |
| 1.2 | HyperfiniteLengthCategories §4.13 | yes | yes | overspill; first Check only |
| 2.3 | ExtractionOfGaussianFlags §2.3 | yes | yes | (a) bands and tight, (b) arrows, (d) closure under ⊓ and ⊔ |
| 2.3 | HyperfiniteLengthCategories §§2.5 and 4.10 | yes | yes | §4.10(b): plot over a probe iff legal |
| 2.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | (c), both forms |
| 2.3 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9, 3.14 and 4.16 | yes | yes | §2.8(b) the identity used; §4.16(d) joins, ⊤ on illegal families |
| 2.4 | ExtractionOfGaussianFlags §§2.3, 2.4 and 2.5 | yes | yes | stack and equipment as restated |
| 2.4 | GlobalAndLocalRegisters §4.11 | yes | yes | depth completeness |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§2.8 and 3.13 | yes | yes | §3.13(c): isomorphisms keep dim |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | (a) up, down |
| 2.5 | HyperfiniteLengthCategoriesPartII §§4.12 and 4.13 | yes | yes | §4.12(b) laws of sums; §4.13(b) |
| 2.6 | ExtractionOfGaussianFlags §2.3 | yes | yes | ontoness over testable types |
| 2.6 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | (a), (b) |
| 2.7 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | (d) |
| 2.7 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | (b), the join formula |
| 3.9 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, cases, reindexing, substitution; Check "Depth 0" |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.16 | yes | yes | joins |
| 3.10 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 3.11 | ExtractionOfGaussianFlags §§2.4, 2.5 and 2.7 | yes | yes | §2.7(c) Writes: same quantifiers as 3.11(b) |
| 3.11 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartIV §3.11 | yes | yes | (a): X + Y = Y + X |
| 4.12 | HyperfiniteLengthCategoriesPartIV §§1.4, 3.8 and 3.9 | yes | yes | |
| 4.12 | HyperfiniteLengthCategoriesPartVI §§4.12 and 4.13 | yes | yes | §4.12(c)–(d) floors and codes; §4.13(b) mid |
| 4.13 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 4.13 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 4.14 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 4.14 | HyperfiniteLengthCategoriesPartII §§3.8, 4.10, 4.11 and 4.12 | yes | yes | §3.8(a), (e), (f); §4.11(d); §4.12(d) |
| 4.15 | ExtractionOfGaussianFlags §§2.4 and 2.5 | yes | yes | |
| 4.15 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 4.15 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | (f) |
| 4.15 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | scale |
| 4.15 | HyperfiniteLengthCategoriesPartVI §§4.12 and 4.13 | yes | yes | §4.13(a): the two inequalities (a) is derived from |
| 5.16 | ExtractionOfGaussianFlags §2.3 | yes | yes | bound and width |
| 5.16 | HyperfiniteLengthCategoriesPartII §§2.6 and 2.7 | yes | yes | |
| 5.16 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8 and 3.9 | yes | yes | |
| 5.17 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 5.17 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 5.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (a) |
| 5.18 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7 and 3.8 | yes | yes | |
| 5.19 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 5.19 | HyperfiniteLengthCategoriesPartII §§2.6 and 2.7 | yes | yes | |
| 5.20 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 5.20 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | (e) |
| 5.24 | ExtractionOfGaussianFlags §2.3 | yes | yes | (c): windows and live cuts; the witness of 5.24(b) meets the definition |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | |
| 5.24 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | (a) |
| 5.24 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | (a): dim obj(through(a, b)) = D(b.lo, a.hi), D(up U, up W) = D(U, W) |
| 5.25 | ExtractionOfGaussianFlags §2.7 | yes | yes | (d): apart, bad as restated |
| 5.26 | ExtractionOfGaussianFlags §§2.3, 2.4, 2.5 and 2.7 | yes | yes | §2.7(e) Carries: same quantifiers as 5.26(c) |
| 5.26 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 5.26 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | |

Compared only, opened and found as described: GraphConnectivityAndFlows §4.1 and `TauCeti.IsSubmodular.isSublattice_minimizers` (`TauCeti/Order/Lattice/Submodular.lean`, with the four order hypotheses on addition the contract names); CATZeroSpaces §2.1 and `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`: (1 − t)·d(x, x′) + t·d(y, y′) for t ∈ [0, 1]); MetricPoincareInequalities §2.4 (the CN inequality in the form the derivation uses; its (a) for CAT(0) spaces) and §2.7(d); SamplingFromExpandingNets §§2.14(a) and 2.15(a), (d); HyperfiniteLengthCategoriesPartVI §§2.6(d), 4.13(b)–(d), 4.14(d) and 4.15; HyperfiniteLengthCategoriesPartIII §2.22(c); HyperfiniteLengthCategoriesPartIV §§1.4(a), (e), 3.8 and 3.10, and its planned section at the end of MatroidOptimization Layer 4 (planned there as an addition; a comparison here, not a need). Pinned Mathlib: `PseudoMetric`, `PseudoMetric.nonneg` (hypotheses `[AddCommMonoid R] [LinearOrder R] [AddLeftStrictMono R]`, met by K), `Finite.exists_min`, `Finset.sum_comm`, `Real.log_le_sub_one_of_pos`, each in the file the contract names.

Ownership: no roadmap on main, open head or board package states a midpoint pseudometric or the choice of seeds (search by object and by name: no match); Mathlib has no structure extending `PseudoMetric` by a midpoint map. The consumers ExtractionOfGaussianFlagsPartIII (§§1.2(d), 4.15(c)) and ExtractionOfGaussianFlagsPartIV (§§3.11, 4.15(c)–(d), 5.26(c)) cite sections that exist here with those statements. ExtractionOfGaussianFlagsPartVI is neither on main, nor an open pull request, nor a design; the README says "is planned" and "plans to use" and gives it no ownership.

Dependency check:

    depcheck: 157 roadmaps, 818 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee)
    sections: 0 finding(s) against bc8e8f6e56f4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Policy: the pull request changes only the package's folder; `additions.json` is `{"additions": []}` and the README has no gap, no "must provide", no pull-request number, no `lemma`, no machine path; every section has a locator or says it is written here.

Headline theorems: exact prefix sums and Writes (3.11), Gossip (4.15(c)–(d)), Carries (5.26(c)): not statable, named in the docstring with carriers; consensus in a midpoint pseudometric (4.27): stated.

Filed text: 26 sections compared; departures: none. Notes on three rows: the filed §3 lists GraphConnectivityAndFlows §4.1 among its needs for the closure of tight sectors; the README carries that citation by name and section as a comparison and takes the closure from ExtractionOfGaussianFlags §2.3(d), which proves it for bands, the pinned declaration being stated for functions into a pinned ordered additive structure and R_H modulo its G-tiny elements being no pinned carrier: carried, with the difference said. The filed §§14(a) and 15(b) ask S "internally finite and nonempty"; the README writes "testable … with S nonempty", and testable types are internally finite by definition (HyperfiniteLengthCategories §3.8(b)): carried. The filed §11 is 3.11(b), with the added 3.11(a) beside it and (b) said to follow from it. Statuses are as filed (T1, proved in the collection's development); the end goal of the filed "Why it matters" is the first sentence of the Summary.

Beyond the filed text (reviewed like the rest, all true): clause 3.11(a); section 4.27 with its structure, Checks and comparison; the Checks; the comparisons with MetricPoincareInequalities, SamplingFromExpandingNets and MatroidOptimization.

Source independence: 15 passages compared with 2 sources (12 of OAI26TSF at its cited pages, 3 of OAI26lib in X/DAG/Writes.lean), none shared beyond paragraph titles quoted as locators, formulas and standard names; largest share OAI26lib, 26 of 41 locators; contents compared with OAI26TSF §§13.2.3 and 13.2.8 (two of five layers have a counterpart there, the others none): independent; the folder listing of OAI26lib could not be read, the order of the sections is the one the *Needs:* lines force (2.3 → 2.5 → 2.6 → 2.7 → 2.8 → 3.9 → 3.10 → 3.11; 4.12 → 4.13 → 4.14 → 4.15; 5.16 → … → 5.26).

Research link: Writes, Gossip and Carries are three inputs of the first half of the extraction theorem for Gaussian flags, the manuscript's Theorem 13.5 (OpenAI, 2026, unrefereed), which the collection applies towards zeros and ranks of elliptic L-functions and finiteness of Tate–Shafarevich groups; rests on the README Summary and on OAI26TSF §13, read at the cited pages.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics. Sections 1.1–5.26 and the headlines 3.11, 4.15 and 5.26 are carried by the OpenAI collection (openai/math, Lean, commit 25d68c0; unrefereed; venue read from the manuscript's text and the manifest), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers. The fourth headline, 4.27 with the notion `MidpointPseudometric`, is the roadmap's own ("written here"): neither development states it and no refereed source is cited for it. No cited author matches the pull request's author.

## Not verifiable

- The locators into OAI26lib other than X/DAG/Writes.lean (the files of DAG and Transport named in 25 status lines, and X/DAG/Consensus.lean named for the route of 4.27): only Writes.lean is among the texts available to this pass. In that file iter_mod, stamp, stamp_val and Equipped.writes are present and the proof of Equipped.writes follows the route of 3.11 step by step (focus, a(t) = min(t, l)·r, encoding at offset −r over I × [l + 1], accumulation with N = 2lr, decoding, uniqueness of readings, commutativity of +). The statements of the other sections were checked by computation and against the suppliers instead.
- That the collection's files contain no sorry, axiom or native_decide (Conventions): seen for Writes.lean only.
- Elaboration of `Suggested.lean`: not run in this pass (no Lean command is permitted to it); the elaborated types supplied with the head were compared with the README.

## Source issues

- none

## For the human reviewers

- Scope: section 4.27 and `MidpointPseudometric` are the roadmap's own generalisation of the collection's consensus step (README 4.27, status line "written here"); no refereed source and neither formal development states them; decision 1 does not name them.
- Licence: both sources are machine-written, unpublished texts in the repository openai/math (Apache-2.0 per `sources.toml`, OAI26TSF and OAI26lib); the README restates their statements in its own words.
- Not tested: OAI26lib has the largest share of locators (26 of 41) and only one of its files, X/DAG/Writes.lean, could be read; wording and arrangement were not compared with the others.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7cacae9934c2571337f0f69c61fa4d3b4c6c2c96", "job": "RT-ExtractionOfGaussianFlagsPartII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x66"} -->
