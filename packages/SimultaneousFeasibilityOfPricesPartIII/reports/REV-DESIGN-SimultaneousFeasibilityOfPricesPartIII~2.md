<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44463#issuecomment-8044710674 -->
Review (claude) of 9b00ea0

Verdict: accepted

**Source independence:** 11 passages compared with 3 sources (the comparison lines of 2.6, 3.8 and 4.13 beside OAI26TSF lines 11939–11945, 11957–11959, 11966–11983, 12263–12265, 12337–12342; the Classification of 4.13 beside Tao10 line 374; the definitions of 1.3, 2.4, 2.6, 3.8 and 4.11 beside the docstrings of OAI26lib), none shared beyond five consecutive words ("at two strictly increasing tiers"); largest share OAI26lib, 15 of 28 locators in the layers (12 of OAI26TSF, 1 of Tao10); contents compared with OAI26lib (40 modules in two folders, no table of contents): independent, the fifteen sections regroup the modules and several modules are divided between sections.

**Research link:** the README and OAI26TSF: the roadmap states the hypotheses (readiness) and the wallet laws behind Theorem 9.9, "Simultaneous feasibility", of OpenAI (2026), which that collection's formal proofs of finiteness of Ш and of the rank statements use; 4.13(c) is a price analogue of Ruzsa's triangle inequality in entropy form (Tao, 2010).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines and notions are carried by openai/math (lean/OAI/NumberTheory/EllipticRank, read at commit 25d68c0) and its unrefereed manuscript, which meets the tests of published and personal mathematics and of importance. Field: mathematics. No author matches the pull request's. Tao10 (Combin. Probab. Comput. 19 (2010), venue from the manifest, text read on arXiv) is compared only.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the earlier round are repaired, and no statement, Check or citation I recomputed is false or unsupported. The citations of the two base roadmaps, which the earlier round could not open, were resolved clause by clause against their designs on the board, and every cited section and clause letter exists and states what is used. There are four small corrections and one format note, none blocking.

## The earlier round's findings

- **F01 (the Check "Fixed roots" of 1.1): repaired.** The Check now reads "A permutation with πs ≠ s, for instance one sending a root of s outside s, changes the roots, so π·τ ≠ τ. A permutation that permutes s within itself, such as the transposition of two roots r, r′ of s of one colour, gives π·τ = start(πs) = start(s) = τ although it moves r and r′" (line 87); the plan's test of 1.1 says the same. Recomputed on s = {r, r′}, π = (r r′): πs = s, so π·start(s) = start(s) by 1.1(a). No other passage of the README makes the old claim.
- **F02 (the needs lines omitted the two base roadmaps): repaired.** Every `*Needs:*` line and every Dependencies paragraph now lists its sections of ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices one by one (for instance 1.1, line 78: "ActivationOfProjectedProducts 2.5; ActivationOfProjectedProducts 3.6; … ActivationOfProjectedProducts 5.12"), and the plan's prerequisites agree with them section by section (17 targets compared mechanically, no difference). The citations are written without the section sign; see N01. The part of the finding about the place in the merge order was answered "not actionable in this package"; the reason holds (neither base is in the merge order or in the roadmap repository, so the dependency check cannot place this roadmap after them in either form), and it is passed to the human reviewers below.
- The five small corrections and the format note of the earlier round are applied; the two passages rewritten differently from the suggestion (the junk-value Check of 4.11, the unsigned form of the citations) are checked below.

## C01 — The local-core law of 5.15 is stated with the stitching of SimultaneousFeasibilityOfPrices §1.21, which no needs line or contract entry names

LocalCore (SimultaneousFeasibilityOfPrices §1.3(c)) takes its hypothesis "stitched" from §1.21 of that roadmap, a section between 1.2 and 1.3 there; verifying the law at a wallet pulls that relation back along the read of a draw (its clause (b)). The route of 5.15 (line 580) names only ActivationOfProjectedProducts §2.3(d), whose stitching is the same class of tests, so nothing is false; but an implementer reading the needs line of 5.15 (line 591) or the contract list (line 674) does not learn that the base roadmap has its own section for the notion. Add `SimultaneousFeasibilityOfPrices 1.21` to the needs of 5.15, its Dependencies sentence, the plan and the contract list, or say in the route that the two notions of stitching coincide.

