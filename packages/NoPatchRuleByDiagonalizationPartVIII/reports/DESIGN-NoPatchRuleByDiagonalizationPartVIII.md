# Design report: NoPatchRuleByDiagonalizationPartVIII

A Part II of NoPatchRuleByDiagonalization (`parent` in `plan.json`): the eighth of the ten parts, writing the route of the input (I2_φ) of NoPatchRuleByDiagonalization §4.3, "given (PC), (OL), (SR) and (CS), the patch rule implies the compression property", in both readings at once. Files: `packages/NoPatchRuleByDiagonalizationPartVIII/design/README.md`, `packages/NoPatchRuleByDiagonalizationPartVIII/design/plan.json`, `packages/NoPatchRuleByDiagonalizationPartVIII/sources.toml`. `validate_plan` returns `[]`; `design_summary` reads "design of NoPatchRuleByDiagonalizationPartVIII: 14 layers, 44 targets, 47 tests, 1 gap (1 for suppliers)".

## What the design covers

- **Layer 0** (added): environment sockets over any alphabet (0.1), the general form of filed §2(b)(i) (triage G1).
- **Layers 1–13 = filed §§1–13**, section N.m = clause (x) of §N, x the m-th letter (the family convention of Parts IV and VII): invariants and accounting (1.1–1.5); the reset deck, its certification, the reset theorem (2.1–2.3); slabs as kits and the initial gate (3.1, 3.2); clipping (4.1–4.4); parameters, sound gates, the extended gate and tariffs (5.1–5.4); bounded alternatives, the expansion clause E, cooled and fresh alternatives, correct catalogs (6.1–6.4); the output bounds (7.1–7.5); joint value and joint shrink (8.1, 8.2); one round on a bundle (9.1–9.4); the schedule and the plan (10.1, 10.2); stages and the compression (11.1–11.5); the plan at large scales (12.1); the compression input (13.1) and its form for every t (13.2, triage G2).
- Every route is the library's, written out; every section has "Route detail: in full" (13.1, 13.2: "in full, given the classes").
- Consumers' citations: Part X's §13 → 13.1, §12 → 12.1; Part IX's §2(b)(i) → 2.2(i), general form 0.1.

## Suppliers and the merge order

