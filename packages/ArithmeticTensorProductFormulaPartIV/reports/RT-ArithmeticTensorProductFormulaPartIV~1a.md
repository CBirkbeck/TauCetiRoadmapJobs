<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43189#issuecomment-7966747841 -->
Red team round 1 pass a (claude) of d6ef099

Verdict: accepted

**Source independence:** 10 passages compared with 2 sources (ATG at lines 577–582, 806–817, 1754, 1815–1826, 1831–1836, 2546–2550; OAI26lib docstrings of Balance, Tagged, the stamp class and the ballot), none shared beyond runs of five words that the mathematics forces; largest share OAI26lib, 28 of 40 locators; contents compared with ATG (Sections 9–15 against Layers 1–10: independent) and with OAI26lib (a folder of files, no order of its own; Layers 1–10 group its specification files, and the order of the layers is forced by the needs 2.2→2.1, 4.2→3.3, 6.4→2.1, 7.3→5.1 and 6.1, 8.1→6.4, 7.3, 7.4, 9.4→4.2 and 6.2, 10.3→2.2): independent.

**Research link:** the README's Summary and ATG Sections 9–11 (OpenAI, 2026): the scales, two-error calculus, permutation calls, deployment and stamps are the objects of that manuscript's induction on the dimension of a flat, which the collection's formal assemblies on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups take as input.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib and ATG, an unrefereed code repository and preprint of github.com/openai/math, which carry all four headlines (Balance.cut, Sort/Pass sorted, deployAPI, the stamp class). Field: mathematics. Personal: authors "OpenAI", no match with the pull request's author. Fit: lowest rung is Mathlib filters and `TauCeti.ComparatorNetwork`.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every statement that could be recomputed was recomputed (tables below) and holds; the two Lean headlines say what README 2.2(i) and 4.1(i) say and agree with the library declarations they locate; every supplier section cited exists and states what is used; both supplier additions are true as written and placed by the rule. Five small corrections and three format notes, none blocking.

Findings: none.

## C01 — The README says that ArithmeticTensorProductFormulaPartVI applies part (a) of RegretMinimizationAndEquilibria §2.3, but in the unit this package adds, the statement Part VI applies is part (a′)

A reader who follows the citation lands on the wrong clause. The unit `additions/rme-mw-balanced-splits.md` splits the filed (a) in two: (a) is the bound on the column totals for an arbitrary sequence of rows, and (a′) "Short decks" is the existence of N rows of mean at most (1 + 2ε)·v, with the sentence "At ε = 1 the mean is at most 3 v". The short deck of ArithmeticTensorProductFormulaPartVI §2.5 uses exactly that existence statement at ε = 1 (its route, "N ≥ (R/v)·ln #columns", and its Status line). The README, in the Conventions bullet "Two general sections of other roadmaps" (line 31), in Scope and ownership (line 821) and in the contract of §2.3 (line 886), still describes the unit as having two parts, with the rows statement inside (a). Write "(a′)" in lines 31 and 821 (or "(a) and (a′)"), and list (a′) as its own item in the contract.

## C02 — The needs of 9.2 name RegretMinimizationAndEquilibria, yet its route uses no statement of that roadmap, and the README says so two paragraphs later

The `*Needs:*` line of 9.2 (line 627) and the Dependencies line of Layer 9 (line 689, "9.2 needs RegretMinimizationAndEquilibria §2.3") give a supplier edge; the comparison paragraph (line 625) says "the bound is not an instance of RegretMinimizationAndEquilibria §2.3(b): the route above carries its potential argument through". I checked the route: it uses only the definition of the rule, two elementary inequalities for ln(1 ± 1/h) and Mathlib `Real.log`. Elsewhere the README keeps comparisons out of the needs (2.2 compares with ArithmeticTensorPrices §§6.1 and 6.2 and needs only §2.1). The two lines would read true as "9.2 needs nothing beyond Mathlib `Real.log`; it is compared with RegretMinimizationAndEquilibria §2.3(b)"; or, if the edge is to stay because the filed text lists the addition under the needs of its §9, the Dependencies line would say "for the comparison only". Either way part (b) of the added §2.3 then has no user in this roadmap, and (a′) is used by Part VI alone; the consumer line that the addition gives RegretMinimizationAndEquilibria should say that, not that 9.2 rests on it.