## C02 — The Shannon statement compared in 4.13 is cited as "statement (i)" of a section described in words, and that section now has an id and no such label

In the Classification of 4.13 (line 493), in the scope (line 636) and under "Compared only" (line 680) the comparison is with "statement (i) of the section on entropy inequalities for products of independent labels in groups that PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1". At the head of that roadmap's open pull request the section is EntropyAndSourceCoding §1.4, "Entropy of products of independent labels in groups", and its statements are not labelled (i), (ii); the form quoted here is the "In particular" clause of its first statement, `H(Y) + H(X·Z⁻¹) ≤ H(X·Y⁻¹) + H(Y·Z⁻¹)` for Y independent of (X, Z), written multiplicatively. The mathematics agrees (Y there is Z here). Cite it as the first statement of that section, by the title it has, and say that it is the section PressureLawsAndTaggedPacketsPartV adds.

## C03 — Five Checks use sections of ActivationOfProjectedProducts that their sections' needs lines do not list

The Check of 1.2 steps a start trace (§4.10, line 114); those of 2.4, 2.7 and 3.8 use the value of a start trace (§4.9(b), lines 191, 280, 321); that of 5.14 uses the value 0 of a foot at depth 0 (§3.7(c), line 561). None of these sections is on the needs line of its section. Either add them, or say on each that the section is used by the Check only.

## C04 — The scope names SimultaneousFeasibilityOfPrices §2.8 among the sections cited, and nothing cites it

The list "It cites and does not restate" (line 633) gives "§§1.1–1.7, 2.8, 2.9, 3.11 and 3.12"; no needs line, route or contract entry uses §2.8 (slot lists, bags and sums). Drop it from that list, or cite it where the counting of 3.9(a) and 5.14(e) uses it and add it to the contract list.

## N01 — The citations of the two base roadmaps on the needs lines and in the Dependencies paragraphs carry no section sign

They read `ActivationOfProjectedProducts 3.8`, not `ActivationOfProjectedProducts §3.8`. Each id has the roadmap's full name directly before it, so no id can be taken for one of this roadmap's own, and the roadmap repository's reader documents this unsigned form as a citation of the named roadmap (I read its rule, and the section check reports no cycle, which a misreading of `3.8` as this roadmap's 3.8 would produce between 1.1 and 3.8). The sign is to be put back when the two base roadmaps have a text in the roadmap repository.

## Verified sound

**Automatic checks.** The dependency check:

    candidate: SimultaneousFeasibilityOfPricesPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 119 roadmaps, 536 edges, 0 problem(s)

No UPWARD or CYCLE line. The section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 721a307d2d76 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Lean: not available (this lane does not elaborate), and a design has no Lean file. The plan declares no supplier addition (`gaps` is empty, no `gap:` prerequisite).

