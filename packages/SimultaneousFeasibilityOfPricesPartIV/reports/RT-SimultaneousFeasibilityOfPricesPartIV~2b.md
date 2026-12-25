<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45008#issuecomment-8058081634 -->
Red team round 2 pass b (claude) of 3780783

Verdict: accepted

**Source independence:** 16 manuscript locators and 9 further passages (the Summary, two Conventions bullets, the routes of 1.1(b), 2.4(c) and 4.15(b), the Checks of 3.7 and 5.20, the module docstring) compared with 2 sources, none shared beyond section titles used as locators and formulas (longest shared run 6 words, "for each atom at each tier", OAI26TSF line 12393); largest share OAI26lib, 188 of 204 locators; contents compared with OAI26lib (a flat folder of modules, no table of contents; inside each layer the order is forced by the Needs lines, for example 3.10 needs 1.1, 2.4, 3.6–3.8 and 4.19 needs 1.2, 4.13–4.18) and with Section 9.3 of OAI26TSF (tiers and pools of copies; no bank, no Layer 2, no Layer 5): independent.

**Research link:** 5.20 builds the wallet bank to which the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e)) is applied; together they are the formal form of Theorem 9.9 of OpenAI (2026), used by that collection's assemblies on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups. Rests on the README Summary and OAI26TSF Section 9.3.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: 5.20, 1.2(a), 3.12(f), 4.19(d) and 2.4(a) are declarations of openai/math (IPC/Bank, Peel, Produce, Execute, DPI; preprint unrefereed); 2.4(c) generalises `dpi` from a projection to a homomorphism. Field: mathematics. The sources' author (OpenAI) is not the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). One small correction and two format notes, none blocking. Every finding and correction of round 1 is repaired at this head, and no repair introduced an error. The second pass reread every line of `packages/SimultaneousFeasibilityOfPricesPartIV/README.md` and `packages/SimultaneousFeasibilityOfPricesPartIV/Suggested.lean`, recomputed the constants of every clause, checked the one unformalised route (2.4(c)) rule by rule against the order calculus it cites, and opened every cited supplier section where it stands today.

Source independence: 16 manuscript locators and 9 further passages (the Summary, two Conventions bullets, the routes of 1.1(b), 2.4(c) and 4.15(b), the Checks of 3.7 and 5.20, the module docstring) compared with 2 sources, none shared beyond section titles used as locators and formulas (longest shared run 6 words, "for each atom at each tier", OAI26TSF line 12393); largest share OAI26lib, 188 of 204 locators; contents compared with OAI26lib (a flat folder of modules, no table of contents; inside each layer the order is forced by the Needs lines, for example 3.10 needs 1.1, 2.4, 3.6–3.8 and 4.19 needs 1.2, 4.13–4.18) and with Section 9.3 of OAI26TSF (tiers and pools of copies; no bank, no Layer 2, no Layer 5): independent.

Research link: 5.20 builds the wallet bank to which the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e)) is applied; together they are the formal form of Theorem 9.9 of OpenAI (2026), used by that collection's assemblies on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups. Rests on the README Summary and OAI26TSF Section 9.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: 5.20, 1.2(a), 3.12(f), 4.19(d) and 2.4(a) are declarations of openai/math (IPC/Bank, Peel, Produce, Execute, DPI; preprint unrefereed); 2.4(c) generalises `dpi` from a projection to a homomorphism. Field: mathematics. The sources' author (OpenAI) is not the pull request's author.

## Round 1, finding by finding

