# Review of SimultaneousArithmeticRealizationPartIV (pull request #8832 at 8d59c40)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the one supplier among the seven written without a section sign that now has text in the repository, SimultaneousFeasibilityOfPricesPartIV (added by open pull request #8871), is still cited in that form, so no check reads the citation of its §2.4 and nothing orders this pull request after #8871. The mathematics checks out again: the headline statements 3.8(e), 3.10(d) and 4.13(a) agree with the formal library, every Check and scale inequality recomputes, and the three small corrections of the previous review are repaired. There is one small correction (the description's paragraph on suppliers is out of date) and no format note; the earlier finding on the suppliers that have no text stays deferred, and their place in the merge order is left to the human reviewers.

## R01 (P2) — The Needs line of 1.1 cites SimultaneousFeasibilityOfPricesPartIV without the section sign, so the citation of its §2.4, which now has text at an open pull request, is read by no check and this pull request is not ordered after that one

The data processing inequality 1.1(d) is proved by applying a clause of another roadmap; if that section is renumbered or its hypotheses change before it merges, nothing will report it, and this folder can reach main before the text it cites.

SimultaneousFeasibilityOfPricesPartIV is now added by open pull request #8871 (head 9e15a1b). Its §2.4 "Lights and data processing for trace prices", clause (c), states what the route of 1.1(d) applies, with the hypotheses the route supplies (A exact of depths 0, G good with G@0 ≤ A + x ≤ G@0, y live at A, a bid of A + x@(−1) + (φ∘x)@0). The README writes the citation as "SimultaneousFeasibilityOfPricesPartIV 2.4" on the Needs line of 1.1 (line 86) and twice in the Dependencies paragraph of Layer 1 (line 132), as the Conventions (line 34) prescribe for seven roadmaps. On the README as submitted the section check reads citations against four open pull requests and not against #8871; on a copy with `SimultaneousFeasibilityOfPricesPartIV §2.4` in those three places it reads the citation against #8871 at 9e15a1b and reports no finding. The description lists five pull requests that must merge first, and #8871 is not among them.

The smallest change: write `SimultaneousFeasibilityOfPricesPartIV §2.4` in those three places, take that roadmap out of the list of sign-less suppliers in the Conventions, and name #8871 among the dependencies in the description.

## Deferred findings

- D01 — stands

## C01 — The description's paragraph on suppliers describes the state of an earlier day: SimultaneousFeasibilityOfPricesPartIV has a pull request, and two of the four roadmaps said to stand in no merge order now stand in it

The description says "Seven further suppliers on the README's Needs lines have no pull request yet", that SimultaneousFeasibilityOfPricesPartIV is one of the "accepted designs that stand earlier in the merge order", and that "SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousFeasibilityOfPrices are designs that stand in no merge order". Today SimultaneousFeasibilityOfPricesPartIV is pull request #8871, and SimultaneousFeasibilityOfPrices and ActivationOfProjectedProductsPartII are accepted designs that stand in the merge order before this roadmap; only SimultaneousArithmeticRealization and ActivationOfProjectedProducts have neither a text nor a place.

A text that would be right: "Six further suppliers on the README's Needs lines have no pull request yet, and this pull request depends on them as well: SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPrices and ActivationOfProjectedProductsPartII are accepted designs that stand earlier in the merge order; SimultaneousArithmeticRealization and ActivationOfProjectedProducts stand in no merge order. SimultaneousFeasibilityOfPricesPartIV is #8871 and merges first."

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 — repaired: the description now reads "Seven further suppliers on the README's Needs lines have no pull request yet, and this pull request depends on them as well"; that paragraph has since gone out of date (C01 above).
- C02 — repaired: the summary block reads "the supremum over lifts of its merits, the score −ht + L·e − 2L·toll less dust^8 times a ramp", and the body "`Suggested.lean` declares nothing".
- C03 — repaired: 3.8(f) ends "(d) does not apply (f): it runs the same induction on the families of receipts themselves"; the Summary reads "the induction that *dyadic splitting* states for real functions F on finite sets"; the Conventions and the module docstring say the same.

## Verified sound

