<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45008#issuecomment-8056343600 -->
Red team round 1 pass b (claude) of 15f9b49

Verdict: accepted

**Source independence:** 15 manuscript locators and 12 further passages (2 Conventions bullets, 4 routes, 3 Checks, the Lean docstring, 2 comparison items) compared with 2 sources, none shared beyond section titles used as locators and standard terms (longest run 4 words); largest share OAI26lib, 187 of 202 locators; contents compared with OAI26lib (a flat folder of modules with no table of contents: the 20 sections group its 29 modules, 13 of them one module each, in an order the Needs chains force inside each layer) and with Section 9.3 of OAI26TSF (organised by tiers and pools, not by the three moves of a bank): independent.

**Research link:** 5.20 gives the wallet bank that the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e)) turns into the simultaneous feasibility of OpenAI (2026), Theorem 9.9, used in that collection's assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF §9.3.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of fit: 5.20, 1.2(a), 3.12(f), 4.19(d) and 2.4(a) are declarations of openai/math (IPC/Bank, Peel, Produce, Execute, DPI, opened at commit 25d68c0; preprint unrefereed); 2.4(c) is the roadmap's generalisation of DPI's statement. Field: mathematics. The sources' author (OpenAI) is not the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Three small corrections and three format notes, none blocking. Every statement of `packages/SimultaneousFeasibilityOfPricesPartIV/README.md` was read, recomputed where it carries a constant, and compared with the declaration of the formal library it names; every cited supplier section was opened at the text named in the citation table below.

## C01 — The Needs lines leave out the sections of SimultaneousFeasibilityOfPricesPartIII, although that roadmap can now be cited on a Needs line

The Conventions bullet "Needs lines and Dependencies" (line 33) says that a Needs line names only this roadmap's sections, those of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV, and Mathlib, and that the sections of the three family suppliers are listed in the Dependencies paragraphs instead. For SimultaneousFeasibilityOfPricesPartIII that is out of date: it is an open pull request of the roadmap repository (head cd8f9a2) and stands one line above this roadmap in the merge order. A reader of a Needs line (for example that of 5.20, line 560, "§§1.2, 3.12 and 4.19") does not see that the section also rests on SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15, and the check of the sections' needs cannot see a renumbering or a cycle through that roadmap.

How I know: on a trial copy of the README whose Needs line of 5.20 also named `SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15`, the section check resolved the four ids against that open head with no complaint; the same line with `SimultaneousFeasibilityOfPrices §§1.6 and 3.12` was refused (that roadmap is still a design on the board). No merge-order edge is lost today: with the two roadmaps exchanged in a trial copy of the order, the dependency check reports the edge from the Dependencies paragraphs (README lines 32, 98, 187, 364, 541, 568).

Smallest change: add to each of the 20 Needs lines the sections of SimultaneousFeasibilityOfPricesPartIII that its layer's Dependencies paragraph already lists for it, in the form `SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14`, and say in the Conventions bullet that only SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts stay in the Dependencies paragraphs.

## C02 — The Dependencies lists of 2.4 and 4.14 name no section of SimultaneousFeasibilityOfPricesPartIII for the stages, draws and beams their statements are about

The Conventions say that the family sections a section uses are "listed, section by section, in the Dependencies of its layer". For 2.4 the list (line 187) is SimultaneousFeasibilityOfPrices §§1.1, 1.4, 3.11 and ActivationOfProjectedProducts §§2.3, 3.8, 4.11; but 2.4(b) is a statement about a safe or sound stage T, a draw x in box_T and its beam β_x, which are SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 (the same two sections the list gives for 2.3). For 4.14 the list (line 541) gives only §2.4 of that roadmap, while 4.14(b)–(d) are about the foot, base_T(box x), the foyer and the tape (§§3.8, 4.12 and 5.14 there). The sections are reached through 2.3 and 4.13, so no route is unsupported; the lists are only incomplete by their own rule. Add §§3.8 and 4.12 to the list of 2.4, and §§3.8, 4.12 and 5.14 to that of 4.14.

## C03 — The closing paragraph of 5.20 says readiness enters directly only through clause (3); the routes also use clause (2) and the Check uses clause (5)

