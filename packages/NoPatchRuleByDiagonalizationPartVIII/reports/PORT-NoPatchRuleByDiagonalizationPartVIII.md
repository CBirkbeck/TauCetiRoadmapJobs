# PORT-NoPatchRuleByDiagonalizationPartVIII

- **Branch:** `roadmap/no-patch-rule-by-diagonalization-part-viii`, from `afdb92c`.
- **Head commit:** `843b75d50d064ec81dafdff35af4a54686cab377` (`843b75d50`). Message: "NoPatchRuleByDiagonalizationPartVIII: roadmap (README, Suggested.lean, metadata)".
- **Folder:** `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVIII/`, holding `README.md` (1016 lines), `Suggested.lean` (841 lines) and `metadata.toml`. Nothing outside the folder changed.

## Checks

**Build.** `lake build TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVIII.Suggested`:

    Build completed successfully (2280 jobs).

It gives 6 warnings, all `declaration uses 'sorry'`: `reset` (line 660), `clip_dyadic` (681), `clip_expands` (695), `plan_eventually` (817), `compression_input` (827) and `compression_every_t` (835). There is no other message.

**Push gate:**

    gate NoPatchRuleByDiagonalizationPartVIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

**Dependency check** (`gate --depcheck … --movable`):

    depcheck: 85 roadmaps, 341 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
    sections: 0 finding(s) against afdb92ce547f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

This result holds only with the Part VII ids written bare on the Needs lines. See "Unresolved" below.

**Citation resolver** (`roadmaps resolve` on the final README). It returns two leads, both checked:
- NoPatchRuleByDiagonalizationPartVII is an accepted board design, earlier than this roadmap in the merge order. It is not yet on main or in a pull request.
- NoPatchRuleByDiagonalizationPartIII is a planned board text, named in prose only.

It finds no Lean name missing.

**Elaborated signatures.** I appended `#check @name` for the six theorems and twenty of the definitions they use, plus `#min_imports`, to a temporary copy of the file. I built it once, compared each type with its README statement, and restored the file byte for byte.
- No binder was lost. `reset` carries the classes (PC), `U.Assembles`, `1 ≤ b`, finite `Δ`, well, `4 ≤ w`, `b ≤ A`, the scheme and the overhead bound, as in 2.3. `clip_dyadic` and `clip_expands` carry every hypothesis of 4.3 and 4.4. `plan_eventually` and the two compression theorems match 12.1, 13.1 and 13.2.
- `#min_imports` reported "Imports are minimal, but can be normalized": `Mathlib.Data.Fintype.Pi` and `Mathlib.Data.ZMod.Defs` are implied by the other imports. Both lines were dropped and the module rebuilt green.

## Draft pull request body

This roadmap serves, given named inputs, these end goals:
- the two statements of DivisorClassesOnSurfacesOverFiniteFields: line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1) for smooth projective schemes of dimension at most 2 over finite fields; and for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds;
- the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

The first two are reached modulo a prime, through PlanarPricesInPositiveCharacteristic. The others are reached in the dyadic reading, through ArithmeticTensorProductFormula. Both rest on the failure of the patch rule that NoPatchRuleByDiagonalization proves by a diagonal argument. This eighth part proves the compression input (I2_φ) of that argument, in every reading at once: given the classes of panel certificates, open lifts, sparse minors and bounded-scale separators, the patch rule implies the compression property.

The route runs T rounds on kits that represent a family of slabs. Each round does three things:
- it resets every kit into a cut deck of tiles, certified at radius one by a panel certificate and a separator scheme, as an exact refinement;
- it replaces every part of a configuration by at most 2^(4w) bounded alternatives, from the patch rule or from cooling;
- it extends the cost gate by four coordinates that implement a clipping filter on products of expansions.

A round costs an error err(2N) and divides a volume by a = 2^(p+1). The eleven conditions of the schedule hold at every scale with T large.

`Suggested.lean` states the compression input and its form for every t, the reset theorem, clipping in every reading (with its dyadic form for real factors) and the plan at large scales. One round on a bundle is a README target: its statement needs the catalog construction of NoPatchRuleByDiagonalizationPartVII.

## Roadmaps this one depends on that are not on main

