<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44455#issuecomment-8023689935 -->
Review (claude) of ae3b462

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The field is mathematics. The bank, peel, produce and execute headlines and all central notions are carried by the OpenAI collection (github.com/openai/math, Lean file IPC/Bank.lean and 28 others, read), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers though unrefereed. The fourth headline, 2.4(c) for an arbitrary homomorphism, is the design's own: the collection states only the case φ = right, and no refereed source was found.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 17 passages compared with 2 sources (8 of OAI26TSF, 9 docstrings and statements of OAI26lib), none shared beyond a five-word phrase; largest share OAI26lib, 20 of 37 locator groups; contents compared with the file list of OAI26lib and the passages of OAI26TSF Section 9.3: independent.

**Research link:** 5.20 with Layers 1–4 is the formal form of the proof of Theorem 9.9 "Simultaneous feasibility" in OpenAI (2026), the Tate–Shafarevich preprint, Section 9.3, which that collection uses for zeros of elliptic L-functions, rank equals order of vanishing, and finiteness of Ш; rests on the README's Summary and on OAI26TSF pp. 238–255, read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Every target rests on sections of three roadmaps that have no text, so no supplier citation of the family can be resolved

   Every `*Needs:*` line of the design except the two citations of the PressureLaws parts cites SimultaneousFeasibilityOfPrices (§§1.1, 1.4–1.6, 3.11, 3.12, 5.18), SimultaneousFeasibilityOfPricesPartIII (§§1.3, 2.4–2.7, 3.8–3.10, 4.11–4.13, 5.14, 5.15) or ActivationOfProjectedProducts (§§1.1, 2.3, 3.6–3.8, 4.9–4.13, 5.12, 5.13). None of the three is on main, in an open roadmap pull request or in the merge order; on the board each is a filed text with a triage and no design. An implementer therefore has no statement of a trace, a price, a bid, a wallet, a stage, a cut, readiness or the wallet bank to build on, and the ids cited (layer.section, with the family's section number as the minor id) are an expectation about designs that are not written: the Conventions paragraph "The suppliers' numbering" says the three roadmaps "take as minor ids the numbers by which the family cites their sections", which no text yet does.

   How I know: the section check reports 113 lines of the form `UNRESOLVED: … <Supplier> §<id>: no roadmap has that name` (35 for ActivationOfProjectedProducts, 20 for SimultaneousFeasibilityOfPrices, 58 for SimultaneousFeasibilityOfPricesPartIII) and nothing else; the merge order has no line for any of the three; the list of open roadmap pull requests has none of them; the three board packages hold a filed text and a triage only. The author's own report says the same (its Decision 1: "the design can be accepted only once those three roadmaps have READMEs with these ids"). What I could do instead of resolving them was to read the three filed texts: the layer and section numbers the design uses agree with them (for example readiness clauses (1), (3), (5) and machine clauses (4), (5), (7), (9), (10) are where 4.13, 4.15, 4.16 and 5.20 say; Production, Execution, loss and fines in the filed §12 of the first part are what 3.7, 3.12 and 4.19 prove; `M ≤ 2^J` is in its filed §5(a)). That makes the citations plausible, not resolved.

   The smallest change is not an edit of this README. Either the designs of the three suppliers are accepted first and placed in the merge order, after which each of the 113 citations is checked against the section it names (a mapping table if their ids differ); or, if this roadmap must go first, the statements it uses are planned here as sections of its own that say where they belong, which is the list under "Exact supplier contracts" and amounts to some thirty sections of three roadmaps. The second contradicts the filed citations and inverts the family's direction of supply, so I recommend the first; which of the two is a decision for the maintainers (see the last section).

**Summary.** Possibly out of scope: the general-homomorphism data-processing headline (2.4(c)) is the design's own statement, carried by neither formal development nor a refereed source. The design itself is careful and I found no false statement in it: all 15 sampled sections agree with the formal library declaration by declaration, the constants recompute, and every filed section is carried. It cannot be accepted yet for one reason (R01, P1): the three roadmaps it stands on (SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartIII, ActivationOfProjectedProducts) have no roadmap text anywhere, so none of its 113 citations of them can be resolved. Five small corrections and two format notes, none blocking.

## C01 — The data-processing headline of the Summary asks more than 2.4(c)

The fourth headline (line 11) says "If G = A + x is a good test on a trace τ with A of depth 0", while 2.4(c) (line 131) takes any good G with `G@0 ≤ A + x ≤ G@0`, which is how 2.5(d) and 2.5(e) use it (G = foot_T, A = base_T(box x)). The Summary's form is true (it is the case where the two inequalities are equalities) but a reader would take the narrower statement for the target. Write the hypothesis as in 2.4(c), and say that x, y take values in an abelian group.

## C02 — The last clause of 3.8(b) needs "the press fits T", which the sentence leaves in doubt

In 3.8(b) (line 253) the clause "and if S_m models a stage U at which the cut is feasible, the press fits U" can be read without the opening hypothesis. Read that way it fails: for n = 0 the press cut is the peel cut of the empty draw, sound at every stage by 1.1(a), while "fits" asks n ≥ 2 (and no hero port and vol(K × I) ≤ M, which feasibility does not give). The library's declaration (OAI26lib IPC/Tile.lean, `refit`) takes the fit at T as a hypothesis and copies those three clauses from it. Write "and then, for every stage U that S_m models and at which the cut is feasible, the press fits U".

## C03 — The `*Needs:*` lines of 2.5 and 4.13 omit the sections of the first part that their statements use

2.5(c)–(d) use M and fee (the scale), and 4.13 defines the purse as G·fee(vol(K × I)), bounds the volume by H/4 and builds a stamp and a port on a bundle; neither line names SimultaneousFeasibilityOfPrices §1.5, and 4.13 names no section of that roadmap at all (§§1.4, 1.5, 3.11 are used). The edges are reached only through 2.3. Add them, as 3.7 and 4.17 already do.

## C04 — The Check "Constants" of 3.12 says the image budget needs only 4 ≤ G

In the second Check of 3.12 (line 351), `b + 4we(a) + 7fee ≤ b + fines + G·fee` needs 7 ≤ G for the fee term as well as 4we(a) ≤ fines; the Check names only "4 ≤ G" for the image. The conclusion (both hold, G ≥ 26) is right. Say "needs 4we(a) ≤ fines and 7 ≤ G".

## C05 — The inventory theorem is cited without the section the filed text gives

The filed text (Scope, board issue 41543) cites the inventory theorem as Part II §17(e). The design names "the inventory theorem of SimultaneousFeasibilityOfPricesPartII" (Summary, Downstream consumers, Scope and ownership) without a section. In the numbering the design uses for the family that is SimultaneousFeasibilityOfPricesPartII §5.17(e) (its filed Layer 5 is §§13–17). Add it in "Scope and ownership".

## N01 — Sections cited only by Checks are not marked as such

The Checks of 1.1 (SimultaneousFeasibilityOfPrices §5.18(a)), 1.2 (PressureLawsAndTaggedPacketsPartIV §1.1(o)), 2.4 (ActivationOfProjectedProducts §4.9(b)), 2.5 (SimultaneousFeasibilityOfPricesPartIII §5.15), 3.7 (3.8, a forward reference) and 4.19 (2.3(a)) cite sections their `*Needs:*` lines do not list. One sentence in each layer's Dependencies saying these are used by Checks only would do.

## N02 — The two API bullets of 4.18(a) have no route

"An anchored bid gives p_τ(X′) ≤ c for every good X′ ≤ X" and "every good G gives the anchored bid (G, G@0, 0)" are added beyond the filed text and the Route does not mention them. A clause each (a bid lowers and bounds the price of a good test; G@0 is good of price 0 and known from G) with its supplier section would let a reader check them.

## Questions for the author

- 2.4(c) is given the status T1. Its route follows the library's proof of the case φ = right step for step (I compared it with OAI26lib IPC/DPI.lean, `dpi`: the proof uses that a function of a read signal is read at the same depth, that liveness passes to functions, and that φ commutes with the subtraction, nothing else about `right`). Does any clause of ActivationOfProjectedProducts §3.8 or §4.11 ask the value type of a signal for more than a type (finiteness, a label of a shape)? The library's `H` and `Live` take any `F : Type`, so I believe not, but the supplier text that would settle it does not exist (R01).

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, scale | l = 10⁶; J = l = 2·10⁶ | G ≥ l¹⁰²⁴, so G/(21l²) ≥ l¹⁰²²/21 > 1; M ≥ G⁶⁴ ≥ 1 and J⁴ ≥ 1 give M ≤ M^(J⁴) = H; `G⁶⁴ ≤ M ≤ 2^J` needs J ≥ 65536·log₂ l: at J = l = 2·10⁶, 65536·20.93 ≈ 1.37·10⁶ ≤ 2·10⁶ | consistent, scales exist | none |
| 1.1(b) secant | t = 1, Y = hold | hold = base_U(take) + tray(give) = y + tray(keep ∪ give) = foot of post_U; bid for tape at charge; right side charge − charge = 0; left side 0 | sharp | none |
| 1.1(d), 1.2(a) | A empty | charge = p(foot) = 0; reads cold_V(B) ≤ cold_S(B) | consistent with a receipt | none |
| 1.2(b) | library: film_read, survey, Model.survey | film = tray(box x) + (f∘β_x)@r; block = foot_U + (f∘β_x)@r + (g∘β_y)@s; hypotheses boxes ⊆ box_U, disjoint, V models U | same as README | none |
| 2.3(b), (c) | a = ∅; d = 0; library slide_many, slide | ∅: bid 0 for the foot; d = 0: bound we(a) ≥ 0 = price; value Σ(d·wrate + werr) and d·wr + we under \|d\| ≤ 1, T sound | same | none |
| 2.4(a), (c) | φ = right; φ injective; φ = 0; Shannon model X uniform on ℤ/4, Y uniform on {0, 2}, φ = mod 2 | library `dpi` hypotheses: A@0 = A, G good, A + x ≤ G@0 ≤ A + x, bid for A + x@(−1) + (right x)@0, y live at A; Shannon: H(X \| φX) ≤ H(X−Y \| φ(X−Y)) by conditioning on Y, and 1 + 2 = 2 + 1 bits in the model; φ = 0: 0 ≤ H(G; x−y) + p with p ≥ −H(G; x) | holds; (c) is the design's own generalisation | C01 |
| 2.4(b) lights | (s, d) = (−1, 0) | upper −wr + we + h; lower h − wr − we; window 2we ≥ 0 | consistent | none |
| 2.5(c)–(e) | constants; x = y in (c) | 2(wr+we) + (−wr+we) + 7fee = wr + 3we + 7fee; + (−wr + we + h) = h + 4we + 7fee; (wr+we) + (−wr+we+h) = h + 2we; library bundle_diag asks x, y disjoint from z only, shadow asks all three pairs | same as README | C03 |
| 3.6(a)–(e) | n = 2; s = ∅; library pair_patch, panel_model, panel_insert, panel_erase, bid_erase | n = 2: bound cold(A²) − cold(A) + max(0, 2cold(A) − cold(A²)) = max(cold(A), cold(A²) − cold(A)) ≥ cold(A); cold(A) + cold(A^(n−2)) = cold(Aⁿ) − cold(A) + (cold(A^(n−2)) + 2cold(A) − cold(Aⁿ)) | same; n ≥ 2 as in the library | none |
| 3.7 press | library Press, stamp, freeze, tile, cut, Fit, fines | rate: image b, kernel wr − b (sum wr); freeze: image src@(−1), kernel (right src)@1; Fit has six clauses incl. vol ≤ M, n ≥ 2; G(loss + we + dust) ≥ loss + 5we + dust iff (G−1)loss + (G−5)we + (G−1)dust ≥ 0, true for G ≥ 5 | same | none |
| 3.8 | library film_eq, tile_le, tile_stamp, tray_le, charge, rest_price, refit | (σ, ρ) = (−1, 0) image, (0, 1) kernel; charge = full; rest ≤ full − score + loss; refit takes the fit at T | same, one clause unclear | C02 |
| 3.9 | library rotate, stable, Fit.swap | rotate: freeze fixed, out_i ↦ out_f(i); swap: a switch of tags i, j at post_T | same | none |
| 3.10(c) | kernel d = ±1; image d = ±1 | kernel: d·wr + we + (1−d)b = b + d(wr−b) + we ≤ score + d·rate + 2we; image: −wr + we + (d+1)b ≤ score + d·b + 2we iff b ≤ score + wr + we | holds | none |
| 3.11(a)–(e) | constants; library burn_peel, read_gap, recover, cable | (full − b + loss) + wr + we + dust − full = (wr − b) + loss + we + dust ≤ rate + fines; image b + 2we ≤ b + fines; cable asks y ⊆ box_T, disjoint from x_i, right β_y live at the post foot, root off post_T | same | none |
| 3.12(c)–(f) | y constant; budgets; library public_add, kernel, image, wire, produce | kernel wr + 3we + 7fee ≤ wr + fines + G·fee (3we ≤ fines, 7 ≤ G); image b + 4we + 7fee ≤ b + fines + G·fee (4we ≤ fines, 7 ≤ G); produce asks Has(blueprint^(n+2)), n ≥ 2, vol ≤ M, no hero | same; Check incomplete | C04 |
| 4.13 | library Arm, stamp, cut, Loaded, load, reload; fuel depth | m = δ·(−1); freeze img + f@m + p@1 + z@1; seven clauses of Loaded incl. vol ≤ H/4; forward rule at (t, b) = (1, −1): T_f(img)@0 from img@1 + f@(−δ), fee 2dust | same | C03 |
| 4.14 | library small, boot, bootW, H, H_burn, spark, foot, tape, do_tape | bid p_T(G) + d·rate(fuel) + e·vol I; H_σ(deck; u) = H_T(foot; u) | same | none |
| 4.15(b) | vol I = 0; general | charge − vol I + dust + fee(2vol I) + 6dust: 8dust + 2vol I/G⁶⁴ ≤ 8fee ≤ 16fee; library has fee(vol(I × I)) + 3·(2dust) | holds with room | none |
| 4.16(a)–(d) | r = 0; d = ±1; library send, launch, lift | fees (d + 2r) + 3r = d + 5r; lift value d·wr + we + spark + dues + (d + 5)dust; minus charge: ≤ d·wr + we + 16fee + 6dust ≤ d·wr + we + 22fee(vol(K × I)) ≤ … + purse as G ≥ 22 | same | none |
| 4.17(a)–(d) | r = 0; l = 10⁶, B = l | r·spark − q_T ≤ (r·charge − q_σ) + 16r·fee + 5r·dust ≤ gain + 21r·fee; 21·B·Σwt ≤ 21l² ≤ G | same as library hot, gain, rebate | none |
| 4.18(a)–(c) | library Tab (five rules), Trio, match_bid, recoup, hybrid | ω = spark + m·rate + (2 + 2 + 1)dust + μ₁ + μ₂ + μ₃; second: ω − wr(b) + we(b) + dust; third: + 2vol I + 4dust = spark + dues + Σμ − wr(b) + we(b) + 10dust | same | N02 |
| 4.19(a)–(d) | constants; library compare, quote, estimate, spent, execution, execute | 10dust + 16fee ≤ 26fee; we(b) + 26fee(vol I) ≤ G·(Σwe + fee(vol(K × I))); cold_V(Γ) + proj_{w_W}(b) ≤ cold_V(Γ ⊔ proj) by 1.2(a); conclusions equal the clauses of Execution in the filed §12(c) of the first part | same | none |
| 5.20 | library Ready.bank; moves against 1.2(a), 3.12(f), 4.19(d) | type `Nonempty (P.Bank D.extra)` from `R : D.Ready` alone; the term's peel, produce, execute fields take exactly the hypotheses of the three sections | same | R01 for the carriers |

## Supplier-order and section checks

Dependency check:

    candidate: SimultaneousFeasibilityOfPricesPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 110 roadmaps, 501 edges, 0 problem(s)

No UPWARD or CYCLE line; the three family suppliers are simply unknown to it. Section check: 113 lines, all of the form

    UNRESOLVED: TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartIV/README.md:557: SimultaneousFeasibilityOfPricesPartIII §5.15: no roadmap has that name
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartIV
    sections: 113 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

with no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. This is R01. The plan declares no supplier addition (`gaps` is empty), and the README has no `gap:` token and no "must provide" line.

## Verified sound

- Sources, the seeded sample: all 15 sampled sections (1.2, 2.3, 2.4, 3.6, 3.7, 3.8, 3.9, 3.11, 3.12, 4.13, 4.14, 4.16, 4.17, 4.18, 4.19) and, beyond the sample, 1.1, 2.5, 3.10, 4.15 and 5.20, compared with the library at commit 25d68c0. I read 29 files of lean/OAI/NumberTheory/EllipticRank/IPC (Peel, Survey, Slide, DPI, Plank, Shadow, Slice, Patch, Press, Tile, Carousel, Temper, Wedge, Flash, Together, Produce, Arm, Deck, Floor, Launch, Collect, Tab, Trio, Match, Recoup, Hybrid, Estimate, Execute, Bank): every declaration named on a "Locators" line of the sampled sections exists under that name in that file, with the hypotheses and constants the README states; none of the 29 files contains `sorry`, `admit` or an `axiom`. No locator was flagged as unverified by the author.
- Manuscript locators (17): Definition 8.3 (p. 168), Theorem 9.9 (p. 238), the three passages and Definition 9.16 of p. 240, the score bound of p. 241, Section 9.3 (p. 242), Definition 9.20 with (9.1) (p. 246), Definition 9.24 (p. 249), (9.3) and the two passages of p. 251, p. 252, the two passages of p. 254 and that of p. 255: each is on the printed page stated (OAI26TSF lines 8296, 11824, 11939, 11953, 11960, 11984, 12032, 12227, 12237, 12391, 12486, 12490, 12504, 12569, 12654, 12672, 12702), and the six items of the comparison say what those passages say.
- Library declarations opened at the Mathlib pin: `AddMonoidHom` and `map_div` with its additive form `map_sub` in Mathlib/Algebra/Group/Hom/Defs.lean; `Finset.prod_le_prod` with its additive form `Finset.sum_le_sum` in Mathlib/Algebra/Order/BigOperators/Group/Finset.lean. The README has no other backticked name; the pinned Tau Ceti has no file on wallets or expeditions.
- Cross-roadmap citations resolved: PressureLawsAndTaggedPackets §1.6 (reads, tests, "determines at depth d") and PressureLawsAndTaggedPacketsPartIV §1.1(o) (transitivity, sums, an exact read below the same read at a larger depth) exist at their open heads and state what 2.4 and the Conventions use; PressureLawsAndTaggedPacketsPartV cites the planned EntropyAndSourceCoding §1.4 with the statement (ii) that the comparison of 2.4 specialises correctly (B trivial, X and −Y for Y and X). TateShafarevichFiniteness is on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmap pull requests. The consumers' filed texts say what "Downstream consumers" says (SimultaneousArithmeticRealizationPartV, filed §24, applies this roadmap's §20).
- Completeness: 20 sections, each with exact hypotheses, a route, a status, locators and a `*Needs:*` line; every layer has Examples and Dependencies; no cycle among the needs (each section needs only earlier ones; Layer 4 needs nothing of Layer 3). The Checks I recomputed (rows above) are true and each can fail for a wrong variant. No process words, pull-request numbers, machine paths, LaTeX delimiters or `set_option`.
- Organisation: the layers are the three moves of the bank structure (peel, produce, execute), the shared bounds they need, and the assembly; the manuscript's Section 9.3 has no counterpart of Layer 2 or Layer 5 and no sections to map onto.
- Duplication by object: no roadmap on main or in an open pull request mentions a wallet bank, a ready expedition, an armed split, an anchored bid or a peel cut. Overlap check: read PressureLawsAndTaggedPacketsPartIV, ArithmeticTensorProductFormulaPartVII, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPacketsPartXII; nothing shared (the stages, tickets and panels of ArithmeticTensorProductFormulaPartVII and the decks of PressureLawsAndTaggedPacketsPartV are homonyms, as the Conventions say). On the board, the filed text of SimultaneousArithmeticRealizationPartIV states a data-processing bound at a start trace with a homomorphism; the design names it as an instance of 2.4(c), owned here.
- Ownership against open pull requests: checked with the search over main and the open heads, for the objects above.
- Downstream use: the wallet bank of a ready expedition (5.20; from the filed Scope and from SimultaneousArithmeticRealizationPartV), 10 clauses: environment → ActivationOfProjectedProducts §1.1 (filed text only); palette → SimultaneousFeasibilityOfPrices §1.6 (filed text only); expedition, readiness, extra laws → SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 (filed text only); the bank structure and the twelve laws → SimultaneousFeasibilityOfPrices §3.12 (filed text only); start wallet and laws at a state → SimultaneousFeasibilityOfPricesPartIII §5.15 (filed text only); peel → 1.2(a); produce → 3.12(f); execute → 4.19(d). The six clauses with no roadmap text are R01.
- Downstream use: data processing for a homomorphism (2.4(c); from the consumers' list), 6 clauses: trace, good test, bid, live, H → ActivationOfProjectedProducts §§3.6–3.8, 4.11 (filed text only, R01); the order on tests → PressureLawsAndTaggedPackets §1.6; homomorphism → Mathlib `AddMonoidHom`.
- Lean: a design has no `Suggested.lean`; this lane does not elaborate, and nothing was elaborated.
- Filed text: 21 sections compared (and the Scope, Owned elsewhere, Notation and "Why it matters" paragraphs); departures: none. §3(a) is carried as the citation of the first part's §18(f), §4's classification as the Comparison paragraph of 2.4, §21 as the closing comparison; statuses are as filed; 2.4(c) is an added target beside the filed §4(a), which stays (C05 is a missing section number, not a re-pointing).

Source independence: 17 passages compared with 2 sources (8 of OAI26TSF, 9 docstrings and statements of OAI26lib), none shared beyond a five-word phrase; largest share OAI26lib, 20 of 37 locator groups; contents compared with the file list of OAI26lib and the passages of OAI26TSF Section 9.3: independent.

Research link: 5.20 with Layers 1–4 is the formal form of the proof of Theorem 9.9 "Simultaneous feasibility" in OpenAI (2026), the Tate–Shafarevich preprint, Section 9.3, which that collection uses for zeros of elliptic L-functions, rank equals order of vanishing, and finiteness of Ш; rests on the README's Summary and on OAI26TSF pp. 238–255, read.

Scope: POSSIBLY OUT OF SCOPE — the field is mathematics. The bank, peel, produce and execute headlines and all central notions are carried by the OpenAI collection (github.com/openai/math, Lean file IPC/Bank.lean and 28 others, read), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers though unrefereed. The fourth headline, 2.4(c) for an arbitrary homomorphism, is the design's own: the collection states only the case φ = right, and no refereed source was found.

## Not verifiable

- The 113 citations of SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartIII and ActivationOfProjectedProducts: no roadmap text exists to resolve them against (R01). I read their filed texts instead; a route step that rests on a clause of one of them (the stitch rule, the extension rule, the forward rule, the bounce) is checked only against the library's use of the corresponding lemma, not against a supplier statement.
- The library files outside the 29 read (those of the suppliers' parts, and the LEX, Inv and Gems folders the 29 import): not opened. "Proved in the collection's Lean development" is therefore confirmed as "a closed term with no `sorry` in the files read", not as a build.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Sequencing (R01): the design cites 113 sections of three roadmaps that exist only as filed texts on the board. Decide whether it waits for their designs or plans their statements itself; the author's report recommends waiting.
- Scope: 2.4(c), data processing for any homomorphism of abelian groups, is stated by neither openai/math (only φ = right, IPC/DPI.lean) nor a refereed source; the triage asked for the generalisation.
- Scope: both sources (OAI26TSF, OAI26lib) are machine-written and unrefereed; decision 1 of the maintainers covers what the collection carries.
- Licence: a later `Suggested.lean` would restate declarations of openai/math (for example `Ready.bank`); the filed text reports Apache-2.0 for that repository, with an unfilled copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ae3b462b3c8b30c5fc8c2837a57d85a6f31cd22f", "job": "REV-DESIGN-SimultaneousFeasibilityOfPricesPartIV", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