The paragraph after the Status line of 5.20 (line 555) says that the readiness of D "enters only through the cited sections of SimultaneousFeasibilityOfPricesPartIII and through its clause (3), the forward rule, applied directly in 3.11, 4.15 and 4.16". Two places of the same README say more. The supplier contract (line 621) says that "the forward rule (3) and the shared root's height (5) are used directly", and the Check of 5.20 (line 558) uses clause (5). And the routes of 3.11(b), 4.13(b), 4.14, 4.15 and 4.18(c) apply the clauses (4), (5), (7), (9) and (10) of a working machine (SimultaneousFeasibilityOfPricesPartIII §2.4), which hold for D only by clause (2) of readiness, "the machine works" (SimultaneousFeasibilityOfPricesPartIII §2.6, opened at its head). The sentence about clause (1) is right: I found no use of wt(v) = 1/[K : ℚ]; 4.17(d) uses wt ≥ 0 and Σ wt ≤ l only.

Smallest change: "… and through its clauses (2), the working machine, whose clauses SimultaneousFeasibilityOfPricesPartIII §2.4(4), (5), (7), (9) and (10) are applied in 3.11, 4.13, 4.14, 4.15 and 4.18, and (3), the forward rule, applied directly in 3.11, 4.15 and 4.16; clause (5) enters through SimultaneousFeasibilityOfPricesPartIII §5.15(b)."

## N01 — "statement (ii)" in the Comparison of 2.4 is a label the cited section does not carry

The section that PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding (its §1.4, "Entropy of products of independent labels in groups") has two unlabelled "Prove" items. The one meant is the second: H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X); with B trivial and X, −Y for Y, X it reads H(φ(X − Y)) + H(X) ≤ H(φ(X)) + H(X − Y), as line 140 says. Would read better as "the second statement".

## N02 — In "Scope and ownership" the suppliers' sections are written with a bare sign that coincides with this roadmap's own ids

Lines 592–595 write "(§3.11)", "(§3.12)", "(§§3.8–3.10)", "(§4.13)", "(§2.3)", "(§1.1)" after the supplier's name at the head of the bullet; this roadmap has sections 1.1, 2.3, 3.8–3.12 and 4.13 of its own. Elsewhere the README writes the roadmap's name before each sign; the same form here would remove the ambiguity.

## N03 — The locators of 3.10 name `other_tile` but not the declaration of 3.10(b)

In IPC/Temper.lean the statement of 3.10(b) (the freeze plus the post slide of ticket_i lies below X) is the declaration `moving`; `other_tile` is the auxiliary bound tile_j ≤ batch(I \ {i}). Add `moving` to the list on line 295.

## Verified sound

**Counts.** Lean declarations read: 0 (the file declares nothing; its module docstring, the `module` line, one import and the empty namespace were read). README targets read: 20 sections with 66 lettered clauses and the API bullets of 3.6, 3.7 and 4.18, 26 Checks, 9 worked examples, the comparison with the manuscript (6 items). Locators verified: 15 of 15 into OAI26TSF (pages and numbers, below) and 187 of 187 declaration names into the 29 files of OAI26lib. Checks tested: 26. Sibling citations checked: 30 section ids in 5 roadmaps (table below), with the clauses named in the routes.

**Lean file.** Five headline theorems (5.20, 1.2(a), 3.12(f), 4.19(d), 2.4(c)); none is statable at the pins: the pinned Tau Ceti has no file mentioning a wallet or an expedition (grep, no match), and traces, limiting prices, bids and the entropy at a foot exist only in ActivationOfProjectedProducts. The docstring names each headline and what it lacks. No declaration, so no padding, no sorry'd data, no `set_option`, no `lemma`. `AddMonoidHom` is declared in Mathlib/Algebra/Group/Hom/Defs.lean; `map_sub` is the additive form of `map_div` there; `Finset.sum_le_sum` is the additive form of `Finset.prod_le_prod` in Mathlib/Algebra/Order/BigOperators/Group/Finset.lean (all three opened at the pin). No elaboration was run: there is nothing to elaborate beyond the import.

