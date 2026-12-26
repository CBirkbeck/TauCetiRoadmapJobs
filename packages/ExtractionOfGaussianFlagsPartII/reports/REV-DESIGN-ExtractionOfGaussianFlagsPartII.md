<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46401#issuecomment-8091924098 -->
Review (claude) of 2ffc990

Verdict: needs_changes

**Source independence:** 19 passages compared with 2 sources (14 comparison sentences against OAI26TSF at their locators; the statements of 2.3, 2.5, 4.15, 5.19 and 5.24 against the declarations and comments of OAI26lib), none shared beyond formulas and declaration names used as names; largest share OAI26lib, 53 of 76 locators (53 file references against 23 page locators of OAI26TSF); contents compared with the file list of its folders XTR/DAG and XTR/Transport: independent (five layers against two folders, sections gather two or three files each, 1.1 draws on seven files of both folders, and the order of sections is forced by the Needs chain 1.2 → 2.3 → 2.5 → 2.6 → 2.7 → 2.8 → 3.9 → 3.10 → 3.11, 4.12 → 4.13 → 4.14 → 4.15 and 5.16 → … → 5.26).

**Research link:** Layers 3–5 prove the three properties (exact prefix sums, midpoint iteration, carrying flags) from which the collection derives its extraction theorem for Gaussian flags (OpenAI 2026, Theorem 13.5 of OAI26TSF), used there toward finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF §13.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the test of published mathematics: Writes, Gossip and Carries are declarations of openai/math (Equipped.writes, Vertical.gossip, Equipped.carries), read at commit 25d68c0; OAI26TSF is an unrefereed preprint. Field: mathematics. No cited author matches the roadmap's author. Fit: the carriers are planned, none is in the pinned libraries.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check on the offset of a reading in 2.6 names the wrong flag: under the shifted convention it states, nil would read const_(−1), not const_1

   The Check exists to pin the offset convention of "reads", so a wrong value in it pins the opposite shift, and an implementer who tests a definition against it would accept the wrong one.

   In the first Check of 2.6 (line 188) the shifted convention is written pass x(i) = X_(a+i−1). With x = nil and a = 0 this gives X_(i−1) = pass nil(i): at i = 0, X_(−1) = pass(north) = ⊤; at i = 1, X_0 = pass(south) = ⊥. A flag with cut ⊤ at −1 and ⊥ at 0 is const_(−1), by the same reading of constants the Check of 2.7 uses (the list that is north at k ≤ 2 reads const_2). The flag const_1 arises from the other shift, pass x(i) = X_(a+i+1), where X_1 = ⊤ and X_2 = ⊥.

   The smallest change: write const_(−1) for const_1 (or keep const_1 and write the convention as X_(a+i+1)). The plan's test "offset" of target 2.6 repeats the sentence and takes the same change. Tested on the instance: with X_(−1) = ⊤ and X_0 = ⊥ the sentence "nil would read const_(−1)" is true, and the Check still separates the stated convention (nil reads const_0) from the shifted one.

