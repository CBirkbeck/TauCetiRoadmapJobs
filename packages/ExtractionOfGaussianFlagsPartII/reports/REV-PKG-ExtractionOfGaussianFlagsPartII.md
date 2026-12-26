<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46582#issuecomment-8095276772 -->
Review (claude) of 46138e9

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics. Writes, Gossip and Carries are declarations of openai/math at commit 25d68c0 (Equipped.writes, Vertical.gossip, Equipped.carries; unrefereed, OAI26TSF an unrefereed preprint), which the maintainers' decision 1 covers. The fourth headline, 4.27 with `MidpointPseudometric`, is by the README's own words not a statement of that development; it cites no source and I found no refereed one. The published-mathematics test fails for that headline alone and no decision covers it. No cited author matches the roadmap's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 2 sources (the 15 comparison sentences against OAI26TSF at their locators; the statements of 2.6, 4.13, 4.14, 4.15(c), 5.17 and 5.19(b) against the declarations and doc-comments of OAI26lib), none shared beyond formulas, declaration names used as names and one five-word phrase ("midpoint iteration … to any precision", OAI26lib X/DAG/Gossip.lean line 21); largest share OAI26lib, 26 of 41 locator lines; contents compared with the file lists of its folders XTR/DAG (24 files) and XTR/Transport (18 files): independent (sections gather one to seven files, Paths.lean, Cheap.lean, Decode.lean and Capacity.lean are each split over two sections, 1.1 draws on both folders, and the order is forced by the chains 1.2 → 2.3 → 2.5 → 2.6 → 2.7 → 2.8 → 3.9 → 3.10 → 3.11, 4.12 → 4.13 → 4.14 → 4.15 and 5.16 → … → 5.26 of the Dependencies paragraphs).

**Research link:** Layers 3–5 prove the three properties (exact prefix sums, midpoint iteration, carrying of flags) from which the collection derives the first half of its extraction theorem for Gaussian flags (OpenAI 2026, OAI26TSF Theorem 13.5), used there toward finiteness of Tate–Shafarevich groups; rests on the README Summary and on OAI26TSF §13, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the fourth headline (4.27, the only Lean statement) is the roadmap's own, carried by neither the collection nor a refereed source. The package is accepted: no finding. The 26 filed sections are carried as filed, the 15 sampled sections agree clause by clause with the declarations of the collection's Lean development, every supplier citation resolves, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking.

Source independence: 21 passages compared with 2 sources (the 15 comparison sentences against OAI26TSF at their locators; the statements of 2.6, 4.13, 4.14, 4.15(c), 5.17 and 5.19(b) against the declarations and doc-comments of OAI26lib), none shared beyond formulas, declaration names used as names and one five-word phrase ("midpoint iteration … to any precision", OAI26lib X/DAG/Gossip.lean line 21); largest share OAI26lib, 26 of 41 locator lines; contents compared with the file lists of its folders XTR/DAG (24 files) and XTR/Transport (18 files): independent (sections gather one to seven files, Paths.lean, Cheap.lean, Decode.lean and Capacity.lean are each split over two sections, 1.1 draws on both folders, and the order is forced by the chains 1.2 → 2.3 → 2.5 → 2.6 → 2.7 → 2.8 → 3.9 → 3.10 → 3.11, 4.12 → 4.13 → 4.14 → 4.15 and 5.16 → … → 5.26 of the Dependencies paragraphs).

Research link: Layers 3–5 prove the three properties (exact prefix sums, midpoint iteration, carrying of flags) from which the collection derives the first half of its extraction theorem for Gaussian flags (OpenAI 2026, OAI26TSF Theorem 13.5), used there toward finiteness of Tate–Shafarevich groups; rests on the README Summary and on OAI26TSF §13, which I read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics. Writes, Gossip and Carries are declarations of openai/math at commit 25d68c0 (Equipped.writes, Vertical.gossip, Equipped.carries; unrefereed, OAI26TSF an unrefereed preprint), which the maintainers' decision 1 covers. The fourth headline, 4.27 with `MidpointPseudometric`, is by the README's own words not a statement of that development; it cites no source and I found no refereed one. The published-mathematics test fails for that headline alone and no decision covers it. No cited author matches the roadmap's author.

## C01 — The first three fields of `MidpointPseudometric` are Mathlib's `PseudoMetric M K`, which the package neither uses nor cites