**OAI26TSF locators** (page markers equal printed pages: the running head of p. 255 reads 255): Definition 8.3, p. 168 (line 8296: the bank as the finite set of multiplier labels); Theorem 9.9, p. 238 (line 11824); "Realizing expressions on the chosen inputs", Definition 9.16 and "Linearity and repeated translation", p. 240 (lines 11939, 11953, 11960); "A score bound for several demands on one input", p. 241 (line 11984); Section 9.3 from p. 242 (line 12032); Definition 9.20 with (9.1), p. 246 (lines 12227, 12237: lower and upper bound as the README describes); Definition 9.24, p. 249 (line 12391), with the depth table kernel 0, 1 and image −1, 0 (lines 12402–12404) and "a whole level in one step" (line 12399); (9.3) with "Rates within a tier and sums across tiers" and "Isolating the contributions of one or two copies", p. 251 (lines 12486, 12490, 12504); "Comparing two copies at the same tier", p. 252 (line 12569); "Passing to images and kernels simultaneously" and "The local correction at a split", p. 254 (lines 12654, 12672: fuel at offset −1, a full dummy, the reads (a, T f a), p, T p at zero); "The discrepancy after a split", p. 255 (line 12702), whose steps 1–3 and step 4 (the lower bound of (9.1), line 12751) are as the comparison says.

**OAI26lib.** All 29 files were opened at commit 25d68c0 and every statement of the README was put beside its declaration: Bank.lean `Ready.bank` is `Nonempty (P.Bank D.extra)` from `D.Ready` alone, with no instance argument (OAI26lib lines 21–22); `Stage.State.peel`, `Stage.State.produce` (2 ≤ n, vol ≤ M, no hero, copies n + 2) and `Stage.State.execute` (vol ≤ H/4, ((a ⊔ (k ⊔ i)) ⊔ b)) have the hypotheses of 1.2(a), 3.12(f), 4.19(d); `dpi` is 2.4(a) with A@0 = A; `Sound.bundle_diag` asks only z disjoint from x and from y (so the Check "a draw against itself" is legitimate); `Sound.shadow` asks the three boxes pairwise disjoint; the stamps of `Press` (rate b or wr − b, error fines, not hero, no source) and of `Arm` (rate wr, error we + purse, hero), the freeze of the armed split, `m = delay·(−1)`, `dues`, `Loaded`, `Fit`, `Together`, `Tab` and its five rules, and the three bids `match_bid`, `recoup`, `hybrid` with the constants 5dust, dust and 10dust agree with 3.7, 4.13, 4.18. 2.4(c) is the README's own generalisation (status T1 only, as it says).

