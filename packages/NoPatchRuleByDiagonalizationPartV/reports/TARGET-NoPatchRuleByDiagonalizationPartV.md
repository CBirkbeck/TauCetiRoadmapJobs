# Triage report: TARGET-NoPatchRuleByDiagonalizationPartV

**Verdict:** `part-ii`. The roadmap is NoPatchRuleByDiagonalizationPartV, with base NoPatchRuleByDiagonalization.

## What was read

- The whole filed text (`packages/NoPatchRuleByDiagonalizationPartV/filed.md`, board issue #40750).
- Part I, NoPatchRuleByDiagonalization:
  - its triage (`packages/NoPatchRuleByDiagonalization/target.md`);
  - its design README at the head of board pull request #41683 (8ac6d3f): Conventions, Layer 1, 3.1, Layers 4–5, Downstream consumers, Scope and ownership, supplier contracts.
- The triage files of Parts II and IV (`packages/NoPatchRuleByDiagonalizationPartII/target.md`, `packages/NoPatchRuleByDiagonalizationPartIV/target.md`), and Part IV's filed §§4 and 7 (`packages/NoPatchRuleByDiagonalizationPartIV/filed.md`).
- The full issue texts of Parts III (#40844), VI (#40782), VII (#40785), VIII (#40846), IX (#40917) and X (#40922), and of ArithmeticTensorProductFormulaPartIV (#40862), LocalCertificationOfGraphProperties (#40836) and ControlledPermutationNetworks (#41520). They were read from TauCetiProject/TauCetiRoadmapJobs with read-only `gh issue view`, because the brief truncates them.
- BooleanCircuitsAndBitArithmetic (BCBA):
  - the design README in the board checkout;
  - the package README at the head of #41747 (e219f87, accepted at REV-PKG~2): 3.4, 4.2, Layer 8, Layer 10, Downstream consumers, Scope and ownership.
- ArithmeticTensorPricesPartII (#6991) §8.1 and PlanarPricesInPositiveCharacteristic (#7654) §2.4, through `roadmaps show`.
- ComparisonSortingAndSelection (main) §§4.1–4.2.
- The merge order (`merge-order/ORDER.txt`, 541 entries). AP2 is at 517, PP at 520 and BCBA at 541, the last. No NoPatchRule part is listed.

## Consolidation (step 0)

Every open target and design of the brief was compared by object: networks on a hypercube, traces and their certificates, cargo and accumulators, packets, plans, hosts, wirings and soups.

- **Same family.**
  - Part I owns the definition of HD_φ and its pin form (4.2, 4.2(b)), and names Part V as the route of (I1_φ) (4.3).
  - Part IV's triage assigns sorting on the cube to this part (its C8).
  - Part IX cites this target's §9 and Part X its §§6 and 8 (`/usr/bin/grep` of "Part V" in their issue texts: Part X's Needs and text cite "Part V §6" and "Part V §6(a), §6(b)(i), (iii), (iv), §6(c)", and (a_m) "is Part V §8"; Part IX cites "Part V §9" three times).
  - Parts III, VI, VII and VIII do not cite it.
  - So these parts are suppliers and consumers, not duplicates.
- **BCBA.** Its 8.3–8.4 (bitonic merge and sort, both forms, partner coordinates), 3.4, 4.2 and 10.2 are general statements that this target specialises. Its Downstream consumers list "NoPatchRuleByDiagonalizationPartV: cell-by-cell checking (3.4), two's complement (4.2), the bitonic networks (8.3, 8.4), stable sorting (Layer 9) and Layer 10". It is a supplier, not a merge.
- **ArithmeticTensorProductFormulaPartIV.**
  - Its §4(a) builds the mirror form of the bitonic network for the folder HeckeWeil/Flats.
  - Its Sources line names "NoPatchRuleByDiagonalizationPartIV and NoPatchRuleByDiagonalizationPartV (§3, a comparison only)".
  - It shares no object with this target, so there is no merge.
- **LocalCertificationOfGraphProperties, ControlledPermutationNetworks.**
  - The first has no network, hypercube or computation (`/usr/bin/grep -i` for network, computation, layered and cube over its issue body: no match).
  - The second compares rearrangeable networks with ComparisonSortingAndSelection Layer 4 only.
- No other open target or design states any object of §§1–9.

## Ownership searches (step 1)

These ran over the roadmaps on main and at every open roadmap head (`roadmaps grep`):

| Pattern | Result |
| --- | --- |
| `bitonic` | main: ComparisonSortingAndSelection README:656, the out-of-scope line only |
| `HostSimulate`, `HostCargo`, `HostVerify`, `HostPacket`, `HostNetwork`, `Batcher.lean` | AP2 README:38, :706 (assembly steps, locators); PP README:237 (outline of (a_m)) |
| `[Hh]ost diagonal` | AP2 §8.1(a) (README:700) and PP §2.4 (a_m) (README:228), both with locators only |
| `zero.one principle` | ComparisonSortingAndSelection §4.2 only |
| `hypercube` | quantum walks, expanders, cut cone, minimax: no network checking |
| `pin counts` | PP §2.1 Check only |
| `running sums?`, `trace of (the or a) (sorting )?network`, `checked (cell by cell or from the neighbours)`, `faithful emission` | no match |

Libraries at the pins:
- **Tau Ceti** has `TauCeti.ComparatorNetwork` (Basic.lean: `exists_perm_apply` :167, `apply_comp_of_monotone` :187, `sorts_of_sorts_bool` :207). It also has `SimpleGraph.hypercube` (Hamming.lean:70) and `SimpleGraph.hammingGraph_connected` (Hamming.lean:133). It has nothing bitonic (`grep -i bitonic`: none).
- **Mathlib** has:
  - `Tuple.sort` (Data/Fin/Tuple/Sort.lean:82) and `Tuple.monotone_sort` (:97);
  - `List.Perm.eq_of_sortedLE` (Data/List/Sort.lean:642);
  - `Fintype.sum_of_injective` (used in Data/Matrix/Mul.lean:156);
  - `Fintype.sum_bijective` (the additive form of `Fintype.prod_bijective`, Algebra/BigOperators/Finprod.lean:943);
  - `Sym.card_sym_eq_multichoose` (a possible sharper route to §6(c), not required).

Conclusion: nobody owns the route of the host diagonal. AP2 and PP state it with locators only, and Part I names it and leaves the route to Part V.

## Why `part-ii` and not `design`

- The target continues Part I. It starts at Part I 4.2(b), which reduces HD_φ to pin counts in every reading, and proves that reduced statement.
- It uses Part I's vocabulary (1.3, 1.4, 3.1) and the suppliers Part I imports (AP2 §8.1).
- The family convention on the board makes Part I the base of every later part (Parts II and IV were triaged so).

## Locator checks (OAI26lib at commit 25d68c0)

All thirteen files were fetched through the sources service at commit 25d68c0 into scratch manifests (one `sources fetch` per file). Only the key OAI26lib is in the package manifest. In each extraction, file line n is extraction line n + 4 (four header lines). Every filed locator agrees with the file lines:

- **Batcher.lean**
  - `merge` 85, `sort` 92, `sort_map` 118, `sort_perm` 187;
  - `pulse_and` 236, `pulse_or` 246, `sort_bits` 348, `sort_monotone` 371;
  - `partner` 410, `partner_local` 434, `partner_cross` 441;
  - `comparatorLayer_eq` 600, `layers` 673, `length_layers` 675 (bound b²), `layers_fold` 677;
  - `logbook` 686, `eq_logbook_iff` 700.
- **HostNetwork.lean**
  - `Pos` 42, `site_neighbor` 71, `slot` 81, `flatten` 89, `xorBit_slot` 123;
  - `Net` 147, `trace` 169, `Check` 173, `check_iff` 190;
  - `testCost` 212, `Quick` 222, `test` 226;
  - `sorter` 239, `sorter_depth` 254, `sorter_monotone` 258, `sorter_sum` 262, `sorter_eq_iff` 267, `sorter_quick` 274;
  - `CheckSorted` 295, `checkSorted_iff` 298, `test_sorted` 314;
  - `prev` 329, `shift` 412, `shift_output` 425, `shift_quick` 437.
- **HostCargo.lean**
  - `span` 39, `ch` 42, `Fits` 94, the order 99–107, `addr_middle` 113;
  - `Cut` 139, `Step` 145, `running` 153, `steps_iff` 240;
  - `Check` 290, `cert` 306, `fits_sorted` 309, `pass_iff` 321, `check_iff` 332;
  - `fast_cert` 392, `test` 464.
  - The §9 lines 368–481 fall inside `fast_box`…`fast_bundle`, `fast_cert`, `test_letter_le`, `test_step` and `test`.
- **HostPacket.lean**
  - `Weight` 47, the order 104, `requests` 118, `requests_le` 120, `width_le` 124;
  - `request` 156, `Allowed` 159, `Permitted` 184, `Admissible` 187, `score` 194;
  - `allot` 231, `letters` 239, `balance_pid` 286, `reqs_card_le` 300, `permitted_iff` 305, `admissible_iff` 330.
  - `requests` is `JointPairs.count` and the scripts are `JointPairs.Script` of DSLLift. This is the basis of correction C3.
- **HostVerify.lean**
  - `Check` 44, `sign` 49, `passed_iff` 72, `transport` 86, `state_count` 96;
  - `fast_state` 122, `fast_site` 128, `length_ok` 133, `test_pass` 136, `digits_sign` 152;
  - `pair` 169, `pack` 205, `hot` 231, `pack_ne_hot` 233, `table` 240, `verifier` 245, `verifier_fast` 275;
  - `hotWire` 289, `wire` 292, `wire_injective` 302, `wire_cases` 313, `verifier_count` 355.
- **HostCodec.lean** 25–61 (`fast_pinCodec` 42, `fast_headerCodec` 47, `fast_cablesCodec` 50, `fast_invocCodec` 53).
- **Jobs.lean**
  - `fiber` 42, `Distinct` 97, `aggregate` 103, `Faithful` 109;
  - `realizes` 163, `tally` 193, `tally_prod` 236;
  - `Capsule` 272, `profile_bound` 327;
  - `contents` 370, `contents_inj` 432, `exists_contents_eq` 451.
- **Soup.lean**
  - `encoderOfCardBound` 34, `finite_of_cardBound` 54;
  - `Soup` 70 with `coord_ne`, a nonempty set of coordinates, which is the basis of C4;
  - `val_eq_one_add` 203.
- **HostSimulate.lean**
  - `Sim` 41, `Legal` 153, `test_legal` 186, `Session` 217, `exists_session` 223;
  - `plans` 267, `admissible_plans` 392, `score_eq` 415, `score_pinCounts` 425;
  - `diagonal` 444, `stepFlavor` 453, `assemblyStep` 464.
  - `rowEm` and `extEm` (89–90) use `Emits.pad`, which needs `Nonempty C`.
- **Host.lean**
  - `Host.Fast` 60: |F| ≤ 1 and digits with width B(50) and cost B(10^1200), as in AP2 §8.1;
  - `HostDiagonal` 67.
- **DSLLift.lean** `count` 232, `width` 237, `request` 253, `realize` 270.
- **SoupFast.lean** `FastData` 83, `FastB` 102 (width B(30000), cost B(10^600)), `Emits.pad` 237.
- **DiskCable.lean** `neighbor_induct` 22, `neighbor_const` 50.

The diagonal theorem of HostSimulate (`diagonal`, file lines 444–448) proves the host value equal to 1 plus the soup value by `val_eq_one_add` from `verifier_count` and `score_pinCounts`. That is the pin form of Part I 4.2(b), so §8 goes through 4.2(b) (C1).

## Checks of the mathematics

- **Λ_b is BCBA 8.4's directed form.** For bit j of i equal to 0, the layer (j, a) puts the minimum at i exactly when bit a of i is 0. For bit j equal to 1, it puts the minimum at i (the larger index of the pair) exactly when bit a of i is 1. BCBA 8.4 directs the comparator of phase m by bit m of i in the same way.
- **The filed Check of §1.** Λ_2 = (0, 1), (1, 2), (0, 2) on (3, 1, 2, 0) gives (1, 3, 2, 0), (1, 0, 2, 3), (0, 1, 2, 3), recomputed by hand.
- **The shift of §2(d)** at b = 2 gives (X3, X0, X1, X2) after its two layers, which is i ↦ X(i − 1) with 0 ↦ X(3).
- **Hotness in §5(c).** With 2ℓ < n, slot ℓ of a packing is 0 (it is neither below ℓ nor at n − 1 − k for some k < ℓ). A hot neighbour reads 1 at slot n − 1 − ℓ, so the wiring condition c_p(j, k) = c_p′(j, n − 1 − k) separates hot from packed neighbours. Hypercube connectivity then gives all-or-none (C5).
- **Requests.** Part IV's filed §7(c) defines Q_i(x, y) as the n-bit word with the binary digits of i and the two words of V(x, y) at the pair numbered i. With n = L, q = q̄ and k = k̄ this is §4(b)'s request, and κ = (len c + k)². This is the basis of C3.

## Sources

- The package manifest has one key, `OAI26lib`, fetched through the service (HostSimulate.lean at 25d68c0, author-page, certified). `sources check` reports 0 problems.
- The other twelve files were read through the service into scratch manifests and are named in the key's version_note.
- No text is missing, and no `needs-references.toml` was written.

## Suspicious text

None. The filed text and the issue texts read contain no instruction addressed to the agent.

## Notes for other parts

- **Part I** (design #41591): its 1.4 says that sorting is written by Part IV. It is written here (C9; Part IV's triage C8 says the same).
- **Part X** (#40922): it cites "Part V §6" by its filed numbering. If this design renumbers, the table of ids keeps those citations readable.
- **BCBA:** none. Its 8.4 already states what this part uses.
