<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46134#issuecomment-8092066540 -->
Red team round 2 pass a (claude) of c30b01f

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (11 of OAI26TSF at its locators; 5 of OAI26lib: three docstrings and the statements of finite_peel and Cube.absurd in FW/Stencil.lean), none shared beyond a run of five words ("abelian category with a faithful"); largest share OAI26lib, on all 30 Locators lines (OAI26TSF on 9); contents compared with the library's file list as the References give it and with OAI26TSF §§11.3 and 12.4: the layers are not the library's folders (Geo spreads over Layers 1, 3, 4 and 5), the order is the one the *Needs:* lines force, and the division into sections is the filed text's: independent. The library's own directory listing was not read (reported to the human reviewers).

**Research link:** the cube obstruction and the one-bit step are the finite design behind the veto planned as ObstructionToMixingPartIII, the collection's counterpart of Theorem 12.9 (obstruction to mixing) of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026, not refereed), whose formal assemblies aim at finiteness of Ш; README Summary and OAI26TSF §12.4.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines are declarations of openai/math (FW/Stencil.lean opened; the Geo files read in round 1); no refereed source states one. Field: mathematics. The source's author matches no author of the pull request.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and three format notes, none blocking. The one finding of round 1 (the capacity bounds of the filed section 2, board issue 41706) is repaired, and so is every small correction of that round but one, which the repair disputed with a reason that holds. No repair introduced an error. The full pass was run again: the seven Lean statements are true as typed, every numbered statement of Layers 0–5 was recomputed with the values in the tables below, every supplier section was opened again, and no stated result was found false or unsupported.

## Earlier findings at this head

| round 1 remark | state | witness at this head |
| --- | --- | --- |
| pass a F01 and pass b F01 (P2): the filed capacity bounds are not carried | repaired | 1.2 opens "The capacities satisfy w ≤ full_i ≤ spec for every hue i, and full_i ≤ marker for every non-fog hue i"; its route has "w ≤ 47w ≤ n^20·w = marker ≤ spec, since 47 ≤ n^20 for n ≥ 2^40"; its Locators name full_lo, full_hi, full_mark. Recomputed: n^100 ≤ 47·n^100 ≤ n^120 ≤ n^140 as n^20 ≥ 2^800; at fog n^140 > n^120, so the restriction to non-fog hues is needed. The five routes that use the bounds (1.3(c), 1.5(c), 2.10(a), 3.13(c), 5.24) now point to 1.2 |
| pass a C01, pass b C03: two definitions serve no theorem | repaired | `RegisterTurn.extraSize` and `OneBitRise.extraDepth` are gone from `Suggested.lean` and from the "Lean:" line of 3.16; no remaining declaration mentions them; every remaining definition is reached from one of the seven theorems (traced below) |
| pass a C02, pass b C06: Theorem 12.9 described as a statement on exact lengths | repaired | Scope and ownership, last paragraph: the lemma "is a statement about exact lengths in ℚ-linear abelian categories", the theorem "a rule giving internal boxes, a mass unit and primitive stacks, under which some graph violates the graph inequality". Read again at OAI26TSF line 16847 (p. 338) and line 16908 (p. 340); OAI26TSF line 17356 derives the theorem from the lemma, as the new sentence says |
| pass a C03, pass b C01: section numbers of SimultaneousArithmeticRealization | repaired | 0.28 and Scope now read "that SimultaneousArithmeticRealization plans", without ids; the Conventions item on homonyms gives no id |
| pass a N01: docstring of `GlyphTriple.IsOrthogonal` | repaired | "agree at no coordinate or at exactly two" |
| pass b C02: the letters s, e, d | repaired | Conventions: "In every estimate, d is n^200 and a power of s is a power of exp(−n^40) … The letter s also names a shape, a board or a scene, and e …". Checked against every power of s in the text (s^300, s^350, s^450, s^500, s^80000, s^90000, s^(−100000)): all are the stage's s. The letter n is in the same position and is not covered (N02) |
| pass b C04: index set of the existential in 1.7(a) | repaired | "for b in a finite set B, freq(∃b ∈ B, P_b) ≤ Σ_(b∈B) freq(P_b)" |
| pass b C05: four *Needs:* lines omit a used section | repaired for the four; the same omission remains in two other sections | 1.6, 3.13, 3.17, 4.21 and the further lines the repair found now list the sections; 3.18 and 4.22 still use h, u and t of 3.13 without listing it (C02) |
| pass b C07: the first Check of 2.30 | disputed by the repair; the reason holds | The Check computes the first block column (I, F₀, F₁F₀) of this section's own T(n, f)⁻¹ and fixes advance(2, f, 2) = F₁F₀ = [[0, 0], [0, 1]] against F₀F₁ = [[1, 0], [0, 0]] (recomputed). It is true and it tells 2.30's map from the transposed one. Not raised again |
| pass b N01: §11.3.1 begins on p. 316 | partly repaired | References reads "§11.3.1 (pp. 316–317)"; the manifest's locator still reads "(p. 317)" (N01) |
| pass b N02: docstring of `MixingStage.half` | repaired | "A natural number between `1` and `L`." |
| pass b N03: `Int.card_Icc` | repaired | route of 1.7(c), its *Needs:* line and the Mathlib contracts name it; at the pin `Int.card_Icc : #(Icc a b) = (b + 1 - a).toNat` (Mathlib/Data/Int/Interval.lean), which is the count the route gives it |

No repair made a stated result false: the sentences the repair added were recomputed in the row of 1.2 above and in the tables below.

