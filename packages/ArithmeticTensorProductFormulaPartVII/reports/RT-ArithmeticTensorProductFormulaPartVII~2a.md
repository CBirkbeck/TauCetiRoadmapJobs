<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43220#issuecomment-7977117393 -->
Red team round 2 pass a (claude) of bda06a8

Verdict: accepted

**Source independence:** 8 passages compared with 3 sources (the docstrings of Row.lean and Survey.lean of OAI26lib beside 3.2, 7.3 and 7.5; ATG Lemma 10.1 and display (15.2) beside 12.1; OAI26 Lemma 13.3 beside 12.1), none shared beyond a hypothesis of under a dozen words that the mathematics forces; largest share OAI26lib, 42 of 44 Locators lines; contents compared with OAI26lib: its folder Press is a flat set of modules with no table of contents, and the order of Layers 1–11 is forced by the *Needs* lines (1 → 2 → 3 → 4–8 → 9 → 10 → 11); with ATG Sections 9–15: no mapping: independent.

**Research link:** Layer 11 proves the feedback class of the induction on the dimension in OpenAI's formal library (2026), the counterpart of the compression lemma of OpenAI, *Arithmetic tensor geometry* (2026), Lemma 10.1, used there in Lemma 11.1 and Section 15.3; rests on the README's Summary and Layer 12 and on ATG pp. 39, 51 and 71–72, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and of personal mathematics for OAI26lib (openai/math, unrefereed), which carries 1.4, 8.5, 10.4 and 11.1 as declarations and 9.3, 10.5, 9.5 and 11.2 as steps of its proofs; field: mathematics; the sources' author is OpenAI, no match with the pull request's author; it serves the family's induction on the dimension and rests on DecisionTreeComplexity (main).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and two format notes, none blocking. Both findings of round 1 are repaired at this head and the repairs introduced no error. The second full pass (every line of the README, of `Suggested.lean` and of the added unit, against the suppliers at their current heads, the library files in the cache and the two manuscripts) found no false statement, no unowned prerequisite and no departure from the filed text.

Source independence: 8 passages compared with 3 sources (the docstrings of Row.lean and Survey.lean of OAI26lib beside 3.2, 7.3 and 7.5; ATG Lemma 10.1 and display (15.2) beside 12.1; OAI26 Lemma 13.3 beside 12.1), none shared beyond a hypothesis of under a dozen words that the mathematics forces; largest share OAI26lib, 42 of 44 Locators lines; contents compared with OAI26lib: its folder Press is a flat set of modules with no table of contents, and the order of Layers 1–11 is forced by the *Needs* lines (1 → 2 → 3 → 4–8 → 9 → 10 → 11); with ATG Sections 9–15: no mapping: independent.

Research link: Layer 11 proves the feedback class of the induction on the dimension in OpenAI's formal library (2026), the counterpart of the compression lemma of OpenAI, *Arithmetic tensor geometry* (2026), Lemma 10.1, used there in Lemma 11.1 and Section 15.3; rests on the README's Summary and Layer 12 and on ATG pp. 39, 51 and 71–72, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and of personal mathematics for OAI26lib (openai/math, unrefereed), which carries 1.4, 8.5, 10.4 and 11.1 as declarations and 9.3, 10.5, 9.5 and 11.2 as steps of its proofs; field: mathematics; the sources' author is OpenAI, no match with the pull request's author; it serves the family's induction on the dimension and rests on DecisionTreeComplexity (main).

## Earlier findings