Adversarial pass (all thirteen sampled sections, the headlines, and the targets the remarks touch).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Scales (S1)–(S3) | least tower L = l^32, G = L^32, M_I = G^64, l = J | G = J^1024; J^65536 ≤ 2^J: 65536·20 = 1 310 720 > 2^20; 65536·21 = 1 376 256 ≤ 2^21 | hold; scales exist from J = 2^21 | none |
| Dial (D1)–(D3) | N = G^10000, M ≥ 10^6, d ≥ 10^6 | 10N ≤ N² ≤ n; 4N² ≤ 4M² ≤ M³ ≤ 1/ε, so ε·N ≤ 1/(4N) | hold | none |
| 1.1(b), (c) | s = {ρ}, e(ρ) = log 2, d = −1 | p_start(tap(sym, −1)) = −0.693147 = −H₀ | consistent with the Check | none |
| 1.1(d) | f = id; f = 0 | both sides H₀(s∪t, x+y); 0 ≤ H₀(s∪t, x+y) − H₀(s, x) | holds; `Over.dpi` has the same hypotheses | none |
| 1.1(d) route | SimultaneousFeasibilityOfPricesPartIV §2.4(c) at (x, −y, f) | conclusion H(G; f∘x − f∘(−y)) ≤ H(G; x + y) + p, p = −H₀(s,x) + H₀(s,f∘x) | the cited clause gives (d) | R01 (form of the citation) |
| 1.1(e) | x = y = 0; SimultaneousFeasibilityOfPricesPartIII §4.13(c) at (−x, y, z) | left 0, right 2H₀(s,z) − H₀(s,z) = Σe ≥ 0; clause gives H(−x−y) ≤ H(z+x) + H(z−y) + p(A + z@(−1)) | holds; `Over.triangle` agrees | none |
| 1.2(a)–(c) | i = 0, 2N − 1; one-point shard; G = 2, 10^6 | rise 10N, 5; E = 2nNW, doubled 4nNW, e halves; 8 ≤ 8, 2·10^12 ≤ 10^18 | hold | none |
| 2.3(c), (d) | noiseless receipt, null pile; vol src ≤ H² | merit 0 so award ≥ 0; dust^8·10N·H² ≤ dust^5 iff 10N ≤ H, and 10N ≤ N² ≤ n ≤ H | hold; `play_all` omits Rolling, `score_award` takes it | none |
| 2.4(d) | f = g = 0 on D ≠ 0; f = 0 with g injective | both children ≤ 0 so identity forces ent(deck x) = 0; left 0, right ent(deck x) | injectivity needed; `cut` takes traffic, injectivity, ε > 0 | none |
| 2.5(b) | g = 0, κ = x; f = g = id, κ = 0 | left = right − δ(x); ent(x) ≤ ent(x) + δ(x) | hold with slack δ ≥ 0 | none |
| 2.6(d), (e) | H = 10^6; v-terms | 3·10^(−18) + 10^(−372) + 2·10^(−6) ≤ 1; 2L·v/G^100 ≤ v/G^65 iff 2L ≤ G^35; G·H·(dust^5 + dust^64) ≤ 2/H³ | hold; `Compatible.split`, `Part.leaf` same hypotheses | none |
| 2.7(d) | fair roll {0,1}; roll {0,1,2}, bit 1 at 0 only | toll e/2, score −ht; toll e/3, score −ht + L·e/3 > 0 at ht = 0, e > 0 | fairness needed; `pad_toll`, `pad_award` agree | none |
| 3.8(c) | Λ = ∅ | fee(0)/G = dust/G > 0 against empty sum 0 | "nonempty" needed (`lot_fee` takes `Nonempty`) | none |
| 3.8(e) headline | Λ = ∅; J ≥ 10^6 | score ≤ L·0 − ht ≤ 0; (J^5+1)/G ≤ 2/J^1019 ≤ 2·10^(−6114); fee/2 + dust^5 ≤ fee | holds; `Receipt.Series.tensor` same hypotheses | none |
| 3.8(f) | Λ = {1,2}, a = 0, c = 1, F = (0,1,1,4); S = {λ}, T = ∅ | splits 4 ≤ 4, 6, 6; bound at d = 1 is 4, attained, depth factor 1 gives 2; c_λ ≥ −F(∅) ≥ 0 | true and sharp | none |
| 3.8(f) vs Mathlib | F(S) = f(Σ_S g), c = 0 | hypotheses become f(0) ≤ 0 and subadditivity; pinned lemma takes `f 1 ≤ 1` multiplicatively, f 0 ≤ 0 additively | agreement | none |
| 3.9(c), (e) | N = 10^6, ε = 10^(−6) | starter loss ≤ 3/(4N) = 7.5·10^(−7); top ≤ 3/(4N) + ε^16 ≤ 1/N; ε^9 < 2ε^16 means 1 < 2·10^(−42) | hold; `Entry.protect` same hypotheses | none |
| 3.10(d) headline | Λ a point; Λ = ∅ | score ≤ award + dust^5 ≤ S(d) + fee(v); score ≤ 0 = empty sums | holds; `Supplier.ledger` takes WAPI, Rolling, Social, honors | none |
| 3.10(e) | 4L ≤ M_I, M_I ≥ 10^6 | 2L·M_I² + dust^5 ≤ M_I³; L·M_I + dust^64 + M_I³ ≤ 3M_I³ ≤ M_I⁴ | holds | none |
| 3.11(c), (d) | J = ∅; twin in place of the fountain | play = mask supply at one(r); e(twin) = vol Pair/2 ≠ vol Pair | hypothesis of (c) is the fountain's | none |
| 4.12(b) | one seat, rate log 3, D/Z = 1; empty context | H₀ = 1.098612 = ent(deck); H₀(∅, const) = 0 = ent(point) | consistent | none |
| 4.13(a) headline | null pile; fountain(a) | e = 0 ≤ vol a; e = vol a, cap attained; `Pile.cap` has no Rolling argument | holds for every theater | none |
| 4.13(g) headline | Rolling ⇒ traffic; traffic ⇒ Rolling | `Theater.Rolling` is the pair (traffic, cap); cap holds always by (a) | iff in both directions | none |
| 4.13(f) | one row label | 2·#(stock slots)·#D slots of Pair(r) = #(stock slots)·#(D ⊔ D); library `pages` reads `.inl`, `.inr` | consistent | none |
| Description, suppliers | merge order and open pull requests today | PartIV of SimultaneousFeasibilityOfPrices is #8871; SimultaneousFeasibilityOfPrices, ActivationOfProjectedProductsPartII in the merge order | paragraph out of date | C01 |