**Sources (all fifteen sampled sections).** I fetched the 40 files of OAI26lib named in the Locators lines, at commit 25d68c0. All 405 declaration names of the fifteen Locators lines are declared in the file each is attributed to (checked mechanically, none missing). Read and compared clause by clause with the README: `Trampoline` (seven fields: two liveness clauses, copy, forward, up, down, active) and `Bounce` (1.3; OAI26lib LEX/Trampoline.lean lines 27–51); `joint`, with the bid `u + cap + ε + (v + ε)` (1.3(a)); `Machine`, `Works` (eleven fields ↔ (1)–(11)), `Forward`, `Active` (2.4; IPC/Machine.lean lines 21–70); `Pay`, `Ready` (sixteen fields ↔ (1)–(16), `cash` with `(l.size : ℝ) ≤ H`, earnings ≥ 0, y a root, `Good (y + side)`), `Reads`, `type`, `Quote`, `extra` (2.5–2.7; IPC/Expedition.lean lines 62–142); `Supply`, `Stage`, `base`, `foot`, `plus`, `Opens`, `shelf`, `Safe`, `Symmetric`, `slide`, `Linear` (|t| ≤ 1), `Absorbs`, `Sound`, `State` (3.8; IPC/Stage.lean lines 60–135); `value` (Hilbert's choice, 0 when not enough), `Coherent`, `State.value` (4.11; IPC/Value.lean lines 29–58); `triangle`, which has no hypothesis on an expedition (4.13(c); IPC/Triangle.lean lines 27–30); `Ready.trampoline` with the data (delay·b, b, vol α, fee(vol α), 2·dust), `Ready.reverse` and `Ready.reverse_diff` with 7·fee(vol α) (4.13(b); IPC/Reverse.lean lines 29–82); `empty`, `empty_state` (no readiness), `GoodWallet`, `Ready.start` (5.15; IPC/Stationary.lean lines 42–69). No disagreement. For 1.1, 1.2, 3.9, 3.10, 4.12 and 5.14 the names were resolved and the statements compared with the supplier clauses the routes use (below); their proofs in the library were not re-read.

OAI26TSF, by page position (which the manifest records as equal to the printed number on pp. 238–249): Theorem 9.9, p. 238 (line 11824); Q7, p. 239 (11889); "Realizing expressions on the chosen inputs" (11939), Definition 9.16 (11953) and the capacity sentence (11957–11959), p. 240; "Linearity and repeated translation" from p. 240 (11960), items (1)–(3) on p. 241 (11966, 11970, 11979); the score bound, p. 241 (11984); the paragraph on Q7, p. 242 (12017); Definition 9.21, p. 246 (12263); Definition 9.23 and the triangle inequality after it, p. 248 (12333, 12337); Definition 9.24, p. 249 (12391). Each supports its comparison line. Tao10 (arXiv v5): Theorem 1.10 and (16), p. 5 (lines 218–221); the proof in Section 2, p. 8 (line 374).

**Supplier citations resolved.** ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices are designs on the board (the first at the head of its repaired design, the second at its submitted design); I read both. Every cited section exists under the id used here and states what is used:

- ActivationOfProjectedProducts §1.1(a)–(c), §1.2(a) (rate(d) = e(d)·D/Z, ht(r) = ht/Z); §2.3(d) (the generators (d + e, ℓ, f), closure under sums and smaller tests, pull-backs); §2.5; §3.6(b); §3.7(b) (q ≤ every bill), (c) (retiming, q(T@0) = 0), (d) (homogeneity); §3.8(a) (bids, the stitch of a bid with a cold bid), (c) (A ≤ B appended at fee 0, sums), (d) (knowledge, liveness, functions of live signals), (e) (feet, validity, monotone values); §4.9(b) (values of start traces), (c) (based tests known from roots(s, d)), (d) (independent parts, spectators); §4.10(b) (gap of a foot at depth 0), (d) (secant bound, appending after a step, publication); §4.11(a)–(d); §4.15 (disjoint sums, (d) simultaneous steps); §5.12(a) (e(πr) = e(r)), (b) (image charts), (c) (seats: e(root) = rate(d), ht(root) = ht(d)/Z; batches), (d) (permutations extending injections off a finite set); §5.13(c) (a fresh seat at depth t adds t·rate(d)).
- SimultaneousFeasibilityOfPrices §1.1(a), (d); §1.2(c) (offer); §1.3(c) (LocalCore); §1.4(a), (b); §1.5 (the scale; dust, fee); §1.6(b) (coupons and their products), (c) (palettes); §1.7(c), (d), (h); §2.9(a) (reindexings preserve bags); §3.11(a) (the supplier stamp has rate(key k) and error dust), (b) (needs, Has), (c) (Move with ink′ ≤ ink + size(l); Mint with shelf_w(t) = 0), (d) (Has depends on the bag; a port without source is not native); §3.12(d) (the twelve laws, diag with r + G·(ε + fee(vol t)), cash with a target without native port, invariant at every query); §3.12(e) (start: a good wallet with ink = spent = 0).
- PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1(o): relied on from the earlier round, whose row carries the clauses read; the section check reads both at their open heads without a finding.
- Ownership, read in the two designs: ActivationOfProjectedProducts says the invariance under permutations of roots and the thawing of traces are the subject of this roadmap; SimultaneousFeasibilityOfPrices leaves expeditions, stages and readiness to it. One owner each.

**Adversarial table** (repaired passages, sampled sections, headlines).

| Statement | Instance | Values computed | Result |
| --- | --- | --- | --- |
| 1.1 Check, fixed roots (repaired) | s = {r, r′} of one colour, π = (r r′); s = {r}, π = (r r″) | πs = s, π·start(s) = start(s); π{r} = {r″}, start{r″} ≠ start{r} | true in both |
| 1.2(b), strictness | τ = step of start{r} at (r@1, 0), e(r) = log 2 | r@1 ≤ s∗(r@1) for s ≥ 1, so r@1 is appended to 0 at fee 0 and H_τ(0; r) ≤ 0, and ≥ 0; right side e(r) ≈ 0.6931 | 0 < 0.6931 |
| 1.3(b), bounce | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | (2 + 1 + 0.1 + 0.5 + 0.1) + (−0.6 − 0.5 + 0.1) = 2.7 = u + c + 3ε − m·e | err = ℓ + 3ε |
| 1.3, stitches | general m, b | 1 ≤ 0 + 1; 2 + b ≤ (1 + b) + 1; 0 ≤ m − m; 1 ≤ (2 + b) − (1 + b) | equalities |
| 2.4, T ≡ 0 | Active(α, c) | H of a constant is 0, so vol α ≤ c is required | fails for c < vol α |
| 2.4, T = id | Forward(α, c) at t = 0, b = 1, x = z on start{z, f} | bid delay·rate(fuel) + c against value vol α + delay·rate(fuel) | fails for c < vol α |
| 2.5, Pay at the empty product | τ good for G | L·0 − 2L·0 − 0 − 0 ≤ spent(τ) | spent(τ) ≥ 0 |
| 2.6, scale | err = 0.1, fee = 0.01 | 0.3 + 0.07 = 0.37 ≤ 0.77 ≤ G·0.11; fee(v) + 6·dust ≤ 7·fee(v), equal at v = 0 | hold |
| 2.7, cold bound | τ = start{y}, G = 0 | p(y@(−1)) = −e(y) ≤ −e(y) + H·leak ⇔ leak ≥ 0 | as stated |
| 3.8 / 5.15(c), empty stage | (start{y}, ∅, 0), any D | foot y@0 good; −e(y) ≤ −e(y) + 0·leak; spent = ht(y) | a state without readiness |
| 3.9(a) | one ticket at a non-native t, lot of two copies | needs 2 > stock 1; fresh tickets sit at supplier (native) slots | no draw in any opening |
| 3.10, fresh ticket | t = ±1, 1/2, 2 | t·r + \|t\|·dust against t·r + dust: equal, slack dust/2, excess dust | needs \|t\| ≤ 1 |
| 4.11 Check, junk value (rewritten) | unavailable c; reindexing c → d of one bag; the variant "number of reads" on t = r + r, t′ = r | 0 ≤ 0; 0 = 0 (Has depends on the bag); 2 ≠ 1 with each test ≤ the other | invariant holds for the constant 0, fails for the variant; each other law reads only available contexts (checked law by law in §3.12(d)) |
| 4.12 Check, empty shape (repaired) | S safe, f off roots τ | foot + f is a foot (3.9(e)); H(constant) = 0 | 0, the law wire_nil |
| 4.13(c), triangle | A = 0, z = w of rate log 2 on start{root w}; (x, x′) = (0, w), then (0, 0) | first: left log 2, right log 2 + 0 − log 2 = 0, and w is not live at 0 (the bill of 0 tends to −∞); second: 0 ≤ log 2 | "live at A" needed; no D enters the route |
| 4.13(c), route | L, R, J of the route | A ≤ L, A@0 = A ≤ R; x − x′ at 1 and 0, 1 ≤ 1 + 0; z − x at 1 and −1, 0 ≤ 1 − 1; z@0 ≤ (z − x)@0 + x@0 | bid of G@0 + (x − x′)@1 at the sum |
| 4.13(f)(i)–(ii) | Forward(α, φ) at (1, b), (1, 0), (−1, −b), \|b\| ≤ 1, φ ≥ 0 | fees (1 + \|b\|)φ, φ, (1 + \|b\|)φ, all ≤ 2φ; err = ψ + 3·2φ; at b = 0, m = 0 | ψ + 6φ |
| 4.13(f), sanity | T = 0 (φ = 0, ψ = vol α); φ = dust, ψ = fee(vol α) | H(G; x) ≤ 0 + vol α, the capacity bound; fee + 6·dust ≤ 7·fee | consistent with (b) |
| 4.13(c) and the covering-signals triangle | τ = start(s ∪ t), A = ρ(t, 0), z covering s, (x, x′) = (−x, y) | z − (−x) = z + x; p(A + z@(−1)) = −H₀(s, z); left side H₀(t, x + y) | the stated instance |
| 5.14, idle cut | (∅, ∅, ∅, 0) at a safe T | hold = tape = foot; charge 0; gap 0; spent(post) = spent(τ) | consistent with (a) |
| 5.14(f), ink | port t without source | not native, owned, blanks(t) = 0; v.ink ≤ w.ink + blanks(l) + blanks(m) ≤ w.ink + size(l ⊔ m) | the move's ink clause |
| 5.15, diag | rate 1, err 0.1, fee 0.01 | 2(1.1) + (−0.9) + 0.07 = 1.37 ≤ 1.77 ≤ 1 + G·0.11 | as §3.12(d) asks |
| 5.15, invariance sentence (added) | as the 4.11 row | 0 ≤ 0, 0 = 0 | consistent with 4.12(a) |

**Duplication and ownership.** The pinned Tau Ceti has no trampoline or expedition (searched by object). Mathlib at the pin: `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean) and `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean) opened. No open pull request changes this roadmap, drops an id it cites, or defines an id only a revision has. EntropyAndSourceCoding §1.1 is on main; the section compared in 4.13 is §1.4 at the open head of PressureLawsAndTaggedPacketsPartV (C02). TateShafarevichFiniteness, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, named in the Summary, exist on main or in the merge order.

