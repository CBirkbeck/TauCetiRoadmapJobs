<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43298#issuecomment-7976762756 -->
Red team round 2 pass b (claude) of c88a7b5

Verdict: needs_changes

**Source independence:** 10 passages compared with 2 manuscripts (ATG Section 9.1, Theorem 9.1, Lemmas 10.2, 10.3 and 14.1, Section 11, Theorem 12.1, Lemma 13.1 and its proof; OAI26 Lemmas 10.2 and 14.2) and 11 library files, none shared beyond forced formulas; largest share OAI26lib, 37 of about 53 locators; contents compared with the module tree of OAI26lib under HeckeWeil/Flats: independent (three folders are divided into Layers 1–14 by statement, files of Speed/Assemble feed Layers 1, 3, 4 and 11–13, and the order is forced by the needs lines 4.2 → 7.4 → 7.5 → 12.1 → 14.1 and 8.2 → 10.2 → 14.2).

**Research link:** The speed class (14.2) is one of the four inputs of the induction on the dimension by which the OpenAI collection obtains flats over ℚ; its manuscript counterpart is the acceleration theorem (OpenAI, Arithmetic tensor geometry, 2026, Theorem 9.1). Rests on the README Summary, ATG Section 9 and the library's Goal.lean and Speed/Assemble.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats), which carries all four headlines; ATG and OAI26 are unrefereed preprints of that repository. Field: mathematics (circuits, combinatorics, tensor prices). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed citations of Part IV's section on stable sorting are still pointed at BooleanCircuitsAndBitArithmetic, although Part IV is now a supplier

   A reader who follows 7.4, 12.1 and 13.1 to their supplier for stable sorting lands on a statement about circuits on words, not on the family's statement about maps of encoded sets with a gate count in the sense of 0.4, which is the one the filed text names and the one the routes use. The filed text (board issue 40870) lists under "Owned elsewhere and not restated" "Part IV §4: stable sorting by keys and its circuits", and cites it three times: in the Needs of its §7 ("Part IV §4 (the stable sorting permutation)"), in step 6 of the route of its §12 ("stable sorting, Part IV §4(ii)", with "Part IV §§2, 4, 5" in the Needs) and in the route of its §13(b) ("Part IV §4(ii)", with "Part IV §§2–4, 6, 7" in the Needs). At this head the needs lines of 7.4 (line 617), 12.1 (line 879) and 13.1 (line 906) cite BooleanCircuitsAndBitArithmetic §§9.1 and 9.2 instead, the routes likewise (lines 615, 875, 904), and Scope (line 1011) lists ArithmeticTensorProductFormulaPartIV §4.2 among what is not used. That re-pointing was made at the design stage because Part IV could not then be cited; the repair of round 1 restored every other filed citation of Part IV and its table records that "Part IV's §4 stays cited as BooleanCircuitsAndBitArithmetic §§9.1–9.2", with no reason. The reason of the design no longer holds: this roadmap now needs ArithmeticTensorProductFormulaPartIV in nine sections.

   The two statements differ. ArithmeticTensorProductFormulaPartIV §4.2(ii), at its open head, says: for a linearly ordered encoded α whose comparison has Gates with k and an encoded β, with σ = `Tuple.sort` κ, the map (κ, δ) ↦ δ∘σ has Gates with C_sort(n, k + width α + width β), and κ ↦ σ and κ ↦ σ⁻¹ have Gates with explicit bounds. BooleanCircuitsAndBitArithmetic §9.2 bounds a circuit on words by a comparator count S and field widths, and §4.2(ii) is derived from it there. What 12.1 (grids sorted by room inside a map with a gate budget) and 13.1(b) (a call decided by sorting dst by itself and src by dst, inside a map that must be Checks at E·s^300/H) use is the first. That roadmap's own list of consumers also names this roadmap as a user of its 4.2(ii).

   Smallest repair: on the needs lines of 7.4, 12.1 and 13.1 cite `ArithmeticTensorProductFormulaPartIV §4.2` for stable sorting by keys (its clause (ii)); 7.4 may keep BooleanCircuitsAndBitArithmetic §9.1 for the uniqueness of the accepted table. Let the three routes, the Dependencies paragraphs of Layers 7, 12 and 13, the Scope line and a line under "From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV" follow. Tested on a copy with exactly these three needs lines changed: the section check gives 0 findings (it reads §4.2 at the open head) and the dependency check 0 problems.

