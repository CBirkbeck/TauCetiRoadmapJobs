<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45024#issuecomment-8076551911 -->
Review (claude) of 8515ebb

Verdict: accepted

**Source independence:** 24 passages compared with 3 sources (twenty docstrings of OAI26lib beside 1.2, 1.5, 1.6, 2.9, 2.10, 2.12, 3.14, 3.15, 3.16, 4.17, 4.18, 4.20, 5.21, 5.22, 5.23 and 5.24; the statement and the data paragraph of Theorem 9.27 and the passage on a linear image of OAI26TSF; Proposition 3.43 of OAI26BSD), none shared beyond six consecutive words that name a theorem or list its parameters; largest share OAI26lib, 27 of 39 source mentions (OAI26TSF 8, OAI26BSD 4); contents compared with the folders of OAI26lib under EllipticRank/Gate: independent, the order of the layers being forced by the needs named above.

**Research link:** 5.24 is the formal library's form of Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint), used in Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (2026 preprint); it rests on the README's Summary and on both texts, read at pp. 260 and 63.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the headline is `fullAudience` of the OpenAI collection (Gate/Audience.lean, Gate/Curtain.lean, opened at commit 25d68c0); both manuscripts are unrefereed preprints. Field: mathematics. No cited author matches the roadmap's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the finding of the second round is repaired as asked, the repaired passages say what the supplier sections state, and I found no new finding in the fifteen sampled sections, the headlines, the three sections the second round left without computed rows, or the filed text. There are one small correction (the parent's citations still carry no section sign, for the package stage) and one format note; neither blocks.

## The earlier findings

