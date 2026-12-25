<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45008#issuecomment-8057761570 -->
Red team round 2 pass a (claude) of 3780783

Verdict: accepted

**Source independence:** 15 manuscript locators and 8 further passages (Definitions 8.3, 9.20 and 9.24, four passages of pp. 251–255, the docstring of Bank.lean) compared with 2 sources, none shared beyond section titles used as locators; largest share OAI26lib, which carries all 20 Locators lines of the sections, the manuscript being cited in the Conventions, the introduction of Layer 1 and the comparison section; contents compared with OAI26lib (a flat folder of modules, no table of contents) and with Section 9.3 of OAI26TSF (organised by tiers and pools; Layers 2 and 5 have no counterpart, and Layer 1 comes first because 3.10, 3.11, 4.16 and 4.19 need 1.1): independent.

**Research link:** 5.20 builds the wallet bank to which the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e)) is applied in the formal proofs accompanying OpenAI's 2026 preprint on Tate–Shafarevich groups (OAI26TSF, Theorem 9.9), which also serve two results on elliptic L-functions; rests on the README Summary and OAI26TSF Section 9.3.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and fit: 5.20, 1.2(a), 3.12(f), 4.19(d) and 2.4(a) are declarations of openai/math (IPC/Bank, Peel, Produce, Execute, DPI at commit 25d68c0, read; unrefereed); 2.4(c) generalises DPI's statement. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and one format note, none blocking. Every remark of round 1 is repaired at this head, and no repair introduced an error. The full pass was run again: all 20 sections were recomputed, 28 files of the formal library were put beside the README clause by clause, and every cited supplier section was opened where it stands now. No stated result, route, Check or example is false.

## Round 1 remarks at this head

| round 1 remark | state | witness at this head |
| --- | --- | --- |
| pass a F01 (P2), pass b C01: the *Needs:* lines leave out the sections of SimultaneousFeasibilityOfPricesPartIII | repaired | Each of the 20 *Needs:* lines now names them in signed form, for example 1.1 "PressureLawsAndTaggedPackets §1.6; SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14" and 5.20 "§§1.2, 3.12 and 4.19; SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15". The Conventions bullet "Needs lines and Dependencies" now says the *Needs:* line names "the sections of this roadmap, of SimultaneousFeasibilityOfPricesPartIII, of PressureLawsAndTaggedPackets and of PressureLawsAndTaggedPacketsPartIV". I compared each line with the Part III citations in its section's statement, route and Checks (table below): none is missing. |
| pass a C01, pass b N01: "statement (ii)" of a section with unnumbered statements | repaired | Comparison of 2.4: "the second statement of the section *Entropy of products of independent labels in groups*, which PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1". Read at that head: the second "Prove" item is H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X); with B trivial and (Y, X) ↦ (X, −Y) it is H(φ(X − Y)) + H(X) ≤ H(φ(X)) + H(X − Y), as the README writes. |
| pass a C02: X̃ attributed to ActivationOfProjectedProducts §3.7 | repaired | "X̃ is X read as a test at the port of a mode v (SimultaneousFeasibilityOfPricesPartIII, Conventions), and q_τ^v(X̃) its price at v (ActivationOfProjectedProducts §3.7)". The bullet "Tests" of the Conventions of SimultaneousFeasibilityOfPricesPartIII defines X̃. |
| pass b C02: Dependencies of 2.4 and 4.14 incomplete | repaired | Layer 2: "2.4 uses … SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 (in its clause (b))". Layer 4: "4.14 uses … SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14". |
| pass b C03: the paragraph after 5.20 names only clause (3) of readiness | repaired | It now names three clauses: (2) with the machine clauses (4), (5), (7), (9), (10) "applied in 3.11, 4.13, 4.14, 4.15 and 4.18"; (3) "applied directly in 3.11, 4.15 and 4.16 and in the Check of 4.13"; (5) through SimultaneousFeasibilityOfPricesPartIII §5.15(b). Checked use by use: (10) in 3.11(b), 4.15 step 3 and 4.18(c); (4) in 4.14 and 4.15 step 2; (5), (7), (9) in 4.13(b); the forward rule at (1, 0) in 3.11(b), (−1, 0) in 4.15(b), (t, −r) in 4.16(a) and (1, −1) in the Check of 4.13. |
| pass b N02: bare signs in "Scope and ownership" | repaired | Every supplier section there now carries its roadmap's name, for example "(SimultaneousFeasibilityOfPrices §3.11)". The same form remains inside some routes: N01 below. |
| pass b N03: the locators of 3.10 lack the declaration of 3.10(b) | repaired | "IPC/Temper.lean (kernel_score, other_tile, moving, proj, image_score, pulse, linear)". In that file `moving` assumes base ≤ X, tile_i(d) ≤ X and tile_j ≤ X for j ≠ i and concludes freeze + slide_post(ticket_i, d) ≤ X. |

