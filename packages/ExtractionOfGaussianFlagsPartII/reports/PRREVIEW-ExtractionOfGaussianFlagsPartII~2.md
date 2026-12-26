# Review of ExtractionOfGaussianFlagsPartII (pull request #9329 at 52c3d51)
**Verdict:** accepted

**Summary.** Possibly out of scope: the fourth headline, 4.27 with `MidpointPseudometric` (the only Lean theorem), is the roadmap's own; no refereed source or formal development states it. Accepted: no finding. The one finding of the previous review (4.14(b) without "I testable") is repaired, and so are its two small corrections and two format notes. The 15 sampled sections agree clause by clause with the collection's declarations, every supplier citation resolves, the Checks recompute, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction (the description still says that ExtractionOfGaussianFlags has no pull request), not blocking. The human reviewers decide the scope of 4.27 and whether the pull request may wait on five suppliers that exist only as board texts.

## C01 — The description says ExtractionOfGaussianFlags is in no open pull request; it now is

The dependencies paragraph of the description names "ExtractionOfGaussianFlags, HyperfiniteLengthCategories with its Parts II, III, IV and VI, and GlobalAndLocalRegisters" and goes on: "The other six suppliers are neither on main nor in an open pull request, so the merge order below cannot list them". ExtractionOfGaussianFlags is now the roadmap of open pull request #9330, so a reader counts one supplier too many as missing from the content repository. At that head its §§2.3(a)–(d), 2.4, 2.5(a)–(b) and 2.7(c)–(f) and the facts (C2) and (C4) of its Conventions state what this roadmap cites, clause for clause.

A text that holds: "ExtractionOfGaussianFlags and GlobalAndLocalRegisters are open pull requests. The other five suppliers, HyperfiniteLengthCategories and its Parts II, III, IV and VI, are neither on main nor in an open pull request; this roadmap cannot merge before they reach main."

## Verified sound

Previous review (at e8ca096), finding by finding:

- R01 (4.14(b) stated for any vertex type): repaired. The head reads "For a trail over a testable I from clean lists, with n G-moderate, Coins(n) testable and N = 2m"; trail_bill and safe (OAI26lib X/DAG/Safe.lean) carry `[Testable I]` and `[Testable (Coins n)]`.
- C01 (Summary's chain): repaired. The head reads "Their proofs pass through VerticalFluxReduction and its Parts II and III, the last of which derives the flux theorem of VerticalFluxReductionPartII from the strictification theorem of VerticalFluxReduction and the extraction theorem"; this is what the Summary of VerticalFluxReduction (board design) says.
- C02 (description: suppliers called consumers): repaired at the time ("The other six suppliers are neither on main nor in an open pull request … this roadmap cannot merge before they reach main"); out of date since for one of the six, see C01 above.
- N01 (guard and stamp): repaired. "The *guard* κ of a forest (5.18) is not a u-guarded matrix of RestrictionSpacesOfStations §1.3, and stamp_n(t) = min(t, n) … is not a stamp of RestrictionSpacesOfStations §1.6"; both sections exist at that roadmap's open head and define those objects.
- N02 (sentence ending in a colon): repaired; the description now lists the three results.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | Q_0 = 2^(2^idx) against (log Q_(K+1))^n; iterCap² against Slack_600000000 | 2^idx exceeds n·idx^(K+2); 2·log Slack_680000000 < log Slack_600000000; Q_(K+1) > Q_K^(n+1) ≥ 1 + Q_K^n | (a)–(g) follow from HyperfiniteLengthCategoriesPartII §5.14(b)–(d); iter_mod, shelf_cmp, rent_dust, budget match | none |
| 1.2 | G < H, n = ⌈v(H)⌉, f(i) = res_H(min(i, n)/n); f = res_G(min(t, n))·r | steps res_H(1/n), G-tiny, yet f(n) − f(0) = 1; (d) holds with equality | n G-moderate needed; descendNat, time_max, descend_max, propagate have the stated hypotheses | none |
| 2.3 | empty I; pair(⊤, ⊥) | join(∅) = pair(⊥, ⊥) = (⊥, ⊥), not ≥ south ≠ (⊥, ⊥); pair(⊤, ⊥) = (⊥, ⊥) | tight_join and pass_join_le ask G-small, H-small, nonempty I, legal z | none |
| 2.6 | n = N = 1; nil at (0, 0); shifted convention | gate at j = 0 is south, at j = 1 (z₁ ⊓ north) ⊔ south; pass nil(0) = ⊤, pass nil(1) = ⊥; shift gives const_(−1) | Reads, ready_form, form_eq (0 ≤ n ≤ N), decode (a G-moderate), encode match | none |
| 2.7 | x north at i ≤ 1, merged with itself; m = 0 | (north ⊓ x(k)) ⊔ (north ⊓ x(k − 1)) = x(k − 1), north iff k ≤ 2: const_2; weave_0 = y | weave_le, ready_weave (size j + n), weave_step (j + 1 ≤ m), Reads.merge match | none |
| 3.11 (headline) | F = const_r; l = 0; sizes of the route | X(i, t) = const_(tr), on [−lr, lr] at t = l; n(t) = 2·min(t, l)·r ≤ 2lr; a(t + 1) = r + a(t) | Equipped.writes proves Writes as ExtractionOfGaussianFlags §2.7(c) states it; (a) is its inner argument | none |
| 4.12 | m = 1, x = nil, y reading const_1, b = 0 and 1 | merge = y; y(2k) north iff k ≤ 0 (const_0); y(2k − 1) north iff k ≤ 1 (const_1); both at (1/2)·√(dim O) from const_(1/2) | within the bound √(dim O); ready_round, bill_round (cap m + m), near_round match | none |
| 4.13 | n = 2; n = 0 | keep_1(1, 1) = (1, 0); flip_0(1, 0) = (0, 0); keep_0 of both = (0, 0); 2^n ≤ e^n ≤ exp(iterCap) | Trail (flip for t ≤ n, step for t < n) and trail match | none |
| 4.14 | S = [2], f = (1, −1) | avg f = 0; indicator average 0 on [2] forces ok at both seeds; f(i, 0) = 1 is not ≲ 0 | f ≥ 0 needed; typical, trail_bill, safe, ensemble match, I testable in all four | none |
| 4.15 (headline) | X = A = B = const_0, Y = const_2; (d) with s = √(dim O) | d(const_1, const_0) = √(dim O) = (0 + 2√(dim O))/2; steps ≤ res(1/m)(r + (s + s)/2) = res(1/m)(r + s) ≤ ε | (a) sharp; mid_dist, d_via, consensus, Gossip, Vertical.gossip, Equipped.gossip match | none |
| 4.27 (headline) | n = 0; I empty; ℝ, S = I = {1, …, 10}, n = 1, Y(1, i, s) = 10 at s = i | error ≤ 2(t + 1)r + r + 2tr = (4t + 3)r ≤ (4n − 1)r; common seed: 10 > 5; g(1, i, i) = 9, g(1, i, s ≠ i) = 1, chosen error 0 | true; r ≥ 0 forced when n ≥ 1 and I nonempty | none |
| 4.27 Checks | μ = x + y; ℓ¹ on ℝ², a = (1, 0), b = (0, 1); CN ⇒ midpoint | 1 > 1/2; recursion G ↦ 2r + 2G gives 2r, 6r, 14r; CN would read 1 ≤ 0; d(m(x, y), m(x, b))² ≤ d(y, b)²/4 | all true | none |
| 5.19 | tariff at 0, 1/1000, 2, 5; node at the cap | 0; (4999/10⁶)·fineRate; 6·fineRate; 0 < 5·fineRate; nodeBill = fineRate | tariff − fineRate·x = fineRate·x(4 − x); Plateau's fields and tariff_floor, rent_dust, load_small, early match | none |
| 5.21 | tariff identity; masses | (5 − 2x) − (5 − x − y) = y − x, so slope(x)(y − x) − (tariff y − tariff x) = fineRate·(y − x)²; mass h ≥ 0.999, mass l ≤ 0.001 | F ≥ 0.998; width, flow_big, Near, Label, tangent, discard_left/right, comp (d < 5) match | none |
| 5.22 | three lines of a plane | masses 0, 1/2, 1 against 1/2, 1/2, 1/2: 3/2 = 3/2; right side B/2 + 6·rent | protocol (labels of depth 2) matches | none |
| 5.23 | F = 1/2; F = 0.998 | coef = 3; coef·B ≤ 3·5·fineRate = 15·fineRate ≤ res_G(Q_0); 1 + 1/0.998 < 2.003 | pay, fair, channel, charge_len, len_price match | none |
| 5.24 | x = south, north; variant down((h ⊔ x).lo) | (south.lo ⊓ (h.lo ⊔ l.hi)) ⊔ l.hi = l.hi = up ⊥; (h.lo ⊓ (h.lo ⊔ l.hi)) ⊔ l.hi = up ⊤; variant sends south to ⊤ | window L = l, H = h ⊔ l; room, read, leaf, payLow, payHigh, loss_ratio match | none |
| 5.26 (headline) | I empty; carry and Equipped.carries | tiles south and north still give a plateau; carry asks shelf-small I, n a size at ledgerD, a H-moderate, G < H | (c) is Carries as ExtractionOfGaussianFlags §2.7(e) states it | none |
| description, dependencies | open pull requests | ExtractionOfGaussianFlags is the roadmap of #9330; five suppliers remain board-only | one sentence out of date | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExtractionOfGaussianFlags §2.5 and Conventions | yes (open head 3e066a8) | yes | ledgerD, iterCap, (C2), (C4) |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7, 5.14 | yes (board design) | yes | 5.14(b): 1 ≺_(log Q_i) Q_0; (d): Slack and Cloud gaps |
| 1.2 | HyperfiniteLengthCategoriesPartII §§2.7, 3.8, 4.12, 4.13; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | 4.13(b) sums of tiny terms; ZSeg |
| 2.3 | ExtractionOfGaussianFlags §2.3 | yes | yes | (a) bands, (b) arrows, (d) closure of tight sectors |
| 2.3 | HyperfiniteLengthCategories §§2.5, 4.10; HyperfiniteLengthCategoriesPartII §4.13; HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9, 3.14, 4.16 | yes | yes | telescoping over internal predicates |
| 2.4 | ExtractionOfGaussianFlags §§2.3, 2.4, 2.5; GlobalAndLocalRegisters §4.11 | yes (open heads) | yes | stacks over I small at ledgerD and G; equipment |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.13; HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | up(down U) = (U ⊓ hi) ⊔ lo |
| 2.5 | ExtractionOfGaussianFlags §2.3 (Check); HyperfiniteLengthCategoriesPartII §§4.12, 4.13; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | identity arrow in the Checks of §2.3 |
| 2.6 | ExtractionOfGaussianFlags §2.3; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | ontoness of pass; 4.12(a) step families |
| 2.7 | HyperfiniteLengthCategoriesPartIV §§1.4, 3.11; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | 4.12(b) join formula for X + Y |
| 3.9, 3.10 | GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategoriesPartIII §4.16; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | reads, constants, ⊓, ⊔, small joins |
| 3.11 | ExtractionOfGaussianFlags §§2.4, 2.5, 2.7; GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategoriesPartIV §§1.4, 3.11; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | §2.7(c) is Writes |
| 4.12 | HyperfiniteLengthCategoriesPartIV §§1.4, 3.8, 3.9; HyperfiniteLengthCategoriesPartVI §§4.12, 4.13 | yes | yes | 4.12(c)–(d) floors and d² ≤ dim V |
| 4.13 | GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 4.14 | GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategoriesPartII §§3.8, 4.10, 4.11, 4.12; HyperfiniteLengthCategoriesPartVI §§4.12, 4.13 | yes | yes | internal means, averages |
| 4.15 | ExtractionOfGaussianFlags §§2.4, 2.5; GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategoriesPartII §3.8; HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §§4.12, 4.13 | yes | yes | 4.13(a): sums and scale of d |
| 5.16 | ExtractionOfGaussianFlags §2.3; HyperfiniteLengthCategoriesPartII §§2.6, 2.7; HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9 | yes | yes | bound, width |
| 5.17–5.20 | GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8, 4.12 | yes | yes | attained extrema, lifts |
| 5.24 | ExtractionOfGaussianFlags §2.3; HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §2.8; HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | §2.3(c) windows and live cuts |
| 5.25 | ExtractionOfGaussianFlags §2.7 | yes | yes | (d) apart, bad |
| 5.26 | ExtractionOfGaussianFlags §§2.3, 2.4, 2.5, 2.7; GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | §2.7(e) is Carries |

Downstream use: Writes(O) for O equipped for P (ExtractionOfGaussianFlags §2.7(c); used by ExtractionOfGaussianFlagsPartIV), 6 clauses: equipped → ExtractionOfGaussianFlags §2.5(b); stack W → ExtractionOfGaussianFlags §2.4; arrow onto W from V depth complete at iterCap → 2.4(c), GlobalAndLocalRegisters §4.11; testable I, l ≤ iterCap G-moderate → HyperfiniteLengthCategories §3.8, 1.1(a); legal F on [−r, r] → HyperfiniteLengthCategoriesPartVI §4.12; running sums → 3.11(a) (2.6(e), 3.10, 2.7(b)).

Downstream use: Gossip(W) for every stack W of an equipped O (4.15(c)–(d); cited by ExtractionOfGaussianFlagsPartIV as §4.15(c)), 6 clauses: n ≤ iterCap → ExtractionOfGaussianFlags Conventions; testable I, legal a, b → HyperfiniteLengthCategories §§3.8, 4.9–4.11; X within [0, 1] → HyperfiniteLengthCategoriesPartIV §1.2; ε > 0 in R_G → HyperfiniteLengthCategoriesPartII §2.6; d and mid → HyperfiniteLengthCategoriesPartVI §4.13; existence → 4.14(c), 4.15(b), 2.4(c).

Downstream use: Carries(O, P) (ExtractionOfGaussianFlags §2.7(e)), 6 clauses: stack W with val dim W not ledgerD-tiny → ExtractionOfGaussianFlags §2.4; |I|ₕ ≤ Cloud_685000000 → 1.1(b); ledgerD-moderate r → HyperfiniteLengthCategoriesPartII §1.2; V′ with P(V′, ok), live cuts → 5.24(a)–(b), ExtractionOfGaussianFlags §2.3(c); flag transfer with factor Q_0 at QS_100 ≤ T ≤ QS_509999900 → ExtractionOfGaussianFlags §2.7(d), 5.25; existence → 5.26(b), 5.20, 2.4(c).

Downstream use: 4.27 in Lean, 5 clauses: pseudometric → Mathlib `PseudoMetric`; midpoint map and inequality → `MidpointPseudometric`; finite nonempty seeds → `Fintype`, `Nonempty`; uniform average → `Finset.sum` divided by `Fintype.card S`; seed choice σ → the conclusion. The statement is in `Suggested.lean` and elaborates.

- Source locators checked: 251 declaration names of the locator lines of 20 sections, in 28 files of XTR/DAG and XTR/Transport read at commit 25d68c0, all present, no file with sorry, axiom or native_decide; the 15 sampled sections compared clause by clause with their declarations (Step, Time, Tight, Join, Form, Decode, Encode, Merge, Writes, Split, Coins, Run, Trim, Safe, Mean, Consensus, Gossip, Log, Potential, Cheap, Orbit, Energy, Network, Descent, Reading, Capacity, Paths, Cargo); 8 OAI26TSF locators of the sample (Definition 13.6 p. 351, OAI26TSF line 17500; §13.2.3 p. 356, line 17761; p. 358, line 17846; Definition 13.15 p. 375, line 18712; the paragraphs on pp. 375–377, lines 18728, 18737, 18769, 18800) match the printed pages and support the comparisons.
- Library declarations opened at the pins (Mathlib 9a422c5b43, Tau Ceti f98bd9c3c20): `PseudoMetric` and `PseudoMetric.nonneg` (Mathlib/Topology/MetricSpace/BundledFun.lean), `Finite.exists_min` (Mathlib/Data/Fintype/Lattice.lean), `Finset.sum_comm` (additive form of `prod_comm`, Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean), `Real.log_le_sub_one_of_pos`, `dist_midpoint_midpoint_le`, `TauCeti.IsSubmodular.isSublattice_minimizers`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`; neither library has a length category at a scale, a hyperfinite index type or `MidpointPseudometric`.
- Cross-roadmap citations resolved: 50 section ids, none missing: ExtractionOfGaussianFlags (4 ids, open head), GlobalAndLocalRegisters §4.11 (open head), HyperfiniteLengthCategories and Parts II, III, IV, VI (8, 10, 9, 7, 5 ids, board designs), and the compared roadmaps MetricPoincareInequalities §§2.4, 2.7, SamplingFromExpandingNets §§2.14, 2.15, SamplingFromExpandingNetsPartII §1.4, ObstructionToMixing §1.5, RestrictionSpacesOfStations §§1.3, 1.6, CATZeroSpaces §2.1, GraphConnectivityAndFlows §4.1; the consumers' citations (§§1.2(d), 3.11(b), 4.15(c)–(d), 5.26(c)) resolve here.
- Automatic checks: every check passed at this head. The dependency check prints `depcheck: 161 roadmaps, 850 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line; the section check prints `sections: 0 finding(s) against 2959c83e5c5b`, reading GlobalAndLocalRegisters at its open head; no change outside the folder; `core = true` with topic math.CO.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning (`sorry`, line 92) and no error; the elaborated types of `MidpointPseudometric` and `MidpointPseudometric.exists_seeds_consensus` match README 4.27 binder for binder, with no section variable; the one-tactic probe (simp, rfl, infer_instance, aesop, a constant seed with simp_all, positivity) fails each time, so the theorem is no padding.
- Filed text: 26 sections compared (board issue 42164); departures: none. §14(b) now carries "I testable", corrected: R01 of the previous review of this pull request (the filed clause has the omission; the board holds no repair report with that row). §3's GraphConnectivityAndFlows §4.1 is carried as a comparison with the closure cited from ExtractionOfGaussianFlags §2.3(d); "S internally finite" of §§14(a), 15(b) is part of "testable" (HyperfiniteLengthCategories §3.8(b)).
- Fingerprints: no unit of the folder changes fingerprint (a new roadmap).

Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartIV, SamplingFromExpandingNetsPartII, SamplingFromExpandingNets and GlobalAndLocalRegisters (the list of open roadmaps by vocabulary; the other two lists are empty); nothing shared. ExtractionOfGaussianFlags owns bands, arrows, stacks, equipment and the statements of Writes and Carries and names this roadmap as the place of their proofs; ExtractionOfGaussianFlagsPartIV cites Gossip here (§4.15(c)) and does not define it; GlobalAndLocalRegisters owns depth completeness. No other roadmap or library declares a midpoint-map structure.

Source independence: 31 passages compared with 2 sources (the 15 sampled statements and 8 further definitions against their OAI26lib declarations and doc-comments; 8 comparison sentences against OAI26TSF at their pages): none shared beyond formulas and the manuscript's paragraph titles used as locators; largest share OAI26lib, 54 of 69 locators (54 file citations of OAI26lib, 15 of OAI26TSF); contents compared with the file lists of XTR/DAG and XTR/Transport: independent. Sections gather one to seven files, several files are split over two or three sections, and the order is forced by the Needs chains 1.2 → 2.3 → 2.5 → … → 3.11, 4.12 → … → 4.15 and 5.16 → … → 5.26.

Research link: Layers 3–5 prove the three properties (exact prefix sums, midpoint iteration, carrying of flags) from which the collection derives the first half of its extraction theorem for Gaussian flags (OpenAI 2026, OAI26TSF Theorem 13.5, p. 350), used there toward finiteness of Tate–Shafarevich groups; rests on the README Summary and on OAI26TSF §13, which I read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (lattice and order theory in hyperfinite length categories). Headlines 3.11, 4.15(c)–(d) and 5.26(c) are declarations of the OpenAI collection (openai/math at 25d68c0: Equipped.writes, Vertical.gossip, Equipped.carries; OAI26TSF an unrefereed preprint), covered by maintainers' decision 1. The fourth headline, 4.27 with `MidpointPseudometric`, is the roadmap's own ("written here"): neither development states it and I found no refereed source, so published and personal mathematics fail there, and no decision covers it. No cited author matches the pull request's author.

## Not verifiable

- HyperfiniteLengthCategories and its Parts II, III, IV and VI were read as board designs (packages/HyperfiniteLengthCategories*/design/README.md); they have no content pull request, so there is no other head to compare.
- The Summary's sentence on VerticalFluxReductionPartII and PartIII was checked against the Summary of VerticalFluxReduction (packages/VerticalFluxReduction/design/README.md); the board checkout holds no README of those two Parts.
- 14 of the 42 files named on locator lines (those of the unsampled sections 2.4, 2.5, 2.8, 3.9, 3.10, 5.16, 5.17, 5.18, 5.20, 5.25) were not reopened in this round.

## Source issues

- none

## For the human reviewers

- **Scope.** 4.27 and `MidpointPseudometric.exists_seeds_consensus` (README lines 404–424; the only theorem of `Suggested.lean`) are the roadmap's own, by the status line "written here"; no refereed source or formal development states them; decision 1 covers the other three headlines.
- **Merge order.** HyperfiniteLengthCategories and its Parts II, III, IV and VI, suppliers of every layer, exist only as board designs; the *Needs:* lines name them through a pointer to the Dependencies paragraphs (Conventions, line 32). This pull request cannot merge before they and #9330 reach main.