Overlap check: read SimultaneousFeasibilityOfPricesPartII, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartV (none listed on main, none by results); nothing shared: the inventory theorem is Part II's, and the words in common name other objects, as the Conventions list.

**Completeness.** Every section has hypotheses, a route, a Locators line, a status and a needs line; every Check was recomputed and is true. The layers are named by their mathematics; Layers 3, 4 and 5 are in the order their needs force (3.8 → 3.9 → 3.10 → 4.11 → 4.12 → 4.13 → 5.14 → 5.15), and Layers 1 and 2 are independent of each other. No process words, pull-request numbers or machine paths in the README or the plan.

**Headlines.** The twelve laws at a state with the empty state (5.15(a), (c)); soundness under every supply (3.10); the reverse estimate for every working machine (4.13(f)(ii)); the triangle (4.13(c)). Each Summary statement is made by its layer with the same hypotheses. None is statable at the pins (the carriers are those of the two base roadmaps), and the Conventions say that the Lean file states no theorem and names them.

Downstream use: the twelve laws at a state (the clause "sound" of the wallet bank that SimultaneousFeasibilityOfPricesPartIV builds), 5 clauses: D ready → 2.6; S a state → 3.8; the wallet of S → 4.12; Sound(extra) → SimultaneousFeasibilityOfPrices §3.12(d); the extra of D → 2.7.

