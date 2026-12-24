<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44417#issuecomment-8021156994 -->
Review (claude) of e73df82

Verdict: needs_changes

**Source independence:** 11 passages compared with 3 sources, none shared beyond formulas and forced terms (longest common run 7 words, "finite module over a finite commutative ring"); largest share OAI26lib, 61 file locators of about 100 (the others are page locators of OAI26TSF and Tao10); contents compared with OAI26lib's folders (Gems, LEX, Inv, Inv/API, Inv/Game, Inv/Quote, Inv/Price): independent, five layers against seven folders, no one-to-one run.

**Research link:** The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups; its discrepancy adapts the Ruzsa distance of Tao (2010); the separation step is the convex-set form of Gordan's alternative. Rests on the README (3.13, 4.16, 5.20) and on OAI26TSF pp. 238 and 248, Tao10 p. 4.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math, unrefereed), which carries every headline but the elementary 1.1(f). Field: mathematics (convex separation, finite combinatorics of price tables). Tao10 verified: Combin. Probab. Comput. 19 (2010). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check of 4.15 on a book whose only trade is a cash trade is false when the book has a joint

   A reader who uses this Check to test a definition of the atoms would reject the right one. In 4.15(b) (line 467) the atoms of a book at a mode v are the atoms of its trades *and the parts of its joints at v*; the Check (line 478) says that a book whose only trade is cash(d, x) has atoms(v) = {nil} at every mode. Take such a book with one joint of mode v whose single block A is not nil (say a tap at depth 1 on one seed that lies in the cabinet, which is clamped by M and has one good key slot): the part (1, v) of the joint is A, so atoms(v) = {nil, A}, and the product over the atoms is ~ A, not ~ nil. The library agrees: in OAI26lib, IV/Atom.lean, `atoms` is the union of the image of the trade atoms and of the parts of the joints, and `joint_atom` puts every block of a joint among the atoms at its mode.

   Smallest change: "A book with no joint whose only trade is cash(d, x) has atoms(v) = {nil} at every mode v". On the instance above the hypothesis now fails, and for a book with no joint the union reduces to the image of the one cash trade, {nil}.

2. **F02** (P2) Six sections filed as proved in the collection's Lean development do not carry that status

   The filed text (board issue 41540, "What the statuses mean") says of every Lean statement it restates that it has a declaration with a closed term at its Source line and is proved in the collection's Lean development. The design defines that phrase in its Conventions (line 21) and then attaches it section by section, on the Locators lines of 1.1, 1.2, 1.21, 4.14, 4.16, 4.17, 5.18, 5.19 and 5.20. The Locators lines of 1.5 (line 185), 2.8 (line 267), 2.9 (line 292), 2.10 (line 323), 3.11 (line 356) and 4.15 (line 473) do not have it, although each of these sections has status T1 and states theorems (1.5(b), all of Layer 2, 3.11(d), the facts of 4.15). A reader therefore concludes that the consequences of a scale, the whole bookkeeping layer, the availability calculus and the facts on probes and atoms are *not* proved in the library, which is the opposite of what was filed. I opened the files: the declarations are there (for example `Scale.H_eq` and `Scale.grain` in IV/Spacing.lean; `good_child`, `GoodLot.vol`, `Trade.vol_le` in AP/Good.lean; `Block.Same.cost`, `Block.Same.tap`, `Bundle.relocate` in AP/Same.lean, AP/Tap.lean, AP/Wiring.lean; `unmix` and `LocalCore.dpi` in AP/DPI.lean; `Has.combine`, `Move.survive` in AP/WalletSlots.lean; `atoms_card`, `trade_probe`, `pi_size` in IV/Atom.lean), each with a proof term and no `sorry`.

   Smallest change: end those six Locators lines with "; proved in the collection's Lean development", as the other nine do (or say once, in the Conventions, that it holds of every section whose Locators name a theorem of OAI26lib).

**Summary.** The design is sound mathematics and a faithful, carefully computed statement of the filed text: every sampled definition and theorem agrees with the formal library at its locator, every route I recomputed closes, and both dependency checks are clean. Changes are needed for two small points only: one Check in 4.15 is false as worded (it forgets the joints of a book), and six sections that the filed text files as proved in the collection's Lean development do not carry that status. There are three small corrections and one format note, none blocking.