- **Pass a, F01 (P2), and pass b, C01: the Needs lines left out SimultaneousFeasibilityOfPricesPartIII.** Repaired. All 20 Needs lines now carry the signed sections, for example 5.20 (line 560): "*Needs:* §§1.2, 3.12 and 4.19; SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15", and 2.5 (line 178) marks "SimultaneousFeasibilityOfPricesPartIII §5.15 (for the second Check only)". The Conventions bullet (line 33) now says the Needs line names that roadmap's sections and that only SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts stay in the Dependencies. I compared each line with the clauses its section cites (table below): every cited section is on the line, and the section check resolves all of them (output below). No cycle: SimultaneousFeasibilityOfPricesPartIII says of this roadmap "This roadmap takes nothing from them" (its Scope, line 642) and derives its diagonal law itself, from its own 4.13(d).
- **Pass a, C01, and pass b, N01: "statement (ii)".** Repaired. Line 140 reads "the second statement of the section *Entropy of products of independent labels in groups*, which PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1". At that roadmap's open head the section has two "Prove" items; the second is H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X), and with B trivial and X, −Y for Y, X it is the inequality the README prints.
- **Pass a, C02: X̃ attributed to ActivationOfProjectedProducts §3.7.** Repaired. Line 36: "X̃ is X read as a test at the port of a mode v (SimultaneousFeasibilityOfPricesPartIII, Conventions), and q_τ^v(X̃) its price at v (ActivationOfProjectedProducts §3.7)". The Conventions of SimultaneousFeasibilityOfPricesPartIII (bullet "Tests", line 34 at its head) define X̃; ActivationOfProjectedProducts §3.7 defines q_τ(v, T).
- **Pass b, C02: the Dependencies of 2.4 and 4.14.** Repaired. Line 187: "2.4 uses … SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 (in its clause (b))"; line 541: "4.14 uses … SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14".
- **Pass b, C03: which readiness clauses the routes use.** Repaired; one detail of the new sentence is C01 below. Line 555 now names "three of its clauses: (2), the machine works, …; (3), the forward rule, applied directly in 3.11, 4.15 and 4.16 and in the Check of 4.13; and (5), the height 0 of the shared root". I confirmed (3) at 3.11(b) (t, b) = (1, 0), 4.15(b) (−1, 0), 4.16(a) (t, −r) and the Check of 4.13 (1, −1), and (5) through SimultaneousFeasibilityOfPricesPartIII §5.15(b), (c).
- **Pass b, N02: bare signs in Scope and ownership.** Repaired. Lines 592–596 write the roadmap's name before every sign, for example "(SimultaneousFeasibilityOfPrices §1.1)".
- **Pass b, N03: the locator of 3.10(b).** Repaired. Line 295 lists "moving"; in IPC/Temper.lean `moving` assumes base ≤ X, tile_i(d) ≤ X and tile_j ≤ X for j ≠ i and concludes freeze + slide_post(ticket_i, d) ≤ X (OAI26lib, IPC/Temper.lean, lines 36–39), which is 3.10(b).

No repair changed a statement, a hypothesis or a status; the difference between the two heads is the Needs lines, the six sentences above and the Dependencies paragraphs.

## C01 — The sentence on the working machine after 5.20 lists five of its clauses, and 4.13(b) applies two more

A reader who wants to know what "the machine works" is needed for is told (line 555) that clause (2) of readiness is used through "clauses (4), (5), (7), (9) and (10)" of SimultaneousFeasibilityOfPricesPartIII §2.4, "applied in 3.11, 4.13, 4.14, 4.15 and 4.18". The list reads as complete and is not: 4.13(b) asserts that p and ŷ are typed, and at that roadmap's head the only statements that give this are §2.4(6) (every seat of dummy(α) is typed on α) and §2.4(8) (T(f, α, x) is typed when x is); the pair out = zip(left src, ŷ) is typed by §2.4(1) or by §4.13(a) there. The route of 4.13(b) itself cites "the machine laws" as a whole, so nothing is unsupported. Smallest change: "whose clauses (4)–(10)" or add "(6) and (8), for the types of p and ŷ in 4.13(b)".

## N01 — In the Check of 5.20, "the start clause fails for it" has an unclear "it"

The Check shows that without clause (5) the empty state has spent ht(y) = 1, so the start wallet of the route is lost. Read with "it" = the expedition, the sentence would say that no state has ink 0 and spent 0, which the Check does not show (a rebate lowers spent). "…and the empty state is then no start wallet" says what is computed.

## N02 — Six route citations give a second supplier section with a sign but no name, and this roadmap has sections of those numbers