| Supplier | State | Form on Needs lines | Sections used |
| --- | --- | --- | --- |
| NoPatchRuleByDiagonalization | board package accepted (jobs PR #42076, head 5751f3d); merge order 526 | bare (`NoPatchRuleByDiagonalization 3.3`) | 1.1, 1.2, 1.3, 2.1, 2.3, 3.2, 3.3, 3.4, 4.1, 4.3 |
| NoPatchRuleByDiagonalizationPartVII | design submitted (jobs PR #42239, head 8cafdb6), **not accepted, not in the merge order** | bare | 1.1, 2.1, 2.2, 2.4, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 8.1, 8.2, 9.1–9.3, 11.1–11.4, 12.1–12.3, 13.1, 13.2 |
| NoPatchRuleByDiagonalizationPartII | design accepted (board main); merge order 549 | bare | 3.3 (windows, substitution) |
| PlanarPricesInPositiveCharacteristic | open roadmap PR #7654 (36ed10d); merge order 524 | signed (`§2.2`) | §2.2; §2.4 compared |
| ArithmeticTensorPricesPartII | open roadmap PR #6991; merge order 521 | prose only | §8.1(c) compared |

**Bare form.** On a test README, signed citations of NoPatchRuleByDiagonalizationPartVII and NoPatchRuleByDiagonalizationPartII gave `UNRESOLVED: … no roadmap has that name`; the bare form (name repeated per id, items separated by `;`) gave 0 findings. Part I is cited bare as Part VII's design does. Prose keeps `§`. This departs from the brief's sign rule on Needs lines and Dependencies paragraphs; restore the signs when the suppliers reach main.

**Part VII is not yet in the merge order.** The filed text rests every route on Part VII's statements (G1)–(G10) ("route: Part VII"; "Status: T1, given the statements of Part VII"; "Not in this part: the routes of (G1)–(G10)"), and the triage (C3) forbids a second statement of them. So they are cited, not moved down: moving them would restate about 30 sections of Part VII and give every object two owners. (Part VII's own design moved three sections of Part II down; doing that here would restate a whole roadmap.) The depcheck ignores the Part VII edges while Part VII is unordered. In a scratch copy of the merge order with Part VII inserted after Part II, the same README gives "checked as if placed after NoPatchRuleByDiagonalizationPartVII … 0 problem(s)". So the edges are kept once Part VII is ordered. **For the worker and the maintainers:** this roadmap must be ordered after NoPatchRuleByDiagonalizationPartVII, so Part VII's design should be accepted and inserted first. If this design is accepted first, the intake places it after Part II, and a later insertion of Part VII after Part II would give an UPWARD edge.

**Duplication between Part VII and Part II.** Part VII's 0.3–0.4 duplicate Part II's 3.3, now accepted and ordered. This roadmap cites Part II 3.3 for substitution, as filed ("Part II §4(a)"); Part VII 12.1 defines alternatives through its own 0.4, the same notion. Part VII's design should cite Part II 3.3; this is not Part VIII's to settle.

## Dependency check

    candidate: NoPatchRuleByDiagonalizationPartVIII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
    depcheck: 74 roadmaps, 265 edges, 0 problem(s)

No UPWARD or CYCLE line. With Part VII inserted in a scratch order: "checked as if placed after NoPatchRuleByDiagonalizationPartVII", 266 edges, 0 problems.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
    sections: 0 finding(s) against 1363a4325d69 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

A mechanical scan, comparing the own ids each section's statement and route use with its Needs line, and each Dependencies sentence with its section's Needs line, leaves only forward pointers (1.1 → 1.5, 1.2 → 5.1 and 6.3, 1.3 → 2.2, 4.4 → 6.3), which are not needs. `roadmaps resolve` lists only the citations of the three board-only suppliers (Part I, Part VII, Part II), which I checked against the files named above. No backticked own Lean name occurs in the README. The Mathlib names (`Fintype.prod_sum`, `Filter.atTop`, `Filter.comap`, `Filter.eventually_atTop`, `Filter.eventually_comap`, `Finset.abs_sum_le_sum_abs`, `Fintype.prod_sigma`, `Nat.card`) were checked in the pinned Mathlib source at the files the contracts name. No never-cite roadmap name occurs.

## Ownership against open work

- `roadmaps grep --readme-only` (mega-PRs filtered), on main and every open head: "cut deck", "compression round", "extended gate", "environment socket", "socket of the environment" and "cooled alternative" match nothing. "patch rule implies" matches only ArithmeticTensorPricesPartII §8.1(c), compared in 13.1. "panel certificate" matches only PlanarPricesInPositiveCharacteristic §2.2(d), cited. "tariff" matches only ArithmeticTensorProductFormula's nonarchimedean tariffs, another object. "product of expansions" matches nothing outside the mega-PRs.
- Board: Part VII's design owns the calculus of records; its "Not in this part" leaves to this roadmap the construction of cut decks, the catalogs built from the patch rule, the gate and the schedule. Part II owns windows and substitution, which are cited. Part IV's design (grids, slabs of bits) and the Part VI triage (clipping of a single expansion, its filed §13) share no object.
- `roadmaps overlaps NoPatchRuleByDiagonalizationPartVIII`: "No roadmap … on main or in an open roadmap pull request" (new roadmap).
- Environment sockets (0.1): no roadmap states them. They belong with NoPatchRuleByDiagonalization §3.3 (sockets) read on PlanarPricesInPositiveCharacteristic §2.2 (environments). Neither is on main, so the statement is an own section with that sentence and the gap below. Part IX uses the same step later.

## Notions moved down

None. Part VII is cited, not moved down (above).

## Proposed Part IIs

None.

## Gaps

- `environment-sockets` (supplier: this roadmap, section "Layer 0: Environment sockets (0.1)"; needed by 2.1, 2.2): a port map realises the sockets of a family of environments over any alphabet exactly when each is the environment of the labelling by their centres. Its home would be NoPatchRuleByDiagonalization §3.3, a board package that is not on main, so it is an own section that says where it belongs.

## Sources

- OAI26lib, commit 25d68c0, through the sources service, all read: GrammarStep (`OAI26lib` cache), GrammarReset, Clip, GrammarExpand, GrammarSpec, PatchSpec, PatchLocal, GrammarSocket, Flavor, Near. Each Locator declaration was found in these files. Witness lines in the worker's extractions, including the definitions I restated, are: GrammarReset lines 43–52 (Well, Well.card), 60–67 (Ready), 72–75 (overhead), 568–572 (Budgeted), 626–655 (Ready.count, Well.tiny_trim); Clip lines 133–134 (Clip), 233–246 (clip_prod), 297–311 (expands_prod); GrammarExpand lines 45–107 (Params and its constants), 160–166 (gate, tariff), 231–239 (AltBounds), 397 (CanPatch), 418–425 (Correct); GrammarStep lines 272–301 (schedule, Plan), 402–416 (Stage), 709–717 (stepFlavor); GrammarSocket lines 268–286 (Env.sock, Map.match_env, Map.match_env_of); PatchLocal lines 93–94 (Map.abs_partition_le).
- `sources.toml`: one entry (OAI26lib), cited for every section; `sources check`: 0 problems. No book or paper is cited, as filed. No text was unreadable; no `needs-references.toml` request.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: readings | φ dyadic, modulo 2 | ω(−1) = 1/2 and 0; μ = 2 in both | witness pinned | Conventions |
| 0.1 environment sockets | one vertex, ports 0–1 paired, 2, 3 stubs; keys without ports | four distinct sockets, one realising map; without ports, (λ, λ) four times, realised also by the map pairing 0 and 1 | holds; ports needed | two Checks |
| 1.1 well | heats 0, 1, 1, 1 at w = 1 | 1 ≤ 2, 4 ≤ 4, 4 > 2^w in all | the clause is graded | Check |
| 1.2 ready | K = 0 | (#R + 2)^0 = 1 ≤ 2^w for every deck | vacuous at K = 0 | Check; 1.5(v) keeps K ≥ 1 |
| 1.3 overhead | (1, 0, 0, 0, 0); K = 0 | ℓ = 2^1002, overhead = 2^5018 + 2; overhead(0, …) = 1 | monotone factor by factor | Checks |
| 1.4 budgets | I = ∅; q = 0 | volume 0, ex = j; a heat-1 record has volume_0 = 0 | q ≥ 1 needed in 1.5(ii) | Checks |
| 1.5(i)–(vi) | N = 0; w = 2, K = 1, one deck, N = 2; trim at K = 1, w = 2; deck whose state carries (0, 1) at a stub | 1 = 2^0; (2 + 2)^3 = 64 ≤ 2^8; 16 records, 8·16 = 2^7 keys at W′ = 7; weight 0, volume 1 > 0 | holds; (iv) needs weight ≠ 0 | Checks |
| 2.1 messages | K = 0 at w = 3 and w = 4 | 16·2^3 = 128 > 2^6 at w = 3; 16·2^4 = 256 ≤ 2^8 at w = 4; 8·2^w ≤ 2^(2w) from w = 3 | w ≥ 4 needed at K = 0 | hypothesis kept as filed |
| 2.2 tiles | two copies of the one-vertex tile on two isolated vertices; V = ∅; labels at A = b = 1, K = Z = #Δ = σ = 0 | realised, not connected, equal names; empty map no panel; labels = ℓ = 4·4^1000 | (ii) needs ≤ 1 root and V ≠ ∅; bound tight | Checks |
| 2.3 reset | composition of 2.2(iv), (v) | — | holds | none |
| 3.1 slab kit | one vertex, states of weights ±1; message (0, 1) at a stub | S(0) = 1, S(1) = −1; the blocked state gives S(1) = 0 | holds | Checks |
| 3.2 initial gate | j = 1; I = ∅ | bundle value 0 vs 2·Π S; both ω(j) | j ≤ 0 needed | Checks |
| 4.1 Clip | I = ∅ | Clip ⇔ −LwN ≤ d ≤ 0 | — | Check |
| 4.2 | 2,072 random; I = {1}, N = B = L = w = 1, d = 0, e = −5 | 0 failures; −5 < −2 | e_i ≥ −Lw needed | Checks |
| 4.3 dyadic | 2,940 random (exact rationals); d = −25, L = 24, N = 1 | 0 failures; 2^(−25) ≤ 1/2 | holds | Checks |
| 4.4 every reading | 2,000 random modulo 2, 3, 5; 4·5 modulo 3 | 0 failures; 20 − 2 = 18 ≡ 0 | holds; bounds unused modulo m | Checks |
| 5.1 parameters | (2, 1, 0) | ρ 24, q 16, β 1536, γ 3072, F 2000, C 28004, λ 688275456, η 4228764401664 | 2M < λ ≤ η | Check |
| 5.2 sound gates | Γ₀; accepted (j, c) = (−2, c(τ) = 1) | ex = −1 ≤ 0 | holds | Checks |
| 5.3 extended gate | slope at neg: c(τ) = −3, j = −4 | correct: 7 ≤ 0 false (rejects); slope +1: −4 ≤ −3 (accepts), ex = −7 | sign pinned | Check |
| 5.4 tariff lemma | 20,000 random; witness Δ = {τ}, c = −3, m = 2, e = −1, j = 1, N = 5; w = 0 | 0 failures; ex = −3 = (1 − 3) − 1; vol limit 1 > S = 0 | (iii) needs w ≥ 1 | Checks |
| 6.2 clause E | modulo m, W ≥ 1 and W = 0 | (−λ′ + M)W < 0 < η′W; at W = 0 both widths 0 | consistent | Check |
| 6.3 alternatives | 1,029 cooled cases; five cold records with one port at a = 1, w ≥ 1; fresh window e_j > −λw ≥ (−λ + M)·2w | 0 failures; 20 > 17; needs λ ≥ 2M, given by λ > 2M | the case split is needed | Checks |
| 6.4 catalog | composition | — | holds | none |
| 7.1–7.4 | stage arithmetic 4096·width(r) = width(r + 1), (K + 2)·cap(r) = cap(r + 1), 12·area(r) = area(r + 1); h = 0 | 6 + 2000 ≤ 4096 | holds | Check (7.2) |
| 7.5 factor bound | K = 1 | 12KF = 24000 ≤ C = 28004 | holds for every K (C − 12KF = 2F + 4) | Check |
| 8.1 joint value | (2, 1, 0) | 2F + 4 = 4004 ≤ 28004 | holds | Check |
| 8.2 joint shrink | budgets summed | 4a·Σm′ ≤ N + N + N + β(N/2β + N/2β) = 4N | holds | none |
| 9.1–9.3 | a = 1 | N ≤ N′: no shrink | plan needs a ≥ 2 | Check (9.3 via 9.4 Checks) |
| 9.4 bundle values | I = ∅ | κ_Γ(j, 0) vs κ_Γ⁺(j, 0) differ only for j < −λ·2wN, by 2^j ≤ 2^(−2N); 0 modulo m | holds | Check |
| 10.1 plan | 5,184 toy values; sufficient conditions (604, 333, 72 cases); (11) at K = 1, t = 0 | 0 failures; T = 8: 412.68 > 256, T = 9: 464.26 ≤ 512 | holds | Checks |
| 10.2 lemma | toy values above | quota(r) = a·quota(r + 1), quota(T) = N·B(z)·B(1) | holds | none |
| 11.1–11.5 | #Δ + 4 ≤ dim(r + 1); P_T needs T ≥ 1 | 1 + 4r + 4 = 1 + 4(r + 1); every scale T > 10^5000 | holds | noted in 11.4 route |
| 12.1 | degree rules; separator constant at p = 0 | degrees 5, 23, 23, 47, 101, 15; K = 1025^786432·193, log K = 7865435.0416, ≈ 2,367,732 digits | T₀ > K, not explicit | Checks |
| 13.1, 13.2 | t ≥ 100 unused; t = 0 | rules small at width B(0) = 1; kits ≤ 2^(B(100)) records | general form holds | 13.2 added |

Generality: 0.1 is stated for every alphabet. 13.2 is stated for every t. Layer 1 works over any Δ; Layer 2 needs Δ finite (profiles are counted), as filed. The classes stay hypotheses as filed (triage: no unconditional form). The bound on partition functions (C7) is a route step of 7.5.

## Filed text

| Filed section | Where in the design | Status |
| --- | --- | --- |
| Scope paragraph (route of (I2_φ), rounds, the ten parts) | Summary; Conventions; Downstream consumers | reworded; the list of the ten parts is not repeated (the Summary names this part as the eighth) |
| What the statuses mean (T1, proved in the collection's Lean development) | Conventions "Reading the library"; Locator lines; "Route detail: in full" in every section | reworded |
| Notions of Parts I–III | Conventions | cited: Part I's filed §§1, 2, 4, 6, 7, 9, 10(a), 11 followed to its package ids 1.1, 1.2, 1.3, Layer 2 and 2.1, 3.2, 3.3, 3.4, 4.1, 2.3, 4.3; environments, panel certificates and separator schemes cited at PlanarPricesInPositiveCharacteristic §2.2, (d), (e), where Part I takes them; Part II §4(a) followed to Part II 3.3; "the separator scheme of Part III §10" and its constant cited at PlanarPricesInPositiveCharacteristic §2.2(e) (Part III has no design and is not in the merge order) |
| From Part VII: (G1)–(G10), §5(a)–(b), name map | Conventions "The calculus of records"; Needs lines | cited: NoPatchRuleByDiagonalizationPartVII (G1) 1.1, 8.1; (G2) 2.1, 2.2, 2.4, 3.1; (G3) 3.2(c); (G4) 3.3; (G5) 4.1–4.3; (G6) 9.1; (G7) 9.2, 9.3, 11.4; (G8) 7.1, 11.1–11.4; (G9) 12.1–12.3, 13.1, 13.2; (G10) 8.2(iii); §5(a)–(b) 5.1, 5.2. Bare form; the supplier is a submitted design not yet in the merge order (above) |
| Conventions | Conventions "Notation", "Numbering", "Reading the library" | reworded |
| §1(a)–(e) | 1.1–1.5 | same |
| §2 setting | Layer 2 standing setting | same |
| §2(a) | 2.1 | reworded (sockets as environment sockets, 0.1) |
| §2(b)(i)–(v) | 2.2 | same; general form of (i) added as 0.1 |
| §2 "Hence …" | 2.3 | same |
| §3(a) | 3.1(a), (b) | reworded (split into two clauses) |
| §3(b) | 3.2 | same |
| §4(a)–(d) | 4.1–4.4 | same |
| §4 Check (computed) | Checks of 4.2–4.4 | reworded: recomputed on own samples (2,072, 2,940, 2,000 instances); the filed counts (4,000, 2,000, 5,353) come from another sample |
| §5(a)–(d) | 5.1–5.4 | same |
| §5 Check (computed) | 5.4 Checks | reworded: own sample of 20,000 |
| §6(a)–(d) | 6.1–6.4 | same |
| §7(a)–(e) | 7.1–7.5 | same; the partition-function bound kept as a route step (C7) |
| §8(a), (b) | 8.1, 8.2 | same |
| §9 setting, fibre, (a)–(d) | Layer 9 setting, 9.1–9.4 | same |
| §10 schedule, (a) with unfolded forms | 10.1 (unfolded forms as API) | same |
| §10(b) | 10.2 | same |
| §10 Check (computed) | 10.1 Checks | reworded: own toy values (5,184 for the identities; 604, 333 and 72 cases for the sufficient conditions of (3), (10) and (5)); the filed 1,296 values come from another range |
| §11(a)–(e) | 11.1–11.5 | same |
| §12 | 12.1 | same ("for all z, t, σ" made explicit) |
| §12 Recomputed (exact) | 12.1 Checks | same (recomputed: degrees; log K = 7865435.0416 ∈ [7865435.03, 7865435.05]) |
| §13 statement and route | 13.1 | same; the general form for every t added as 13.2 |
| §13 sentence on ArithmeticTensorPricesPartII §8.1(c) and PlanarPricesInPositiveCharacteristic "§1(b)(c_m)" | 13.1 Comparison | corrected slip: PlanarPricesInPositiveCharacteristic §2.4 (c_m) (no §1(b) with that content at #7654) |
| §13 Needs items Part II §§3(d), 5(c); Part III §§3(c), 5, 10; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §1(b) | 13.1 Comparison | moved: these are where the classes are closed and the class-free forms; no step of the route uses them, so they are a comparison, not needs (triage C4, C5). Part II §3(d) → its 3.2(b), §5(c) → its 4.3; Part III named without ids (no design) |
| §13 Check | 13.1 Checks | reworded |
| Not in this part | Scope and ownership, "Not in this part" | same |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml; Locator lines | reworded: cited by file and declaration, not by line (triage C6) |

## Beyond the filed text

- 0.1, environment sockets over any alphabet (triage G1), and the gap record placing it.
- 13.2, the compression conclusion for every t (triage G2).
- Checks added: those of 0.1, 1.1–1.5, 2.2, 3.1, 3.2, 4.1, the second Checks of 4.2–4.4, 5.1–5.3, the second and third Checks of 5.4, 6.2, 6.3, 7.2, 7.5, 8.1, 9.4, 10.1 (condition (11)), 13.2.
- Explicit definitions of panel certificates and separator schemes in Conventions, restating PlanarPricesInPositiveCharacteristic §2.2(d), (e).
- Supplier contracts with Mathlib names; the Downstream consumers list.

## Doubts about the filed text

- Plain slip corrected: "PlanarPricesInPositiveCharacteristic §1(b)(c_m)" is §2.4 (c_m) at #7654.
- The filed §13 Needs line mixes prerequisites and comparisons. The comparisons are carried in prose (table above).
- The filed citations of Part III (§§3(c), 5, 10) cannot be followed to ids: Part III has no design. The constant is cited at PlanarPricesInPositiveCharacteristic §2.2(e), which states it; Part III is named in prose only.
- Status "T1, given the statements of Part VII" is carried. Part VII's design is submitted and not accepted. If it changes its numbering, the citations here follow it.
- I opened the named development: every Locator declaration exists at 25d68c0 with the statement restated (witness lines above). I read the proofs of the steps the routes use (reset, Init, Clip, the GrammarExpand bounds, Step, Plan, the degree calculus) and found no discrepancy with the filed routes.

## Suspicious passages

None in the inputs read.
