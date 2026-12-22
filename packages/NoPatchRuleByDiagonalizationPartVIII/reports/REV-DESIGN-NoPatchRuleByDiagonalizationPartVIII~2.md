<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42364#issuecomment-7957369884 -->
Review (claude) of 5406fda

Verdict: accepted

**Source independence:** 11 passages compared with 1 source (the docstrings of Env.sock and match_env, overhead, Budgeted.on_deck, GateOK, allowance, Correct, buffer, joint_value, joint_shrink, Step.fiber and Plan, and the header of Clip.lean, against 0.1, 1.3, 1.5, 5.2, 6.1, 6.4, 7.3, 8.1, 8.2, 9.1, 10.1 and the opening of Layer 4); the longest shared run is four words, in the title of Layer 4; largest share OAI26lib, 44 of 44 locators; contents compared with the declaration order of its five files: independent (Layer 1 is drawn from both ends of GrammarReset.lean, Layer 0 from another file, and the order of Layers 4–13 is forced by the Needs lines).

**Research link:** 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI Math Release (OpenAI, 2026); the failure of the patch rule feeds that collection's statements on divisor classes on surfaces over finite fields and on Ш over function fields. Rests on the README's Summary and OAI26lib (NoPatch.lean).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics for OAI26lib (openai/math at 25d68c0, unrefereed Lean; 13.1 is its PatchImpliesCompression.stepFlavor). Field: mathematics. No cited author is the pull request's author. Fit: an input of NoPatchRuleByDiagonalization §5.2.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. Both findings of the first round are repaired as asked: the filed citations of Part III now name its sections, and the filed remark that 9.2 and 9.3 do not use the soundness of the gate is restored. The fifteen sampled sections agree with the declarations of the OpenAI library that they cite, every value I recomputed holds, and every supplier citation resolves at the suppliers' current heads. There are two small corrections and three format notes, none blocking.

## The findings of round 1

- **F01 (the filed citations of Part III): repaired.** The Check of 12.1 now reads "With the separator schemes of NoPatchRuleByDiagonalizationPartIII §7.4, whose constant at a shrink s is 1025^(32768s)·(8s + 1), as PlanarPricesInPositiveCharacteristic §2.2(e) records, taken at s = ρ = 12a". The Comparison of 13.1 reads "in NoPatchRuleByDiagonalizationPartIII §3.4 for (PC), given the class (NS) of its §2.4 (…), and §7.4 for (CS)". The supplier contracts have a subsection for Part III naming §§2.4, 3.4 and 7.4. I read these three sections at the current head of Part III's design (401b81e, which has moved since round 1): 2.4 is (NS), 3.4(b) is (PC) given (NS), and 7.4 takes K = 1025^(32768a)·(8a + 1) at shrink a. The Check "A larger shrink" of its 7.3 gives 1025^(393216a)·(96a + 1) at shrink 12a, the value used here.
- **F02 (the remark on soundness): repaired.** 9.2 now ends "Neither 9.2 nor 9.3 uses that Γ is sound, and 9.2(i) does not use w ≥ 1." The library bears it out: Step.descend (OAI26lib line 186) takes neither the soundness of the gate nor w > 0; Step.bounds (196) and Step.budgeted (204) take w > 0 and no soundness; Step.fiber (143) and Step.near (228) take soundness.
- **C01 (the section sign): repaired** for NoPatchRuleByDiagonalization, on every Needs line and Dependencies paragraph. The section check now reads those citations against the open head of that roadmap and reports nothing. The same pattern remains for Part II (C01 below).
- **C02 (the list of formal statements): repaired.** The Conventions now say that the Lean file states 13.1 with 13.2, 4.4 with 4.3, 12.1 and 0.1, and that the reset (2.3) and one round (9.3, 9.4) are not stated, with the carriers that are missing.
- **C03 (the label of the Check of 5.1): repaired.** "The smallest parameters of the plan … The least parameters that 5.1 allows are (1, 1, 0), with q = 8, β = 384 and γ = 768." Recomputed: 4·1·2 = 8, 48·8 = 384, 768.
- **N01, N03, N04: applied.** The clause on (G1)–(G10) is gone. Part VII §2.3 has left the Conventions, and §7.1 is on the Needs line of 9.1. The Needs lines of 9.1–9.4 list 1.4, 5.1 and 5.3 where their statements use them.
- **N02 (the counts of the random-instance Checks): kept by the author**, on the ground that each Check states its range and its count is true. The reason holds, and the note is not raised again.