Downstream use: readiness, which SimultaneousArithmeticRealizationPartV proves of the trip of a play, 6 clauses: an expedition over (E, P) → 2.5; works, Forward, Active → 2.4; the palette, scale, rates, costs, accepted coupons → SimultaneousFeasibilityOfPrices §§1.5, 1.6; seats, liveness, appending, H → ActivationOfProjectedProducts §§3.8, 4.11, 5.12; Pay → 2.5; the weight 1/[K : ℚ] → 2.6(1).

Downstream use: the reverse estimate and the triangle (used by the diag law of 5.15 and by SimultaneousArithmeticRealizationPartII and PartIV), 5 clauses: works, Forward(α, φ), Active(α, ψ), typed → 2.4; live at G, good for G → ActivationOfProjectedProducts §§3.7, 3.8; a seat of fuel off the roots → ActivationOfProjectedProducts §5.12(c); H → ActivationOfProjectedProducts §4.11; the trampoline and the bounce → 1.3.

Filed text: 15 sections compared; departures: none. Each of §§1–15 of the filed text (board issue 41542) is carried under the minor id of its number with its clauses, its status and its citations; §13 keeps "let D be ready" and gains clause (f) and the sentence that (c) needs no hypothesis on D; §15 gains clause (c) beside the filed (b); the filed citation of PressureLawsAndTaggedPackets §2(a) follows that text to §1.6; the filed needs of Part I and of ActivationOfProjectedProducts Part I are now on the needs lines under the ids of the two designs. The end goal of the filed "Why it matters" opens the Summary.