**Summary.** One finding (P2), one small correction and one format note. Both findings of round 1 are repaired at this head, and so are the small corrections and notes the repair applied; no repair introduced an error. The mathematics of Layers 0–14 and of the three supplier additions was recomputed and stands. The finding is a departure from the filed text that the repair of round 1 left behind: Layer 0 now cites ArithmeticTensorProductFormulaPartIV as filed, but the filed citations of its section on stable sorting are still pointed at another roadmap.

## Earlier findings, at this head

| earlier remark | state | witness at c88a7b5 |
| --- | --- | --- |
| pass a, F01 (P2): the contract line for ExpanderGraphsPartII §2.1 states peeling without the expansion hypothesis | repaired | `README.md` line 1071: "(2) under expansion A up to size K with A > 0 and A ≥ 2r/3, and \|S\| ≤ K, the rounds … empty S after ⌊log₂\|S\|⌋ + 1 rounds; and for every S whose rounds reach ∅, edges chosen … have distinct right ends". On r = 3, A = 2, S = {i} with three edges at one vertex: \|N(S)\| = 1 < 2, the hypothesis fails and the clause is silent. It agrees with the unit and with `iterate_nonuniqueCore_eq_empty` (hypotheses `hE`, `hS`). |
| pass b, F01 (P2): eight sections of Layer 0 stated twice, here and in ArithmeticTensorProductFormulaPartIV | repaired (but see S01 for the one filed citation of that roadmap not restored) | 0.1–0.6, 0.8 and 0.9 open with "… are those of ArithmeticTensorProductFormulaPartIV §…", carry *Needs:* lines citing §§1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 5.1, 6.1, 7.1–7.3, 8.1, 10.1–10.3 and the Status "notation for …". Compared again with that roadmap at its present open head a9f7484 (the repair compared at an older head): definitions, constants, clause labels and quantifier order agree (table below). Scope (line 1002) lists them under "Left to other roadmaps". |
| pass a, C01 and pass b, N01: needs lines of 5.1, 5.2, 7.2 cite a layer "which this roadmap adds" | repaired as far as the tools allow | lines 458, 478, 584: "ExpanderGraphsPartII Layer 2 (its section on unique neighbours and peeling)" and the like; "which this roadmap adds" is gone. The section ids stay off the needs lines because the sections are not on main yet; the Dependencies paragraphs and routes cite §§2.1, 3.3, 5.3. The reason given holds. |
| pass a, C02: the Check of 0.3 silent on H | repaired | line 116: "… so b = 4 and z = 0, and z + 5 ≤ H·(b + 1), which holds when H ≥ 1 … For H = 0 the certificate still holds at mass 5, by (vii) …". Recomputed: 5 ≤ 5H; at H = 0, 2^5·1 ≤ 2^5 and 1 ∈ 2^(−5)·ℤ. |
| pass a, C03: markets, quotes, frames against ArithmeticTensorProductFormulaPartVI | repaired | line 34, last sentence of "Words"; §§3.1, 3.5, 1.2 exist at that roadmap's open head with those subjects. |
| pass a, C04: the sentence of 7.5 on ATG Lemma 10.3 | repaired | line 633: "… using the short sorter as a black box between rearrangements fixed in advance, with at most a constant times L times a fixed power of 1 + log L/log N positions"; against ATG lines 2533–2537 no run of words beyond the forced "N ≥ 16 a power of two". |
| pass a, C05, pass b, C03 and N02: the unit added as ExpanderGraphsPartII §2.1 | repaired | the unit now says "It is the multidigraph of Layer 1 on [n] ⊔ [m] …", states the comparison at m = n and has the Check n = m = 2, r = 1. Checked against `isBipartiteVertexExpander` on main (2n vertices, left out-degree r, `neighbourhoodOfSet` a `Finset`): K = 1 both hold, K = 2 both fail (1 < 2), a multiset count gives 2 ≥ 2. |
| pass a, N01, N02, N03 | repaired | unit needs line reworded; §1.5 "Laws" cited in 0.4, 1.1, 3.2, 4.2 (the bullet exists, at line 209 of that README); the route of 0.1 is gone with the section's proofs. |
| pass b, C01: ATG Section 9.1, p. 35 | repaired | line 54; ATG line 1740 (heading 9.1) and 1752–1754 lie after the page marker 35 and before Theorem 9.1 (line 1775). |
| pass b, C02: the step clause in 9.2(ii) | repaired | line 738: "the step clause holds with distance 0, as the second row of each pair is the first row of the next and d_p vanishes on the diagonal (ArithmeticTensorPricesPartII §8.4(a))"; §8.4(a) has "a tensor with all legs at one site costs 0". |
| pass b, N03 | no change needed | the mixing permutation is not a headline. |