In the routes of 1.1(b), 2.4(c) (twice), 3.6(a), 3.11(b) and 4.18(a) (lines 62, 136, 213, 318, 495) a second section follows a comma without the roadmap's name, for example "(ActivationOfProjectedProducts §4.10(c)–(d), §3.7(b))" and "(ActivationOfProjectedProducts §2.3(d), §3.8(a))"; this roadmap has its own 3.7(b) and 3.8(a). None is on a Needs line or in a Dependencies paragraph, so no edge is affected. Would read better as "ActivationOfProjectedProducts §§4.10(c)–(d) and 3.7(b)".

## Supplier citations of the Needs lines

Read at: SimultaneousFeasibilityOfPricesPartIII, open head cd8f9a2; PressureLawsAndTaggedPackets, open head 4300cfd; PressureLawsAndTaggedPacketsPartIV, open head 9924448.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes | reads, tests, "determines", ≤ |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14 | yes | yes | stages, linear tickets; films, blocks, Model, 4.12(a), (e); cut, feasible, sound, post, 5.14(a), (e) |
| 1.2 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | drafts 5.14(d); deal gives state, receipt, side with a draw in keep, S Model U, post(T) Model post(U): 5.14(e) |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o): a test pulled back along a constant map is ≤ every test; Check only |
| 2.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | order on tests |
| 2.3 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | linear: p(slide(x, t)) ≤ t·wrate + werr for \|t\| ≤ 1; 4.12(e): tray and beam each ≤ the other, beam live at the foot |
| 2.4 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (o): exact(d, f) ≤ exact(e, f) for d ≤ e; S + T ≤ U iff both |
| 2.4 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | clause (b) only |
| 2.5 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 3.9, 4.12 and 4.13 | yes | yes | 4.13(a) negligible differences; 4.13(d) with A@0 = A, x, x′ live at A, vol ≤ H, constant 7·fee; 4.13(e) wires of products; absorption (3.8) |
| 2.5 | SimultaneousFeasibilityOfPricesPartIII §5.15 | yes | yes | Check only: its diag route gives rate + 3·err + 7·fee |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | components of a draw of a product; 4.12(a) |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 3.10, 4.12 and 5.14 | yes | yes | Model = ready, S a state, S opens T; 3.10 gives soundness of T |
| 3.8 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14 | yes | yes | feasibility clause "no ticket of give shares a slot with a ticket of T.box" is the separation used |
| 3.9 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.11 and 5.14 | yes | yes | symmetric stages; 5.14(b): a motion with π(prop) = prop and π*freeze = freeze is a motion of post |
| 3.10 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14 | yes | yes | 4.12(b): proj(a) = H(foot; I-part of the beam) |
| 3.11 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12, 4.13 and 5.14 | yes | yes | 2.4(10); Forward(α, dust) for vol α ≤ H (2.6(3)); 5.14(a) fuelled form |
| 3.12 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | 5.14(a): p_post(Y) ≤ p_τ(X) for tray(take) ≤ X, Y ≤ X + tray(give); mint clause of 5.14(e) |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12 and 5.14 | yes | yes | Σ ht(prop) = 0 from 2.4(5), (7); see C01 for (6), (8) |
| 4.14 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14 | yes | yes | 2.4(4): rate(dummy α) = vol α |
| 4.15 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 2.6, 3.8, 4.13 and 5.14 | yes | yes | 1.3(b): bounce with error ℓ + 3ε; 4.13(b): c = vol α, ℓ = fee(vol α), ε = 2·dust, \|b\| ≤ 1, vol α ≤ H |
| 4.16 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8 and 5.14 | yes | yes | Forward: T@(t + b) appended to x@t + f@(delay·b) at fee (\|t\| + \|b\|)·c |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 4.12 and 5.14 | yes | yes | rebate of a cut = Σ_v wt(v)·gain_foyer(tape) |
| 4.18 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 3.8, 4.12, 4.13 and 5.14 | yes | yes | 1.3(a): bids u, v give u + c + ε + v + ε for A + x@1 + f@m + z@1 + y_z@(2 + b) |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | 4.12(b), (c); 5.14(f) composes receipt, mint, receipt |
| 5.20 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15 | yes | yes | 5.15(a) twelve laws at a state; 5.15(b), (c) empty state, spent ht(y) |