No repair changed a statement, a hypothesis or a status.

## C01 — The Check of 5.20 infers that the start clause fails from the failure of one witness

In the Check "The start wallet needs a shared root of height 0" of 5.20 (line 558), the last sentence says that for an expedition whose shared root has height 1 "the start clause fails for it". The start clause of a wallet bank is an existence statement: some good wallet has ink 0 and spent 0 (SimultaneousFeasibilityOfPrices §3.12(e)). The computation of the Check shows that the wallet of the empty state has spent ht(y) = 1, so this wallet is not such a witness. It does not show that no state has a wallet of ink 0 and spent 0: the spent of a stage is Σ ht(r) − Σ_v wt(v)·earned(place v) (SimultaneousFeasibilityOfPricesPartIII §2.5), and cuts lower it by their rebate (§5.14(a) there). A reader would take the sentence as a proved negative control, which it is not. I could not decide whether another witness exists, so this is a wording correction, not a false statement.

Smallest change: "…has an empty state of spent 1, so the route's witness of the start clause is lost." The theorem, its route and the first sentence of the Check stand.

## N01 — In several routes a supplier's second section follows a bare sign, and this roadmap has a section of that number

For example "(ActivationOfProjectedProducts §4.10(c)–(d), §3.7(b))" in the route of 1.1(b) (line 62), "(ActivationOfProjectedProducts §2.3(d), §3.8(a))" in 2.4 and 3.6 (lines 136, 213), "§2.3(d), §4.11(b)" in 4.18 (line 495). This roadmap has sections 2.3, 3.7, 3.8 and 4.11 of its own. The *Needs:* lines and the Dependencies paragraphs are not affected: there every sign has its roadmap's name. Writing "ActivationOfProjectedProducts §§4.10(c)–(d) and 3.7(b)" in the routes would match the rest of the README.

## Supplier citations of the *Needs:* lines