An implementer of 4.27 would define a second bundled pseudometric with values in an ordered field beside the one Mathlib has, and a reader of the supplier contracts is not told that the carrier exists. `PseudoMetric X R` (`Mathlib/Topology/MetricSpace/BundledFun.lean`) is a structure with the function `toFun : X → X → R` and exactly the laws `refl'` (`d x x = 0`), `symm'` and `triangle'`, for `[Zero R] [Add R] [LE R]`; the fields `d`, `d_self`, `d_comm` and `d_triangle` of the structure in `Suggested.lean` (lines 60–68) and the first sentence of the definition in README 4.27 (line 406) restate them.

The smallest change: let the structure extend `PseudoMetric M K` (keeping `μ` and `d_mid`), say in 4.27 that a midpoint pseudometric is a Mathlib `PseudoMetric` with values in K together with a midpoint map, and add the declaration to "From Mathlib". I wrote that form (the structure extending `PseudoMetric M K`, the theorem with `P.toFun` for `P.d`, importing `Mathlib.Topology.MetricSpace.BundledFun`) and it elaborates at the pin with `sorry` as its only warning. If the separate structure is deliberate, one clause saying how it differs from `PseudoMetric` would do.

## C02 — Two pointers name a place that does not hold the object

A reader who follows them finds the neighbouring clause or another roadmap. In "From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI" (README line 757) the bullet for §4.13(a) ends with "mid(X, Y) = scale(X + Y, 1/2)"; in that roadmap's accepted design, clause (a) of §4.13 has the pseudometric with the bounds for sums and scalings, and the definition of mid is the opening of clause (b). In the module docstring of `Suggested.lean` (lines 34–35) the named size `iterCap` is located in HyperfiniteLengthCategoriesPartII §5.14, whose text never mentions it: that section has the sequence Slack_i, and `iterCap = Slack_680000000` is a constant of the Conventions of ExtractionOfGaussianFlags, as the README's own Conventions say (line 36).

The smallest change: "§4.13(a)–(b)" in the contract bullet, and in the docstring "the named size `iterCap` (ExtractionOfGaussianFlags, Conventions; a term of the sequence Slack_i of HyperfiniteLengthCategoriesPartII §5.14)". The Dependencies paragraphs cite §4.13 and §5.14 as whole sections and need no change.

## N01 — "toll" has two other meanings in neighbouring roadmaps

The "Words with other meanings" bullet (line 38) separates fourteen words from their namesakes but not toll: SamplingFromExpandingNetsPartII §1.4(c) has toll_y(p) = mass(p) − Σ_i mass(p ∩ {y = i}) of a predicate, and ObstructionToMixing §1.5 the toll of a move of shapes. Would one clause there help a reader who comes from those texts?

## Verified sound

**Elaboration.** `lake env lean` on `packages/ExtractionOfGaussianFlagsPartII/Suggested.lean` from the content repository: one warning, `declaration uses 'sorry'` at line 95; no error. No `set_option`, no sorry'd data, one structure with a real body, one proved `example` (the real line is an instance), one sorried theorem. The six imported Mathlib modules exist at the pin. The two elaborated signatures were compared with README 4.27: same binders (`Field K`, `LinearOrder K`, `IsStrictOrderedRing K`, `Fintype S`, `Nonempty S`, any `I`, `n : ℕ`, `r : K` with no sign condition), same conclusion; no section variable is involved.

**Headline theorems and padding.** Headlines of the Summary: exact prefix sums and Writes (3.11), Gossip (4.15(c)–(d)), Carries (5.26(c)), consensus in a midpoint pseudometric (4.27). The first three are named in the module docstring as not statable, each with the carriers it lacks; a search of the pinned Tau Ceti for length categories finds no file, and no roadmap on main declares them. The fourth is stated. One-tactic probe on the only sorried theorem, on a copy of the file: `simp` (no progress), `rfl`, `infer_instance`, `exact?`, `aesop`, `simp_all` and the constant choice of seeds all fail. It is not padding and it is no stand-in: the docstring names each not-statable headline and states nothing in its place; 4.27 is a section of the README with its own statement.