## C03 — 9.4 defines the deployment class with Large_k and derives it by 1.2(i), but its needs do not list §1.2; two Checks use sections their needs omit

An implementer reading the needs of 9.4 (line 672: §§1.1, 3.2, 3.3, 4.2, 6.1, 6.2, 9.1, 9.2, 9.3) does not see that the statement "Large_k(Deploy) for every k" and its one-line proof (Check "Every k", line 681, "by 1.2(i)") are about the eventualities of 1.2. Add §1.2 to the needs line and to the Dependencies line of Layer 9 (1.2 needs only 1.1, so no cycle). Of the same kind, each used by a Check only and would be marked so: the Check of 6.4 uses BooleanCircuitsAndBitArithmetic §5.3 (the comparison of the code of j with a constant) and the Check of 7.4 uses the exact divisions of 1.1.

## C04 — Three Checks or remarks leave out a boundary hypothesis; none touches a stated result

- In the second Check of 1.2 (line 81) "the scale with R0 = g·M" exists only when k ≤ M; take M > max(B, g, k). With that the computation stands: R0 = g·M ≥ B and g·M < M² as M > g.
- In the Check "A wire" of 5.1 (line 358), "It is seen at no single point when p ≠ q" needs |Y| ≥ 2: for |Y| = 1 the wire is the constant 1, seen at every point and paid at 0 by (here), in agreement with the cost ‖p − q‖·⌈log₂ 1⌉ = 0.
- In the Remark of 2.2 (line 138), "a certificate … gives a table" needs I nonempty: a table of ArithmeticTensorPrices §6.1 has nonempty sets of rows and columns, and the empty family has a certificate at every mass (2.2(ii)).

## C05 — Two board packages plan the same new section of RegretMinimizationAndEquilibria

The accepted design of ArithmeticTensorProductFormulaPartVI (its 2.5, its Dependencies of Layer 2 and its contract "From TauCetiRoadmap.RegretMinimizationAndEquilibria") also adds a §2.3 "Multiplicative weights against best responses" at the end of Layer 2 of RegretMinimizationAndEquilibria, with the statement that is (a) and (a′) here; its plan says that whichever package reaches the supplier first writes it and the other cites it. This package writes it, with (b). The second to merge renumbers its addition and its citations, unless it drops its own unit and cites this one (then with the label of C01).

## N01 — The needs line of 2.1 cites "ArithmeticTensorPrices Layer 3" where its route and the Dependencies line of Layer 2 use §§3.1 and 3.6

Once §3.6 stands in the supplier, the needs line would name the two sections, as the Dependencies line already does (line 160). The same holds for "RegretMinimizationAndEquilibria Layer 2" in 9.2 if that edge is kept (C02).

## N02 — Two shorthands for sections of other roadmaps

"(its 2.5)" in Scope and ownership (line 821) and "which its 11.1 proves" in Downstream consumers (line 791) would read ArithmeticTensorProductFormulaPartVI §2.5 and ArithmeticTensorProductFormulaPartVII §11.1, so that no tool or reader takes them for 2.5 and 11.1 of this roadmap.

## N03 — The label "Short decks" of (a′) in the added §2.3 is the vocabulary of one consumer

In a roadmap on games the statement is the existence of few rows whose mean payoff is small in every column (a sparse approximate best response); the label would say that. The statement itself is general and needs no change.

## Verified sound