2. **F02** (P2) Clause 5.25(c) is stated for every z, where the filed text and the declaration its locator names have z ≥ 0

   The status line of 5.25 says the section is proved in the collection's Lean development, and the filed text is the specification; the clause as written is neither the filed statement nor the proved one.

   The filed text, §25(c) (board issue 42164), reads "For x, y, z ≥ 0, (x + y)/z is T-tiny iff x/z and y/z are". The design (line 633) has "For x, y ≥ 0 and z in a residue field". The declaration named on the locator line, tiny_fork in X/Transport/Tiny.lean, takes three hypotheses, 0 ≤ x, 0 ≤ y and 0 ≤ z (OAI26lib, Transport/Tiny.lean lines 30–31 of that file's text). The three consequences drawn in the same clause divide by dim O ≥ 0, so nothing downstream needs the wider form. The wider form happens to be true (for z < 0 both quotients are ≤ 0 and tininess is symmetric), so no stated result is false; it is a departure from the filed statement and from the proved one.

   The smallest change: "For x, y, z ≥ 0 in R_G", in 5.25(c) and in the plan's statement of target 5.25. If the form for every z is wanted, it is an added statement beside the filed one, said to follow from it by the sign remark above, and not covered by the locator. Tested: with z ≥ 0 restored the clause is word for word the hypothesis list of tiny_fork, and the Check x = 1, y = −1, z = 1 still shows that x, y ≥ 0 is needed.

**Summary.** The design carries the 26 filed sections faithfully, every declaration its locator lines name exists in the collection's Lean files, and the sampled statements survive the computed checks; changes are needed for two small points only. One Check (the offset of a reading, 2.6) computes the wrong flag, and one clause (5.25(c)) drops the hypothesis z ≥ 0 that the filed text and the cited declaration both carry. Both are one-line repairs. There are six small corrections and three format notes, none blocking.

## C01 — The route of 1.1 attributes "iterCap ≤ Q_K" to the fact (C2) of ExtractionOfGaussianFlags, which is a different comparison

In the route of 1.1 (line 62) and the Dependencies of Layer 1 (line 103), "the first comparison of (a)" is said to be (C2). In the Conventions of ExtractionOfGaussianFlags (its design as submitted on the board), (C2) is "every Slack_i exceeds every standard power of Q_509999999", which is clause (d) of 1.1 at i = 680000000. The first comparison of (a), Slack_680000000 ≤ Slack_0 = Q_K, is HyperfiniteLengthCategoriesPartII §5.14(d), which the route already cites one sentence earlier. Say that (C2) is the fact behind (d), and leave (a) to §5.14(d). ((C4) for the last clause of (c) is right.)

## C02 — Two Needs lines omit a section whose definition the statement uses

4.12(c) is about lists that "read" flags at (m, a), a notion defined in 2.6, and its Needs line (line 324) lists 1.2, 2.5, 2.7 and 2.8. 5.17(c)–(d) is about "bounded" sectors and values, defined in 5.16, and its Needs line (line 470) lists 1.1 and 3.9. Both sections are reached today through other needs or are trivial to restate, so nothing is blocked, but a section scheduled from its own line would meet an undefined word. Add 2.6 to the needs of 4.12 and 5.16 to those of 5.17 (and to the two Dependencies paragraphs and the plan's prerequisites); neither edge creates a cycle, since 2.6 needs 1.2, 2.3, 2.5 and 5.16 needs 2.3, 2.4.

## C03 — The Check "Clipping" of 5.18 says that κ < 1 identifies the tight node values; it only certifies them

A reader takes "identifies" as an equivalence. With the route's own η: a bounded node value x with slack(x) = η has a G-tiny slack, so it is tight, while cut(x) = min(η/η, 1) = 1 and κ(x) = 1. The guard's clause in 5.18(a) is the one-way statement (κ < 1 implies tight), and that is all 5.18(c) uses. Write "so that κ < 1 certifies that a node value is tight" (line 498).

## C04 — The Examples of Layer 4 treat an object of dimension 1 as having no proper subobjects

"Flags of an object of dimension 1, where a flag on [0, m] is determined by one integer cut position" (line 422) holds when Sub O = {⊥, ⊤}, which dimension 1 does not give: the axioms of HyperfiniteLengthCategoriesPartIII §2.4 are unchanged when every length is halved, so in the finite-dimensional vector spaces of its §2.22(c) with length dim/2 a plane has dimension 1 and a flag ⊤ ⊇ line ⊇ ⊥ on [0, 2] has two cut positions. (The family's own coarse object has dim O = 1 and many subobjects.) Write "an object whose only subobjects are ⊥ and ⊤ (a line, in the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c))".

## C05 — 2.6(b) can be read as uniqueness at a fixed size only

"A list reads at most one flag at (n, a) for a given a" (line 174). The filed §6(b) has "at (·, a)", and the declaration (Reads.unique in X/DAG/Decode.lean) takes two readings of sizes m and n at the same offset. Write "at a given offset a, whatever the sizes": if x reads X at (m, a) and Y at (n, a), then X = Y.

## C06 — Two comparisons place on p. 375 of the manuscript a passage that stands on p. 376

In the comparisons of 5.17 and 5.22 the paragraph "Varying the two endpoints of the interval" is cited with p. 375. Its heading is on that page, but the splitting of the two cuts by meets and joins with their conjugates under sign changes, and the use of the invertibility of 2, are on the next page (OAI26TSF lines 18749–18756, after the running head of p. 376 at line 18742). Write "pp. 375–376" at both places, in the References entry and in the manifest's locator.

## N01 — Shorthand for another roadmap in the route of 1.1

"with §1.2 there", "(§5.14(b), (d) there)" and "(§5.14(c) there)" (line 62) stand for HyperfiniteLengthCategoriesPartII, while this roadmap has a §1.2 of its own. Write the roadmap's name at each.

## N02 — The planned Lean file

The Conventions bullet "Formal statements" plans a Lean file that states 4.27 alone. 4.27 is true and not a one-line consequence of the library (its proof is an induction with an exchange of sums), but it is not one of the three headlines of the Summary and names none of the roadmap's objects. The package would either keep it as a comparison statement, saying so in the docstring, or state nothing and let the docstring name the three headlines as not statable; both are in order.

## N03 — Wording of one Check

In the Check "No coin" of 4.13, "a trail is the constant y(0) = x" would read better as "the constant family y(t) = x is a trail": for n = 0 the definition constrains only y(0).

## Questions for the author

- 2.3(a) cites the closure of tight sectors under ⊓ and ⊔ from ExtractionOfGaussianFlags §2.3(d), a clause that roadmap's design adds beyond its own filed numbering and that is not yet accepted. If that clause does not survive its review, does 2.3(a) take back the filed route (the last step of the filed §3 route (a))? The citation resolves at the head I read.
- The filed Needs line of §3 lists GraphConnectivityAndFlows §4.1 and the filed Classification says its statement is "applied" to the class of slack modulo the G-tiny elements; the design keeps the citation as a comparison and says it is not applied. I checked that `TauCeti.IsSubmodular.isSublattice_minimizers` asks for an additive preorder on the values and that the route of ExtractionOfGaussianFlags §2.3(d) does not use it; I did not check whether the quotient of R_H by the G-tiny elements could be given that structure in the planned carriers. Is "compared" a choice or a necessity?

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(g) | indices 680000000 vs 0; 685000000 vs 680000000; 600000000 vs 680000000; K − 1 = 509999999 ≥ 509999900; n with 2^21 ≥ 2·10^6 | Slack_680000000 ≤ Slack_0 = Q_K; Cloud_680000000 > Cloud_685000000^c and Slack_680000000² ≤ Slack_600000000 from "1 ≺_(Slack_j) Slack_i, 1 ≺_(Cloud_j) Cloud_i for i < j"; Q_0·Q_509999900^n < Slack_680000000 from "1 ≺_(Q_(K−1)) Slack_i"; Q_0 > (log Q_(K+1))² from "1 ≺_(log Q_i) Q_0"; 1/v(H) < v(G)^(−n) from G < H | all seven hold against HyperfiniteLengthCategoriesPartII §§1.2 and 5.14 | C01 (label of a fact) |
| 1.1 Checks | Cloud_0 = exp(Q_K) against H ≤ exp(Q_K^c) + 1 | Hⁿ ≤ exp(n·Q_K^c + n) < exp(Q_K) | not testable, as stated | none |
| 1.2(a) | n = 0; G = H > ⊥ with f = 0 on standard i, 1 elsewhere; G < H, n = ⌈v(H)⌉, f(i) = res_H(min(i, n)/n) | f(0) ≲ f(0); steps 0, f(n) − f(0) = 1; steps res_H(1/n) with G-tiny value, f(n) − f(0) = 1 | legality and moderateness both needed | none |
| 1.2(d) | f(t, j) = res_G(min(t, n))·r, a = 0 | hypothesis f(t + 1) = f(t) + r, conclusion with equality | sharp | none |
| 2.3(a) | slack(x) = slack(y) = 0, slack(x ⊓ y) = −ε, slack(x ⊔ y) = ε | toll sum on the left ε, on the right 0 | ≲ holds, ≤ fails: the relation stated is the right one | none |
| 2.3(c)–(d) | pair(⊤, ⊥); empty I; identity arrow with z_i = (u_i, u_i) | (⊥, ⊥); join = (⊥, ⊥), below south unless south = (⊥, ⊥); join = (⋁u_i, ⋁u_i), slack 0, pass ⋁u_i | nonemptiness needed and stated | none |
| 2.4(b) | the arrow v′ with south l, north u = l ⊔ u′ | pass u = s.lo ⊔ s.hi = s.hi; for tight l ≤ x ≤ u, up(down(pass x)) = pass x; ((x_i ⊓ u) ⊔ l) passes to (y′ ⊓ s.hi) ⊔ s.lo = y′ for y′ = up(e⁻¹y_i) | band, ontoness, bound and width of v′ hold; windows of v′ are windows of v | none |
| 2.5(b)–(c) | nil; the list with (⊥, ⊤) at N + 1 on the identity arrow | bill(nil, i) = res_H(min(i, N))·toll(south); bill(x, N + 1) = Σ_(0<j≤N) toll(north) = 0 while slack x(N + 1) = dim V | n ≤ N needed and stated | none |
| 2.6 Check 1 | nil at a = 0 under X_(a+i−1) and under X_(a+i+1) | X_(−1) = ⊤, X_0 = ⊥: const_(−1); X_1 = ⊤, X_2 = ⊥: const_1 | the Check's value is wrong | R01 |
| 2.6 Check 2 | n = N = 1 | i = 0: north; i = 2: south; i = 1: south ⊔ ((z_1 ⊓ north) ⊔ south) | as stated | none |
| 2.7 Check | x north at i ≤ 1, merged with itself | (x(0) ⊓ x(k)) ⊔ (x(1) ⊓ x(k − 1)) = x(k − 1) | reads const_2 | none |
| 3.9 | d = 0; table ⊤ at off, ⊥ at on | recursion empty; gath gives pair(⊤, ⊥) = (⊥, ⊥), equal to gath of the table (⊥, ⊥) | gath onto, not injective | none |
| 3.11(a) | F = const_r; l = 0; the route at a control scale D ≠ ledgerD | X(i, t) = const_(tr), const_(lr) at t = l; X(i, 0) = 0 only; the files of the route (Encode, Execute, Prefix, Decode) are stated for an arrow at any D, and Equipped.writes uses equipment only for the arrow and for l being G-moderate | (a) is the content of the proof of (b); box attained | none |
| 4.12 Check | x = nil, y reading const_1, b = 0, 1 | y(2k) north iff k ≤ 0: const_0; y(2k − 1) north iff k ≤ 1: const_1; distance to const_(1/2) is (1/2)√(dim O) | within √(dim O) | none |
| 4.14(a) Check | S = [2], f = (1, −1) | avg = 0; average of the indicator is (number of bad s)/2, so ok everywhere; f(i, 0) = 1 | f ≥ 0 needed | none |
| 4.15(a) | X = A = B = const_0, Y = const_2 | left d(const_1, const_0) = √(dim O); right (0 + 2√(dim O))/2 | equality | none |
| 4.15(b) | the bound | g(t + 1, i, σ) + r + (g(t, a, σ) + g(t, b, σ))/2 ≤ 2res(n)r + r + 2res(n)r | (1 + 4res(n))r | none |
| 4.15(d) | the mesh | step of U ≤ r + (s + s)/2; res(1/m)(r + s) ≤ ε for m ≥ 1 + (r + s)/ε | Gossip holds | none |
| 4.27 | induction; ℝ with S = {1, …, 10}, Y(1, ·, 1) = 10, else 0; S a point | G(t + 1, i) ≤ 2r + (G(t, a) + G(t, b))/2, so G(t, i) ≤ 2tr; error ≤ 2(t + 1)r + r + 2tr = (4t + 3)r ≤ (4n − 1)r; g(1, ·, 1) = 9, g(1, ·, s) = 1, chosen seed error 0, common seed error 10 > 5 | true with the stated hypotheses; I need not be finite | none |
| 5.16 Checks | identity arrow, h = (u, u), l = (w, w) | flow = D(u, w)/dim O ≥ (dim u − dim w)/dim O, equal iff w ≤ u; reversed raw gives 0 for w < u | direction pinned | none |
| 5.17 Check | code counts | 2·(2^(2^(d+1)−1)·card J^(2^d))² = 2^(2^(d+2)−1)·card J^(2^(d+1)); 8 at d = 1, card J = 1; 2^63·card J^32 at d = 5 | as stated | C02 (needs) |
| 5.17(b) | size of scripts | card K^iterCap ≤ exp(iterCap·Slack_680000000) ≤ exp(Slack_600000000) | testable by 1.1(c) | none |
| 5.18(b) | the clip; a node with slack = η | cut ∈ [−η, 1], κ ∈ [0, 1]; κ < 1 gives slack = η·cut, G-tiny; slack = η gives cut = 1, κ = 1 though tight | guard exists; the converse of "κ < 1 implies tight" fails | C03 |
| 5.18(c) | depths 0 to 5 | κ ≤ 2^d/1000: 0.001, …, 0.016 < 1 at depth 4, 0.032 ≤ 1/4 at depth 5 | holds | none |
| 5.19(a) | tariff at 0, 1/1000, 2, 5; logF(−3); load | 0, 0.004999·fineRate, 6·fineRate, 0; 0; 10^6·log Q_(K+1) < Q_0/2 from 2^21·log Q_(K+1) < Q_0 | holds; tariff bound exactly on [0, 4] | none |
| 5.22 | the sum of (i)–(iv); three lines of a plane | Σtf − A(1 − m(a ⊓ b)) − A(1 − m((a ⊔ b) ⊓ c)) − B·m(a ⊔ b ⊔ c) + 6·rent = A(1 − m(a ⊔ b ⊔ c)) + B·m(a ⊓ b) + B·m((a ⊔ b) ⊓ c) + 6·rent; masses 0 + 1/2 + 1 = 3/2 | the stated bound; right side B/2 + 6·rent on the example | none |
| 5.24 | south, north, the variant down((h ⊔ x).lo); the witness of liveness | up(image south) = l.hi = up(⊥); up(image north) = h.lo ⊔ l.hi = up(⊤); variant sends south to ⊤; ((h ⊓ x) ⊔ l).lo ⊔ l.hi = (h ⊓ x).lo ⊔ l.hi | definition pinned; live | none |
| 5.25(c) | x = 1, y = −1, z = 1; z < 0 with x, y ≥ 0 | 0 tiny, 1 not; both quotients ≤ 0, sum tiny iff each is | true for every z, but filed and proved for z ≥ 0 | R02 |
| 5.25(d) | the three labels k₁ = a ⊓ b′, k₂ = a ⊓ b ⊓ c, a′; south as third label for apart | depths 1, 2, 0; m(k₁ ⊓ k₂) ≤ m(b ⊓ b′), m((k₁ ⊔ k₂) ⊓ a′) ≤ m(a ⊓ a′); m((a ⊔ a′) ⊓ south) = 0 | hypotheses of 5.25(b) met | none |
| 5.26(c) | n = 2r, a = −r; I empty | −r is H-moderate as ledgerD ≤ G ≤ H; tiles south and north | Carries as in ExtractionOfGaussianFlags §2.7(e) | none |

## Verified sound

- **Locators into the Lean library.** The locator lines of the 26 sections that have one: 53 file references and 341 declaration names, each found in its file at the cited commit; none of the 42 files of DAG and Transport contains `sorry`, an axiom or `native_decide`. For the sampled targets I read the statements themselves and compared hypotheses: 1.1 (iter_mod and the size comparisons), 1.2 (FitsZ, descendNat, descendZ, time_max, descend_max, propagate), 2.3 (toll_comp, tight_iff, tight_join, pass_join_le, join_le_iff), 2.4 (width_mod, focus, Equipped.focus), 2.5 (Ready, bill, bill_step, clean_of, clean.bill), 3.9 (Braid and its closure rules, IDC.braid, fetch_braid, execute), 3.11 (Equipped.writes and its proof), 4.15 (mid_dist, d_via, consensus, Gossip, Vertical.gossip, Equipped.gossip), 5.17 (Move, move_codes, extend, fit, Forest, forest), 5.18 (Guard, guard, move, warm_compare, mass_est), 5.19 (logF_*, load_*, tariff_floor, rent_dust, Plateau, bill, early), 5.22 (protocol and the five lemmas before it), 5.24 (window, image, read, image_live, payLow, payHigh, the loss lemmas, loss_ratio), 5.25 (len_rule, direct_rule, tiny_fork, tiny_apart, tiny_bad, tiny_apart_pass, apart_rule, bad_rule). The only mismatch is R02. 4.27 has no locator by design; I checked it by hand (table).
- **Locators into the manuscript.** All 14 comparison locators: Theorem 13.5 (line 17455, p. 350), Definition 13.6 (17500, p. 351), §13.2.3 (17761, p. 356) with the common coin (17773) and the single history (17777), "Controlling the errors in repeated midpoint averages" (17846, p. 358) with the halving over the coin (17852) and the zero-score replacement (17861), §13.2.8 (18703, p. 375), Definition 13.15 (18712), "Testing inclusions" (18728), "Varying the two endpoints" (18737), "Choosing the endpoints" (18769, p. 376), "Comparing costs" (18800, p. 377). The running heads at lines 17323, 18688, 18742 and 18794 show that printed pages equal page positions. One page slip: C06.
- **Supplier citations.** Every section and clause cited on a Needs line or in a route was opened and states what is used: HyperfiniteLengthCategories §§2.5, 3.8(b), 4.10(b), 4.13; HyperfiniteLengthCategoriesPartII §§1.2(b)–(e), 2.6(a)–(b), 2.7(b), (d), 3.8(a), (e), (f), 4.10(b), (d), 4.11(c), (d), 4.12(a)–(d), 4.13(b), (c), (e), 5.14(b)–(d); HyperfiniteLengthCategoriesPartIII §§2.7(a), (d), 2.8(a)–(b), 3.9(c), 3.13(c), 3.14(b), 4.16(d); HyperfiniteLengthCategoriesPartIV §§1.4(a), (d), (e), 3.8(d), 3.9, 3.10, 3.11(a); HyperfiniteLengthCategoriesPartVI §§2.6(d), 4.12(a)–(d), 4.13(a)–(d), 4.14(a), (d), 4.15 (accepted designs on the board, in the merge order); GlobalAndLocalRegisters §4.11 with its Check on depth 0 (open roadmap, at its head); ExtractionOfGaussianFlags §§2.3(a)–(d) with its Check on the identity arrow, 2.4, 2.5(a)–(b), 2.7(c)–(e) and its Conventions (its design as submitted on the board, head 9e7825a, not yet accepted). The compared sections exist: GraphConnectivityAndFlows §4.1 and CATZeroSpaces §2.1 on main, SamplingFromExpandingNets §§2.14(a), 2.15(a), (d) and MetricPoincareInequalities §2.7(d) at their open heads.
- **Library names at the pins.** `Finite.exists_min` (Mathlib/Data/Fintype/Lattice.lean), `Finset.sum_comm` (Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean, the additive form of `prod_comm`), `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean), `TauCeti.IsSubmodular.isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean): all five exist with the stated content. The README gives no declaration of its own a backticked name.
- **Duplication.** Neither pinned library has length categories at a scale, vertical arrows, tight sectors or depth completeness; a search of main and the open roadmaps for tight sectors, midpoint iteration and prefix sums of flags finds nothing, and "Gossip" only the gossip runs of SamplingFromExpandingNets §2.15(a), which the Conventions keep apart. No statement restates one of Mathlib, Tau Ceti or another roadmap; the closure of tight sectors is cited from its owner.
- Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters; nothing shared (gossip runs and consensus along nets are SamplingFromExpandingNets §2.15; depth completeness is GlobalAndLocalRegisters §4.11 and is cited; Gossip(O), lists, the channel are this roadmap's alone).
- **Supplier order.** Dependency check: `candidate: ExtractionOfGaussianFlagsPartII is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)`; `depcheck: 151 roadmaps, 778 edges, 0 problem(s)`. No UPWARD or CYCLE line. Section check: `sections: 73 finding(s)`, all 73 of the form `UNRESOLVED: … <roadmap> §<id>: no roadmap has that name`, for ExtractionOfGaussianFlags (16), HyperfiniteLengthCategoriesPartII (25), PartIII (12), PartVI (9), PartIV (6) and HyperfiniteLengthCategories (5); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; GlobalAndLocalRegisters was read at its open head. The plan declares no gap and none is needed. No never-cite roadmap is cited. Citations on Needs lines and in Dependencies paragraphs carry the roadmap's full name and a sign.
- **Completeness.** Every section has its hypotheses in its own sentences, a Needs line, a status and a locator (4.27 says it has none); each layer ends with Examples and Dependencies; the 50 Checks were recomputed and 49 are true and test something (R01 is the other; C03 a wording). The five layers are what the three headlines need, worked backwards; the order of the sections is the chain of their Needs lines.
- **Headlines.** Writes (3.11), Gossip (4.15(c)–(d)) and Carries (5.26(c)); none is statable at the pins, as the Conventions say (N02 for the planned file). Elaboration: not available (this lane does not elaborate), and a design has no Lean file.
- Downstream use: Writes for equipped objects (3.11(b); filed Scope), 9 clauses: equipped → ExtractionOfGaussianFlags §2.5(b); stack → its §2.4; testable I → HyperfiniteLengthCategories §3.8; l ≤ iterCap → its Conventions and HyperfiniteLengthCategoriesPartII §5.14; r G-moderate → HyperfiniteLengthCategoriesPartII §1.2; legal F → HyperfiniteLengthCategories §§4.9–4.11; flags on [−r, r] → HyperfiniteLengthCategoriesPartVI §4.12; 0 and + → HyperfiniteLengthCategoriesPartIV §§1.3–1.4; Writes(O) → ExtractionOfGaussianFlags §2.7(c).
- Downstream use: Gossip (4.15(c)–(d); consumers Parts III and IV), 8 clauses: n ≤ iterCap → as above; testable I, legal a, b → as above; flags within [0, 1] → HyperfiniteLengthCategoriesPartIV §1.2; ε > 0 in R_G → HyperfiniteLengthCategoriesPartII §2.6; d and mid → HyperfiniteLengthCategoriesPartVI §4.13; the arrow → ExtractionOfGaussianFlags §2.3(b); depth complete → GlobalAndLocalRegisters §4.11; the property → 4.15(c).
- Downstream use: Carries for equipped objects (5.26(c); consumer Part IV), 8 clauses: stack with val dim W not ledgerD-tiny → ExtractionOfGaussianFlags §2.4 and HyperfiniteLengthCategoriesPartII §1.2; card bound Cloud_685000000 → HyperfiniteLengthCategoriesPartII §5.14; r ledgerD-moderate → §1.2 there; recipient and P(V′, ok) → ExtractionOfGaussianFlags §2.5(a); flag transfer with factor Q_0 → its §2.7(d); the scales QS_100 to QS_509999900 → its Conventions; live cuts as ok → its §2.3(c); Carries(O, P) → its §2.7(e).
- Source independence: 19 passages compared with 2 sources (14 comparison sentences against OAI26TSF at their locators; the statements of 2.3, 2.5, 4.15, 5.19 and 5.24 against the declarations and comments of OAI26lib), none shared beyond formulas and declaration names used as names; largest share OAI26lib, 53 of 76 locators (53 file references against 23 page locators of OAI26TSF); contents compared with the file list of its folders XTR/DAG and XTR/Transport: independent (five layers against two folders, sections gather two or three files each, 1.1 draws on seven files of both folders, and the order of sections is forced by the Needs chain 1.2 → 2.3 → 2.5 → 2.6 → 2.7 → 2.8 → 3.9 → 3.10 → 3.11, 4.12 → 4.13 → 4.14 → 4.15 and 5.16 → … → 5.26).
- Research link: Layers 3–5 prove the three properties (exact prefix sums, midpoint iteration, carrying flags) from which the collection derives its extraction theorem for Gaussian flags (OpenAI 2026, Theorem 13.5 of OAI26TSF), used there toward finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF §13.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the test of published mathematics: Writes, Gossip and Carries are declarations of openai/math (Equipped.writes, Vertical.gossip, Equipped.carries), read at commit 25d68c0; OAI26TSF is an unrefereed preprint. Field: mathematics. No cited author matches the roadmap's author. Fit: the carriers are planned, none is in the pinned libraries.
- Filed text: 26 sections compared; departures: R02.

### Filed text, section by section

All 26 filed sections (board issue 42164) are carried at the id k.N with every clause letter. Rows that differ from "reworded, same statement, status and citations":

| Filed | Here | Result |
| --- | --- | --- |
| §3(a), closure of tight sectors | 2.3(a) | cited: ExtractionOfGaussianFlags §2.3(d); the filed citation of GraphConnectivityAndFlows §4.1 is kept, in the Comparison and not on the Needs line (second question above) |
| §6(b) | 2.6(b) | reworded; C05 |
| §11 | 3.11(b) | same; 3.11(a) added beside it and (b) said to follow from it |
| §14(a), §15(b) "S internally finite" | 4.14(a), 4.15(b) | same: testable includes internally finite (HyperfiniteLengthCategories §3.8(b)) |
| §18–§23 letters c, Q, excess, bill | κ, Qfee, pexcess, nodeBill | renamed only, with the reason in the Conventions |
| §25(c) | 5.25(c) | strengthened: R02 |
| "Why it matters", end goals | Summary, first sentence | carried, in the README's words |

Beyond the filed text: clause 3.11(a), section 4.27, the 50 Checks, and the comparisons with MatroidOptimization, SamplingFromExpandingNets, MetricPoincareInequalities and the two Tau Ceti declarations. All were checked as above.

## Not verifiable

- ExtractionOfGaussianFlags is a design under review on the board, neither accepted nor in the merge order; its sections were read at the head of its submission and may change.
- The Lean library was read as text; nothing was built, here or by the author.
- Automatic checks set aside as false positives: the 73 UNRESOLVED lines of the section check, which report that six supplier roadmaps have no folder in the content repository yet; every one of those citations was resolved by hand against the supplier's design (above).

## Source issues

- none

## For the human reviewers

- **Order of the family.** This roadmap cites ExtractionOfGaussianFlags on the Needs lines of 10 of its 27 sections; that roadmap is a design under review on the board, absent from the merge order, so the order check places this one after GlobalAndLocalRegisters without knowing it must follow Part I.
- **Not tested.** 4.27 and 3.11(a) are the design's own statements, in no source; 4.27 is elementary and was verified by hand, 3.11(a) is the content of the library's proof of Writes. Neither is a headline.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2ffc990b2498fee658652004c1589765ac5a6ff0", "job": "REV-DESIGN-ExtractionOfGaussianFlagsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
