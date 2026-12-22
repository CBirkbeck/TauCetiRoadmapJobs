# PORT-NoPatchRuleByDiagonalizationPartV

- Branch: `roadmap/no-patch-rule-by-diagonalization-part-v`, from main at `d6212b7`.
- Head commit: `d995b123a413104bd89573e91495192361814d22`, message `NoPatchRuleByDiagonalizationPartV: roadmap (README, Suggested.lean, metadata)`.
- Files: `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed. No supplier addition (`additions.json` is `{"additions": []}`).
- Build: `lake build TauCetiRoadmap.NoPatchRuleByDiagonalizationPartV.Suggested` ends with `Build completed successfully (2170 jobs).` It gives 5 warnings, all `declaration uses 'sorry'`, at lines 143, 171, 188, 446 and 457: `Network.check_iff`, `checkSorted_iff`, `scan_iff`, `exists_fast_host_pinCount` and `hostDiagonal`.
- Gate summary line: `gate NoPatchRuleByDiagonalizationPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

This roadmap serves, given named inputs, two groups of statements. The first is the pair that DivisorClassesOnSurfacesOverFiniteFields is to make: for smooth projective schemes of dimension at most 2 over finite fields, the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1); and for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds. The second is the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. Both are reached through the failure of the patch rule, proved by the diagonal argument of NoPatchRuleByDiagonalization: modulo a prime through the planar input of PlanarPricesInPositiveCharacteristic, and dyadically through ArithmeticTensorProductFormula. This roadmap is the fifth of the ten parts of NoPatchRuleByDiagonalization. It proves the first input of that argument, the host diagonal, in every reading at once: at every scale one fast host V on the hypercube {0, 1}^L of processors has, for every soup S small and fast of type B, an input x with V_φ(x) = 1 + S_φ(x). The route has four steps:

- The bitonic list on 2^b positions and networks laid out in blocks over the hypercube. A family of traces passes the check from each processor's star of neighbours exactly when it is the true family, for networks over any set of values, and the sorted check also certifies that the input is ascending.
- Totals per address by sorting and one cyclic scan.
- A universal signed count of admissible plans of packets, and one host V, fixed before any soup, whose pin counts are [i = 0] plus that count.
- The simulation of every small fast soup by an input of permissions, built from the pairwise lifting of NoPatchRuleByDiagonalizationPartIV. This makes the pin counts [i = 0] + c_i(x), and the pin form of NoPatchRuleByDiagonalization §4.2(b) then gives the host diagonal.

Layer 0 states the 48 size budgets at a scale that the cost clauses close with. Layer 6 states the tools on tapes, faithful emissions and capsules that the simulation uses and that the later phase B takes. `Suggested.lean` states five theorems against the pinned Mathlib: the check from the neighbours, the sorted check, the scan, the pin form and the host diagonal with one host for every reading.

## Roadmaps this one depends on that are still pull requests

NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartIV, BooleanCircuitsAndBitArithmetic and ArithmeticTensorPricesPartII. ComparisonSortingAndSelection, the remaining supplier, is on main.

Four roadmaps are named in the Summary or the consumers only, so none is a supplier: PlanarPricesInPositiveCharacteristic, ArithmeticTensorProductFormula, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, all open pull requests. Two more are named the same way: TateShafarevichFiniteness, which is on main, and DivisorClassesOnSurfacesOverFiniteFields, which is a board package.

No id cited here is defined only by an open revision. The overlap report lists none, and none was found.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form, so it is ported byte for byte (checked with `cmp`). It has:

- five headline theorems, each with `sorry`;
- only the definitions those theorems need, each with a real body;
- no sorry'd data, no `set_option`, no `lemma` and no padding;
- an import header of six Mathlib modules, each present at the pin.

`#min_imports` suggested `Batteries.Data.Int`, a module of another package, in place of `Mathlib.Data.Int.Bitwise`. I kept the Mathlib module, as the brief requires.

The restatements of NoPatchRuleByDiagonalization's objects stay:

- the objects are `Reading`, `Scale`, `Derivable`, `IntDerivable`, `Presentation`, `Soup` and `Host`, with their API;
- `exists_fast_host_pinCount` and `hostDiagonal` cannot be stated without them, and a roadmap file cannot import another roadmap's module;
- I compared them text against text with that roadmap's Lean file at the head of its open pull request: the bodies are the same;
- the only difference is that its `Scale.neighbour` is the generic `neighbour` here, the same one-line body, which Layer 2 also uses;
- `Soup.signedCount` is added, because that file does not state the signed counts;
- the namespace differs, so no fully qualified name is shared with any roadmap I can read.