**The pass, statement by statement** (values computed on each side; "ok" means both sides agree).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 free values determine a scale | g = 10^18; the five derived inequalities | 2^dS ≥ dS² (dS ≥ 4); S² ≥ g·M·S needs S ≥ g·M, and S ≥ dS ≥ g³·M; S⁴ ≥ g·S²; 2^23 = 8388608 ≥ 23⁵ = 6436343, so 2^S ≥ S⁵ ≥ g·S⁴ | ok | none |
| 1.1 powers of two; Check on P/q/T | exponents | P: h + 10000·dp − 4S; q: 10·S² − 20·M·S ≥ 0 as S ≥ 2M; H/q = 2^(20·dp); P/q/T: h + 10020·dp − 4S − 10·S² − S⁴ > 0 as h ≥ g·S⁴ | ok | none |
| 1.2 (ii), Check "dimension 0" | k = 0; k ≥ 1 | k = 0: no scale (1 ≤ k), Large_0(false) true; k ≥ 1: M = max(k, g), then R0 = g·M, … gives a scale | ok | none |
| 1.2 Check "order matters" | Q = [R0 ≥ M²], bound B | R0 = g·M ≥ B, g·M < M² iff M > g; needs k ≤ M | ok with M ≥ k | C04 |
| 2.1 (i)–(vii) | each rule; I = ∅; i < 0 and i ≥ 0 in (iii), (vi) | (ii) error ≤ \|I\|·2^(−z) ≤ 2^(⌈log₂\|I\|⌉−z); (iii) i < 0: multiple 2^(z+i)·d with z + i ≥ z′; (v) 2^(−m) + 2^(−n) ≤ 2^(−r); (vi) i ≥ 0: i ≥ n; i < 0: 2^(m+i) ≤ 2^(−n) | ok | none |
| 2.1 Checks | 2^z + 2^(−z); three copies of 1/4 at z = 2; 0, 1/2, 1 at z = 1 | d = 1; \|3/4 − 4d\| ≥ 13/4 for d ≠ 0 and 3/4 > 1/4, while \|3/4 − d\| ≤ 1 at z′ = 0; \|−1 − 2d\| ≥ 1 > 1/2 | ok | none |
| 2.2 (i) cut, README and Lean | tests t = [l > b] at c = −(z + m); t = [l ≤ b < u] at c = z + L·m | low: L·l ≥ L(b + 1) ≥ z + m, tail ≤ 2^(−z); high: H·u ≥ z + L·m, middle part in 2^z·ℤ; total = kept + middle + tail | ok | none |
| 2.2 (ii)–(vi) | m ≤ n; products; one term; sums over J = ∅ | (iii) low: t′ bounded by 2^(c+n+L·l); high: t′ in 2^(c−L·n−H·u)·ℤ; (iv) x·t(0,0) ∈ 2^(c−L·m)·ℤ; (v) \|J\|·2^(c+m) ≤ 2^(c+n) | ok | none |
| 2.2 (vii) meaning | both directions | tests ±2^(L·l) and 2^(−H·u)·[one pair]; converse by the triangle inequality | ok | none |
| 2.2 Checks | f = 1, lo = 5, L = 1; f = (1, −1), lo = (0, 1); f = 1/2 | m ≥ 5, cut at b = 4 forces z = 0, 1 ≈_0 0 true, 1 ≈_1 0 false; Σ 2^l\|F_l\| = 3 so m = 2, and at m = 0 the cut would give 0 ≈_1 1, false; 1/2 has mass m iff L·m ≥ 1 | ok | none |
| 2.2 Remark, tables | row and column exponents | \|F_l\| ≤ 2^(m−L·l) = 2^(−(L·l−m)); F_(l,u) ∈ 2^(H·u−L·m)·ℤ; converse loses ⌈log₂\|R\|⌉ | ok for I ≠ ∅ | C04 |
| 3.1 Checks | {0, 3} ⊆ {0..3}; sign code; widths | low bit; (1,1), (0,0), (1,0) and (0,1) no code (library signEquiv: neg ↦ some true, pos ↦ some false); ⌈log₂ 5⌉ = 3 | ok | none |
| 3.2 bullets and Checks | n = w = 1; t = 0; constants 2 and 1/2 | n!·2^(nw) = 2 of 4 triples; one empty tuple; 2 = Σ over one guess of +1, 1/2 not an integer | ok | none |
| 3.3 routes (5)–(11) | counts | (5) \|α\|·w_α + (\|α\|−1)·w_β ≤ \|α\|(w_α + w_β); (6) 2\|t\| − 1; (7) 5n − 3 + n = 6n − 3 ≤ 16n; (8) ab + (b−1)(5a−3) ≤ 6ab; (10) 2(6w − 3), w ≤ ⌈log₂ m⌉ + 2 (m = 1: 2 ≤ 2; m = 2: 3 ≤ 3); (11) numerals 2w ≤ 4w − 2, product (4a−2) + (4b−2) + 2, option 4a − 2 + 3 ≤ 4(a+1) − 2 | ok | none |
| 3.3 Checks | signs (0, −1), (−1, −1); 3 − 5 on 3 digits | flag 0 masks bit 1 to (0,0); flag 1, bit 0 = +1; borrow 1, truncated 0, mod 8 gives 6 | ok | none |
| 4.1 network, README and Lean | h = 0, 1, 2; layer lists | N_1 = [(0, 1)]; N_2 = [(0, 1), (1, 3), (0, 1)]: pairs {0,1},{2,3}; {0,3},{1,2}; {0,1},{2,3}; 1,0,1,0 → 0,1,0,1 → 0,0,1,1; counts 0, 1, 3, 6, 10 = h(h+1)/2 ≤ h²; Lean `mirrorLayers 2` gives the same list; masks ≤ 2^h − 1 so `partner` never takes its junk branch | ok | none |
| 4.1 exchange rule | ties under a key | exchange iff ¬(κ lo ≤ κ hi), so κ of a layer's output is (min, max): a comparator stage on κ ∘ x | ok | none |
| 4.1 Check "mirror against directed" | phase 1, positions 2, 3 | bit 1 of 2 is 1, so the directed form puts the minimum on 3 (supplier §8.4) | ok | none |
| 4.2 (ii) | supplier formula S·(k′ + 2w_k + 4h + 2 + 4(L + w_d)), L = 1 + w_k + h, k′ = k + 1 | k + 7 + 6w_α + 8h + 4w_β ≤ 8(1 + h + k + w_α + w_β); S ≤ n(1+h)²/2 from 2^h ≤ 2n; second sort 8(1 + 2h) − 3 = 16h + 5; total ≤ 12n(1+h)²(…) | ok | none |
| 4.2 (iii), (iv) | counts | (n − 1)(1 + 3w_α); Z₁ + Z₂ = S·(8w_ι + 24h + 8w_α + 14), plus 3w_α·N, ≤ 15N(1+h)²(1 + h + w_ι + w_α) | ok | none |
| 4.2 Checks | keys (1,0,1); fill; lookup | σ = (1,0,2), data (b,a,c); (none,a,a,b,b); (y,x,y) | ok | none |
| 5.1 rules against the library | the eight constructors | mono, zero, here, mul, pull (V.comap s ≤ W, the order "W related implies V related"), wires (clog of card, dist), mix (8·k·r·clog), place (r·x + p, r·a) | same | none |
| 5.1 Checks | negative cost; wire | induction: each rule keeps "a < 0 ⇒ f = 0"; [y=z][z=y′] at cost 0, summed over z at ‖p−q‖·⌈log₂\|Y\|⌉ | ok; \|Y\| ≥ 2 for the last sentence | C04 |
| 5.2 Checks | \|Y\| = 3, 4 | 2·ln 2 = 1.386 against ln 3 = 1.099; 2·ln 2 = ln 4 | ok | none |
| 6.1–6.3 constants against the library | all ten | pageCount, extFill, innerFill, settingLen, workerCost, topWidth, shellExp, planCost, graphExp, graphSize | same | none |
| 6.4 Check | flags [j ≥ 10·r·E] | 10·r·E ≤ E·s^400; comparison ≤ 4n − 3 gates on about h bits, below h²; g a multiple of 2^(10rE) | ok | none |
| 7.2 bullet; 7.3, 7.4 Checks | k = 0, 1; w ≡ 1 | k wires at distance 2: 2k·n; f(y) = 1 with a = b = 0; 2k·E/r^900 < E/r^500 iff 2k < r^400 | ok | none |
| 7.3, 7.4, 6.4 against the library | Speed, Trip, Feedback | r⁵·E, 2^(E·s^400), 2kE − E/r^100; n ≤ E ≤ n + E/r^900, r·E, 2^(E·s^500), E/r^500; 10·r·E | same | none |
| 8.1 four classes against the library | k bounds, hypotheses | (F) 1 ≤ k, ¬Flat(k+1); (S) 2 ≤ k, ¬Flat(k+1); (D) 2 ≤ k; (B) 2 ≤ k, Flat k; the library's instance of (D) uses neither k nor the eventualities | same | none |
| 9.1 against the library | steps, uses, quota | 8·arity·q steps, arity = size + 1; uses count i ≤ size; quota T² − T²/r^1100; clause only when the value is nonzero | same | none |
| 9.2 bound | potential argument | two choices raise the total by 4 per σ, the chosen one by ≤ 2\|Σ\|; w ↦ ≥ w(1 ± 1/h); h²·ln(1+1/h) ≥ h − 1/2; h²·ln(1−1/h) ≥ −h − 1 for h ≥ 2 (h = 2: −2.77 ≥ −4); end ≤ 10h³·ln 2 | ok | none |
| 9.2 Checks | h = 2 | 1 → 2 either way; 4 → 7 or 3; three jobs: totals 4/4, 6/6, then 9 for x = 0 and 7 for x = 1, so x = (0, 0, 1) | ok | none |
| 9.2 against the library | accrue, ceiling, discrepancy | w + w/h + 1, w − w/h + 1, cap 2^(10h), 2h·wins ≤ (h+2)·visits + 10h³ | same | none |
| 9.3 equivalence and Checks | ι = {0,1}, d = (5,7), a = (1) | v = (5): records (1,7), (1,5) share an address; v = (7): identity call; without the clause on src the call with src = tgt = ((0,5),0), ((1,7),1), ((1,7),2) passes | ok | none |
| 9.4 step 4 | sizes | 2·m_in·(T·n_pg + 1 + C_t) ≤ 2^(2h)·2^(2h+1) < 2^(10h) | ok | none |
| 10.1 Checks | marked-only pair; marked demand; paid demand | "is the first site" is invariant, so not connected; ω·d ≤ μ·y; d ≤ γ | ok | none |
| 10.1–10.3 against the library | Market, Quote, hardware, Sound, Offers, the class | connectedness by properties invariant along paid wires; z ≥ 0; B(1+w+b)(1+clog(w+b))^100; seven clauses; ∃ N > 0 ∀ D, L, H > 0 ∃ B > 0 | same | none |
| 10.3 Check | D = ∅, μ = 0 | ticket 1 = ask; code ≤ \|A\|·w + (b+1) + 2b ≤ (\|A\|+3)(1+w+b) bits, two gates each ≤ B(1+w+b) for B ≥ 2\|A\| + 6 | ok | none |
| Scope: markets of Part VI | both directions | directed-connected implies connected along invariant properties; a wire doubled in both directions makes "passes along supplies" the same as invariance | ok | none |
| Addition, ArithmeticTensorPrices §3.6 (a)–(e) | Gaussian g; Checks | (c) \|a·e\| ≤ 2^(k−P); (d) real part of −1 − 2g odd; (e) 1/2 is 1-close to 0, 1 is not; \|3/4 − 4g\| ≥ 13/4 for g ≠ 0 | ok | none |
| Addition, RegretMinimizationAndEquilibria §2.3 (a), (a′) | \|J\| = 1; J = 2, R = 1, ε = 1/2, N = 5 | e^y ≤ 1 + y + y² on [0, 1]; q_t(j₀) = 0.5, 0.6225, 0.7311, 0.8176, 0.8808, sum 3.552; 5 − 3.552 = 1.448 > 2·ln 2 = 1.386; (1.5)(3.552) + 1.386 = 6.714 ≥ 5; (a′): (R/ε)·ln\|J\| ≤ ε·v·N | ok | none |
| Addition §2.3 (b), README and Lean | 𝒮 = {{1,2}}, ε = 1/2; n = 0 | Φ₁ = 2; Φ₂ = 1.5 or 2.5; derivative ln((1+ε)/(1−ε)) + ε/(1−ε²), recomputed; n = 0: all S empty, 0 ≤ ln(2\|𝒮\|)/(2ε) | ok | none |

