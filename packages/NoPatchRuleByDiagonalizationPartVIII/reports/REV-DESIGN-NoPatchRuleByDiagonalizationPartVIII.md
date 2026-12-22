<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42364#issuecomment-7945456082 -->
Review (claude) of 407c559

Verdict: needs_changes

**Source independence:** 12 passages compared with 1 source (the docstrings and headers of GrammarSocket, GrammarReset, Clip, GrammarExpand, GrammarStep and GrammarSpec against 0.1, 1.1, 1.2, 1.3, 1.4, the opening of Layer 2, 4.1, 5.1, 5.2, the opening of Layer 8, 10.1 and the Summary), none sharing more than three consecutive words; largest share OAI26lib, 44 of 44 locators; contents compared with the four files of OAI26lib: independent.

**Research link:** 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI Math Release (OpenAI, 2026); the failure of the patch rule feeds that collection's statements on divisor classes on surfaces over finite fields and on Ш over function fields. Rests on the README's Summary and OAI26lib (NoPatch.lean).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics for OAI26lib (openai/math at 25d68c0, unrefereed Lean; 13.1 is its PatchImpliesCompression.stepFlavor). Field: mathematics. No cited author is the pull request's author. Fit: an input of NoPatchRuleByDiagonalization §5.2.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed citations of Part III are re-pointed to PlanarPricesInPositiveCharacteristic or carried without their sections

   The filed text is the specification, and it cites Part III in three places. The notions paragraph of the filed text (board issue 40846) takes "the separator scheme of Part III §10" with its constant K = 1025^(32768a)·(8a + 1); the filed §12 lists "Part III §10 (the constant, for the remark)"; the filed §13 says that the classes are closed in "Part III §5 (PC, given (NS) of Part III §3(c)) and §10 (CS)". The design carries none of these as a citation of Part III. In the Check of 12.1 (line 868) and in the supplier contracts (line 998) the constant is cited at PlanarPricesInPositiveCharacteristic §2.2(e) instead; in the Comparison of 13.1 (line 894) Part III is named with no section, and (NS) is cited at PlanarPricesInPositiveCharacteristic §2.2(c). A citation re-pointed to a different roadmap is a departure from the filed text even though PlanarPricesInPositiveCharacteristic §2.2(e) does record the same constant.

   The reason the design gives no longer holds. It says Part III has no design, but the design of NoPatchRuleByDiagonalizationPartIII is now submitted on the board (head c1f131f), and I read it. Its §2.4 is the class (NS), its §3.4 the panel certificate and the class (PC), and its §7.4 the class (CS), which takes Q = 2a, b = 8a and K = 1025^(32768a)·(8a + 1). At shrink 12a that gives 1025^(393216a)·(96a + 1), the value the Check of 12.1 uses.

   The smallest change is in prose only, with no new Needs edge, since no route uses these sections:

   - in the Check of 12.1, "With the separator schemes of NoPatchRuleByDiagonalizationPartIII §7.4 at shrink ρ = 12a (the constant that PlanarPricesInPositiveCharacteristic §2.2(e) records), K = …";
   - in the Comparison of 13.1, "and in NoPatchRuleByDiagonalizationPartIII §3.4 for (PC), given (NS) of its §2.4, and §7.4 for (CS)";
   - in the supplier contracts, a line for NoPatchRuleByDiagonalizationPartIII naming §§2.4, 3.4 and 7.4 as compared in 12.1 and 13.1.

   That design is not accepted yet, so its numbering may still move; the citations follow it.

2. **F02** (P2) The filed remark that 9.3 does not use the soundness of the gate is lost

   The filed §9(b) (board issue 40846) ends "Neither (b) nor (c) uses that Γ is sound, and (b)(i) does not use w ≥ 1". Here (b) is 9.2 and (c) is 9.3. The design's sentence in 9.2 (line 676) reads "Neither (i) nor (ii) uses that Γ is sound, and (i) does not use w ≥ 1", which speaks of the two clauses of 9.2 only. With the remark gone, 9.3 is stated only under the layer's standing hypothesis that Γ is sound at S, which is weaker than what was filed: a reader who wants the budget of the outputs for a gate that is not sound is told nothing.

   The filed remark is true. In the library, the budget of the outputs (OAI26lib line 204, Step.budgeted) takes w ≥ 1, the bound on the terminals, N ≤ a·N′ and the bound on the depth, and no soundness hypothesis; neither do Step.descend and Step.bounds (lines 186 and 196). Step.fiber and Step.near do take it (lines 143 and 228).

   The smallest change is to restore the sentence as filed, in the design's numbering: "Neither 9.2 nor 9.3 uses that Γ is sound, and 9.2(i) does not use w ≥ 1."