- **Pass a, round 1, F01 (P2): the remark 11.3 cited the flats of ArithmeticTensorProductFormulaPartIX without the filed status.** Repaired. 11.3 (line 876) now reads "ArithmeticTensorProductFormulaPartIX §2.2(c) states that every ℝ^n carries a flat over ℚ (proved in the collection's Lean development, the class API of Spec.lean with its term api in Proof.lean; T2 there)". I opened the two files in the cache: Spec.lean declares the class API with the one field that for every k some price over ℚ on `EuclideanSpace ℝ (Fin k)` has the distance as wire pseudometric (OAI26lib Flats/Spec.lean lines 15–16), and Proof.lean has the closed term `api : API` (OAI26lib Flats/Proof.lean line 25). The added locator is true, and both files are in the References and the manifest.
- **Pass b, round 1, F01 (P2): the needs line of 11.2 and the Layer 11 Dependencies cited `ArithmeticTensorProductFormulaPartV 6.1`, bare, of a roadmap with no text.** Repaired. The needs line of 11.2 (line 868) reads "§§9.5 and 10.4; ArithmeticTensorProductFormulaPartIV §1.2(i); ArithmeticTensorProductFormulaPartIV §9.4; ArithmeticTensorProductFormulaPartVI §6.1; ArithmeticTensorProductFormulaPartVI §7.1; ArithmeticTensorProductFormulaPartVI §7.4", and the Dependencies of Layer 11 (line 900) agree; no needs line and no Dependencies paragraph of the README names Part V or Part IX (searched). The statement of 11.2 now takes its mesh from ArithmeticTensorProductFormulaPartVI §6.1 at 𝒞 = 𝒞_ℚ, which I read at that roadmap's head: connected involutions of a nonempty finite set, the centre property at 3, and (M) of its §7.1 asking max(2, d)^r points for every r ≥ 1; the statement of 11.2 says exactly that. The supplier subsection for Part V is gone and its note stands in the scope paragraph (line 964). No new error: the route of 11.2 uses only sections on its needs line.
- **Small corrections and notes of round 1.** The route of 7.4 now bounds the bank (line 541; recomputed below). The Conventions say how Parts V and IX are cited (line 19), and every citation of one of their sections names the statement beside the number (11.3, the consumers' list, the scope paragraph: checked one by one). 4.1 and 4.3 speak of a capacity with cap as its instance (lines 343, 350, 375), which is the library's form (the capacity is a parameter of the seller and of honesty, OAI26lib Press/Offer.lean lines 168–175); see C01 for the one place this left behind. The scope's list of Part VI sections equals the contracts' list. The needs lines of 2.1 and 2.2 name the added section in words, with the reason recorded by the repair; settled.

## C01 — The auction of 6.1 takes "a seller honest for (N, L, H, tax)" without saying at which capacity

Since 4.1 makes honesty relative to a capacity ("honest for (N, L, H, tax) at a capacity", line 350), the hypothesis of 6.1 (line 462) no longer says which capacity is meant; the two bounds "N·mass ≤ cap and tax·mass ≤ cap at every box" that follow show that it is cap, and 7.2 says so in full ("honest for (N, L, H, tax) at capacity cap", line 513). With a seller honest only at a smaller capacity the boxes of 6.1 need not get good panels, so the words matter to the statement. Add "at capacity cap" after "(N, L, H, tax)" in 6.1.

## C02 — The needs lines of 11.1 and 11.2 omit the section of the stamp class, which both statements assume

11.1 assumes "the stamp class (ArithmeticTensorProductFormulaPartIV §10.3)" in its statement (line 849) and 11.2 assumes it too (line 864), but neither needs line (lines 853, 868) nor the Dependencies of Layer 11 (line 900) lists ArithmeticTensorProductFormulaPartIV §10.3; 9.4 and 9.5, through which the class enters the routes, do list it. Nothing is lost in the order, since both sections already need Part IV, but a reader of the needs line of 11.1 does not find one of its three hypotheses. Add ArithmeticTensorProductFormulaPartIV §10.3 to the two needs lines and to the Dependencies sentence.

The same holds, more mildly, for the by-hand inequalities of 2.4, 7.4, 7.5, 8.3 and 10.3, which use relations of ArithmeticTensorProductFormulaPartIV §1.1 (dH ≤ p, dp = M·S, 2^bl = p^2000, p far above r^1000) while only 1.4, 3.1, 8.5, 9.1 and 9.2 list that section.

## C03 — 3.2 defines a row on the lanes of a format, while its Check and Layer 5 use rows on other lanes

3.2 says "A row is a frame on B × X" (line 257) with X the lanes 𝔽₂^n × 𝔽₂^lo of the format of 3.1, its one need. At a scale lo = dH − 2020·dp > 0, so such a row has at least 2^lo ≥ 2 positions at each base; yet the Check of 3.2 computes on a row with one position (line 274), and 5.1 takes "a row (3.2) with bases B and lanes Y × 𝔽₂^k" for every finite abelian group Y (line 399). The library's row is for any finite set of bases and any finite abelian group of lanes (OAI26lib Press/Row.lean lines 24–26, with the evaluation at lines 66–67), and the Check and Layer 5 are right for that notion. Say in 3.2 that a row is a frame on B × X for a finite set B and a finite abelian group X of lanes, the lanes of the format in Layers 3 and 7–10.

## N01 — The Conventions define the heads H_u and the packets P_u(r) (line 24) and the contracts list ArithmeticTensorProductFormulaPartVI §1.1 for them (line 1008), but no section of the README uses either symbol; the sentence and the contract line may go, or say where the notion enters (the scores and banks of ArithmeticTensorProductFormulaPartVI §2.7).

## N02 — The Locators line of 3.2 (line 269) lacks the words "proved in the library" that the other lines with a T1 or T2 statement carry; the bound 3.2(i) has a closed term there (OAI26lib Press/Row.lean line 77).

## Adversarial pass

`Suggested.lean` declares nothing, so its table of declarations is empty; its module docstring names 1.4, 8.4 and 8.5, 9.3 and 10.5, 9.4 and 9.5, 11.1 and 11.2 with what each lacks. The ten declarations of the added unit are in the last rows. Scale facts, from ArithmeticTensorProductFormulaPartIV §1.1 at its current head: g = 10^18, 1 ≤ k ≤ M, M ≥ g, R0 ≥ g·M, R ≥ g·R0, dS ≥ g·R, S = 2^dS, dp = M·S, dH = 10·S², dT = S⁴, r = 2^R, s = 2^S, p = 2^dp, H = 2^dH, T = 2^dT, h = p^10000, P = 2^h·h/s⁴, E = T·P, q = H/p^20; n_pg = 2k·(P/q/T), n_ex = T² − T²/r^1000, n_sc = T²/r^2000.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: lanes and chunks | hi + lo + bl; a stock's injection | hi = 20·dp, bl = 2000·dp, lo = dH − 2020·dp > 0 as 10·S² > 2020·M·S; lo + bl = dH − 20·dp = log₂ q; #X·p^128 ≤ 2^(hi+lo)·p^128 = H/p^1872 ≤ q = H/p^20 | holds | none |
| Conventions: scratch depths | fl(p) against n_sc | fl(p) = p·T²/p^13 = T²/p^12 < T²/r^2000, so every slot's strip and the payload of 10.3 fit in a scratch | holds | none |
| Conventions: 𝒞_ℚ, smaller families | direction of the three monotonicities | Part VI §3.5: a 𝒞-quote is a 𝒞′-quote for 𝒞′ ⊆ 𝒞 (more quotes); §3.6: fair for 𝒞′ ⇒ fair for 𝒞 (fewer fair fees); §3.8: sound for 𝒞 ⇒ sound for 𝒞′ (weaker) | as the README says | none |
| 1.1(i), (ii) | empty tape; a bit used twice | fee 0: 2^vol scratches read the element; doubled bit: 01 read by 0 scratches against 2^(vol−2); bits of depth < d: n_pg·d·q | holds | none |
| 1.2(i)–(iii) | [l, l); l > h; A = ∅; slot 0 | [l, l): reserved iff all dictionaries have 𝒫; l > h: never; clog 2 0 = 0; keys off the image have slot 0, so a reservation in [0, 1) also fixes them, and (iii) still holds | holds | none |
| 1.3, identity draft, (i) | λ = 0; n = 0 | clause 6 at λ = 0: budget 0, a map of input pins and constants costs 0 (rule 3 of Part IV §3.3); seeds on no pins: ready with 1024·0 gates; audit = empty product 1; qual(n) = 32rE − n ≤ 64rE | holds | none |
| 1.4 | l = 0; clauses 6, 10, 11 | (n·charge − 1) + (l·charge − 1) + 1 = (n + l)·charge − 1 for n, l ≥ 1; width ≤ n·(E/H)·2^(10⁹·dp) ≤ E as (10⁹ + 1)·M ≤ 10·S; fee ≤ 2k·(P/q/T)·n·(T²/p^13)·q ≤ 2k·n·E/p^13 ≤ E; aim − 2E ≥ 32rE ≥ qual(n); qual(n + l) < qual(n) as n + l ≤ p < 32rE; clause 10: first validity false ⇒ first audit 0 ⇒ product 0 | holds | none |
| 2.1(i), Check | parity of two bits | a tree of time ≤ 1 everywhere is a leaf or one node with two leaves: depends on ≤ 1 bit | holds | none |
| 2.2(i), (ii) | n = 0, 1, 2; Q = {T}; T ∉ Q | 0 < 1, 1 < 2, 3 < 4; a child of T differs from T, so no inbox stays; states number 2^(p^4096) = the bound on #Q | holds | none |
| 2.3 | ℓ = 0; parity on 1, 0, 1 | ℓ = 0: a lap of time 0 at y has a leaf as root, new T_c is an old tree, pool unchanged; pool ≤ #C + #I·#C·2^ℓ; sum 0 in 𝔽₂, finish 1 − 2·0 = 1 | holds | none |
| 2.4(i) | by-hand bounds; clipping | (q/p^300)·p^256 ≤ q ≤ 8·m·q for m ≥ 1; log₂ of the pool ≤ 1 + dH + p^256 + (p^32 + 1)(8·dH + 1) ≤ p^4096; p^400 + p^32·8·dH ≤ p^500; clip(clip(a) + v) = clip(a + v); 3 + 3 claims 6, not 5 | holds | none |
| 3.2(i), Check | one self-looped position, width 1 | pins out and in read the one cable: [y_out = y_in] gives 2 = 2^W; (−1)^y gives 0 | holds for rows on any lanes | C03 |
| 3.4(i), Check | limit 0; exponents −aim, aim − 1, −(aim − 1) | W ≤ a·W + b·V as a ≥ 1; 2^(−aim) ≤ 2^(−aim); 2^(aim−1)·\|1 − 2d\| ≥ 2^(aim−1) > 2^(−aim); 2^(−(aim−1)) > 2^(−aim) | holds; sharp on both sides | none |
| 3.5 | the format; the potential | rows ≤ E·s^400/H; load 12·2^bl = 12·p^2000 ≤ p^2001; positions ≤ E·s^400/p^2000, so W = 6·E·s^400 at most and V = 12·E·s^400 at most; potential ≤ 18·M·E·s^400 ≤ E·s^500; seed exponents ℤ(E·s^400) ⊆ ℤ(E·H^20) | holds | none |
| 4.1 Check | the empty tile | value 1; cash 2^0·1; Bal at mass 0: 1 ≤ 2^0 and 1 ∈ ℤ; fee: 0 ≤ N·0 and 0 ≤ x + 0 + 0 + tax | holds | none |
| 4.2 | direction; connectedness | with no marked wire and μ = 0 the two universal statements over prices coincide; a market of Part VI §3.1 (closed forward along supplies) is connected in the sense of Part IV §10.1 (closed both ways) | holds | none |
| 4.3 | capacity 0 and cap | Offers at w = b = capacity needs capacity ≥ N·mass and ≥ tax·mass: the two hypotheses of honesty; 2^mass copies add mass to N·mass | holds | none |
| 5.2 | m = 0, 1, 2 | m = 0: both sides 0 with a position, both 1 with none; m = 1: {−1, 0, 1}; BooleanCircuitsAndBitArithmetic §4.4(ii) at m − 1: length m, \|z\| ≤ 2^m − 1 | holds | none |
| 5.3 | a cell's signs | ≤ 2^(Σ mass)·2^(internal width) ≤ 2^(2·pile) ≤ 2^(m−1) < 2^m when 2·pile < m | holds | none |
| 6.1 | W = 0; W = 1, N = 0 | risk(N, 0) = 0; risk(0, 1) = 3; Σ over boxes of (N + 1)·mass = (N + 1)·2W, plus W for 2^W assignments; L = 1, ζ = 0: budget ≥ 2, H·(budget + 1) ≥ 3 | holds | C01 |
| 7.4 (repaired route) | k = 0; the bank | port total ≤ H·p^2002 ≤ H²; score ≤ (2M + 1)(k + 1)·2^k·(2^k·p^2002)² ≤ 3·M^5·p^4004 < p^4010; 2^(h+lo) ≤ H/p^2000; bank ≤ H·p^2010 ≤ H² as 2010·M·S ≤ 10·S²; all < H⁸ | holds | none |
| 7.5 | laps, queries, statistics; the validator's A and S | 2^(h+lo) ≤ 2^(lo+20·dp) ≤ 2^(lo+1700·dp) = q/p^300; N₀·2^k·p^128 ≤ p^131 ≤ p^256; 2·#D + N₀ ≤ p^32; A and S are one point each (OAI26lib Press/Survey.lean line 66), so ⌈log₂ #A⌉ = 0 and #S = 1 | holds | none |
| 8.3 | piles; the child's exponent | mass ≤ τ·p^2002; N·mass, tax·mass ≤ p^2004 ≤ p^2040; cell pile ≤ 3τ³·loadCap ≤ the next loadCap ≤ p^2002, 2·p^2002 < p^2040; goal − (aim + limit) = aim; \|exponent + change + Σι\| ≤ 64rE + E·p + 2·E·s^400·τ·p^41 ≤ E·H^20, so the default never applies | holds | none |
| 8.5 | x = E/r^4000; r = 128, 129; (bound) | E = r^4000·target exactly (powers of two); goal ≤ (128·r^4001 + 1)·x ≤ r^4002·x; risk = (2N + 3)·x; L·(budget + 1) > r^9991·x; H·(budget + 1) > r^29991·x; 129² = 16641 ≥ 16513, 128² = 16384 < 16385; C·2·budget + C·(tax + 1)·#(B × Z) ≤ 2M·x/r⁹ + 2M·E·s^400/p^1998 ≤ x/r⁶ | holds | none |
| 9.1, 9.2 | last = 0; first limit; last phase; exponent of τ | base(cycles) = target·s^501 ≥ E·s^500 as s ≥ r^4000; 100·(l + 1)·log₂ τ ≤ 50100·τ²·S ≤ M·S; steps·k₀ ≤ 501·S·τ² ≤ 20·M·S; ⌊bar/r⁶⌋ ≤ ⌊2x/r⁶⌋ ≤ ⌊x/r³⌋; last phase: x/4 + last·x/(4r³) + bar/r⁶ ≤ x/2 | holds | none |
| 9.3–9.5 | k = 0; n + 2 ≤ p; the order of choices | n = 1 + 3·steps ≤ 1 + 1503·S·M; the library's proof: M ≥ Θ⁸, R0 and R arbitrary, dS ≥ every tax (OAI26lib Press/Tune.lean lines 63–79); 9.3 is the step inside its theorem on compression (Press/Iteration.lean lines 152–157), not a declaration, as the Conventions say | holds | none |
| 10.3 | exponent of an order; quota; job count | free scratch bits number vol − fee − W, so the exponent is fee + W − vol + exponent, within ℤ(r³·E) as vol = 2k·E/r^2000; r^1000·(p^(−4) + r^(−1500) + r^(−1100)) ≤ 1; jobs ≤ n·charge + p·E·s^400/H ≤ E/J⁹; (E/H)·2^(2·10⁹·dp) ≤ E/J⁹ | holds | none |
| 10.4, 10.5 | slots | n + 2 ≤ p: indexing at n < p, composition with l = 1 and n + 1 ≤ p, tasks at n + 1 < p | holds | none |
| 11.1, 11.2 | k = 0; (F); (M) | (F) of Part IV §8.1 is 11.1 (k ≥ 1, failure of (F_(k+1)), Large_k(Feedback)); Large_0 holds for every property; (M): r ≥ 1, at least max(2, d)^r points | holds | C02 |
| 11.3 | "no class containing it excludes a cube"; is (M) refuted by flats? | if 𝒞 ⊇ 𝒞_ℚ excluded the n-cube, so would 𝒞_ℚ; I found no derivation of (M), nor of its failure, from flats in every dimension, so the README's "not decided" stands | holds | none |
| 12.1, 12.2 | ATG and OAI26 at their locators | Lemma 10.1: both flat hypotheses, X₀ = C_S·S, X* = 2^(−N)·X₀, 1 ≤ N ≤ a·log h, h ≤ z ≤ c_z·X* (ATG lines 1930–1933, printed p. 39); (15.2) (ATG line 3609, p. 72); Lemma 9.2 (ATG line 1837, p. 37); Lemma 11.1 (ATG line 2578, p. 51); OAI26 Lemma 13.3 (OAI26 lines 3177–3182, pp. 68–69), Theorem 13.1 (line 2918, p. 63) | holds | none |
| addition: the six definitions | a leaf; v, then v again on false, then w on true | depth 3, costs 1 and 2; subtreesBelow 0 = [], 1 for a leaf at 1, 3 for two levels at 2 | the intended objects | none |
| addition: `eval_bind`, `cost_bind` | T a leaf; a cost that counts the leaf | (leaf a).bind k = k a on both sides; a leaf of cost 1 would break additivity | hold | none |
| addition: `length_subtreesBelow_lt` | n = 0, 1; the full tree | 0 < 1; 1 < 2; 1 + 2·(2^n − 1) = 2^(n+1) − 1 | holds | none |
| addition: `step_iterate_of_cost_le` | a leaf with t = 0; a node with t = cost | the leaf is fixed; f^[t+1] T = f^[t] (f T) with the child's cost one less | holds | none |
| addition: trees of 1.1 and comparison trees | the pinned `TauCeti.DecisionTree` and `TauCeti.CompTree` | `DecisionTree.eval`: t₁ on true, as the unit; `CompTree.eval`: left when x i < x j, so left ↦ t₁ as the unit and the contract say; bits (0, 1) and (1, 0) both true come from no order | agree | none |

## Supplier citations

Every section is new, so every cross-roadmap item of a needs line is listed, grouped by the section cited and read again at the current heads: "IV" is ArithmeticTensorProductFormulaPartIV at a9f7484 (it has moved since round 1; every cited section and clause was read again there), "VI" is ArithmeticTensorProductFormulaPartVI at 29c6cc1.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4, 3.1, 8.5, 9.1, 9.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes | yes | the tower, its exact divisions |
| 9.4, 9.5, 11.1, 11.2 | ArithmeticTensorProductFormulaPartIV §1.2, §1.2(i) | yes | yes | four nested eventualities; conjunction, monotonicity; no scale of dimension 0 |
| 1.3, 1.4, 3.4, 3.5, 8.3, 10.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | (i) monotone, (ii) sums, (iii) shifts, (v) r < min, (vi) far terms |
| 4.1, 4.3, 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes | yes | (i) cut, (ii) transfer, (iii) products, (iv) one term, (v) sums |
| 1.3, 3.1, 3.4, 3.5 | ArithmeticTensorProductFormulaPartIV §3.1 | yes | yes | encodings, Gates |
| 1.3, 1.4, 8.4, 10.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes | yes | rules (1)–(4); readiness (11) with 1024·width, closed under products |
| 7.3, 8.1 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes | yes | batched lookup |
| 1.1, 1.4, 3.3, 10.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes | yes | pages, exteriors, scratches |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.2, §6.4 | yes | yes | plans; Feedback at precision 10·r·E, worker and unlaning independent of g |
| 3.5, 9.1, 10.3, 10.4 | ArithmeticTensorProductFormulaPartIV §6.3 | yes | yes | prepared networks, six directions, coeff_g, unlanings |
| 11.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes | yes | (F); its status names 11.1 here |
| 1.2, 1.3, 2.1, 2.2, 2.4, 8.4, 10.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes | yes | states of p^4096 bits, keys of p^512 bits, p^128 inputs, 8·m·q steps, the quota T² − T²/r^1100, at most E/J⁹ jobs and gates |
| 10.4, 10.5, 11.1, 11.2 | ArithmeticTensorProductFormulaPartIV §9.4 | yes | yes | Deploy at every scale; the deployment class |
| 4.2 | ArithmeticTensorProductFormulaPartIV §10.1 | yes | yes | quotes with a mark allowance |
| 4.1, 4.3 | ArithmeticTensorProductFormulaPartIV §10.2 | yes | yes | keys with bounds w, b; tickets |
| 4.3, 8.5, 9.1, 9.2, 9.4, 9.5 | ArithmeticTensorProductFormulaPartIV §10.3 | yes | yes | sound forms, Offers, the stamp class (N before D, L, H; B after) |
| 3.2, 3.4, 3.5, 6.1, 7.4 | ArithmeticTensorProductFormulaPartVI §1.2, §1.3 | yes | yes | frames, fabrics; 1.3(i), 1.3(ii) with a ≥ 1 |
| 7.2, 7.4 | ArithmeticTensorProductFormulaPartVI §1.4 | yes | yes | mixedness |
| 7.1, 7.3, 7.4, 7.5 | ArithmeticTensorProductFormulaPartVI §1.5, §2.6, §2.7 | yes | yes | repacking (iv); scores, banks as sums over the new lanes, (v) |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.3, §2.5 | yes | yes | mixers of type (n, h, k, l); the deck of (n + l + 1)·2^k |
| 4.1, 4.2, 6.1, 7.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes | yes | markets with positive costs, shapes |
| 4.1, 5.1, 6.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes | yes | layouts, plans, patterns |
| 5.1, 6.1, 7.2 | ArithmeticTensorProductFormulaPartVI §3.3 | yes | yes | validity |
| 7.1, 7.3, 7.4 | ArithmeticTensorProductFormulaPartVI §3.4 | yes | yes | stencils, moves |
| 4.2, 4.3, 6.1 | ArithmeticTensorProductFormulaPartVI §3.5 | yes | yes | 𝒞-quotes, the case 𝒞_ℚ |
| 4.1, 4.3, 6.1, 7.2, 8.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes | yes | fees, fairness with constants (A, B); the counter is lo + hi |
| 5.1, 6.1, 7.2 | ArithmeticTensorProductFormulaPartVI §3.7 | yes | yes | kept widths, best mode, piles, outcomes |
| 8.5, 9.1, 9.4, 9.5, 11.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes | yes | soundness with C·Σκ + C·(tax + 1)·#positions, for every tax; strategies with #D_0 ≥ 6; the strategy class at n > 0 |
| 11.2 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | 𝒞-meshes on a nonempty finite set |
| 9.5, 11.2 | ArithmeticTensorProductFormulaPartVI §7.1, §7.4 | yes | yes | (M); (iv′) strategies for every cost under (M) |
| 9.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, head 23a8442 | yes | flats, (F_d) |
| 9.4 | ArithmeticTensorPricesPartII §8.4 | yes, head 571f6d5 | yes | dual-test prices over a field, wire pseudometric |
| 5.2 | BooleanCircuitsAndBitArithmetic §4.4 | yes, head 9cb6560 | yes | (ii): length m + 1 represents exactly \|z\| ≤ 2^(m+1) − 1 |
| 2.1, 2.2 | DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set; §1.5 in the Dependencies and the contracts) | Layer 1 on main ends at 1.4; 1.5 is free there and named nowhere in that README; no open pull request adds it | yes, in the unit this package adds | reviewed below |