- **Still pull requests:** NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic. ArithmeticTensorPricesPartII is also a pull request, named in the comparison of 13.1 and in the supplier contracts only.
- **Not yet a pull request:** NoPatchRuleByDiagonalizationPartVII. It is an accepted board design (head 795e3b0 of its design review) and is earlier than this roadmap in the merge order. Its sections 1.1, 2.1, 2.2, 2.4, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 7.1, 8.1, 8.2, 9.1–9.3, 11.1–11.4, 12.1–12.3, 13.1 and 13.2 are cited on the Needs lines. I checked each one in that design: every heading is present, and I reread 3.1, 3.2(a) and (c), 4.2(a), 4.3(b), 8.1(d), 8.2(iii), 9.3, 11.2(c) and 11.3(a), which state what is used. **The worker should name it in the merge-order paragraph:** because its ids are bare (below), the dependency check does not see this edge.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form:
- six headline theorems;
- the simple definitions they need, restated from the cited roadmaps with real bodies;
- no sorry'd data, no `set_option`, no padding.

An earlier repair round had already moved 0.1 (environment sockets) to the README only.

Changes in this port:
- the two redundant imports above;
- one doubled blank line.

No declaration changed.

## Supplier replacements and duplication removals

**Duplication sweep.** I searched by object, with `roadmaps grep` over main and the 442 open heads, for: cut deck, extended gate, tariff, reset deck, well/ready kits, correct catalog, expansion clause, clipping, environment sockets, the plan (p, z, t), the compression input, panel certificate. The only owner of any of these is this roadmap. The other hits are different objects:
- "tariff" in ArithmeticTensorProductFormula is a datum with an archimedean flag, an absolute value and a scale;
- "clipping" on main is the clipping of reals or endpoints, and NoPatchRuleByDiagonalizationPartVI §5.3 cuts one sum to an exponent window;
- the compression input is named in NoPatchRuleByDiagonalization §4.3 and stated without classes in PlanarPricesInPositiveCharacteristic §2.4 (c_m) and ArithmeticTensorPricesPartII §8.1(c). This roadmap writes the route of that input and compares with those forms.

Nothing was removed.

**Restated definitions.** Every definition in `Suggested.lean` restated from a supplier was compared with the supplier at its open head:
- `Reading`, `Scale`, `PortMap`, flows, disks, `LocalRule`, `Piece`, `PatchRule`, `sockets`, `Balanced` and `PortMap.Realises` are identical to the declarations of NoPatchRuleByDiagonalization at 665c444;
- cuts, kits, decks, full kits, cost gates, bundle values, slabs, compressions and CP_φ agree with its §§2.3, 3.3 and 3.4;
- limitation, sparseness, open lifts, panel certificates and separator schemes agree with PlanarPricesInPositiveCharacteristic §2.2(a), (b), (d) and (e) at 031ad26.

No `Suggested.lean` declaration has the fully qualified name of a declaration of another roadmap: all live in `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVIII`.