Downstream use: 3.8(e), 10 clauses: theater t → SimultaneousArithmeticRealization §2.9 (no text, D01); shard r → SimultaneousArithmeticRealization §2.8 (D01); roll R → SimultaneousFeasibilityOfPrices §1.6(a) (accepted design); Rolling(t) → SimultaneousArithmeticRealizationPartII §2.5(d) (accepted design); series P → 3.8 with 2.3, 2.6, 2.7(a); receipts → 2.3 over PressureLawsAndTaggedPacketsPartIV §2.2 and PressureLawsAndTaggedPacketsPartV §§1.1, 1.2; #Λ ≤ H → SimultaneousFeasibilityOfPrices §1.5; entry x → SimultaneousArithmeticRealizationPartII §2.5; award → 2.3; fee → SimultaneousFeasibilityOfPrices §1.5(a). Not statable at the pins (no theater, receipt, shard or deck of a flow in Mathlib or Tau Ceti); the module docstring is right.

Downstream use: 3.10(d), 8 clauses: WAPI → PressureLawsAndTaggedPackets §2.1 (open head); Rolling → SimultaneousArithmeticRealizationPartII §2.5(d); Social → 3.10; supplier over a catalog → 2.7(c) with SimultaneousFeasibilityOfPrices §1.1(e); coupons, values S and products → SimultaneousFeasibilityOfPrices §1.6(b); honors → 3.10; invoice → 2.7(c); fee → SimultaneousFeasibilityOfPrices §1.5(a). Not statable at the pins, as the docstring says.