The added unit (DecisionTreeComplexity §1.5). It belongs to that roadmap's Layer 1 and takes the form of the layer's units (a `###` heading with the next id, names in code font, a `*Needs:*` line). It is stated for any variables V and values α. It is not at the pins: the pinned `TauCeti.DecisionTree` has variables `Fin n` and Boolean outputs and no cost, the pinned `TauCeti.CompTree` runs on orders only, and a search of main and of the open roadmap heads for decision trees with values and for query trees finds no other owner. Its statements (a)–(c) follow by the inductions its route names. It carries no record line and no gap. Its declarations are whole declarations with fully qualified names for the end of the supplier's file, which imports all of Mathlib (so the iterate notation is available) and whose namespace is closed before them; a qualified declaration name opens its namespace for its own body, so the short name of the inductive type resolves. I ran no Lean.

Dependency check:

    depcheck: 86 roadmaps, 345 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
    sections: 0 finding(s) against 1b31cc686ac7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Headline theorems and padding

Headlines, from the Summary: composition (1.4), one step of a strategy (8.5), the press at one scale (9.3, 10.5), the feedback class (11.1) and its form under meshes (11.2). None is statable at the pins: each needs a scale with its derived numbers, gate counts of maps between encoded types, pages and scratches, processors, dictionaries and jobs, and from 8.5 on fabrics, fees and dual-test prices; neither pinned library has any of them, and they are far more than a few simple definitions. The module docstring names each headline with what it lacks and states nothing in its place. The file declares nothing: no padding, no `sorry`, no sorry'd data, no `set_option`.