## C01 — The Needs line of 6.3 cites NoPatchRuleByDiagonalizationPartII without the section sign, and the section check then does not read that citation

The Needs line of 6.3 (line 498) and the Dependencies paragraph of Layer 6 (line 529) write "NoPatchRuleByDiagonalizationPartII 3.3". That form was chosen while Part II was only a board package. Part II is now an open roadmap pull request. I ran the section check on the design as it stands: it read NoPatchRuleByDiagonalization and PlanarPricesInPositiveCharacteristic only, so the edge from 6.3 to Part II was not tested. On a copy with "NoPatchRuleByDiagonalizationPartII §3.3", the check read Part II at its open head (43e69c7) and raised nothing for it.

Write `NoPatchRuleByDiagonalizationPartII §3.3` in those two places. The bare citations of NoPatchRuleByDiagonalizationPartVII stay as they are: on the same copy, each of them written with the sign was reported as unresolved (57 lines), because Part VII is still a board design.

## C02 — The plan's record of the planned supplier statement describes NoPatchRuleByDiagonalization as a board package

In `design/plan.json`, the record for environment sockets says "NoPatchRuleByDiagonalization is a board package not on main". It is now an open roadmap pull request. The decision is unchanged, since a statement that belongs to a roadmap still in a pull request is stated here, as 0.1 is. Only the sentence is out of date: say "an open roadmap pull request".

## N01 — NoPatchRuleByDiagonalizationPartVII §12.3 is in the Conventions, the Formal statements paragraph and the supplier contracts, but on no Needs line. It is what makes the output of a catalog a deck, so "the configurations of 𝒪" in 7.1 and "the full kit of 𝒪" in 7.2, 7.4 and 9.3 rest on it. Today those sections reach it only through Part VII §13.1. Listing it on the Needs line of 7.1 would match what round 1 asked for §7.1.

## N02 — Three statements still reach an object only through another section's needs, as the Layer 9 statements did before their repair. 8.1 uses the extended gate and tariffs (5.3), which it reaches through 5.4. 7.4, 9.3 and 9.4 are stated "given (OL)" or "given (OL) and (SR)", and reach NoPatchRuleByDiagonalization §4.1 through 7.1 or 9.2. Listing these would let each be scheduled from its own line.

## N03 — The "One round" bullet of the Summary does not name the width w or say that w ≥ 1, which Layer 9 assumes throughout. A reader of the Summary alone cannot tell that the error err(2N) is for a round at a positive width.

## Questions for the author

- 0.1 and 2.2(i) are stated for a port map on a finite set V. The library's Map.match_env (GrammarSocket.lean) asks no finiteness, and the Conventions of NoPatchRuleByDiagonalizationPartII have port maps on any set. Does NoPatchRuleByDiagonalizationPartIX need the step on an infinite set? I could not check: Part IX has no text on the board yet.

## Verified sound

**Principles.** There is no route-specific shortcut: 0.1 holds for every alphabet, Layer 1 over any Δ, 13.2 for every t. Nothing is planned twice: readings, kits, gates, compressions and the classes are cited at NoPatchRuleByDiagonalization, the calculus of records at Part VII, windows at Part II, the routes of the classes at Parts II and III. Supply runs one way (checks below). The README has no algorithm, no machine path, no pull-request number and no gap token. There is no Lean file at this stage. The one planned supplier statement (environment sockets) is stated in this roadmap as 0.1, with the sentence saying that it belongs with NoPatchRuleByDiagonalization §3.3. That is the rule for a supplier that is still a pull request.

**Sources: the seeded sample.** I read all fifteen sections against OAI26lib at commit 25d68c0. Line numbers are those of the worker's extraction of each file.