**Supplier citations.** SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts are designs on the board (read at the heads ccc271d and 103f10e of their board pull requests); SimultaneousFeasibilityOfPricesPartIII, PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV are open pull requests of the roadmap repository (heads cd8f9a2, 4300cfd, 80c867c). The first six rows are the citations of the Needs lines; the rest are the citations of the Dependencies paragraphs.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes | reads, tests, ≤ |
| 2.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o): a test pulled back along a constant map is below every test (Check only) |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o): exact(d, f) ≤ exact(e, f) for d ≤ e |
| 1.1 | SimultaneousFeasibilityOfPrices §§1.4, 3.11, 5.18 | yes | yes | cold blocks 3.11(b); 5.18(a) cost of nil and of equivalent blocks |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12, 5.14 | yes | yes | 4.12(a), (e); 5.14(a), (e) |
| 1.1 | ActivationOfProjectedProducts §§2.3, 3.7, 3.8, 4.10 | yes | yes | 4.10(c)–(d) secant bound for every real s; 3.7(b), (c) |
| 1.2 | SimultaneousFeasibilityOfPrices §§1.4, 3.11 | yes | yes | read blocks 1.4(b); full 1.4(c) |
| 1.2 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12, 5.14 | yes | yes | 5.14(d) drafts, 5.14(e) receipt, sides, pair |
| 2.3 | SimultaneousFeasibilityOfPrices §§1.4, 3.11, 5.18 | yes | yes | 5.18(f) is 2.3(a) |
| 2.3 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 | yes | yes | linear: abs(t) ≤ 1; 4.12(e) |
| 2.3 | ActivationOfProjectedProducts §§3.7, 3.8 | yes | yes | 3.8(a), (d), (e) |
| 2.4 | SimultaneousFeasibilityOfPrices §§1.1, 1.4, 3.11 | yes | yes | |
| 2.4 | ActivationOfProjectedProducts §§2.3, 3.8, 4.9, 4.11 | yes | yes | 4.11(a)–(c); 4.9(b), (c) for the Check |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 3.11, 3.12 | yes | yes | 3.12(d) diag: r + G·(ε + fee) (Check) |
| 2.5 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 3.9, 4.12, 4.13, 5.15 | yes | yes | 4.13(a), (d) with 7·fee, (e); 3.9(e); 5.15 diag route (Check) |
| 2.5 | ActivationOfProjectedProducts §§4.11, 5.13 | yes | yes | 4.11(c); 5.13(c) |
| 3.6 | SimultaneousFeasibilityOfPrices §§1.4, 3.11, 3.12, 5.18 | yes | yes | loss 3.12(a) |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 | yes | yes | components of a draw of a product |
| 3.6 | ActivationOfProjectedProducts §§2.3, 3.8 | yes | yes | |
| 3.7 | SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11, 3.12 | yes | yes | blueprint(image) = proj(x, −1, 0), blueprint(kernel) = proj(x, 0, 1) |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 3.10, 4.12, 5.14 | yes | yes | 3.10: an opening of a state is sound |
| 3.8 | SimultaneousFeasibilityOfPrices §3.12 | yes | yes | |
| 3.8 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12, 5.14 | yes | yes | feasibility: no give ticket shares a slot with a ticket of the box |
| 3.9 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.11, 5.14 | yes | yes | 4.11(a); 5.14(b) |
| 3.10 | SimultaneousFeasibilityOfPrices §3.11 | yes | yes | |
| 3.10 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 | yes | yes | 4.12(b): proj = H of the I-part |
| 3.11 | SimultaneousFeasibilityOfPrices §§1.5, 3.11 | yes | yes | |
| 3.11 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12, 4.13, 5.14 | yes | yes | 2.6(3) for vol ≤ H; 2.4(10) |
| 3.11 | ActivationOfProjectedProducts §§3.8, 4.10, 4.11, 5.13 | yes | yes | 4.10(e) |
| 3.12 | SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11, 3.12 | yes | yes | Production 3.12(b): the three bounds as in 3.12(d) here |
| 3.12 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12, 5.14 | yes | yes | 5.14(a) price bound; 4.12(b), (c) |
| 3.12 | ActivationOfProjectedProducts §§3.8, 4.10, 4.11 | yes | yes | 4.10(d) publication needs readiness for the step, which 3.8(b) gives |
| 4.13 | SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11 | yes | yes | |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12, 5.14 | yes | yes | 2.4(5), (7), (9), (10) |
| 4.13 | ActivationOfProjectedProducts §§3.8, 5.12 | yes | yes | 5.12(d) |
| 4.14 | SimultaneousFeasibilityOfPrices §1.5 | yes | yes | |
| 4.14 | SimultaneousFeasibilityOfPricesPartIII §2.4 | yes | yes | 2.4(4); see C02 |
| 4.14 | ActivationOfProjectedProducts §§4.11, 5.13 | yes | yes | 4.11(d); 5.13(c) |
| 4.15 | SimultaneousFeasibilityOfPrices §1.5 | yes | yes | |
| 4.15 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 2.6, 4.13, 5.14 | yes | yes | 1.3(b) bounce with error ℓ + 3ε; 4.13(b): c = vol α, ℓ = fee(vol α), ε = 2·dust, abs(b) ≤ 1 |
| 4.15 | ActivationOfProjectedProducts §§3.8, 5.13 | yes | yes | |
| 4.16 | SimultaneousFeasibilityOfPrices §§1.5, 3.11 | yes | yes | |
| 4.16 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 5.14 | yes | yes | Forward: fee (abs(t) + abs(b))·dust at fuel depth delay·b |
| 4.16 | ActivationOfProjectedProducts §§3.8, 4.11 | yes | yes | 3.8(c); 4.11(b) |
| 4.17 | SimultaneousFeasibilityOfPrices §§1.4, 1.5, 1.6 | yes | yes | rebate 1.4(c); 1.6(c): wt ≥ 0, Σ wt ≤ l |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 4.12, 5.14 | yes | yes | the mode of a clock mode |
| 4.17 | ActivationOfProjectedProducts §§3.7, 3.8, 4.10, 4.11 | yes | yes | 3.7(d); 4.10(b): gap(r∗A) ≤ gain(A) for r ≥ 0 |
| 4.18 | SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11 | yes | yes | |
| 4.18 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 4.12, 4.13 | yes | yes | 1.3(a) joint move: u + c + ε + v + ε |
| 4.18 | ActivationOfProjectedProducts §§2.3, 3.7, 3.8, 4.11 | yes | yes | |
| 4.19 | SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11, 3.12 | yes | yes | Execution 3.12(c): its last bound is the one of the route of 4.19(c) |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12, 5.14 | yes | yes | 5.14(e) spent bound, 5.14(f) |
| 5.20 | ActivationOfProjectedProducts §1.1 | yes | yes | 1.1(a): a number field, not assumed Galois |
| 5.20 | SimultaneousFeasibilityOfPrices §§1.6, 3.11, 3.12 | yes | yes | 3.12(e): start, sound, peel, produce, execute, hypotheses as in 5.20; 3.11(d) (Example) |
| 5.20 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7, 5.15 | yes | yes | 5.15(a), (b); sixteen clauses counted |