## C01 — The first bullet of "Downstream consumers" still speaks of a part "planned to prove the stamp class"

Line 989 says that "the parts planned to prove the stamp class and the orientation class supply the two hypotheses" to ArithmeticTensorProductFormulaPartIX. Since the repair, the same README says elsewhere that ArithmeticTensorProductFormulaPartIV proves the stamp class in its 10.4 (0.9, line 241; Scope, line 1010), and that section exists at its open head ("10.4 The stamp class holds"). Only the orientation class has a planned prover. Write "ArithmeticTensorProductFormulaPartIV §10.4, which proves the stamp class, and the part planned to prove the orientation class".

## N01 — In the Check "Negative costs" of 0.5 (line 162) the list of rules in which a negative total forces a negative premise omits (pull); it holds there too (f = 0 gives f∘s = 0), so naming it would close the induction over all eight rules.

## Tables of the pass

**Declarations.** `Suggested.lean` declares nothing (a module docstring and an empty namespace; one import, of an existing Mathlib module). The nine declarations of `additions/*.lean`:

| declaration | context (no section variables; all binders in the signature) | against its unit |
| --- | --- | --- |
| `leftNeighbours`, `IsLeftExpander`, `nonuniqueCore` | E : Fin n × Fin r → Fin m; K : ℕ; A : ℝ; real bodies | N(S) = image of S × univ; A·#S ≤ #N(S) for #S ≤ K; S′ = the i ∈ S all of whose edges share their end with another edge of S × [r]. r = 0: S′ = S. |
| `card_nonuniqueCore_le` | `hE`, `hS`; any real A | 2.1(1). r = 0: expansion forces A·#S ≤ 0, and A·#S ≤ −A·#S follows. |
| `iterate_nonuniqueCore_eq_empty` | 0 < A, 2r ≤ 3A, `hE`, `hS` | 2.1(2). #S = 0: `Nat.log 2 0 + 1 = 1` round of ∅. r = 0, A = 0 would stall (S′ = S), excluded by 0 < A. |
| `injOn_of_peel` | S_J = ∅; the picked edge the only edge of S_j × [r] at its end | 2.1(2); for i ∈ S_j∖S_(j+1), i′ ∈ S_(j′)∖S_(j′+1), j ≤ j′, equal ends put two edges of S_j × [r] in a set of cardinality 1. |
| `unbalanced_bipartite_expanders_exist` | 1 ≤ K ≤ n, 1 ≤ m, 2 ≤ r, 1 ≤ A < r − 1, real powers | 3.3; the inline image over S ×ˢ univ of (i, ℓ) ↦ M ℓ i is N(S) for E(i, ℓ) = M(ℓ)(i). |
| `mgf_sum_sub_le_sampleWithoutReplacement` | `Fintype ι`, `Fintype κ`, `Nonempty κ`, measurable singletons, e : ι ↪ κ | 5.3(1), in the form of the supplier's own 5.2; the centring stands outside the sum. |
| `exists_perm_forall_mul_sum_sub_le` | `Fintype I`, `Nonempty I`, `Fintype K`, #K ≤ e^v | 5.3(2). |

**Adversarial pass.** One row per statement, with the values computed.