**Suggested.lean, declaration by declaration** (9 read, with the elaborated types given to this pass; no Lean was run here).

| declaration | context | compared with | result |
| --- | --- | --- | --- |
| `Close` | no variables | README 2.1(a); library Near | same (2^(−z) written as an inverse) |
| `HasBalance` | `{I : Type*} [Fintype I]` explicit | README 2.2(b); library Balance | same clauses, integer exponents c + L·l, c − H·u, c − L·m |
| `HasBalance.cut` | binders explicit | README 2.2(i); library Balance.cut | same; true by the two tests above |
| `partner` | none | README 4.1(a) | i ⊕ m below 2^h; junk branch unused by the theorem |
| `layerStep` | `[DecidableRel r]` explicit | README 4.1(a); library Pass.step | same rule |
| `mergeLayers`, `mirrorLayers` | none | README 4.1(a) | lists computed for h ≤ 2, as above |
| `runLayers` | explicit | README 4.1(a) | fold from the first layer |
| `runLayers_mirrorLayers_sorts` | `[LinearOrder β]` explicit | README 4.1(i), for the relation through κ; library sorted | same; true by the zero–one principle on κ ∘ x |

Headline theorems of the README: the cut (stated), the mirror network (stated), exact deployment and the stamp class (not statable; the module docstring names both and what is missing: gate counts on encoded types, and dual-test prices; I found no Boolean circuits or derivations in the pinned Mathlib or Tau Ceti, whose `TauCeti.ComparatorNetwork` is the only neighbouring carrier). Nothing in the file is padding: neither theorem follows from a library lemma or a definition. No `set_option`, no sorry'd data, `theorem` throughout, every declaration has a docstring, the four imported modules exist at the pin.