Also checked: SimultaneousFeasibilityOfPricesPartII §5.17(e) is the inventory theorem (named as the consumer); the design of SimultaneousArithmeticRealizationPartIV states its data-processing bound as an instance of 2.4(c) of this roadmap, as "Downstream consumers" says.

**The adversarial pass.** Values are mine; abs(·) is the absolute value.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, scale | J = l = B = 10⁶ | G ≥ l¹⁰²⁴; 21·l·B = 2.1·10¹³ ≤ G; M ≥ 1 so H = M^(J⁴) ≥ M | holds | none |
| 1.1(b) | t = 1, Y = hold; t = 0; t < 0 | t = 1: k = charge gives p ≤ 0, and p_post(hold) = 0; t = 0: p ≤ k; the supplier's secant bound holds for every real s, since a value lies below its bill at every clock | holds | none |
| 1.1 Check, sign | one ticket, start −1, wrate 1, werr 0.01 | tape = slide(u, −1), charge ≤ −0.99; the + variant gives 0 ≤ −1.98 | variant refuted | none |
| 1.1(d), 1.2(a) | A = nil | charge = p(foot) = 0; cold_V(B) ≤ cold_S(B); V = S with the empty receipt satisfies the conclusion | holds | none |
| 1.2(b) | r = 1, f = id; f constant | price H(foot; β_x) = full(a); constant f: block equivalent to the foot, price 0 | holds | none |
| 2.3(b), (c) | a = ∅; d = 0; d = ±1 | ∅: bid 0; d = 0: price 0 ≤ we; d = 1 and −1 stitch to the foot: (wr + we) + (−wr + we) = 2we ≥ 0 | consistent | none |
| 2.4(c) | route step by step; φ = id; φ injective; φ = 0 | stitched reads: A from 0 + 0, (x − y)@0 from 1 + (−1), φ(x − y)@1 from 1 + 0; φ = id: p = 0 is a bid, equality; φ = 0: every bid has p ≥ −H(G; x), by stitching with G@0 + x@1 into a test above G@0 | holds | none |
| 2.4 Check, start trace | s = {r}, e(r) = log 2 | H(G; x) = 0.693147; p(A + x@(−1)) = −0.693147; conclusion log 2 ≤ H(G; x − y) | consistent | none |
| 2.4 Comparison | second statement of EntropyAndSourceCoding §1.4, B trivial, (Y, X) ↦ (X, −Y) | H(φX − φY) + H(X) ≤ H(φX) + H(X − Y); on ℤ/4 with X uniform, Y uniform on {0, 2}, φ mod 2: 1 + 2 ≤ 1 + 2 bits | matches | N01 |
| 2.4(b) | (s, d) = (−1, 0), wr = 1, we = 0.01, h = 0.5 | upper −0.49, lower −0.51: window 2we | consistent | none |
| 2.5(c) | x = y; wr = 1, we = 0.1, fee = 0.01 | left side 0; 2(1.1) + (−0.9) + 0.07 = 1.37 = wr + 3we + 7fee | holds | none |
| 2.5(d), (e) | constants | (wr + 3we + 7fee) + (−wr + we + h) = h + 4we + 7fee; (wr + we) + (−wr + we + h) = h + 2we | match | none |
| 3.6(d) | n = 2, cold A = 1, cold A² = 1.5 and 2.5 | loss 0.5, bound 1 = cold A; loss 0, bound 1.5 ≥ 1 | holds | none |
| 3.7(b) | G = 26 | fines − (loss + 5we + dust) = 25·loss + 21·we + 25·dust ≥ 0 | holds | none |
| 3.7 Check, depths | kernel freezing src@(−1), K empty | the tape then has no read at depth ≥ 1, so it determines only constants at depth 1; the kernel film reads right src at depth 1 | wrong model excluded | none |
| 3.10(a), (c) | kernel d = 1, −1; image | kernel: d·wr + we + (1 − d)b ≤ b + d(wr − b) + 2we iff we ≥ 0; image: −wr + we + (d + 1)b ≤ score + d·b + 2we iff b ≤ score + wr + we, which is (a) | holds | none |
| 3.10 Check, rates exchanged | wr = 1, we = 0.01, b = 0.2 | bound 2b + 2we = 0.42 against a price ≥ wr − we = 0.99 | refuted | none |
| 3.10(d), 3.11(c), (d) | constants | (full − score + loss) + (score + d·rate + 2we) − full = loss + d·rate + 2we ≤ d·rate + fines; (full − b + loss) + wr + we + dust − full = rate + loss + we + dust; b + 2we ≤ b + fines | holds | none |
| 3.12(c) | y constant; y only live | constant: equality; live only, x = 0 on start{r} with G the root at depth 0: would give e(r) ≤ 0 | public is needed | none |
| 3.12(d) | which draws play x, y, z | kernel: 2.5(c) with (x, y, z) = (y, x_i, x_j), sign β_y − src_i as in minusK; image: 2.5(d) with (x_i, y, x_j), pairwise disjoint; needs n ≥ 2 | holds | none |
| 4.13 Check | forward rule at (t, b) = (1, −1) | T img at depth 0 from img@1 + f@(−δ), fee 2dust; with +δ only b = 1, depth 2 | convention pinned | none |
| 4.15(b) | arithmetic; vol I = 0 | spark + vol I + m·rate ≤ charge − vol I + dust + (dust + 2vol I/G⁶⁴) + 6dust, so spark + dues ≤ charge + 8dust + 2vol I/G⁶⁴ ≤ 16fee(vol I); 2vol I ≤ H/2 ≤ H | holds | none |
| 4.16(a)–(d) | (t, r) = (1, 1), (0, 0); d = ±1 | fees 2dust and 0; (d + 2r) + 3r = d + 5r; d = 1: 16fee + 6dust ≤ 22fee ≤ G·fee(vol(K × I)); d = −1: 4dust | holds | none |
| 4.17(c), (d) | r = 0; l = B = 10⁶ | r·spark − q ≤ (r·charge − q_σ) + 16r·fee + 5r·dust; r = 0: 0 ≤ gain; 21·B·Σ wt ≤ 21l² ≤ G | holds | none |
| 4.18(c) | bookkeeping; the two identities for χ | 2 + 2 + 1 = 5 dust; left χ = left d₃ + left d₁ = left src − β_k; right χ = d₄ − d₂ = ŷ − β_i; third bid ω + 2vol I − wr + we + 5dust | match | none |
| 4.19(a), (c) | constants; negative control | 10dust + 16fee ≤ 26fee; we(b) + 26fee(vol I) ≤ G·(Σ we + fee) for G ≥ 26 and errors ≥ 0; with we(a) = −1 it fails | holds | none |
| 5.20 | ht(y) = 0, 1 | spent of the empty state = ht(y); 0 by clause (5) | holds | C03 |