- Source locators: OAI26lib at 25d68c0, 12 of the 31 named files read (Tensor, Receipt, Part and Batch in full; Grade, Competition, Pile, Link, DPI, Triangle, Pad and Line by statement): `Series`, `Series.binary`, `single`, `lot_fee`, `void`, `depth`, `len_depth`, `tensor`, `Receipt`, `ask`, `toll`, `score`, `merit`, `award`, `play_all`, `Near`, `champion`, `Part`, `Compatible`, `Halving`, `Pile.Flat`, `split`, `leaf`, `Stain`, `retap`, `residue`, `imprint`, `Cut`, `cut`, `Entry`, `loss`, `Top`, `protect`, `Origin`, `Scope`, `Social`, `serves`, `honors`, `ledger`, `Rolling`, `Pile.cap`, `Over`, `dpi`, `triangle`, `pad_toll`, `pad_award`, `pages` agree with the README. OAI26TSF: Section 9.1 and Definitions 9.1–9.3 (p. 227), Definition 9.4, Example 9.5, Theorem 9.6 (p. 228), the two passages (p. 230), Lemma 9.7 (p. 231), the proof (p. 233), Theorem 9.27 (p. 260), with the running heads of 227, 228, 230 and 231; the six comparison lines agree with the text.
- Library at the pin: `le_csSup`, `csSup_le`, `exists_lt_of_lt_csSup` with its dual `exists_lt_of_csInf_lt`, `csInf_le` (`Mathlib/Order/ConditionallyCompleteLattice/Basic.lean`); `Real.sSup_of_not_bddAbove` (`Mathlib/Algebra/Order/Archimedean/Real/Basic.lean`); `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`); `Fintype.sum_sigma` (`Mathlib/Data/Fintype/BigOperators.lean`); `Finset.exists_subset_card_eq` (`Mathlib/Data/Finset/Card.lean`); `Fintype.sum_subtype_add_sum_subtype` (`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`); `Finset.le_sum_of_subadditive` (`Mathlib/Algebra/Order/BigOperators/Group/Finset.lean`); no theater, receipt, shard or deck of a flow in the pinned Tau Ceti.
- Cross-roadmap citations: 161 on the Needs lines (table below): 39 at open heads (PressureLawsAndTaggedPackets 4300cfd, PressureLawsAndTaggedPacketsPartIV 9924448, PressureLawsAndTaggedPacketsPartV aa68aba, SimultaneousFeasibilityOfPricesPartIII cd8f9a2, SimultaneousFeasibilityOfPricesPartIV 9e15a1b), all found, the clauses used read in PressureLawsAndTaggedPacketsPartV §1.2(b)–(d), (f), SimultaneousFeasibilityOfPricesPartIII §4.13(c) and SimultaneousFeasibilityOfPricesPartIV §2.4(c); 72 to four accepted board designs, every id present and the clauses of §§1.5, 1.6, 1.1(e), 1.4(b), 2.5(c)–(d), 3.9(d), 4.12(a), 6.18(a), 1.4(a), 2.7(c), 3.13(a), 1.1(b), 2.6(b) read; 50 to the two roadmaps without text (D01). In prose: PressureLawsAndTaggedPacketsPartIII §§3.7, 4.9(d) ("WAPI holds"), PressureLawsAndTaggedPacketsPartXI §§2.6, 3.10, SimultaneousFeasibilityOfPricesPartIII §5.14, ChannelCoding §1.4 on main.
- Automatic checks: all passed at this head. My runs: the dependency check prints `depcheck: 129 roadmaps, 614 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s)` and reads PressureLawsAndTaggedPackets (#7656), SimultaneousFeasibilityOfPricesPartIII (#8736), PressureLawsAndTaggedPacketsPartV (#8425) and PressureLawsAndTaggedPacketsPartIV (#8422); nothing changed outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` prints no message; the file declares nothing, so there is no `sorry` warning, no one-tactic probe and no `#check` comparison to make; no `set_option`; `metadata.toml` has `core = true`.
- Filed text: 21 sections compared (the five opening paragraphs, §§1–14, "Why it matters", "Known sources"); departures: none. §13(f) of the filed text (board issue 41550) writes "lanes" where 4.13(f) writes D ⊔ D, the same index set as the library's; beyond the filed text, 3.8(f), 4.13(g) and the routes of 1.1(d), (e) through the two trace-price clauses, all true.
- Overlap check: read SimultaneousFeasibilityOfPricesPartIII, ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartIV, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPricesPartII (none on main or by results listed); shared: the trace triangle (owner SimultaneousFeasibilityOfPricesPartIII §4.13(c), cited; its line 630 names 1.1(e) as the instance), data processing for trace prices (owner SimultaneousFeasibilityOfPricesPartIV §2.4(c), cited; its line 584 names 1.1(d) as the instance), kits and Grading (owner PressureLawsAndTaggedPacketsPartIV §§2.2–2.3, cited); nothing else shared.

Source independence: 19 passages compared with 2 sources (eleven statements and their library docstrings against OAI26lib; the six comparison lines, the pad of 2.7(d) and the Summary against OAI26TSF Definitions 9.1–9.4, Example 9.5 and Theorem 9.6), none shared beyond formulas, standard names and quoted titles; largest share OAI26lib, 33 file locators against 21 numbered locators of OAI26TSF; contents compared with OAI26lib (Gate folders Lesson, Ord, Cash, Tag, Bridge, each layer drawing on two or more) and with OAI26TSF Section 9.1: independent, the order forced by the Needs lines 2.6 ← 2.3–2.5, 3.8 ← 2.3, 2.6, 2.7, 3.10 ← 3.8, 3.9, 4.13 ← 4.12, 1.1, 1.2.

Research link: 3.8(e) and 3.10(d) feed the realization theorem, OAI26TSF Theorem 9.27 (OpenAI, 2026, p. 260), a step of that manuscript's proof that Tate–Shafarevich groups of abelian varieties over number fields are finite; rests on the README's Summary and on OAI26TSF Section 9.1, both unrefereed.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines 3.8(e), 3.10(d) and 4.13(a) are `Receipt.Series.tensor`, `Supplier.ledger` and `Pile.cap` of openai/math at 25d68c0, and 4.13(g) unfolds `Theater.Rolling` with `Pile.cap`. Field: mathematics. The pull request's author (CBirkbeck) matches no source author (OpenAI).

Supplier citations of the changed sections (every section is new; the note gives the cited section's title):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProducts 1.1 | no: no text on main, at an open head or on the board | not readable | D01 |
| 1.1 | ActivationOfProjectedProducts 3.7 | no: no text on main, at an open head or on the board | not readable | D01 |
| 1.1 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 1.1 | ActivationOfProjectedProducts 4.9 | no: no text on main, at an open head or on the board | not readable | D01 |
| 1.1 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or on the board | not readable | D01 |
| 1.1 | SimultaneousArithmeticRealizationPartII 3.6 | accepted board design; no pull request | yes | Lessons on entropy at a foot |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | open head 4300cfd | yes | Reads, tests and recoverability |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §4.13 | open head cd8f9a2 | yes | The translator calculus, the reverse estimate and the triangle |
| 1.1 | SimultaneousFeasibilityOfPricesPartIV 2.4 | open head 9e15a1b | yes | Lights and data processing for trace prices; written without the sign (R01) |
| 1.2 | SimultaneousArithmeticRealization 2.7 | no: no text on main, at an open head or on the board | not readable | D01 |
| 1.2 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 1.2 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or on the board | not readable | D01 |
| 1.2 | SimultaneousArithmeticRealization 3.13 | no: no text on main, at an open head or on the board | not readable | D01 |
| 1.2 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design; no pull request | yes | Budgets, the entropy preorder and packing |
| 1.2 | SimultaneousArithmeticRealizationPartII 1.2 | accepted board design; no pull request | yes | Independent products and powers of decks |
| 1.2 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design; no pull request | yes | Lifts of shards and copies of decks |
| 1.2 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design; no pull request | yes | Piles |
| 1.2 | SimultaneousArithmeticRealizationPartII 3.9 | accepted board design; no pull request | yes | The hop problem, warm tables and the table fee |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | open head 4300cfd | yes | Reads, tests and recoverability |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | Decks |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | Rank, entropy, data processing and the Ruzsa inequality |
| 1.2 | SimultaneousFeasibilityOfPrices 1.1 | accepted board design; no pull request | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 1.2 | SimultaneousFeasibilityOfPrices 1.5 | accepted board design; no pull request | yes | The tower of scales |
| 2.3 | SimultaneousArithmeticRealization 2.7 | no: no text on main, at an open head or on the board | not readable | D01 |
| 2.3 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 2.3 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or on the board | not readable | D01 |
| 2.3 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design; no pull request | yes | Budgets, the entropy preorder and packing |
| 2.3 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design; no pull request | yes | Lifts of shards and copies of decks |
| 2.3 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design; no pull request | yes | Piles |
| 2.3 | SimultaneousFeasibilityOfPrices 1.1 | accepted board design; no pull request | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 2.3 | SimultaneousFeasibilityOfPrices 1.5 | accepted board design; no pull request | yes | The tower of scales |
| 2.3 | SimultaneousFeasibilityOfPrices 1.6 | accepted board design; no pull request | yes | Rolls, coupons and palettes |
| 2.3 | PressureLawsAndTaggedPackets §1.7 | open head 4300cfd | yes | Flows, contexts, dominance and rebates |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | Kits, estates and the theorem |
| 2.3 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | Decks |
| 2.3 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | Rank, entropy, data processing and the Ruzsa inequality |
| 2.4 | PressureLawsAndTaggedPackets §1.7 | open head 4300cfd | yes | Flows, contexts, dominance and rebates |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | Kits, estates and the theorem |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | open head 9924448 | yes | The four classes for the setup of a kit with an estate |
| 2.4 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | Decks |
| 2.4 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | Rank, entropy, data processing and the Ruzsa inequality |
| 2.4 | ActivationOfProjectedProductsPartII 1.1 | accepted board design; no pull request | yes | Booths, solo prices and offers |
| 2.4 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 2.4 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design; no pull request | yes | Budgets, the entropy preorder and packing |
| 2.4 | SimultaneousArithmeticRealizationPartII 1.2 | accepted board design; no pull request | yes | Independent products and powers of decks |
| 2.4 | SimultaneousArithmeticRealizationPartII 2.4 | accepted board design; no pull request | yes | Joint packets |
| 2.5 | PressureLawsAndTaggedPackets §1.7 | open head 4300cfd | yes | Flows, contexts, dominance and rebates |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | open head 4300cfd | yes | The flow laws |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | Decks |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | Rank, entropy, data processing and the Ruzsa inequality |
| 2.5 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design; no pull request | yes | Budgets, the entropy preorder and packing |
| 2.6 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 2.6 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or on the board | not readable | D01 |
| 2.6 | SimultaneousArithmeticRealization 3.13 | no: no text on main, at an open head or on the board | not readable | D01 |
| 2.6 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design; no pull request | yes | Budgets, the entropy preorder and packing |
| 2.6 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design; no pull request | yes | Lifts of shards and copies of decks |
| 2.6 | SimultaneousArithmeticRealizationPartII 2.4 | accepted board design; no pull request | yes | Joint packets |
| 2.6 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design; no pull request | yes | Piles |
| 2.6 | SimultaneousFeasibilityOfPrices 1.1 | accepted board design; no pull request | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 2.6 | SimultaneousFeasibilityOfPrices 1.5 | accepted board design; no pull request | yes | The tower of scales |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | Kits, estates and the theorem |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | Decks |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | Rank, entropy, data processing and the Ruzsa inequality |
| 2.6 | ActivationOfProjectedProductsPartII 1.1 | accepted board design; no pull request | yes | Booths, solo prices and offers |
| 2.6 | ActivationOfProjectedProductsPartII 1.2 | accepted board design; no pull request | yes | Sector types on stations |
| 2.7 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or on the board | not readable | D01 |
| 2.7 | SimultaneousArithmeticRealizationPartII 1.2 | accepted board design; no pull request | yes | Independent products and powers of decks |
| 2.7 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design; no pull request | yes | Lifts of shards and copies of decks |
| 2.7 | SimultaneousArithmeticRealizationPartII 2.4 | accepted board design; no pull request | yes | Joint packets |
| 2.7 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design; no pull request | yes | Piles |
| 2.7 | SimultaneousFeasibilityOfPrices 1.1 | accepted board design; no pull request | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 2.7 | SimultaneousFeasibilityOfPrices 1.4 | accepted board design; no pull request | yes | Blocks, bundles and their prices |
| 2.7 | SimultaneousFeasibilityOfPrices 1.6 | accepted board design; no pull request | yes | Rolls, coupons and palettes |
| 2.7 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | Decks |
| 2.7 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | Rank, entropy, data processing and the Ruzsa inequality |
| 3.8 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.8 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.8 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design; no pull request | yes | Lifts of shards and copies of decks |
| 3.8 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design; no pull request | yes | Piles |
| 3.8 | SimultaneousFeasibilityOfPrices 1.1 | accepted board design; no pull request | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 3.8 | SimultaneousFeasibilityOfPrices 1.5 | accepted board design; no pull request | yes | The tower of scales |
| 3.8 | SimultaneousFeasibilityOfPrices 1.6 | accepted board design; no pull request | yes | Rolls, coupons and palettes |
| 3.9 | SimultaneousArithmeticRealization 1.1 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.9 | SimultaneousArithmeticRealization 2.7 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.9 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.9 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.9 | SimultaneousArithmeticRealization 3.12 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.9 | SimultaneousArithmeticRealization 3.13 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design; no pull request | yes | Lifts of shards and copies of decks |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.4 | accepted board design; no pull request | yes | Joint packets |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design; no pull request | yes | Piles |
| 3.9 | SimultaneousArithmeticRealizationPartIII 2.7 | accepted board design; no pull request | yes | Lit and washed letters; costumes |
| 3.9 | SimultaneousArithmeticRealizationPartIII 3.13 | accepted board design; no pull request | yes | Starters and slacks |
| 3.9 | SimultaneousFeasibilityOfPrices 1.1 | accepted board design; no pull request | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 3.9 | SimultaneousFeasibilityOfPrices 1.5 | accepted board design; no pull request | yes | The tower of scales |
| 3.9 | PressureLawsAndTaggedPackets §2.1 | open head 4300cfd | yes | The world rules |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | Kits, estates and the theorem |
| 3.10 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.10 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.10 | SimultaneousArithmeticRealization 3.12 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.10 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design; no pull request | yes | Lifts of shards and copies of decks |
| 3.10 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design; no pull request | yes | Piles |
| 3.10 | SimultaneousArithmeticRealizationPartIII 3.13 | accepted board design; no pull request | yes | Starters and slacks |
| 3.10 | SimultaneousFeasibilityOfPrices 1.1 | accepted board design; no pull request | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 3.10 | SimultaneousFeasibilityOfPrices 1.5 | accepted board design; no pull request | yes | The tower of scales |
| 3.10 | SimultaneousFeasibilityOfPrices 1.6 | accepted board design; no pull request | yes | Rolls, coupons and palettes |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | open head 4300cfd | yes | The world rules |
| 3.10 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | Decks |
| 3.10 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | Rank, entropy, data processing and the Ruzsa inequality |
| 3.11 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.11 | SimultaneousArithmeticRealization 3.12 | no: no text on main, at an open head or on the board | not readable | D01 |
| 3.11 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design; no pull request | yes | Lifts of shards and copies of decks |
| 3.11 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design; no pull request | yes | Piles |
| 3.11 | SimultaneousArithmeticRealizationPartIII 3.13 | accepted board design; no pull request | yes | Starters and slacks |
| 3.11 | SimultaneousFeasibilityOfPrices 1.1 | accepted board design; no pull request | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 3.11 | SimultaneousFeasibilityOfPrices 1.5 | accepted board design; no pull request | yes | The tower of scales |
| 3.11 | SimultaneousFeasibilityOfPrices 1.6 | accepted board design; no pull request | yes | Rolls, coupons and palettes |
| 3.11 | PressureLawsAndTaggedPackets §2.1 | open head 4300cfd | yes | The world rules |
| 4.12 | ActivationOfProjectedProducts 1.1 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.12 | ActivationOfProjectedProducts 3.6 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.12 | ActivationOfProjectedProducts 3.7 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.12 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.12 | ActivationOfProjectedProducts 4.9 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.12 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.12 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.12 | ActivationOfProjectedProducts 5.13 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.12 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design; no pull request | yes | Budgets, the entropy preorder and packing |
| 4.12 | SimultaneousArithmeticRealizationPartII 3.6 | accepted board design; no pull request | yes | Lessons on entropy at a foot |
| 4.12 | SimultaneousArithmeticRealizationPartIII 1.4 | accepted board design; no pull request | yes | Realizations of a live signal |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | open head 4300cfd | yes | Reads, tests and recoverability |
| 4.12 | PressureLawsAndTaggedPackets §1.7 | open head 4300cfd | yes | Flows, contexts, dominance and rebates |
| 4.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | Kits, estates and the theorem |
| 4.12 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | Decks |
| 4.12 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | Rank, entropy, data processing and the Ruzsa inequality |
| 4.13 | SimultaneousArithmeticRealization 1.1 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | SimultaneousArithmeticRealization 3.12 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | SimultaneousArithmeticRealization 3.13 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | SimultaneousArithmeticRealizationPartII 2.4 | accepted board design; no pull request | yes | Joint packets |
| 4.13 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design; no pull request | yes | Piles |
| 4.13 | SimultaneousArithmeticRealizationPartII 3.6 | accepted board design; no pull request | yes | Lessons on entropy at a foot |
| 4.13 | SimultaneousArithmeticRealizationPartII 4.10 | accepted board design; no pull request | yes | Wire coefficients and tuned signals |
| 4.13 | SimultaneousArithmeticRealizationPartII 4.12 | accepted board design; no pull request | yes | Full-rate sources; the translator keeps entropy |
| 4.13 | SimultaneousArithmeticRealizationPartII 6.18 | accepted board design; no pull request | yes | Tracks and listening |
| 4.13 | SimultaneousArithmeticRealizationPartIII 1.4 | accepted board design; no pull request | yes | Realizations of a live signal |
| 4.13 | SimultaneousArithmeticRealizationPartIII 2.12 | accepted board design; no pull request | yes | Types along stations; minting; seats |
| 4.13 | ActivationOfProjectedProducts 1.1 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | ActivationOfProjectedProducts 3.6 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | ActivationOfProjectedProducts 3.7 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | ActivationOfProjectedProducts 4.9 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | ActivationOfProjectedProducts 5.13 | no: no text on main, at an open head or on the board | not readable | D01 |
| 4.13 | ActivationOfProjectedProductsPartII 1.2 | accepted board design; no pull request | yes | Sector types on stations |
| 4.13 | ActivationOfProjectedProductsPartII 2.6 | accepted board design; no pull request | yes | Studios and typed signals |
| 4.13 | SimultaneousFeasibilityOfPrices 1.1 | accepted board design; no pull request | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | open head 4300cfd | yes | Reads, tests and recoverability |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | Kits, estates and the theorem |
| 4.13 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | Decks |
| 4.13 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | Rank, entropy, data processing and the Ruzsa inequality |

## Not verifiable

- SimultaneousArithmeticRealization and ActivationOfProjectedProducts: no roadmap text on main, at an open head or on the board (filed targets and design reviews only), so the 50 clauses cited from them were not read (D01).
- SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPrices and ActivationOfProjectedProductsPartII were read as accepted board designs; every cited id exists and the clauses listed above were read, but the texts can change before their pull requests.
- The Check "The empty root set" of 1.1 and the Downstream-consumers sentence about SimultaneousArithmeticRealization rest on the two texts that could not be read.
- The routes marked T2 rest on the collection's Lean proofs, which were read as text and not built.

## Source issues

- none

## For the human reviewers

- Order (D01): SimultaneousArithmeticRealization and ActivationOfProjectedProducts have no text in the repository or on the board and no line in the merge order; this roadmap stands at line 607, with 50 Needs citations into them.
- Four suppliers (SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPrices, ActivationOfProjectedProductsPartII) are accepted designs earlier in the merge order with no pull request; 72 Needs citations rest on them in the sign-less form that no check reads.
- Licence: both sources are in openai/math under Apache-2.0 (manifest); the filed text (section "Licence class of the sources", board issue 41550) notes an unfilled copyright placeholder and no copyright line in the Lean files.