## C01 — The Downstream paragraph says that three named roadmaps take the goal of the third part as a hypothesis; none of the three states such a hypothesis

In "Downstream consumers", the entry on ObstructionToMixingPartIII ends "ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness take the goal as a hypothesis" (line 924). A reader who opens those roadmaps to see the hypothesis finds none. TateShafarevichFiniteness, on main, takes a bound on periods as a predicate; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, at their open heads, state their results from inputs of their own. In all three a search for expanding nets, stocks, the veto and the obstruction to mixing finds nothing. The Summary (line 3) says the accurate thing: it is the collection's formal assemblies that take the conclusion as a hypothesis, and the filed text (Scope, board issue 41706) says only that "other roadmaps take the goal as a hypothesis", naming none.

The smallest change: end the entry as the Summary does, "The collection's formal assemblies toward the results of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness take the goal as a hypothesis."

## C02 — Sections 3.18 and 4.22 use h, u and t of 3.13 and do not list 3.13

3.18(a) is stated with h and u ("|shift(σ)_i| + zone/2 ≤ h/2", "field/2 ≤ (1 − cut)·u/2", line 648) and its route uses h + u = 1; the route of 4.22(b) uses "T ≤ u/span" and "t ≥ 1/(100d)" (line 769). Both *Needs:* lines (lines 659 and 773) and the two Dependencies sentences reach 3.13 only through 3.14. This is the omission round 1 found in four other sections; the repair's search went by the names of notions and these three are single letters. The order is not affected and no cycle arises. Add 3.13 to the two lines and to the Dependencies sentences of Layers 3 and 4.

## C03 — ObstructionToMixingPartII and ObstructionToMixingPartIII are spoken of as existing texts