**Adversarial pass.** Values computed by me; "Lean" means the declaration of OAI26lib opened at commit 25d68c0.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 named sizes | (c) second clause; (d); Check on directions | Slack_680000000² ≤ Slack_600000000 by the gap Slack_i > Slack_j^n (i < j); rent bound needs Q_0·Q_509999900^n < Slack_680000000, the fact (C2) at index 680000000; Cloud_685000000^c < Cloud_680000000 since Slack_680000000 > c·Slack_685000000 | agree with HyperfiniteLengthCategoriesPartII §5.14(b)–(d) and Lean iter_mod, rent_dust, fit | none |
| 1.2 descent | (a) without legality: f = 0 on standard i, 1 elsewhere, n = ⌈v(G)⌉; (a) without moderateness: f(i) = min(i, n)/n, n = ⌈v(H)⌉; (d) with f = res(min(t, n))·r | steps 0, f(n) − f(0) = 1; steps 1/n G-tiny, total 1; f(t) = res(t)·r, equality | both negative controls refute the weakened statement; Lean descendNat, time_max, descend_max, propagate have exactly the README's hypotheses | none |
| 2.3 tolls and joins | empty I in (d); pair(⊤, ⊥); identity arrow | join = (⊥, ⊥), tight only if south = (⊥, ⊥); pair = (⊥, ⊥); join(u_i, u_i) = (⋁u_i, ⋁u_i), pass = ⋁u_i | Lean tight_join and pass_join_le carry `[Nonempty I]` and legality of z; tight_iff is the stated equivalence | none |
| 2.4 focus | (a) with a = south, b = north | D(north.lo, south.hi)/unit, the bound axiom itself | Lean width_mod, focus, Equipped.focus: control scale D in (b), ledgerD and depth iterCap in (c) | none |
| 2.5 Check on the size bound | identity arrow, x north up to N, (⊥, ⊤) at N + 1, south after | bill(x, N + 1) = Σ_(0<j≤N) toll(north) = 0; slack x(N + 1) = dim V | x is ready of size N + 1 and not clean: n ≤ N is needed in (c) | none |
| 2.6 reading | nil at (0, 0); shifted convention; form(1, z) | pass nil(0) = ⊤ = 0_0, pass nil(1) = ⊥ = 0_1; shifted gives ⊤ at −1 and ⊥ at 0, the flag const_(−1); form(1, z)(1) = south ⊔ ((z_1 ⊓ north) ⊔ south) | Lean Reads (four fields), Reads.unique with two sizes m, n and one offset, decode with `G.Mod a`, form_reads with N = n | none |
| 2.7 merge | x = y the list of const_1 | merge(x, x)(k) = x(k) ⊔ x(k − 1) = x(k − 1): north for k ≤ 2 | reads const_2 at (2, 0) = const_1 + const_1 | none |
| 2.8 bill of a merge | m = 0 | bill(y, n) ≲ 0 + bill(y, n) | Lean bill_merge: hypotheses 0 ≤ n, m + n ≤ N, both lists ready | none |
| 3.11 prefix sums | l = 0; F = const_r; generality of (a) | X(i, 0) = 0 only; X(i, t) = const_(tr), at t = l on [−lr, lr] and within no smaller box; Lean accum and execute are stated for `V.IDC d`, `len ≤ d`, any d | (a) is what the Lean proof of Equipped.writes proves after its first line; (b) is `Writes` of ExtractionOfGaussianFlags §2.7(c) word for word (n ≤ iterCap, r G-moderate, box [−nr, nr]) | none |
| 4.12 Check | m = 1, x = nil, y the list of const_1 | merge = y; b = 0: y(2k) north iff k ≤ 0 (const_0); b = 1: y(2k − 1) north iff k ≤ 1 (const_1); both at (1/2)·√(dim O) from const_(1/2) | within the bound √(dim O) of (c), Lean near_round | none |
| 4.13 coins | n = 2: keep_1(1, 1), flip_0, keep_0; n = 0 | (1, 0); (0, 0); (0, 0) = keep_0(1, 0); one coin sequence, trail = constant family | Lean Trail (five fields: flip law for t ≤ n, step for t < n), trail needs `V.IDC iterCap`, n ≤ iterCap, I testable | none |
| 4.14 typical seeds | S = [2], f = (1, −1) | avg = 0, yet f(i, 0) = 1 is not ≲ 0 and an average 0 of indicators over [2] forces ok everywhere | f ≥ 0 is needed; Lean typical has it; "S internally finite" of the filed text is part of testable (HyperfiniteLengthCategories §3.8(b)) | none |
| 4.15 consensus, Gossip | (a) at X = A = B = const_0, Y = const_2; one seed; n = 0 | √(dim O) on both sides; factor 1; constant family | Lean mid_dist, d_via, consensus (0 ≤ r, bound (1 + 4·res n)·r), Gossip (n ≤ iterCap, within [0, 1], ε > 0), Vertical.gossip (ledgerD ≤ G, `V.IDC iterCap`), Equipped.gossip | none |
| 4.27 consensus | route recomputed; r < 0; I empty; n = 0; S a point; S = {1..10} with one outlier; factor 1 in place of 1/2; 3000 random instances on ℝ | G_(t+1) ≤ 2r + G_t gives 2t·r; error ≤ 2(t + 1)r + r + 2tr = (4t + 3)r ≤ (1 + 4n)r for t < n; r < 0 makes the hypothesis false unless n = 0 or I = ∅; g = 9 at the outlier and 1 elsewhere, errors 0 and 10; recursion G_(t+1) ≤ 2r + 2G_t gives (2^(t+1) − 2)r; largest observed error/r = 3.63 with no violation of (4t + 3)r | true as stated, in README and Lean alike; every Check holds | C01 |
| 5.16 mass and flow | identity arrow, h = (u, u), l = (w, w); arguments exchanged; dim O = 0 | flow = (dim u − dim(u ⊓ w))/dim O ≥ (dim u − dim w)/dim O, equality iff w ≤ u; exchanged: 0 for w < u; all masses 0 | Lean flow_ge for tight h, l; flow_nn needs bounded; mass_north needs 0 < dim O; flow_bound and dim_pos from "val dim O not D-tiny" | none |
| 5.17 forest | code counts | K_0 = 2·J, K_(d+1) = 2·K_d²: K_1 = 8 for one tile, K_5 = 2^63·J^32 | matches the closed form 2^(2^(d+1) − 1)·J^(2^d); Lean Move (four constructors), move_codes, extend, fit, Forest, forest | none |
| 5.18 guard | depth induction; d = 8 | κ ≤ 2^d/1000: 32/1000 ≤ 1/4, 16/1000 < 1; 256/1000 > 1/4 | Lean Guard (legal on node values, [0, 1], 0 on tiles, tight below 1, submodular below 1), guard (J testable nonempty, G < H, tiles legal and tight), move, mass_est | none |
| 5.19 tariff | x = 0, 1/1000, 2, 5 | 0; 4999/10^6·fineRate; 6·fineRate; 0 < 5·fineRate | fineRate·x ≤ tariff(x) exactly on [0, 4] | none |
| 5.20 plateau | score at the roots; identification | p = q = 0, score = load(flow(north, south)) < fineRate/10000; then fineRate·p < fineRate/10000 gives p, q ≤ 1/1000 and bills < fineRate | Lean plateau: J small at shelf, `V.IDC iterCap`, G < H, live, tiles legal and tight, north and south among them | none |
| 5.21 energy | numbers of (a); tariff identity | mass h ≥ 0.999, mass l ≤ 0.001, F ≥ 0.998; slope(x)(y − x) − (tariff y − tariff x) = fineRate·(y − x)² | Lean width, flow_big, strong, tangent, discard_left/right, diagonal, comp (d < 5) | none |
| 5.22 protocol | the sum of the seven inequalities; three lines of a plane | 3·energy(s) cancels, tf-terms leave B·mass(a ⊓ b) + B·mass((a ⊔ b) ⊓ c) + A·(1 − mass(a ⊔ b ⊔ c)) + 6·rent; masses 0, 1/2, 1 against 1/2 three times | the stated bound; (iv) balanced at 3A/2 + 3B/2 | none |
| 5.23, 5.24 | coef at F = 1/2 and 0.998; image at south and north | 3 and 2.002; up(image south) = l.hi = up ⊥, up(image north) = h.lo ⊔ l.hi = up ⊤ | coef·B ≤ 15·fineRate ≤ res(Q_0); the window (l, h ⊔ l) meets ExtractionOfGaussianFlags §2.3(c) with the live witness (h ⊓ x) ⊔ l | none |
| 5.26 carrying | I empty; (c) against the supplier | tiles north and south alone give a plateau; r ledgerD-moderate, |I|ₕ ≤ Cloud_685000000, factor Q_0, scales QS_100 to QS_509999900, dim V′ > 0, cuts ok | Lean chart, carry (`H.Mod a`, size at ledgerD, I small at shelf), Equipped.carries; (c) is `Carries` of ExtractionOfGaussianFlags §2.7(e) word for word | none |