**Summary.** The design needs changes, on two small points of fidelity to the filed text: the filed citations of Part III are re-pointed to another roadmap or carried without sections (R01), and a filed remark that 9.3 holds for a gate that is not sound is lost (R02). The mathematics is sound: all fifteen sampled sections and the headline statements agree with the OpenAI library declarations they cite, every Check I recomputed holds, and every cited supplier section exists and states what is used. There are three small corrections and four format notes, none blocking.

## C01 — The Needs lines cite NoPatchRuleByDiagonalization without the section sign, and the section check then reads none of those citations

Every Needs line and Dependencies paragraph writes that supplier as "NoPatchRuleByDiagonalization 3.3", with no sign (46 lines). The design chose this form when the supplier was only a board package and the signed form did not resolve. The supplier is now an open roadmap pull request (7807, head 665c444). I ran the section check on the design as it stands: it read the citations of PlanarPricesInPositiveCharacteristic only, so no citation of NoPatchRuleByDiagonalization on a Needs line was tested against that roadmap. On a copy with "NoPatchRuleByDiagonalization §3.3" throughout, the same check read them against the open head and reported no finding; the dependency check gave the same 273 edges and no problem in both forms.

So the signed form now passes and is the one the scheduler reads: write `NoPatchRuleByDiagonalization §<id>` on those lines. The bare citations of NoPatchRuleByDiagonalizationPartVII and NoPatchRuleByDiagonalizationPartII can stay until those two are roadmap pull requests, since their signed form still does not resolve.

## C02 — The list of formal statements in the Conventions is not the list of headline theorems in the Summary

The Conventions (line 27) call 0.1, 4.2, 4.3, 4.4, 5.4, 8.2, 12.1, 13.1 and 13.2 "the headline theorems" that the Lean file will state. The Summary gives four headlines: the compression input (13.1, 13.2), one round (9.3, 9.4), clipping (4.4) and the reset (2.3). Two of them, the round and the reset, are not in the list, and nothing says whether they can be stated. Three members of the list (4.2, 5.4, 8.2) are integer-arithmetic lemmas that the Summary does not name. The package will be held to the Summary's list, so say here, for 2.3 and for 9.3–9.4, either that they are stated or which carrier keeps them from being stated (the cut decks, catalogs and outputs of NoPatchRuleByDiagonalizationPartVII, presumably), and call the others what they are.

## C03 — The Check of 5.1 is labelled "the smallest parameters" at (a, K, M) = (2, 1, 0), but 5.1 allows a = 1

Parameters in 5.1 are a ≥ 1, K ≥ 1 and M, so the smallest are (1, 1, 0), where q = 8, β = 384 and γ = 768. The values in the Check (line 392) are correct for (2, 1, 0), which is the smallest case with a = 2^(p+1), the case the plan uses. Label it so.

## N01 — "the statements the filed text lists as (G1)–(G10)" in Scope and ownership (line 950) names a document a reader of the roadmap does not have; drop the clause or name the statements by their sections.

## N02 — The random-instance Checks of 4.2, 4.3, 4.4, 5.4, 6.3 and 10.1 report runs that a reader cannot repeat and do not say what a wrong variant would get wrong; the explicit witness beside each one does that work, and the counts could be dropped.

## N03 — The Conventions list NoPatchRuleByDiagonalizationPartVII §§2.3 and 7.1 among the sections used, but no Needs line and no contract names them; and the contracts name Mathlib `Fintype.prod_sigma`, `Finset.abs_sum_le_sum_abs` and `Nat.card` for 9.1, 4.3, 7.5 and 1.5, whose Needs lines do not.

## N04 — The statement of 9.4 uses budgets (1.4) and the extended gate (5.3), which its Needs line reaches only through 9.1 and 9.2; listing them would let 9.4 be scheduled from its own line.

## Verified sound