**Supplier citations of the sections** (BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartIII and ArithmeticTensorPricesPartII read at the heads of their open pull requests; the others on main).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ArithmeticTensorPrices Layer 3 (§§3.1, 3.6) | §3.1 on main; §3.6 is this package's addition, next free id after 3.5 | yes | N01 |
| 3.1 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2, 7.3 | yes | yes: derivations on any set of situations with constants free; offset code on ⌈log₂(2m+1)⌉ bits; encodings on w bits; option code (1, e(y)), (0, 0^w) | |
| 3.3 | BooleanCircuitsAndBitArithmetic §§1.1, 1.2, 1.4, 1.5, 5.1, 5.2, 5.3, 6.1, 6.2, 7.2, 7.3 | yes | yes: 5n − 3, 5n − 3, 4n − 3; ab + (b−1)(5a−3); 8n² + 5n − 1 with the convention at 0; numeral test ≤ w gates; laws and pullback of derivations | §§1.1, 1.2, 1.4 seen by heading only |
| 4.1 | BooleanCircuitsAndBitArithmetic §§8.3, 8.4 | yes | yes: the merge sorts every cyclic rotation of a nondecreasing-then-nonincreasing input; mirror form sorts every linear order, depth h(h+1)/2 | |
| 4.1 | ComparisonSortingAndSelection §§4.1, 4.2 | yes (main) | yes: comparators, monotone maps commute, zero–one principle | |
| 4.2 | BooleanCircuitsAndBitArithmetic §§1.2, 7.3, 8.4, 9.2, 9.3, 10.1 | yes | yes: counts as recomputed above | |
| 5.1 | ArithmeticTensorProductFormula §3.1 | yes | yes: views of finite support, join, products, push-forward, pull-back, atoms | |
| 5.2 | ArithmeticTensorProductFormula §§2.2, 2.3 | yes | yes: layouts; exact prices, price −∞ exactly at 0; wire value ‖a − b‖·ln q in its Checks | |
| 8.1 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes: flats, (F_E), (F_d) | |
| 9.2 | RegretMinimizationAndEquilibria Layer 2 (§2.3) | §2.3 is this package's addition, next free id after 2.2 | the route uses nothing of it | C02 |
| 9.3, 9.4 | BooleanCircuitsAndBitArithmetic §10.4 | yes | yes: the bullet "Without the tag" | |
| 10.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes: dual-test prices, p(0) = 0, d_p(a, b) = p(E_ab(2)), values in bits | |
| 10.4 | ArithmeticTensorPricesPartII §8.4 | yes | yes: (a) d_p(g_i, g_j) ≤ w_p(g) ≤ Σ d_p(a, g_i); (b) for S finite and nonempty | |
| 10.4 | ArithmeticTensorPrices §1.3 | yes (main) | yes: (a) sup norms | |
| 10.4 | BooleanCircuitsAndBitArithmetic §4.4 | yes | yes: (i) digits of z with \|z\| ≤ 2^m | |
| addition §3.6 | ArithmeticTensorPrices §3.1 (own roadmap) | yes | yes: P an integer ≥ 0, error ≤ 2^(−P), Gaussian multiple | |
| addition §2.3 | RegretMinimizationAndEquilibria §1.2 (own roadmap) | yes | yes: `hedge`, payoff convention, bound log n/η + ηΔ²T/8, which at η = ε/R is the R·log\|J\|/ε + εRN/8 the unit quotes | |

