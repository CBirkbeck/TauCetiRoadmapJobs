<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44999#issuecomment-8051563942 -->
Review (claude) of f42bae4

Verdict: accepted

**Source independence:** 19 passages compared with 2 sources (the statements and docstrings of the 13 sections against OAI26lib; Definitions 9.1–9.4, Example 9.5 and Theorem 9.6 against the six comparison lines and the Summary), none shared beyond titles quoted as titles and the score formula; largest share OAI26lib, 33 of 62 locators; contents compared with OAI26lib (folders Lesson, Ord, Cash, Tag, Bridge, each layer drawing on two or more) and with Section 9.1 of OAI26TSF (definitions, example, theorem, splitting, data processing, polarization, proof): independent. The order of the sections is forced by the needs 2.3 ← 1.2, 2.5 ← 2.4, 2.6 ← 2.3–2.5, 2.7 ← 2.3 and 2.6, 3.8 ← 2.3, 2.6 and 2.7, 3.10 ← 3.8 and 3.9, 3.11 ← 3.9 and 3.10, 4.13 ← 1.1, 1.2, 2.7 and 4.12.

**Research link:** the tensorization and the ledger are steps toward the realization theorem, Theorem 9.27 of OpenAI (2026), which the manuscript on Tate–Shafarevich groups uses; the README's Summary names the three end results (zeros and ranks of elliptic L-functions, finiteness of Ш). Rests on the README's Summary and on OAI26TSF Section 9.1 and Theorem 9.27, both unrefereed.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline targets 3.8(e), 3.10(d) and 4.13(a) are `Receipt.Series.tensor`, `Supplier.ledger` and `Pile.cap` of openai/math, read at commit 25d68c0; this meets published mathematics, personal mathematics and importance and fit. Field: mathematics. 3.8(f) is an elementary lemma written here, checked by a proof.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no finding. All 13 sections were set beside the formal library's declarations at commit 25d68c0 and agree in hypotheses, constants and directions; the scale arithmetic and the Checks were recomputed; the one Lean statement elaborates with `sorry` as its only warning, resists six one-tactic probes, and I proved it in a test file along the README's route. There is one small correction (the supplier citations on the Needs lines are written without the section sign, which makes the checks silent about eight suppliers) and one format note, neither blocking. Two suppliers could be compared with their filed texts only, and five suppliers are in no merge order: see "Not verifiable" and "For the human reviewers".

## C01 — The Needs lines and Dependencies paragraphs cite eight suppliers without the section sign, so the dependency and section checks read nothing where they would otherwise report 82 citations of roadmaps that are not yet in the tree

A reader who sees the two checks come back clean concludes that every supplier is placed before this roadmap. That is not what the clean result means here. On the 13 Needs lines and the 4 Dependencies paragraphs, the sections of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices and its Parts III and IV, SimultaneousArithmeticRealization and its Parts II and III are written as `ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 3.7` (for instance the Needs line of 1.1, line 87), 167 citations in all, while PressureLawsAndTaggedPackets and its Parts keep the sign on the same lines. I restored the sign in a copy of the README and ran the section check on it: it prints 82 lines of the form `UNRESOLVED: … ActivationOfProjectedProducts §1.1: no roadmap has that name` (15 for ActivationOfProjectedProducts, 3 for its Part II, 14 for SimultaneousArithmeticRealization, 33 and 5 for its Parts II and III, 10 for SimultaneousFeasibilityOfPrices, 1 each for its Parts III and IV). Those lines are true: none of the eight is on main or in an open roadmap pull request. On the README as submitted the same check prints `0 finding(s)`.

No supply edge is lost for good: in a test tree holding the suppliers' texts, the roadmap repository's reader returns the same 499 references for the README with and without the signs, and no unresolved or cyclic line for either. So this is not a wrong citation, and it does not block. The house form on these lines is the roadmap's full name and a sign (`ActivationOfProjectedProducts §1.1`, `SimultaneousArithmeticRealizationPartII §§2.3 and 2.5`); the port should write the lines that way, as the prose of the README already does, once the suppliers are on main or in open pull requests. Until then the true state is that eight suppliers cannot be resolved by the tools, and the port waits for them rather than passing the check through a form it does not read.

## N01 — The only Lean statement is a lemma about an arbitrary real function on finite sets, listed in the Summary among the four headline theorems

`le_sum_of_dyadic_split` (3.8(f)) mentions none of the roadmap's objects; the module docstring is candid that it is "the combinatorial core" and that the three theorems about receipts, the ledger and piles are not statable at the pins. It is a real target (see the probe below), so I ask for no deletion. The Summary would read more exactly if it called 3.8(f) the lemma behind the tensorization rather than a fourth headline theorem; the choice is the author's.

## Verified sound

**Elaboration.** `lake env lean` on `packages/SimultaneousArithmeticRealizationPartIV/Suggested.lean` from the content checkout: one message, `declaration uses 'sorry'` at the theorem. No `set_option`, no sorry'd data, no Tau Ceti import, three Mathlib module imports, all existing at the pin. The elaborated type is the README's 3.8(f) with every hypothesis: `∀ {ι} [DecidableEq ι] (F : Finset ι → ℝ) (a c : ι → ℝ), F ∅ ≤ 0 → (∀ i, F {i} ≤ a i + c i) → (∀ S, S.Nonempty → ∀ T ⊆ S, F S ≤ F T + F (S \ T) + ∑ i ∈ S, c i) → ∀ (d : ℕ) (S : Finset ι), S.card ≤ 2 ^ d → F S ≤ ∑ i ∈ S, (a i + (↑d + 1) * c i)`. There is no section variable to lose.

**Padding probe (the one sorried theorem).** `simp`, `simp_all`, `aesop`, `grind`, `linarith [h_split S]` and `exact Finset.le_sum_of_subadditive _ h_empty … _ _` all fail on it. A full proof (induction on `d`, `Finset.exists_subset_card_eq` at `min (2 ^ d) #S`, `Finset.card_sdiff_of_subset`, `Finset.sum_sdiff`) elaborates without error, so the statement is true as written and is not padding.