The sections of SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts stand in the Dependencies paragraphs, not on Needs lines. Both are designs on the board; I read them at the heads ccc271d and 103f10e of their board pull requests and opened: SimultaneousFeasibilityOfPrices §§1.4(a)–(c), 1.5(a)–(b), 1.6(c), 3.11(a)–(d), 3.12(a)–(e), 5.18(a), (b), (f); ActivationOfProjectedProducts §§2.3(d), 3.7(b)–(d), 3.8(a)–(e), 4.9(a)–(d), 4.10(b)–(e), 4.11(a)–(d), 5.12(d), 5.13(c). Each states what the README uses (details in the table of the adversarial pass).

## Checks of direction and sections

Dependency check:

```
depcheck: 125 roadmaps, 586 edges, 0 problem(s)
```

Section check, paraphrased (its output names pull requests by number): the citations of the three roadmaps that are not on main were read against the open heads that add them, PressureLawsAndTaggedPackets at 4300cfd, SimultaneousFeasibilityOfPricesPartIII at cd8f9a2 and PressureLawsAndTaggedPacketsPartIV at 9924448, and the check ends with "0 finding(s)" (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED all counted).


No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. PressureLawsAndTaggedPacketsPartV, SimultaneousFeasibilityOfPricesPartII and SimultaneousArithmeticRealizationPartIV stand after this roadmap in the merge order; the README names them only for a comparison, a word with another meaning, and as consumers, and the dependency check reads no edge to them.

## Declarations and headline theorems

`Suggested.lean` declares nothing: a `module` line, one import (`Mathlib.Algebra.Group.Hom.Defs`, which exists at the pin and declares `AddMonoidHom`), the module docstring and an empty namespace. There is no declaration to tabulate, no binder to compare and no padding.

Headline theorems of the README: 5.20, 1.2(a), 3.12(f), 4.19(d), 2.4(c). None is statable at the pins: no file of the pinned Mathlib or Tau Ceti mentions a wallet or an expedition (grep, no match), and a trace with its limiting prices is the subject of all of ActivationOfProjectedProducts Layers 1–3. The docstring names each of the five and what it lacks, as the README (line 42) says. `map_sub` is the `to_additive` form of `map_div` in Mathlib/Algebra/Group/Hom/Defs.lean and `Finset.sum_le_sum` that of `Finset.prod_le_prod` in Mathlib/Algebra/Order/BigOperators/Group/Finset.lean (both attributes opened at the pin).

## The adversarial pass