The sections of Parts VI and VII named in status lines and in Scope exist in those parts' designs on the board: ArithmeticTensorProductFormulaPartVI §§2.5, 3.1, 3.8, 7.1 and ArithmeticTensorProductFormulaPartVII §11.1.

**The additions.** Both units end their layers with the next free id, in the form of the last unit there (a `###` heading, the supplier's own needs label), carry no record line, no gap and no hidden text; neither supplier mentions the new id. The ArithmeticTensorPrices unit cites OAI26lib only at a locator this README gives (2.1). The four declarations of `additions/rme-mw-balanced-splits.lean` use `hedge`, `OnlineAlgorithm.play` and `simplex` as the supplier's file declares them, by full names after its namespace closes; `⬝ᵥ` is global notation at the pin and `Real.abs_exp_sub_one_sub_id_le`, `Real.add_one_le_exp` exist there. CombinatorialDiscrepancy does put algorithms that find colourings outside its scope, as the README says.

**Policy.** The pull request changes only the package folder (README, Suggested.lean, metadata, additions, a report). No pull-request number, process narrative, machine path, `lemma` or `set_option` in the README, the Lean file or the units; every section has a locator and a needs line.

**Direction of supply.**

    depcheck: 83 roadmaps, 330 edges, 0 problem(s)

**Needs of the sections.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Ownership.** Searched by object in the roadmaps on main, the 83 open heads listed and the board's packages: balance certificates, paid functions, permutation calls and tagged functions, scales, markets with marked wires have no other owner. The bitonic network in mirror form is BooleanCircuitsAndBitArithmetic §8.4's, cited; 4.1 states it in layers on records and its Lean name is declared nowhere else. The one shared object is the section of C05.

**Counts.** Declarations read: 9, and 4 in the addition. Targets read: 28 sections, and 2 added units. Locators verified: ATG 12 of 12 (Definition 5.1 p. 12; Lemma 5.10 and Corollary 5.11 p. 17; Sections 6–8 pp. 18–33; Section 9.1 and Theorem 9.1 p. 35; the paragraph on sorting p. 36; Section 9.2 and Lemma 9.2 p. 37; Lemma 10.1 p. 39; Section 10.6 p. 47; Section 11 p. 50; printed pages read from the running heads); OAI26lib 17 files opened (Scale, Near, Balance, Sign, CheckSpec, Paid, FeedbackSpec, SpeedSpec, TripSpec, TaskSpec, StampSpec, Goal, Press/FeedbackAPI, Diag/Close, Deploy/Ballot, Sort/Pass, and ExtendedRiemannHypothesis/Price/View/Defs), every declaration name checked in them present. Checks tested: 57 in the README read, those with numbers recomputed (table above), and 6 in the units. Sibling citations checked: 16 rows above, and 5 sections of Parts VI and VII.

Source independence: 10 passages compared with 2 sources (ATG at lines 577–582, 806–817, 1754, 1815–1826, 1831–1836, 2546–2550; OAI26lib docstrings of Balance, Tagged, the stamp class and the ballot), none shared beyond runs of five words that the mathematics forces; largest share OAI26lib, 28 of 40 locators; contents compared with ATG (Sections 9–15 against Layers 1–10: independent) and with OAI26lib (a folder of files, no order of its own; Layers 1–10 group its specification files, and the order of the layers is forced by the needs 2.2→2.1, 4.2→3.3, 6.4→2.1, 7.3→5.1 and 6.1, 8.1→6.4, 7.3, 7.4, 9.4→4.2 and 6.2, 10.3→2.2): independent.

Research link: the README's Summary and ATG Sections 9–11 (OpenAI, 2026): the scales, two-error calculus, permutation calls, deployment and stamps are the objects of that manuscript's induction on the dimension of a flat, which the collection's formal assemblies on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups take as input.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib and ATG, an unrefereed code repository and preprint of github.com/openai/math, which carry all four headlines (Balance.cut, Sort/Pass sorted, deployAPI, the stamp class). Field: mathematics. Personal: authors "OpenAI", no match with the pull request's author. Fit: lowest rung is Mathlib filters and `TauCeti.ComparatorNetwork`.

Filed text: 10 sections compared, with the preamble, the three filed additions and the end goal; departures: none. The clause on cyclic rotations filed as an addition to ComparisonSortingAndSelection is carried as the citation of BooleanCircuitsAndBitArithmetic §8.3, which states it; the routes of the filed text, §8, board issue 40862, for (F) follow Parts VI and VII to their present ids; the constants of §§1, 6, 7, 9 and 10 agree with the filed ones and with the library.

## Not verifiable

- The sections ArithmeticTensorProductFormulaPartV §§8(b) and 10, ArithmeticTensorProductFormulaPartVIII §14(c) and ArithmeticTensorProductFormulaPartIX §§1 and 2(a), named in the status lines of 5.2 and 8.1: those parts are packages on the board with a filed text and no README yet, so the ids are the filed ones and may move as those of Parts VI and VII did.
- The T2 routes of 9.4 and 10.4 and rule (9) of 3.3 beyond span(y) ≤ span(x): I read the library's statements (Deploy, the stamp class, their instances' types), not the proofs beneath them; the library's own gate constants (2^50 in 9.3, the constants of rules (5)–(11)) are taken from its statements, and only the README's smaller counts were recomputed.
- Elaboration: no Lean was run. The types of the nine declarations are the elaborated ones given to this pass; the four declarations of the addition were read against the supplier's file, not elaborated.
- The semantic search of the library near-matches was unavailable; the name search found no declaration of the two theorems at the pins.

## Source issues

- none

## For the human reviewers

- **Licence.** `Close`, `HasBalance`, `partner`, `layerStep`, `mergeLayers`, `mirrorLayers` of `Suggested.lean` restate, under other names, Near, Balance, Pass.peer, Pass.step, merge and network of OAI26lib (Near.lean, Balance.lean, Sort/Pass.lean; Apache-2.0); the body of `partner` coincides with Pass.peer.
- **Licence.** Both sources are unrefereed and machine-written (the repository's own description); the README says so in Conventions and References.
- **Arrangement.** Each layer restates one group of the library's specification files (Layer 1 Scale; 2 Near, Balance; 3 Wire, Sign, CheckSpec; 4 Sort; 5 Paid; 6 FeedbackSpec; 7 SpeedSpec, TripSpec; 8 Goal; 9 TaskSpec, Deploy; 10 StampSpec, Stamp), as the filed text asks.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d6ef099b025ab40d3ef115882abd8f0c08f13018", "job": "RT-ArithmeticTensorProductFormulaPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
