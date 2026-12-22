# PKG-NoPatchRuleByDiagonalizationPartVIII

Package of the accepted design of NoPatchRuleByDiagonalizationPartVIII (one compression round and the schedule). Files written: `packages/NoPatchRuleByDiagonalizationPartVIII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.CO"`, `core = true`, as the other parts of the family), `additions.json` (one record, stated in this roadmap) and this report. `design/plan.json` and `sources.toml` are unchanged: no new source is cited.

The README is the accepted design written out, with the review's notes applied (below), a `Lean:` sentence on every section that has a declaration, the Formal statements convention rewritten to what the Lean file states, one new negative-control Check (4.3) and the placement sentence of 0.1. No target, Check or worked example of the design was dropped; no section id changed.

## Headline theorems

| headline | README | Lean |
| --- | --- | --- |
| The compression input: given (PC), (OL), (SR), (CS), PR_φ implies CP_φ, in every reading | 13.1 | stated: `compression_input` |
| Compression for every t (the conclusion of 13.1 without t ≥ 100) | 13.2 | stated: `compression_every_t` |
| The reset: given (PC), a well kit with a separator scheme within the overhead budget is refined by the full kit of a ready cut deck | 2.3 | stated: `reset` |
| Clipping in every reading | 4.4 | stated: `clip_expands` |
| Clipping in the dyadic reading, real factors | 4.3 | stated: `clip_dyadic` |
| The plan at large scales (the threshold that 13.1 consumes and Part X cites) | 12.1 | stated: `plan_eventually` |
| Environment sockets over any alphabet (the planned supplier statement) | 0.1 | stated: `realises_envSocket_iff` |
| One round on a bundle (budget of the outputs; bundle values across a round) | 9.3, 9.4 | not statable at the pins: needs catalogs correct for a gate and their outputs, i.e. descriptors with layouts chosen by choice, windows and substitution (NoPatchRuleByDiagonalizationPartII §3.3), alternatives and the expanded deck with its zipper sockets (NoPatchRuleByDiagonalizationPartVII Layers 9 and 12). That is the catalog construction of Part VII (about twenty definitions), not a few simple definitions. Said in the module docstring and in the Conventions. |

**The design's claim about the reset, tested.** The design said the reset (2.3) was not statable, because it needs cut decks, full kits, readiness and refinements. The review asked the package to test that claim. It does not hold. Once kits are restated for 13.1, the reset needs only six short definitions with real bodies: `Kit.Well`, `Deck`, `Deck.fullKit`, `CutDeck`, `CutDeck.Ready` and `Kit.Refines`. A headline that can be stated at the pins may not be left out, so 2.3 is stated. The Formal statements convention now says so.

The design's own wording was also corrected on one point. "The integer-arithmetic lemmas 4.2, 5.4 and 8.2 are README targets only" still holds, as do the API, the Checks and the rest.

## The Lean file