Read at the open heads: SimultaneousFeasibilityOfPricesPartIII (cd8f9a2), PressureLawsAndTaggedPackets (4300cfd), PressureLawsAndTaggedPacketsPartIV (9924448).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes | reads into any type, tests, ≤, S ≤ S + T |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14 | yes | yes | linear tickets (Check); 4.12(a), (e); cuts, post, 5.14(a), (e) |
| 1.2 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | states; 4.12(a), (b); drafts 5.14(d); deals, sides, receipts 5.14(e) |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o): a test pulled back along a constant map is ≤ every test (Check only) |
| 2.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.3 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | linearity for abs(t) ≤ 1; 4.12(e): tray and beam each ≤ the other |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o): exact(d, f) ≤ exact(e, f) for d ≤ e |
| 2.4 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | for clause (b) |
| 2.5 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 3.9, 4.12 and 4.13 | yes | yes | 3.9(e); absorption; 4.13(a), (d) with 7·fee(vol α) for vol α ≤ H, (e) |
| 2.5 | SimultaneousFeasibilityOfPricesPartIII §5.15 | yes | yes | Check only: the diag route gives rate + 3·err + 7·fee |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | components of a draw of a product; 4.12(a) |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 3.10, 4.12 and 5.14 | yes | yes | 3.10: a stage opened from a state of a ready D is sound |
| 3.8 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14 | yes | yes | feasibility: no give ticket shares a slot with a ticket of the box |
| 3.9 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.11 and 5.14 | yes | yes | 4.11(a); 5.14(b) |
| 3.10 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14 | yes | yes | 4.12(b): proj = H of the I-part of a beam |
| 3.11 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12, 4.13 and 5.14 | yes | yes | 2.4(10); 2.6(3); 4.13(a); 5.14(a) on the fuelled trace |
| 3.12 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | 5.14(a): p_post(Y) ≤ p_τ(X) for tray(take) ≤ X, Y ≤ X + tray(give) |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12 and 5.14 | yes | yes | 2.4(5), (7), (9), (10) |
| 4.14 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14 | yes | yes | 2.4(4): rate(dummy α) = vol α |
| 4.15 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 2.6, 3.8, 4.13 and 5.14 | yes | yes | 1.3(b): error ℓ + 3ε; 4.13(b): abs(b) ≤ 1, c = vol α, ℓ = fee(vol α), ε = 2·dust |
| 4.16 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8 and 5.14 | yes | yes | Forward(α, dust) is stated for all real t, b, which 4.16(a) and 4.17(b) need at r = B ≥ 1 |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 4.12 and 5.14 | yes | yes | the mode of a clock mode; 4.12(a) at every mode |
| 4.18 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 3.8, 4.12, 4.13 and 5.14 | yes | yes | 1.3(a): u + c + ε + v + ε, reaching y_z at depth 2 + b |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | 4.12(b), (c); 5.14(e) spent bound; 5.14(f) |
| 5.20 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15 | yes | yes | sixteen clauses; 2.6(1) is wt(v) = 1/[K : ℚ]; 5.15(a), (b) |

The Dependencies paragraphs also cite SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6, 3.11, 3.12, 5.18 and ActivationOfProjectedProducts §§1.1, 2.3, 3.6–3.8, 4.9–4.11, 5.12, 5.13. Both are designs on the board. I read both designs: each id exists with the subject named, and the clauses used state what is used. Witnesses: SimultaneousFeasibilityOfPrices §3.12(b), (c), (e) have the bounds and hypotheses that 3.12(d)–(f), 4.19(c)–(d) and 5.20 meet (kernel wr + fines + G·fee; image and wire s.rate + fines + G·fee; n ≥ 2, vol ≤ M, no hero port, n + 2 copies; vol ≤ H/4, (a ⊔ (k ⊔ i)) ⊔ b); §1.5(a) has G^64 ≤ M ≤ 2^J; §5.18(a), (b), (f) as cited. ActivationOfProjectedProducts §4.10(d) states the secant bound for a bid of s∗A + T with no readiness hypothesis; §3.7(d) and §4.11(a) are stated for r ≥ 0 and d ≥ 0, the ranges 4.17 uses; §4.10(b) has gap(r∗A, v) ≤ gain(A, v) for r ≥ 0.

## The adversarial pass

