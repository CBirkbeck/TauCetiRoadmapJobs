<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43298#issuecomment-7976580506 -->
Red team round 2 pass a (claude) of c88a7b5

Verdict: needs_changes

**Source independence:** 10 passages compared with 2 sources (ATG Section 9.1, Section 9.2, Lemmas 10.2, 10.3 and 14.1, Theorems 9.1 and 12.1; the docstrings and comments of Euc/Frame.lean, Speed/Box/Market.lean and Speed/Assemble.lean in OAI26lib), none shared; largest share OAI26lib, 37 of 51 locators; contents compared with the module tree of OAI26lib under HeckeWeil/Flats and with the section list of ATG: independent (Speed/Assemble feeds Layers 1, 3, 4 and 11–14, Speed/Radix Layers 5–7, and the order of the layers is forced by the needs lines 4.2 → 7.4 → 7.5 → 12.1 → 14.1 and 9.2 → 10.2 → 14.2).

**Research link:** The speed class is one input of the induction on the dimension by which the OpenAI collection obtains flats over ℚ; its manuscript counterpart is the acceleration theorem (OpenAI, Arithmetic tensor geometry, 2026, Theorem 9.1). Rests on the README Summary, ATG Section 9 and Speed/Assemble.lean of OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib and ATG, unrefereed, read at commit 25d68c0 of openai/math. Field: mathematics (circuits, combinatorics, tensor prices). No cited author or owner matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed citation of Part IV for stable sorting is still pointed at BooleanCircuitsAndBitArithmetic, although Part IV is now the cited supplier and states it

   A reader who follows the needs lines of 7.4, 12.1 and 13.1 lands on a bound for circuits on bit words, while the three sections use stable sorting of encoded records as a map with a gate count in the sense of 0.4; and the supplier that states exactly that lists this roadmap as its user without being cited for it.

   The filed text (board issue 40870) cites Part IV for stable sorting in four places: the preamble ("Part IV §4: stable sorting by keys and its circuits"), the needs of §7 ("Part IV §4 (the stable sorting permutation)"), step 6 of §12 ("stable sorting, Part IV §4(ii)", with "Part IV §§2, 4, 5" in its needs) and the route of §13(b) ("Part IV §4(ii)", with "Part IV §§2–4, 6, 7" in its needs). The README cites instead BooleanCircuitsAndBitArithmetic §§9.1 and 9.2 (7.4, line 617), §9.2 (12.1, line 879; 13.1, line 906), and its Scope section (line 1011) puts "the family's bounds for stable sorting" of ArithmeticTensorProductFormulaPartIV §4.2 among what is left to other roadmaps and not used. That choice was made when Part IV could not be cited. Round 1 changed this for every other object of the preamble (0.1–0.6, 0.8, 0.9 now cite Part IV), and Part IV at its open head has the section: its 4.2(ii) states that, for keys in an encoded linearly ordered set and data in an encoded set, both of finite width, with σ = `Tuple.sort` of the keys, the maps (κ, δ) ↦ δ∘σ, κ ↦ σ and κ ↦ σ⁻¹ have Gates with C_sort of explicit arguments; it derives this from BooleanCircuitsAndBitArithmetic §§9.2 and 9.3. That is the statement 13.1(b) uses ("sorting src by dst gives tgt" is δ∘σ at κ = dst) and step 6 of 12.1 uses (grids sorted by room). Part IV's own list of consumers names its 4.2(ii) as used here. So the citation is re-pointed to another roadmap that covers the same ground one level down, which the rules on the filed text count as a departure whether or not a result becomes false.

   Smallest repair: on the *Needs:* lines of 7.4, 12.1 and 13.1, and in the Dependencies paragraphs of Layers 7, 12 and 13, cite ArithmeticTensorProductFormulaPartIV §4.2 (its clause (ii)) for stable sorting with its gate count; add §4.2 to the subsection "From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV" of the supplier contracts with what is used; and take "the family's bounds for stable sorting" out of the Scope line that says they are not used (batched lookup, §3.3, §7.4 and Layer 9 stay there). BooleanCircuitsAndBitArithmetic §9.1 may stay in 7.4 for the one fact that the filed route does not attribute to Part IV, the uniqueness of the table accepted by an order check with ties broken by position. The row of the filed-text table for this citation then reads `cited: ArithmeticTensorProductFormulaPartIV §4.2`; the repair of round 1 recorded the present citation as "as filed", which it is not. Tested on the instance of the Check of 13.1: dst = (1, 2, 0), σ = `Tuple.sort` dst = (2, 0, 1), src∘σ = (1, 0, 0), which is 4.2(ii) at κ = dst, δ = src.