**Tools.** The dependency check reports `depcheck: 125 roadmaps, 566 edges, 0 problem(s)` (no UPWARD or CYCLE line). The check of the sections' needs reports `sections: 0 finding(s)`, reading PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV at their open heads.

**Ownership.** Searched main and every open roadmap pull request for "armed split", "secant estimate", "peel cut", "anchored bid", "production press", "comparison triple", "Ready.bank": no match. "wallet bank" matches only SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIII, which state the inventory theorem and the laws at a state and name this roadmap as the builder of the bank. The design of SimultaneousFeasibilityOfPrices leaves "peeling, production and execution for a ready expedition, and its wallet bank" to this roadmap. No second owner.

**Policy.** The pull request changes only the package folder (README.md, Suggested.lean, additions.json, metadata.toml and the package report); `additions.json` is empty and no gap is declared or written. No pull-request number, process narrative or machine path in the README or the Lean file.

**Beyond the filed text.** 2.4(c) (data processing for any homomorphism, of which the filed §4(a) is the case φ = right, kept as 2.4(a)); the API bullets of 3.6 and 4.18(a); all Checks and worked examples; the remark on readiness clause (1) after 5.20. All are consistent with the suppliers and the library as read.

Filed text: 21 sections compared (board issue 41543, §§1–21, with its Scope, statuses, "Owned elsewhere" and Notation paragraphs); departures: none. Carried as a citation: §3(a), as SimultaneousFeasibilityOfPrices §5.18(f). Citations follow the texts to their present ids (Part I §n, Part III §n and ActivationOfProjectedProducts Part I §n to the ids k.n; PressureLawsAndTaggedPackets §2(a) to §1.6; the Needs statement of PressureLawsAndTaggedPacketsPartV §2 to the section it adds to EntropyAndSourceCoding). Statuses are as filed.