Signatures: I appended `#check @name` for all 49 declarations to the file, built it once and then restored the file. Every elaborated type matches its README statement and keeps all its binders:

- `Network.check_iff` and `checkSorted_iff` are stated over any `α`, the second with `[LinearOrder α]`;
- `scan_iff` keeps both hypotheses, `0 ≤ limit d` and the consecutive-address condition `hrun`, together with `Monotone a`;
- the last two theorems quantify over `s : Scale`.

Nothing changed as a result.

## Supplier replacements and duplication removals

None. Each check below found no restatement to delete.

- **Library declarations, checked at the pins.**
  - Mathlib: `Tuple.sort` and `Tuple.monotone_sort` (`Mathlib/Data/Fin/Tuple/Sort.lean`); `List.Perm.eq_of_sortedLE` (`Mathlib/Data/List/Sort.lean`); `Fintype.sum_of_injective` (`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`, the additive form of `Fintype.prod_of_injective`); `Fintype.sum_bijective` and `Equiv.sum_comp` (`.../Finset/Defs.lean`); `finFunctionFinEquiv`, `finTwoEquiv` and `finProdFinEquiv`.
  - Lean core: `Nat.testBit_xor`, `Nat.xor_lt_two_pow` and `Nat.testBit_two_pow_mul_add` (`Init/Data/Nat/Bitwise/Lemmas.lean` of the pinned toolchain). The resolver had listed the last one as "found nowhere"; it is in Lean core.
  - Tau Ceti: `TauCeti.ComparatorNetwork` with `apply_append`, `exists_perm_apply` and `apply_comp_of_monotone`; and `SimpleGraph.hammingGraph`, `hypercube`, `hammingGraph_adj` and `hammingGraph_connected`.
  - The pinned Mathlib and Tau Ceti have no bitonic or Batcher network. Nothing else in Loogle's or LeanSearch's leads matched.
- **Search by object** on main and at the open heads (`roadmaps grep`):
  - "capsule", "faithful emission", "ascending tape" and "checked from the neighbours" occur nowhere else;
  - bitonic sorting, cell-by-cell checking and totals per key occur only in BooleanCircuitsAndBitArithmetic, which is cited;
  - "host diagonal" and pin counts occur only in the NoPatchRuleByDiagonalization family, ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic, each of which states the host diagonal and names this part as its route;
  - ComparisonSortingAndSelection leaves bitonic sorters out of its scope.
- **Board packages.** NoPatchRuleByDiagonalizationPartVIII, earlier in the merge order, has only a design. Its "aggregate weights" belong to kits over decks and are not the aggregates of 6.2. Parts IX and X only consume this part, through 0.1, 6.1–6.3 and 8.1, as the Downstream consumers say.
- **Variants, now stated in Scope.** Two kept variants of BooleanCircuitsAndBitArithmetic statements now say in one clause how they differ, in "Scope and ownership":
  - 2.2 is the cell-by-cell checking of its §3.4, laid out over the hypercube, read from the star of neighbours and taken over any set of values;
  - 3.2 is the totals per key of its §10.2, for addresses that carry no order of their own, with each run's bound tested after its end, cyclically.

## Edits to the README, and why

- **Summary, the scan headline.** The package wrote "each z_i is the amount of its letter plus, unless its address differs from that of the previous position, the previous z". At position 0 the previous position is 2^b − 1. When all letters share one address, that sentence adds z_(2^b−1) to z_0. The scan of 3.2 always cuts at 0, so this contradicted 3.2 and `scan_iff`. The new wording, "plus z_(i−1) when i ≥ 1 and the (i − 1)-th letter has the same address", matches 3.2.
- **Summary, length.** It went from 675 to 576 words. The guide to the layers now stands under `## How to read the build`, directly after the overview, and still says "below". The second paragraph and the neighbours paragraph are shorter. "Tau Ceti comparator networks" left the neighbours paragraph; it stays in the supplier contracts. No claim was added. The overview is still above the target of about 500 words, because the four headlines are stated with their hypotheses.
- **Scope and ownership.** The two variant clauses above.
- **Review remarks.** The accepted review's one small correction, C01 (the Comparison of NoPatchRuleByDiagonalization §3.1 does not name signed counts), was already applied in the package (FIX-RT~2, C03). I confirmed it in the three places it touches. All remarks of the red-team rounds were applied before the port.
- **Not changed.** The README was already in the required order: Summary, Conventions, Layers 0–8, Downstream consumers, Scope and ownership, Exact supplier contracts, References. Every section keeps its id. The Summary still opens with the end goal and the chain to it, as filed.