- **F01 of the second round (the Check "Consistency of (g) and (i)" of 1.3, which argued with values of the translate at single symbol points): repaired.** The Check now reads "The bound is not read off the pair alone: route (c) recovers the seats from the pair together with the gas, T x_h being live where x_h and the motor are (SimultaneousArithmeticRealizationPartII §4.11(b)), so that y_h = z_h − σ·T x_h is live at the pair and the gas. No pointwise reading is meant: where the angular projection of a beam takes a split, it passes to the first coordinate of the split pad of its signal, read from the symbol at a declaration when that signal has a first name (ActivationOfProjectedProductsPartII §3.12(c); ActivationOfProjectedProducts §1.1(d)), so the cited sections give no value of T x_h at a single symbol point." I opened the three sections at their heads. SimultaneousArithmeticRealizationPartII §4.11(b) states "T_w f is tuned, and live at U when f and w are", and no value at a point. ActivationOfProjectedProductsPartII §3.12(c) defines the trim at a split as trim(t′, L, L(x)), "L(x) being the first coordinate of the split pad of the kind (m, L, R) at x". ActivationOfProjectedProducts §1.1(d) defines the split pad as the pad of a first name's declaration when one exists and a constant map otherwise. The new sentences say exactly this, and the library's `recover` (OAI26lib Gate/Hinge/Poster.lean) argues the first one: x and z live from the pair, the push live by `pass_live`, y = z − push.
- **The same looseness in the third Check of 1.1: repaired.** It now reads "z_h = x_h + σ·T x_h would be supported on the roots of x_h and of the motor". "Supported" is the supplier's word (ActivationOfProjectedProducts §1.2: a function is supported on a set of roots if it uses a sound chart whose roots lie in it), and the translate is live at the clean start of those roots by SimultaneousArithmeticRealizationPartII §4.11(b).
- **N01 of the second round (the letter of the hinge of 4.18): repaired.** Conventions: "the hinge (left z, right w, motor f, sign −1) has z_h = note_w − T_f note_z"; 4.18, route: "whose z_h is note_w − T_f note_z". The library's hinge in Gate/Trip/Steady.lean is ⟨z, x, f, …, false⟩ with its `x` the README's w: left z, right w, sign −1.
- **C01 of the second round (the parent's citations carry no sign): answered "not actionable in this package", and the reason stands.** No roadmap named SimultaneousArithmeticRealization is on main or in an open roadmap pull request today, so a signed citation of it cannot be resolved. It stays a small correction for the package stage: C01 below.
- **The repaired pattern elsewhere.** I looked for a value of the translate, of a beam or of the table operator at a single symbol point in the rest of the README. The remaining statements about values are identities of signals that the definitions give: "at row 0 the translate is 0" (1.3(h), 2.12(a); SimultaneousArithmeticRealizationPartII §4.11(b) defines the ears of row 0 as 0), "T x ≡ 0 at x = 0" (1.2, an agreement), "playPair(o, 0, x) = 0" (2.11, from the formula of 2.11(a) with every coefficient 0), and "the issue at its mark is (note_w, 0)" (4.17, the zero table). None is pointwise in the sense of the finding.

## C01 — The citations of the parent roadmap on the Needs lines and in the Dependencies paragraphs still carry no section sign

On those lines the parent is written "SimultaneousArithmeticRealization 3.13", "SimultaneousArithmeticRealization 2.10" and so on (46 occurrences, of the sections 1.2, 1.6, 2.9, 2.10, 2.11, 3.12, 3.13, 3.14 and 3.15), in a roadmap that has sections 2.9–2.11 and 3.12–3.15 of its own; the dependency check therefore reads no edge to the parent, and the edge that orders this part after it is missing from what the tools see. The repair's reason for leaving them holds today: the parent is neither on main nor an open roadmap pull request, and a signed citation of it does not resolve. The package stage should write them "SimultaneousArithmeticRealization §3.13" and resolve them again in the round in which the parent has a roadmap pull request. The plan already writes them with the sign.

## N01 — In "Comparison with the manuscripts", Theorem 9.27 is described "for every sufficiently large d"; the theorem says "for sufficiently large ordinary d" (OAI26TSF p. 260). Add the word, or say in a clause what the manuscript means by it.

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no copied passage, no algorithm, no `set_option`, no Lean file at this stage. The plan has 5 layers, 24 targets whose ids are the README's section ids, an empty `gaps` list and no `gap:` prerequisite; the README has no "must provide" line. No LaTeX delimiter, process word, pull-request number or machine path in the README or the manifest.

**Sources: the seeded sample, read in the formal library at commit 25d68c0** (the cached extractions, which carry the commit in their headers). No locator is flagged by the author as unverified.

- 1.2: Gate/Hinge/Turn.lean: `bend` (x, z on a, e : a → c; fee s^8·c.vol), `bend_pair` (second term `z.pair (v + turn (!j) u)`), `turn_listen`, `turn_map`, `turn_pair`.
- 1.3: Gate/Hinge/Poster.lean: `sum_ht` (= p.ht + p.ht), `triple`, `rolls`, `recover`, `center`, `center_good`, `center_H`; Gate/Hinge/Wind.lean: `arm := 2/v`, `previous`, `moved (l d c)` under c ≤ l(1 − q) + d·q, `tail` (−2e − fuel), `head` (moved 0 arm 1), `incline`, `spin`; Gate/Hinge/Open.lean: `credit`, `credit_large`, `credit_nn`, `cut` (k unrestricted), `value`, `drop`. Clauses (a)–(i) are these, in this order.
- 1.5: Gate/Bridge/Timer.lean: `time` (root of the seat off the screen; u ⊆ s disjoint from {root} ∪ roots; conclusion ask + H(fog + n) − Σ e); Gate/Hinge/Stable.lean: `fog_price`, `fog_steady` (disjoint screens, motor off both; Σ e + card·δ), `turn_live`, `screened` (seat off both screens and distinct from the motor); Gate/Hinge/Winner.lean: `test_low` (2·ask + card·δ + s^8·vol dst, two fresh screens, `bend_pair`, `screened` with the opposite sign).
- 1.6: Gate/Hinge/Toll.lean: `duoDeck := (x.pile.prod (q.haze.prod q.haze)).map (q.duo i)`, `ask_duo` (ent/E/2), `squeeze` (the four hypotheses, dust^48, g ≤ dust^8; the linear combination 2·dust^64 + 4L·dust^48 ≤ dust^8·dust^8); Gate/Hinge/Winner.lean: `winner_steady` (rolling, dust^64, card ≤ H², vol dst ≤ H², dust^8).
- 2.9: Gate/Tag/Ink.lean: `Ink` (w ≤ N^10; `Clear` of the `valMinAbs` letters at side exp w; live), `Marked.ink` (WAPI, an estate), `Ink.draft` (PrismAPI, WAPI omitted, fee 0), `Ink.dye` (estate; a flake; grazing at eps; m + 2·eps, exp(w + N/2), mist; lanes ≤ 1/eps).
- 2.10: Gate/Tag/Seal.lean: `face := N^10·(3/4)`, `edge := s^5·(3/4)`, `bulk := exp(face + N/2)`, `face_lo` (b ≤ 1), `edge_lo`, `edge_hi`, `bulk_hi`, `Seal`, `Item.Entry.seal` (WAPI, estate), `Poster` (edge + 2eps, eps⁻¹·bulk, eps⁻¹·mist), `Poster.fee` (WAPI, PrismAPI, estate; Limit b; b + eps^16), `Glyph`, `glyph_trit` (|n| ≤ 1, glyph only when n ≠ 0), `glyph_sum` (card ≤ eps⁻¹). Gate/Tag/Room.lean: `room b i = N^10/4 + i·N^8 + b`, `tagTrim i = s^5/4 + i·s^6`.
- 2.11: Gate/Tag/Poster.lean: `slotPlay`, `playPair`, `slotBlock` (for a scalar), `playBlock` (coefficients a z v.2 v.1, any table), `poster_slot` (PrismAPI), `poster_play` (WAPI, estate, a signed cell table).
- 3.14: Gate/Run.lean: `nil_steady` (vol ≤ M_I; no instance), `Theater.House.rolling := ⟨h.estate.traffic, Pile.cap⟩` (WAPI), `origin` (dust^64), `winner` (scope H², dust^8), `social`, `Script.Play.steady` (plain keys, dust).
- 3.15: Gate/RunInitial.lean: `Script.play` (WAPI, PrismAPI; `Mist.fill` from rolling, the initial supplies and the fountain; then `play`).
- 3.16: Gate/Cash/Direct.lean: `physical_ent`, `ray_price`, `role_small`, `fog_small` (1 + noise size ≤ M^5), the hypothesis h (queries of size ≤ M^5 with every slot plain), `role_rate`, `ask`, `direct` (near, `merit_le_score`).
- 4.17: Gate/Trip/Lineup.lean: `horn := ⟨0⟩`, `y`, `fix`, `fixed`, `duplex`, `issue`, `plain`, `trip`, `issue_typed` (keys), `issue_perm` (π fixes y), `issue_raw`, `issue_fee` (|d − e|·leak, every trace), `issue_live`.
- 4.18: Gate/Trip/Steady.lean: `clean4`, `absorb` (Nodup of the four roots; hinge ⟨z, x, f, …, false⟩ at plain keys; `gate_rate` and the band's `absorb` at table marks).
- 4.20: Gate/Trip/Ready.lean: `ready`, sixteen fields in the order of the README's clauses; `issue_price` from `issue_fee … d 0` with leak ≤ s^5 ≤ dust, `issue_leak` from `issue_fee … 0 (−1)`, `active` from `h.atSpace r`.
- 5.21: Gate/Trip/Direct.lean: `allowed`, `label_msg`, `rv_match`, `start_price` (valid, and equal to `physical ⟨c, v, s, T⟩`, for every roster on a plain context), `price_readout` (a quote gives Direct).
- 5.23: Gate/Encore/Stage.lean: `solo`, `rate`, `sealed`, `sing_graph`, `graph` (IsGraph at s, for a signed cell table), `active` (tol ≥ 0, Ready, tol·vol S + s); Gate/Encore/End.lean: `echo` (the bound with 6·s^5), `quiet` (err = s), `voice` (WAPI, PrismAPI, a house; keeps by `Poster.fee` of `poster_play`, keepsSlot by `Poster.fee` of `poster_slot`).
- Also read in full, because the second round carried no computed row for them: 2.12 (Gate/Tag/Pass.lean: `ceiling := room (b + eps^16)`, `print`, `steady`), 3.13 (Gate/Cash/Company.lean: supplier, `cast`, `honors`, `quality`, `supply_rate`, `supply_cost`, `meets`), 5.22 (Gate/Encore/Soloist.lean: `Chorus` with its three clauses, `chorus`). And the headline 5.24: Gate/Curtain.lean (`relax` by `convexHull_mono`, `audience` with the inventory as a hypothesis), Gate/Audience.lean (`fullAudience [WAPI] [PrismAPI] : Audience := audience Inv.Palette.inventory`), Gate/House.lean (`Theater.House`, `Audience`), Production.lean (`prismAPI`, `Spectrum.wapi_of_prism`, `Gate.fullAudience`), Ambient/Perform.lean (`perform`, with `gate : Gate.Audience` among its arguments).

**Manuscript locators of the sample.** OAI26TSF: Lemma 9.7 "Polarization" (OAI26TSF line 11498, printed p. 231, loss 2LC + δ_9 at line 11508); Theorem 9.6 (11361, p. 228); Theorem 9.9 (11824, p. 238); Theorem 9.27 (12961, p. 260) with n between e_99 and e_101, M = exp(d^.001), p = d + g, 1 ≤ g ≤ 10·log d and at most M places of total weight at most e_14 (12968–12977); Definitions 9.29 and 9.30 (13043, 13046, p. 262, at most e_22 bits at 13044); "Bounding the cost of adding a linear image" (13066, p. 262, the bound e(z) + v·n^(−.8) at 13071); Section 9.5 (13072, p. 262); "One repetition count for all optimizers" (13491, p. 270), with |S| ≤ M^5 at 13513. OAI26BSD Proposition 3.43 "Uniformity in the coefficient field" (line 3077, p. 63). The printed page numbers were read from the running heads of pp. 231, 238, 262 and 270. All as the README states them, except the word of N01.

**Adversarial table** (the sampled sections, the headlines, the passages the repair changed, and the three sections reviewed in full).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Check, repaired | left = right, roots ρ of the seat and μ of the motor | x_h supported on {ρ}; T x_h live at the clean start of {ρ, μ} (PartII §4.11(b)); the sum supported on {ρ, μ} | holds | none |
| 1.2(a), (b) | x = 0; ψ = 0; (b) from (a) | H((0, zψ)) = H(zψ) ≤ 0 + H(zψ) + s^8·vol c; 0 ≤ s^8·vol c; (z, w − Tu) + (Tx, Tu) = (z + Tx, w) | holds | none |
| 1.3(d), (e) | (0, 1, arm) at q = (1 − s^10)v; (−1, −1, −1) | arm·q = 2 − 2s^10 ≥ 1; −1 ≤ −(1 − q) − q = −1 | holds | none |
| 1.3(h) | N = 10^6, row 1; rise(i) = 5i instead | rise(0)(1 − q) − arm·q ≥ 10^7 − 1 − 4 = rise(1); with 5i: 5i ≤ 5(i − 1)(1 − q) − arm·q < 5(i − 1) fails | holds; wrong ramp excluded | none |
| 1.3(g), (i) and the repaired Check | gain = 0; gain > 0; the split case of the second round | gain ≤ arm·(H(pair) − 2e) gives H(pair) ≥ 2e + gain·v/2 ≥ 2e; the new text asserts liveness only, no value at ω | holds; no contradiction with the instance | none |
| 1.5(a) | n = 0, U = ∅; I empty | H((x_y, fog_W)∘test) ≤ ask + Σe − Σe = ask, an equality by PartIV §4.13(e); 0 ≤ 0 | holds | none |
| 1.5(c), (d) | hypotheses of (a) for n = σ·T_f fog_W; sign in (d) | U = roots W ∪ {root f} is disjoint from {root y} ∪ roots W′; 1.2(b) gives (y_h, fog_W′ − σ·T fog_W), so (c) at −σ: ask + (ask + #I·δ) + s^8·vol dst | holds | none |
| 1.6(b) | twice the merit inequality with the four hypotheses; H = L = 10^6 | dust^8·g ≤ 2·dust^64 + 4L·dust^48; 2·10^(−288) + 4·10^(−186) ≤ 1 after multiplying by H^16 | holds | none |
| 1.6(c) | #I = vol dst = H² | H^(−62) + H^(−79998) ≤ H^(−48) | holds | none |
| 1.7(c) | triangle with z's note; N ≥ G^10000 | (e + δ) + (e + δ) − e = e + 2·dust^8; 2/N ≤ 1/G^100; 2·dust^8 ≤ dust^4 | holds | none |
| 2.9 Check | ℤ/4; widths 0 and log 4 | valMinAbs: 0, 1, 2, −1; width 0: 1 ≤ 1, 3 > 1; width log 4: 3 ≤ 4 | holds | none |
| 2.9(c) | w = N^10, width n·G | N^10 + n·G ≤ 2H^10 ≤ H^(10^10) ≤ 1/ε; 2·#D ≤ 2/s ≤ 1/ε | holds | none |
| 2.10(a) | N = 10^6; b = 1, i = 2N − 1; b = N^10 | N^10/4 + (2N − 1)N^8 + 1 ≈ 0.25·10^60 + 2·10^54 ≤ 0.75·10^60; room(N^10, 0) = (5/4)N^10 > face; s^5/4 + 2N·s^6 ≤ (3/4)s^5 as 4N·s ≤ 1; 2·log(1/ε) + N/2 ≤ 2.5N ≤ N^10/4 | holds; b ≤ 1 needed | none |
| 2.10(c) | n = 0, n = −1; 1/ε glyphs | 0·x = 0 shaded at side 0, fee 0; −x by negation; sides and fees add to at most bulk/ε and dyefee/ε | holds | none |
| 2.10(d) | hypotheses of 2.8 at λ = 1 | trim edge + 2ε ≤ s^5; side e^face + bulk/ε ≤ e^(N^10); fee 0 + dyefee/ε = ε^99999/E ≤ ε^10000/E = pagefee | holds | none |
| 2.11 | 𝒯 = 0; identity scalar; s = 10^(−6) | every coefficient 0, sum 0; Σ_u δ(z, u)·block(i, u) = block(i, z); (1 + 10^(−48))·ε·10^(−120) ≤ ε | holds | none |
| 2.12(a) | sides at row i; b′ = b | e^(room(b, i))·(1 + e^(N^6 − N^8)) ≤ e^(room(b, i) + ε^16) iff e^(N^6 − N^8) ≤ e^(ε^16) − 1, true as N^8 − N^6 ≥ 16·log(1/ε); at b′ = b the left side exceeds the right; trim(i) − trim(i − 1) = s^6 ≥ 2ε | holds | none |
| 2.12(b) | the gain | (2/ε²)(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ 5ε^6 ≤ H^(−64); b + ε^16 ≤ 1 is PartIV §3.9(c) for a top entry of an item with an initial supply, both assumed | holds | none |
| 3.13 | no demands, no items; all at a table mark | keys mask(none), table marks, nil keys: cost 0, rate ≤ vol Pair ≤ G³ ≤ M_I; twin has rate vol S = vol Pair/2, all would have twice that | holds; wrong supplier excluded | none |
| 3.14(a), (g) | vol = M_I; a kit with no traffic | s^8·M_I ≤ H^(−80000)·H ≤ H^(−1); Rolling ⇔ traffic (PartIV §4.13(g)), traffic from an estate under WAPI (PressureLawsAndTaggedPacketsPartIV §2.3(a)) | holds | none |
| 3.15 | no demands | play = mask supply; PartIV §3.11(c) asks rolling, initial supplies and a pile with e = vol Pair, ht = 0 at every shard: the fountain | holds | none |
| 3.16 | slot counts; M_I = 2 | 1 and 1 + #noise ≤ 1 + M_I = 3 ≤ 32 = M_I^5; award ≤ merit + dust^64 ≤ score + dust, the ramp term ≥ 0 | holds | none |
| 4.17 | 𝒯 = 0; a table with an entry 2; d = d′ | (note, 0) in both cases, the zero table being a signed cell table; fee 0 | holds | none |
| 4.18 | nil key; sign +1 | H(note_w − T_f note_z) ≤ 0 + s^8·vol ≤ dust; sign +1 gives note_w + T_f note_z, another signal | holds | none |
| 4.20(b) | each clause against its hypothesis | (4) activation inequality; (15) 4.18(b): rolling for Quality at table marks, steady suppliers at plain keys; (16) 4.19(d): WAPI, rolling, Social; (13) leak ≤ H^(1 − 10^10 − 200000) ≤ H^(−1); (14) |0 − (−1)|·leak = leak | holds; no hypothesis unused | none |
| 5.21 | one-slot context, start u | read = physical; the term u·rate(k) present on both sides; without it the two differ by u·rate(k) | holds | none |
| 5.22 | start{y}, G = 0 | p(y@(−1)) = −e(y) ≤ −e(y) + H·leak; e(y) ≤ H(horn) + H·leak with H(horn) = e(y) | holds | none |
| 5.23(b), (d) | 𝒯 = 0; error budget at s = 10^(−6) | graph_0(x) = (x, 0), H = H(x) ≤ vol S + s; s² + 6s^5 = 10^(−12) + 6·10^(−30) ≤ 10^(−6); columns s^5 + s^5 + 2s^5 + 2s^5 = 6s^5 (PartII §6.22(a)) | holds | none |
| 5.24(a) | E′ = E; E(m′) = ∅ | identity; convexHull ∅ = ∅, no contract | holds | none |
| 5.24(c), (e) | instances of the library's term | `fullAudience` takes WAPI and PrismAPI only; both hold (PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9(d)) | holds | none |
| 5.24(d) | hypotheses of the two composed statements | wallet bank for every environment, palette and ready expedition, closed term (SimultaneousFeasibilityOfPricesPartIV §5.20); contract for every palette, extra and bank (PartII §5.17(e)) | holds | none |
| Summary, Readiness and Absorption | against 4.20(b), 3.14, 1.6(c), 1.7(c) | same hypotheses: rolling, Social, steady suppliers off table marks, activation inequality; dust^64, H², H², dust^8; vol ≤ H² | as the layers state | none |

**Supplier citations, resolved at the heads the section check names.** Read this round for what each use needs: SimultaneousArithmeticRealizationPartII §§4.11, 4.12(b), 4.13, 5.14, 5.16, 5.17(b), 6.21 and 6.22; SimultaneousArithmeticRealizationPartIV §§3.9, 3.10, 3.11 and 4.13(b), (e), (g); SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6 and 2.7; SimultaneousFeasibilityOfPricesPartIV §5.20; SimultaneousFeasibilityOfPricesPartII §5.17(e); SimultaneousFeasibilityOfPrices §1.7(h); ActivationOfProjectedProducts §§1.1 and 1.2; ActivationOfProjectedProductsPartII §3.12; PressureLawsAndTaggedPacketsPartIV §2.3(a); PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d). Each states what the README uses of it, with hypotheses that cover the use (for instance the sixteen clauses of readiness in the order of 4.20's route, the ledger under WAPI, rolling and Social, protection under rolling, the render bound with 6s^5). For the other cited sections I rely on the second round's list, whose uses its rows compute.

**Library names at the pin.** `convexHull_mono` (Mathlib/Analysis/Convex/Hull.lean), `ZMod.valMinAbs` (Mathlib/Data/ZMod/ValMinAbs.lean), `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean): present. No `structure` Hinge, Loot, Chorus, Expedition, Theater or Booking and no `def` Steady, Audience or duoDeck in the pinned Mathlib or Tau Ceti.

**Dependency check.**

```
candidate: SimultaneousArithmeticRealizationPartV is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
note: supplier ActivationOfProjectedProducts of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier ActivationOfProjectedProductsPartII of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier SimultaneousArithmeticRealizationPartIII of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier SimultaneousFeasibilityOfPrices of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
depcheck: 138 roadmaps, 691 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts (#9034 at ecc04ee); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); SimultaneousArithmeticRealizationPartIV (#8832 at 25cad9e); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousArithmeticRealizationPartIII (#8995 at 0f121ac); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); SimultaneousFeasibilityOfPricesPartIV (#8871 at 28c2280)
sections: 0 finding(s) against 0ef3565a684d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Completeness and organisation.** Every section has its hypotheses, a *Needs:* line, a Locators line and a status; every layer ends with Examples and Dependencies. Every Check I evaluated is true and tells its object from a named wrong variant (the ramp 5i, the fee scale ε^100, the knob without ε^16, the pile all at a table mark, the sign +1, a physical price without the start term). The order of the five layers is forced by the needs (2.12 needs 1.1 and 1.3; 3.14 needs 1.6, 1.7 and 2.12; 4.17 needs 3.13; 5.21 needs 3.16 and 4.17), and Layers 3 and 5 each draw on several folders of the library. The README does not say it follows a source. All three cited works are in the manifest.

**Headlines and downstream use.** The four headlines of the Summary are 5.24(c) with (e), 5.24(d), 1.6(c) with 1.7(c), and 4.20; the Conventions say that none is statable at the pins and name the missing carriers, which is right at the pins (search above). A design has no Lean file, and this lane does not elaborate.

- Downstream use: the realization theorem 5.24(c) (the filed headline, and the hypothesis Audience of the consumers InterpolationAtRetainedPlaces and RestrictionToSynchronizedIntervalsPartVIII, both packages on the board), 6 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7; script → the parent's §3.12(d); house → the parent's §3.15(d); booking (shard, cast with Quality and Meets, contract of the cast's palette at extra(x)) → the parent's §3.15(c) with SimultaneousFeasibilityOfPrices §1.7(h); the proof → 3.13, 3.15, 4.20, 5.21–5.23, SimultaneousFeasibilityOfPricesPartIV §5.20 and SimultaneousFeasibilityOfPricesPartII §5.17(e).
- Downstream use: ready expeditions have contracts, 5.24(d), 5 clauses: environment → ActivationOfProjectedProducts §1.1(a); palette → SimultaneousFeasibilityOfPrices §1.6(c); expedition and readiness → SimultaneousFeasibilityOfPricesPartIII §§2.5 and 2.6; extra laws → SimultaneousFeasibilityOfPricesPartIII §2.7; contract → SimultaneousFeasibilityOfPrices §1.7(h).

**Duplication and overlap.** A search of the READMEs on main and at the heads of the open roadmap pull requests for hinges of a pile, Steady(p, δ), duoDeck and Chorus finds no other statement of them. SimultaneousArithmeticRealizationPartII, PartIII and PartIV name this part's sections in prose only, in their account of the chain to the realization theorem. The composition 5.24(d) is left to this part by both feasibility roadmaps: SimultaneousFeasibilityOfPricesPartIV says this part "applies 5.20 to the trip of a play, which it proves ready, and turns the bank into a contract with the inventory theorem", and SimultaneousFeasibilityOfPricesPartII that it "composes the inventory theorem (5.17(e)) with the wallet bank of a ready expedition". No open pull request changes this roadmap or drops an id it cites.

Overlap check: read SimultaneousArithmeticRealizationPartIV, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV; the composition of the wallet bank with the inventory theorem is owned by this roadmap, by the two feasibility roadmaps' own sentences; nothing else shared.

Source independence: 24 passages compared with 3 sources (twenty docstrings of OAI26lib beside 1.2, 1.5, 1.6, 2.9, 2.10, 2.12, 3.14, 3.15, 3.16, 4.17, 4.18, 4.20, 5.21, 5.22, 5.23 and 5.24; the statement and the data paragraph of Theorem 9.27 and the passage on a linear image of OAI26TSF; Proposition 3.43 of OAI26BSD), none shared beyond six consecutive words that name a theorem or list its parameters; largest share OAI26lib, 27 of 39 source mentions (OAI26TSF 8, OAI26BSD 4); contents compared with the folders of OAI26lib under EllipticRank/Gate: independent, the order of the layers being forced by the needs named above.

Research link: 5.24 is the formal library's form of Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint), used in Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (2026 preprint); it rests on the README's Summary and on both texts, read at pp. 260 and 63.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the headline is `fullAudience` of the OpenAI collection (Gate/Audience.lean, Gate/Curtain.lean, opened at commit 25d68c0); both manuscripts are unrefereed preprints. Field: mathematics. No cited author matches the roadmap's author.

Filed text: 31 sections compared (the six opening paragraphs and §§1–25 of board issue 41551, with "Why it matters"); departures: none. Every filed statement and status is carried, clause by clause (the statuses T1 and T2 section by section, and "proved in the collection's Lean development" for §24(c)); the end goal of "Why it matters" opens the Summary. The repair touched §18 only in a letter (the seat x of the filed route is written w, the hinge's difference z_h; the same signal). The additions 3.14(g), 4.18(b), 4.19(d), 4.20(b), 5.24(d) and 5.24(e) stand beside the filed forms and are sourced in the library's terms as their Locators lines say.

## Not verifiable

- The parent, SimultaneousArithmeticRealization, is not on main and has no roadmap pull request; it is a design under review on the board, and its design text is not among the files I can read. I checked the cited sections against the parent's filed text only (its §§2, 6, 7–11 and 12–15 have the subjects the README cites them for) and otherwise rely on the second round's and the repair's resolution of the ids at the parent's board submissions. Its ids can still move (C01).
- Elaboration is not available in this lane, and a design has no Lean file.
- Gate/Hinge/Triad.lean, Loot.lean and Flat.lean, Gate/Tag/Print.lean and Gate/Trip/Cash.lean (1.1, 1.4, 1.7, 2.8, 4.19, outside this round's sample) were not reread; the second round read them and its rows for these sections carry computed values.

## Source issues

- none

## For the human reviewers

- Licence: the README's vocabulary (hinge, loot, seal, poster, chorus, trip, horn, duplex) is that of declarations in openai/math, lean/OAI/NumberTheory/EllipticRank/Gate, Apache-2.0 per the manifest; the plan proposes other Lean names.
- The parent roadmap SimultaneousArithmeticRealization is a design under review on the board; this part cannot merge before it, and cites it by ids that may still move (C01).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8515ebbdc910250403e9c8d55fdc4693d488fa2d", "job": "REV-DESIGN-SimultaneousArithmeticRealizationPartV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