## Verified sound

- Declarations read: 0 in `Suggested.lean`; 10 in the added unit (6 definitions with real bodies, 4 theorems).
- Targets read: the 45 sections 1.1–12.2, every line, with the Conventions, the scope and the contracts; the added unit, every line.
- Adversarial pass: 36 rows above, each with computed values; the 32 Checks of the README and the 3 of the unit recomputed: none false, none vacuous.
- Supplier citations: 34 rows above, every one opened at the head named; ArithmeticTensorProductFormulaPartIV read whole at its new head, with no cited section or clause changed in what is used.
- Library locators opened in this pass: Press/Row.lean (rows on any lanes, the evaluation, the bound), Press/Survey.lean (the vote, the lap, the validator with one-point parameters and names, the page bound), Press/Tune.lean (size, complexity, Fits, Tuned, Armed, the theorem on armed scales and its order of choices), Press/Iteration.lean (the list of declarations, the theorem on compression), Press/Offer.lean (honesty at a capacity, the seller for every capacity), Press/Result.lean (the instance), Flats/Spec.lean and Flats/Proof.lean (the class of flats and its term): 9 files, all agreeing with the README. The other files were compared by the two passes of round 1; no statement that rests on them changed since.
- Manuscript locators verified against the printed page numbers: ATG Lemma 9.2 (p. 37), Lemma 10.1 (p. 39), Section 10.6 (p. 47), Lemma 11.1 (p. 51), display (15.2) (p. 72); OAI26 Theorem 13.1 (p. 63), Lemma 13.3 (pp. 68–69): 7 of 7 correct.
- Policy: no pull-request number, process word, machine path, `lemma`, gap wording, extraction line number or algorithm in the README, the Lean file or the unit; the pull request changes only the package folder.
- Filed text: 12 sections compared; departures: none. Sections 1–12 of the filed text (board issue 40869) are carried in Layers 1–12 with their statements, constants and statuses; the citation of Part V in the filed section 11 follows the correction of round 1 (the row `corrected` of that repair, checked above against its finding); the filed route sentence that the form under meshes is "Part VI §1's statement" is carried by the scope paragraph, which says, as ArithmeticTensorProductFormulaPartVI itself does at its head, that that roadmap states the hypothesis and leaves the conclusion to this one.