## Checks

Dependency check:

```
depcheck: 81 roadmaps, 303 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citations: `roadmaps resolve` on the ported README reports "Cross-roadmap citations found nowhere: None" and "Lean names found nowhere: None".

### Supplier citations, read at the heads above and on main

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1–0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D |
| 0.1–0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): grade (0, i₀, 2, C) precedes (0, j, 0, 1) below 10^5000 when i₀ < j, C ≤ 10^5000 |
| 1.1, 1.3 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | directed form sorts every linear order, depth h(h + 1)/2; partner clause on 2^g·σ + ρ |
| 1.1 | ComparisonSortingAndSelection §§4.1 and 4.2 | yes (main) | yes | output a permutation of the input; commutation with monotone maps |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | yes | yes | finite value sets there; the route's own induction covers any α |
| 2.5, 3.4, 4.5, 5.4, 7.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, easy maps, emissions |
| 2.5, 3.4, 4.5, 5.4, 7.2 | NoPatchRuleByDiagonalizationPartIV §§1.3–1.5, 1.8, 2.1–2.3, 3.3–3.5, 7.4 | yes | yes | connectives, quantifiers, equality at len·(k + l + 2), constructions, two's complement, image test and padding |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes | yes | recurrence S_j and the condition at run ends, for the keys that occur |
| 3.4 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | n + 2 digits for abs(z) ≤ 2^n |
| 4.2, 4.5, 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | k ≥ 1, n ≥ ⌈log₂((len c + k)²)⌉ + 2q, q ≥ max(4, w) through §7.2 |
| 5.3 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (a) constancy, for every L |
| 5.3, 7.4, 7.5, 8.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | wirings, pin counts, signed counts, (a) regrouping, the Comparison |
| 5.4, 7.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast host (|F| ≤ 1, width B(50), cost B(10^1200)); type B: cap ≤ N·B(10^1000 − 10^899), width B(30000), cost B(10^600) |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes | yes | exactly k slots when the coordinate set is not empty |
| 7.5, 8.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | (b), the pin form, every reading, the same host |
| 8.1 | NoPatchRuleByDiagonalization §1.1 | yes | yes | readings and ω_φ |

## Adversarial pass

The values below were computed in this job: with exact Python scripts kept in the scratch directory, from the elaborated Lean types, or by hand where the row says so.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 pins | L = 0, 1; general D = 2^(2L) | ⌈log₂ 2⌉ = 1 = 2·0 + 1; ⌈log₂ 5⌉ = 3 = 2·1 + 1; D + 1 ∈ (2^(2L), 2^(2L+1)]; the Lean `argumentBits` takes `Nat.clog 2 (D + 1)` = 2L + 1 digits | holds | none |
| 0.1 cables | L·n against B(peak) | L·n = B(10^6)·B(peak) = B(peak + 10^6), so L·n ≤ B(peak) is false; room to peak + 10^8 is 10^8 − 10^6 | as stated | none |
| 0.2 certificates | sorter and shift terms | sorter index peak − gap/20 + 10^613 + 2·10^6; shift index peak − gap/20 + 10^614 + 10^6 (larger); room gap/20 − gap/30 − 10^614 − 10^6 ≈ 1.67·10^898 | as stated | none |
| 0.3 plans, letters; log₂ forms | indices | plans room gap/10 − gap/15 − 10^710 ≈ 3.33·10^898; letters κ ≤ (B(10^620) + B(10^700))² ≤ 4B(2·10^700), room gap/10 − gap/20 − 2·10^700 ≈ 5.0·10^898; log₂ κ ≤ 2·10^700·T + 2 < B(1); log₂(N(B(peak − gap/10) + 1)κ) ≤ B(10^6) + 10^1001·T < B(10^610) | hold | none |
| 0.4 ladder | five inequalities | states room gap/30 − gap/40 ≈ 8.33·10^897; sites gap/40 − gap/50 − 10^6 = gap/200 − 10^6 ≈ 5.0·10^897; 2B(peak − gap/40) < B(peak) | as stated | none |
| 0.5 | 4 ≤ B(30000); D + 1 ≤ 2^span | room 30000 (indices 0 and 30000); log₂(D + 1) ≤ 2L + 1 = 2B(10^6) + 1 < B(10^610) | as stated | none |
| 1.1 bitonic list | Λ_2 on (3, 1, 2, 0); b = 0..4 Boolean; random integer arrays b ≤ 6 | Λ_2 = (0,1),(1,2),(0,2); trace (1,3,2,0), (1,0,2,3), (0,1,2,3); layer counts 0, 1, 3, 6, 10; all 2^16 Boolean arrays at b = 4 sorted; 300 random arrays per b ≤ 6 sorted | as stated | none |
| 1.1 direction bit (negative control) | minimum always on the smaller index, strides of Λ_2 | (3, 1, 2, 0) ends at (0, 2, 1, 3) | the Check is true | none |
| 1.1 layer (0, 0) | b = 1, (0, 1) | layer (0,0) gives (0, 0); layer (0,1) gives (0, 1) | as stated | none |
| 1.2 traces | b = 0 | one array, w_0 = x, no step | holds | none |
| 1.3 partners | h = 2, s = 1, r = 1; all h < 4, s < 9, r < 2^h, j < 6 | 5⊕1 = 4 = 4·1 + 0; 5⊕4 = 1 = 4·0 + 1; 5⊕8 = 13 = 4·3 + 1; identity true in all cases; 5 + 1 = 6 ≠ 4 | as stated | none |
| 2.1 run | depth 0 | the Lean `run` on `Fin 1` is X | holds | none |
| 2.2 (`Network.check_iff`) | (L, h, d) = (1,0,1), (1,0,2), (1,1,1), (2,0,1), (0,1,2) over {0,1}, and (1,0,1) over {0,1,2}, random bit indices and update tables, every input, every family of traces | exactly one family passes, the true one, in all six cases; flattening σ(p)·2^h + r is the Lean `slot` (`finProdFinEquiv` gives x₂ + n·x₁) | holds in both directions | none |
| 2.3 sorter (`checkSorted_iff`) | b ≤ 3 over {0,1,2} | output = input exactly for ascending arrays; output always a rearrangement; Lean `bitonicList` pairs (j, a + 1) with j = a, …, 0 match Λ_b | holds | none |
| 2.4 shift | (10, 11, 12, 13); b ≤ 6 on 0..2^b − 1; variant testing bits 0..t | (13, 10, 11, 12); cyclic shift in all cases; variant gives (13, 11, 13, 13), not a rearrangement | as stated | none |
| 2.5 costs (outline) | rebuilt from the rules | check 2^h(ℓ(2k + 2) + 1) + d(2^h(ℓ(k + k′ + 2) + 1) + 1) + 1; sorter (2k + 1) + c + 1 + 2k + 1 = 4k + c + 3; shift (L + h)(k + 2) + 2k + 1 | equal to ck and the stated costs | none |
| 3.1 order | amount ±1 on span + 2 digits | number of 1 is 1, of −1 is 2^(span+2) − 1, so (d, 1) precedes (d, −1) | as stated | none |
| 3.2 scan (`scan_iff`) | ((d,0),(d′,2)) with ℓ(d′) = 1; unsorted ((d,1),(d′,1),(d,1),(d′,0)); one letter with ℓ(d′) = −1 at an empty address; 300 random ascending arrays of 1, 2, 4 letters with every z within 1 of the running sums | steps fail and fitting fails; unsorted: steps hold for z = (1,1,1,0) while the total at d is 2 > 1; negative limit: steps hold, fitting fails; random: 9300 pairs, 0 mismatches (cyclic i − 1, as Fin subtraction in the Lean) | holds; ascending and ℓ ≥ 0 are needed | Summary headline corrected at i = 0 |
| 3.3 cargo check | L = ch = 0 | sorter depth `(bitonicList 0).length` = 0, shift depth 0; the check reduces to z_0 = amount(y_0) ≤ ℓ(address) | as stated | none |
| 4.1 lengths | payload count | span + 2 + 3(span + 2) + ā(2span + 3) ≤ the left side of "payloads" termwise, as span + 2 ≤ B(10^611) and 7span + 37 ≤ B(10^612) | holds | none |
| 4.4(i) credit | credit −1 with two requests at a processor with bit 1 | total −1 + 2 = +1 > 0 | the Check is true; the bound N(2^qh + 1)κ ≤ 2^span is used | none |
| 5.2 packing | (ℓ, n) = (2,5), (2,6), (3,7), all word pairs; (2, 4) | reversal law and slot ℓ = 0 in all cases; at n = 4 the all-ones pair is [1,1,1,1], the hot word | as stated | none |
| 5.3 pin counts | toy host on {0,1}², ℓ = 1, n = 3; sign tables all 1 and two random in {−2..2} | 2^12 = 4096 wirings; pin 0: 17, pin 1: 16; random: pin 0 = 3 and 1, expected 1 + family sum = 3 and 1; pin 1 = 2 and 0, expected 2 and 0 | as stated | none |
| 6.1 tapes | #I = 4, #α = 2 | 15 ascending tapes, 15 contents; (a, none) and (none, a) have equal contents | as stated | none |
| 6.2 jobs | jobs 0, 1, 2 with keys 0, 1, 0, two states | 15 profiles with distinct keys, 15 distinct aggregates | as stated | none |
| 6.3 capsules | (2,2,2,2), (3,2,2,3), (1,1,1,1), t = 0 | 17 ≤ 81; 87 ≤ 2197; 2 ≤ 2 (attained); 1 ≤ 1 | as stated | none |
| 7.1 cap at one processor; 7.4 specials | cap, i ≤ 3, multisets of at most 4 exponents in {−3..0} | totals (#m − cap, e + i, −e − i) all ≤ 0 iff #m ≤ cap and e = −i, in every case | as stated | none |
| 7.5 (`exists_fast_host_pinCount`) | elaborated type; pins | ∀ s, ∃ F, F.Fast ∧ ∀ S, SmallB → FastB → ∃ x, ∀ i : Fin (D + 1), pinCount = [i = 0] + signedCount; quantifier order host before soup | agrees with README 7.5 | none |
| 8.1 (`hostDiagonal`) | both readings with c_0 = 1, c_1 = −1 | dyadic 1 + 1 − 1/2 = 3/2 = 1 + (1 − 1/2); modulo m: C_0 = 2 = 1 + c_0 | holds; one host for every φ | none |
| Conventions witnesses | site of (1, 0) at L = 2 | σ = 1; ν(p, 1) = (1, 1) has site 3 = 1 ⊕ 2 | as stated | none |

Context and generality: none of the theorems uses section `variable`s apart from `α` in `Network`, and the `#check` output shows every binder. The README's generality matches the Lean's:

- 2.2 holds for any set of values;
- 2.3 for any linear order;
- 3.2(a) for any addresses with nonnegative limits and any order that keeps each address consecutive;
- 7.5 and 8.1 at a scale.

## Unresolved

- **Summary length.** The overview is 576 words, above the target of about 500, because the four headlines carry their hypotheses. Cutting further would turn headlines into topics.
- **Core key.** I kept `core = true` (math.CO), as Parts I, II, IV and VI have it. The accepted review left one question to the human reviewers: BooleanCircuitsAndBitArithmetic and ComparisonSortingAndSelection, the closest roadmaps in subject, leave the key out. This roadmap builds combinatorics on the hypercube and counting for a number-theoretic programme, so I read it as core.
- **Licence questions** for the human reviewers stand as the review raised them:
  - `Suggested.lean` names `Network.check_iff`, `checkSorted_iff`, `CheckSorted`, `sorter`, `slot` and `flatten` as openai/math does;
  - the manifest classes the raw files of openai/math as an author's page.
- **Downstream consumers.** The entries for NoPatchRuleByDiagonalizationPartIX and PartX say "planned as a roadmap of its own", the phrase NoPatchRuleByDiagonalization uses for its later parts. Both are board packages with filed text only.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Scope, "What the statuses mean", "Owned elsewhere", notation and conventions | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded (as in the package); T1 is "Route detail: in full", T2 "an outline" for exactly 2.5, 3.4, 4.5, 5.4 and 7.2; the two filed exceptions (the exact count b(b + 1)/2 in 1.1, the finiteness clause of 6.2(iii)) are carried; this port shortens the Summary and moves its guide under `## How to read the build`, with no filed statement touched |
| §1 (a)–(c) | 1.1, 1.2, 1.3 | reworded; the filed "addition in the Needs of BooleanCircuitsAndBitArithmetic §8" follows that text to BooleanCircuitsAndBitArithmetic §8.4 |
| §2 (a)–(e) | 2.1–2.5 | reworded; BooleanCircuitsAndBitArithmetic §3(d) is its §3.4 |
| §3 (a)–(d) | 3.1–3.4 | reworded; §3(b) is 3.2(b), with the general 3.2(a) beside it, said to give it; BooleanCircuitsAndBitArithmetic §§4(b), 10(b) are §§4.2, 10.2; the Summary's paraphrase of the scan now matches §3(b) at position 0 |
| §4 (a)–(e) | 4.1–4.5 | reworded; BooleanCircuitsAndBitArithmetic §10(a), (c)–(d) are §§10.1, 10.3, 10.4 |
| §5 (a)–(c) | 5.1, 5.2, 5.3 ((c)(ii)), 5.4 ((c)(i)) | reworded; Part II §6(a) is NoPatchRuleByDiagonalizationPartII §5.1(a) |
| §6 (a)–(c) | 6.1, 6.2, 6.3 | reworded |
| §7 opening, (a)–(d) | Layer 7 opening, 7.1–7.4 (7.5 assembles the pin form) | reworded; Part I §§3(c), 5 are NoPatchRuleByDiagonalization §§1.4, 3.1; Part IV §§4(a), 7(c), 7(d) are NoPatchRuleByDiagonalizationPartIV §§4.1, 7.3, 7.4 |
| §8 | 8.1 | reworded; Part I §§5(d), 11, 12(a) are NoPatchRuleByDiagonalization §§3.1(a), 4.2, 5.1(a) |
| §9 | Layer 0 (0.1–0.5) | moved (first in the order of building, as filed); the same 48 inequalities |