| statement | instances | values | result | change |
| --- | --- | --- | --- | --- |
| 0.1 against Part IV §§1.1, 1.2 | tower; Large_k; Check on thresholds | same tower (g = 10^18, h = p^10000, P = 2^h·h/s⁴, q = H/p^20); R = g·R0, dS = g²·R0 < 2^R0 for R0 ≥ 10^36 | agree; Check holds | none |
| 0.2 against §2.1; Checks | z = 1; z ≥ 1 | (i)–(vii) the same; 0 vs 2^(1−z): d = 0 leaves 2^(1−z) > 2^(−z), d ≠ 0 at least 2^z − 2^(1−z) ≥ 1 | agree; hold | none |
| 0.3 against §2.2; Check | f = 1, lo = 5, L = 1, H = 0, 1 | m ≥ 5; cut needs 5 ≤ 5H | agree; holds | none |
| 0.4 against §§3.1, 3.2; Checks | n = 2, w = 1; dst = (1, 2, 0), src = (0, 0, 1) | 2!·2² = 8 of 2²·2⁴ = 64; tgt = (1, 0, 0), other reading (0, 1, 0) | agree; hold | none |
| 0.5 against §5.1; Checks | each rule at a negative total; \|Y\| = 2^E, q = −p | 8·k·r in (mix) in both; a negative premise in every rule, (pull) included; 2E | agree; hold | N01 |
| 0.6 against §§6.1, 7.1, 7.2 | k = 1, A = {0, 1} | n_pg = 2k·(P/q/T), n_set = P/J^8, w_top = h·s^104 in both; 2 of 4 assignments, price 2 | agree | none |
| 0.7 against the library's Frame, Valid, FrameAPI | zero price, k ≥ 1; k = 0 | 0 ≤ 4k·h_F·M_F − k·L + η as L ≤ M_F; no tip at k = 0, and a pair exists on one point | holds; statement as the library's (η any real in validity, η > 0 and k ≥ 1 in the class) | none |
| 0.8 against §§7.1, 7.3, 8.1 | C_f = T^100000, e_f = E·s^300 | the same; (S) for k ≥ 2 in both | agree | none |
| 0.9 against §§10.1–10.3; Check | D = ∅, μ = 0 | hw = B·(1 + w + b)·(1 + ⌈log₂(w + b)⌉)^100 in both; N before D, L, H and B after; ticket 1, charge 0 | agree; holds | none |
| 1.1(b), (c) | I = ∅; slot 1 invalid and dropped | σ = σ; product 1 after resize against 0 | hypothesis of (c) needed | none |
| 2.1(e), Check | \|Y\| = 1, 3 | fee 0; 2·‖p − q‖ | holds | none |
| 3.1(a′), (b′) | one term x; z + m = 0 | 2^(−m)·ℤ ⊆ 2^(−L·m)·ℤ; z + 1 + m ≤ L1·(b + 1); exponents 10^9 + 10^5 + 5·10^8 < 3·10^9 | holds | none |
| 3.2 Check | ticks 3, 5; rooms 1, 2; r0 = 2, hop = 10 | −4, −10, −14 | holds | none |
| 4.1, 4.2 | a = (0, 0, 1), b = (1, 0, 0); squeeze_1 of two enabled calls | π(2) = 0; weight 0 against 1 | hold | none |
| 5.1(a) | K = 0; r = 16, A = 13 | every map a fan; e^14·2197 ≈ 2^31.3, 2^(−480.7)·n³ ≤ 2^(−304.6)·n³ | holds | none |
| 5.1(b), 5.2 | from §2.1(1); \|a\| = 1 | 13·\|S′\| ≤ 3·\|S\|; 13 images of 16 edges leave a private edge; 2^R ≥ 2\|I\| > \|a\| | hold | none |
| 6.1 | \|I\| ≥ 1 | (1 − 2^(−512))^(2^520·\|I\|) ≤ e^(−256\|I\|), 4^\|I\| < e^(256\|I\|) | holds | none |
| 7.1, 7.5 | D ≥ 2^(10^9) | w ≥ 2^(10^9), d ≥ 10^15; n/b = t^k for k = 128(D − 1); 2^20·D ≥ 256(D − 1) + 1; 2 000 009 ≤ 10^15 at D = 1 | hold; hypotheses as the library's class | none |
| 7.2(b), (b⁺) | I = {0, 1}, x = z = {0}, t = 1, v = 0 | identity 1/2 > 1/4, swap −1/2; e^(−t) − 1 + t ≤ t²/2 | hold | none |
| 7.3, 7.4 | \|I\| = 1; k = 0 | y = u; one call; 2t^k + (2k − 1)·t^k = (2k + 1)·t^k | hold | none |
| 8.2 Check; 9.2(i)–(iv) | contacts ±M′·e_i; h ≥ h_F | 2M′·capacity per axis; payload + h·bill ≤ rate₁ + k·y; Σ_a m·C_K(a)·lot ≤ k·v + k·excess; 2w + 12w/P^95 ≤ 3w; 3 + 2 + 2 = 7 | hold | none |
| 10.1 and Check | rows μ + (i mod 2)·e; k = 1, L = M_F = 1 | step distance 0, closing distance 0 or 1, probe ρ_a; 1 ≤ 2η; 0.414 and 0.586 | holds | none |
| 10.2 Check; 11.2 | factor = 8·(h + m·h_F)·D_M; three savings | 16·k·M_F·(h + m·h_F)·D_M·b·w on both sides; 2 bits, 16k | hold | none |
| 12.1 step 1 and Check | (g, d, D, n, b, w) = (src.d, dst.d, D_M, …); deal (1, 1, 2, 5) | 10^6·(10000·M·S + 104·S) ≤ 2^S; 12 ≤ 19 | hold | none |
| 13.1 Check; 13.2 | dst = (1, 2, 0); i = 0, S | sort = dst⁻¹, src sorted (1, 0, 0); d = h and d = s; G from s^140 to s^240 | hold | none |
| 14.1(b); 14.2 | R0 ≥ Φ(D_M); k = 1 | 2^R0 > R0; (F_2) by the plane, so (d), (e) empty at k = 1 | hold | none |
| addition §2.1 | r = 2, A = 1, S = {i}; n = m = 2, r = 1; r = 2 stall | 1 + 1 = 2 = r·\|S\|; K = 1 holds and K = 2 fails on both sides; S′ = S | hold | none |
| addition §3.3 | n = K = 1, m = 16, r = 4, A = 2; r = 2 | 4e³ ≈ 80.3 ≤ 85.3; bound 0.314, true 2^(−12); bracket [e^(1+A)·A^(r−A)·n·s^(r−A−1)/m^(r−A)]^s rederived; no A at r = 2 | holds | none |
| addition §5.3 | population (1, 0), one draw; ι = ∅; K = ∅ | cosh(1/2) = 1.1276 ≤ 1.1331; 1 ≤ 1; trivial | hold | none |
| S01, the repair tried on a copy | three needs lines citing Part IV §4.2 | section check 0 findings, dependency check 0 problems | repair accepted by the tools | S01 |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | ArithmeticTensorProductFormulaPartIV §§1.1 and 1.2 | yes, open head | yes | 1.1(a), 1.2(b), (i), (ii) |
| 0.2 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | (a), (i)–(vii) |
| 0.2 | ArithmeticTensorPrices §3.1 | yes, main | yes | P-closeness, the real case |
| 0.3 | ArithmeticTensorProductFormulaPartIV §2.2 | yes | yes | (b), (i)–(vii) |
| 0.4 | ArithmeticTensorProductFormulaPartIV §§3.1 and 3.2 | yes | yes | (a), (b) |
| 0.4 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2 and 7.3 | yes, open head | yes | derivations and "Laws"; offset code; encodings; options |
| 0.5 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | eight rules, (i) |
| 0.5, 0.6, 2.1, 8.2 | ArithmeticTensorProductFormula §3.1 | yes, open head | yes | views |
| 0.6 | ArithmeticTensorProductFormulaPartIV §§6.1, 7.1 and 7.2 | yes | yes | partitions stand in the opening of its Layer 7 and their existence in 7.1, as 0.6 says |
| 0.7, 0.8, 8.2, 10.1, 10.2, 14.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, open head | yes | flats, (F_d) |
| 0.7, 0.9, 9.2, 10.1, 10.2, 14.2 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | the zero function satisfies the laws as stated there; (a), (d) |
| 0.8 | ArithmeticTensorProductFormulaPartIV §§7.1, 7.3 and 8.1 | yes | yes | (a), (c), (S) |
| 0.9 | ArithmeticTensorProductFormulaPartIV §§10.1, 10.2 and 10.3 | yes | yes | (a)–(f) |
| 1.1, 3.2, 4.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5 | yes | yes | |
| 4.2 | BooleanCircuitsAndBitArithmetic §2.1 | yes | yes | |
| 5.1, 5.2 | ExpanderGraphsPartII Layer 2 (§2.1, added) | layer on main, without units; unit in the package | yes | |
| 5.1 | ExpanderGraphsPartII Layer 3 (§3.3, added) | layer on main, last unit 3.2; unit in the package | yes | |
| 7.2 | ChernoffBoundsForBoundedSums §5.2 | yes, main | yes | lower Poisson bound |
| 7.2 | ChernoffBoundsForBoundedSums Layer 5 (§5.3, added) | layer on main, last unit 5.2; unit in the package | yes | |
| 7.4 | BooleanCircuitsAndBitArithmetic §§9.1 and 9.2 | yes | §9.1 yes; for §9.2 see S01 | filed citation is Part IV §4 |
| 12.1, 13.1 | BooleanCircuitsAndBitArithmetic §9.2 | yes | a bound for circuits on words, not the Gates form used | S01 |
| addition §2.1 | ExpanderGraphsPartII Layer 1 and the expansion of Layer 2 | yes, main | yes | |
| addition §3.3 | ExpanderGraphsPartII §3.1; new §2.1 | yes | yes | 3.1 has K = n/(e³r⁴), A = r − 2, 2/3 |
| addition §5.3 | ChernoffBoundsForBoundedSums §5.1 | yes, main | yes | |