**Sources: the seeded sample.** For 1.1, 1.2, 2.3, 2.4, 2.6, 2.8, 4.13, 4.14, 4.15, 5.16, 5.17, 5.18, 5.20, 5.21 and 5.26 every file the Locator line names was opened at commit 25d68c0 and every named declaration is there with the hypotheses the README states (rows above). I also opened Prefix, Execute, Split, Braid, Join, Log and Potential. None of the 48 files (24 of XTR/DAG, 18 of XTR/Transport, and Vertical, BaseSpec, Stack, FirstSpec, Bad, FlagTransfer) contains `sorry`, `axiom` or `native_decide`. OAI26TSF: Theorem 13.5 on p. 350 (line 17455), Definition 13.6 "Comparator rule" on p. 351 (line 17500), §13.2.3 on p. 356 with the one fair coin for all vertices (lines 17761–17773), "Controlling the errors in repeated midpoint averages" on p. 358 with the halving over the coin and the zero-score replacement (lines 17846–17861), §13.2.8 and Definition 13.15 on p. 375 (lines 18703, 18712), "Testing inclusions by direct decompositions" on p. 375, "Varying the two endpoints of the interval" on pp. 375–376 with the tree of depth T₁₂ (line 18737), "Choosing the endpoints by a potential function" on p. 376 with the square-root amplification, the bound 100 and the potential (line 18769), "Comparing costs for the two lengths" on p. 377 with 2C·log d·µ (line 18800). Printed page numbers read from the running heads equal the page positions.

