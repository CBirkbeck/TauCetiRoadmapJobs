# Triage report: TARGET-NoPatchRuleByDiagonalizationPartVIII (board issue #40846)

**Verdict: `part-ii`**, name NoPatchRuleByDiagonalizationPartVIII, base NoPatchRuleByDiagonalization. The final targets are the 13 filed sections, plus two general forms (G1: environment sockets over every alphabet; G2: compressions for every t). Nine corrections C1–C9 bind the design. No text is requested.

The first run of this job was interrupted after reading the filing, Part I's design and AP2 §8.1. This run redid every check from the start, reusing only the copies it had saved of Part I's README (head 920e277), AP2 §8.1 (#6991) and PP (#7654).

## What was read

- The whole filed text, `packages/NoPatchRuleByDiagonalizationPartVIII/filed.md` (§§1–13, the tools (G1)–(G10), Known sources, licence).
- Part I's design at board pull request #41683, head 920e277, which is still the head: Conventions, 1.1–1.3, 3.2–3.5, 4.1–4.3, Downstream consumers, Scope and ownership, and Exact supplier contracts. The board log shows REV-DESIGN-NoPatchRuleByDiagonalization~3 as needs_changes.
- Part I's filed text, for the filed-to-design map (§§1, 4, 6, 7, 9–11).
- The triage files of Parts II, V, VI and VII (`packages/NoPatchRuleByDiagonalizationPart*/target.md`), and the filed texts of Parts III, IX and X, from board issues #40844, #40917 and #40922.
- AP2 §8.1 at #6991 (definitions of kits, gates, slabs and compression; inputs (a)–(e)), and PP 2.1–2.5 at #7654.
- The filed texts of ArithmeticTensorProductFormulaPartVI–VIII (#40867, #40869, #40870), for homonyms.
- The library, through the sources service, at commit 25d68c0. These 13 files were each fetched into a scratch manifest:
  - Diagonal/GrammarReset, Clip, GrammarExpand, GrammarStep, GrammarSpec, PatchSpec, PatchLocal, GrammarSocket, GrammarProject, DiskPanel, DiskRouting and SeparatorConstruction;
  - FunctionFieldBSD/SpectralPrices/NoPatch.lean.

  The package manifest keeps one key, OAI26lib, with GrammarStep as its fetched file.

## Why `part-ii`, and why no merge

- **The base hands this step on.** Part I's design 4.3 names (I2_φ): given (PC), (OL), (SR) and (CS), PR_φ implies CP_φ. It writes "Part VIII" as the part that gives the route. Its Downstream consumers say "Part VIII ((I2_φ), 4.3)". The target uses Part I's vocabulary (1.1–1.3, 2.1, 3.2–3.4, 4.1) and restates none of it.
- **The same base as the siblings.** Parts II and IV–VII were all triaged `part-ii` with base Part I.
- **Part VII is a supplier, not a duplicate.** The filing's (G1)–(G10) are short summaries of Part VII's filed §§1–4, 7(a), 8(a), 8(b)(iii), 9, 11, 12 and 13, and §5(a)–(b) is used in §3. Part VII's triage (its C3) owns them and binds its design to keep the filed ids. Part VII's "Not in this part" excludes exactly this target's subject: the reset into cut decks, the catalogs from the patch rule, the gate and the schedule. That is a boundary, recorded as C3.
- **Parts IX and X are consumers.**
  - Part X's filing cites §13 for (I2_φ) and §12 for the threshold, and supplies the classes itself (its §10).
  - Part IX's filing, in the route of its looms, says of the environment-socket lemma that this target's §2(b)(i) "is the same step for its tiles". The library proves it once, for any label type (GrammarSocket `Map.match_env`). Hence G1: one general statement, here.
- **Parts II and III close classes only.** (OL) is Part II §3(d) and (SR) is §5(c); (NS), (PC) and (CS) are Part III §§3, 5 and 10. The filing takes the classes as hypotheses. Part II is needed only for windows (its §4(a)).
- **Part VI's clipping is another lemma.**
  - Part VI, filed §13: one integer that is (l + h)-almost a sum of dyadic terms is written as the terms with exponents in [−l, h] plus two bounded integer remainders (library PatchFinish `clip`).
  - This target, §4: the product of several expansions, with the tuples filtered by Clip (library Clip.lean `clip_prod`, `expands_prod`).
  - The two share only the bound on partition functions (C7).
- **Homonyms.** In ATPF Parts VI–VIII, "press", "panel", "clipped sums", "cost gates" and "sockets" name objects of network protocols and circuits; no kit, slab, patch rule or bundle value occurs. "Cooling" occurs only in SimulatedAnnealing (main).

## Ownership searches

`roadmaps grep -i` on main and at every open roadmap head (raw results in the job's scratch):

| Pattern | Hits |
| --- | --- |
| `PatchImpliesCompression` | AP2 #6991 README:702, 706; PP #7654 README:233, 237. Locators and outlines only |
| `compression property` | AP2 §8.1 (definition, (c)–(e)); PP 2.1(iii), 2.4, 2.5; OperatorAlgebraDynamics ("zero-compression property", another object) |
| `patch rule implies` | AP2 §8.1(c) only |
| `cut deck`, `separator scheme` | no match |
| `panel certificate` | PP 2.2(d) only |
| `bundle value` | AP2 §8.1, PP 2.1(iii) |
| `GrammarStep`, `GrammarExpand`, `GrammarReset`, `Clip.lean` | AP2 README:38, 706; PP README:237 (outlines) |
| `clipp` | PlanarTopology (ear-clipping) and several catalogue PRs; none about expansions |
| `cooled`, `cooling` | SimulatedAnnealing and MetastabilityAndCapacitiesOfMarkovChains (main); one quantum PR |

The pinned Mathlib and Tau Ceti were not searched again for port maps or kits. Part I's design records that Tau Ceti has none (its Exact supplier contracts), and Part VII's triage found none at the same pins.

## Locator check (OAI26lib at 25d68c0)

Each filed Source anchor was compared with the declaration at that line of the fetched file (file lines; the sources service's `.text` copy of a `.lean` file is the file itself). **All agree.** The witnesses are "OAI26lib, file, line N":

| File | Anchors checked |
| --- | --- |
| GrammarReset | Well 39, Well.card 45, Ready 56, overhead 68, overhead_mono 73, Reset 84, profile 100–103, Label 107, test 109, Tile 113, rule 125, realize 132, sound 142, unique_lift 166, deck 190, proj 212, refines 228, deck_heat 246, states 249, footprint 257, ready 279, reset 312, card_semidirect 345, Init 354–535 (socket 358, uniform 368, canonical 377, kit 416, value 477, size 504, mass 509, well 514, cost 526, gate 533), volume 541, bill 544, size_le_volume 547, volume_proj 555, bill_proj 558, Budgeted 564, of_proj 572, on_deck 581, card_le_terms 593, Init.bundle 601, Init.budgeted 611, Ready.count 622, Well.tiny_trim 641 |
| Clip | prod_two_zpow 37 … abs_sum_product_tail 90, Clip 129, Clip.lower 135, Clip.high_bound 145, Near.omit_pos 164, omit_pos_sum 175, factor_bounds 187, clip_prod 229, expands_prod 293, the split by reading at 308 |
| GrammarExpand | Params 41 (constants 56–81), low 99, high 102, GateOK 114, nonpos 120, Field4 125, four 138, gate 156, tariff 161, depth 165, gate_ok 167, exponent_sum 184, sum_low 189, sum_high 192, accept_sum 204, allowance 223, AltBounds 227, wide 237, cooled 242, cooled_shrink 256, cooled_bounds 292, fresh 314, mild 338, fresh_bounds 351, CanPatch 393, alternatives 395, the split at 403, Correct 414, catalog 423, buffer 432, Correct.size 440, tiles 453, records 482, desc_mass 492, desc_cost 503, charge_bound 514, well 541, factor bounds 558–574, joint_value 590, joint_shrink 627 |
| GrammarStep | Step.Fiber 39, Parts 46, Choices 52, equiv 56, parts_le 68 … weight_next 129, fiber 139, bound_next 162, descend 182, bounds 192, budgeted 200, sum_near 214, near 224, area 268 … quota 278, Plan 285, monotonicity 301–328, quota_step 332, quota_end 336, quota_drop 344, quota_start 350, terminals_le_quota 356, basic_width 361, buffer_le_cap 364, labels_ok 373, depth_ok 378, Stage 398, start 421, advance 441, finish 486, compress 510, large 535–540, Cost 546–611, dim_bound 616, width_end 621, width_slack 626, initial_slack 634, area_cost 645, cap_cost 648, label_slack 651, depth_slack 666, plan 676, stepFlavor 705, assemblyStep 719 |
| GrammarSpec | Tiny 73, HasCompression and PatchImpliesCompression 114–123 |
| PatchSpec | Piece.Bounds 52, CanExpand 61, PatchRule 76 |
| PatchLocal | abs_partition_le 89 |
| GrammarSocket | Env.sock 264, Map.match_env 267, match_env_of 280 |
| GrammarProject | sum_pi_fiber 418, CostGate.coeff 432, Deck.bundle_eq 436 |
| DiskPanel, DiskRouting, SeparatorConstruction | HasPanelCert.assemblyStep 301; HasOpenLift.assemblyStep 384 and SparseGenus.assemblyStep 834; HasSeparator.assemblyStep 93 |
| NoPatch.lean | no_patch 19–31 |

Also checked:
- The four restated files contain exactly two proofs that split by the reading (`cases flavor`): Clip line 308 and GrammarExpand line 403. This is what filed §13 and Part I 1.1 say.
- None of the four files contains `sorry`.
- The library's `overhead` (GrammarReset lines 68–71) is the filed formula, with 2A + 2 written as n + n + 2.
- The library's `Plan` (GrammarStep lines 285–297) has exactly the eleven fields of filed §10(a), in the same order.
- `stepFlavor` (GrammarStep lines 705–713) discards the hypothesis t ≥ 100 (`intro patch m z t _`, line 708), which supports G2.
- SeparatorConstruction takes Q = 2a and depth 4Q = 8a (lines 95–96), so K = 1025^(32768a)·(8a + 1) as PP 2.2(e) states.

## Mathematics checked

Every route of §§2 and 4–12 was re-derived by hand. No error was found. The places that needed care:

- **§4(b)**: [2BLw ≤ e_i]·2BLw ≤ e_i + Lw holds in both cases. Summing gives 2BLw·#high ≤ −d + LwN ≤ 2LwN.
- **§4(c)**:
  - L ≥ 8B(C + 2) gives L ≥ 2C, which handles d < −LwN.
  - Low terms are at most 2^(2Cw − 4B(C+2)w) ≤ 2^(−2B(C+2)w).
  - A group with B·#R > N is at most 2^(N(Cw+1) − 2N(C+2)w) ≤ 2^(−CwN − N), using 2N ≤ 4Nw. There are at most 2^N groups.
  - The tuples kept with d + Σe > 0 contribute even integers.
- **§5(d)(ii)**: coordinate by coordinate, vol, neg, low and exp give exactly the bound Σm ≤ N and the three clauses of Clip(γ, λ, 2w, N; ·), and the exponent is read at exp.
- **§6(c)**:
  - Cooled alternative: q·q^(h∸1) ≤ q^h + q. Either terms(d) ≥ 1 (then qK = 4aK(K+1)) or some heat is positive (then q ≤ mass_q(d)).
  - Fresh alternative: low + high = 0 gives e_j > −λw ≥ (−λ + M)·2w, because λ > 2M, so E's narrow clause applies.
  - Fresh shrink: 4a·n ≤ 12a·k = ρk at heat 0, and 4a·12K·q^K = β at heat K.
- **§7(b)**: 6w + 2000(h+1)w ≤ 4096(h+1)w. §7(c): the tariff at exp is at most KZ + (η + M)·2w ≤ (K + 1)Z, using λ ≤ η.
- **§8**:
  - (a) needs 2F·2wN + 4·2wN ≤ C·2wN, that is 2F + 4 ≤ C.
  - (b) Clip and §4(b) at B = γ = 2β, L = λ and width 2w (η = 2γλ) give 2β·Σlow ≤ N and 2β·Σhigh ≤ N, so 4a·Σm′ ≤ 4N.
- **§9(d)**: 2wN + 2N ≤ 8wN for w ≥ 1, so Part I 1.2(b)(ii) applies over at most 2^(2wN) tuples.
- **§10**:
  - width(T) = 4096^T·B(t+1) = B(t+13).
  - a^T = B(p+1) when a = 2^(p+1).
  - depth(width(T), quota(0)) = 4λ·N·B(p+z+t+15).
  - quota(r) = a·quota(r+1) for r < T, and quota(T) = N·B(z)·B(1) ≥ 4aK·N·B(z) by condition (2).
- **§11**:
  - Stage 0: condition (3) is A·2^u ≤ 2^w with A = B(p), u = B(t), w = B(t+1); Γ₀ is sound at D.
  - The step: err(quota(r)) with err(2·quota(r)) gives err(quota(r+1)) by Part I 1.2(b)(iii), since quota(r+1) < quota(r).
  - Stage T: the trims are Tiny by (10) and (11), and P_T needs T ≥ 1 (C9).
- **§12**:
  - The degree calculus is sound for T ≥ 2: T^d + T^e ≤ T^(d+e+1).
  - T^d < B(1) for d ≤ 1000, because T^f < 2^T and f ≥ 10^5000.
- **§12, the remark.**
  - At shrink ρ = 12a, PP 2.2(e) gives K = 1025^(393216a)·(96a + 1).
  - At a = 2, log₂K = 786432·log₂1025 + log₂193 = 7865435.0416 (50-digit decimal arithmetic), inside the filed interval [7865435.03, 7865435.05]. K has about 2.368·10^6 decimal digits.
  - Field (5) gives 2(η + M) ≤ B(37) and η ≥ 16γ²(C + 2) with γ > K^K, so 37T > 2K·log₂K. If T ≤ K, then log₂K < 18.5; so T > K once K ≥ 2^19.
  - The remark is correct, and nothing depends on it (C8).

## Generality and corrections (summary; full text in target.md)

- **G1.** Environment sockets over every alphabet (library `Map.match_env`), so that Part IX cites one statement.
- **G2.** Compressions for every t (the route and the library ignore t ≥ 100).
- **No class-free form here.** Part X's §10 discharges the classes; Part I 4.3(b) relates the result to AP2 and PP.
- **C1.** Part I filed ids map to its design ids (table in target.md, head 920e277).
- **C2.** "PlanarPricesInPositiveCharacteristic §1(b)(c_m)" is PP 2.4 (c_m) at #7654. The same stale numbering appears in Part X's filing.
- **C3.** (G1)–(G10) belong to Part VII; cite them, do not restate them.
- **C4.** The classes are named by Part I 4.1 = PP 2.2; their closings in Parts II and III are comparisons; the constant K is PP 2.2(e). Hence no dependency on the untriaged Part III.
- **C5.** The relation with AP2 §8.1(c) and PP 2.4 (c_m) is Part I 4.3(a)–(b).
- **C6.** Lean locators go by file and declaration, not by line.
- **C7.** The bound on partition functions is a route step here and in Part VI.
- **C8.** The Checks are the filer's; the §12 remark is a Check.
- **C9.** Degenerate parameters: T ≥ 1 in §11(d), and K, w ≥ 1, finite Δ and b ≥ 1 where the filing needs them.

## Sources

- One work, OAI26lib, `author-page`, certified, Apache-2.0, under the same key and at the same commit as Part I, Parts II and IV–VI (checked in their manifests), Part VII and PP.
- `sources check` on the package manifest reports 0 problems. No needs-references request is made.

## Suspicious text

None. The filed text and the sibling issues contain no instructions addressed to the worker.