## Not verifiable

- The section numbers of ArithmeticTensorProductFormulaPartIX (§§2.1(a), 2.2(c), the Remark (i) of its §2.2) and of ArithmeticTensorProductFormulaPartV (§§1.3(vi), 2.3(e), 6.1, 6.4(e)), and the sentence of 11.2 that a mesh of Part VI §6.1 with its points numbered from 1 is a mesh of Part V: neither part has a README I could open (no folder on main, no open pull request; the board holds only their filed texts). The filed text of Part IX does state, in its section 2, the induction step (a) and the flats in every dimension (c), which is what 11.3 says of them. All these citations are prose, and no needs line rests on them.
- Deploy/Scan.lean and Deploy/Code.lean of OAI26lib (the prefix sums and the padded codes named in the last bullet of 11.3) are not in the cache.
- Elaboration of the unit's declarations on the supplier's file: no Lean was run in this pass.
- The T2 routes of 3.5, 4.2, 4.3, 5.1, 8.2–8.4 and 10.2 beneath the statements named: read as far as the README's Locators lines say.

## Source issues

- none

## For the human reviewers

- ArithmeticTensorProductFormulaPartV and ArithmeticTensorProductFormulaPartIX, named in prose in 11.2, 11.3, the consumers' list and the scope paragraph, are neither on main nor open pull requests; their section numbers are those of board designs I could not open.
- Licence: all three sources lie in the repository openai/math (Apache-2.0 by its LICENSE file), unrefereed and, by that repository's own README, machine-produced; `sources.toml` records them with the class of an author's page.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bda06a85e417697482e4cdc0187c2973730987cc", "job": "RT-ArithmeticTensorProductFormulaPartVII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