- **Restated objects.** The file restates, in its own namespace, the objects of NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic §2.2 and NoPatchRuleByDiagonalizationPartVII that the statements use.
- **Fidelity to the formal library.** Every restated definition was compared with OAI26lib at 25d68c0. The line numbers below are those of the worker's extraction of each file (four header lines precede the file's first line). Each definition agrees with the library's declaration:
  - `Kit` and `Kit.Assembles` with Knit/Kit (GrammarKnit.lean lines 34–52 and 154–156);
  - `bundleValue` and `CostGate` with bundleValue and CostGate (lines 162–189);
  - `Slab`, `HasCompression` and `CompressionProperty` with Slab, Grammar.Compression and HasCompression (GrammarSpec.lean lines 40–124);
  - `PanelCertificate` and `OpenLiftClass` with PanelCert and HasOpenLift (DiskSpec.lean lines 22–57);
  - `SeparatorScheme`, `PortMap.IsCut` and `PortMap.SparseUpTo` with SepScheme, Cut and Sparse (SeparatorSpec.lean lines 38–97). The library's Sparse quantifies over finite index types and mine over all index types. These are equivalent: a partition factors through its finite range, and arcs on s are arcs on s ∩ range;
  - `PortMap.IsConnectedPartition` with Map.Part and Map.induce (Map.lean lines 122–143);
  - `PortMap.LiftsOpenly`, `PortMap.LimitedBy` and `PortMap.IsPanel` with OpenLift, Limited and Panel (Disk.lean lines 64–84);
  - `Kit.Well`, `CutDeck.Ready` and `overhead` with Well, Ready and overhead (GrammarReset.lean lines 43–75);
  - `reset` with reset (GrammarReset.lean line 316);
  - `Deck.fullKit` and `Kit.Refines` with Deck.full, Socket.pair, Proj and Refines (GrammarProject.lean lines 39–47, 148–150 and 302–325);
  - `CutDeck` with Grammar.CutDeck (GrammarReplace.lean lines 50–59);
  - `Params` and its constants with Params (GrammarExpand.lean lines 45–107; the library's damage, B, L, H are β, γ, λ, η here);
  - `Params.buffer` with buffer (line 436);
  - `Params.Plan` with Plan and plan (GrammarStep.lean lines 289–301 and 680–682).
- **The assembly condition.** It is a separate predicate (`Kit.Assembles`, `Deck.Assembles`) and not a structure field. This keeps `Deck.fullKit` a plain definition: a field would have required a proof inside a definition. Every statement that takes a kit takes the predicate as a hypothesis, and `HasCompression` and the conclusion of `reset` assert it.
- **Finiteness of bundle values.** `bundleValue` is a `finsum`. Its docstring says that for kits satisfying the assembly condition the sum is finite (NoPatchRuleByDiagonalization §3.4). A family of records failing that condition can have infinitely many configurations, and its finsum is then 0. That case never occurs in a statement, since every kit used carries the assembly condition.
- **Binders (`#check @` pass).** I put `#check @` for all 92 declarations in one scratch file and elaborated it once. I compared each elaborated type with its README statement. All binders are as intended:
  - `reset` keeps `[Fintype Δ]`, `U.Assembles` and `1 ≤ b`;
  - `clip_dyadic` and `clip_expands` keep every bound;
  - `plan_eventually` keeps `a = 2 ^ (p + 1)` and the eventual expansion clause.
  Nothing had to change after this pass.
- **Imports.** `#min_imports` suggested `Mathlib.Algebra.BigOperators.Finprod`, `Mathlib.Algebra.Module.Pi`, `Mathlib.Basic.Real.Basic`, `Mathlib.Order.Filter.AtTopBot.Defs` and `Mathlib.SetTheory.Cardinal.Finite`. I added `Mathlib.Data.Fintype.Pi` and `Mathlib.Data.ZMod.Defs`, which the file visibly uses, and re-elaborated with that header. There are no Tau Ceti imports: Tau Ceti has none of these objects.
- **README and Lean agree.** A scratch cross-check found 92 declarations, every one of them backticked in the README, and no backticked own name that is not declared.

## Elaboration

`lake env lean` on `Suggested.lean`, run from the content checkout at the pins: exactly **7** warnings `declaration uses 'sorry'`, at `realises_envSocket_iff`, `reset`, `clip_dyadic`, `clip_expands`, `plan_eventually`, `compression_input` and `compression_every_t`. No other message.

## Review notes applied (REV-DESIGN~2)

- **C01 (Part II without the section sign): applied.** The Needs line of 6.3 and the Layer 6 Dependencies paragraph now read `NoPatchRuleByDiagonalizationPartII §3.3`. The section check now reads Part II at its open head (#7944 at 43e69c7), with 0 findings.
- **C02 (the plan record calls Part I a board package): not applied in `plan.json`.** This brief keeps `design/plan.json` exactly as the accepted design has it. The decision the sentence records is unchanged: 0.1 is stated in this roadmap, because its supplier NoPatchRuleByDiagonalization is an open roadmap pull request. The README's placement sentence of 0.1 now names that roadmap and its Layer 3.
- **N01: applied.** NoPatchRuleByDiagonalizationPartVII 12.3 is now on the Needs line of 7.1 and in its Dependencies sentence. It is written in the bare form, as for every Part VII citation (below).
- **N02: applied.** 5.3 was added to 8.1. NoPatchRuleByDiagonalization §4.1 was added to 7.4, 9.3 and 9.4, on their Needs lines and in their Dependencies sentences.
- **N03: applied.** The "One round" bullet of the Summary now says the round is at a width w ≥ 1, with catalogs correct at w.
- **Question (0.1 on infinite V): kept finite.** I kept "a port map on a finite set V", in the README and in the Lean file (`[Fintype V]`), as the accepted design has it. The route uses no finiteness. A later part that needs the step on port maps on any set (NoPatchRuleByDiagonalizationPartII, Conventions) can state the same lemma there. The filed text of Part IX uses 0.1 only for its tiles, which are finite.

## What the README could not support

Nothing.

## Notions moved down

None into the README. Two points are worth a maintainer's attention.

The Lean file restates refinements (Part VII §3.1) and cut decks (Part VII §9.1) as definitions, so that the reset can be stated. That is a restatement for the acceptance test, not a change of owner: the README still cites Part VII for both.

**NoPatchRuleByDiagonalizationPartVII and NoPatchRuleByDiagonalizationPartIII are not in the merge order.** Their designs are open board pull requests (#42239 at 795e3b0, #42363 at 401b81e), neither accepted yet. This roadmap is at line 551 of the merge order, right after Part II.
- **What the accepted design does.** It cites about thirty sections of Part VII on its Needs lines, in the bare form `NoPatchRuleByDiagonalizationPartVII 9.1`. The section check reads no edge from that form while Part VII has no content pull request. It cites three sections of Part III in prose and contracts only.
- **What the package does.** It keeps these citations as designed. Moving Part VII's calculus of records down would re-plan the accepted design.
- **What the order needs.** When Part VII and Part III are accepted, the intake must place them before this roadmap. The dependency check reads Part III as a supplier once it is in the order. The review of the design passed the same point to the human reviewers.
- **Signs to restore later.** Once Part VII is an open content pull request, its citations must take back their section signs (`NoPatchRuleByDiagonalizationPartVII §9.1`).

## Duplication sweep

There were no removals. I searched by object, on main and at the 453 open heads (`roadmaps grep`), for:
- cut decks, the reset deck and "Clip(";
- clipping, tariff, "well at (" and "ready at (";
- environment sockets, the extended gate and the kit of a slab.

What I found:
- "tariff" is in ArithmeticTensorProductFormula (#7719), ArithmeticTensorProductFormulaPartIII (#7833) and ArithmeticTensorProductFormulaPartII (#7877). There it is a different object, a price at a place.
- "clip(" on main is in CriticalRandomGraphs and FiniteAffineBoundTightening, also different objects.
- "clipping" in other roadmaps is the clipping of functions.
- Every other search found nothing.

The pinned Tau Ceti and Mathlib have no `PortMap`, `LocalRule`, `CostGate`, `bundleValue`, separator scheme, panel certificate or kit (grep at the pins). Ownership is as the design settled it:
- (I2_φ) is named by NoPatchRuleByDiagonalization §4.3, which assigns its route to this part;
- its class-free forms are in PlanarPricesInPositiveCharacteristic §2.4 and ArithmeticTensorPricesPartII §8.1(c), compared in 13.1;
- windows and substitution are NoPatchRuleByDiagonalizationPartII §3.3's;
- the calculus of records is NoPatchRuleByDiagonalizationPartVII's, whose "Not in this part" leaves the reset, the catalogs from the patch rule, the gate and the schedule to this roadmap.

`roadmaps overlaps` found no open pull request that changes this roadmap, drops an id it cites, or is a second copy.

## Supplier additions

The plan has one `gaps` entry, `environment-sockets`. Its supplier, NoPatchRuleByDiagonalization, is a roadmap still in a pull request, so the statement is stated in this roadmap as 0.1. Its sentence now reads "This statement belongs in NoPatchRuleByDiagonalization, Layer 3 (values in a reading), beside the realisation of sockets of its §3.3…".

`additions.json` holds one record (slug `environment-sockets`, supplier this roadmap, layer "Layer 0: Environment sockets", id 0.1) and has no unit file. The worker's `additions.package_problems`, run locally, gives `[]`. The README has no `gap:` token and no "must provide" line.

## Checks of the worker run locally

- Text gate (`gates.scan_folder` with the configured options and the merge order): every count 0, `OK`, no notes.

## Dependency check

    depcheck: 80 roadmaps, 296 edges, 0 problem(s)

There is no UPWARD and no CYCLE line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 2f3f6dc); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
    sections: 0 finding(s) against a1b9609b016d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

PlanarPricesInPositiveCharacteristic moved from 36ed10d (the review's head) to 2f3f6dc. I fetched its README at 2f3f6dc: §§2.2–2.4 are word for word those read before.

`roadmaps resolve` lists two leads: "NoPatchRuleByDiagonalizationPartVII §§1.1" and "NoPatchRuleByDiagonalizationPartIII §7.4", each "no roadmap … on main or in an open pull request". Both are board designs, and I read the cited sections at their board heads (795e3b0 and 401b81e). These are false positives at this stage.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.3 | NoPatchRuleByDiagonalizationPartII §3.3 | open pull request #7944 at 43e69c7 | yes: windows with ports, substitution in panels | sign restored (C01) |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 12.3 | board design #42239 at 795e3b0 | yes: the expanded deck satisfies the assembly condition, so the output is a deck whose configurations 7.1 counts | bare form (N01) |
| 7.4, 9.3, 9.4 | NoPatchRuleByDiagonalization §4.1 | open pull request #7807 at 665c444 | yes: (OL) and (SR) as named statements | N02 |
| 8.1 | 5.3 (own) | this README | yes: Γ⁺ and tariffs in the statement | N02 |
| 0.1 (placement sentence) | NoPatchRuleByDiagonalization Layer 3, §3.3; PlanarPricesInPositiveCharacteristic §2.2 | #7807 at 665c444; #7654 at 2f3f6dc | yes: realisation of sockets; environments | prose |

## Adversarial pass (statements written or changed here)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 / `realises_envSocket_iff` | every port map on one vertex (10 involutions) × every environment over {a, b} (8,192); 764 involutions on two vertices × the true environments and 40 random families each, one label | one vertex: 81,920 pairs, 0 mismatches between the two sides, 20 realised (10 maps × 2 labels); two vertices: 31,324 pairs, 0 mismatches, 764 realised | iff holds | none |
| 4.3 / `clip_dyadic` (Lean form of `Clip`) | 3,000 random instances, B ∈ {1, 2}, C = w = 1, L ∈ {8B(C+2), 8B(C+2)+3}, N ≤ 3, #I ≤ N, ≤ 2 terms, exponents in [−3L, 3], d ∈ {0, −1, −2, −5, −LwN, −LwN−1, −LwN−2}, |x| ≤ 2 | 0 failures of err(CwN)-nearness modulo 2 (exact rationals); 1,551 kept and 255 dropped terms | holds | none |
| 4.3, hypothesis 8B(C+2) ≤ L | B = 2, C = 2, w = N = 1, d = 0, x = 2^(−1)·3, L = 2 | the tuple is low (2·(−1) ≤ −2), B·1 = 2 > N, dropped; distance of 3/2 to 2ℤ is 1/2 > err(2) = 1/4: fails. At L = 64 the tuple is kept | hypothesis needed | Check added to 4.3 |
| 4.4 / `clip_expands` modulo m | 3,000 random instances, m ∈ {2, 3, 5}, d ∈ {0, −1, −5}, N ≤ 3, every exponent 0, x ≡ Σv | 0 failures; the difference is an exact multiple of m | holds | none |
| 4.4 Check | 4·5 modulo 3 | 20 − (1·2 + 0·2) = 18 ≡ 0 | holds | none |
| 1.3 / `overhead` | (1, 0, 0, 0, 0); K = 0 | 2^5018 + 2 exactly; overhead(0, 3, 5, 7, 2) = 1 | as the Checks say | none |
| 1.1 / `Kit.Well` record clause | heats 0, 1, 1, 1 at w = 1; heats 0, 0, 0 at w = 1 | first passes (1 ≤ 2, 4 ≤ 4); second fails (3 > 2) | clause graded by heat | none |
| 5.1 / `Params` constants | (2, 1, 0); (1, 1, 0) | q 16, β 1536, γ 3072, F 2000, C 28004, λ 688,275,456, η 4,228,764,401,664; q 8, β 384, γ 768, λ 172,068,864 | equal to the library's damage, B, L, H | none |
| 7.3 / `Params.buffer` | (2, 1, 0), w = 1 | 16 + 3072 + 2·4,228,764,401,664 = 8,457,528,806,416 | as defined | none |
| 10.1 / `Params.Plan` | width identity, T ≤ 8, t ≤ 3; depth identity, p, z, t ≤ 2, T ≤ 6; (9) at T = 3–6; (11) at K = 1, t = 0 | 4096^T·B(t+1) = B(t+13) always; 2λ·2·width(T)·quota(0) = 4λ·N·B(p+z+t+15) always; (9) false at T = 3, 4 (17 > 16), true from 5; (11) 412.68 > 256 at T = 8, 464.26 ≤ 512 at T = 9 | as the Checks say | none |
| 12.1 / `plan_eventually` | each field against the library's Plan (eleven fields, same order); the threshold of (8) | E holds for W ≥ W₀; for W ≥ B(t+1) ≥ 2^T ≥ T ≥ T₀ ≥ W₀, 2W ≥ W₀ | holds as stated | none |
| 2.3 / `reset` | hypotheses against GrammarReset.lean line 316; minimal overhead | Well, 4 ≤ w, b ≤ A, a scheme of at most (A+2)^σ letters, overhead ≤ 2^w, (PC); overhead(1, 0, 0, 0, 0) = 2^5018 + 2, so w ≥ 5019 makes the hypotheses satisfiable (not vacuous) | holds | none |
| `CutDeck.Ready` | cap 0 | (#records + 2)^0 = 1 ≤ 2^w for every w | agrees with the Check of 1.2 | none |
| `Kit.Refines` | the two-lift deck of NoPatchRuleByDiagonalizationPartVII 2.4 (one record, two states) | two configurations of the full kit map to {r}: ∃! fails, so not a refinement; the identity of a kit is one | definition separates | none |
| `IsConfiguration` | the one-record kit of Part VII 1.1; {r, r} | {r} at x = 1 only (one root, bit 1); {r, r} has two roots, no configuration | as Part VII says | none |
| `PanelCertificate`, `SeparatorScheme` at M = 0 | names in Fin 0 | the empty alphabet meets every clause (panels with b ≥ 1 terminals have a vertex; the only injective names live on the empty map, whose empty labelling passes and gives the empty cut, a·0 ≤ 0 + Kk) | not vacuous; consistent | none |
| `HasCompression`, empty family | I empty, j = 0 | left side ω_φ(0) = 1, bundle value κ(0, 0); 1 is not err-near 0, so the gate accepts (0, 0) | agrees with the Check of NoPatchRuleByDiagonalization §3.4 | none |
| `compression_every_t` at t = 0 | B(0) = 1 | rules small at width 1: at most 2 states, messages in {0, 1}²; kits within 2^(B(100)) records | t ≥ 100 not used | none |
| `IsRootMark`, `PortMap.IsPanel` at b = 0 | Fin 0 | no root mark; a panel with no terminal is a connected map that is a disk along the empty list | as NoPatchRuleByDiagonalization §2.1 | none |
| Summary, "One round" | the hypotheses of 9.3 and 9.4 | w ≥ 1 throughout Layer 9; correctness at w includes readiness at w (6.4) | matches the layers | N03 |

The rows for the statements the design wrote and the reviews sampled carry their computed values in REV-DESIGN~2 (fifteen sections) and DESIGN. This package changes none of those statements.

## Filed text

Board issue #40846.

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope paragraph | Summary; Conventions; Downstream consumers | reworded |
| What the statuses mean (T1, proved in the collection's Lean development) | Conventions "Reading the library"; Locator lines; "Route detail: in full" | reworded |
| Notions of Parts I–III | Conventions | cited: NoPatchRuleByDiagonalization §§1.1, 1.2, 1.3, Layer 2, 2.1, 2.3, 3.2, 3.3, 3.4, 4.1, 4.3 (filed Part I §§1, 2, 4, 6, 7, 9, 10(a), 11 followed to these ids); environments, panel certificates, separator schemes at PlanarPricesInPositiveCharacteristic §2.2(d), (e); Part II §4(a) followed to NoPatchRuleByDiagonalizationPartII §3.3; the separator scheme of Part III §10 followed to NoPatchRuleByDiagonalizationPartIII §7.4 |
| From Part VII: (G1)–(G10), §5(a)–(b), the name map | Conventions "The calculus of records"; Needs lines | cited: NoPatchRuleByDiagonalizationPartVII (G1) 1.1, 8.1; (G2) 2.1, 2.2, 2.4, 3.1; (G3) 3.2(c); (G4) 3.3; (G5) 4.1–4.3; (G6) 9.1; (G7) 9.2, 9.3, 11.4; (G8) 7.1, 11.1–11.4; (G9) 12.1–12.3, 13.1, 13.2; (G10) 8.2(iii); §5(a)–(b) 5.1, 5.2 (bare form while Part VII is a board design) |
| Conventions | Conventions "Notation", "Numbering", "Reading the library" | reworded |
| §1(a)–(e) | 1.1–1.5 | same |
| §2 setting, (a), (b)(i)–(v), "Hence" | Layer 2 setting, 2.1, 2.2, 2.3 | same; (a) reworded through 0.1 |
| §3(a), (b) | 3.1, 3.2 | same ((a) split into two clauses) |
| §4(a)–(d) | 4.1–4.4 | same |
| §4 Check (computed) | Checks of 4.2–4.4 | reworded: recomputed on own samples |
| §5(a)–(d) | 5.1–5.4 | same |
| §5 Check (computed) | 5.4 Checks | reworded: own sample |
| §6(a)–(d) | 6.1–6.4 | same |
| §7(a)–(e) | 7.1–7.5 | same |
| §8(a), (b) | 8.1, 8.2 | same |
| §9 setting, fibre, (a)–(d), with the remark on soundness | Layer 9 setting, 9.1–9.4 | same (the remark is in 9.2, as REV-DESIGN F02 restored it) |
| §10 schedule, (a), (b) | 10.1, 10.2 | same |
| §10 Check (computed) | 10.1 Checks | reworded: own toy values |
| §11(a)–(e) | 11.1–11.5 | same |
| §12 and its recomputation | 12.1 and its Checks | same |
| §13 statement and route | 13.1; 13.2 added beside it | same |
| §13 "PlanarPricesInPositiveCharacteristic §1(b)(c_m)" | 13.1 Comparison | plain slip corrected: §2.4 (c_m) |
| §13 Needs items on where the classes are closed | 13.1 Comparison | moved: NoPatchRuleByDiagonalizationPartII §§3.2(b), 4.3; NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4, 7.4 (a comparison, as no step of the route uses them) |
| §13 Check | 13.1 Checks | reworded |
| Not in this part | Scope and ownership, "Not in this part" | same |
| Why it matters (end goal) | Summary, first two sentences | reworded; "the planned roadmap DivisorClassesOnSurfacesOverFiniteFields" |
| Known sources | References; `sources.toml`; Locator lines | reworded (cited by file and declaration) |

No row is `NOT CARRIED`. No earlier repair report has a `corrected:` row.

## Beyond the filed text

- 0.1, environment sockets over any alphabet. 13.2, compression for every t.
- `Suggested.lean`, stating 0.1, 2.3, 4.3, 4.4, 12.1, 13.1 and 13.2 with the restated definitions.
- The Check "8B(C + 2) ≤ L is needed" of 4.3, a computed negative control.
- The Checks the design added (listed in its report), the explicit definitions of panel certificates and separator schemes in the Conventions, and the supplier contracts with Mathlib names. The contracts now also name the carriers of the Lean file (`Multiset`, `ZMod`, `finsum`, `LinearMap`) and the limited and sparse maps of PlanarPricesInPositiveCharacteristic §2.2.
- OAI26lib is the only entry of References. The statements I take to be new with it are every section of Layers 0–13: the compression round, its accounting and its schedule are the library's own. No classical fact is restated beyond what Mathlib names in the contracts.

## Doubts about the filed text

- Plain slip, corrected: "PlanarPricesInPositiveCharacteristic §1(b)(c_m)" is that roadmap's §2.4 (c_m).
- The status "T1, given the statements of Part VII" is carried. Part VII's design is not yet accepted. If its numbering changes, the citations here follow it.
- I opened the named development. Every Locator declaration that I compared exists at 25d68c0 with the statement restated: the list under "The Lean file" above, and in particular `PatchImpliesCompression.stepFlavor` (GrammarStep.lean lines 709–717), which carries the four classes as instance arguments.

## Ownership against open pull requests

I checked against the open pull requests listed (`roadmaps grep` over 453 heads, `roadmaps show` for the suppliers) and against the board designs of Parts III and VII at their heads. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap: every one lives in `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVIII`.

## Suspicious passages

None in the inputs read.