## C01 — The scope paragraph gives the stitching of tests to this roadmap without saying that the filed text places it elsewhere

The filed text lists stitching under "Owned elsewhere" (ActivationOfProjectedProducts Part I §3(d)), and that roadmap's own triage still plans the definition with its closure laws. ActivationOfProjectedProducts has no roadmap text on main, in an open pull request or in the merge order, so it cannot be cited, and stating the notion here as 1.21 is the right move; the definition in 1.21 is the filed one (generators (d + e, ℓ, f), 0, sums, passage to smaller tests), and it agrees with `Test.Stitch` in OAI26lib ER/LEX/Stitch.lean. But the sentence in Scope and ownership (line 657) reads as if this had always been the owner. One clause would settle it for the author of that roadmap: that the notion was filed as belonging to ActivationOfProjectedProducts, is stated here because that roadmap has no text yet, and is to be cited from there as 1.21.

## C02 — Pointers of the filed text to sections of the later parts were dropped

The filed §13 names where the inventory theorem, its seal and the bank of a ready expedition stand (Part II §17(e), §7(e) and §17(d); Part IV §20; Part III §6), and the filed §20 says that Part III §13(c)–(d) state the library's counterpart of the triangle inequality. In 3.13 the design keeps the roadmap names and drops the section numbers; in 5.20 it keeps "with no triangle inequality for delta" (line 618) and drops the pointer to the third part altogether, so a reader looking for the triangle inequality of delta is told only that it is absent. These are forward pointers in prose, not needs, so they may stand: since the design keeps the family's numbering as minor ids (the table of the Conventions), "SimultaneousFeasibilityOfPricesPartIII, the section the family cites as §13(c)–(d)" would restore the one that is lost, and the same form would restore the others.

## C03 — The Summary states the general counting theorem for "a finite alphabet", 1.1(f) for a finite abelian group

The fourth headline of the Summary (line 11) asks for "a finite alphabet of at least two elements for each colour" and for maps that commute with the colour projections; 1.1(f) (line 64) takes each A_c to be a finite abelian group, and the colour projection e_c is defined by setting the other coordinates to 0. On a bare finite set there is no 0 and no e_c, so the Summary's statement is not one the layer makes. Either write "a finite abelian group" in the Summary, or state 1.1(f) for finite pointed sets (the route uses only the base point: it counts the image of e_c).

## N01 — Several names here are also names of different objects in the family's other roadmaps

"Stamp", "tape", "menu", "ticket", "pile", "toll", "bill" and "Has" are defined here, and PressureLawsAndTaggedPacketsPartII (its 1.5 and 3.10) and PressureLawsAndTaggedPacketsPartXI (its 2.5) define objects with some of the same names in another setting. Each is defined at first use here, so nothing is wrong; a clause in the Conventions beside "Two banks" would save a reader of both families a search.

## Questions for the author

- 1.1(f) is said to answer OAI26TSF Definition 9.8, where the wire symbols of a type lie in a finite module over a finite commutative ring and matrix entries act within a type. Is the intended consumer of (f) a later part of the family, or is it stated only so that 1.1(b) is not narrower than the manuscript? No later section of this design uses it; I could not tell from the consumers' filed texts.

## Verified sound

**Checks run.** Dependency check, in full:

    candidate: SimultaneousFeasibilityOfPrices is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 109 roadmaps, 497 edges, 0 problem(s)

Section check, in full:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Elaboration: not available (this lane does not elaborate); a design has no Lean file.

**Principles.** No route-specific shortcut (every statement is for every palette, extra, book and wallet; contexts over arbitrary alphabets; 1.1(f) widens 1.1(b)); no re-planned roadmap; supply is downward only; no algorithm; no copied passage (below).

**Supplier citations resolved** (each opened at the head named above, or on main):
- PressureLawsAndTaggedPackets §1.6 exists and states ports, reads, tests, pull-back, retiming, shifting, "determines at depth d", Can, ≤, T ≤ T, S ≤ S + T, preservation of ≤ by pull-backs, and that an exact read determines its map at lower depths: all that 1.1, 1.21, 2.9 and 2.10 use from it. §1.7 (contexts of a flow, ent, the rebate of a request `Σ_v weight_v·(d_v·ent − Q(v, 0, read at depth d_v))`) is as the Comparisons of 1.1 and 1.4 say.
- PressureLawsAndTaggedPacketsPartIV §1.1, clause (o), exists and states transitivity, 0 ≤ T, T ≤ S + T, the sum rule, shifts, and ex(d, f) ≤ T iff T determines f at depth d.
- ConvexAnalysisAndDuality is on main; its Layer 1 is "convex sets and cones" and ends with `### 1.4 Linear alternatives`, so 1.5 is the next id, and no heading or citation there uses 1.5. The planned addition is reviewed below.
- EntropyAndSourceCoding §1.1 and DiscreteTimeFinance §1.4 exist on main (compared only).