**Headline theorems.** From the Summary: tensorization 3.8(e); dyadic splitting 3.8(f); the ledger 3.10(d); the cap and rolling as traffic 4.13(a), (g). 3.8(f) is stated. The other three are named in the module docstring as not statable, each with the carriers it lacks (theaters, shards, lifts, piles, kits, decks of a flow, grids, coupons, costumes, frames). I searched the pinned Tau Ceti for `Receipt`, `Theater` and the like and found no such carrier; the reason holds. Backticked names of this roadmap's own in the README: only `le_sum_of_dyadic_split`, which the Lean file declares.

**Mathlib names at the pin** (each resolved by elaboration to its module): `csSup_le`, `le_csSup`, `exists_lt_of_lt_csSup`, `csInf_le`, `exists_lt_of_csInf_lt` in `Mathlib/Order/ConditionallyCompleteLattice/Basic.lean`; `Real.sSup_of_not_bddAbove` (`¬BddAbove s → sSup s = 0`) in `Mathlib/Algebra/Order/Archimedean/Real/Basic.lean`; `Finset.expect` in `Mathlib/Algebra/BigOperators/Expect.lean`; `Fintype.sum_sigma` in `Mathlib/Data/Fintype/BigOperators.lean`; `Finset.exists_subset_card_eq` (`n ≤ #s → ∃ t ⊆ s, #t = n`) in `Mathlib/Data/Finset/Card.lean`; `Finset.le_sum_of_subadditive` in `Mathlib/Algebra/Order/BigOperators/Group/Finset.lean`, whose hypothesis at the pin is `f 0 ≤ 0`, as the README and the docstring say. All ten are where the README puts them.