**Library declarations opened at the pin.** `Finite.exists_min` (`Mathlib/Data/Fintype/Lattice.lean`); `Finset.sum_comm` (the additive form of `Finset.prod_comm`, `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`); `Real.log_le_sub_one_of_pos` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`); `TauCeti.IsSubmodular.isSublattice_minimizers` (`TauCeti/Order/Lattice/Submodular.lean`, with the four order hypotheses on addition the contract describes); `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`, for t ∈ [0, 1], so t = 1/2 gives the midpoint inequality); `PseudoMetric` (C01). The two backticked names of the roadmap's own are declared in `Suggested.lean`.

**Supplier citations.** ExtractionOfGaussianFlags and HyperfiniteLengthCategories with its Parts II, III, IV and VI are accepted designs on the board, earlier in the merge order, on main nowhere and in no open pull request; each was read in `packages/<Name>/design/README.md`. GlobalAndLocalRegisters was read at the head of the open pull request that adds it. The Needs lines name the roadmaps and the Dependencies paragraphs list the sections; one row per pair.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExtractionOfGaussianFlags §2.5 | yes | yes | ledgerD, iterCap in (b); (C2), (C4) in its Conventions |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7, 5.14 | yes | yes | order of scales, moderate and tiny; small types testable; the gaps of Q, Slack, Cloud |
| 1.2 | HyperfiniteLengthCategoriesPartII §§2.7, 3.8, 4.12, 4.13 | yes | yes | 4.13(b), (e) at the ambient scale with a smaller one; 3.8(f) |
| 2.3 | ExtractionOfGaussianFlags §2.3 | yes | yes | (a), (b), (d) and the identity arrow of its Checks |
| 2.3 | HyperfiniteLengthCategories §§2.5, 4.10 | yes | yes | transfer; 4.10(b) plots over a probe |
| 2.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | (c) in both forms |
| 2.3 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9, 3.14, 4.16 | yes | yes | 2.8(b) second identity; 4.16(d) with the value ⊤ for illegal families |
| 2.4 | ExtractionOfGaussianFlags §§2.3, 2.4, 2.5 | yes | yes | windows, stacks, equipment |
| 2.4 | GlobalAndLocalRegisters §4.11 | yes | yes | depth completeness |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.13 | yes | yes | monotonicity of D; isomorphisms keep dim |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | up(down U) = (U ⊓ hi) ⊔ lo |
| 2.5 | HyperfiniteLengthCategoriesPartII §§4.12, 4.13 | yes | yes | |
| 2.6 | ExtractionOfGaussianFlags §2.3 | yes | yes | ontoness of pass over testable types |
| 2.6 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | (a), (b) |
| 2.7 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | (d) |
| 2.7 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | (b), the join formula |
| 3.9 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, cases, reindexing, substitution; its Check on depth 0 |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.16 | yes | yes | |
| 3.10 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 3.11 | ExtractionOfGaussianFlags §§2.4, 2.5, 2.7 | yes | yes | Writes is 2.7(c) |
| 3.11 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartIV §3.11 | yes | yes | (a): commutativity, 0 + X = X |
| 4.12 | HyperfiniteLengthCategoriesPartIV §§1.4, 3.8, 3.9 | yes | yes | codes of sums, shifts and scalings in 3.8(d) |
| 4.12 | HyperfiniteLengthCategoriesPartVI §§4.12, 4.13 | yes | yes | floors and d through codes; mid |
| 4.13 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 4.13 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 4.14 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 4.14 | HyperfiniteLengthCategoriesPartII §§3.8, 4.10, 4.11, 4.12 | yes | yes | ε_G, extrema, internal means, approximation, averages |
| 4.15 | ExtractionOfGaussianFlags §§2.4, 2.5 | yes | yes | |
| 4.15 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 4.15 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | |
| 4.15 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | |
| 4.15 | HyperfiniteLengthCategoriesPartVI §§4.12, 4.13 | yes | yes | 4.13(a) has both bounds; mid is defined in 4.13(b) (C02) |
| 5.16 | ExtractionOfGaussianFlags §2.3 | yes | yes | the bound on the unit and the width bound |
| 5.16 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7 | yes | yes | |
| 5.16 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9 | yes | yes | modularity in 2.7(d) |
| 5.17 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 5.17 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 5.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (a): products of small types |
| 5.18 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8 | yes | yes | |
| 5.19 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 5.19 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7 | yes | yes | |
| 5.20 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 5.20 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | (e) |
| 5.24 | ExtractionOfGaussianFlags §2.3 | yes | yes | (c): windows and live cuts |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | |
| 5.24 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | |
| 5.24 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | dim obj(through(a, b)) = D(b.lo, a.hi) |
| 5.25 | ExtractionOfGaussianFlags §2.7 | yes | yes | apart, bad, flag transfer in (d) |
| 5.26 | ExtractionOfGaussianFlags §§2.3, 2.4, 2.5, 2.7 | yes | yes | Carries is 2.7(e) |
| 5.26 | GlobalAndLocalRegisters §4.11 | yes | yes | |
| 5.26 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | |

Sections 2.8, 5.21, 5.22 and 5.23 cite this roadmap only, and 4.27 Mathlib only. The routes use no section their Dependencies entry omits (checked section by section). The comparisons resolve too: GraphConnectivityAndFlows §4.1, CATZeroSpaces §2.1 and MatroidOptimization Layer 4 on main; MetricPoincareInequalities §§2.4 and 2.7(d) and SamplingFromExpandingNets §§2.14(a), 2.15(a) and 2.15(d) at their open heads; the Lovász section is the one the accepted design of HyperfiniteLengthCategoriesPartIV plans for the end of MatroidOptimization Layer 4, cited by layer and description.

**Dependency check.** Output: `depcheck: 155 roadmaps, 807 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (pull request 9167 at e7d3cee)` and `sections: 0 finding(s)`. No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

**Duplication audit.** Nothing of 1.1–5.26 is in the pinned libraries (no length category, scale or flag at the pin). 4.27: Mathlib has `PseudoMetric` (C01) and `dist_midpoint_midpoint_le'` for normed affine spaces, an instance of the midpoint inequality and not the theorem; Tau Ceti has Busemann convexity for CAT(0) spaces, cited as a Check; no pinned or roadmap statement chooses seeds. MetricPoincareInequalities declares `IsCNMidpoint`, the CN inequality on a `PseudoMetricSpace`: a different law (squares, one base point), compared in 4.27, and no fully qualified name is shared. `additions.json` holds no addition and the folder has no `additions/`. No gap token and no "must provide" line occurs.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters, ObstructionToMixing, RestrictionSpacesOfStations (and MetricPoincareInequalities, which the README compares); nothing shared (gossip runs and consensus along nets are SamplingFromExpandingNets §2.15; depth completeness is GlobalAndLocalRegisters §4.11 and is cited; "toll" in two of them is another object, N01).