**Pinned libraries.** The two same-name hits of the library scan are other objects (Mathlib's `Small` and `Balanced`). Tau Ceti at the pin has no port maps, kits or patch rule.

**Supplier contract removed.** The subsection `### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII` was deleted from `## Exact supplier contracts`. That roadmap is a planned board text, not in the merge order, so it cannot be a supplier, and no statement rests on it.
- Its constant 1025^(32768a)·(8a + 1) is now cited from PlanarPricesInPositiveCharacteristic §2.2(e), which records it (read at 031ad26: "One may take K = 1025^(32768a)·(8a + 1)"). That entry was already in the PlanarPrices contract.
- The Check of 12.1 now names PlanarPricesInPositiveCharacteristic §2.2(e) for the constant, and Part III §7.4 only in parentheses as its construction.
- Part III stays in Scope and ownership and in the comparison of 13.1 as "the planned NoPatchRuleByDiagonalizationPartIII".

## Other edits to the README

- **Summary.** The first two sentences now give the end goals and the chain as filed: which goals are reached modulo a prime and which dyadically. The overview was tightened from 720 to 680 words without dropping any headline or hypothesis. It runs over the 500-word guide because the four headline statements carry their hypotheses.
- **Review remark C02 (accepted review REV-PKG~2), applied.** Part VII is named "the planned NoPatchRuleByDiagonalizationPartVII" in the Scope bullet, in "Not in this part" and in the Formal statements convention, as the Summary and the calculus-of-records convention already said. C01 of that review was applied in an earlier round.
- **Scope and ownership.** The remark on the partition-function bound used in 7.5 sat as a bullet under "Stated by other roadmaps", but no other roadmap states it. It is now a sentence after that list.
- **Order.** The README was already in the required order: Summary, Conventions, Layers 0–13, Downstream consumers, Scope and ownership, Exact supplier contracts, References.
- **metadata.toml** is unchanged: `topic = "math.CO"`, `core = true`. The roadmap builds combinatorics of port maps and exact counting, a core area.

## Unresolved

**The Part VII ids stay bare on the Needs lines and in the Dependencies paragraphs** (116 of them, e.g. `NoPatchRuleByDiagonalizationPartVII 9.1`). The accepted review asked for the `§` to be restored once Part VII was accepted and placed before this roadmap. Both conditions now hold, and I restored the sign. The result:
- the section check gave 58 `UNRESOLVED: … NoPatchRuleByDiagonalizationPartVII §…: no roadmap has that name` lines;
- the push gate failed with `section-needs=58`, because no Part VII roadmap exists on main or in a pull request.

To pass the gate I returned to the settled bare form. Prose citations in the routes keep their `§` (36 of them), as in the package.

When NoPatchRuleByDiagonalizationPartVII's pull request opens:
1. Apply `s/NoPatchRuleByDiagonalizationPartVII \([0-9]\)/NoPatchRuleByDiagonalizationPartVII §\1/` to this README's Needs and Dependencies lines.
2. Drop "the planned" before that name (5 places).

Until then the dependency check does not see the Part VII edge.

**Other open points:**
- **Summary length.** It stays above the 500-word guide, for the reason given above.
- **Licence question.** The question for the human reviewers in the accepted review is not mine to settle: `Suggested.lean` restates definitions of openai/math under some of the same names (`Clip`, `overhead`, `Params`, `PatchRule`, `reset`), and the manifest records Apache-2.0.

## Adversarial pass

Values computed in exact integer or rational arithmetic, from my own script and seed.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.1 constants, 2M < λ ≤ η | (a, K, M) = (2, 1, 0), (1, 1, 0), (4, 2, 7) | (2,1,0): ρ 24, q 16, β 1536, γ 3072, F 2000, C 28004, λ 688275456, η 4228764401664; (1,1,0): q 8, β 384, γ 768, λ 172068864; (4,2,7): q 48, β 884736, C 78004, λ 1104235462656, η 3907827465153675264; 2M < λ ≤ η in all three | holds; Check of 5.1 true | none |
| 1.3 overhead and monotonicity | (1,0,0,0,0); K = 0; 243 cases K, σ, A, Z, d ≤ 2 | overhead(1,0,0,0,0) = 2^5018 + 2, least w with it ≤ 2^w is 5019; overhead(0, …) = 1; monotone in A, Z, d in all 243 | Checks true | none |
| 1.1 Check | heats 0, 1, 1, 1 at w = 1 | heat ≤ h counts 1, 4, 4, 4 against 2, 4, 8, 16; 4 records > 2^w = 2 | true; tells the graded clause from "≤ 2^w records" | none |
| 2.1 message step | K ≤ 5, 4 ≤ w ≤ 40; K = 1, w = 1; K = 0, w = 3 and 4 | no failure for w ≥ 4; 6 > 4 at (1, 1); 7 > 6 at (0, 3); 8 = 8 at (0, 4) | w ≥ 4 is needed and enough | none |
| 2.3 and `reset`, K = 0 | separator scheme for (A, ρ, 0), A ≥ b ≥ 1 | on a one-vertex map with injective names the unique passing labelling must give a cut of block size 0; the block of a vertex has ≥ 1 > 0 vertices | the hypothesis cannot hold at K = 0, so the theorem is vacuous there only; at K ≥ 1 overhead ≥ 2^5018 + 2 needs w ≥ 5019, satisfiable | none |
| 4.2 | 7,442 random instances satisfying Clip (B ≤ 3, L ≤ 6, w ≤ 3, N ≤ 5, e_i ≥ −Lw); I = {1}, e₁ = −5 | 0 failures of either conclusion; negative control: Clip(1,1,1,1; 0, (−5)) holds, d + e = −5 < −2 | holds; e_i ≥ −Lw is needed | none |
| 4.3 | 3,000 random dyadic instances (B ∈ {1,2}, C = w = 1, L ∈ {24B, 24B+3}, N ≤ 3, ≤ 2 terms, exponents down to −3L, \|x_i\| ≤ 2); d = −25 with L = 24; L = 2 against L = 64 at B = C = 2 | 0 failures; 2^(−25) err(1)-near 0; 3/2 not err(2)-near 0 mod 2 at L = 2 (distance 1/2 > 1/4), exact at L = 64 | holds; 8B(C + 2) ≤ L is needed | none |
| 4.4 | 2,000 instances modulo 2, 3, 5 (N ≤ 3, d ∈ {0, −1, −5}); 4·5 mod 3 | 0 failures; 20 − 2 = 18 ≡ 0 mod 3 | holds | none |
| 5.4(i), (ii) | 20,000 random instances, two old coordinates, small λ, γ, w ≤ 2, N ≤ 6, ≤ 3 tariffs | 0 failures of (i) and of the equivalence (ii) | holds | none |
| 5.3 sign and 5.4 witness | c(τ) = −3, j = −4, N = 0; witness c(τ) = −3, m = 2, e = −1, w = 1, N = 5, j = 1 | slope −1: 7 ≤ 0 false (reject, ex = −7); slope +1: −4 ≤ −3 accepts; witness: −2 ≤ 0, 2 ≤ 5, 2 ≤ 10λ, 0 ≤ 5, −3 ≤ 0, ex = −3 = (1 − 3) + (−1) | Checks true | none |
| 5.4(iii) | w = 0, N = 1, S = 0 | depth 0 ≤ 0 but vol limit 1 > 0 | w ≥ 1 needed | none |
| 6.3 cooled mass | a, K ∈ {1, 2, 3}, every size ≤ K, every ordered heat tuple, every count of terminal records, with a terminal or a positive heat | 1,029 cases, 0 failures of 4a·mass(α) ≤ mass(d) + 4aK·terms(d) | holds; Check count confirmed | none |
| 6.3 cold part | a = 1, K ≥ 5, five records of heat 0, one port | 4a·mass = 20 > allowance 17 | Check true | none |
| 6.3(ii) mild pieces | low = high = 0 | 2e > −2λw and λ ≥ 2M give e > (−λ + M)·2w; e < η·2w | E's clause gives width 1000·2w | none |
| 7.2, 7.5, 8.1 | h < 100; K < 50; (2, 1, 0) | 6 + 2000(h+1) ≤ 4096(h+1) throughout; C − 12KF = 2F + 4 for all K; 2F + 4 = 4004 ≤ C = 28004 | holds | none |
| 8.2 | the sum of the hypotheses | 4a·Σm′ ≤ N + N + N + β·Σlow + β·Σhigh ≤ 3N + N/2 + N/2 | a·Σm′ ≤ N | none |
| 9.4 empty bundle | I empty, λ = w = 1, N = 2, j = −5 | κ differ only for j < −λ·2wN; 2^(−5) < 2^(−4) = 2^(−2N); modulo m both 0 | Check true | none |
| 10.1, 10.2 | p ≤ 2, K ≤ 3, M ∈ {0, 5}, t ≤ 3, z ≤ 2, 1 ≤ T ≤ 8, N cancelled (1,728 cases) | width(T) = B(t+13); quota(r) = a·quota(r+1) and strict drop; quota(T) = B(z)B(1); depth = 4λ·B(p+z+t+15); buffer unfolded; B(z)B(p) ≤ quota(0): 0 failures | holds | none |
| 10.1 (11) | K = 1, t = 0, T = 8, 9 | 412.68 > 256; 464.26 ≤ 512 | Check true | none |
| 11.3 error step | quotas q′ < q ≤ 11 | 2^(−q) + 2^(−2q) ≤ 2^(−q′) in every case | holds | none |
| 12.1 | each of the eleven conditions by the degree rules; the constant at a = 2 | (6): 4λ·B(t+13)·a^T·B(z)·B(1) ≤ 2^(B(1)) ≤ N, so depth ≤ N² = D; (5), (10) once Kq^K + γ + 2(η+M) ≤ B(1) and K + 4 ≤ B(1), the left sides then ≤ B(t+14); log₂ K = 7865435.0416, about 2,367,732 digits; 32768·12 = 393216, 8·12 = 96 | holds; Check true | Check now cites PlanarPrices §2.2(e) |
| 13.1, 13.2 | t < 100; 13.1 from 13.2 | 13.2 at t ≥ 100 is CP_φ; the route never uses t ≥ 100 or M > 0 | holds | none |
| Library statuses (T1) | OAI26lib GrammarStep.lean at 25d68c0, fetched | `Plan` has the eleven fields of 10.1 in order; `PatchImpliesCompression.stepFlavor` takes `[HasPanelCert] [HasOpenLift] [SparseGenus] [HasSeparator]`; `Plan.advance` takes three classes, r < T, a stage, b ≤ area and a scheme with ≤ (area + 2)^e letters | statuses borne out | none |

## Supplier citations checked

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, Layers 1–13 | NoPatchRuleByDiagonalization §§1.1, 1.2, 1.3, 2.1, 2.3, 3.2, 3.3, 3.4, 4.1, 4.3 | open head 665c444 | yes: readings, nearness, scales (10^5000 ≤ f < T, T^f < 2^T), flows, disks, panels, cuts (block size K, a·c(κ) ≤ #V + Kk), local rules, PR_φ, sockets, kits with heat, decks, full kits, configurations, gates, bundle values, compressions, CP_φ, the seven classes, (I2_φ) | Lean restatements identical to its declarations |
| 0.1, 2.1, 2.2, Conventions | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes: environments and tests, open lifts, limited and sparse maps, panel certificates (d), separator schemes (e) with the constant | |
| 6.3 | NoPatchRuleByDiagonalizationPartII §3.3 | open head 43e69c7 | yes: windows, substitution, (a) and (b) | |
| 13.1 comparison | PlanarPricesInPositiveCharacteristic §2.4 (c_m); ArithmeticTensorPricesPartII §8.1(c); NoPatchRuleByDiagonalizationPartII §§3.2, 4.3 | open heads | yes | prose only |
| Needs lines of Layers 1–13 | NoPatchRuleByDiagonalizationPartVII 1.1 … 13.2 (27 ids) | accepted board design | yes, every heading present | bare form (see Unresolved) |

## Ownership against open pull requests

I checked against the open roadmap pull requests at their heads, using `roadmaps grep` over 442 heads and the sibling checkouts of NoPatchRuleByDiagonalization, Part II, Part VI and PlanarPricesInPositiveCharacteristic. I also checked the Part VII design on the board. No other roadmap owns an object that this one states. This roadmap owns every section of Layers 0–13, as its Scope says.

The open roadmaps closest by vocabulary are NoPatchRuleByDiagonalization, Parts II, IV and VI, and PlanarPricesInPositiveCharacteristic. None of them states the reset, the clipping of a product of expansions, the extended gate, catalogs or the schedule.

## Filed text

Board issue #40846.

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope paragraph | Summary; Conventions; Downstream consumers | reworded |
| What the statuses mean (T1, proved in the collection's Lean development) | Conventions "Reading the library"; Locator lines; "Route detail: in full" | reworded |
| Notions of Parts I–III | Conventions | cited: NoPatchRuleByDiagonalization §§1.1, 1.2, 1.3, Layer 2, 2.1, 2.3, 3.2, 3.3, 3.4, 4.1, 4.3 (filed Part I §§1, 2, 4, 6, 7, 9, 10(a), 11 followed to these ids); PlanarPricesInPositiveCharacteristic §2.2; Part II §4(a) followed to NoPatchRuleByDiagonalizationPartII §3.3; the separator constant of Part III §10 cited at PlanarPricesInPositiveCharacteristic §2.2(e), with the planned NoPatchRuleByDiagonalizationPartIII §7.4 (the board's id for Part III §10) named in prose |
| From Part VII: (G1)–(G10), §5(a)–(b), the name map | Conventions "The calculus of records"; Needs lines | cited: NoPatchRuleByDiagonalizationPartVII (G1) 1.1, 8.1; (G2) 2.1, 2.2, 2.4, 3.1; (G3) 3.2(c); (G4) 3.3; (G5) 4.1–4.3; (G6) 9.1; (G7) 9.2, 9.3, 11.4; (G8) 7.1, 11.1–11.4; (G9) 12.1–12.3, 13.1, 13.2; (G10) 8.2(iii); §5(a)–(b) 5.1, 5.2 (bare form on Needs lines while Part VII is a board design) |
| Conventions | Conventions "Notation", "Numbering", "Reading the library" | reworded |
| §1(a)–(e) | 1.1–1.5 | same |
| §2 setting, (a), (b)(i)–(v), "Hence" | Layer 2 setting, 2.1, 2.2, 2.3 | same |
| §3(a), (b) | 3.1, 3.2 | same |
| §4(a)–(d) and its Check | 4.1–4.4; Checks of 4.2–4.4 | same; Checks reworded (own samples) |
| §5(a)–(d) and its Check | 5.1–5.4; Checks of 5.4 | same; Check reworded |
| §6(a)–(d) | 6.1–6.4 | same |
| §7(a)–(e) | 7.1–7.5 | same |
| §8(a), (b) | 8.1, 8.2 | same |
| §9 setting, fibre, (a)–(d), the remark on soundness | Layer 9 setting, 9.1–9.4 | same |
| §10, (a), (b) and its Check | 10.1, 10.2; Checks of 10.1 | same; Check reworded |
| §11(a)–(e) | 11.1–11.5 | same |
| §12, its Needs and its recomputation | 12.1, its Needs line and Checks | same; the filed need "Part III §10 (the constant, for the remark)" is carried as PlanarPricesInPositiveCharacteristic §2.2, which records that constant |
| §13 statement and route | 13.1; 13.2 added beside it | same |
| §13 "PlanarPricesInPositiveCharacteristic §1(b)(c_m)" | 13.1 Comparison | plain slip corrected: §2.4 (c_m) |
| §13 Needs items on where the classes are closed | 13.1 Comparison; Scope "Not in this part" | moved: NoPatchRuleByDiagonalizationPartII §§3.2, 4.3; the planned NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4, 7.4 (no step of the route uses them) |
| §13 Check | Checks of 13.1 | reworded |
| Not in this part | Scope and ownership, "Not in this part" | same |
| Why it matters (end goal) | Summary, first two sentences | reworded: the end goals and the two readings through which they are reached, as filed |
| Known sources | References; Locator lines | reworded (cited by file and declaration) |

No row is `NOT CARRIED`. No report under `reports/` has a `corrected:` row.

## Beyond the filed text

- 0.1, environment sockets over any alphabet; 13.2, compression for every t (both from the accepted design).
- `Suggested.lean`, stating 2.3, 4.3, 4.4, 12.1, 13.1 and 13.2 with the restated definitions.
- The Checks of the design and package, including the negative controls (4.2 "e_i ≥ −Lw is needed", 4.3 "8B(C + 2) ≤ L is needed", 1.5 "(iv) needs a nonzero weight", 5.4 "w ≥ 1 in (iii)").
- The explicit definitions of panel certificates and separator schemes in the Conventions.
- The supplier contracts with Mathlib names.
- In this port: no new statement or Check. The Check of 12.1 now cites the constant at PlanarPricesInPositiveCharacteristic §2.2(e).

## Doubts about the filed text

- **Plain slip, corrected (as in the package):** "PlanarPricesInPositiveCharacteristic §1(b)(c_m)" is that roadmap's §2.4 (c_m).
- **The status "T1, given the statements of Part VII" is carried.** I opened the named development at 25d68c0 (GrammarStep.lean): `PatchImpliesCompression.stepFlavor`, `Params.Plan` and `Plan.advance` have the statements and the class hypotheses this roadmap gives them. I did not reopen the other locators this round; the accepted review read fifteen sampled sections there.
- None otherwise.

## Suspicious passages

None in the inputs read.


Pull request: #8049 (roadmap/no-patch-rule-by-diagonalization-part-viii at 843b75d)