**The planned addition** (`convex-set-alternatives`, ConvexAnalysisAndDuality Layer 1, expected §1.5). General: a convex subset of ℝ^ι, ι finite and nonempty, with no hypothesis from this roadmap. It belongs to that layer (separation of convex sets; it sits beside Gordan's alternative of §1.4, whose convex-set form it is). Not already stated: Mathlib has the two Hahn–Banach forms it is derived from and no orthant form; Tau Ceti's `TauCeti.exists_forall_dual_pos_iff` (TauCeti/Geometry/Convex/Cone/Alternative.lean) is Gordan's theorem for a finite family of vectors; ParetoEfficiencyAndScalarization §2.2 (open) runs a separation of this kind inside one proof and states no such lemma; DiscreteTimeFinance §1.4 uses Stiemke's lemma for subspaces. The README lists it under its supplier as a section the package adds, and the plan has the entry and the prerequisite. Both routes recomputed (table below). No finding.

**Library names opened at the pins.** Mathlib: `geometric_hahn_banach_open`, `geometric_hahn_banach_compact_closed` (Mathlib/Analysis/LocallyConvex/Separation.lean); `Nat.card_fun` (Mathlib/SetTheory/Cardinal/Finite.lean); `Equiv.ofFiberEquiv`, `Equiv.ofFiberEquiv_map` (Mathlib/Logic/Equiv/Basic.lean); `pow_le_pow_right₀` (Mathlib/Algebra/Order/GroupWithZero/Basic.lean); `Finset.sum_le_card_nsmul` (Mathlib/Algebra/Order/BigOperators/Group/Finset.lean); `Finset.abs_sum_le_sum_abs`; `Finset.abs_expect_le` (Mathlib/Algebra/Order/BigOperators/Expect.lean); `Finset.expect_product` (Mathlib/Algebra/BigOperators/Expect.lean); `Finset.sum_range_sub` and `Finset.card_biUnion_le` (Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean); `Convex.sum_mem` (Mathlib/Analysis/Convex/Combination.lean); `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean). Tau Ceti: `TauCeti.exists_forall_dual_pos_iff`. All exist.

**Sources: the seeded sample.** For the fifteen sampled targets I read 46 files of OAI26lib at the commit of the manifest and compared each definition and statement with the README:
- 1.1: `Grid` (finite colours, mass ≥ 0, 1 < m, finite Rep), `Shape` (coord an additive bijection with the scalar rule), `of`, `prod`, `pi`, `vol`, `Code`, `codeIso`, `card_le` (injective Hom, colour by colour), `relabel_of_iso`, `vol_eq_of_iso`: as stated.
- 1.2: `Fork` (n, arguments, codes K and I, an isomorphism of the bundle shape onto K × I), `child`, `unroll` (the bijection onto keys ⊔ fork × bit), `induction`, `fold`, `depth` (sup + 1), `Fits`, `Fork.vol`, `Tok.Fits.vol`, `offer`, `proj`, `inc`: as stated.
- 1.21: `Test.Stitch` with its four constructors and `up`, `pull`, `shift`, `tap`, `sum`, `of_mem`, `left`: clauses (a)–(f) are these, with the same hypotheses.
- 1.3: `Ctx.Reindex`, `Db.Invariant`, `Db.LocalCore` (zero, stitch, scale for k ≥ 0 and a cold test), `Db.Local`: as stated.
- 1.5: `Scale` with its eight inequalities, `disc`, `slack`, `H`, `dust`, `fee`, `T`, `F`, `R`, `H_eq`, `grain`: as stated.
- 1.6: `Roll` (fair bit), `Coupon`, `Coupon.pi`, `pad`, `ask`, `Palette` with its twelve conditions: as stated.
- 1.7: `Clamp`, `Good`, `GoodLot`, `Menu`, `Extra`, `Menu.fits`, `Blanket`, `Prices`, `Cut`, `Trade` with `input`, `output`, `payout`, `payoff`, `vol`, `Honest`, `Cap`, `Joint`, `Ticket`, `Adds`, `Holds`, `Contract`: as stated, constant by constant (d·M^20, 1/M, slack(vol f), M^5, G^3·vol, 1 + disc).
- 2.9: `Block.Same` (reindexing, equal starts, tests each ≤ the other), `Same.cost`, `Block.Same.tap` (the iff condition), `tap_noop`, `tap_prod`, `Bundle.rewire`, `Bundle.relocate`: as stated.
- 3.11: `Stamp`, `Port`, `W`, `tag`, `supplier`, `supply`, `Native`, `wrate`, `werr`, `toll`, `bill`, `wr`, `we`, `Stamp.one`, `Mask`, `Wallet`, `Bill`, `needs`, `Has`, `Move`, `Mint`, `back`, `quotes`: as stated.
- 3.13: `Palette.inventory` is a bank ⟹ the contract, proved by `of_books`, `Book.threat` and a seal, as the README says. 3.12, which it rests on, was compared in full: `blueprint`, `loss`, `fines`, `Production`, `Execution`, the twelve fields of `Sound`, the five fields of `Bank`.
- 4.14: `Cabinet` (≤ T^3, good, closed downward), `Book` (≤ M joints, nonempty ≤ M^2 trades), `Knows`, `Visible`, `Fits`, `Quoted`, `Solved`: as stated.
- 4.15: `Small`, `Probe`, `Trade.atom`, `Joint.part`, `atoms`, `atoms_card`, `trade_probe`, `pi_fits`, `pi_size`: as stated (and R01).
- 4.17: `weighted_bound`, `Blanket.ent/rkey/rate/diff/ask/rebate/payoff` (M^20, M^21, M^24), `Cap.bound` (M^4), `excess`, `honest`, `excess_low` (−M^30), `excess_blend`, `Basket`, `bulk`, `Play`, `Threat` (bulk/G^2), `dual`, `round_dual` (−M^32, T ≤ card ≤ 2T), `threat`: as stated.
- 5.19: `Sound.exchange` (its two conditions), `contaminate`, `diff_lower`, `fog`, `ask`, `proj_exchange`: as stated.
- 5.20: `delta` (the buffer 10), `risk`, `delta_nn`, `delta_ge`, `delta_comm` (no availability), `rebate_nn`, `rebate_exchange` (l^2), `Execution.delta` (G^2), `proj_empty`, `risk_stub` (availability of a only), `delta_pi`, `risk_pi`: as stated.

A scan of every Locators line against the files read found each of the 376 declaration names it could check (those of 46 files).

OAI26TSF, by printed page: Definition 8.3, p. 168 (OAI26TSF line 8296); Section 9.2 with its constants and Definition 9.8, p. 237 (lines 11795, 11803, 11814); Theorem 9.9 and Definition 9.11, p. 238 (11824, 11835); Q1–Q7 and H1–H5, pp. 238–239 (11863–11915); hypotheses on successive tests, p. 240 (11918); the score bound, p. 241 (11984); Section 9.3 and Definition 9.17, p. 242 (12032, 12055); Definition 9.18 with minimax and Farkas, p. 243 (12078–12092); Definitions 9.20, 9.21 and (9.1), p. 246 (12227, 12263, 12237); (9.2) and Definition 9.22, p. 247 (12284, 12301); Definition 9.23 with its citation of Tao, and the proof of (9.2) with the projection bound, p. 248 (12333–12365). Each supports what the README says of it. Tao10 (arXiv v5): (12), p. 4 (line 179); Theorem 1.10 with (16), p. 5 (lines 218–221); Lemma 2.1 with its conditional form, p. 8 (lines 361–366); proof of (16), pp. 8–9 (lines 374–382). No locator was flagged as unverified by the author.

**Adversarial table** (sampled targets, headlines, and the targets the findings touch).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) counting | α two slots of colour c, β one; m = 2 | \|Sig α\| = 4 > 2 = \|Sig β\| | no injective Hom; holds | none |
| 1.1(f) | A_c trivial, S = 2 points, S′ = 1; A = ℤ/2, colours c ≠ c′, one point each | 1 → 1 injective and 2 > 1; identity bijective, e_c∘F = 0 ≠ F = F∘e_c | both hypotheses needed; Checks true | C03 (Summary) |
| 1.1(f) ⇒ (b) | indicator r of c in 𝕜 | coord(r·x)(s) = r(cell s)·coord(x)(s), so r acts as e_c | (b) is the case A_c = ℤ/m | none |
| 1.2 depth, n = 0 | fork with no argument; two arguments of depth 1 | empty product ⇒ K, I of length 0, children of depth 1 + 0, volume 0; depth 1 + max(1, 1) = 2, a sum would give 3 | holds | none |
| 1.21 Check | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | X determines a non-constant map only at d ≤ a, Y at e ≤ b; generators with non-constant map have depth ≤ a + b; a sum of generators has no separating read at depth ≥ a + b + 1 | ex(a + b, id) stitched, ex(a + b + 1, id) not | none |
| 1.21(c) | generator (d′ + e′, f), shifts d, e | (d′ + d) + (e′ + e) = (d′ + e′) + (d + e) | holds | none |
| 1.3 scaling, k = 0 | Invariant p with the zero law | reads of t retimed by 0 lie at depth 0; reveals(0) determines them; both tests ≤ each other; value p(c, none, 0, 0) = 0 = 0·p | law at k = 0 adds nothing | none |
| 1.4 Comparison | LocalCore, k = B ≥ 0 | p(c, none, B·0, ex(1, f) retimed by B) = B·ent(f), so rebate = Σ_v wt(v)(B·ent − cost(v, ex(B, f))) | equals the rebate of a request with depth B | none |
| 1.5 a scale | J = l = 2^30, L = 2^960, G = 2^30720, M = 2^1966080, B = 1 | 32·30 = 960, 32·960 = 30720, 64·30720 = 1966080 ≤ 2^30 = 1073741824; 10^6 ≤ 2^30 | scale exists | none |
| 1.5 J = 10^6 | M ≥ l^(32·32·64) = l^65536 ≥ J^65536 | 65536·log₂(10^6) = 65536·19.93 = 1.306·10^6 > 10^6 | no scale | none |
| 1.5(b) H = R^J | M = 2, J = 2 | T = 4, F = 16, R = 256, R^2 = 65536 = 2^16 = M^(J^4) | holds | none |
| 1.6 fair bit | Ω = {0, 1}, β = id; Ω = {0, 1, 2}, β = [t = 0], f = 1_{1} | 2·(f(0) + f(1))/2 = f(0) + f(1); 2·(1/3) = 2/3 ≠ 1 | witness and non-example | none |
| 1.7 empty ticket set, idle trade | s = ∅, p = 0, h = 0; reset(nil, nil) | Blanket(0) iff \|rate(a)\| ≤ 1/M; payoff = −2L·diff(nil, nil), slack(0) = 1/M | Checks true | none |
| 2.9 Check | one slot, alphabet {0, 1}, ex(1, sym) against ex(2, sym∘b) | no read of ex(1, sym) at depth ≥ 2, sym∘b not constant | not ~ | none |
| 2.10 unmixing | route: h∘pr₁ at a + 0, f at a + (−a), pr₁ at 0 + 0; Check: f = pr₁, h = id, a > 0 | with both conditions the sum of the three reads determines pr₂ at 0; without the second a separating generator needs d ≤ 0 and e ≤ −a, depth ≤ −a < 0 | theorem and Check hold | none |
| 3.11(d) Has | shelf(k) = 1, l = l′ = single(key k) | needs(l ⊔ l′, k) = 2 > 1 | shared port breaks ⊔ | none |
| 3.12 loss | cold(copies(A, n)) = n·c, n ≥ 2 | (n − 2)c + 2c − nc = 0 | loss 0 | none |
| 4.14(c) | M·X + 2 ≤ M²·X at X = 1, M = 2; cabinet bound | 4 ≤ 4; T·(M²)^J = T·M^(2J) = T³ | holds | none |
| 4.14(d) | ≤ M tickets, ≤ M^5 tokens each; trades | M^6 ≤ M^J = T; M + 1 ≤ M² | holds | none |
| 4.15 count | trades ≤ M², joints ≤ M with ≤ M blocks | M² + M·M = 2M² ≤ M³ | holds | none |
| 4.15 Check | book with one cash trade and one joint at v with a block A ≠ nil | atoms(v) = {nil, A} | Check false | R01 |
| 4.16 and addition (1) | s = {(−1, 0)}; s = {(−2, 1), (1, −2)} | p = (0, 1) gives 0, −p₁ ≤ 0 always; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0, midpoint (−1/2, −1/2) | holds; convexity needed | none |
| addition (1) route | f < u on N, f ≥ u on s; g_i < 0 | u ≥ f(0) = 0; f(((u + 1)/g_i)·e_i) = u + 1 > u with the point ≤ 0; Σ g_i = 0 gives 0 < u ≤ 0 | route closes | none |
| addition (2) | K = {(−1, 1)}; route | p = (0, 1) gives 1 > 0; v < f(0) = 0, g = −f > −u > −v > 0 on K, g(a·e_i) = a·g(e_i) → ∞ if g(e_i) < 0 | holds | none |
| 4.17(a) | Blanket and Cap, good lots | \|ent\| ≤ 1·M^20; \|Σ rkey\| ≤ M·M^20; rebate ≤ l·2·M·M^20 ≤ 2M^22; reset ≤ L·(2M^20 + 2M^21) ≤ 4M^22; cash ≤ M^22 + 2M^21 + M^5; h ≤ G³·M ≤ M²; excess ≥ −M^24 − M³ − 1/M − M²/G | each ≤ the stated bound; ≥ −M^30 | none |
| 4.17(d)(ii) | weights (1/3, 2/3) and (1/2, 1/2), T = 3; general | (1, 2), total 3; (2, 2), total 4 ≤ 5; (m_t − T·w_t)·excess ≥ −M^30, summed over ≤ M² trades: −M^32 | holds | none |
| 4.17(d)(iii), headline | Σ_b excess = earnings − debts − count/M − total(vol)/G | margin (count/M)(1 − 1/G²) ≥ M^(J−1)/2 ≥ M^33/2 ≥ M^32; total(vol)/G ≥ total(vol)/G² | ≥ bulk/G² | none |
| 5.19 Check | y = one(s, α), rate r, error ε | diff(x, y) ≥ r − ε; diag: ≤ r + G(ε + fee) | consistent | none |
| 5.20(b) | 2·diff ≥ (wr x − we x) + (wr y − we y) | delta ≥ 9(we x + we y); delta − (diff − wr y + we y) ≥ 9(we x + we y); rebate difference ≤ Σ_v wt(v)·B·delta ≤ l·l·delta | holds | none |
| 5.20(d), headline | substitute s.rate = wr a, s.err ≤ we a + G·fee, the bound on diff′ | right − left ≥ (G² − 2G)we a + (G² − 2G + 10)we b + (G² − 2G − 10)(we k + we i) + (G² − 12G)fee; at G = 11: (99, 109, 89, −11); at G = 12: (120, 130, 110, 0); at G = 5 the third is 5, at G = 4 it is −2 | holds for G ≥ 12; Check true | none |
| 5.20 Shannon comparison | route; X = Y a fair bit | H(X − Y) ≥ H(X − Y \| φY) = H(φX) + H(X − Y \| φX, φY) ≥ H(φX) + H(Y) − H(φY); H(0) = 0 < log 2 | holds; independence needed | none |
| Summary, reduction to books | compare with 4.14(d) | same hypotheses | agrees | none |

**Definitions determine their object.** For the opaque notions the plausible wrong variant is excluded by a Check that I recomputed: depth as a sum (1.2), one occurrence in diff (1.4), a non-fair bit (Conventions), the sign of the error in 5.18(c), the kernel rate as the complement (3.12), Same ignoring depths (2.9), unmixing without its second condition (2.10).

**Downstream use.**
- Downstream use: the inventory theorem (SimultaneousFeasibilityOfPricesPartII; stated in 3.13), 4 clauses: palette → 1.6(c); extra → 1.7(a); wallet bank for (P, E) → 3.12(e), on 3.11 and 3.12(a)–(d); the contract of (P, E) → 1.7(h).
- Downstream use: the threat of an unsolved book (4.17(d)(iii)), 6 clauses: book → 4.14(a); not Solved(E) → 4.14(b); play → 4.17(c); debts, earnings, bulk → 4.17(c), on 1.7(e); every Quoted p and capped h → 4.14(b), 1.7(f); the separating weights → 4.16, provided by the planned addition to ConvexAnalysisAndDuality Layer 1.
- Downstream use: discrepancy through an execution (5.20(d)), 5 clauses: wallets and stamp → 3.11; Execution → 3.12(c); delta, risk → 5.20(a); proj at alt → 1.4(c); we, fee, G → 3.11(a), 1.5.

**Duplication and ownership.** By object, over main and the open heads: wallets, wallet banks, the inventory contract, token catalogs, slot lists, tests stitched from two tests, unsolved books: no other roadmap states them. Stitching: C01.

Overlap check: read PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPacketsPartXII, ArithmeticTensorProductFormulaPartVII (the lists on main and by results are empty); nothing shared: reads, tests and the order are owned by the first two and cited here, and the like-named objects of the others (N01) are different objects.

**Completeness.** Every section has its hypotheses, a Needs line, Locators and a status; every layer its Dependencies, which agree with the Needs lines. The order of the layers is the roadmap's own: Layers 3 and 4 do not depend on each other (4.14 needs 1.2, 1.7, 2.8; 3.11 needs 1.4, 1.6, 1.7, 2.8), Layer 5 needs Layers 2 and 3, and nothing is named after a source's chapter.

Source independence: 11 passages compared with 3 sources, none shared beyond formulas and forced terms (longest common run 7 words, "finite module over a finite commutative ring"); largest share OAI26lib, 61 file locators of about 100 (the others are page locators of OAI26TSF and Tao10); contents compared with OAI26lib's folders (Gems, LEX, Inv, Inv/API, Inv/Game, Inv/Quote, Inv/Price): independent, five layers against seven folders, no one-to-one run.

Research link: The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups; its discrepancy adapts the Ruzsa distance of Tao (2010); the separation step is the convex-set form of Gordan's alternative. Rests on the README (3.13, 4.16, 5.20) and on OAI26TSF pp. 238 and 248, Tao10 p. 4.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math, unrefereed), which carries every headline but the elementary 1.1(f). Field: mathematics (convex separation, finite combinatorics of price tables). Tao10 verified: Combin. Probab. Comput. 19 (2010). No cited author matches the pull request's author.

Filed text: 20 sections and the scope paragraphs compared; departures: R02 (the status of §§5, 8, 9, 10, 11, 15). Carried otherwise: §§1–15 and 17–20 reworded with every hypothesis and constant; §16 cited: the planned addition to ConvexAnalysisAndDuality Layer 1, statement (1); the citations of PressureLawsAndTaggedPackets §2(a) and PressureLawsAndTaggedPacketsPartIV §1 follow those texts to their present ids (§1.6 and §1.1(o)); the citation of ActivationOfProjectedProducts Part I §3(d) cannot be a supplier citation and its statement is carried as 1.21 (C01); pointers to the later parts: C02.

## Not verifiable

- Nothing was built: "proved in the collection's Lean development" was checked by reading the files as text (a declaration with a proof term, no `sorry`), not by compiling the library.
- Ten files of OAI26lib named in Locators were not read (AP/Slots, AP/Spine, AP/Dot, AP/Sums, AP/Clamp, AP/Distribute, AP/Functor, PR/Marginal, PR/Rate; they serve 2.8(a)–(c), 2.10(f), 5.18(e)–(f), outside the sample apart from one clause of 2.9). Their declaration names are unchecked.
- Ownership against board packages that have no design yet (the later parts, ActivationOfProjectedProducts) was read from their triage texts only.
- No source was added to the manifest: the three recorded entries cover every citation.

## Source issues

- none

## For the human reviewers

- **Scope.** 1.1(f) (counting for a finite abelian alphabet per colour, a headline clause of the Summary) has no counterpart in OAI26lib and no cited source; the README proves it in four lines by counting (design README, 1.1, Route (f)).
- **Licence.** Both OpenAI sources are machine-written, unrefereed, Apache-2.0 at commit 25d68c0, recorded as author-page copies; the design restates their definitions with the library's declaration names in its Locators (sources manifest, entries OAI26TSF and OAI26lib).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e73df8283109375983afd33ee6193269a1cb4333", "job": "REV-DESIGN-SimultaneousFeasibilityOfPrices", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