Source independence: 11 passages compared with 3 sources (the comparison lines of 2.6, 3.8 and 4.13 beside OAI26TSF lines 11939–11945, 11957–11959, 11966–11983, 12263–12265, 12337–12342; the Classification of 4.13 beside Tao10 line 374; the definitions of 1.3, 2.4, 2.6, 3.8 and 4.11 beside the docstrings of OAI26lib), none shared beyond five consecutive words ("at two strictly increasing tiers"); largest share OAI26lib, 15 of 28 locators in the layers (12 of OAI26TSF, 1 of Tao10); contents compared with OAI26lib (40 modules in two folders, no table of contents): independent, the fifteen sections regroup the modules and several modules are divided between sections.

Research link: the README and OAI26TSF: the roadmap states the hypotheses (readiness) and the wallet laws behind Theorem 9.9, "Simultaneous feasibility", of OpenAI (2026), which that collection's formal proofs of finiteness of Ш and of the rank statements use; 4.13(c) is a price analogue of Ruzsa's triangle inequality in entropy form (Tao, 2010).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines and notions are carried by openai/math (lean/OAI/NumberTheory/EllipticRank, read at commit 25d68c0) and its unrefereed manuscript, which meets the tests of published and personal mathematics and of importance. Field: mathematics. No author matches the pull request's. Tao10 (Combin. Probab. Comput. 19 (2010), venue from the manifest, text read on arXiv) is compared only.

## Not verifiable

- The two base roadmaps are designs under review, not accepted texts: the ids and clause letters resolved above are those of their designs as they stand and can still move.
- The proofs in the library were not built; for 1.1, 1.2, 3.9, 3.10, 4.12 and 5.14 I checked the declarations' names and the routes' inputs and arithmetic, not the library's proofs.
- Hilbert's choice (`Classical.epsilon`) is in Lean's core library, outside the two pinned packages; I did not open it. The library's `value` uses it (OAI26lib IPC/Value.lean line 31).
- The claim that the unsigned and the signed form of the citations give the same edges once the base roadmaps are in the tree (made by the repair) was not reproduced; I read the reader's rule for the unsigned form instead (N01).
- The printed page numbers of OAI26TSF were taken from the page positions on the manifest's statement that the two agree on pp. 238–249 (one running head read, p. 241); the venue of Tao10 was not read on the publisher's page.

Automatic checks set aside as false positives: none. The two citations listed as found nowhere (ActivationOfProjectedProducts §§1.1, SimultaneousFeasibilityOfPrices §1.5) are citations of roadmaps that are designs on the board; both sections exist there.

## Source issues

- none

## For the human reviewers

- Order: ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, cited in every section, are board designs, in neither the merge order nor the roadmap repository; the dependency check places this roadmap after PressureLawsAndTaggedPacketsPartIV only. It must be inserted after both bases.
- Licence: openai/math is Apache-2.0 with the copyright placeholder unfilled; the README restates its definitions in prose and cites its declaration names (`design/README.md`, the Locators lines).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9b00ea092fffdfa9c7271bc0c35980acc363d190", "job": "REV-DESIGN-SimultaneousFeasibilityOfPricesPartIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