**Completeness and form.** 27 sections, each with a Needs line, a status and, for 1.1–5.26, a locator; five layers with Examples and Dependencies; 4.27 has a complete route from two Mathlib lemmas and no source, as the README says. Every Check was recomputed (rows above and, beyond the sample, 2.5, 2.7, 3.9, 3.11, 4.12, 5.19, 5.22, 5.23, 5.24, 5.25): all true, and each fails for the variant it names. No LaTeX delimiter, pull-request number, date, machine path or HTML anchor in the README, the Lean file or the manifest. `metadata.toml` has `core = true` under `math.CO`. The manifest records both cited works; it was not changed by this review.

Downstream use: Writes(O) for an equipped O (ExtractionOfGaussianFlags §2.7(c), used by ExtractionOfGaussianFlagsPartIV), 6 clauses: stack W → ExtractionOfGaussianFlags §2.4; arrow onto W from a depth complete object → 2.4(c); testable I and legal F on [−r, r] → HyperfiniteLengthCategoriesPartVI §4.12; l ≤ iterCap G-moderate → 1.1(a); running sums → 3.11(a) through 2.6(e), 3.10, 2.7(b); X(i, 0) = 0 → 2.6(b).

Downstream use: Gossip(W) for every stack W of an equipped O (4.15(c)–(d), cited by ExtractionOfGaussianFlagsPartIII and PartIV at §4.15), 5 clauses: definition → 4.15(c); arrow and depth completeness → 2.4(c); ensemble with averaged error √(dim O) → 4.14(c); one seed per time and vertex → 4.15(b); rescaling to ε → HyperfiniteLengthCategoriesPartVI §4.12(c)–(d) and §4.13(a).

