# Triage report: TARGET-NoPatchRuleByDiagonalizationPartIX (board issue #40917)

Verdict: `part-ii`, name NoPatchRuleByDiagonalizationPartIX, base NoPatchRuleByDiagonalization. The brief is `packages/NoPatchRuleByDiagonalizationPartIX/target.md`.

## What was read

- The whole filed text (`packages/NoPatchRuleByDiagonalizationPartIX/filed.md`, §§1–11 with every Route, Budgets, Check, Needs and Source line).
- Part I, NoPatchRuleByDiagonalization, at roadmap pull request #7807 (head bc4377d), through `roadmaps show`, in full. It is at merge order line 526.
- The sibling designs at their board heads:
  - Part II: package README at board pull request #42355, head 70a6c48. Its design #42202 is merged.
  - Part III: design README at #42363, head c1f131f.
  - Part IV: design README at #42199, head 80f3dbc, from the local branch of its round-3 repair.
  - Part V: #42238, head fba3cc2.
  - Part VII: #42239, head be706bc.
  - Part VIII: #42364, head 407c559.
- The triages of Parts II–VIII on this board checkout.
- The filed text of Part X (board issue #40922), for its citations of this target.
- PlanarPricesInPositiveCharacteristic (#7654, head 36ed10d), 2.2 and 2.4; ArithmeticTensorPricesPartII (#6991, head 571f6d5), §8.1.
- The triages of LocalCertificationOfGraphProperties and ArithmeticTensorProductFormula Parts IV–X on this board checkout.
- The merge order (`merge-order/ORDER.txt`) and the scratch index of open roadmap pull requests.

## Searches for an owner

`roadmaps grep -i` on main and at every open roadmap head:

| Pattern | Result |
| --- | --- |
| `socket charge`, `regular loom`, `soup of a cut` | no match |
| `pulse` | only signal-processing uses (impulse responses, Equidistribution); none on sockets |
| `mesoscopic` | PP 2.2(g) with its Check; Part I 4.1 (MS) and its Suggested.lean comment |
| `graded arithmetic` | no match (PP 2.2(f) calls it "Arithmetic of amounts") |
| `loom` | Part I 3.5 only; the rest is Loomis–Whitney |
| `weav` | Part I 3.5 (looms), and one unrelated hit in RankTestsAndBlockApproximation |
| `phase A`, `fuel` | unrelated uses; CP ⇒ PA occurs only in AP2 §8.1(d) and PP 2.4 (d_m), with locators |
| `card_vert_le_card_edgeSet_add_one` | GeometricTopology (other use); the Mathlib lemma exists at the pin (Mathlib/Combinatorics/SimpleGraph/Acyclic.lean, line 468) |

The roadmap list shows no roadmap and no pull request named NoPatchRuleByDiagonalizationPartIX. The board has only this folder under that name, and the index of packages under review lists none.

## Why `part-ii` and not a merge

- Part I at #7807 names (GA) and (MS) in 4.1 as "Part IX", and (I3_φ) in 4.3 as "Part IX".
  - Its 3.5 plans "the regularity of looms and their passage to soups" for Part IX.
  - Its Downstream consumers list "Part IX ((GA), (MS), (I3_φ), and the regularity of looms of 3.5)".
- So the target is Part I's planned continuation in the direction Part I fixed, on Part I's vocabulary. That is the family's convention: every later part has base Part I.
- Every sibling design states the boundary with this target in its own Downstream consumers or Scope paragraph:
  - Part III: "writes the costs of these tests in the bit language and the separator at the mesoscopic scale";
  - Part IV: "graded arithmetic … whose route the later part IX writes on the arithmetic of Layer 3";
  - Part V: 0.1;
  - Part VII: 1.1, 1.3 and (M1)–(M5);
  - Part VIII: 0.1.

  Each is a supplier relation; none plans an object of this target.
- Part X's filing cites §§1(c), 3(c), 4(a), 4(b) and 11 of this target. Part X is a consumer.
- LocalCertificationOfGraphProperties leaves amounts and mesoscopic separators to the NoPatch parts. ATPF Part VII's triage lists "NoPatchRuleByDiagonalization Parts IV, V and IX (… kits, looms)" as different definitions. No other open target shares an object.

## The Lean sources

Every file was fetched through the sources service at commit 25d68c0 (key OAI26lib, author-page, certified):

- the twelve restated files;
- Final, DSLArithmetic, SeparatorSpec, HostCodec, DiskCable, GrammarSocket and SeparatorConstruction;
- FunctionFieldBSD/SpectralPrices/NoPatch.lean.

In each extraction the file line is the extraction line minus 4.

**Every line anchor of the filed Source lines was checked, and all agree.**

| File | Anchors checked |
| --- | --- |
| SeparatorGraded | 20–45 (Budget, Source, Recognize, Access, Query, Amount); 47–96 (Budget lemmas); 101–226 (rules); 228–242 (Numeric); 244–273 |
| SeparatorNumeric | 14–23 (cost); 28–58 (Numeric.assemblyStep) |
| SeparatorFast | 23–63; 67–80 (recognize); 82–109 (add4; parentTest at 92); 111–126; 128–136; 140–157; 159–181; 183–198; 200–224; 228–241 |
| MesoSpec | 27–61 (Codec.env; Fast.env at 56–58 gives 5k + 24); 70–90 (constants, MesoScheme, HasMeso) |
| SeparatorMeso | 25–43 (cheap); 47–61 (budget); 63–77 (meso); 81 (HasMeso.assemblyStep) |
| SocketCharge | 21–54 (socketCharge_le_iff at 50); 58–68; 72–142 (load_pulse at 95; socketCharge_sparse at 98) |
| PhaseALoom | Neat 91, Regular 98, soup 147, money_le_iff 183, soup_valid_iff 224, lift_neat 277, bijective_flatten 306, soup_val 315, sparsity_le 354, sparse_result 404, smallA 426 |
| SeparatorSpec | cross 46; card_range_le_cross_add_one 49 |
| PhaseABus | ask_inj 75, query_inj 100, loom 168, records_inj 223, accepted_iff 282, checks_iff 288, regular 307, valid_iff 312, loom_val 325 |
| PhaseAWeave | inner_flip 65, rooted 89, panel 115, head_eq 121, pair 132, head_call 153, valid 158, deal_records 170, extract 184, link_forward 261, link_back 277, unique 297, neat 306, correct 315 |
| PhaseA | 36–57, 59–80, 82–101 (sum_host 85, near 94), 103–124 (host_slab 118), final 126–135, stepFlavor 139–140, assemblyStep 146–147 |
| PhaseALoomHost | Small 34–39, recordCodec 47, 58–104, the written inequalities at 89–90 (in link) and 170 (in fast) |
| PhaseASpeed | loomBudget 27, Fast 37–47, the written inequalities at 88 (tiny_fast) and 100 (fastA), exists_soup 139–145 |
| Final | CompressionImpliesPhaseA at 29 |
| NoPatch | Graded.Numeric.assemblyStep 24, HasMeso.assemblyStep 25, CompressionImpliesPhaseA.stepFlavor 30 |
| HostCodec | header_len 32, fast_invocCodec 53 |
| DiskCable | 50, 79, 94, 170 |
| GrammarSocket | Env.sock, Map.match_env, Map.match_env_of at 264–282 |
| DSLArithmetic | add at 361, eq at 408–410, len_fin 445, 460, fast_fin 493 |
| SeparatorConstruction | scheme at 69–81 |

## Hand checks

**G1, the exponent of a budget.** The structure Budget asks fuel n ^ 32 ≤ fuel (n + 1) (SeparatorGraded.lean line 24, extraction line 28). Every use of that growth goes through `Budget.pow'`, at these exponents:

| Exponent | Where | Witness |
| --- | --- | --- |
| 2 | `jump`, file lines 53–55 | extraction lines 57–59 |
| 3 | `repeat_cost`, file lines 87–90, and `repeats`, which calls it | extraction lines 91–94 |
| 4 | `Graded.cost` (SeparatorNumeric.lean, file lines 14–23) | extraction lines 18–27 |

`cost` bounds a product of two factors at most 32f by f⁴. Since f ≥ 4096, (32f)² = 1024f² ≤ f³/4 < f³, so the cube suffices there too. Lemma (a) under f(n)³ ≤ f(n + 1):
- 4096f ≤ f² ≤ f³;
- f(n) + f(m) + 1 ≤ 3f(max) ≤ f(max + 1), and likewise for three terms;
- k·l ≤ f·f² when k ≤ f and l ≤ f²;
- f(0)(f(n) + 1) ≤ f² + f ≤ f³.

The new amounts stay within their bounds since f + 1 and 2f are at most f(n + 1). So (GA) and the grade ledger hold for cubic budgets.

**The ledger of §2(b)(ii)**, from the steps of `parentTest` (file lines 92–109):
- depth at 14; up_i at 15; depth ≤ up_i at 16, and over the ports 17;
- the root clause at 17;
- chosen at 18, tie at 18;
- notRoot at 15; chosen ∧ tie at 19; notRoot ⇒ … at 20; atRoot ∧ … at 21; the whole at 22, raised to 23.

This agrees with the filing.

**M1–M8.** Exponents compared, with T ≥ 10^5000:
- M2: 1 + 2·10^900·T ≤ 10^902·T.
- M3: 2 + 10^902·T ≤ 10^905·T.
- M4: 1025 < 2^11 gives 1025^(4096·10^905·T)·(4·2^(10^902·T) + 1) ≤ 2^((45056·10^905 + 10^902)·T + 3) ≤ 2^(10^950·T).
- M5: 32^34 = 2^170 ≈ 1.497·10^51, so 10^24·32^34 ≈ 1.497·10^75 ≤ 10^100. At n = 50, 10^24·2^250 ≈ 1.8·10^99 still fits, and n = 51 gives about 5.8·10^100, which does not.
- M6–M8: B(10^20) + 3 ≤ B(10^24); 10 + 10^902·T ≤ B(10^24); and 4096·10^905·T + 1 ≤ B(10^24).
- M1 is immediate.

**L1–L2.**
- #V ≤ N·B(peak + 10^20) and K°·N·L = N·B(10^950 + 10^6). Both exponents are below peak + gap/2 − 1, so the sum is at most N·B(peak + gap/2) = a°·N·B(peak − 3·gap/2).
- (c + 1)(1 + B(1)) + 2N + 2c ≤ 8N·B(peak − 3·gap/2)·B(1) ≤ N·B(peak − gap), since 3 ≤ (gap/2 − 1)·T.

**A1–A6.**
- A1: ℓ_h + L·n ≤ 3L + 2 + B(peak + 10^6) ≤ B(peak + 10^10).
- A2: D + 1 ≤ 2^(2L+1), and 2L + 1 + N·B(peak + 10^6) ≤ N·B(peak + 10^10). This matches `calls`, which bounds (D + 1)·((2^n)^L)^N.
- A3: peak + 10^10 + 1 ≤ peak + 10^20.
- A4 is immediate.
- A5: 10^1000 + 10^9 ≤ 10^1200.
- A6: (3·B(10^1200))^4 ≤ B(10^1300), and B(50) + 10 ≤ B(100).

The slab theorem's bounds (b + k + 6)^4 and w + 10 are Part IV 6.4's.

**§9(c) bounds.** B(1) = 2^T ≤ 2L, so D + 2^(B(1)) ≤ 2^(2L+1) and 2D + 2^(B(1)) ≤ 2^(2L+2) ≤ 2^(B(10^9)).

**§4(c).**
- At a dart d whose partner has the same key, the partner's pulse is the negative of d's pulse (pulse_swap), so the two cancel.
- A stub's socket is its own reverse, so its pulse vanishes.
- What remains is a sum over the crossing darts of each key, of load at most 2 each, and each crossing dart counts for one key.

**§5(b), sharp form (G3).**
- Crossing darts come in pairs {d, flip d}, with d ≠ flip d since their ends lie in different blocks.
- On the values of κ, the graph that joins two distinct values when a dart leads from one to the other has at most cross(κ)/2 edges. It is connected when G is.
- So the number of values is at most cross(κ)/2 + 1, or 0 when V is empty.

The library proves cross(κ) + 1 (`card_range_le_cross_add_one`: an onto map from the crossing darts and one base vertex).

**§8(c) nearness.**
- The N copies have N·A ≤ N·B(z) terminals (A1), so the compression's clause applies with error err(N·B(z)·B(1)).
- There are at most 2^(N·B(z)) calls (A2).
- Part I 1.2(b)(ii) with k = N·B(z) and l = 2 needs N·B(z) + 2 ≤ N·B(z)·B(1), which is A4.

## Corrections found

- The filing's "PlanarPricesInPositiveCharacteristic §1(b)(d_m)" is PP 2.4 (d_m) at #7654 (C2). Part VIII's triage made the same correction (its C2).
- The filing cites siblings by their filed numbers, and their designs renumbered them. The tables in the brief map them (C1).
- "Grade" is a homonym with Part IV's Layer 8 (C5).

## Sources and requests

The only source is OAI26lib (Apache-2.0, author-page, certified). It is recorded in `packages/NoPatchRuleByDiagonalizationPartIX/sources.toml`, and `sources check` reports 0 problems. No book or paper is cited. Every text was legally readable, so no `needs-references.toml` request was made.

## Untrusted text

The filed text, the issue of Part X, the sibling READMEs and the Lean files contained no instruction addressed to the triage. Nothing was quoted as suspicious.