**Principles.** No route-specific shortcut: 0.1 is stated for every alphabet, Layer 1 over any Δ, 13.2 for every t. Nothing is re-planned: readings, kits, gates, compressions and the classes are cited at NoPatchRuleByDiagonalization, the calculus of records at NoPatchRuleByDiagonalizationPartVII, windows at NoPatchRuleByDiagonalizationPartII. Supply runs one way (checks below). There is no computational algorithm, no Lean file, no `set_option`, no machine path, no pull-request number and no gap token in the README. The one planned supplier statement (environment sockets) is stated in this roadmap as 0.1, with the sentence saying that it belongs with NoPatchRuleByDiagonalization §3.3; neither that roadmap, PlanarPricesInPositiveCharacteristic §2.2, the design of Part VII nor any open roadmap states it (searched by object: sockets of environments).

**Sources: the seeded sample.** All fifteen sampled sections were read against OAI26lib at commit 25d68c0, with the declarations their Locator lines name. Line numbers are those of the worker's extraction of each file.

| section | declaration read | agrees |
| --- | --- | --- |
| 0.1 | GrammarSocket.lean, Env.sock (268), Map.match_env (271), Map.match_env_of (284) | yes; the library does not ask V finite |
| 1.1 | GrammarReset.lean, Well (43): size, heat, charge, records | yes |
| 1.4 | GrammarReset.lean, volume (545), bill (548), Budgeted (568) | yes |
| 2.1 | GrammarReset.lean, Reset (88), Profile, Label, test, Tile, rule (104–132), deck (194), reset (316) | yes: peer, name, part, the bounds 2^((K+1)·2w) and 2^(2w) |
| 2.2 | GrammarReset.lean, realize, pass, sound (146), unique_lift (170), states (253), footprint (261) | yes |
| 4.1 | Clip.lean, Clip (133) | yes, the three clauses |
| 4.3 | Clip.lean, clip_prod (233) | yes: B, w > 0, 8B(C + 2) ≤ L, d ≤ 0, the three bounds 2^(Cw), err(CwN) |
| 5.2 | GrammarExpand.lean, GateOK (118), GateOK.nonpos (124) | yes |
| 5.3 | GrammarExpand.lean, Field4, Extended, four, gate (160), tariff (165) | yes: slopes 0, −1, 0, 1; limits N, λ·2w·N, N, 0 |
| 5.4 | GrammarExpand.lean, gate_ok (171), exponent_sum (188), accept_sum (208) | yes |
| 7.4 | GrammarExpand.lean, Correct.well (545) | yes: (K, 4096w, (K + 2)Z, 12n) under 12K ≤ w, buffer ≤ Z, open lifts |
| 9.1 | OAI26lib line 143 (Step.fiber) | yes: sparse minors, w > 0, sound gate, acceptance, volume ≤ N, err(4·2w·N) |
| 10.1 | OAI26lib lines 272–301 (area, width, cap, dim, quota, Plan) | yes, the eleven fields in the README's order |
| 10.2 | OAI26lib lines 305–386 | yes |
| 11.5 | OAI26lib line 514 (Plan.compress) | yes |

Also read for the headlines: Clip.lean expands_prod (297) for 4.4; GrammarExpand.lean Params (45–107), AltBounds (231), CanPatch (397), Correct (418), catalog (427), joint_value (594), joint_shrink (631); PatchSpec.lean CanExpand (65), PatchRule (80); GrammarSpec.lean Compression (84), HasCompression (118); OAI26lib lines 204 (budgeted), 228 (near), 402 (Stage), 680 (Params.plan), 709 (stepFlavor, which discards t ≥ 100, as 13.2 says); DiskSpec.lean PanelCert (37); SeparatorSpec.lean SepScheme (80), HasSeparator (95); NoPatch.lean no_patch (23). No locator was flagged as unverified by the author, and no text was unreadable.