Scope and ownership says that the recipes, the realisation and the veto "are ObstructionToMixingPartIII's" and panel activation and stakes "are ObstructionToMixingPartII's" (line 951), and the Downstream entries say each "builds on" listed clauses (lines 923–924). Both parts have a filed target on the board and no design, package or pull request, so no text carries those sections yet. The filed targets do cite the clauses listed (checked: the second part's filed text cites this part's §§1(a), 1(c), 3(c), 6(a), 6(c), 7(a), 7(b), 13(a), 18(a), 19(a), 20(a), 21(a), 26(c), 26(d), 27(c), among others; the third part's cites §§12(c), 17(c), 19(a), 21(a)–(c), 22(c), 26(c), 27(c)), so the lists are right as plans. Say "planned" where the text now says "are … 's" and "builds on", as was done for SimultaneousArithmeticRealization in 0.28.

## N01 — The manifest still gives p. 317 for §11.3.1

`sources.toml`, the locator of OAI26TSF: "§11.3.1 (p. 317)", where the References now read "(pp. 316–317)". The heading is on p. 316 (OAI26TSF line 15770) and the sentence cited on p. 317 (OAI26TSF line 15776).

## N02 — The letter n names the stage's natural and, in 0.29, 1.7, 2.30 and 4.19–4.21, something else

The Conventions fix n as the stage's natural, and 3.15 and 2.9 use it so (pack = n^130, [★(n^130)]). In 4.19–4.21 n is the grid size ("Call n fine if n ≥ s^(−450)"), and the route of 4.20(a) writes log(bypass·n^d) with that n beside N^40 for the stage. Each use is introduced where it stands; a clause in the Conventions sentence on letters, like the one on s and e, would save the reader the check.

## N03 — 2.12(a) is stated for subobjects of V and applied in (d) to subobjects of Book V

In the route of (d) (line 456), D = pages(S), X_x = encode(x)(P_x) and Y_x = decode(x)⁻¹(Q_x) are subobjects of Book V. (a) holds for every object, so nothing is wrong; "(a) for the object Book V" would say it.

## The adversarial pass: the stated theorems

`Suggested.lean` has no `variable` and no `include`; its only `open` is one `open Classical in`. Every binder stands in the declaration's own signature. The elaborated types of the seven theorems were read beside the README statements (same hypotheses, same constants); no Lean was run in this pass.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.29, `packing_by_relative_rank` | n = 0; n = 1; three lines of K² with Y = 0; the chain valued in ℤ × ℤ; e < 0; a lattice that is not modular (the pentagon with values 0, 1, 1, 1, 2) | n = 0: 0 ≤ v(D) − v(⊥), which is `hmono`; n = 1: r ≤ v(X) − v(X ⊓ Y) ≤ v(D) − v(⊥); lines: 3 − 3·1 = 0 ≤ 2, 3·(1 − 3) = −6 ≤ 2, and 3 ≤ 2 false without the e-term; chain: (1, −1) ≤ (1, 0); at n = 1, e = −1, r = v(D) − v(⊥) the second form would read r + 1 ≤ r, so `he` is needed; the step rel(a ⊔ b, c) = rel(a, b ⊔ c) + rel(b, c) is (v(a⊔b⊔c) − v(b⊔c)) + (v(b⊔c) − v(c)), and the triangle inequality is §2.1(d) of the rank roadmap, proved there from (V1) and (V2) alone; Σ_(j<n) (r − j·e) = n·r − C(n, 2)·e | true as typed | none |
| 1.3(d), `CountShape.IsMove.dial_reciprocity` | symbolic in a = P(e) − 1, b = B(e) − 1, Q = q(s_i), q = q(k); the witness (21/10, 19/10, 3/2, 5/4); k = 0; k > 0 | (a + Qq)(b + 1/Q) − q(a + Q)(b + 1/(Qq)) = (q − 1)(1 − ab); witness: 0.25·(1 − 1.1·0.9) = 1/400; k = 0: `IsMove` gives equal counts, so t = s and both sides are 0; k > 0: s_i < full_i, the full non-fog hue of s is another hue, so the condition of `eraseAt` holds and the count at i becomes 0 | true as typed | none |
| 1.5(a), `CountShape.IsMove.price_ratio_eq` | k = 0; the signs at N = 2^40; a zero denominator | 1 − tax = P(s)/P(t), 1 − toll = q(k)·P(s)·B(t)/(P(t)·B(s)), q(k)^d = 2^k, lanes(t) = 2^k·lanes(s) since bits ≥ 0; P, B ∈ [3/2, 5/2], so price(s) > 0 and the quotient is not the junk value; toll ≥ 0 from defect ≥ 0 (1.4(c)), toll ≤ 1 as 1 − toll > 0; tax ∈ [0, 1) as P(t) ≥ P(s) > 0 | true as typed | none |
| 1.6(c), `CountShape.fog_drop` | terminal counts; n_mark = 0; n_red = n_blue = 0 with n_mark = marker | the identity behind 1.4(b): defect = bias + (dx·dy − x_r·y_r − x_b·y_b) + dx·y_m + dy·x_m, with bias − pair's first term = N^(−186); the three brackets: ≤ 6650·N^(−200), and twice log 2·N^(−189) + (log 2)²·N^(−259); the term N^(−186) costs log 2·N^140·N^(−186)/4 = 0.17·N^(−46) in the loss; d·N^(−245) = N^(−45); N^(−44) + N^(−57) ≤ N^(−43); count 48, 1, 0 (in ℝ, as `countRatio` casts before subtracting) | true as typed | none |
| 3.17(c), `OneBitRise.assign_tail_injective` | each turn; T = 0; the clip min(·, T − 1); K = 7, T = 9, width 4 | take (2g + a mod 2, ⌊a/2⌋), keep (g, a), emit (⌊g/2⌋, 2a + g mod 2) each determine (a, g); target = K·(u/t)·(1 + t)/h ≥ (10/11)·K, so T ≥ 1 and `yCount - 1` does not truncate; ticket < K·width = T·divby, so the clip is never active on live states; equal stamps put two tickets in one interval of length rate·W ≤ ⌈rate·W⌉, equal digits make them congruent mod ⌈rate·W⌉; main register stays below width in each turn (2g + 1 < 2·buckets; g < buckets; ⌊g/2⌋ < ⌊(buckets + 1)/2⌋) | true as typed | none |
| 3.17(c), `OneBitRise.ncard_tails_le` | rate ≥ 1; rate ≤ 1; bypass = 0 | rate ≥ 1 (no take): capacity(i + 1) ≤ (buckets + 1)·depth ≤ (t/u)·capacity(i), with no additive term, so capacity(i) ≤ A·bypass·(t/u)^i; rate ≤ 1 (no emit): capacity(i + 1) ≤ buckets·(depth + 1) ≤ g·capacity(i) + 4A with g ≤ min(1, t/u), which gives the stated bound by induction; the two regimes must not be mixed, since (t/u)·4iA ≤ 4(i + 1)A fails for i·(t/u − 1) > 1, and the route does not mix them; bypass·(t/u)^d ≤ 2·10^5·2^(bit − cat) ≤ s^90000·I; bypass = 0 gives the empty set and 0 ≤ s^80000·I | true as typed | none |
| 5.26(d), (e), `TapeMedium.card_lanes` | blank; a step keeping i pending; a step filling i; whether the structure is inhabited | #Lanes(s)/#Tape = Π over pending i of 2^(cat + n_i)/2^(cat + full_i), so #Lanes(s) = 2^(Σ n_i − w + 4cat); x ↦ (wipe(a, x), read(a, x)) has inverse (y, k) ↦ write(a, k, y) by the four fields on one block; a hue just filled asks read < rank, which is `read_lt`; `HueCompat` is symmetric (checked on the 16 pairs of hues), so both interference fields apply to each ordered pair; the tape space of 5.25 has 2^(4cat)·2^(48w)·2^(marker − w)·2^spec = lanes(blank) points, so a medium exists | true as typed | none |

## The declarations of Suggested.lean

80 declarations, all in `namespace TauCetiRoadmap.ObstructionToMixing`, no section variable, no instance in scope beyond those in each signature.

| layer | declarations | variable and instance context | compared with the README | result |
| --- | --- | --- | --- | --- |
| 0 | `packing_by_relative_rank` | `{L Γ ι : Type*} [Lattice L] [OrderBot L] [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ] [Fintype ι]`; (V1), (V2) as hypotheses | 0.29: same generality; n(n − 1)/2 written `choose 2`; natural multiples by `•` | agrees |
| 1 | `MixingStage` (9 fields), `.realN`, `.bigA`, `.dim`, `.wUnit`, `.markCap`, `.fogCap`, `.catWidth`, `.sEnv` | `(p : MixingStage)` | 1.1: 2^40 ≤ n, n = 2^k, (n^500)^10000 ≤ L ≤ e^n, 1 ≤ half ≤ L; exponents 500, 200, 100, 120, 140, 90; s = exp(−N^40) | agrees |
| 1 | `MixingHue`, `MixingStage.capacity`, `CountShape` (3 fields), `.bitCount`, `.IsMove`, `.eraseAt` | `{p : MixingStage}`; `open Classical in` for `eraseAt` | 1.2: w, 47w, marker, spec; the zero count is no shape; erase_red at the base returns the base (the `else` branch) | agrees |
| 1 | `MixingStage.chipLen`, `.pathLen`, `.qFactor`, `.xRise`, `.yFall`, `.xOffset`, `.biasTerm`, `.yOffset`, `CountShape.dialP`, `.dialB`, `.defectOf`, `CountShape.IsMove.dial_reciprocity` | `(p)` or `{p}` | 1.3: q(d) = 2, x(d) = 1, y(d) = 1/2; ox, bias with 1/N^186, oy; signs of P and B | agrees |
| 1 | `CountShape.laneCount`, `.priceOf`, `.tollOf`, `.taxOf`, `CountShape.IsMove.price_ratio_eq`, `MixingStage.clearShape`, `.unitPrice`, `.signalLevel`, `CountShape.countRatio`, `CountShape.fog_drop` | `{p}` | 1.5, 1.6: exponents d and d + 8; toll over P(t)·B(s); count in ℝ | agrees |
| 2 | `GlyphTriple`, `.agreement`, `.IsOrthogonal`, `HueCompat`, `GlyphBoard` (4 fields) | none | 2.8: `default` of `Fin 16 × Fin 16 × Fin 16` is (0, 0, 0); 3375, 675, 45, 1 glyphs at cross 0, 1, 2, 3; Compat on the 16 pairs of hues | agrees |
| 3 | `MixingStage.laneWidth`, `OneBitRise` (4 fields), `.bitIdx`, `.relRise`, `.relFall`, `.palette`, `MixingStage.zCount`, `.bandFactor`, `OneBitRise.ySpan`, `.yCount`, `.rateOf`, `.bypassCount` | `{p} (r : OneBitRise p)` | 3.13, 3.14: span = t·band·(1 − u)/K/(1 + t); T = ⌊band·u/span⌋; bypass a quotient of two powers of two | agrees |
| 3 | `RegisterTurn`, `OneBitRise.bucketCount`, `.turnAt`, `RegisterTurn.mainSize`, `OneBitRise.mainWidth`, `.modeAt`, `RegisterTurn.nextMain`, `.nextExtra`, `.regPair`, `OneBitRise.ticketOf`, `.sendOf`, `.digitOf`, `.regStep`, `.regAt`, `.assignTile`, `.tailOf`, `.assign_tail_injective`, `.ncard_tails_le` | `{p} (r)`; tile indices `Fin p.dim → Fin p.zCount`, so k < K is in the type | 3.16, 3.17: argument order of pair(τ, a, g) and of step; reg(a, j, 0) = (0, a); j_i = 0 for i ≥ d | agrees |
| 5 | `HueBlock`, `MixingStage.blockRank`, `GlyphBoard.blockAt`, `MixingStage.blankBoard`, `TapeMedium` (10 fields), `TapeMedium.IsOn`, `TapeMedium.card_lanes` | `(M : TapeMedium p)`; `Fintype M.Tape` a field made an instance | 5.24–5.26: rank 2^(cat + full_i); the six axioms; On over pending hues | agrees |

Every definition is reached from a theorem: the dials and offsets from `dial_reciprocity`; lanes, price, toll, tax, clear, unit, signal and count from `price_ratio_eq` and `fog_drop`; the rise, the boxes, the coder and the registers from the two statements of 3.17(c) (`sEnv` and `palette` through the count); glyphs, boards, blocks, the blank board and the medium from `card_lanes`.

## The adversarial pass: the README statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.28(a)–(e), Checks | a < 0; x = 0; (a, y, x) = (1, 1, 1/2) and (1, 1, 0); empty sum; n = 0 | Close(a, x, y) with a < 0 forces x = y = 0 (x ≤ e^(2a)·x); e^(1/2) = 1.649 ≤ 2; (1 + a)(1 − a/2) = 1 + a/2 − a²/2 ≥ 1 on [0, 1]; e/2 = 1.359 ≥ 1; d²s = 10^6·10^(−6) = 1, s^(−1000) = 10^6000, εM^10 = 1 | true | none |
| 1.1(a)–(c), Checks | n = 2^40 with L = A^10000; L = N | log(10^5·N^40) = 11.51 + 1109.04 = 1120.55; log(N^90·log 2) = 2495.33 − 0.37 = 2494.96; log L = 1.386·10^8 ≤ N = 1.1·10^12, so the least stage exists; log(10^5·log L) = 30.26; at L = N, N^200·log 2 ≤ N fails | true | none |
| 1.2 | each hue; base; zero count; erase at the only full hue | n^100 ≤ 47·n^100 ≤ n^120 ≤ n^140; bits(base) = 0; erase_red(base) = base | true | none |
| 1.3(a)–(c), Checks | k = d; spec; base | x(k + l) = (q(k) − 1) + q(k)(q(l) − 1); x − y = x(1 − 1/q) = xy; path(spec) = log 2·N^(−60); bias = 2(log 2)²·N^(−180) + N^(−186) ≤ 10·log 2·N^(−110); path(spec)² = (log 2)²·N^(−120) ≤ path(cat); P(base) − 2 = 20·path(cat) + (x(w) − path(w)) | true | none |
| 1.4(a)–(c), Checks | n_red = n_blue = 0 with n_mark = marker; terminal counts | pair = 0; pair = 96·(log 2)²·N^(−180) = 46.1·N^(−180); (c): 2000·N^(−180) + (1 + 2)·log 2·N^(−60)·1000·N^(−80) = 2000·N^(−180) + 3000·log 2·N^(−140) | true | none |
| 1.5(b)–(c), Checks | k = 0; 1 − n·a < 0 in Bernoulli; a = 1/1000, n = 100 | if 1 − n·a < 0 then 1 − n·a − m·b < 0 ≤ the product, so the upper bound holds without a sign condition; 2·log 2/2.25 = 0.616; 8·1.01·2·log 2/1.5 = 7.47; 2000·2·log 2/2.25 = 1232.3; 1 − 0.999^100 = 0.0952 | true | none |
| 1.6(a)–(b), Checks | base; n_mark = 0 | 2·q(4cat) ≤ 2 + 16·path(cat) ≤ 2 + 20·path(cat) ≤ P(base); 2·(5/2)^8 = 3051.8 ≤ 10^5; both sides of (b) equal ((log 2)³/2)(N^(−40) + (n_red + n_blue − w)·n_mark·N^(−260)) | true | none |
| 1.7(a)–(c), Checks | empty type; ι empty; an empty factor; n = 0; n = 3, l = −5/2, u = 1/2; m = 0 | 0 + 0 ≠ 1 on the empty type; empty product 1 = 1; an empty α_i gives 0 = 0; n = 0 forces u − l < 1 and the count 0 ≥ u − l − 1; one index against u − l − 1 = 2; l = (x − ρ/2 + w/2)·n/w − 1/2 ≥ −1/2 and u ≤ n − 1/2; (1 + η)(1 − η/2) ≥ 1 on [0, 1]; m = 0: frequency 1 = (ρ/w)^0 | true | none |
| 2.8(a)–(c), Checks | one(i, a), pair(i, a, j, b) as shapes and boards | each has a full non-fog hue; their pending hues are i (and j) and fog, compatible by the fog clause and by hypothesis; 15³ = 3375, 3·15² = 675, 3·15 = 45, 1; 1 + 47 = 48, 1 + (−1)(1) = 0 | true | none |
| 2.9 (definition), Checks | V = 0; G = ⊥ | 48·signal ≤ 2·signal/pop, so pop ≤ 1/24; at ⊥ moderate means finite (the Check of §1.2 of the second length-category roadmap), against 1 ≺ ★N | the intended object | none |
| 2.10(a)–(e), Checks | i not pending; I one point; the hypotheses of §5.20(b), (c) for each use | pop^141·signal/pop^200 = signal/pop^59; 2·signal·pop² + δ ≤ signal·pop³; the first square is §5.20(b) with a_k = edge(push(s, i, k), j), its hypothesis the square of (a) at push(s, i, k); the tosses satisfy g∘ride = ride∘toss(i, 0) with g = toss(i, ★full_blue); signal/pop^200 + signal/pop^127 ≤ signal/pop^120; §5.20(c), third bound, gives res(★w)·p = pop^100·signal/pop^120 = signal/pop^20 | true | none |
| 2.11(a)–(e), Checks | the four boards of (e); the upper bound of (c) step by step | loss along fog within signal·count ± 2δ, drop within [−2δ, +3δ]; dim A_i ≤ dim K_i ≤ dim(X ⊓ K_i) + δ ≤ dim pull_i + δ; dim(A_i ⊔ A_j) ≥ dim(pull_i ⊔ pull_j) − 6δ; so dim(A_i ⊓ A_j) ≤ dim(pull_i ⊓ pull_j) + 2δ + 6δ; (d): 3δ + δ + 8δ = 12δ; (signal − 8δ) − 12δ and (signal + 3δ) − (signal − 8δ) = 11δ | true | none |
| 2.12(a)–(d), Checks | cross 0, 1, 2, 3; id + id = 0; V = 0; σ − 45076·δ < 0 | coefficient cross − 1 = −1, 0, 1, 2, and ±id maps a subobject onto itself, so the orthogonal off-diagonal terms equal D(P_y, Q_x); 49 slots give dim pages(S) = 49·dim S; 4096·11 = 45056, 45056 + 20 = 45076, 4096·45076 + 147 = 184631443, 4096 − 49·48 = 1744; 184631443/1744 = 105866.65; at V = 0 the hypotheses give σ ≤ 20δ, consistent | true | N03 |
| 2.30(a)–(b), Checks | n = 0; n = 2 with the two matrices; two elements of Span of one value | the block (i, j) of T vanishes unless j is i or the element of value w(i) − 1, and distinct elements of Span have distinct values, so §5.19(d) applies with the score w; F₁F₀ = [[0, 0], [0, 1]] | true | none |
| 3.13(a)–(c), Checks | bounds of 1.3 | log 2/2.5 = 0.277, 1.01·2·log 2/1.5 = 0.934, (log 2/2)/(1.01·2.5) = 0.137, log 2/1.5 = 0.462; t/u = q(bit)²·q(1)·B/P ∈ [3/5, 1.031]; 48w + marker + spec + 4cat ≤ d | true | none |
| 3.14(a)–(b), Checks | T = 0 excluded | 2d·cut = 2·N^200·A^(−200); target ≥ (10/11)K; 2K/target² ≤ 2.42/K; (t/u)(t + u)/(1 + t) ≥ 0.6·0.02/1.01/d = 0.0119/d; band·u − field = (target − T)·span < span | true | none |
| 3.15, Check | floors | β ≥ 1/4 − A^(−40); (8·A^(−40))-closeness of β and α from α ≥ 1/4; A^(−38) + N^(−138) ≤ n^(−130) as A^(−38) = N^(−19000) | true | none |
| 3.16(a)–(d), Checks | K = 7, T = 9, width 4 with floor and ceiling; each turn at the ends of [A, 4A] | take: 2·buckets ∈ [1.1A, 2A); emit: ⌊(buckets + 1)/2⌋ ∈ [2A, 2.2A + 1]; buckets + 1 < rate·W + 2 ≤ (t/u)·W − 3W/A + 2 ≤ (t/u)·W − 1; rate·send − k ∈ (σ/W − rate, σ/W]; floor: tickets 0 and 3 share stamp ⌊3/(28/9)⌋ = 0 and digit 0 | true | none |
| 3.17(a)–(b), Checks | rate ≤ 1; rate ≥ 1 | no emit: the extra register is halved or kept, independent of j; no take: the next main register ignores the bit | true | none |
| 3.18(a)–(d), Checks | T = K; the clip in send | cut/10 ≤ cut·h/2 as h ≥ 1/5; (h/2 − row/2) + (field/2 − span/2) + side/2 = h/2 + field/2 − span; send is a minimum of two monotone functions of k, so (b) holds without m < width; (τ + 1/2)·rate − k − 1/2 = (rate·τ − k) + (rate − 1)/2, of size ≤ 2.23; span + 4·field/K ≤ 500/(dK) | true | C02 |
| 4.19(a)–(b), Checks | exponents | d·s^350 ≤ s^300 from d²s ≤ 1; side ≥ 1/(4.04·K); side/2 + A^(−495) ≤ swing·A^(−250)/2 = A^(−450)/10; A^(−240)·swing/band ≥ A^(−500) = 1/K; A^(−1000) ≤ A^(−240)·side/swing; (K·swing/band)^d·(side/swing)^d = (h/(1 + t))^d = α | true | none |
| 4.20(a)–(b), Checks | the hypothesis of the sampling theorem; an uncovered point | 10^4·d·N^40 = 10^4·N^240 ≤ A^47 = N^23500; 2kε² = 2·A^306; A^(−40) − A^(−47) − A^(−185) ≥ A^(−44); 2·A^(−185)/A^(−44) = 2·A^(−141) ≤ A^(−130) | true | none |
| 4.21(a)–(c), Checks | faces; probes 0 and 1 | 2·A^400·N^200·4A·A^500 = 8·A^901·N^200 with N^200 = A^(2/5); 2·A^(−4000) + s^450 ≤ A^(−2000); 1 + 1/precision < 4 | true | none |
| 4.22(a)–(d), Checks | (b) both parts; the induction of (c) | for τ < v_m, y_m − ysep(τ) ≥ span − (1 − margin)·span/2 − span/2 = gap, and ≤ −gap for τ ≥ v_m, so each coordinate of yScore(v) − yScore(v′) is ≥ 0 and coordinate i is ≥ volume(i)·gap; the later coordinates of the z-scores differ by at most 8·T·s^500·volume(i), below the 2d·T·s^500·volume(i) the route bounds as d ≥ 4; in (c), \|z_i − cz(σ, j)_i\| ≤ (1 − margin)(side + span)/2 < row/2 | true | C02 |
| 5.23(a)–(b), Checks | 𝔽₂² with P(a, b) = (a, 0); X = ℤ; ι empty | P(x − P′x + g) = Px − PP′x + PP′g = Px; masses 2·2 = 4; 0·1 = 0 = Nat.card ℤ; `Nat.card_pi` gives 1 = m^0 | true | none |
| 5.24, 5.25, Checks | N = 2^40; the four hues | (N^140 + 1)^4·2^48 ≤ 2^52·N^560; 4·5601 + 48 = 22452 ≤ 40000; masses 2^(cat + w), 2^(cat + 47w), 2^cat·2^w·2^(marker − w), 2^(cat + spec); red(g)∘red(g) = 3·red(g) = red(g) | true | none |
| 5.26(a)–(e), 5.27(a)–(d), Checks | an abstract medium; both directions of 5.27(a) | y = write(a, read(a, y), wipe(a, x)) and read(a, y) = read(a, z) from z = write(b, read(b, z), y); bits ≥ s_i + full_j − w ≥ s_i, so lanes(s)/I is a power of two | true | none |

## Supplier citations

HyperfiniteLengthCategories and its Parts II and III were read as the accepted designs on the board (`packages/<Name>/design/README.md`), the only texts they have; ContinuousRankLatticesAndFiltrationsPartIII and ActivationOfProjectedProductsPartII at their open heads; SieveMethodsAndPrimePatterns and ApproximateNashEquilibria on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.29 | HyperfiniteLengthCategoriesPartIII 0.21 | yes, accepted design on the board | yes | §§2.1–2.3 of the rank roadmap read in a linearly ordered abelian group |
| 0.29 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes, open head 941929c | yes | (b), (d), (e) for an isotone valuation on a lattice, no modularity asked |
| 1.7 | SieveMethodsAndPrimePatterns §0.11a | yes, main | yes | Davenport's estimate for n ≥ 1, H ≥ 1: at n = H = 1 the error is at most V₀ = 1 |
| 1.7 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head 63c359e | yes | the same knots, with bound, cover, gap and the strict/non-strict uniqueness |
| 2.9 | HyperfiniteLengthCategories 2.4 | yes, accepted design on the board | yes | internal types, standard internal types |
| 2.9 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer (a)–(d), the quotation ★ (e) |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps, internal finiteness, [n] with its value map (c) |
| 2.9 | HyperfiniteLengthCategories 3.7 | yes, accepted design on the board | yes | ℕˢ, ℝˢ with their arithmetic |
| 2.9 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | spaces, plots, legal elements; proofs are legal (c) |
| 2.9 | HyperfiniteLengthCategories 4.10 | yes, accepted design on the board | yes | legality on internal types |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes, accepted design on the board | yes | closure rules; cases on a legal condition (b) |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | ≼, ≺; Conventions: 1 ≺ x means x infinite |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | scales, moderate elements closed under products (d); Check: at ⊥ moderate is finite |
| 2.9 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | R_G (a); res, 0 off the moderate elements, monotone on them (b) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, accepted design on the board | yes | signatures; Π, eval, single legal in the arity (b) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, accepted design on the board | yes | length categories at a scale |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | subobjects, dim strictly increasing and modular, dim ⊥ = 0 (b)–(c) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps coded by graphs (a); f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | injective iff kernel ⊥, dim f(U) = dim U (a); inverse of a bijective map (b); the ring End V (c) |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer (a)–(d), the quotation ★ (e) |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | spaces, plots, legal elements; proofs are legal (c) |
| 2.10 | HyperfiniteLengthCategories 4.10 | yes, accepted design on the board | yes | legality on internal types |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes, accepted design on the board | yes | closure rules; cases on a legal condition (b) |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | R_G (a); res, 0 off the moderate elements, monotone on them (b) |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | small types (d) |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | [n] small for moderate n, transfers of finite types small (a); sum of a constant (b) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | subobjects, dim strictly increasing and modular, dim ⊥ = 0 (b)–(c) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps coded by graphs (a); f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | ⋁U ≤ W iff every U_i ≤ W for legal U (d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, accepted design on the board | yes | peeling (b), asking legality of U and r only; triangular maps bijective (d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.20 | yes, accepted design on the board | yes | advance for fixed n, f (a); squares (b); the bounds res(n)·p of (c) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, accepted design on the board | yes | modularity and leakage for zones; the route of 2.11 now cites 3.9(c) instead |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | D increasing in its first argument, D(U, V) ≤ dim U (a) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | subobjects, dim strictly increasing and modular, dim ⊥ = 0 (b)–(c) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps coded by graphs (a); f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | D on subobjects satisfies 2.8(a)–(c) (b) |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | [n] small for moderate n, transfers of finite types small (a); sum of a constant (b) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | D increasing in its first argument, D(U, V) ≤ dim U (a) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | subobjects, dim strictly increasing and modular, dim ⊥ = 0 (b)–(c) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps coded by graphs (a); f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | injective iff kernel ⊥, dim f(U) = dim U (a); inverse of a bijective map (b); the ring End V (c) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | D on subobjects satisfies 2.8(a)–(c) (b) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | products, eval∘single (b)–(c) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | dim ΠU = Σ dim U_i (c) |
| 2.30 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps, internal finiteness, [n] with its value map (c) |
| 2.30 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | spaces, plots, legal elements; proofs are legal (c) |
| 2.30 | HyperfiniteLengthCategories 4.11 | yes, accepted design on the board | yes | closure rules; cases on a legal condition (b) |
| 2.30 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | [n] small for moderate n, transfers of finite types small (a); sum of a constant (b) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, accepted design on the board | yes | signatures; Π, eval, single legal in the arity (b) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, accepted design on the board | yes | length categories at a scale |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.11 | yes, accepted design on the board | yes | R⁻¹ and S∘R legal (a) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps coded by graphs (a); f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | injective iff kernel ⊥, dim f(U) = dim U (a); inverse of a bijective map (b); the ring End V (c) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | products, eval∘single (b)–(c) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, accepted design on the board | yes | peeling (b), asking legality of U and r only; triangular maps bijective (d) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.20 | yes, accepted design on the board | yes | advance for fixed n, f (a); squares (b); the bounds res(n)·p of (c) |
| 3.18 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head 63c359e | yes | the same knots, with bound, cover, gap and the strict/non-strict uniqueness |
| 4.20 | ApproximateNashEquilibria §3.1 | yes, main | yes | strict log #J < 2kε², values in [0, 1], x′ k-uniform inside the support of x |
| 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head 63c359e | yes | the same knots, with bound, cover, gap and the strict/non-strict uniqueness |

The prose citations were opened too: SamplingFromExpandingNetsPartII §4.19(b) at its open head (the sampling theorem, which that roadmap says is the sampling property for every scale, signature, length category, clock and object); HyperfiniteLengthCategoriesPartII §5.14(e) (the scales EjS_j); HyperfiniteLengthCategories §0.14 (stage systems, the homonym).

Dependency check:

    depcheck: 154 roadmaps, 800 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
    sections: 0 finding(s) against 3c5c0564d90c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Headline theorems and padding

The headlines of the Summary: the cube obstruction 2.12(c) with the stencil inequality 2.12(d); exact price reciprocity 1.3(d) with the price ratio 1.5(a) and the fog drop 1.6(c); the injectivity of the one-bit step with its count of final states 3.17(c); the lane count 5.26(d), (e). The first is not statable at the pins (no internal types, no residue fields R_G, no length categories at a scale in the pinned Mathlib or Tau Ceti: searched by object), and the module docstring names it with the carriers it lacks; nothing stands in its place, and the packing inequality 0.29 is stated as the general tool it is, not as a substitute. The other three are stated. No statable headline is absent. Padding: none. No theorem follows by one tactic or one library lemma, none restates a definition or mirrors a Check, and after the deletions of round 1 every definition serves a theorem.

## Verified sound

- Declarations read: 80 of 80 (7 theorems, 73 definitions, structures and inductive types). No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder; three imports, all Mathlib modules.
- README targets read: 30 sections of 30, with every clause, route and Check; README names and Lean names agree in both directions (every declaration is named in the README; every backticked name that is not declared is a Mathlib name).
- Checks tested: 69; none false, none vacuous, none a restatement of its definition. The two exhaustive enumerations (3.16, 3.17) were not rerun.
- Mathlib declarations opened at the pin: 23 (the 22 listed in part and `Finset.dens_le_one`), among them `Finset.dens_biUnion` (pairwise disjoint), `Finset.dens_filter_add_dens_filter_not_eq_dens`, `Finset.dens_map_equiv`, `Finset.card_mul_dens`, `one_add_mul_le_pow` (−2 ≤ a), `Real.abs_exp_sub_one_sub_id_le` (|x| ≤ 1), `Real.add_one_le_exp`, `Nat.ModEq.eq_of_abs_lt`, `Int.card_Icc`, `Fintype.card_piFinset`, `Fintype.card_pi`, `Nat.card_prod`, `Nat.card_pi` (finite index), `LinearMap.IsIdempotentElem.isCompl`, `Submodule.prodEquivOfIsCompl`, `Finset.sum_range_id_mul_two`. No density law over `Fintype.piFinset` exists at the pin, as 1.7(a) says; the pinned Tau Ceti has no relative rank of a valuation in an ordered group and no packing statement.
- Locators verified: the 11 of OAI26TSF, with the printed page read from the running head each time (Theorem 11.23, p. 315; §11.3.1, pp. 316–317; Theorem 12.9, p. 338; Definition 12.10, p. 339; Lemma 12.12 and Definition 12.13, p. 340; §12.4.2 from p. 341; Definition 12.14 and the paragraph on widths, p. 342; the paragraph on the volume lost, pp. 342–343; the paragraph on one bit, p. 343), and what the README says of each is there. Of OAI26lib, the file FW/Stencil.lean: finite_peel has the statement of 2.12(a); Slot, Book, encode, decode, pages, pages_dim, fits, select, read, closed, diagonal and away are as 2.12(b) says; Cube.absurd proves (c) by the computation of the route of (d), with δ < signal/10^6.
- Sibling citations checked: 59 items on *Needs:* lines (table above), each opened again at its present text, and the three prose citations named under the table.
- Ownership: Up, Close and valid environments, and a finite packing by relative rank, were searched by object in the roadmaps on main, the 156 open heads and the board packages and designs; no other text states them. No declaration of `Suggested.lean` shares a name with a readable roadmap's.
- Policy: the pull request changes only the package's folder; both planned additions are sections of this roadmap (0.28, 0.29), recorded as such, each with the sentence saying where it belongs, and so is 2.30; no gap, no "must provide", no pull-request number, no machine path in the README, the Lean file or the manifest.
- Settled earlier and not raised again: that the three length-category roadmaps have no pull request. They are accepted designs earlier in the merge order, and every cited section is in them.
- Filed text: 27 sections and the scope, statuses, ownership, notation, end-goal and sources paragraphs compared; departures: none

Source independence: 16 passages compared with 2 sources (11 of OAI26TSF at its locators; 5 of OAI26lib: three docstrings and the statements of finite_peel and Cube.absurd in FW/Stencil.lean), none shared beyond a run of five words ("abelian category with a faithful"); largest share OAI26lib, on all 30 Locators lines (OAI26TSF on 9); contents compared with the library's file list as the References give it and with OAI26TSF §§11.3 and 12.4: the layers are not the library's folders (Geo spreads over Layers 1, 3, 4 and 5), the order is the one the *Needs:* lines force, and the division into sections is the filed text's: independent. The library's own directory listing was not read (reported to the human reviewers).

Research link: the cube obstruction and the one-bit step are the finite design behind the veto planned as ObstructionToMixingPartIII, the collection's counterpart of Theorem 12.9 (obstruction to mixing) of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026, not refereed), whose formal assemblies aim at finiteness of Ш; README Summary and OAI26TSF §12.4.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines are declarations of openai/math (FW/Stencil.lean opened; the Geo files read in round 1); no refereed source states one. Field: mathematics. The source's author matches no author of the pull request.

## Not verifiable

- The files of OAI26lib other than FW/Stencil.lean: only that file is held; the declaration names on the other Locators lines, and the statement that those files hold no `sorry` or axiom, rest on round 1, which read them at the same commit.
- The texts of HyperfiniteLengthCategories and its Parts II and III as they will reach the roadmap repository: only their accepted designs exist, so a renumbering at their packaging would not show here.
- ObstructionToMixingPartII, ObstructionToMixingPartIII and SimultaneousArithmeticRealization have no accepted text (C03); what the collection's formal assemblies assume (Summary) could not be read.
- That `Suggested.lean` elaborates: no Lean is run in this pass; the elaborated signatures supplied with the pass were read instead.
- The exhaustive enumerations of the second Check of 3.16 and the first Check of 3.17: not rerun; the statements they illustrate were rederived by hand.

## Source issues

- none

## For the human reviewers

- Licence: the structures and the seven statements of `Suggested.lean` restate, under other names, declarations of openai/math (lean/OAI/NumberTheory/EllipticRank: Geo/Stage, Shape, Pitch, Price, Tuning, Assign, Medium, Lanes; FW/Stencil); `sources.toml` records Apache-2.0.
- Licence: both sources are unpublished and machine-written (README Conventions and References); the filed text reports the licence's copyright placeholder as not filled in. The LICENSE file was not opened.
- Not tested: the directory listing of the formal library, the source with the largest share of the locators, was not read; the arrangement was compared with the file list in the References, where each section answers to one to three files.
- Suppliers: HyperfiniteLengthCategories and its Parts II and III, on which Layer 2 rests, exist only as accepted designs on the board, in no pull request of the roadmap repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c30b01fc67f7cf4ad0b4b4e8daf86f6d60db2ec2", "job": "RT-ObstructionToMixing~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