**Sources, the sample: all 13 sections against OAI26lib (31 files in the worker's cache, read as text) and the comparison against OAI26TSF.** All 242 declaration names on the README's Locators lines occur in the files named. Statements read beside the README:

- 1.1: `Over` (live, covers for every d), `Over.map` (both implications), `pair`, `good`, `price` (`d * ∑ r ∈ s, r.e`), `entropy`, `past`, `past_bid` (cold bid on `start (s ∪ t)`), `dpi` (additive `f`, `L₀ t y`, disjoint), `Over.triangle` (`H₀ t (x+y) ≤ H₀ (s ∪ t) (z+x) + H₀ (s ∪ t) (z+ -y) - H₀ s z`).
- 1.2: `Stage.rise` = `5 * (2*N - i)`, `Stage.ramp` (depth `rise * n`), `Pile.ramp` (rank over `Z r`), `ramp_le` (`≤ 10*N*e`), `copy_ramp`, `stretch_le`, `sheet_copy`, `E_dbl`, `Z_dbl`, `stretch_e`, `stretch_ht` (halves), `stretch_ramp` (`≤ ramp/2`), `vol_s` (`≤ G^2`), `vol_pair_eq`, `vol_pair` (`≤ G^3`).
- 2.3: `Receipt` (src, dst, additive beam, mist), `ask`, `toll` (`𝔼`), `score` = `-ht + L*e - 2*L*toll`, `merit` = `score - dust^8 * ramp`, `scores`, `award := sSup scores`, `award_bound`, `play`, `score_le`, `score_merit` (needs `vol ≤ H^2`), `ask_lift`, `merit_copy`, `Near`, `champion`.
- 2.4: `Stain`, `retap`, `residue` (traffic), `imprint` (ε > 0, no traffic), `Cut` (twelve fields as in (d)), `cut` (traffic, `f.prod g` injective, ε > 0).
- 2.5: `deck_discard`, `deck_divide` (Full, `k ≤ x`, null), `Cut.divide` (`b.prod a`, `(q.comp g).prod (p.comp f)`): the order of the README's (c).
- 2.6: `Part` (wire law, square law), `Compatible` (`(b.mist i).prod (a.mist i)`), `Part.tone`, `Halving`, `Compatible.halve`, `Halving.tolls`, `Halving.score`, `Pile.Flat` (`defect / E r ≤ dust^4 + vol / G^100`), `Compatible.split`, `leaf`.
- 2.7: `pi_vol`, `pi_mist`, `pi_lift`, `spot_noise`, `spot_inj` (`Subsingleton`), `compatible`; `Bill`, `eat_deck`, `haze_stack`, `haze_entropy`, `haze_lift`, `mist_lift`, `award_lift`, `near_lift`; `invoice_pi`; `pad_beam`, `pad_mist`, `pad_toll` (`2 * toll = e` on every lift), `pad_award` (no rolling hypothesis).
- 3.8: `Series` (basic, flat), `small_lot`, `champion_pi`, `Series.binary`, `Series.single`, `lot_fee` (`Nonempty`), `void`, `Series.depth`, `len_depth` (`≤ 2^(J^5)`), `Series.tensor`.
- 3.9: `Entry` (b ∈ [0, 1], costumes with `room b i`, `tagTrim i`), `loss` (four terms, `eps * max 0 (N - e)`), `pays`, `Top` (`eps^16`), `copy_top` (WAPI, rolling), `bound` (`≤ N⁻¹`, rolling unused), `step`, `winner`, `protect` (`eps^8`).
- 3.10: `Pile.Origin` (two constructors), `Bill.Scope` (fog ≤ `M`), `Theater.Social` (scope `H^2`), `scope_many`, `serves`, `secure`, `series`, `honors`, `ledger` (`(Coupon.pi d).S + ∑ j, fee`), `nil_toll` (`M^2`), `price_bound` (`M^3`), `winner_cost` (`M^4`).
- 3.11: `Mist` (all with `e = vol`, `ht = 0`; set, home, best), `supply`, `origin`, `bill`, `scope`, `copy`, `copy_supply`, `copy_bill`, `fill`, `Play`, `Mist.play`.
- 4.12: `pairRoster`, `pairRoster_roots`, `pairRoster_vec`, `from_roots`, `L₀_vec`, `Hw_vec`, `H₀_vec`; `Display` with `live`, `H` (`ent * (D / Z)`), `pair`, `push`, `packet`; `Share` with `ht`, `rate`, `rank`, `joint`, `rangePacket_share`.
- 4.13: `packet_rate`, `packet_ht`, `Display.price`, `Player.display`, `H`, `height`, `from_sym`, `to_sym`, `tune`, `sing`, `steady`, `fresh`, `Pile.cap` (no rolling hypothesis), `fountain_e`, `fountain_ht`; `Matched` with `obtain`, `entropy`, `cost`, `fee`; `slope_ramp`, `run`, `tap_run`, `knows_run`, `good_run`, `price`, `price_run`, `Matched.run`; `Screen` with `fog_inj`, `display`, `over`, `rate`, `tune`, `price`, `response`, `fresh`; `twin`, `twin_e`, `twin_cost`; `pages`, `line_cell`, `line_cover`; `Theater.Rolling` is the pair (traffic, cap).
- OAI26TSF: Section 9.1 and Definitions 9.1–9.3 on the page whose running head is 227 (OAI26TSF lines 11291–11330); Definition 9.4, Example 9.5, Theorem 9.6 on 228 (lines 11341, 11353, 11361); the two named passages on 230 (lines 11431, 11466); Lemma 9.7 on 231 (line 11498); the proof of Theorem 9.6 from 233 (line 11621); Theorem 9.27 on 260 (line 12961). The six lines of "Comparison with the manuscript" agree with the text: the score of Definition 9.4, the capacity E_26·v of Definition 9.2, the height bound E_27·v + δ_8, the second round, the joint bound with total charge over E_65 plus δ_8, the padding test of Example 9.5 and the converse sentence.

**Adversarial table** (sampled targets, headlines; values computed).

| statement | instance | values on each side | result | change |
| --- | --- | --- | --- | --- |
| (S1)–(S3) | scale inequalities | G ≥ L^32 ≥ l^1024 ≥ J^1024; L² ≤ G^(1/16) so 2L ≤ G^35; 4L ≤ L² ≤ G ≤ M_I; H = M_I^(J^4) ≤ 2^(J^5); dust² ≤ 10^(−6)·dust | hold | none |
| (D1)–(D3) | dial | 1/s ≤ s^(−1000) ≤ zmin; 4N² ≤ 4M² ≤ M³ ≤ 1/ε, so ε·N ≤ 1/(4N) | hold | none |
| 1.1(d) | f = id; f = 0 | both sides H₀(s ∪ t, x + y); 0 ≤ H₀(s ∪ t, x + y) − H₀(s, x) | consistent with the Check | none |
| 1.1(d) route | SimultaneousFeasibilityOfPricesPartIV §2.4(c) at (x, −y) | G = A + tap(x, 0) gives G@0 ≤ A + x ≤ G@0; conclusion H(G; f∘x − f∘(−y)) ≤ H(G; x + y) + p with p = −H₀(s, x) + H₀(s, f∘x) | is (d) | none |
| 1.1(e) | x = y = 0 | left 0; right 2H₀(s, z) − H₀(s, z) = Σe ≥ 0 | holds | none |
| 1.1(e) route | SimultaneousFeasibilityOfPricesPartIII §4.13(c) at (−x, y, z) | z − (−x) = z + x; p_τ(A + z@(−1)) = 0 − Σe = −H₀(s, z) | is (e) | none |
| 1.2(a) | i = 0; i = 2N − 1 | rise = 10N; rise = 5 | 0 ≤ rise ≤ 10N | none |
| 1.2(c) | G = 10^6 | 2·10^12 ≤ 10^18 | holds | none |
| 2.3(c), (d) | unbounded merits | sSup = 0; a member above −δ exists; (d) needs the bound L·vol(src) | junk value harmless | none |
| 2.3(d) | vol(src) ≤ H² | dust^8·10N·H² ≤ dust^8·H³ = dust^5 | holds | none |
| 2.4(d) | f = g = 0, D ≠ 0 | left ≤ block(0) = 0, right ≤ map(κ, 0) = 0, identity forces ent(deck x) = 0 | injectivity needed | none |
| 2.4(d) route | entropies | ent(left)/#b + ent(right) = ent(map(x, f)) + ent(x) − ent(map(x, f)) | = ent(deck x) | none |
| 2.5(a) | c((p₁, p₂), β) = (p₁, p₂ − β) | c∘((f, g), g) = (f, 0) = inl∘f; c∘inl = id | route closes | none |
| 2.5(b) | g = 0, κ = x; a = b = 0, f = g = id, κ = 0 | ent(a + map(x, f)) + ent(b) on both sides, slack δ(x); ent(x) ≤ ent(x) + δ(x) | holds | none |
| 2.5(c) | roles in (b) | first map q∘g on κ, second p∘f on deck x, decks (b, a) | prod(b, a), (q∘g, p∘f) as stated | none |
| 2.6(c) | score identity | score(y) + score(z) ≥ −ht(x) − η + L·e(x) − 2L·(toll(x) + δ/E) | (c) | none |
| 2.6(d) | H = 10^6 | G·H·(3dust^5 + dust^64 + 2L·dust^4) ≤ 3/H³ + 1/H^62 + 2/H ≈ 2·10^(−6) ≤ 1; 2L·v/G^100 ≤ v/G^65 | holds | none |
| 2.6(e) | fee | G·H·(dust^5 + dust^64) ≤ 2/H³ ≤ 1 | holds | none |
| 2.7(d) | fair roll; roll {0, 1, 2} with bit 1 at 0 only | toll = e/2, score = −ht ≤ 0; toll = e/3, score = −ht + L·e/3 > 0 at ht = 0, e > 0 | fairness needed | none |
| 3.8(c) | Λ = ∅ | fee(0)/G = dust/G > 0 against the empty sum 0 | "nonempty" needed | none |
| 3.8(d) from (f) | F(S) = award(pi(q restricted to S)) | split: (b) plus fee(Σv)/G ≤ Σ fee(v)/G for S ≠ ∅; singleton: (c) | hypotheses of (f) | none |
| 3.8(e) (headline) | constants | J^5 + 1 ≤ 2J^5 ≤ G/2; (J^5 + 1)·fee/G + dust^5 ≤ dust/2 + v/(2G^64) + dust/2 ≤ fee(v) | holds; as `Series.tensor` | none |
| 3.8(f) (headline) | Λ = {1, 2}, a = 0, c = 1, F = (0, 1, 1, 4) | split at S = Λ: 4 ≤ 1 + 1 + 2, 4 ≤ 4 + 0 + 2, 4 ≤ 0 + 4 + 2; bound at d = 1 is 4, attained; depth factor 1 would give 2 | true and sharp; proved in a test file | none |
| 3.8(f) | S = {λ}, T = ∅ | F({λ}) ≤ F(∅) + F({λ}) + c_λ, so c_λ ≥ −F(∅) ≥ 0 | Check true | none |
| 3.8(f) | F(S) = f(Σ g), c = 0 | hypotheses reduce to f(0) ≤ 0 and subadditivity | Mathlib's lemma at the pin | none |
| 3.9(c) | starter | 1/(4N) + 1/(4N) + ε·N ≤ 3/(4N); + ε^16 ≤ 1/N | holds | none |
| 3.9(a) | room, trim | N^10/4 + 2N·N^8 + 1 ≤ N^10; s^5/4 + 2N·s^6 ≤ s^5 | within Fit(N^10, s^5) | none |
| 3.9(e) | e(x_q) > e(x_p) + ε^8 | loss(q) − loss(p) < ε^16 − ε^9 and ≥ −ε^16, so ε^9 < 2ε^16, against 2ε^7 ≤ 2·10^(−42) | holds; needs e(x_q) ≤ G³ ≤ N | none |
| 3.10(b) | sizes | #Λ·M_I ≤ H·H | scope H² | none |
| 3.10(d) (headline) | Λ a point | score ≤ award + dust^5 ≤ S(d) + fee(v) | agrees with 2.3(d); as `Supplier.ledger` | none |
| 3.10(e) | bounds | toll(nil) ≤ #I·M_I ≤ M_I²; award ≥ −(2L·M_I² + dust^5) ≥ −M_I³; ht ≤ L·M_I + M_I³ + dust^64 ≤ M_I⁴ | holds | none |
| 3.11(d) | J = ∅ | a play is a mask supply | holds with one(r) | none |
| 4.12(b) | one seat, D/Z = 1, rate log 3 | H₀ = ent(deck) ≈ 1.098612 | true | none |
| 4.13(a), (g) (headline) | rolling = traffic and cap; cap from tracks | `Pile.cap` and SimultaneousArithmeticRealizationPartII §6.18(a) carry no rolling hypothesis | rolling ⇔ traffic; no cycle | none |
| 4.13(b), (f) | twin; pages | e(twin) = vol S = vol Pair/2; 2·#(stock slots)·#D slots on both sides | true | none |

**Supplier citations.** Every Needs item that cites another roadmap, 101 in all. "Found": P = at the head of the open pull request that adds the roadmap; D1 = accepted design in this board checkout; D2 = design of the roadmap on a board branch (a design under review: its ids can still move); F = filed text only (no roadmap text could be opened).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProducts §1.1 | D2 | yes (heading) | "Environments, roots, declarations and the symbol space" |
| 1.1 | ActivationOfProjectedProducts §3.7 | D2 | yes (heading) | "Limits, test values, valid tests and feet" |
| 1.1 | ActivationOfProjectedProducts §3.8 | D2 | yes | (a) bids pass down, value ≤ bid; (d) known-from, live signals and their functions; (e) feet known from each other |
| 1.1 | ActivationOfProjectedProducts §4.9 | D2 | yes | (b) roots(s, d) a foot of value d·Σe(r); (c) supported ⇒ live; (d) feet add over disjoint roots |
| 1.1 | ActivationOfProjectedProducts §4.11 | D2 | yes | (a) H ≥ 0, bid of exact(1, f); (b) third clause, fee (d − a)·H; (c) pairs, functions, constants; (d) enlarging |
| 1.1 | SimultaneousArithmeticRealizationPartII §3.6 | D1 | yes | (a) pairs of reads; (c) H₀, Hw, equal entropies at feet known from each other; (e) roots ≤ vec |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | P | yes | "Reads, tests and recoverability": reads, tests, determination |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §4.13 | D1 | yes | (c) triangle with the term p_τ(A + z@(−1)), A@0 = A |
| 1.1 | SimultaneousFeasibilityOfPricesPartIV §2.4 | D1 | yes | (c) data processing along a homomorphism, G@0 ≤ A + x ≤ G@0 |
| 1.2 | SimultaneousArithmeticRealization §2.7 | D2 | yes | dial: G^10000 ≤ N, N^10000 ≤ n ≤ H, H^10000 ≤ 1/s, s^(−1000) ≤ zmin ≤ M, M^(100000d) ≤ 1/ε |
| 1.2 | SimultaneousArithmeticRealization §2.8 | D2 | yes | shards, rows Fin 2N, sites, g(r), S(r) with vol = ρ·width, Pair(r), ℤ/2^k |
| 1.2 | SimultaneousArithmeticRealization §2.9 | D2 | yes | theaters, K Galois over ℚ, E(r) = n·#(r × rows)·W, Z(r) = n·E(r), D/Z = 1/E(r) |
| 1.2 | SimultaneousArithmeticRealizationPartII §1.1 | D1 | yes | (b) preorder, monotone, 0 ≤ x; (c) packets, FullAt 0, ent = e |
| 1.2 | SimultaneousArithmeticRealizationPartII §1.2 | D1 | yes | (c) Π of decks, ranks and ent add; (d) blocks, #I times |
| 1.2 | SimultaneousArithmeticRealizationPartII §2.3 | D1 | yes | (a) lifts, common lift; (b) glue, E(s) = size·E(r); (c) copies, ent(copy) = size·ent |
| 1.2 | SimultaneousArithmeticRealizationPartII §2.5 | D1 | yes | (a) piles, e = ent/E(r); (b) null pile; (c) copies keep e, ht ≤; (d) rolls = traffic and cap |
| 1.2 | SimultaneousArithmeticRealizationPartII §3.9 | D1 | yes | (d) vol S(r) ≤ G² |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | P | yes | "Reads, tests and recoverability": reads, tests, determination |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.1 | P | yes | (c) map(x, 0) = 0, prod(x, y) = map(x, inl) + map(y, inr) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.2 | P | yes | (a) ent(mk) = ent_c; (b) StartsGE rank bound, push, prod, pairs; (c) last clause; (d) triangular law; (f) defect |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | D2 | yes | grids, shapes, Hom, volumes; (e) catalogs |
| 2.3 | SimultaneousArithmeticRealizationPartII §1.1 | D1 | yes | (b) preorder, monotone, 0 ≤ x; (c) packets, FullAt 0, ent = e |
| 2.3 | SimultaneousArithmeticRealizationPartII §2.3 | D1 | yes | (a) lifts, common lift; (b) glue, E(s) = size·E(r); (c) copies, ent(copy) = size·ent |
| 2.3 | SimultaneousArithmeticRealizationPartII §2.5 | D1 | yes | (a) piles, e = ent/E(r); (b) null pile; (c) copies keep e, ht ≤; (d) rolls = traffic and cap |
| 2.3 | SimultaneousFeasibilityOfPrices §1.5 | D2 | yes | scale: 10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M ≤ 2^J; H = M^(J^4), dust, fee |
| 2.3 | SimultaneousFeasibilityOfPrices §1.6 | D2 | yes | (a) fair bit; (b) coupons with S, products sum S, pad(α) |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | P | yes | kits, ready reels, residual, flight, credits, traffic, desk of a ready reel |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | P | yes | (a) flow laws for every kit; Grading for a kit with traffic |
| 2.4 | PressureLawsAndTaggedPacketsPartV §1.2 | P | yes | (a) ent(mk) = ent_c; (b) StartsGE rank bound, push, prod, pairs; (c) last clause; (d) triangular law; (f) defect |
| 2.4 | ActivationOfProjectedProductsPartII §1.1 | F | subject only | filed section 1 "Booths, solo prices and offers", first of its Layer 1 (sections 1–5) |
| 2.4 | SimultaneousArithmeticRealizationPartII §1.1 | D1 | yes | (b) preorder, monotone, 0 ≤ x; (c) packets, FullAt 0, ent = e |
| 2.4 | SimultaneousArithmeticRealizationPartII §1.2 | D1 | yes | (c) Π of decks, ranks and ent add; (d) blocks, #I times |
| 2.4 | SimultaneousArithmeticRealizationPartII §2.4 | D1 | yes | (a) family identity; (b) joint packets, carry under traffic; (c) cold prices of flights and factory outputs |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | P | yes | (c) map(x, 0) = 0, prod(x, y) = map(x, inl) + map(y, inr) |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.2 | P | yes | (a) ent(mk) = ent_c; (b) StartsGE rank bound, push, prod, pairs; (c) last clause; (d) triangular law; (f) defect |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.1 | D1 | yes | (b) preorder, monotone, 0 ≤ x; (c) packets, FullAt 0, ent = e |
| 2.6 | SimultaneousArithmeticRealization §3.13 | D2 | yes | (a) lines, lift; (b) tone, tuned with Fit(N^10, s^5); (c) casts, award(j) |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.1 | D1 | yes | (b) preorder, monotone, 0 ≤ x; (c) packets, FullAt 0, ent = e |
| 2.6 | SimultaneousArithmeticRealizationPartII §2.3 | D1 | yes | (a) lifts, common lift; (b) glue, E(s) = size·E(r); (c) copies, ent(copy) = size·ent |
| 2.6 | SimultaneousArithmeticRealizationPartII §2.4 | D1 | yes | (a) family identity; (b) joint packets, carry under traffic; (c) cold prices of flights and factory outputs |
| 2.6 | SimultaneousArithmeticRealizationPartII §2.5 | D1 | yes | (a) piles, e = ent/E(r); (b) null pile; (c) copies keep e, ht ≤; (d) rolls = traffic and cap |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | P | yes | (a) ent(mk) = ent_c; (b) StartsGE rank bound, push, prod, pairs; (c) last clause; (d) triangular law; (f) defect |
| 2.6 | ActivationOfProjectedProductsPartII §1.1 | F | subject only | filed section 1 "Booths, solo prices and offers", first of its Layer 1 (sections 1–5) |
| 2.7 | SimultaneousArithmeticRealizationPartII §1.2 | D1 | yes | (c) Π of decks, ranks and ent add; (d) blocks, #I times |
| 2.7 | SimultaneousArithmeticRealizationPartII §2.3 | D1 | yes | (a) lifts, common lift; (b) glue, E(s) = size·E(r); (c) copies, ent(copy) = size·ent |
| 2.7 | SimultaneousArithmeticRealizationPartII §2.4 | D1 | yes | (a) family identity; (b) joint packets, carry under traffic; (c) cold prices of flights and factory outputs |
| 2.7 | SimultaneousArithmeticRealizationPartII §2.5 | D1 | yes | (a) piles, e = ent/E(r); (b) null pile; (c) copies keep e, ht ≤; (d) rolls = traffic and cap |
| 2.7 | SimultaneousFeasibilityOfPrices §1.1 | D2 | yes | grids, shapes, Hom, volumes; (e) catalogs |
| 2.7 | SimultaneousFeasibilityOfPrices §1.4 | D2 | yes | (b) bundles with coords; vol(α) = Σ vol(shape) |
| 2.7 | SimultaneousFeasibilityOfPrices §1.6 | D2 | yes | (a) fair bit; (b) coupons with S, products sum S, pad(α) |
| 2.7 | PressureLawsAndTaggedPacketsPartV §1.2 | P | yes | (a) ent(mk) = ent_c; (b) StartsGE rank bound, push, prod, pairs; (c) last clause; (d) triangular law; (f) defect |
| 3.8 | SimultaneousFeasibilityOfPrices §1.5 | D2 | yes | scale: 10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M ≤ 2^J; H = M^(J^4), dust, fee |
| 3.9 | SimultaneousArithmeticRealization §2.7 | D2 | yes | dial: G^10000 ≤ N, N^10000 ≤ n ≤ H, H^10000 ≤ 1/s, s^(−1000) ≤ zmin ≤ M, M^(100000d) ≤ 1/ε |
| 3.9 | SimultaneousArithmeticRealization §2.8 | D2 | yes | shards, rows Fin 2N, sites, g(r), S(r) with vol = ρ·width, Pair(r), ℤ/2^k |
| 3.9 | SimultaneousArithmeticRealization §2.9 | D2 | yes | theaters, K Galois over ℚ, E(r) = n·#(r × rows)·W, Z(r) = n·E(r), D/Z = 1/E(r) |
| 3.9 | SimultaneousArithmeticRealization §3.12 | D2 | yes | (b) items, packets, rate and height; (c) demands with bounds M_I; (d) scripts |
| 3.9 | SimultaneousArithmeticRealization §3.13 | D2 | yes | (a) lines, lift; (b) tone, tuned with Fit(N^10, s^5); (c) casts, award(j) |
| 3.9 | SimultaneousArithmeticRealizationPartII §2.4 | D1 | yes | (a) family identity; (b) joint packets, carry under traffic; (c) cold prices of flights and factory outputs |
| 3.9 | SimultaneousArithmeticRealizationPartII §2.5 | D1 | yes | (a) piles, e = ent/E(r); (b) null pile; (c) copies keep e, ht ≤; (d) rolls = traffic and cap |
| 3.9 | SimultaneousArithmeticRealizationPartIII §2.7 | F | subject only | filed section 7 "Lit and washed letters; costumes", in its Layer 2 (sections 5–12) |
| 3.9 | SimultaneousArithmeticRealizationPartIII §3.13 | F | subject only | filed section 13 "Starters and slacks", first of its Layer 3 (sections 13–16) |
| 3.9 | PressureLawsAndTaggedPackets §2.1 | P | yes | "The world rules" |
| 3.10 | SimultaneousArithmeticRealizationPartII §2.5 | D1 | yes | (a) piles, e = ent/E(r); (b) null pile; (c) copies keep e, ht ≤; (d) rolls = traffic and cap |
| 3.10 | SimultaneousFeasibilityOfPrices §1.1 | D2 | yes | grids, shapes, Hom, volumes; (e) catalogs |
| 3.10 | SimultaneousFeasibilityOfPrices §1.5 | D2 | yes | scale: 10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M ≤ 2^J; H = M^(J^4), dust, fee |
| 3.10 | SimultaneousFeasibilityOfPrices §1.6 | D2 | yes | (a) fair bit; (b) coupons with S, products sum S, pad(α) |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | P | yes | "The world rules" |
| 3.11 | SimultaneousArithmeticRealization §3.12 | D2 | yes | (b) items, packets, rate and height; (c) demands with bounds M_I; (d) scripts |
| 3.11 | SimultaneousArithmeticRealizationPartII §2.3 | D1 | yes | (a) lifts, common lift; (b) glue, E(s) = size·E(r); (c) copies, ent(copy) = size·ent |
| 3.11 | SimultaneousArithmeticRealizationPartII §2.5 | D1 | yes | (a) piles, e = ent/E(r); (b) null pile; (c) copies keep e, ht ≤; (d) rolls = traffic and cap |
| 3.11 | PressureLawsAndTaggedPackets §2.1 | P | yes | "The world rules" |
| 4.12 | ActivationOfProjectedProducts §1.1 | D2 | yes (heading) | "Environments, roots, declarations and the symbol space" |
| 4.12 | ActivationOfProjectedProducts §3.6 | D2 | yes (heading) | "Clocks, traces and bills"; earnings of a trace |
| 4.12 | ActivationOfProjectedProducts §3.7 | D2 | yes (heading) | "Limits, test values, valid tests and feet" |
| 4.12 | ActivationOfProjectedProducts §3.8 | D2 | yes | (a) bids pass down, value ≤ bid; (d) known-from, live signals and their functions; (e) feet known from each other |
| 4.12 | ActivationOfProjectedProducts §4.9 | D2 | yes | (b) roots(s, d) a foot of value d·Σe(r); (c) supported ⇒ live; (d) feet add over disjoint roots |
| 4.12 | ActivationOfProjectedProducts §4.11 | D2 | yes | (a) H ≥ 0, bid of exact(1, f); (b) third clause, fee (d − a)·H; (c) pairs, functions, constants; (d) enlarging |
| 4.12 | ActivationOfProjectedProducts §5.12 | D2 | yes | (c) codes, seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches off a finite set |
| 4.12 | ActivationOfProjectedProducts §5.13 | D2 | yes | (b) exact(d, vec) a foot, H = ent_c(f)·D/Z; (c) one-desk rosters of seats |
| 4.12 | SimultaneousArithmeticRealizationPartII §1.1 | D1 | yes | (b) preorder, monotone, 0 ≤ x; (c) packets, FullAt 0, ent = e |
| 4.12 | SimultaneousArithmeticRealizationPartII §3.6 | D1 | yes | (a) pairs of reads; (c) H₀, Hw, equal entropies at feet known from each other; (e) roots ≤ vec |
| 4.12 | SimultaneousArithmeticRealizationPartIII §1.4 | F | subject only | filed section 4 "Realizations of a live signal", last of its Layer 1 (sections 1–4) |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | P | yes | "Reads, tests and recoverability": reads, tests, determination |
| 4.12 | PressureLawsAndTaggedPacketsPartV §1.1 | P | yes | (c) map(x, 0) = 0, prod(x, y) = map(x, inl) + map(y, inr) |
| 4.12 | PressureLawsAndTaggedPacketsPartV §1.2 | P | yes | (a) ent(mk) = ent_c; (b) StartsGE rank bound, push, prod, pairs; (c) last clause; (d) triangular law; (f) defect |
| 4.13 | SimultaneousArithmeticRealization §2.8 | D2 | yes | shards, rows Fin 2N, sites, g(r), S(r) with vol = ρ·width, Pair(r), ℤ/2^k |
| 4.13 | SimultaneousArithmeticRealization §2.9 | D2 | yes | theaters, K Galois over ℚ, E(r) = n·#(r × rows)·W, Z(r) = n·E(r), D/Z = 1/E(r) |
| 4.13 | SimultaneousArithmeticRealization §3.12 | D2 | yes | (b) items, packets, rate and height; (c) demands with bounds M_I; (d) scripts |
| 4.13 | SimultaneousArithmeticRealization §3.13 | D2 | yes | (a) lines, lift; (b) tone, tuned with Fit(N^10, s^5); (c) casts, award(j) |
| 4.13 | SimultaneousArithmeticRealizationPartII §2.5 | D1 | yes | (a) piles, e = ent/E(r); (b) null pile; (c) copies keep e, ht ≤; (d) rolls = traffic and cap |
| 4.13 | SimultaneousArithmeticRealizationPartII §3.6 | D1 | yes | (a) pairs of reads; (c) H₀, Hw, equal entropies at feet known from each other; (e) roots ≤ vec |
| 4.13 | SimultaneousArithmeticRealizationPartII §4.10 | D1 | yes | (b) ears and tuned signals |
| 4.13 | SimultaneousArithmeticRealizationPartII §4.12 | D1 | yes | (a) spring(a) open at vol a, seats tuned |
| 4.13 | SimultaneousArithmeticRealizationPartII §6.18 | D1 | yes | frames, tracks, (a) H(x) ≤ vol a, with no rolling hypothesis |
| 4.13 | SimultaneousArithmeticRealizationPartIII §1.4 | F | subject only | filed section 4 "Realizations of a live signal", last of its Layer 1 (sections 1–4) |
| 4.13 | SimultaneousArithmeticRealizationPartIII §2.12 | F | subject only | filed section 12 "Types along stations; minting; seats" |
| 4.13 | ActivationOfProjectedProducts §5.12 | D2 | yes | (c) codes, seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches off a finite set |
| 4.13 | ActivationOfProjectedProducts §5.13 | D2 | yes | (b) exact(d, vec) a foot, H = ent_c(f)·D/Z; (c) one-desk rosters of seats |
| 4.13 | ActivationOfProjectedProductsPartII §2.6 | F | subject only | filed section 6 "Studios and typed signals", first of its Layer 2 (sections 6–9) |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | P | yes | "Reads, tests and recoverability": reads, tests, determination |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | P | yes | kits, ready reels, residual, flight, credits, traffic, desk of a ready reel |

Prose citations resolved as well: PressureLawsAndTaggedPacketsPartIII §§3.7 ("Witt prisms") and 4.9(d) ("WAPI holds"); PressureLawsAndTaggedPackets §§2.3 and 2.12; PressureLawsAndTaggedPacketsPartXI §§2.6, 3.10 and Layer 2; SimultaneousFeasibilityOfPrices §§3.12(e) (wallet banks), 3.13 and 4.17(c) ("Baskets and plays"); SimultaneousFeasibilityOfPricesPartII §5.17; SimultaneousFeasibilityOfPricesPartIII §5.14; SimultaneousFeasibilityOfPricesPartIV §5.20; SimultaneousArithmeticRealization §§1.1(e), 3.13(c) (`award(j)` of a cast) and 3.15(d); ChannelCoding §1.4 on main ("Memoryless use and tensorization"); the section on entropy of products of independent labels in groups that PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding Layer 1 (cited by its subject, with no id). The Downstream-consumers lines hold: SimultaneousArithmeticRealizationPartII names §§3.8(e), 3.10(d) and 3.11 of this part; SimultaneousArithmeticRealization names the same sections in the family's numbering; SimultaneousFeasibilityOfPricesPartIII names the triangle of 1.1(e) as the instance of its §4.13(c).

**Dependency check** (output): `depcheck: 124 roadmaps, 568 edges, 0 problem(s)`. No UPWARD or CYCLE line. **Section check** (output): one line saying that the citations of PressureLawsAndTaggedPackets and its Parts IV and V are read at the heads of their open pull requests, then `sections: 0 finding(s) against 690fbdfc8e0d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Both results cover the three PressureLawsAndTaggedPackets suppliers only; C01 says what they leave out.

**Duplication audit.** No roadmap on main or in an open pull request has near-winners, a tensorization of optimal scores, social theaters or covering signals (searched by those words). The dyadic splitting of 3.8(f) is not in the pinned Mathlib: Loogle returns nothing for its conclusion, and `Finset.le_sum_of_subadditive` is the case c = 0, which the README cites and compares. The pinned Tau Ceti has no receipt, theater or kit. `additions.json` is empty and the README has no gap and no "must provide" line. No overlap fact is listed for this roadmap.

Overlap check: read ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartXII and FairDivision; nothing shared (the words receipt, play, ledger, stain and cut that the family reuses are separated in the README's "Words with other meanings", each at the section I checked above).

**Completeness.** 13 sections, each with a Needs line holding prerequisites only, a Locators line, a Status line and Checks (41 Checks: those with numerical or algebraic content were recomputed, in the rows above, and the others read against their statements; none is false); four layers, each with Examples and Dependencies. No machine path, pull-request number, date or LaTeX delimiter in the README, the Lean file or the manifest. `metadata.toml` has `topic = "math.NT"` and `core = true`. Both cited works are in `sources.toml`.

**Downstream use.**

- Downstream use: tensorization 3.8(e), 6 clauses: theater, shard, roll → SimultaneousArithmeticRealization §§2.8, 2.9 and SimultaneousFeasibilityOfPrices §1.6(a); Rolling(t) → SimultaneousArithmeticRealizationPartII §2.5(d), reduced to traffic by 4.13(g); series → 3.8; product receipt → 2.7(a); score, award → 2.3; H, fee → SimultaneousFeasibilityOfPrices §1.5.
- Downstream use: the ledger 3.10(d), 6 clauses: WAPI → PressureLawsAndTaggedPackets §2.1, holding by PressureLawsAndTaggedPacketsPartIII §4.9(d); Rolling(t) → as above; Social(t) → 3.10; supplier, honors → 2.7(c), 3.10; product coupon and its value → SimultaneousFeasibilityOfPrices §1.6(b); invoice, score → 2.7(c), 2.3.
- Downstream use: plays 3.11(d) with the cap 4.13(a), as the filed text of SimultaneousArithmeticRealizationPartV uses them (its sections 13–15 cite this part's sections 9–11 and 13), 5 clauses: script → SimultaneousArithmeticRealization §3.12(d); mask supply, play → 3.11; initial supply, top entry → SimultaneousArithmeticRealizationPartIII §3.13(a), 3.9; pile, vol → SimultaneousArithmeticRealizationPartII §2.5, SimultaneousFeasibilityOfPrices §1.1; clean frame, track → 4.13(a), SimultaneousArithmeticRealizationPartII §6.18.

In Lean: the statement behind 3.8(d) is in the file as 3.8(f); the three statements above have no carrier at the pins, as the docstring says, so no test statement can be written for them.

**Copyright and scope.**

Source independence: 19 passages compared with 2 sources (the statements and docstrings of the 13 sections against OAI26lib; Definitions 9.1–9.4, Example 9.5 and Theorem 9.6 against the six comparison lines and the Summary), none shared beyond titles quoted as titles and the score formula; largest share OAI26lib, 33 of 62 locators; contents compared with OAI26lib (folders Lesson, Ord, Cash, Tag, Bridge, each layer drawing on two or more) and with Section 9.1 of OAI26TSF (definitions, example, theorem, splitting, data processing, polarization, proof): independent. The order of the sections is forced by the needs 2.3 ← 1.2, 2.5 ← 2.4, 2.6 ← 2.3–2.5, 2.7 ← 2.3 and 2.6, 3.8 ← 2.3, 2.6 and 2.7, 3.10 ← 3.8 and 3.9, 3.11 ← 3.9 and 3.10, 4.13 ← 1.1, 1.2, 2.7 and 4.12.

Research link: the tensorization and the ledger are steps toward the realization theorem, Theorem 9.27 of OpenAI (2026), which the manuscript on Tate–Shafarevich groups uses; the README's Summary names the three end results (zeros and ranks of elliptic L-functions, finiteness of Ш). Rests on the README's Summary and on OAI26TSF Section 9.1 and Theorem 9.27, both unrefereed.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline targets 3.8(e), 3.10(d) and 4.13(a) are `Receipt.Series.tensor`, `Supplier.ledger` and `Pile.cap` of openai/math, read at commit 25d68c0; this meets published mathematics, personal mathematics and importance and fit. Field: mathematics. 3.8(f) is an elementary lemma written here, checked by a proof.

Filed text: 14 sections compared, with the opening paragraphs, the statement of importance and the sources; departures: none. Statements 1–13 are carried with every hypothesis and constant (the slack of a halving is written η); the status "proved in the collection's Lean development" and the two open hypotheses Rolling(t) and Social(t) are carried; the citations of PressureLawsAndTaggedPackets follow their texts to its §§1.6 and 2.1; the end goal of the filed text opens the Summary. Beyond the filed text, all true by the rows above: 3.8(f), 4.13(g), the routes of 1.1(d) and (e) through the trace-level clauses, the Checks, and the supplier subsection for PressureLawsAndTaggedPacketsPartIII.

## Not verifiable

- ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealizationPartIII as roadmap texts: neither is on main, in an open roadmap pull request or in a board branch I could read. Their six cited sections (eight rows of the table) were compared with their filed texts: the layer grouping gives each cited id and the filed sections have the subjects cited (rows marked F). The clauses used ((b) of §1.1 and §2.6; (a), (b), (d) of §1.4; (c) of §2.7; (a) of §2.12; (a), (b) of §3.13) were not read in a roadmap text.
- SimultaneousArithmeticRealizationPartV, cited in prose only: filed text only; its filed sections 1–24 have the subjects the README names, and I could not confirm the layer grouping 1–7, 8–12, 13–16, 17–20, 21–24 that the README's ids assume.
- ActivationOfProjectedProducts, SimultaneousArithmeticRealization and SimultaneousFeasibilityOfPrices were read as designs still under review (rows marked D2): their ids can move before they reach main.
- The routes marked T2 rest on the collection's Lean proofs, which I read as text and did not build.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Order: ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartIII are suppliers that are not on main, not open pull requests and absent from the merge order; this roadmap stands at line 602 of it.
- Order: the clean dependency and section checks do not read the citations of those five, nor of three suppliers that are accepted designs only (C01).
- Licence: both sources are in openai/math under Apache-2.0 (`sources.toml`); the filed text (section "Licence class of the sources", board issue 41550) notes an unfilled copyright placeholder and no copyright line in the Lean files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f42bae480d83b26b09fe74712da203b01bd49f12", "job": "REV-PKG-SimultaneousArithmeticRealizationPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