`Suggested.lean` declares nothing, so the table of Lean declarations has no row. The file was read whole: a module docstring, one import that exists at the pin, an empty namespace.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, scale | l = B = 10⁶ | G ≥ l¹⁰²⁴; 21·l·B = 2.1·10¹³ ≤ G; H = M^(J⁴) ≥ M ≥ 1; M ≤ 2^J is in the supplier's scale | holds | none |
| 1.1(b) | t = 1, Y = hold; sign reversed | k = charge gives p ≤ 0 = p_post(hold); with "+" it gives 0 ≤ 2·charge, false at charge ≤ −wrate + werr < 0 | holds | none |
| 1.1(d), 1.2(a) | A = nil; V = S | charge 0; cold_S(nil) + cold_S(B) = cold_S(nil ⊔ B); the identity move is a receipt by the empty lot | holds; the example "Peeling nothing" is true | none |
| 2.3(b), (c) | a = ∅; d = 0; d = ±1 | bid 0; price 0 ≤ we; (wr + we) + (−wr + we) = 2we ≥ 0 | consistent | none |
| 2.4(c) | route by the stitch rule s ≤ d + d′; φ injective; φ = 0 | A from 0 + 0; (x − y)@0 from 1 + (−1); φ(x − y)@1 from 1 + 0; injective: p = 0 is a bid and both sides are equal; φ = 0: p ≥ −H(G; x) | holds | none |
| 2.4 Check, start trace | s = {r}, e(r) = log 2 | value of reads at depths t(r) is Σ t(r)·e(r): H(G; x) = 0.693147, bid −0.693147, conclusion log 2 ≤ H(G; x − y) | consistent | none |
| 2.4(b) | (s, d) = (−1, 0); d < s | upper −wr + we + h, lower h − wr − we, window 2we; the extension rule asks a ≤ d, so s ≤ d is needed | holds | none |
| 2.5(c)–(e) | x = y; constants | left side 0, right side ≥ 0; 2(wr + we) + (−wr + we) + 7fee = wr + 3we + 7fee; + (−wr + we + h) gives h + 4we + 7fee; (wr + we) + (−wr + we + h) = h + 2we | holds | none |
| 3.6(d) | n = 2, cold A = 1, cold A² = 1.5 and 2.5 | loss 0.5, bound 1; loss 0, bound 1.5 | holds | none |
| 3.7(b), 3.7 Check | G = 26; kernel freezing src@(−1) with K empty | fines − (loss + 5we + dust) = 25·loss + 21·we + 25·dust ≥ 0; the wrong tile has no read at depth 1 | holds; wrong model excluded | none |
| 3.8(a) | kernel and image | tile(0) and the film each ≤ the other in both cases; tile(d)@0 ≤ tray ≤ tile(0)@0 | holds | none |
| 3.10(c), (d) | kernel (s, d) = (d, 1); image (−1, d); d = ±1 | d·wr + we + (1 − d)b = b + d(wr − b) + we; image needs b ≤ score + wr + we, which is (a); (full − score + loss) + (score + d·rate + 2we) − full = loss + d·rate + 2we ≤ d·rate + fines | holds | none |
| 3.11(c), (d) | i ≠ j | (full − b + loss) + wr + we + dust − full = (wr − b) + loss + we + dust ≤ rate + fines; b + 2we ≤ b + fines | holds | none |
| 3.12(c), (d) | y constant; y only live with x = 0; which draws play x, y, z | equality; H(G; y) ≤ 0 would follow, false; kernel uses 2.5(c) at (y, x_i, x_j), image 2.5(d) at (x_i, y, x_j), both need n ≥ 2; src_i is live at the post foot through out_i and the public right src_i | holds | none |
| 4.13 Check | forward rule at (1, −1) and (1, 1) | translate at depth 0 from f@(−δ), fee 2dust; with +δ it lands at depth 2 | holds | none |
| 4.15(b) | arithmetic; vol I = 0 | spark + vol I + m·rate ≤ charge − vol I + dust + (dust + 2vol I/G⁶⁴) + 6dust; 2vol I ≤ H/2 | holds | none |
| 4.16(a)–(d) | r = 0; d = ±1 | fees (d + 2r) + 3r = d + 5r ≥ 0; 16fee + 6dust ≤ 22fee(vol I) ≤ purse | holds | none |
| 4.17(b)–(d) | r = 0; r = B = 10⁶ | r·dues = r·m·rate + 2r·vol I; 16r·fee + 5r·dust ≤ 21r·fee; 21·B·Σwt ≤ 21l² ≤ G | holds | none |
| 4.18(c) | bookkeeping; χ | 2 + 2 + 1 = 5 dust; left χ = left d₃ + left d₁; right χ = d₄ − d₂ = ŷ − β_i; third bid ω + 2vol I − wr + we + 5dust | holds | none |
| 4.19(a), (c) | constants | 10dust + 16fee ≤ 26fee; we(b) + 26fee(vol I) ≤ G·(Σ we + fee(vol(K × I))); cold_V(Γ) ≤ cold_V(Γ ⊔ proj) − proj_W(b) by 1.2(a) | holds | none |
| 5.20 | ht(y) = 0, 1 | spent of the empty state = ht(y); the five fields of the bank are met by 5.15(b), 5.15(a), 1.2(a), 3.12(f), 4.19(d) | holds | C01 (wording of the Check) |
| 5.20, last paragraph | each readiness clause | uses as listed in the table of round 1 remarks; no route uses wt = 1/[K : ℚ] | holds | none |

