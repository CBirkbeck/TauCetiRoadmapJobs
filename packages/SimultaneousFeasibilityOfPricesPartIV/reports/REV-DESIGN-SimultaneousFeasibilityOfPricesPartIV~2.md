<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44455#issuecomment-8047386804 -->
Review (claude) of 2e014b0

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The field is mathematics. The bank, peel, produce and execute headlines and all central notions are carried by the OpenAI collection (github.com/openai/math, Lean file IPC/Bank.lean and 28 others, read), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers though unrefereed. The fourth headline, 2.4(c) for an arbitrary homomorphism, is the design's own: the collection states only the case φ = right (IPC/DPI.lean), and no refereed source was found.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 26 passages compared with 2 sources (20 statements and one docstring of OAI26lib, 5 passages of OAI26TSF), none shared beyond a six-word phrase naming the manuscript's bank; largest share OAI26lib, 20 of 37 locator groups; contents compared with the file list of OAI26lib and the passages of OAI26TSF Section 9.3: independent.

**Research link:** 5.20 with Layers 1–4 is the formal form of the proof of Theorem 9.9 "Simultaneous feasibility" in OpenAI (2026), the Tate–Shafarevich preprint, Section 9.3, which that collection uses for zeros of elliptic L-functions, rank equals order of vanishing, and finiteness of Ш; rests on the README's Summary and on OAI26TSF pp. 238–255, read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the general-homomorphism data-processing headline (2.4(c)) is the design's own statement, carried by neither formal development nor a refereed source. The design is accepted: I found no false statement and no finding. The one finding of the first round (F01, the three family suppliers had no text) was answered "not actionable in this package", and the reason given holds: each supplier now has a design on the board that carries every cited section, and I resolved the citations against those three texts. One small correction and one format note, neither blocking; the order of admission to the merge order is put to the human reviewers.

## Earlier findings, one by one

- **F01 (P1), not re-raised: settled.** The repair's reason is that the three suppliers have board designs carrying every cited id, and that their admission to the merge order is not an edit of this package. I checked it. SimultaneousFeasibilityOfPricesPartIII has an accepted design on the board's main branch and stands in the board's merge order; ActivationOfProjectedProducts has an open design (head 103f10e); SimultaneousFeasibilityOfPrices has an open design whose head has moved since the repair read it (now ccc271d). At these three texts every heading this README cites exists (SimultaneousFeasibilityOfPrices 1.1, 1.4, 1.5, 1.6, 3.11, 3.12, 5.18; SimultaneousFeasibilityOfPricesPartIII 1.3, 2.4–2.7, 3.8–3.10, 4.11–4.13, 5.14, 5.15; ActivationOfProjectedProducts 1.1, 2.3, 3.6–3.8, 4.9–4.11, 5.12, 5.13), and the clauses the routes use say what is used (rows of the table below, and "Verified sound"). None of the three names this roadmap on a needs line; each lists it as a consumer. The reason stands, so the finding is closed.
- **C01, repaired.** The fourth headline now reads "A an exact test with all depths 0 and G a good test on τ with G@0 ≤ A + x ≤ G@0", with φ : F → F′ a homomorphism of abelian groups: the hypotheses of 2.4(c).
- **C02, repaired.** 3.8(b) ends "and then, for every stage U that S_m models and at which the cut is feasible, the press fits U", and its route takes the absence of hero ports, vol(K × I) ≤ M and n ≥ 2 "from the fit at T". The same pattern was repaired in 4.13(b): "and then, for every sound stage U at which the cut is feasible, the armed split is loaded at U".
- **C03, repaired.** The needs lines of 1.1, 2.3, 2.4, 2.5, 3.8, 3.10, 3.11, 3.12, 4.13–4.16, 4.18 and 4.19 now name the sections of SimultaneousFeasibilityOfPrices their statements use (for example 4.13: "SimultaneousFeasibilityOfPrices §§1.4, 1.5 and 3.11"). The same pattern remains for sections of SimultaneousFeasibilityOfPricesPartIII: C01 below.
- **C04, repaired.** "image b + 4we(a) + 7fee ≤ b + fines + G·fee needs 4we(a) ≤ fines and 7 ≤ G".
- **C05, repaired.** "the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e))" in Scope and ownership.
- **N01, repaired.** Each layer's Dependencies paragraph names the sections cited by Checks or Examples only.
- **N02, repaired.** The route of 4.18 has a clause "(a), API" for the two bullets.