## Checks of the tools

Dependency check, output:

    moved: ArithmeticTensorProductFormulaPartVIII moved in the merge order from #551 to #552, right after its last supplier ArithmeticTensorProductFormulaPartIV; checked as moved (the worker moves it there when it submits)
    depcheck: 79 roadmaps, 322 edges, 0 problem(s)

No UPWARD or CYCLE line. The needs lines of ArithmeticTensorProductFormulaPartIV cite nothing of this roadmap (only the Status of its 8.1 names 14.2(c) as the place where its statement (S) is proved), so the new edges close no cycle.

Section check, output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
    sections: 0 finding(s) against 126e8f7ed6bb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The three citations the resolver finds nowhere (ExpanderGraphsPartII §§2.1 and 3.3, ChernoffBoundsForBoundedSums §5.3) are the package's three additions; on main the layers end at no unit, at 3.2 and at 5.2, and neither README mentions those ids.

## Verified sound

- Read whole: `README.md` (1083 lines, 38 sections in 15 layers, 38 needs lines), `Suggested.lean` (0 declarations), the three units and nine declarations under `additions/`, `additions.json`, the filed text.
- Checks tested: 47 of the README and 8 of the units, all hold. T1 routes recomputed: 2.1, 3.1, 3.2, 4.2, 5.1, 5.2, 6.1, 7.2, 7.5, 9.2, 10.1, 11.2, 14.1, 14.2, and the routes of the three units.
- Layer 0 against its owner: 0.1–0.6, 0.8 and 0.9 compared clause by clause with ArithmeticTensorProductFormulaPartIV at its open head a9f7484; no difference in a definition, a constant or a label. 0.7 compared with the library's Euc/Frame.lean (Frame, Fits, Joins, Pair, Chain, catalyst, credit, probe, Valid, FrameAPI): the same.
- Library files opened again in this round and compared with the README: Euc/Frame, Speed/RadixSpec (PairAPI, RadixAPI with its ten hypotheses), Speed/Common (Focus, Layout, Score), Speed/BoxSpec (Box, Boxed, BoxAPI), Speed/Assemble (advance, speed, large, speedAPI), Assemble/Level (Level, Stage, focus), Assemble/Advance (Saving, Saving.sum, Advance), Radix/Mixer (Mixer, mixer), Radix/Proof (cost, Reduced), Radix/Expand (sparse, richSize, Rich, children, Fan, fan_exists), Radix/Potential (gap, potential): 11 files, all agree with 4.1, 5.1, 6.1, 7.1–7.4, 8.1, 8.2, 11.1, 11.2, 14.1.
- Manuscript locators verified: ATG 14 of 14 (Lemma 5.10 and Corollary 5.11 p. 17; Section 9 p. 34; Section 9.1 and Theorem 9.1 p. 35; Section 9.2 p. 37; Lemmas 10.2, 10.3 and Section 11 p. 50; Theorem 12.1 p. 55; Lemma 13.1 p. 57 and its proof p. 64; Lemma 14.1 and "Distributing the calls" p. 65; "Using the original rails" p. 66); OAI26 2 of 2 (Lemma 10.2 p. 47, Lemma 14.2 p. 71).
- Pinned declarations opened: `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`, `sampleWithoutReplacement`, `sampleWithReplacement_eq_samplePopulation_uniformOn`, `pi_empiricalMeasureOfFintype_eq_map_uniformOn`; Mathlib `Nat.choose_le_pow_div`, `Nat.le_pow_clog`, `Real.one_sub_le_exp_neg`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `iIndepFun.mgf_sum`, `iIndepFun_pi`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`.
- Sibling citations checked: 24 rows above, all found; one states less than is used (S01).
- Additions: both suppliers are on main under `TauCetiRoadmap/`; ids 2.1, 3.3 and 5.3 are the next free ones; each unit has the form of its layer, a needs line, no record line, no gap, no source beyond the derivation it shows; no declaration name of the units exists in the suppliers' files, on main or at an open head; no roadmap on main or open states unique-neighbour peeling, unbalanced random bipartite expanders or the sub-Gaussian bound without replacement. The pull request changes only the package folder.
- Headline theorems: colour pairing (4.1, 6.3(d)), exact radix reduction (7.1, 7.5(e)), speed at a scale (14.1(a)), the speed class in every positive dimension (14.2(c), (e)). None is statable at the pins: no Boolean circuit with a gate count in the pinned Mathlib or Tau Ceti (searched by object), and views, dual-test prices and flats exist only in roadmaps that are pull requests. The module docstring names each with what it lacks. No padding.
- Ownership: checked against main, the open heads listed for this pass and the board's packages (no other package is under review). Layer 0 has one owner now; 0.7 has none but this roadmap (ArithmeticTensorProductFormulaPartV is neither on main, nor open, nor a package with a text).
- Policy: no pull-request number, process word, `lemma`, `set_option`, gap or machine path in the README, the Lean file or the units; every section has a locator line.
- Filed text: 15 sections compared (the preamble and §§1–14 of board issue 40870, with "Why it matters"); departures: S01. Statuses T1 and T2, the phrase "proved in the collection's Lean development", the hypotheses of §§10, 12 and 14 and the three additions are as filed; the citations of Part IV §§1–3, 5–7, 8(S), 10 are carried as citations again (0.1–0.6, 0.8, 0.9); the Part V citations are carried as 0.7, that part having no text; 10.1 is §10(c) moved; 7.2(b⁺) and 14.2(e) stand beside the filed statements.

Source independence: 10 passages compared with 2 manuscripts (ATG Section 9.1, Theorem 9.1, Lemmas 10.2, 10.3 and 14.1, Section 11, Theorem 12.1, Lemma 13.1 and its proof; OAI26 Lemmas 10.2 and 14.2) and 11 library files, none shared beyond forced formulas; largest share OAI26lib, 37 of about 53 locators; contents compared with the module tree of OAI26lib under HeckeWeil/Flats: independent (three folders are divided into Layers 1–14 by statement, files of Speed/Assemble feed Layers 1, 3, 4 and 11–13, and the order is forced by the needs lines 4.2 → 7.4 → 7.5 → 12.1 → 14.1 and 8.2 → 10.2 → 14.2).

Research link: The speed class (14.2) is one of the four inputs of the induction on the dimension by which the OpenAI collection obtains flats over ℚ; its manuscript counterpart is the acceleration theorem (OpenAI, Arithmetic tensor geometry, 2026, Theorem 9.1). Rests on the README Summary, ATG Section 9 and the library's Goal.lean and Speed/Assemble.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats), which carries all four headlines; ATG and OAI26 are unrefereed preprints of that repository. Field: mathematics (circuits, combinatorics, tensor prices). No cited author matches the pull request's author.

## Not verifiable

- The gate counts and widths marked T2 (1.1(d), 3.2(c′), 4.2, 5.2, 6.2, 6.3, 7.4, 7.5, 13.1) and the routes marked T2 of 6.2, 7.3, 7.4, 10.2(b), 12.1 and 13.2: the library closes them by its own tactic, and its steps were read by name, not recomputed.
- The library's predicate that 7.1 renders as "w = 0 or a power of two": its definition is in no file I could open; the hypotheses force w ≥ 2^(10^9), so the reading does not affect the statement.
- Elaboration of `Suggested.lean` and of the suppliers' files with the units appended: no Lean was run in this pass; the signatures were read against the pinned declarations and the suppliers' own.

## Questions for the author

- none

## Doubts about the filed text

- none

## Source issues

- none

## For the human reviewers

- **Licence.** The three sources are in one repository under Apache-2.0 whose copyright placeholder is unfilled; its README calls the manuscripts machine-produced raw research data (`sources.toml`, version notes).
- **Not tested.** The statuses "proved in the collection's Lean development" (6.3, 7.5, 10.2, 14.2) rest on OAI26lib read as text at commit 25d68c0; it was not built.
- **Merge order.** This roadmap now needs ArithmeticTensorProductFormulaPartIV, an open pull request that the merge order lists one place after it; the dependency check moves this roadmap behind it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c88a7b5de9fa863718a3fc4a35517ee68f61cf73", "job": "RT-ArithmeticTensorProductFormulaPartVIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