Downstream use: Carries(O, P) (ExtractionOfGaussianFlags §2.7(e), used by ExtractionOfGaussianFlagsPartIV at §5.26(c)), 7 clauses: stack with val dim W not ledgerD-tiny → 2.4(c); I small at shelf → 1.1(b); reading by lists → 2.6(e); plateau → 5.20 through 5.26(a); window, V′ = obj(w), dim V′ > 0, ok = live → 5.24(a)–(b) and ExtractionOfGaussianFlags §2.3(c); lengths with factor Q_0 → 5.25(a); the bad implication → 5.25(d). In Lean none of the three is statable at the pins, for the reasons the docstring gives; 4.27 is stated and elaborates.

Filed text: 26 sections compared; departures: none. (Board issue 42164, §§1–26: every statement, status and locator is carried. The closure of tight sectors of §3(a) is cited from its owner, ExtractionOfGaussianFlags §2.3(d), and the filed citation of GraphConnectivityAndFlows §4.1 is kept by name and section as the Comparison of 2.3; "S internally finite" of §14(a) and §15(b) is contained in "testable"; the renamings κ, nodeBill, Qfee and pexcess of §§18–23 separate homonyms; the manuscript's source lines are replaced by printed pages. The end goal of "Why it matters for the library" opens the Summary.)

## Not verifiable

- The suppliers ExtractionOfGaussianFlags and HyperfiniteLengthCategories with its Parts II, III, IV and VI exist only as accepted designs on the board. The citations were resolved against those designs; their packages and ports may still renumber or reword a clause.
- The collection's Lean development was read as text; nothing was built, so "proved in the collection's Lean development" rests on the files containing no `sorry`, `axiom` or `native_decide` and on the declarations having the stated types.
- Beyond the seeded sample, the Locator lines of 2.5, 2.7, 3.9, 3.10, 4.12, 5.19 and 5.22–5.25 were checked for the declarations of their statements only, not name by name.

## Source issues

- none

## For the human reviewers

- **Scope.** 4.27 and `MidpointPseudometric` are the roadmap's own (README line 424: "not a statement of the collection's Lean development"), listed as the fourth headline (Summary, line 10) and the only theorem of `Suggested.lean`; no source is cited for them.
- **Scope.** The design review of this roadmap told the humans that 4.27 was not a headline; the package made it one so that the Lean file states a headline (its report, "Headline theorems").
- **Licence.** Both sources are machine-written texts of the repository openai/math (Apache-2.0 by its LICENSE file, read by the filer; manifest class `author-page`); neither is refereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "46138e93524b1a33724f30d4a5d9d7b62450e335", "job": "REV-PKG-ExtractionOfGaussianFlagsPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