**Adversarial pass.** Values recomputed by me, in exact integers or rationals.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, readings | dyadic, modulo 2 | ω(−1) = 1/2 and 0; μ = 2 and 2 | witness holds | none |
| 0.1 | one vertex, ports 0–1 paired; keys without ports | sockets ((λ,0),(λ,1)), ((λ,1),(λ,0)), ((λ,2),(λ,2)), ((λ,3),(λ,3)) distinct; without ports (λ,λ) four times, also realised by the paired map | iff holds; ports needed | none |
| 1.1 | heats 0, 1, 1, 1, w = 1 | 1 ≤ 2; 4 ≤ 4; 4 > 2^w | graded clause | none |
| 1.3 | (1, 0, 0, 0, 0); K = 0 | ℓ = 2^1002; overhead = 2^5018 + 2; 1 | Check true | none |
| 1.4 | I = ∅; q = 0 | volume 0, bill 0, exponent j; heat-1 record has mass 0 | Checks true | none |
| 1.5(iv) | one record, sockets (k, k), state with message (0, 1) at port 2 | paired socket ((2,0),(2,1)) ≠ its reverse; no full configuration; volume_1 = 1 > 0 | nonzero weight needed | none |
| 1.5(v) | N = 0; bound | I = ∅, 1 = 2^0 tuple; (2^w)^(N + #I) ≤ 2^(2wN) | holds | none |
| 2.1 | K = 0, w = 3 and 4 | 16·2^3 = 128 > 2^6; 16·2^4 = 256 = 2^8 | w ≥ 4 needed | none |
| 2.2 | two isolated copies of the one-vertex tile; V = ∅ | realised, not connected, equal names; empty map is no panel for b ≥ 1 | both hypotheses of (ii) needed | none |
| 2.3 | label count at b ≤ A | (b+1)·2(K+1)(2Z+1)^#Δ·(A+b+2)^1000·(A+2)^σ ≤ ℓ; tiles ≤ ℓ·(4ℓ)^4 | holds | none |
| 3.2 | j = 1; I = ∅ | bundle value 0 against 2·Π S; both sides ω(j) | j ≤ 0 needed | none |
| 4.1, 4.2 | 87,849 random Clip instances (B ≤ 3, L ≤ 6, w ≤ 3, N ≤ 5); e₁ = −5 at N = B = L = w = 1, d = 0 | 0 failures; −5 < −2 | holds; e_i ≥ −Lw needed | none |
| 4.3 | 2,570 random instances (B ∈ {1, 2}, C = w = 1, L ∈ {24B, 24B + 3}, N ≤ 3, d down to −LN − 1); d = −25, L = 24, N = 1 | 0 failures; 2^(−25) ≤ 1/2 | holds | none |
| 4.4 | 4·5 modulo 3 with 4 ~ (1, 0), 5 ~ (2); d < 0 | 20 − (1·2 + 0·2) = 18 ≡ 0; both sides 0 | holds | none |
| 5.1 | (2, 1, 0); (1, 1, 0) | q 16, β 1536, γ 3072, F 2000, C 28004, λ 688275456, η 4228764401664; at a = 1: q 8, β 384, γ 768 | values right, label wrong | C03 |
| 5.2 | Γ₀; gate of a compression | exponent j ≤ 0; \|g\| ≤ 1, \|l\| ≤ D in NoPatchRuleByDiagonalization §3.4 | holds | none |
| 5.3 | c(τ) = −3, j = −4, N = 0 | slope −1: 7 ≤ 0 false; slope +1: −4 ≤ −3 true with exponent −7 | sign pinned | none |
| 5.4 | 20,000 random instances with arbitrary λ, γ, w ≥ 0; c(τ) = −3, m = 2, e = −1, j = 1, N = 5, w = 1; w = 0, N = 1 | 0 failures of (i), (ii); −2 ≤ 0, 2 ≤ 5, 2 ≤ 10λ, 0 ≤ 5, −3 ≤ 0, exponent −3; limit 1 > S = 0 | holds; (iii) needs w ≥ 1 | none |
| 6.3 | cooled: q·q^(h∸1) ≤ q^h + q at h = 0, 1; five cold records, one port, a = 1; fresh at heat K | q ≤ 1 + q; 20 > 17; 4a·12K·q^K = β | case split needed | none |
| 7.2, 7.4 | h = 0; record count | 6 + 2000 ≤ 4096; 2^(5w)·12K < 2^(6w) for 12K ≤ w | holds | none |
| 7.5, 8.1 | K = 1 | 12KF = 24000 ≤ 28004; 2F + 4 = 4004 ≤ 28004 | holds | none |
| 8.2 | sums | 4a·Σm′ ≤ 3N + β(N/2β + N/2β) = 4N; d + Σe ≥ −2λ·2w·N | holds | none |
| 9.3 | a = 1; soundness | N ≤ N′, no shrink; no soundness hypothesis in the library's statement | filed remark true | R02 |
| 9.4 | I = ∅ | κ_Γ(j, 0) and κ_Γ⁺(j, 0) differ only for j < −λ·2w·N, by 2^j ≤ 2^(−2N); 0 modulo m | holds | none |
| 10.1, 10.2 | 1,728 toy values (p ≤ 2, K ≤ 3, M ∈ {0, 5}, t ≤ 3, z ≤ 2, T ≤ 8); (11) at K = 1, t = 0 | width(T) = B(t+13), quota(r) = a·quota(r+1), depth = 4λ·N·B(p+z+t+15), unfolded (5): 0 failures; T = 8: 412.68 > 256; T = 9: 464.26 ≤ 512 | holds | none |
| 11.2, 11.3 | stage arithmetic | #Δ = 1 = dim(0); #Δ + 4 ≤ dim(r+1); 2^(−q) + 2^(−2q) ≤ 2^(−(q−1)) | holds | none |
| 12.1 | degrees; separator constant | 12^T·B(p): 2 + 2 + 1 = 5; ℓ: 23 + 23 + 1 = 47; overhead 101; log₂ K = 7865435.0416 at a = 2, about 2,367,732 digits | Checks true | R01 (the citation only) |
| 13.1, 13.2 | t = 0; the library's term | width B(0) = 1; the term discards t ≥ 100 | holds | none |

**Duplication audit.** Mathlib names opened at the pin: `Fintype.prod_sum` (Mathlib/Algebra/BigOperators/Ring/Finset.lean), `Filter.atTop` (Mathlib/Order/Filter/AtTopBot/Defs.lean), `Filter.comap` (Mathlib/Order/Filter/Defs.lean), `Filter.eventually_atTop` (Mathlib/Order/Filter/AtTopBot/Basic.lean), `Filter.eventually_comap` (Mathlib/Order/Filter/Map.lean), `Finset.abs_sum_le_sum_abs` (Mathlib/Algebra/Order/BigOperators/Group/Finset.lean), `Fintype.prod_sigma` (Mathlib/Data/Fintype/BigOperators.lean); all exist. Tau Ceti at the pin has none of the objects. Searched in the open roadmaps and on main by object: cut decks, extended gates, well kits, sockets of environments have no other owner; cost gates and separator schemes occur only in the suppliers this design cites. The implication of 13.1 is stated without the classes by ArithmeticTensorPricesPartII §8.1(c) and PlanarPricesInPositiveCharacteristic §2.4 (c_m) and named with them by NoPatchRuleByDiagonalization §4.3; this roadmap owns its route only, as that §4.3 assigns. No open pull request changes this roadmap, drops an id it cites, or is a second copy.

Overlap check: read NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII; the statement (I2_φ) is owned by NoPatchRuleByDiagonalization §4.3 and its class-free forms by the other two, the route by this roadmap; nothing else shared.

**Supplier order.** Dependency check:

    candidate: NoPatchRuleByDiagonalizationPartVIII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
    depcheck: 77 roadmaps, 273 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (pull request 7654 at 36ed10d)
    sections: 0 finding(s) against c8b7634809e2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD and no CYCLE line. NoPatchRuleByDiagonalizationPartVII is a design submitted on the board, not accepted and not in the merge order; the check does not see it, and this roadmap must be ordered after it (see the last section). It cites no section of this roadmap as a supplier, and neither does NoPatchRuleByDiagonalization, so there is no cycle.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 4.3, 4.4, 8.1, 9.4, 11.3 | NoPatchRuleByDiagonalization §§1.1, 1.2 | pull request 7807 at 665c444 | yes: ω_φ, μ_φ, expansion; nearness with (b)(i)–(iv) | |
| Layers 10–12 | NoPatchRuleByDiagonalization §1.3 | same head | yes: scales, T > 10^5000, T^f < 2^T | |
| 2.2, 3.1, 11.5 | NoPatchRuleByDiagonalization §§2.1, 2.3 | same head | yes: panels with b terminals (the dart at port 0 of a terminal vertex a stub), cuts of shrink a and block size K | |
| 1.2, 2.1, 6.2, 6.3, 7.5, 13.1 | NoPatchRuleByDiagonalization §3.2 | same head | yes: local rules, smallness, partition functions, pieces on at most 3s vertices, PR_φ with the clause 6.2 names | |
| 0.1, 1.1, 1.5, 2.1, 2.2, 3.1 | NoPatchRuleByDiagonalization §3.3 | same head | yes: sockets, realisation, (a)(ii), kits with heat, decks, full kits | |
| 1.1, 1.4, 3.1, 3.2, 5.2–5.4, 8.1, 11.1, 11.4, 13.1 | NoPatchRuleByDiagonalization §3.4 | same head | yes: acceptance c(δ) + g(δ)·j ≤ l(δ), exponent j + c(τ), bundle values, compressions with \|g\| ≤ 1, \|l\| ≤ D, CP_φ for t ≥ 100 | |
| 2.1, 2.3, 7.1, 9.1, 9.2, 11.3, 11.5, 13.1, 13.2 | NoPatchRuleByDiagonalization §§4.1, 4.3 | same head | yes: (PC), (OL), (SR), (CS); (I2_φ) with its route assigned to Part VIII | |
| 1.4, 1.5, 2.2, 3.1 | NoPatchRuleByDiagonalizationPartVII §§1.1, 2.1, 2.2, 2.4 | board design, head be706bc | yes: masses, realisations are panels, projections, 2.2(b), the unique-lift criterion | design not accepted |
| 1.5, 2.1, 2.2, 11.3, 11.4 | NoPatchRuleByDiagonalizationPartVII §§3.1–3.3 | same head | yes: 3.1(b), 3.2(a) and (c) with 16·#X and 8·#{P}, at most 8·#records keys | |
| 1.5, 7.4, 9.3, 9.4 | NoPatchRuleByDiagonalizationPartVII §§4.1–4.3 | same head | yes: 4.1(a), 4.2(a), 4.3(b) | |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §§5.1, 5.2 | same head | yes | |
| 1.5, 6.3 | NoPatchRuleByDiagonalizationPartVII §§8.1, 8.2 | same head | yes: 8.1(d); 8.2(iii) with (m + 2)^(n + #I) | |
| 1.2, 2.1, 2.2, 6.1, 6.3, 7.2, 7.3, 7.5 | NoPatchRuleByDiagonalizationPartVII §§9.1–9.3 | same head | yes: the guarantee of a cut deck, layouts with an open lift along the ports, k_d ≥ 1 without terminals, (#records + 1)^K descriptors | |
| 6.3, 7.1, 7.5, 9.1, 9.2 | NoPatchRuleByDiagonalizationPartVII §§11.1–11.4 | same head | yes: 11.1(a), 11.2(c), 11.3(a), the factorised weight and 2^(2l·Σk) boundaries | |
| 6.1, 6.3, 6.4, 7.1, 7.2, 7.4, 9.1, 9.2, 9.4 | NoPatchRuleByDiagonalizationPartVII §§12.1, 12.2, 13.1, 13.2 | same head | yes: alternatives, catalogs, charges at one vertex, the bijection of choices, the accounting | |
| 6.3 | NoPatchRuleByDiagonalizationPartII §3.3 | board package, head 189c723 | yes: windows and substitution, the same definition as Part VII's own 0.4 through which its 12.1 defines alternatives | |
| 13.1 (comparison) | NoPatchRuleByDiagonalizationPartII §§3.2(b), 4.3 | same head | yes: (OL), (SR) | |
| Conventions, 0.1, 2.1, 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | pull request 7654 at 36ed10d | yes: environments, (a), (b), (d) with its three clauses, (e) with K = 1025^(32768a)·(8a + 1) | |
| 13.1 (comparison) | PlanarPricesInPositiveCharacteristic §2.4; ArithmeticTensorPricesPartII §8.1(c) | 36ed10d; pull request 6991 at 571f6d5 | yes: (c_m); (c) | |
| 12.1, 13.1 (comparison) | NoPatchRuleByDiagonalizationPartIII | board design, head c1f131f | not cited by section | R01 |

**Completeness.** Every section has its hypotheses, a Locator line, a Needs line and a route marked "in full"; every layer ends with Examples and Dependencies. The layers are the roadmap's own: thirteen layers against four library files, Layer 1 drawn from both ends of GrammarReset.lean and Layer 0 from GrammarSocket.lean; the order 4 → 5 → 6 → 7 → 8 → 9 → 11 → 13 is forced by the Needs lines (5.4 needs 4.1; 6.1 needs 5.1; Layer 7 needs 6.4; 8.1 needs 4.4 and 5.4; 9.1 needs 7.5 and 8.1; 11.3 needs 2.3, 6.4, 7.4, 9.3, 9.4; 13.1 needs 11.5 and 12.1). No layer is named after a file, and no sentence says the roadmap follows a source. This is a design: there is no Lean file, and this lane does not elaborate.

**Headline theorems.** From the Summary: the compression input (13.1, 13.2), one round (9.3, 9.4), clipping (4.4), the reset (2.3). Each is a section with the Summary's hypotheses. The planned Lean list differs from this list (C02). No padding probe applies at the design stage.

Downstream use: 13.1, the input (I2_φ) that NoPatchRuleByDiagonalization §4.3 assigns to this part, 8 clauses: the four classes → NoPatchRuleByDiagonalization §4.1; a reading φ → its §1.1; PR_φ → its §3.2, with the clause named in 6.2; for all p, z and t ≥ 100 some T₀ → 12.1; a scale with T ≥ T₀ → its §1.3; a family of slabs with a terminal each, within size B(p) and width B(t) → its §3.4; a compression with parameters z, t → 11.5 through 11.1–11.4; CP_φ → its §3.4.
Downstream use: 12.1, the threshold of the plan, 5 clauses: parameters with a = 2^(p+1) → 5.1; E for all large W → 6.2 and Mathlib `Filter.atTop`; z, t, σ → 10.1; some T₀ → the degree count of 12.1; the plan at every scale with T ≥ T₀ → 10.1.
Downstream use: 0.1, environment sockets, 4 clauses: an alphabet Λ and environments → PlanarPricesInPositiveCharacteristic §2.2; the socket of an environment → 0.1; realisation by a port map → NoPatchRuleByDiagonalization §3.3; the environments of the labelling by the centres → 0.1.

Source independence: 12 passages compared with 1 source (the docstrings and headers of GrammarSocket, GrammarReset, Clip, GrammarExpand, GrammarStep and GrammarSpec against 0.1, 1.1, 1.2, 1.3, 1.4, the opening of Layer 2, 4.1, 5.1, 5.2, the opening of Layer 8, 10.1 and the Summary), none sharing more than three consecutive words; largest share OAI26lib, 44 of 44 locators; contents compared with the four files of OAI26lib: independent.

Research link: 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI Math Release (OpenAI, 2026); the failure of the patch rule feeds that collection's statements on divisor classes on surfaces over finite fields and on Ш over function fields. Rests on the README's Summary and OAI26lib (NoPatch.lean).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics for OAI26lib (openai/math at 25d68c0, unrefereed Lean; 13.1 is its PatchImpliesCompression.stepFlavor). Field: mathematics. No cited author is the pull request's author. Fit: an input of NoPatchRuleByDiagonalization §5.2.

Filed text: 21 sections compared (scope, statuses, notions of Parts I–III, statements from Part VII, conventions, §§1–13, not in this part, why it matters, known sources); departures: R01, R02. The slip "PlanarPricesInPositiveCharacteristic §1(b)(c_m)" is rightly followed to its §2.4; the filed sections of Part I, Part II and Part VII are followed to the ids those texts have now; the end goal of the filed "Why it matters" opens the Summary.

## Not verifiable

- The Downstream consumers paragraph says what NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX cite (0.1 and 2.2(i); 13.1 and 12.1). Neither has a text on the board that I could read, so these two sentences rest on the author's reading of their targets.
- Elaboration: there is no Lean file at the design stage, and this lane does not elaborate.
- The citations of NoPatchRuleByDiagonalizationPartVII, NoPatchRuleByDiagonalizationPartII and NoPatchRuleByDiagonalizationPartIII were resolved against board texts that are not accepted (Part VII, Part III) or not yet a roadmap pull request (Part II); their numbering can still move.

Automatic checks set aside as false positives: the two citation leads "no roadmap NoPatchRuleByDiagonalizationPartVII" and "no roadmap NoPatchRuleByDiagonalizationPartII on main or in an open pull request"; both are board packages, and every cited section exists at the heads named above.

## Source issues

- none

## For the human reviewers

- Supplier order: about thirty sections of NoPatchRuleByDiagonalizationPartVII are cited; its design is submitted, not accepted, not in the merge order. The dependency check places this roadmap after Part II; it must come after Part VII.
- Licence: OAI26lib is Apache-2.0 by the manifest's version note (repository LICENSE), machine-written and unrefereed, read as text; there is no Lean file yet, so nothing is adapted from it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "407c559cbecc8bf212c72328da47291a07152c9f", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartVIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