## C01 — Six needs lines omit sections of SimultaneousFeasibilityOfPricesPartIII that their statements name

The project schedules from the needs lines, and a reader of 1.2 who looks up what it stands on is not sent to readiness or to states. 1.2(a), 3.12(f) and 4.19(d) begin "if D is ready, S is a state", and 2.5 begins "Let D be ready", but the needs lines of 1.2, 2.5, 3.12 and 4.19 do not list SimultaneousFeasibilityOfPricesPartIII §2.6 (readiness), and those of 1.2, 3.12 and 4.19 do not list §3.8 (states). 4.17(a) cites "D's mode for v (SimultaneousFeasibilityOfPricesPartIII §2.5)" in its statement and its needs line has only §§4.12 and 5.14. 5.20 is a statement about a palette and an expedition and its needs line has neither SimultaneousFeasibilityOfPrices §1.6 nor SimultaneousFeasibilityOfPricesPartIII §2.5. Every one of these edges is reached through an earlier section (1.1, 4.13), so no order is wrong; this is the pattern of the first round's C03, left for the third part's sections. Add the sections to the six lines and to the Dependencies paragraphs.

## N01 — The route of 4.17(c) uses homogeneity of prices without naming its clause

"r·charge − q_σ^v((r∗tape)~) = gap_σ(r∗tape, v)" needs p_σ(r∗tape) = r·p_σ(tape) for the good tape and r ≥ 0, which is ActivationOfProjectedProducts §3.7(d); the route names §3.7(c) only. The section is on the needs line; a reader would be helped by the clause.

## Adversarial table