Source independence: 15 manuscript locators and 12 further passages (2 Conventions bullets, 4 routes, 3 Checks, the Lean docstring, 2 comparison items) compared with 2 sources, none shared beyond section titles used as locators and standard terms (longest run 4 words); largest share OAI26lib, 187 of 202 locators; contents compared with OAI26lib (a flat folder of modules with no table of contents: the 20 sections group its 29 modules, 13 of them one module each, in an order the Needs chains force inside each layer) and with Section 9.3 of OAI26TSF (organised by tiers and pools, not by the three moves of a bank): independent.

Research link: 5.20 gives the wallet bank that the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e)) turns into the simultaneous feasibility of OpenAI (2026), Theorem 9.9, used in that collection's assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF §9.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of fit: 5.20, 1.2(a), 3.12(f), 4.19(d) and 2.4(a) are declarations of openai/math (IPC/Bank, Peel, Produce, Execute, DPI, opened at commit 25d68c0; preprint unrefereed); 2.4(c) is the roadmap's generalisation of DPI's statement. Field: mathematics. The sources' author (OpenAI) is not the pull request's author.

## Not verifiable

- The formal library was read as text, not built; "proved in the collection's Lean development" rests on the declarations having closed terms in the files read.
- SimultaneousArithmeticRealizationPartV has only a filed target on the board, so the sentence that it applies 5.20 to the trip of a play could be checked only against the consumer lists of SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIII, which say the same.
- SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts were read as designs; their sections can still change before they become roadmaps.
- No elaboration of `Suggested.lean` was run.

## Source issues

- none

## For the human reviewers

- Two suppliers, SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts, are designs on the board, in no merge order and no roadmap pull request; this roadmap cites 17 of their sections and cannot be read against main until both exist there.
- Licence: both sources are in the repository openai/math, Apache-2.0, machine-written and unrefereed (`packages/SimultaneousFeasibilityOfPricesPartIV/sources.toml`); the Lean file reuses nothing of the library (it declares nothing).
- Arrangement: each of the 20 sections restates one to five modules of the library's IPC folder (for example 3.8 and Tile.lean, 4.18 and Tab, Trio, Match, Recoup, Hybrid); the five layers and the numbering are those of the filed text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "15f9b49f44a290e6349efc20c396fa090066fc85", "job": "RT-SimultaneousFeasibilityOfPricesPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