| section | declaration read | agrees |
| --- | --- | --- |
| 0.1 | GrammarSocket.lean: Env.sock (268), Map.match_env (271), Map.match_env_of (284) | yes; the library asks no finiteness of V |
| 1.5 | GrammarReset.lean: Well.card (49), size_le_volume (551, q > 0), Budgeted.of_proj (576), Budgeted.on_deck (585, product of weights ≠ 0), Ready.count (626: q, K, w > 0, Σb ≤ N, 2^(2wN)), Well.tiny_trim (645: (K+1)w + 3 ≤ width, Z ≤ 2^height) | yes, all six clauses |
| 2.2 | GrammarReset.lean: realize (136), pass (141), sound (146: V finite and nonempty, at most one terminal 0), unique_lift (170: panel, card ≤ n, ∃!), states (253), footprint (261: b ≤ n), ready (283) | yes |
| 4.3 | Clip.lean: clip_prod (233): B, w > 0, 8B(C + 2) ≤ L, d ≤ 0, card I ≤ N, the three bounds 2^(Cw), err(CwN); Near.lean (26): nearness modulo the modulus | yes |
| 5.3 | GrammarExpand.lean: four (142), gate (160), tariff (165) | yes: slopes 0, −1, 0, 1; limits N, L·2w·N, N, 0; τ at the exponent |
| 5.4 | GrammarExpand.lean: gate_ok (171, takes w > 0), exponent_sum (188), accept_sum (208) | yes |
| 7.3 | GrammarExpand.lean: buffer (436), desc_mass (496), desc_cost (507), charge_bound (518) | yes: K·q^K, K·Z, (K + 2)·Z under buffer ≤ Z |
| 8.1 | GrammarExpand.lean: joint_value (594) | yes, every hypothesis: w > 0, sound gate, acceptance, Σm ≤ N, card I ≤ N, card Y ≤ 2^(2·bits·N), the three bounds 2^(C·2w) |
| 8.2 | GrammarExpand.lean: joint_shrink (631) | yes |
| 9.1 | OAI26lib: Step.fiber (143), weight_old (125), weight_next (133), accept_next (118) | yes |
| 11.2 | OAI26lib: Plan.start (425) | yes: b > 0, slabs within B(m) and B(t) |
| 11.3 | OAI26lib: Plan.advance (445) | yes: three classes, r < T, b ≤ area(r), a scheme of at most (area(r) + 2)^e letters |
| 11.5 | OAI26lib: Plan.compress (514) | yes |
| 12.1 | OAI26lib: Params.Plan (289, eleven fields in the README's order), Params.plan (680) | yes: a = 2^(m+1), the expansion clause for all large w, some T |
| 13.2 | OAI26lib: PatchImpliesCompression.stepFlavor (709) | yes: the term discards t ≥ 100 and M > 0 |

Also read: Stage (402), Plan.finish (490), Step.descend, bounds, budgeted, near (186–233), Params (GrammarExpand.lean 45–107), GateOK (118), Correct and catalog (418–431), CanPatch (397), Well, Ready, overhead, Reset and reset (GrammarReset.lean 43–97, 316), Clip, Clip.lower, Clip.high_bound and expands_prod (Clip.lean 133–152, 297). The author flagged no locator as unverified, and no text was unreadable.

**Adversarial pass.** I computed these values myself, in exact integers or rationals. For the sections that no repair touched and that are not in the sample, the rows of round 1 carry computed values and stand.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 | one vertex, ports 0 and 1 paired; keys without ports | four distinct sockets ((λ,0),(λ,1)), ((λ,1),(λ,0)), ((λ,2),(λ,2)), ((λ,3),(λ,3)); without ports (λ,λ) four times, realised also by the paired map | iff holds; ports needed | none |
| 1.3 | (K, σ, A, Z, d) = (1, 0, 0, 0, 0) | ℓ = 2^1002; overhead = 2^5018 + 2 exactly | Check true | none |
| 1.5(v) | N = 0; the bound | I empty, 1 = 2^0 tuple; (2^w)^(N + #I) ≤ 2^(2wN) as #I ≤ N | holds | none |
| 2.2 | message bounds at w = 4 and w = 3; label count | 16·2^((K+1)w) ≤ 2^((K+1)·2w) needs (K+1)w ≥ 4; 8·2^w ≤ 2^(2w) needs w ≥ 3; (b+1)·2(K+1)(2Z+1)^#Δ·(A+b+2)^1000·(A+2)^σ ≤ ℓ as b ≤ A | holds | none |
| 2.3 | the hypotheses of the library's term | well, w ≥ 4, b ≤ A, a scheme of at most (A+2)^σ letters, overhead ≤ 2^w | holds | none |
| 4.2 | 94,913 random instances satisfying Clip (B ≤ 3, 1 ≤ L ≤ 6, 1 ≤ w ≤ 3, N ≤ 5) | 0 failures of either conclusion | holds | none |
| 4.3 | 2,962 random instances (B ∈ {1, 2}, C = w = 1, L ∈ {24B, 24B + 3}, N ≤ 3, exponents down to −3L, d down to −LN − 2) | 0 failures, exact rationals modulo 2 | holds | none |
| 4.4 | 4·5 modulo 3, 4 ~ ((0,1),(0,0)), 5 ~ ((0,2)) | 20 − (1·2 + 0·2) = 18 ≡ 0 | holds | none |
| 5.1 | (2, 1, 0); (1, 1, 0) | ρ 24, q 16, β 1536, γ 3072, F 2000, C 28004, λ 688275456, η 4228764401664; q 8, β 384, γ 768 | Check true, label now right | none |
| 5.3 | c(τ) = −3, j = −4, N = 0 | slope −1: 3 + 4 = 7 ≤ 0 false; slope +1: −4 ≤ −3 true with exponent −7 | sign pinned | none |
| 5.4 | 100,000 random instances with slopes in {−2, …, 2} (gates that are not sound), w ≤ 2, N ≤ 6, up to three tariffs; the witness c(τ) = −3, m = 2, e = −1, j = 1, w = 1, N = 5 | 0 failures of (i) and (ii); −2 ≤ 0, 2 ≤ 5, 2 ≤ 10λ, 0 ≤ 5, −3 ≤ 0, exponent −3 | holds without soundness | none |
| 7.3 | the tariff, coordinate by coordinate | Δ and neg: K·Z; vol: K·q^K ≤ Z; low: γ ≤ Z; exp: K·Z + (η + M)·2w ≤ (K + 1)·Z | holds | none |
| 8.1 | the error budget at (2, 1, 0) | 2F + 4 = 4004 ≤ C = 28004; 8γ(C + 2) = λ | holds | none |
| 8.2 | 116,930 random instances meeting the hypotheses (a, K ≤ 2, w ≤ 2, N ≤ 60) | 0 failures of a·Σm′ ≤ N and of d + Σe ≥ −depth(w, N) | holds | none |
| 9.1 | the count of boundary data | ρ·Σk ≤ #c ≤ volume, so 2^(2·bits(w)·Σk) ≤ 2^(2·bits(w)·volume) | holds | none |
| 9.2 remark, 9.3 | the library's hypotheses; 5.4 with unsound gates (above) | no soundness in descend, bounds, budgeted; no w > 0 in descend | remark true | none |
| 9.4 | I empty | the two values differ only for j < −λ·2w·N, by 2^j ≤ 2^(−2N); 0 modulo m | holds | none |
| 10.1 | 1,728 toy values (p ≤ 2, K ≤ 3, M ∈ {0, 5}, t ≤ 3, z ≤ 2, T ≤ 8); (11) at K = 1, t = 0 | width(T) = B(t+13), quota(r) = a·quota(r+1), depth = 4λ·N·B(p+z+t+15), unfolded (5): 0 failures; T = 8: 412.68 > 256; T = 9: 464.26 ≤ 512 | holds | none |
| 11.2, 11.3 | stage arithmetic | #Δ = 1 = dim(0); #Δ + 4 ≤ dim(r+1); 4aK·N·B(z) ≤ quota(r) gives Σb ≤ quota(r) | holds | none |
| 11.5 | the induction | b_x ≤ B(p) ≤ area(r) for every r | holds | none |
| 12.1 | the Check on the threshold | 32768·12 = 393216; 8·24 + 1 = 193; log₂ K = 7865435.0416; 2,367,732 digits; 37T > 2K·log K ≥ 38K once K ≥ 2^19 | Check true | none |
| 13.1, 13.2 | the library's term; t = 0 | t ≥ 100 and M > 0 discarded; B(0) = 1 | holds | none |

**Duplication audit.** Mathlib names opened at the pin: `Fintype.prod_sum` (Mathlib/Algebra/BigOperators/Ring/Finset.lean), `Fintype.prod_sigma` (Mathlib/Data/Fintype/BigOperators.lean), `Finset.abs_sum_le_sum_abs` (Mathlib/Algebra/Order/BigOperators/Group/Finset.lean), `Nat.card` (Mathlib/SetTheory/Cardinal/Finite.lean), `Filter.atTop` (Mathlib/Order/Filter/AtTopBot/Defs.lean), `Filter.comap` (Mathlib/Order/Filter/Defs.lean), `Filter.eventually_atTop` (Mathlib/Order/Filter/AtTopBot/Basic.lean), `Filter.eventually_comap` (Mathlib/Order/Filter/Map.lean). All exist. Tau Ceti at the pin has none of the objects. I searched the open roadmaps and main by object for environment sockets, cut decks, reset decks, well kits and kits of slabs: no other roadmap states them. The word "tariff" occurs in ArithmeticTensorProductFormula for a different object (a place with a flag), and nothing is shared. The implication of 13.1 is stated without the classes by ArithmeticTensorPricesPartII §8.1(c) and PlanarPricesInPositiveCharacteristic §2.4, and named with them by NoPatchRuleByDiagonalization §4.3, which assigns its route to this part. No open pull request changes this roadmap, drops an id it cites, or is a second copy.

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII; the statement (I2_φ) is owned by NoPatchRuleByDiagonalization §4.3 and its class-free forms by PlanarPricesInPositiveCharacteristic and ArithmeticTensorPricesPartII, its route by this roadmap; windows and substitution are owned by NoPatchRuleByDiagonalizationPartII §3.3; nothing else is shared.

**Supplier order.** Dependency check:

    candidate: NoPatchRuleByDiagonalizationPartVIII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
    depcheck: 80 roadmaps, 296 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (pull request 7807 at 665c444); PlanarPricesInPositiveCharacteristic (pull request 7654 at 36ed10d)
    sections: 0 finding(s) against 4edebb969323 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

There is no UPWARD and no CYCLE line. Part III names this roadmap only among its consumers, and Part VII and NoPatchRuleByDiagonalization cite no section of it as a supplier, so there is no cycle.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 3.2, 4.3, 4.4, 6.2, 6.3, 8.1, 9.4, 11.1, 11.3 | NoPatchRuleByDiagonalization §§1.1, 1.2 | open pull request, head 665c444 | yes: ω_φ, μ_φ, expansion; nearness for reals modulo μ_φ with (b)(i)–(iv) | head unchanged since round 1 |
| 10.1, 10.2, 12.1 | NoPatchRuleByDiagonalization §1.3 | same head | yes | |
| 2.2, 3.1, 11.5 | NoPatchRuleByDiagonalization §§2.1, 2.3 | same head | yes: port maps on finite sets, panels with b terminals, cuts | |
| 1.2, 2.1, 3.1, 6.2, 6.3, 7.5, 13.1, 13.2 | NoPatchRuleByDiagonalization §3.2 | same head | yes | |
| 0.1, 1.1, 1.5, 2.1, 2.2, 3.1 | NoPatchRuleByDiagonalization §3.3 | same head | yes: sockets, realisation, kits with heat, decks, full kits | |
| 1.1, 1.4, 1.5, 3.1, 3.2, 5.2–5.4, 8.1, 9.1, 9.2, 9.4, 11.1, 11.4, 13.1, 13.2 | NoPatchRuleByDiagonalization §3.4 | same head | yes | added to 9.1, 9.2, 9.4 by the repair |
| 2.1, 2.3, 7.1, 9.1, 9.2, 11.3, 11.5, 13.1, 13.2 | NoPatchRuleByDiagonalization §§4.1, 4.3 | same head | yes: the four classes; (I2_φ) with "Part VIII" as its route | |
| 1.4, 1.5, 2.2, 3.1 | NoPatchRuleByDiagonalizationPartVII §§1.1, 2.1, 2.2, 2.4 | board design, head 795e3b0 | yes: 2.2(b) keeps costs and masses; the unique-lift criterion | head moved; these sections unchanged |
| 1.5, 2.1, 2.2, 11.3, 11.4 | NoPatchRuleByDiagonalizationPartVII §§3.1–3.3 | same head | yes: 3.1(b); 3.2(a), (c) with 16·#X and 8·#{P}; at most 8·#records keys | |
| 1.5, 7.4, 9.3, 9.4 | NoPatchRuleByDiagonalizationPartVII §§4.1–4.3 | same head | yes: 4.1(a), 4.2(a), 4.3(b) | |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §§5.1, 5.2 | same head | yes | |
| 9.1 | NoPatchRuleByDiagonalizationPartVII §7.1 | same head | yes: boundaries of width l, at most 2^(2l·Σk) | added by the repair |
| 1.5, 6.3 | NoPatchRuleByDiagonalizationPartVII §§8.1, 8.2 | same head | yes: 8.1(d); 8.2(iii) with (m + 2)^(n + #I) | |
| 1.2, 2.1, 2.2, 6.1, 6.3, 7.2, 7.3, 7.5 | NoPatchRuleByDiagonalizationPartVII §§9.1–9.3 | same head | yes: the guarantee; an open lift along the ports; k_d ≥ 1 without terminals; (#records + 1)^K descriptors | |
| 6.3, 7.1, 7.5, 9.1, 9.2 | NoPatchRuleByDiagonalizationPartVII §§11.1–11.4 | same head | yes: 11.1(a), 11.2(c), 11.3(a), the factorised weight | |
| 6.1, 6.3, 6.4, 7.1, 7.2, 7.4, 7.5, 9.1, 9.2, 9.4 | NoPatchRuleByDiagonalizationPartVII §§12.1, 12.2, 13.1, 13.2 | same head | yes | §12.3 on no Needs line (N01) |
| 6.3 | NoPatchRuleByDiagonalizationPartII §3.3 | open pull request, head 43e69c7 | yes: windows, substitution, the glued map | bare form (C01) |
| 13.1 (comparison) | NoPatchRuleByDiagonalizationPartII §§3.2(b), 4.3 | same head | yes: (OL), (SR) | prose only |
| 12.1 (Check), 13.1 (comparison) | NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4, 7.4 | board design, head 401b81e | yes: (NS); (PC) given (NS); (CS) with K = 1025^(32768a)·(8a + 1) | prose only; added by the repair |
| Conventions, 0.1, 2.1, 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | open pull request, head 36ed10d | yes | head unchanged since round 1 |
| 13.1 (comparison) | PlanarPricesInPositiveCharacteristic §2.4; ArithmeticTensorPricesPartII §8.1(c) | open pull requests | yes | prose only |

**Completeness.** Every section has its hypotheses, a Locator line, a Needs line and a route. The layers are the roadmap's own, and their numbering is the one the filed text fixes (the Conventions say so under "Numbering"). The order is forced by the Needs lines: 5.4 needs 4.1; 6.1 needs 5.1; Layer 7 needs 6.4; 8.1 needs 4.4 and 5.4; 9.1 needs 7.5 and 8.1; 11.1 needs 10.1; 11.3 needs 2.3, 7.4, 9.3 and 9.4; 13.1 needs 11.5 and 12.1. No layer is named after a file. This is a design: there is no Lean file, and this lane does not elaborate.

**Headline theorems.** From the Summary: the compression input (13.1, 13.2), one round (9.3, 9.4), clipping (4.4), the reset (2.3). Each is a section with the Summary's hypotheses, except the width in the bullet on one round (N03). The Conventions now say which of them the Lean file will state and why the other two are not statable. The package stage will test that reason against the definitions it writes.

Downstream use: 13.1, the input (I2_φ) that NoPatchRuleByDiagonalization §4.3 assigns to this part, 8 clauses: the four classes → NoPatchRuleByDiagonalization §4.1; a reading φ → its §1.1; PR_φ → its §3.2, with the clause named in 6.2; for all p, z and t ≥ 100 some T₀ → 12.1; a scale with T ≥ T₀ → its §1.3; a family of slabs with a terminal each, within size B(p) and width B(t) → its §3.4; a compression with parameters z and t → 11.5 through 11.1–11.4; CP_φ → its §3.4.
Downstream use: 12.1, the threshold that NoPatchRuleByDiagonalizationPartX is said to cite, 5 clauses: parameters with a = 2^(p+1) → 5.1; E for all large W → 6.2 and Mathlib `Filter.atTop`; z, t, σ → 10.1; some T₀ → the degree count of 12.1; the plan at every scale with T ≥ T₀ → 10.1.
Downstream use: 0.1, environment sockets, 4 clauses: an alphabet and environments → PlanarPricesInPositiveCharacteristic §2.2; the socket of an environment → 0.1; realisation by a port map → NoPatchRuleByDiagonalization §3.3; the environments of the labelling by the centres → 0.1.

Source independence: 11 passages compared with 1 source (the docstrings of Env.sock and match_env, overhead, Budgeted.on_deck, GateOK, allowance, Correct, buffer, joint_value, joint_shrink, Step.fiber and Plan, and the header of Clip.lean, against 0.1, 1.3, 1.5, 5.2, 6.1, 6.4, 7.3, 8.1, 8.2, 9.1, 10.1 and the opening of Layer 4); the longest shared run is four words, in the title of Layer 4; largest share OAI26lib, 44 of 44 locators; contents compared with the declaration order of its five files: independent (Layer 1 is drawn from both ends of GrammarReset.lean, Layer 0 from another file, and the order of Layers 4–13 is forced by the Needs lines).

Research link: 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI Math Release (OpenAI, 2026); the failure of the patch rule feeds that collection's statements on divisor classes on surfaces over finite fields and on Ш over function fields. Rests on the README's Summary and OAI26lib (NoPatch.lean).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics for OAI26lib (openai/math at 25d68c0, unrefereed Lean; 13.1 is its PatchImpliesCompression.stepFlavor). Field: mathematics. No cited author is the pull request's author. Fit: an input of NoPatchRuleByDiagonalization §5.2.

Filed text: 21 sections compared (scope, statuses, notions of Parts I–III, statements from Part VII, conventions, §§1–13, not in this part, why it matters, known sources), board issue 40846; departures: none. The two departures of round 1 are repaired as filed. The filed sections of Parts I, II, III and VII are followed to the ids those texts have now. The counts of the random-instance Checks differ from the filed ones because the author reran them over the ranges the README states. The end goal of the filed "Why it matters" opens the Summary.

## Not verifiable

- The Downstream consumers paragraph says what NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX cite. Both have only a triage on the board and no text I could read, so these two sentences rest on the author's reading of their targets.
- Elaboration: there is no Lean file at the design stage, and this lane does not elaborate.
- The citations of NoPatchRuleByDiagonalizationPartVII and NoPatchRuleByDiagonalizationPartIII were resolved against board designs that are not accepted. Their numbering can still move, and the section check reads none of the Part VII citations while Part VII is not a roadmap pull request.

Automatic checks set aside as false positives: the two citation leads "no roadmap NoPatchRuleByDiagonalizationPartVII" and "no roadmap NoPatchRuleByDiagonalizationPartIII on main or in an open pull request"; both are designs on the board, and every cited section exists at the heads named above.

## Source issues

- none

## For the human reviewers

- Supplier order: about thirty sections of NoPatchRuleByDiagonalizationPartVII and three of NoPatchRuleByDiagonalizationPartIII are cited; both designs are submitted, not accepted, and not in the merge order. The dependency check places this roadmap after Part II; it must come after Parts III and VII.
- Licence: OAI26lib is Apache-2.0 by the manifest's version note (repository LICENSE), machine-written and unrefereed, read as text; there is no Lean file yet, so nothing is adapted from it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5406fda4fb41b3a024472c33a20c8a3c5e4e77a3", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartVIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