Supplier clauses are quoted from the three designs named above; library statements from OAI26lib at commit 25d68c0.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, scale | against SimultaneousFeasibilityOfPrices 1.5(a); l = 10⁶ | supplier: 10⁶ ≤ J ≤ l, l³² ≤ L, L³² ≤ G, G⁶⁴ ≤ M ≤ 2^J, 1 ≤ B ≤ l, H = M^(J⁴), dust = 1/H, fee(v) = dust + v/G⁶⁴: identical; G ≥ l¹⁰²⁴ ≥ 10⁶¹⁴⁴ ≥ 21·10¹² | same | none |
| 1.1(b) secant | library `secant`; supplier secant bound; Y = hold, t = 1 | library: bid k for t∗freeze + Y, Y good on post, gives p ≤ k − t·charge; supplier 4.10(d): q_step ≤ x − s·charge + bonus, bonus(cold) = 0; at Y = hold: 0 ≤ charge − charge | same; sharp | none |
| 1.1(d), 1.2(a) | A empty; against the bank's peel clause | A empty: cold_S(B) ≤ cold_S(B); supplier peel: Move(w, slots A, w′) and cold_w(A) + cold_w′(B) ≤ cold_w(A ⊔ B), a receipt being a move | same | C01 (needs) |
| 2.3(b), (c) | a = ∅; d = 0; library `slide_many`, `slide_price` | ∅: bid 0 for the foot; library value Σ(d·wrate + werr) under \|d\| ≤ 1, a ⊆ box, T sound; price ≤ d·wr + we; at d = 0, 0 ≤ we(a) | same | none |
| 2.4(c) (headline 4) | φ = right against library `dpi`; φ = 0; φ injective | `dpi`: A.stamp 0 = A, G good, A + x ≤ G@0 ≤ A + x, bid for A + x@(−1) + (right x)@0, y live at A; φ = 0, computed directly: append y at depth 0 to the bid p for A + x@(−1) (y is live at A), stitch with the bid H(G; x − y) for G@0 + (x − y)@1 into A + (x − y)@0 + y, a test above A + x ≥ G@0, which is good of price 0: so 0 ≤ H(G; x − y) + p, the conclusion; φ injective: p = 0 is a bid, both sides equal | (a) as in the library; (c) the design's own, route checked step by step against `dpi` | none |
| 2.5(c) | constants; against the triangle of SimultaneousFeasibilityOfPricesPartIII 4.13(d) | supplier: H(x − x′) ≤ H(z − Tx) + H(z − Tx′) + p(A + z@(−1)) + 7fee(vol α) for vol α ≤ H; here 2(wr + we) + (−wr + we) + 7fee = wr + 3we + 7fee; M ≤ H | same | C01 (needs) |
| 3.6(d) | n = 2; general n | cold(A) + cold(A^(n−2)) ≤ cold(Aⁿ) − cold(A) + loss iff loss ≥ cold(A^(n−2)) + 2cold(A) − cold(Aⁿ); n = 2: bound max(cold A, cold A² − cold A) ≥ cold A; library `panel_erase` has 2 ≤ n | same | none |
| 3.7 | library `Fit` (six fields); supplier blueprint, loss, fines | Fit: model, box ⊆, no ticket on the port, no hero, vol ≤ M, 2 ≤ n; supplier 3.12(a): blueprint image = proj(x, −1, 0), kernel = proj(x, 0, 1), fines = G·(loss + we + dust); G·(loss + we + dust) − (loss + 5we + dust) = (G − 1)loss + (G − 5)we + (G − 1)dust ≥ 0 | same | none |
| 3.8(b), last clause | library `refit`; n = 0 | `refit` takes `nh`, `size`, `hn` from the fit at T and the separation clause at ticket 0, which needs n ≥ 1 from `hn`; supplier 5.14 feasibility has "no ticket of give shares a slot with a ticket of T.box" | same as repaired | none |
| 3.9 | library `rotate`, `stable`, `swap`; supplier switch | rotate: freeze fixed, out_i ↦ out_f(i); supplier 4.11(a): a switch is a motion exchanging two tags and fixing every other ticket; 5.14(b): a motion fixing prop and freeze is a motion of post | same | none |
| 3.10(a), (c), (d) | kernel and image, d = ±1; library `kernel_score`, `image_score`, `pulse` | kernel: d·wr + we + (1 − d)b against b + d(wr − b) + 2we: difference we ≥ 0; image: −wr + we + (d + 1)b ≤ score + d·b + 2we iff b ≤ score + wr + we, which is `image_score`; (d): (full − score + loss) + (score + d·rate + 2we) − full = loss + d·rate + 2we ≤ d·rate + fines | holds | none |
| 3.11(c), (d) | against "absorbs" of SimultaneousFeasibilityOfPricesPartIII 3.8 | supplier: x absorbs x′ if H(foot + f; x − T x′) ≤ rate + err; (c): (full − b + loss) + wr + we + dust − full = (wr − b) + loss + we + dust ≤ rate + fines; (d) at y = x_j: wire(f; out_j, out_i) = H(out_i − T out_j) ≤ b + 2we ≤ rate + fines | same direction and bound | none |
| 3.12(d)–(f) | against Production of SimultaneousFeasibilityOfPrices 3.12(b) and the produce clause; library `Stage.State.produce` | supplier kernel: minusK(x, one) ≤ wr(x) + fines + G·fee; image: minusI(one, x) and wire(x, one) ≤ rate + fines + G·fee; produce: n ≥ 2, vol ≤ M, no hero, copies(blueprint, n + 2) available; library: the same four hypotheses; budgets 3we ≤ fines, 4we ≤ fines, 7 ≤ G | same | C01 (needs) |
| 4.13 | library `Loaded` (seven fields), `reload`; forward rule at (1, −1) | Loaded: ready, sound, box ⊆, no ticket on the port, roots off the props, root f ≠ root p, vol ≤ H/4; `reload` takes `R`, `ne`, `size` from the load at T; supplier Forward: T(x)@(t + b) appended to x@t + f@(delay·b) at (\|t\| + \|b\|)·c, c = dust by readiness (3): at (1, −1), ŷ@0 from img@1 + f@(−δ) at 2dust | same as repaired | none |
| 4.14(b), (c) | library `boot`, `bootW`, `H`; supplier fresh seat | bid p_T(G) + d·rate(fuel) + e·vol I; supplier 5.13(c): a fresh seat at depth t adds t·rate; machine clause (4): rate(dummy α) = vol α; H_σ(deck; u) = H_T(foot; u) | same | none |
| 4.15(b) | constants; against the bounce and the ready trampoline | supplier bounce: p(A + x@1) + m·rate(fuel) ≤ p(A + x + f@m + y@(1 + b)) + ℓ + 3ε with ℓ = fee(vol α), ε = 2dust, b = −1, α = I × I: spark + vol I + m·rate ≤ (charge − vol I + dust) + fee(2vol I) + 6dust, so spark + dues ≤ charge + 8dust + 2vol I/G⁶⁴ ≤ charge + 8fee(vol I); library `floor`: 16fee | holds with room | none |
| 4.16(a)–(d) | library `send`, `launch`, `lift`; d = ±1 | send: fee (\|t\| + r)·dust for T(x)@(t − r) from x@t + f@(r·m); launch: (d + 5r)·dust = (d + 2r) + 3r; lift: d·wr + we + spark + dues + (d + 5)dust; minus charge with the floor: ≤ d·wr + we + 16fee + 6dust ≤ d·wr + we + 22fee(vol(K × I)); 22 ≤ G | same | none |
| 4.17(b)–(d) | library `hot`, `gain`, `rebate`; r = 0; B = l = 10⁶ | hot: + r·dues + 5r·dust; gain: + 21r·fee(vol I), from 16r·fee + 5r·dust; the step r·charge = p_σ(r∗tape) is homogeneity (supplier 3.7(d)); rebate: Σ wt·21·B·fee ≤ 21l²·fee ≤ G·fee; at r = 0 both sides of (c) are 0 ≤ gain | same | N01, C01 |
| 4.18(c) | against the joint move of SimultaneousFeasibilityOfPricesPartIII 1.3(a); bookkeeping | supplier: bids u for A + x + f@m + y@(1 + b) + z and v for A@0 + x + f + z@1 give u + c + ε + v + ε for A + x@1 + f@m + z@1 + y_z@(2 + b); with b = −1, c = vol I, ε = 2dust, v = vol I: (ω − wr(b) + we(b) + dust) + 2vol I + 4dust; ω = spark + m·rate + μ₁ + μ₂ + μ₃ + (2 + 2 + 1)dust; total spark + dues + Σμ − wr(b) + we(b) + 10dust | same | none |
| 4.19(b)–(d) | against Execution of SimultaneousFeasibilityOfPrices 3.12(c); library `estimate`, `spent`, `overhead`, `Stage.State.execute` | μ₁ = minusK(b, k), μ₂ = wire(b, i), μ₃ = diff(a, b) by the supplier's 4.12(b)–(c); 10dust + 16fee ≤ 26fee; we(b) + 26fee(vol I) ≤ G·(we(a) + we(b) + we(k) + we(i) + fee(vol(K × I))); supplier Execution: s.err ≤ we(a) + G·fee, spent′ ≤ spent + bill(a) − rebate + G·fee, and the same diff bound | same | C01 (needs) |
| 5.20 (headline 1) | library `Ready.bank`; against the bank of SimultaneousFeasibilityOfPrices 3.12(e); start wallet | type `Nonempty (P.Bank D.extra)` from readiness alone; fields start, sound, peel, produce, execute filled from the state's start, the twelve laws, peel, produce, execute; supplier 5.15(c): the empty stage has spent ht(y), 0 by readiness (5) | same | C01 (needs) |