Citations follow the filed ones to the names and ids they have now:

- Part I §§2, 3, 5, 11, 12(a) are NoPatchRuleByDiagonalization §§1.3, 1.4, 3.1, 4.2 and 5.1(a).
- Part II §6(a) is NoPatchRuleByDiagonalizationPartII §5.1(a).
- Part IV §§1–3, 4(a), 7(c), 7(d), 8(a) are NoPatchRuleByDiagonalizationPartIV Layers 1–3 and §§4.1, 7.3, 7.4, 8.1.
- PlanarPricesInPositiveCharacteristic §1(b)(a_m) is its §2.4 (a_m).

Every filed section is carried. None is NOT CARRIED, and no report under `reports/` has a `corrected:` row.

## Beyond the filed text

Added in this port:

- the heading `## How to read the build`, holding the guide to the layers that the Summary carried;
- in "Scope and ownership", the clauses saying how 2.2 and 3.2 differ from BooleanCircuitsAndBitArithmetic §§3.4 and 10.2.

Carried from the accepted package and design:

- 3.2(a), the scan for any addresses with nonnegative limits;
- 7.5, the pin form as a section;
- the reading of a layer as comparators, with the condition a ≠ j;
- soups without coordinates, through the Comparison of NoPatchRuleByDiagonalization §3.1;
- the Layer 0 route through NoPatchRuleByDiagonalizationPartIV §8.1(b);
- the length clauses of 4.1 and 5.1;
- the citation of Batcher, pp. 309–310;
- `Suggested.lean`, with the restated objects and `Soup.signedCount`;
- the Checks beyond the filed ones.

## Doubts about the filed text

None. I opened one file of the named development, `Tensor/Diagonal/HostNetwork.lean` at commit 25d68c0. In it, `Net.check_iff`, `checkSorted_iff` and `shift_output` are stated as in 2.2, 2.3(b) and 2.4, at a scale for the first two, and are closed with no `sorry`. This bears out the filed status "proved in the collection's Lean development" for those sections. I did not reopen the other twelve files in this job; the package's reviews read them.


Pull request: #8014 (roadmap/no-patch-rule-by-diagonalization-part-v at d995b12)