**Summary.** One finding (P2) and two format notes. Both findings of round 1 are repaired, and the repair introduced no false statement: the recalls of Layer 0 agree, clause by clause, with ArithmeticTensorProductFormulaPartIV as it stands now (its open head has moved since the repair compared the two texts). The finding is what that repair left half done: one filed citation of Part IV, the one for stable sorting, is still pointed at another roadmap. The mathematics of Layers 1–14 and of the three supplier additions was recomputed (table below) and stands.

## The findings of round 1 at this head

| earlier finding | state | witness at this head |
| --- | --- | --- |
| pass a, F01 (P2): the contract line of ExpanderGraphsPartII §2.1 stated peeling without the expansion hypothesis | repaired | `## Exact supplier contracts`, line 1071: "(2) under expansion A up to size K with A > 0 and A ≥ 2r/3, and \|S\| ≤ K, the rounds … empty S after ⌊log₂\|S\|⌋ + 1 rounds; and for every S whose rounds reach ∅, edges chosen … have distinct right ends". On r = 3, A = 2, S = {i} with three edges at one right vertex the clause no longer applies (\|N(S)\| = 1 < 2). The matching half needs no expansion, as in the unit and in `injOn_of_peel`. |
| pass b, F01 (P2): eight sections of Layer 0 had a second owner, ArithmeticTensorProductFormulaPartIV | repaired, by citing Part IV | 0.1–0.6, 0.8 and 0.9 open with "… are those of ArithmeticTensorProductFormulaPartIV §…", carry *Needs:* lines to those sections and the status "notation for …"; the Scope section lists the objects under "Left to other roadmaps". Compared again with Part IV at its present head (table "Supplier citations"): no constant, quantifier or clause label differs. No cycle: no *Needs:* line of Part IV cites this roadmap. One filed citation of Part IV was not brought back with the others: S01. |
| pass a, C01 and pass b, N01 (needs lines of 5.1, 5.2, 7.2 cite a layer) | settled as the repair says | lines 458, 478, 584 cite the layer with a description, "which this roadmap adds" is gone; routes, Status and Dependencies cite §§2.1, 3.3 and 5.3 |
| pass a, C02 (Check of 0.3 silent on H) | repaired | line 116: b = 4, z = 0, "holds when H ≥ 1", and the case H = 0 (certificate by (vii): 2^5·1 ≤ 2^5 and 1 ∈ 2^(−5)·ℤ; cut condition z + 5 ≤ 0 fails) |
| pass a, C03 (markets, quotes, frames of Part VI) | repaired | Conventions, "Words", last sentence; Part VI §§3.1, 3.5, 1.2 read at its open head and described correctly |
| pass a, C04 (7.5 followed ATG Lemma 10.3 clause by clause) | repaired | line 633, own wording; ATG line 2533–2537 compared, no run of shared words beyond "of length L ≥ N" |
| pass a, C05; pass b, C03, N02 (unit 2.1: relation to the supplier's predicate, reference to 3.1) | repaired | `additions/unique-neighbours-and-peeling.md`: the comparison at m = n and the Check n = m = 2, r = 1. Checked against `isBipartiteVertexExpander` and `isBipartite_n_r_vleft` of the supplier's `Suggested.lean` on main: for the multidigraph of E, `neighbourhoodOfSet` of S is E(S × [r]) and "A·#s ≤ #N(s) or K < #s" is "#s ≤ K implies A·#s ≤ #N(s)". |
| pass a, N01, N02, N03; pass b, C01, C02 | repaired | unit's needs line; §1.5 "Laws" cited in 0.4, 1.1, 3.2, 4.2 (the bullet exists in BooleanCircuitsAndBitArithmetic §1.5); route of 0.1 gone; "ATG Section 9.1, p. 35" (ATG line 1740 follows the head of page 35); route of 9.2(ii) |

## N01 — In Conventions, "Clause labels", the sentence "Each label occurs once in its layer" does not hold in Layer 0, where (a), (b) and (i) each occur in several sections (0.4 and 0.9; 0.1, 0.2, 0.3, 0.5); the next sentence explains why. Would read "in each of Layers 1–14".

## N02 — Tips, poles and Tip_k are defined in Conventions, "Points and views", with no pointer; the filed text has them from Part IV's notation, and Part IV defines them in its Conventions, "Points", with the same words. One clause ("as in ArithmeticTensorProductFormulaPartIV, Conventions") would tie the two.

## Adversarial pass: record

`Suggested.lean` declares nothing (a module docstring and an empty namespace); the nine declarations of `additions/*.lean` are in the table. Instance context of the additions: fully qualified names, no section variables; E : Fin n × Fin r → Fin m, K : ℕ, A : ℝ; `Fintype`, `Nonempty` and measurability binders explicit.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 recall against Part IV 1.1(a), 1.2(b), (i), (ii) | g, tower, order of eventualities | g = 10^18; S = 2^dS, dp = M·S, dJ = S², dH = 10·dJ, dT = S⁴, h = p^10000, P = 2^h·h/s⁴, q = H/p^20; M, then R0, R, dS | agree | none |
| 0.1 Check, thresholds | R = g·R0, dS = g²·R0 | g²·R0 < 2^R0 for R0 ≥ 10^36 | holds | none |
| 0.2 recall; Checks | z = 0; 0, 2^(−z), 2^(1−z) | \|x − y − d\| ≤ 1/2; d ≠ 0 leaves ≥ 2^z − 2^(1−z) ≥ 1 | hold | none |
| 0.3 recall; Check | f = 1, lo = 5, L = 1, m = 5; H = 1, H = 0 | cut at b = 4, z = 0: 5 ≤ 5 and 5 ≤ 5H; H = 0: z + 5 ≤ 0 false, certificate by (vii) | holds | none |
| 0.4 recall; Checks | n = 2, w = 1; dst = (1, 2, 0), src = (0, 0, 1) | 2!·2² = 8 of 64; tgt = (1, 0, 0), other reading (0, 1, 0) | hold | none |
| 0.5 recall; Check, negative costs | each rule with a negative total | mul: a + b < 0 forces one factor 0; mix: a < 0; place: r·a < 0 with r > 0; pull keeps a | holds | none |
| 0.6, 0.8 recalls; Checks | k = 1, A = {0, 1}; E bits per axis | 2·1 = 2; Σ_i 2·E = 2kE | hold | none |
| 0.7 against the library's frame file | fields and both clauses of validity | M ≥ L ≥ 1, h, m ≥ 1; caps positive, ≥ distance of marks, = 2M at antipodes; (edge) right side h·2·credit − k·L + k·probe + η; (chain) (k/m)·Σ probe + h·Σ catalysts ≤ h·m·2·credit + k·L + η | agree | none |
| 0.7 Check, zero price | k ≥ 1; k = 0 | 0 ≤ 4k·h_F·M_F − k·L + η as L ≤ M_F; no tip at k = 0, and a pair exists on a one-point set | holds | none |
| 0.9 recall; Check | D = ∅, μ = 0 | ticket 1, charge 0 ≤ z + B, mass 0 | holds | none |
| 1.1(b), (c), Checks | sign −1, slot 0 disabled, slot 1 invalid | weight −1·1·0 = 0, visits 1; resize_1 product 1 against 0 | hold | none |
| 2.1(c), (e), Check | direction of "sees at least"; \|Y\| = 1, 3 | V × U finer than the pull-back of V × W; fees 0 and 2·‖p − q‖ | hold | none |
| 3.1(b′) | z + m = 0; z + m > 0 | 1 ≤ L1·(b + 1); z + 1 + L2·boost·m ≤ r^(1 500 100 000)·(b + 1) + 1 ≤ r^(3·10^9)·(b + 1) | holds | none |
| 3.1(a′), one term | \|x\| ≤ 2^m, x ∈ 2^(−m)·ℤ | 2^(−m)·ℤ ⊆ 2^(−L1·m)·ℤ and ⊆ 2^(−L2·boost·m)·ℤ | holds | none |
| 4.1, 4.2 Checks | a = (0, 0, 1), b = (1, 0, 0); p = {2} | π(2) = 0, two permutations; compact_p(2) = 0; squeeze_1 of two enabled calls: weight 0 | hold | none |
| 5.1(a) | r = 16, A = 13, K ≤ n/2^256, m ≥ n/2^101 | e^14·2197 ≈ 2^31.3; left ≤ 2^(−480.7)·n³; right ≥ 2^(−304.6)·n³ | holds | none |
| 5.1(b), 5.2 | from §2.1(1), (2) | 13·\|S′\| ≤ 3·\|S\|; 2^R ≥ 2\|I\| > \|a\|; a single vertex with ≥ 13 images among 16 edges has ≥ 10 private edges | hold | none |
| 6.1 | \|a\|, \|b\| ≥ sparse + 1 | (1 − 2^(−512))^(2^520·\|I\|) ≤ e^(−256·\|I\|); 4^\|I\| < e^(256·\|I\|) | holds | none |
| 6.2(b), (c) | equal sizes; sparse(I) ≥ 1 | free counts equal; children(I) ≥ 2^156, so J is nonempty | hold | none |
| 7.1 Check; 7.5 | D = d = 2^(10^9); k = 128(D − 1) | 3·10^15 ≤ 2^(10^9); t^k·b = 2^(dD); 2^20·D ≥ 256(D − 1) + 1; 2 000 009 ≤ 10^15 at D = 1 | hold | none |
| 7.2(b), (b⁺), Check | I = {0, 1}, x = z = {0}, t = 1, v = 0 | identity 1/2 > 1/4, transposition −1/2; m′ − S′ = \|σ⁻¹(x) ∩ z\| − \|x\|\|z\|/\|I\|; e^(−t) − 1 + t ≤ t²/2 | hold | none |
| 7.3 Check; 7.4 count | \|I\| = 1; B = t^k | y = u; 2t^k + (2k − 1)·t^k = (2k + 1)·t^k | hold | none |
| 9.1 against the library's market file | base, wires, costs, data | h + m·h_F = 2^d; self-moves min(cap, ς); m closing links (0, x) → (m, x); bridges (0, o) → (1, δ_a) of cost 0; ε = P^(−1000); B₁ ≤ r, B₂ ≤ S | agree | none |
| 9.2(i) | pair (row 0, row 1) | payload + h·bill ≤ 2h_F·credit − k·L + k·y + margin + (h − h_F)·2·credit = rate₁ + k·y; rate₁ ≥ 3k·L > 0 | holds | none |
| 9.2(ii) | chain of rows; C_K | step distance 0; Σ_a C(a)·lot·Σ_j diag ≤ (k/m)(v + excess)·max; m·lot·C_K(a) ≤ width + m·lot, sum ≤ k·v + 2k·m·lot | holds | none |
| 9.2(iii), (iv) | v·margin; excess·rate₂; sizes | w; ≤ 12·w/P^95; 3w + 2w + B₁ + B₂ ≤ 7w as r, S ≤ s^105 ≤ w | hold | none |
| 10.1 and Check | rows μ + (i mod 2)·e; k = 1, L = M_F = 1 | probe ρ_a at every i; k·ρ_a ≤ k·L + η and 1 + k·L ≤ k·ρ_a + η give 1 ≤ 2η; 0.414 and 0.586 | holds | none |
| 10.2 step 1, step 5, Check | factor = 8(h + m·h_F)·D_M | 16·k·M_F·(h + m·h_F)·D_M·b·w on both sides; 7 + 32 = 39 hops, as transport ≥ (room − 32)·hop | hold | none |
| 11.2 | radius 1 | 2kE − g + 8k·⌈log₂\|I\|⌉ ≤ 2kE − g′ | holds | none |
| 12.1 step 1 | (src.d, dst.d, D_M, src.n, dst.n, src.w) | D_M ≥ 2^(10^9) as M ≥ 10^18; 10^6·(10000·M·S + 104·S) ≤ 2^S ≤ dst.d; per block Φ(D_M)·volume ≤ r0·volume | hypotheses of 7.1 met | none |
| 12.1 step 5, Check | grids·base_grid; deal (1, 1, 2, 5) | grids·cells·src.B = T·P = E; L·E/r^40 ≤ G·E; 12 ≤ 19 | hold | none |
| 13.1, 13.2 | d = h, t = 1; i = 0, S; dst = (1, 2, 0) | calls = G/s^108 ≥ s^32; 10000·M·S = 10000·dp; σ = (2, 0, 1), src∘σ = (1, 0, 0) | hold | S01 for the citation |
| 14.1 against the library's assembly file; 14.2 | R0 ≥ Φ(D_M); k = 1 | 2^R0 > R0; the library's `speed` takes the size condition and `Boxed`, its class term the box class | agree | none |
| addition §2.1 (1), (2), Lean | r = 0; S = ∅; r = 2 stall at A = 1 | 0 + 0 ≤ 0; `Nat.log 2 0 + 1 = 1` round of ∅; S′ = S | hold | none |
| addition §3.3, Lean | n = K = 1, m = 16, r = 4, A = 2 | 4e³ ≈ 80.3 ≤ 85.3; bracket [e^(1+A)·A^(r−A)·n·s^(r−A−1)/m^(r−A)]^s rederived from (en/s)^s·(em/(As))^(As)·(As/m)^(rs); true failure 2^(−12) | holds | none |
| addition §5.3 (1), (2), Lean | population (1, 0), one draw; \|ι\| = 0; K = ∅ | cosh(1/2) = 1.1276 ≤ 1.1331; 1 ≤ 1; nothing to prove; the sum binds before the subtraction in both statements | hold | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | ArithmeticTensorProductFormulaPartIV §§1.1 and 1.2 | yes, open head | yes | 1.1(a), 1.2(b), (i), (ii), both T1 there |
| 0.2 | ArithmeticTensorProductFormulaPartIV §2.1; ArithmeticTensorPrices §3.1 | yes, open head; yes, main | yes | 2.1(a), (i)–(vii), same hypotheses |
| 0.3 | ArithmeticTensorProductFormulaPartIV §2.2 | yes | yes | 2.2(b), (i)–(vii) |
| 0.4 | ArithmeticTensorProductFormulaPartIV §§3.1 and 3.2 | yes | yes | 3.1(a), 3.2(b); validity tgt(dst(i)) = src(i) |
| 0.4 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2 and 7.3 | yes, open head | yes | derivations and the bullets "Circuits" and "Laws"; offset code; encodings; options |
| 0.5 | ArithmeticTensorProductFormulaPartIV §5.1; ArithmeticTensorProductFormula §3.1 | yes | yes | eight rules, 8·k·r in (mix), 5.1(i) |
| 0.6 | ArithmeticTensorProductFormulaPartIV §§6.1, 7.1 and 7.2 | yes | yes | 6.1(a), (b), 7.2(b); partitions are defined in the opening of its Layer 7 and their existence is in the status of 7.1 |
| 0.6 | ArithmeticTensorProductFormula §3.1 | yes, open head | yes | 3.1(a): a view is one equivalence relation per point, nontrivial at finitely many points; the socket and rail views of 0.6 are nontrivial only at the 2k poles of the tips, so they are views in that sense |
| 0.7, 0.8, 8.2, 10.1, 10.2, 14.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, open head | yes | flats, (F_d) |
| 0.7, 0.9, 9.2, 10.1, 10.2, 14.2 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | the definition admits the zero price; (a) cost 0 at one site; (d) the plane over ℚ |
| 0.8 | ArithmeticTensorProductFormulaPartIV §§7.1, 7.3 and 8.1 | yes | yes | C_f = T^100000, e_f = E·s^300; Speed (1)–(3); (S) for k ≥ 2 |
| 0.9 | ArithmeticTensorProductFormulaPartIV §§10.1, 10.2 and 10.3 | yes | yes | (a)–(f); N before D, L, H and B after |
| 1.1, 3.2, 4.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5 | yes | yes | sums of gate counts; "Laws" on any set of situations |
| 2.1, 8.2 | ArithmeticTensorProductFormula §3.1 | yes, open head | yes | not reopened this round; its head is the one round 1 read |
| 4.2 | BooleanCircuitsAndBitArithmetic §2.1 | yes | yes | every function of n bits |
| 5.1, 5.2 | ExpanderGraphsPartII Layer 2 (§2.1, added) | layer on main, no unit; the unit is in the package | yes | first unit of the layer |
| 5.1 | ExpanderGraphsPartII Layer 3 (§3.3, added) | layer on main, last unit 3.2; unit in the package | yes | |
| 7.2 | ChernoffBoundsForBoundedSums §5.2 | yes, main | yes | upper and lower Poisson moment bounds, population in [0, 1], embedding |
| 7.2 | ChernoffBoundsForBoundedSums Layer 5 (§5.3, added) | layer on main, last unit 5.2; unit in the package | yes | in the form of 5.1 and 5.2 (Target, Route, Needs, Checks) |
| 7.4, 12.1, 13.1 | BooleanCircuitsAndBitArithmetic §§9.1 and 9.2 | yes | yes, on bit words | S01: the filed citation is Part IV §4(ii), now ArithmeticTensorProductFormulaPartIV §4.2 |
| addition §2.1 | ExpanderGraphsPartII Layer 1 and the bipartite vertex expansion of Layer 2 | yes, main | yes | compared with the supplier's `Suggested.lean` |
| addition §3.3 | ExpanderGraphsPartII §3.1; new §2.1 | yes | yes | 3.1 has K = n/(e³r⁴), A = r − 2, 2/3 |
| addition §5.3 | ChernoffBoundsForBoundedSums §5.1 | yes, main | yes | convex comparison with the embedding |

## Checks of the tools

Dependency check, output:

    moved: ArithmeticTensorProductFormulaPartVIII moved in the merge order from #551 to #552, right after its last supplier ArithmeticTensorProductFormulaPartIV; checked as moved (the worker moves it there when it submits)
    depcheck: 86 roadmaps, 347 edges, 0 problem(s)

No UPWARD and no CYCLE line. Part IV's *Needs:* lines cite nothing of this roadmap (it names 14.2(c) in a Status line, its Conventions, its consumers and its Scope only).

Section check, output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
    sections: 0 finding(s) against 71f576bbbce7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The three citations that main does not resolve (ExpanderGraphsPartII §§2.1 and 3.3, ChernoffBoundsForBoundedSums §5.3) are the package's three additions; 2.1, 3.3 and 5.3 are the next free ids there.

## Ownership

Checked against main, the open heads given to this pass and the board's packages of the family. The shared objects have one owner, ArithmeticTensorProductFormulaPartIV. Frames, their validity and the orientation class (0.7) have no other owner that can be read: ArithmeticTensorProductFormulaPartV is a filed target with no text, and the port frames of ArithmeticTensorProductFormulaPartVI §1.2 are another object. No declaration of the additions has the fully qualified name of a declaration in a roadmap that could be read. Part IV's Scope section says that a market of Part VI §3.1 is a market of its 10.1 with no marked wire; this agrees with the "Words" sentence here, which separates the two definitions and does not deny the inclusion.

## Headline theorems and padding

Headlines: colour pairing (4.1 with 6.3(d)), exact radix reduction (7.1 with 7.5(e)), speed at a scale (14.1(a)), the speed class in every positive dimension (14.2(c), (e)). None is statable at the pins (no circuit with a gate count, no view, no dual-test price in the pinned Mathlib or Tau Ceti; the carriers are in roadmaps that are still pull requests), and the module docstring names each with what it lacks. No padding: the file declares nothing.

## Verified sound

- Read whole: the README (1083 lines, 38 sections in 15 layers), `Suggested.lean` (0 declarations), the three units and nine declarations of `additions/`, `additions.json`, `sources.toml`, the filed text.
- Targets read: 38. Checks recomputed: 47 of the README and 8 of the units, all hold. T1 routes recomputed: 3.1, 5.1, 5.2, 6.1, 7.2, 7.5, 9.2, 10.1, 11.2, 14.1, 14.2 and the three units; steps 1 and 5 of 10.2 and of 12.1, and the track of 13.2.
- Layer 0 against ArithmeticTensorProductFormulaPartIV at its present open head, section by section: 16 of its sections opened (1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 4.2, 5.1, 6.1, 7.1, 7.2, 7.3, 8.1, 10.1–10.3, with its consumers and Scope); every recalled definition, constant and clause label agrees.
- Library files opened: Euc/Frame.lean (0.7), Speed/Box/Market.lean (9.1, step 1 of 10.2), Speed/Assemble.lean (14.1, 14.2). They agree with the README.
- Manuscript locators verified: ATG 12 reopened (Lemma 5.10 and Corollary 5.11 p. 17; Section 9 p. 34; Section 9.1 and Theorem 9.1 p. 35; Section 9.2 p. 37; Lemmas 10.2, 10.3 and Section 11 p. 50; Theorem 12.1 p. 55; Lemma 13.1 p. 57; Lemma 14.1 p. 65). OAI26 not reopened (2 of 2 verified in round 1, text unchanged).
- Pinned declarations opened: `Nat.le_pow_clog`, `Nat.choose_le_pow_div`, `Real.one_sub_le_exp_neg`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `ProbabilityTheory.iIndepFun.mgf_sum`, `ProbabilityTheory.iIndepFun_pi`, `TauCeti.Probability.sampleWithoutReplacement`, `sampleWithReplacement_eq_samplePopulation_uniformOn`, `pi_empiricalMeasureOfFintype_eq_map_uniformOn`, `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`.
- Sibling citations checked: 22 rows above, all found.
- Additions: both suppliers are on main; the units have the form of their layers' last units, a needs line, no record line, no gap; the package changes nothing else outside its folder.
- Policy: no pull-request number, process word, `lemma`, `set_option` or machine path in the README, the Lean file or the units; every target has a locator (10.1 says it is written here).
- Filed text: 15 sections compared (the preamble and §§1–14 of board issue 40870, with "Why it matters"); departures: S01. Every statement and status is as filed (T1 and T2 section by section; "proved in the collection's Lean development" at 6.3, 7.5, 10.2 and 14.2; the stamp and orientation classes stay hypotheses, as filed, although Part IV proves the first in its 10.4). The Part IV citations of the preamble other than §4 are carried as citations; the Part V citations are carried as 0.7, Part V having no text; 10.1 is §10(c) moved; 7.2(b⁺) and 14.2(e) stand beside the filed forms. The Summary names the three end goals of the filed "Why it matters".

Source independence: 10 passages compared with 2 sources (ATG Section 9.1, Section 9.2, Lemmas 10.2, 10.3 and 14.1, Theorems 9.1 and 12.1; the docstrings and comments of Euc/Frame.lean, Speed/Box/Market.lean and Speed/Assemble.lean in OAI26lib), none shared; largest share OAI26lib, 37 of 51 locators; contents compared with the module tree of OAI26lib under HeckeWeil/Flats and with the section list of ATG: independent (Speed/Assemble feeds Layers 1, 3, 4 and 11–14, Speed/Radix Layers 5–7, and the order of the layers is forced by the needs lines 4.2 → 7.4 → 7.5 → 12.1 → 14.1 and 9.2 → 10.2 → 14.2).

Research link: The speed class is one input of the induction on the dimension by which the OpenAI collection obtains flats over ℚ; its manuscript counterpart is the acceleration theorem (OpenAI, Arithmetic tensor geometry, 2026, Theorem 9.1). Rests on the README Summary, ATG Section 9 and Speed/Assemble.lean of OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib and ATG, unrefereed, read at commit 25d68c0 of openai/math. Field: mathematics (circuits, combinatorics, tensor prices). No cited author or owner matches the pull request's author.

## Not verifiable

- The gate counts and widths marked T2 (1.1(d), 3.2(c′), 4.2, 5.2, 6.2, 6.3, 7.4, 7.5, 13.1): the library closes them by its own tactic, and no computation is displayed to check.
- The T2 outlines of 6.2, 7.3, 7.4, 10.2(b) steps 2–4 and 6, 12.1 steps 2–4 and 6: read for consistency with the definitions and with each other; the library files beneath them were not reopened this round.
- Elaboration: no Lean was run in this pass. `Suggested.lean` declares nothing; the nine declarations of the additions were read against the pinned declarations they use, not elaborated.
- Part IV is itself an open pull request. The comparison of Layer 0 holds for its present head; a later change there to a recalled definition would make a recall here out of date.

## Questions for the author

- none

## Doubts about the filed text

- none

## Source issues

- none

## For the human reviewers

- **Licence.** The three sources are in one repository under Apache-2.0 whose copyright placeholder is unfilled; its README calls the manuscripts machine-produced raw research data (`sources.toml`, version notes; filed text, "Licence class of the sources").
- **Not tested.** The statuses "proved in the collection's Lean development" (6.3, 7.5, 10.2, 14.2) rest on OAI26lib read as text at commit 25d68c0; it was not built, here or by the roadmap.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c88a7b5de9fa863718a3fc4a35517ee68f61cf73", "job": "RT-ArithmeticTensorProductFormulaPartVIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