## Supplier-order and section checks

Dependency check:

    candidate: SimultaneousFeasibilityOfPricesPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 122 roadmaps, 553 edges, 0 problem(s)

No UPWARD or CYCLE line. Section check: 141 lines, every one of the form

    UNRESOLVED: TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartIV/README.md:558: SimultaneousFeasibilityOfPricesPartIII §5.15: no roadmap has that name
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartIV
    sections: 141 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

with no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. All 141 name one of the three family suppliers, whose texts are board designs and not yet roadmaps the check can see; they are what the settled F01 was about, and I resolved them by reading the three designs. The plan declares no supplier addition (`gaps` is empty); the README has no `gap:` token and no "must provide" line. The needs lines and Dependencies paragraphs write every other roadmap with its full name and a section sign.

## Verified sound

- Sources, the seeded sample (1.1, 2.3, 3.6, 3.7, 3.9, 3.10, 3.12, 4.13, 4.14, 4.15, 4.16, 4.17, 4.18, 4.19, 5.20): all 187 declaration names on the README's "Locators" lines (every section, not only the sample) exist as declarations in the 29 files named, at commit 25d68c0; for the sampled sections I read the statements listed in the table and they carry the hypotheses and constants the README states. None of the files read contains `sorry`, `admit` or an axiom. No locator was flagged as unverified by the author.
- Manuscript locators: Definition 8.3 (p. 168), Theorem 9.9 (p. 238), the two passages and Definition 9.16 of p. 240, the score bound of p. 241, Definition 9.20 (p. 246), Definition 9.24 (p. 249), the two passages of p. 251, that of p. 252, the two of p. 254 and that of p. 255 are each on the page stated (OAI26TSF lines 8296, 11824, 11939, 11953, 11960, 11984, 12227, 12391, 12486, 12504, 12569, 12654, 12672, 12702, between the page markers of those pages; the manifest records that printed and positional page numbers agree).
- Supplier citations, read at the three designs: SimultaneousFeasibilityOfPrices 1.4 (blocks, copies, bundles, read and proj blocks, full, diff, proj, rebate, minusK, minusI), 1.5 (the scale), 1.6(c) (wt ≥ 0, Σ wt ≤ l), 3.11 (stamps, wallets, Has, Move, Mint, native lists available), 3.12 (blueprint, loss, fines, Production, Execution, the twelve laws, the bank), 5.18(a), (b), (f); SimultaneousFeasibilityOfPricesPartIII 1.3 (joint move, bounce), 2.4 (clauses (4), (5), (7), (9), (10), Forward), 2.6 (clauses (1), (3), (5)), 3.8 (linear, absorbs, sound, state, draws), 3.9(e), 4.11(a), 4.12 (a)–(c), (e), 4.13 (a), (b), (d), (e), 5.14 (feasibility with its separation clause, (a)–(f)), 5.15 (a)–(c); ActivationOfProjectedProducts 2.3(d), 3.7 (b)–(d), 3.8 (a), (c)–(e), 4.9(b), 4.10 (b)–(e), 4.11 (a)–(d), 5.12(d), 5.13(c). Each states what this README uses of it. PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1 resolve at their open heads (the section check reads them and reports nothing).
- Library declarations opened at the Mathlib pin: `AddMonoidHom` and `map_div` with its additive form `map_sub` in Mathlib/Algebra/Group/Hom/Defs.lean; `Finset.prod_le_prod` with its additive form `Finset.sum_le_sum` in Mathlib/Algebra/Order/BigOperators/Group/Finset.lean. The README backticks no other name and none of its own.
- Completeness: 20 sections, each with hypotheses, a route, a status, locators and a needs line; every layer has Examples and Dependencies; each section needs only earlier ones (the forward references of the Checks of 3.7 and 4.13 are marked as used by Checks only). The Checks recomputed above are true and each fails for a named wrong variant. No process words, pull-request numbers, machine paths, LaTeX delimiters or `set_option`.
- Organisation: the layers are the three moves of the bank (peel, produce, execute), the shared bounds they need and the assembly; the manuscript's Section 9.3 has no counterpart of Layers 2 and 5, and the library's file list is not the layer order's source (Layer 4 needs nothing of Layer 3).
- Duplication by object: a search of main and the open roadmap heads for the armed split, the peel cut, the production press, anchored bids, comparison triples and the wallet bank of a ready expedition finds only SimultaneousFeasibilityOfPricesPartII naming the bank as its input. The three supplier designs leave peeling, production, execution and the bank to this roadmap (SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartIII, Scope and ownership) and state none of 2.4(c), 3.12(c), 4.18(a); the data processing of SimultaneousFeasibilityOfPrices 2.10(e) is a statement about tables under LocalCore, another object. Ownership against the open pull requests was checked with that search.
- Overlap check: read SimultaneousFeasibilityOfPricesPartII, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV, ArithmeticTensorProductFormulaPartVII, PressureLawsAndTaggedPacketsPartII; nothing shared (the inventory theorem is SimultaneousFeasibilityOfPricesPartII's and consumes the bank owned here; the other stages, tickets, panels and decks are homonyms, as the Conventions say).
- Downstream use: the wallet bank of a ready expedition (5.20; from the filed text's "Why it matters" and the consumer SimultaneousArithmeticRealizationPartV), 10 clauses: environment → ActivationOfProjectedProducts §1.1(a); palette → SimultaneousFeasibilityOfPrices §1.6(c); expedition → SimultaneousFeasibilityOfPricesPartIII §2.5; readiness → SimultaneousFeasibilityOfPricesPartIII §2.6; extra laws → SimultaneousFeasibilityOfPricesPartIII §2.7; the bank structure and the twelve laws → SimultaneousFeasibilityOfPrices §3.12(d)–(e); start wallet and laws at a state → SimultaneousFeasibilityOfPricesPartIII §5.15; peel → 1.2(a); produce → 3.12(f); execute → 4.19(d). The supplier clauses are those of the three board designs.
- Downstream use: data processing for a homomorphism (2.4(c); from the consumers' list), 6 clauses: trace → ActivationOfProjectedProducts §3.6; good test → ActivationOfProjectedProducts §3.7; bid, live → ActivationOfProjectedProducts §3.8; H → ActivationOfProjectedProducts §4.11; the order on tests → PressureLawsAndTaggedPackets §1.6; homomorphism → Mathlib `AddMonoidHom`.
- Lean: a design has no `Suggested.lean`; this lane does not elaborate, and nothing was elaborated.
- Filed text: 21 sections compared in the first round with no departure; this round I compared the passages the repair changed with the filed text of board issue 41543: the last clauses of §8(b) and §13(b) are carried with the same content (the rewording makes the hypothesis at T explicit, as filed), the Scope's citation of the inventory theorem follows the board's numbering to SimultaneousFeasibilityOfPricesPartII §5.17(e), and the Summary names the three end goals the filed "Why it matters" opens with. Filed text: 21 sections compared; departures: none.

Source independence: 26 passages compared with 2 sources (20 statements and one docstring of OAI26lib, 5 passages of OAI26TSF), none shared beyond a six-word phrase naming the manuscript's bank; largest share OAI26lib, 20 of 37 locator groups; contents compared with the file list of OAI26lib and the passages of OAI26TSF Section 9.3: independent.

Research link: 5.20 with Layers 1–4 is the formal form of the proof of Theorem 9.9 "Simultaneous feasibility" in OpenAI (2026), the Tate–Shafarevich preprint, Section 9.3, which that collection uses for zeros of elliptic L-functions, rank equals order of vanishing, and finiteness of Ш; rests on the README's Summary and on OAI26TSF pp. 238–255, read.

Scope: POSSIBLY OUT OF SCOPE — the field is mathematics. The bank, peel, produce and execute headlines and all central notions are carried by the OpenAI collection (github.com/openai/math, Lean file IPC/Bank.lean and 28 others, read), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers though unrefereed. The fourth headline, 2.4(c) for an arbitrary homomorphism, is the design's own: the collection states only the case φ = right (IPC/DPI.lean), and no refereed source was found.

## Beyond the filed text

Unchanged from the first round apart from the repair's additions: the general clause 2.4(c); the API bullets and route of 4.18(a); the Checks; the extended needs lines; the section id of the inventory theorem.

## Not verifiable

- The library was read as text, not built: "proved in the collection's Lean development" is confirmed as closed terms without `sorry` in the files read, and the files those import (outside the 29 of the locators) were opened only where a supplier clause was compared.
- The two open supplier designs (ActivationOfProjectedProducts, SimultaneousFeasibilityOfPrices) are under review themselves; I read them at the heads named above, and a later change of their ids would have to be followed here.
- Automatic checks set aside as false positives: none. The 141 unresolved lines of the section check are true of the content repository and are the settled F01; the three citations a resolver reports as found nowhere are the same three suppliers.

## Source issues

- none

## For the human reviewers

- Sequencing: ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices are still open designs on the board; this roadmap must enter the merge order after both and after SimultaneousFeasibilityOfPricesPartIII, or its 141 citations stay unresolved.
- Scope: 2.4(c), data processing for any homomorphism of abelian groups, is stated by neither openai/math (only φ = right, IPC/DPI.lean) nor a refereed source; the triage asked for the generalisation.
- Scope: both sources (OAI26TSF, OAI26lib) are machine-written and unrefereed; decision 1 of the maintainers covers what the collection carries.
- Licence: a later `Suggested.lean` would restate declarations of openai/math (for example `Ready.bank`); the manifest records Apache-2.0 for that repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2e014b0c736bcc2a8fb22cd46d8d9f79e487c517", "job": "REV-DESIGN-SimultaneousFeasibilityOfPricesPartIV~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