Notation: r = wr(a), ε = we(a), b = proj(a), F = fee(vol I), D = dust. "Design" means the design of the named supplier at the head given above.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Scale (Conventions) | J = l = 2·10⁶, L = l³², G = L³², M = G⁶⁴ | G⁶⁴ = l⁶⁵⁵³⁶; log₂ of it = 65536·20.93 = 1.37·10⁶ ≤ J = 2·10⁶, so M ≤ 2^J holds; at J = l = 10⁶ it is 1.31·10⁶ > 10⁶ (no scale, as the design's Check says); G ≥ 10⁶¹⁴⁴ ≥ 21·l² = 8.4·10¹³ ≥ 26 | consistent with SimultaneousFeasibilityOfPrices §1.5 | none |
| 1.1(b) secant, sign | t = 1, Y = hold | left p_post(hold) = 0 (retiming, depth 0); right charge − charge = 0; with + t·charge: 2·charge, negative for the one-ticket peel at start −1 (charge ≤ −wrate + werr) | sign − is forced; equals the design's secant bound of ActivationOfProjectedProducts §4.10(d) with bonus(cold) = 0 | none |
| 1.1(d), empty block | A = nil, x empty | charge = p(foot) = 0; 0 + cold_V(B) ≤ cold_S(nil ⊔ B) = cold_S(B) | holds, matches the receipt | none |
| 1.2(b) | f constant; r = 1, f = id | film ≈ tray(box x), block ≈ foot, price 0; r = 1: H(foot; β_x) = full(a) | agrees with SimultaneousFeasibilityOfPricesPartIII §4.12(b) | none |
| 2.3(b), (c) | a = ∅; a = {t}; d = 0 | 0; d·wrate + werr (the definition of linear); 0 ≤ we(a) | holds | none |
| 2.4(b) two bounds | (s, d) = (−1, 0) | upper −r + ε + h; lower h − r − ε; gap 2ε ≥ 0 | consistent | none |
| 2.4(c) route | each stitched read against the design's rule "(d + e, f) when X reads (d, f) and exact(e, f) ≤ Y" | A: 0 + 0 (A ≤ A + x ≤ G@0); (x − y)@0: 1 + (−1), with y@(−1) ≤ y@0; φ(x − y)@1: 1 + 0, with φ∘y@0 ≤ y@0; bid H(G; x − y) + p; lowered with G@0 ≤ A + (x − y) + y | every step is a rule of ActivationOfProjectedProducts §§3.8(a), (d), 4.11(a); no use of the projection beyond additivity | none |
| 2.4(c), φ injective | A + x@(−1) + φx@0 against A + x@0 | each ≤ the other; price 0; p = 0; conclusion H(φ(x − y)) ≤ H(x − y), equality by functions of each other | holds | none |
| 2.4(c), φ = 0 | start(s ∪ s′), s = {r}, e(r) = log 2 | H(G; x) = log 2; bid of A + x@(−1) is −log 2 (start-trace formula Σ t(r)e(r)); every bid p ≥ −H(G; x) (stitch with G@0 + x@1 gives G@0 of price 0); conclusion log 2 ≤ H(G; x − y) | holds | none |
| 2.5(c) | x = y allowed, z disjoint from both | H(0) = 0 ≤ r + 3ε + 7fee; route: 2(r + ε) + (−r + ε) + 7fee = r + 3ε + 7fee | holds; the triangle of SimultaneousFeasibilityOfPricesPartIII §4.13(d) asks x, x′ live at A = base(box z) only | none |
| 2.5(d), (e) | sums | (r + 3ε + 7fee) + (−r + ε + h) = h + 4ε + 7fee; (r + ε) + (−r + ε + h) = h + 2ε | as stated | none |
| 3.6(d) | n = 2 | loss = max(0, 2c₁ − c₂); bound max(c₁, c₂ − c₁) ≥ c₁ = p(panel of one copy) | holds, equality when 2c₁ ≥ c₂ | none |
| 3.7(b) | G ≥ 5 | G(loss + ε + D) ≥ loss + 5ε + D since loss, ε, D ≥ 0 | holds | none |
| 3.7 Check, exchanged freezes | K empty | tile ≈ src@(−1): no read at depth ≥ 1, so it does not determine a nonconstant src at depth 1; kernel film reads right src = src at depth 1 | the wrong variant fails | none |
| 3.10(c) | kernel (s, d) = (d, 1); image (−1, d) | kernel: d·r + ε + (1 − d)b = b + d(r − b) + ε ≤ score + d·rate + 2ε with score = b; image: −r + ε + (d + 1)b ≤ score + d·b + 2ε iff b ≤ score + r + ε, which is 3.10(a) | holds | none |
| 3.10(d) | charge = full | (full − score + loss) + (score + d·rate + 2ε) − full = loss + d·rate + 2ε ≤ d·rate + fines | holds | none |
| 3.10 Check, exchanged rates | kernel, d = 1 | true bound r + 2ε; exchanged 2b + 2ε; lower bound of the price r − ε (stitch of β@1 with β@(−1) gives the foot, 0 ≤ P − r + ε) | exchanged variant fails when r − ε > 2b + 2ε | none |
| 3.11(c), (d) | kernel; image | (full − b + loss) + r + ε + D − full = (r − b) + loss + ε + D ≤ rate + fines; b + 2ε ≤ b + fines | holds | none |
| 3.12(c) | y constant; y only live | H(x + c) = H(x); with x constant the live variant would give H(G; y) ≤ 0 | public is needed; route uses the design's "exact(d, f) known from B for every d" and the first bound of §4.11(c) | none |
| 3.12(d) | budgets | r + 3ε + 7fee ≤ r + fines + G·fee (3ε ≤ fines, 7 ≤ G); b + 4ε + 7fee ≤ b + fines + G·fee | holds | none |
| 4.13 Check | (t, b) = (1, −1); fuel at +δ | Forward gives T(img)@0 from img@1 + f@(−δ) at 2D; at +δ only b = 1, depth 2 | sign of m forced | none |
| 4.15(b) | vol(I × I) = 2·vol I ≤ H/2 | spark + vol I + m·rate ≤ charge − vol I + D + fee(2 vol I) + 6D, i.e. spark + dues ≤ charge + 8D + 2 vol I/G⁶⁴ ≤ charge + 8F ≤ charge + 16F; bounce error ℓ + 3ε = fee(2 vol I) + 6D | holds | none |
| 4.16(a)–(c) | r = 1; r = 0 | fees (d + 2r)D + 3r·D = (d + 5r)D; at r = 0: d·D; bid d·r_a + ε + spark + dues + (d + 5)D | holds | none |
| 4.16(d) | d = 1, d = −1 | minus charge with 4.15(b): d·r + ε + 16F + (d + 5)D; 16F + 6D ≤ 22F; 16F + 4D ≤ 20F; both ≤ G·fee(vol(K × I)) | holds, G ≥ 22 | none |
| 4.17(c), (d) | r = 0; r = B | r = 0: 0 ≤ gain; general: r·spark − q ≤ gain + 16rF + 5rD ≤ gain + 21rF; Σ_v wt(v)·21·B·F ≤ 21·l²·F ≤ G·F ≤ purse | holds; gap(r∗A) ≤ gain(A) for r ≥ 0 is the design's §4.10(b) | none |
| 4.18(c) | bookkeeping | first: spark + m·rate + 2D + μ₁ + 2D + μ₂ + μ₃ + D = ω; second: ω − wr(b) + we(b) + D; third: + 2 vol I + 4D, total spark + dues + μ₁ + μ₂ + μ₃ − wr(b) + we(b) + 10D; identities left χ = left d₃ + left d₁, right χ = d₄ − d₂ | holds; joint move matches SimultaneousFeasibilityOfPricesPartIII §1.3(a) with b = −1, c = vol I, ε = 2D | none |
| 4.19(a), (c) | constants | 10D + 16F ≤ 26F; we(b) + 26F ≤ G(we(a) + we(b) + we(k) + we(i) + fee(vol(K × I))) for G ≥ 26; peel gives cold_V(Γ) + proj_W(b) ≤ cold_V(Γ ⊔ proj) | Execution of SimultaneousFeasibilityOfPrices §3.12(c) met term by term | none |
| 5.20 | ht(y) = 0, 1 | spent of the empty state = ht(y); hypotheses of peel, produce (n ≥ 2, vol ≤ M, no hero, n + 2 copies) and execute (vol ≤ H/4, (a ⊔ (k ⊔ i)) ⊔ b) equal those of the design's §3.12(e); the library's `Ready.bank` is `Nonempty (P.Bank D.extra)` from `D.Ready` alone | as stated | none (N01 on the wording of the Check) |
| Needs against use | each route's own-section citations | 3.12 lists 3.9 and 3.10 and 4.18 lists 4.15 without a direct citation; all others are cited in the route; no section cites a later one except the two Check-only cases the Dependencies name | no forward reference, no cycle | none |

## Verified sound

- Read: `Suggested.lean` whole (0 declarations) and the README whole: 20 sections, 66 lettered clauses, the API bullets of 3.6, 3.7 and 4.18, 26 Checks (all recomputed or re-derived above; none false, none vacuous), 9 Examples, the comparison with the manuscript, the consumers, scope and supplier contracts.
- Locators: 16 of 16 into OAI26TSF verified against the text with the page read from the running head or the page position (Definition 8.3 p. 168; Theorem 9.9 p. 238; the three passages of p. 240 and the one of p. 241; Section 9.3 from p. 242; Definition 9.20 with (9.1) p. 246; Definition 9.24 p. 249 with its depth table; the two passages of p. 251; p. 252; the two of p. 254, with the forward rule at offset −1; p. 255). 188 of 188 declaration names of the Locators lines exist in the file each line names (29 files of OAI26lib at commit 25d68c0, checked by a script over the cached files); `Ready.bank`, `dpi`, `moving`, `public_add`, the armed split's `cut`, `dues`, `deck`, `spark`, `purse`, `Stage.serial` and `Loaded` were opened and agree with 5.20, 2.4(a), 3.10(b), 3.12(c) and 4.13.
- Sibling citations checked: 26 rows on Needs lines (table above); 17 sections of the two board designs; SimultaneousFeasibilityOfPricesPartII §5.17 (the inventory theorem) at its open head; the section PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding at its open head; the consumer sentence on SimultaneousArithmeticRealizationPartIV (its 1.1(d) applies 2.4(c) with τ = start(s ∪ t), A = roots(t, 0), as the README says).
- Ownership against open work, checked in the open pull requests whose files I was given and in the two board designs: the four trace-level statements this roadmap owns (2.4(a), 2.4(c), 3.12(c), 4.18(a)) are stated nowhere else; the data processing of SimultaneousFeasibilityOfPrices §2.10(e) is a statement on tables under LocalCore, another carrier; the triangle for trace prices is owned by SimultaneousFeasibilityOfPricesPartIII §4.13(c) and is cited, not restated; 3.12(a) and 4.15(a) are said by the README itself to be corollaries of SimultaneousFeasibilityOfPricesPartIII §§5.14(a) and 4.13(a), and are filed statements.
- Policy: the pull request changes only this package's folder; no supplier addition (`additions.json` is empty) and none needed; no gap wording; no pull-request number, process word, machine path or line-of-extraction locator in the README or the Lean file; no `lemma`, no `set_option`, no sorry'd data; every section has a locator and a Needs line.
- Filed text: 21 sections compared (board issue 41543, §§1–21 with its Scope, statuses, "Owned elsewhere" and Notation paragraphs); departures: none. §3(a) is carried as the citation of SimultaneousFeasibilityOfPrices §5.18(f); §4(a) stays a target beside the added 2.4(c); citations follow the texts to their present ids; every status is as filed.

## Not verifiable

- "Proved in the collection's Lean development" rests on the declarations having closed terms in the files read as text; nothing was built.
- 2.4(c) has no formal counterpart; its route was checked by hand against the rules of the design of ActivationOfProjectedProducts, which is not a final text.
- SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts were read as designs on the board; their section ids can change before they are roadmaps.
- SimultaneousArithmeticRealizationPartV has only a filed target; that it applies 5.20 to the trip of a play was checked only against what SimultaneousFeasibilityOfPricesPartII and SimultaneousArithmeticRealizationPartIV say of it.
- No elaboration was run in this pass; the file has no declaration, and the repair report records that it elaborates.

## Source issues

- none

## For the human reviewers

- Two suppliers, SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts, are designs on the board, in no merge order and no roadmap pull request; the README cites 17 of their sections in its Dependencies and cannot be read against main before both exist there.
- Licence: both sources are in the repository openai/math under Apache-2.0 with an unfilled copyright line, machine-written and unrefereed (`packages/SimultaneousFeasibilityOfPricesPartIV/sources.toml`); `Suggested.lean` reuses nothing of the library.
- Arrangement: each of the 20 sections restates one to five modules of the library's IPC folder (3.8 and Tile.lean; 4.18 and Tab, Trio, Match, Recoup, Hybrid); the five layers and the numbering are those of the filed text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "37807832eb2f2c5de6c4e118e80bf0d9871e2077", "job": "RT-SimultaneousFeasibilityOfPricesPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