Headline theorems: the bank (5.20), peeling (1.2(a)), production (3.12(f)), execution (4.19(d)), data processing (2.4(c)). None is statable at the pins: the pinned Tau Ceti has no file with a wallet, an expedition or a limiting price of a test on a trace, and Mathlib has none. The module docstring names all five with what each lacks. No padding, no `set_option`, no `lemma`, no sorry'd data.

Dependency check: `depcheck: 127 roadmaps, 591 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).

Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)`; `sections: 0 finding(s) against c4ffe106fb14 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Source independence: 15 manuscript locators and 8 further passages (Definitions 8.3, 9.20 and 9.24, four passages of pp. 251–255, the docstring of Bank.lean) compared with 2 sources, none shared beyond section titles used as locators; largest share OAI26lib, which carries all 20 Locators lines of the sections, the manuscript being cited in the Conventions, the introduction of Layer 1 and the comparison section; contents compared with OAI26lib (a flat folder of modules, no table of contents) and with Section 9.3 of OAI26TSF (organised by tiers and pools; Layers 2 and 5 have no counterpart, and Layer 1 comes first because 3.10, 3.11, 4.16 and 4.19 need 1.1): independent.

Research link: 5.20 builds the wallet bank to which the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e)) is applied in the formal proofs accompanying OpenAI's 2026 preprint on Tate–Shafarevich groups (OAI26TSF, Theorem 9.9), which also serve two results on elliptic L-functions; rests on the README Summary and OAI26TSF Section 9.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and fit: 5.20, 1.2(a), 3.12(f), 4.19(d) and 2.4(a) are declarations of openai/math (IPC/Bank, Peel, Produce, Execute, DPI at commit 25d68c0, read; unrefereed); 2.4(c) generalises DPI's statement. Field: mathematics. No cited author matches the pull request's author.

## Verified sound

- Declarations read: 0 (the Lean file has none). Targets read: 20 sections with 66 lettered clauses and the API bullets of 3.6 and 4.18; 26 Checks and 9 examples recomputed. None false; one Check overstates its conclusion (C01).
- OAI26lib: 28 files of the IPC folder read at commit 25d68c0. The statements of `secant`, `Pair.secant`, `Pair.peel`, `Stage.State.peel`, `dpi`, `light`, `light_lower`, `light_price`, `Sound.slide_many`, `slide`, `Safe.wire_equiv`, `Sound.bundle`, `Sound.bundle_diag`, `Sound.shadow`, `Sound.image`, the fields of `Press` and of `Fit`, `fines`, `film_eq`, `tile_le`, `charge`, `rest_price`, `refit`, `moving`, `proj`, `image_score`, `pulse`, `burn_peel`, `read_gap`, `recover`, `cable`, `Cut.Feasible.pass`, `Fit.pub`, `public_add`, `Together.kernel`, `image`, `wire`, `Press.Fit.produce`, `Stage.State.produce`, the fields of `Arm` and of `Loaded`, `load`, `reload`, `boot`, `bootW`, `floor`, `send`, `launch`, `lift`, `Model.project`, `hot`, `gain`, `rebate`, `Tab` with its five rules, `hybrid`, `compare`, `quote`, `estimate`, `spent`, `execution`, `Stage.State.execute` and `Ready.bank` agree with the README, hypotheses and constants included. The no-hero hypothesis of 2.5 is a section variable of Plank.lean and Shadow.lean. `Sound.bundle_diag` asks z disjoint from x and from y only, as the Check "A draw against itself" uses.
- OAI26TSF: 15 of 15 locators verified (printed pages equal the positions): Definition 8.3 p. 168; Theorem 9.9 p. 238; the two passages and Definition 9.16 p. 240; the score bound p. 241; Section 9.3 from p. 242; Definition 9.20 with (9.1) p. 246; Definition 9.24 p. 249 with the depths kernel 0, 1 and image −1, 0; (9.3) and two passages p. 251; p. 252; two passages p. 254 (fuel at offset −1, a full dummy); p. 255, with step 4 by the lower bound of (9.1).
- Sibling citations checked: 27 rows on *Needs:* lines (table above); SimultaneousFeasibilityOfPricesPartII §5.17(e) is the inventory theorem at its open head; the second statement of EntropyAndSourceCoding's section on products of independent labels, at the head of PressureLawsAndTaggedPacketsPartV; the design of SimultaneousArithmeticRealizationPartIV states its data-processing bound at a clean start, the instance the README names. Mathlib `AddMonoidHom`, `map_div` (Mathlib/Algebra/Group/Hom/Defs.lean) and `Finset.prod_le_prod` with its additive form `Finset.sum_le_sum` (Mathlib/Algebra/Order/BigOperators/Group/Finset.lean) exist at the pin.
- Ownership: "armed split", "peel cut", "anchored bid", "production press", "comparison triple" and "secant estimate" occur in no roadmap on main and no open roadmap pull request. SimultaneousFeasibilityOfPricesPartIII names this roadmap as the builder of the bank and says it takes nothing from it, so the new *Needs:* edges make no cycle.
- Policy: the pull request changes only the package's folder; `additions.json` is empty; the README has no gap, no pull-request number, no process narrative and no machine path; its only backticked names are Mathlib's.
- Filed text: 21 sections compared (board issue 41543, §§1–21, with its Scope, statuses, "Owned elsewhere", Notation and "Why it matters" paragraphs); departures: none. §3(a) is carried as the citation of SimultaneousFeasibilityOfPrices §5.18(f). Citations follow the texts to their present ids. Statuses are as filed: 3.7 and 4.13–4.18 carry no "proved in the collection's Lean development", as filed. 2.4(c), the API bullets, the Checks, the examples and the paragraph on readiness after 5.20 are additions.

## Not verifiable

- SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts were read as designs on the board, the first at the head round 1 named (ccc271d), the second at 103f10e. I could not confirm that these are still their heads; a design can change before it is packaged.
- 2.4(c) has no declaration in the formal library (`dpi` is stated for the projection of K × I). I checked its route by hand against the stitch, bid and append rules of ActivationOfProjectedProducts §§2.3(d), 3.8 and 4.11 (design); it uses nothing of the projection beyond additivity.
- "Proved in the collection's Lean development" rests on the declarations having closed terms in the files read; nothing was built, and no Lean was elaborated in this pass.
- SimultaneousArithmeticRealizationPartV has only a filed target on the board; that it applies 5.20 to the trip of a play was checked only against the consumer lists of SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIII.

## Source issues

- none

## For the human reviewers

- Merge order: SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts, which define this roadmap's basic objects, are designs on the board, absent from the merge order and from the roadmap repository; this roadmap cites 17 of their sections and cannot be read against main before both.
- Licence: both sources are in the repository openai/math under Apache-2.0 with an unfilled copyright line, machine-written and unrefereed (`packages/SimultaneousFeasibilityOfPricesPartIV/sources.toml`); the README restates the library's statements in its own words and the Lean file declares nothing.
- Wallets and wallet banks are also stated in Layer 0 of SimultaneousFeasibilityOfPricesPartII at its open head (its clause 0.12(e) is the wallet bank), which attributes them to SimultaneousFeasibilityOfPrices; two texts state them until one cites the other.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "37807832eb2f2c5de6c4e118e80bf0d9871e2077", "job": "RT-SimultaneousFeasibilityOfPricesPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
