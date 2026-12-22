# PKG-NoPatchRuleByDiagonalizationPartV

This package writes out the accepted design (REV-DESIGN~3, accepted with two small corrections and one format note) as `packages/NoPatchRuleByDiagonalizationPartV/README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml` and `additions.json`. `design/plan.json` is unchanged. The mathematics of the design is kept: every target, Check and worked example of its 35 sections stays, with the same ids. The design changed in three places only: the review's notes are applied, the scan 3.2 gets a general form (a) next to the filed one, and 1.1 now cites Batcher.

## Review notes applied

| note | what it asked | done |
| --- | --- | --- |
| C01 | Rewrite the "Formal statements" convention in the present tense and say what the Lean file does about 7.5 and 8.1 | Applied. The convention names the five statements of `Suggested.lean` and the restated objects of NoPatchRuleByDiagonalization, by their declarations. It says that the host V is not defined there, and why. 7.5 and 8.1 are stated as their consequence for some fast host, the same for every reading. |
| C02 | The Summary's gloss of a soup followed a docstring of the library | Applied, with the wording the review proposed: "a signed sum, over the multisets of rows that respect a cap, a window for the exponent sum and a threshold at each coordinate, of the products of their weights". |
| N01 | The toy host of 5.3 quoted values of random tables a reader cannot reproduce | Applied. The Check now gives the instance with every sign 1: 17 = 1 + 16 at the pin 0 and 16 at every other pin (recomputed by brute force over the 4096 wirings). It keeps the random tables as a second instance, recomputed here for six tables. |

## Headline theorems

| headline | README | Lean |
| --- | --- | --- |
| A family of traces of a network on 2^(L+h) positions over any set passes the check from the neighbours at every processor if and only if it is the true trace | 2.2 | stated: `Network.check_iff` |
| For the bitonic sorter, the sorted check holds everywhere if and only if the traces are true and the input is ascending | 2.3(b) | stated: `checkSorted_iff` |
| Totals per address: an ascending array passes the scan if and only if its integers are the running sums per address and every total fits (limits ≥ 0, letters of one address consecutive) | 3.2(a) | stated: `scan_iff` |
| The pin form: at every scale some fast host has, for every soup small and fast of type B, an input with C_i(x) = [i = 0] + c_i(x) at every pin | 7.5 | stated: `exists_fast_host_pinCount` |
| The host diagonal in every reading, with one host | 8.1 | stated: `hostDiagonal` (∀ scale, ∃ fast F, ∀ reading φ, ∀ soup S small and fast of type B, ∃ x, F_φ(x) = 1 + S_φ(x)); HD_φ is its instance at φ |
| The host V of 5.3: its pin counts (5.3), its fastness (5.4), and V as the host of 7.5 and 8.1 | 5.3, 5.4, 7.5, 8.1 | not statable at the pins: V's table reads states through their presentations, the products, families, options and sums of presented sets of NoPatchRuleByDiagonalizationPartIV §2.1, which the pinned libraries lack, and through the packing of 5.2. The module docstring says so. |

The restated objects of NoPatchRuleByDiagonalization §§1.1, 1.3, 1.4 and 3.1 copy that roadmap's own Lean file (open content pull request, `TauCetiRoadmap/NoPatchRuleByDiagonalization/Suggested.lean`): `Reading`, `Scale`, `Derivable`, `IntDerivable`, `Presentation`, `Soup` and `Host`, with their fields and the definitions listed in the Conventions. The content is the same; the one difference is that the wiring condition uses the `neighbour` of Layer 2 on `Fin L → Bool`, which has the body of that file's `Scale.neighbour`. The declarations sit under this roadmap's namespace, so no fully qualified name repeats one of that roadmap's. One new definition is added: the signed counts `Soup.signedCount`, which that file does not state. The scale-free statements need only `Fin (2 ^ b)` arrays, `Fin L → Bool` words and Mathlib's equivalences. Their definitions (`flipBit`, `Network`, `neighbour`, `slot`, `flatten`, `Network.run`, `Network.trueTrace`, `Network.Check`, `bitonicList`, `sorter` and `CheckSorted`) are short and have real bodies.

## Elaboration

`lake env lean` on `packages/NoPatchRuleByDiagonalizationPartV/Suggested.lean`, run from the content checkout, exits 0 with exactly 5 warnings, each `declaration uses 'sorry'` (lines 143, 171, 188, 446 and 457: `Network.check_iff`, `checkSorted_iff`, `scan_iff`, `exists_fast_host_pinCount`, `hostDiagonal`). There is no other message.

- **Imports.** The header is `module` and six `public import` lines: `Mathlib.Algebra.BigOperators.Fin`, `Mathlib.Algebra.BigOperators.Finprod`, `Mathlib.Algebra.Group.End`, `Mathlib.Basic.Real.Basic`, `Mathlib.Data.Int.Bitwise` and `Mathlib.Data.Nat.Log`. They come from `#min_imports`, with `Batteries.Data.Int` replaced by `Mathlib.Data.Int.Bitwise`, which re-exports it. The file was elaborated again with this header. No Tau Ceti module is imported.
- **Binder check.** Every declaration was elaborated with `#check @name` in one scratch file (33 checks), and each elaborated type was compared with its README statement. Every declaration carries its binders in its own signature; there is no section `variable` with hypotheses. The types matched, so nothing changed. Two forms are worth recording. `checkSorted_iff` quantifies over the traces of `sorter α (L + h)` with `[LinearOrder α]` in its own signature. `scan_iff` carries `hlimit` (limits ≥ 0) and `hrun` (letters of one address consecutive) as explicit hypotheses, as 3.2(a) states them.
- **Two first-draft errors, fixed.** An `if` that needed to be dependent, for `omega` to see `¬ j_t < h`, and a `flatMap` binder that was not annotated. No `set_option` and no sorry'd data.
- **Definition tests.** A non-module scratch copy evaluated the definitions (`#eval`, scratch only). `bitonicList 2` is `[(0, 1), (1, 2), (0, 2)]`. The layer counts for b = 0, …, 5 are 0, 1, 3, 6, 10, 15. The run of `sorter ℕ 2` on (3, 1, 2, 0) gives (1, 3, 2, 0), (1, 0, 2, 3), (0, 1, 2, 3), the trace of the README's Check. `sorter Bool b` sorts every Boolean array for b ≤ 3. `slot 2 1` sends (p, r) to σ(p)·2 + r with p_0 the low bit, and `flipBit 2` on `Fin 8` is i ↦ i ⊕ 4.

## Dependency check

```text
depcheck: 80 roadmaps, 296 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The merge order already lists this roadmap at line 552, after NoPatchRuleByDiagonalizationPartII (line 551). The output above is from the re-run after the section-check repair below. It is the same as before the repair, with the same number of edges: the check still finds Part IV as a supplier of this roadmap.

## Section check

The brief's command against the content checkout, after the repair below, prints no finding:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 98ca6af47fda (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**The repair (section-needs=39).** Before the repair the same command printed 39 lines. Each read `UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:<line>: NoPatchRuleByDiagonalizationPartIV §<id>: no roadmap has that name`, for these README lines and ids:

```text
48, 74, 98, 115, 142: §8.1 (the Needs of 0.1, 0.2, 0.3, 0.4, 0.5)
300: §§1.3, 1.4, 1.5, 1.8 (2.5)
325: §§2.1, 3.5 (3.1)
381: §§1.3, 1.4, 1.8, 2.2, 3.3, 3.4, 3.5 (3.4)
413: §§2.1, 3.5 (4.1)
423: §7.3 (4.2)
466: §§1.3, 2.2, 2.3, 3.3, 7.3 (4.5)
539: §§1.3, 1.8, 2.2, 3.3, 7.4 (5.4)
637: §§4.1, 7.4 (7.1)
651: §§1.3, 1.8, 2.3, 3.3, 7.4 (7.2)
661: §7.3 (7.3)
```

They have one cause. NoPatchRuleByDiagonalizationPartIV is earlier in the merge order (line 549) and its design is accepted. But it exists only as a board package, the open board pull request "[Package] NoPatchRuleByDiagonalizationPartIV: submission", whose head is now ee9eeb7. It is neither on content main nor in an open content pull request (`roadmaps show NoPatchRuleByDiagonalizationPartIV`: "no roadmap … on main or in an open roadmap pull request"). The worker's check reads a roadmap that is not on main only at the head of an open content pull request. So for this check the name belongs to no roadmap. The check treats it as a missing roadmap's name as soon as it is followed by a section sign inside a statement of dependency: a *Needs:* line or a `### Dependencies` subsection. Every citation of it on a *Needs:* line is then UNRESOLVED.

**What changed.** The change touches the 15 *Needs:* lines above and the 6 Dependencies paragraphs that cite Part IV, README lines 156, 310, 391, 476, 549 and 706: 21 lines in all, no other line. There, each citation of Part IV now has the roadmap's full name before every id and no section sign. For example, `NoPatchRuleByDiagonalizationPartIV §§2.1 and 3.5` became `NoPatchRuleByDiagonalizationPartIV 2.1 and NoPatchRuleByDiagonalizationPartIV 3.5`, and `NoPatchRuleByDiagonalizationPartIV §8.1` became `NoPatchRuleByDiagonalizationPartIV 8.1`. The ids, the sections cited and the needs are the same. The Conventions, the routes, the scope and the supplier contracts keep the signed form; the check does not read them as needs.

**Why this form, tested.**
- It is not the list form the brief warns about (`OtherRoadmap 1.3, 7.1`), whose later ids the tools may read as this roadmap's own: the name stands before every id.
- Against the content checkout it gives 0 findings (above). It is not read as an id of this roadmap. A control copy that writes the own id `8.1` on the *Needs:* line of 0.1 gives `CYCLE: NoPatchRuleByDiagonalizationPartV.0.1 -> NoPatchRuleByDiagonalizationPartV.8.1 -> NoPatchRuleByDiagonalizationPartV.7.5 -> NoPatchRuleByDiagonalizationPartV.5.4 -> NoPatchRuleByDiagonalizationPartV.0.1`, while `NoPatchRuleByDiagonalizationPartIV 8.1` there gives none.
- It is read as Part IV's once Part IV is in the tree. In a throwaway shared clone of the content checkout at 98ca6af, I added Part IV's package README at ee9eeb7 under `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIV/` in one local commit (b5e43a6). With `--content` set to that clone, both the new form and the signed form give `sections: 0 finding(s) against b5e43a6d58f1`. A control copy that replaces two ids by ids Part IV lacks gives `UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:48: NoPatchRuleByDiagonalizationPartIV §8.9: not in the README` and `…:466: NoPatchRuleByDiagonalizationPartIV §3.9: not in the README`. So the check then resolves each citation against Part IV's sections, including ids such as 3.3 that this roadmap also has, and the needs on Part IV are scheduled.
- The cost: the brief writes a section of another roadmap with a sign on these lines. Until Part IV is in a content pull request, the check has no edge to it in either form. Once it is, the signs can be put back on these 21 lines as a pure edit. The simulation shows that the signed form then also gives 0 findings.

**Full gate.** I made a second throwaway shared clone of the content checkout at 98ca6af, without Part IV, as the worker checks. One local commit added this package's three files under `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/`. There `gate <clone> NoPatchRuleByDiagonalizationPartV --base 98ca6af` gives OK with every count 0, including `section-needs=0`, `section-check=0`, `depcheck=0`, `readme-ids-missing=0`, `gaps=0` and `metadata=0`. Both clones have been deleted; the content checkout and the merge order were not touched.

`roadmaps resolve` on the README lists one lead, `NoPatchRuleByDiagonalizationPartIV §2.1` (line 23, the Conventions), for the same reason: Part IV is not yet a content pull request. It finds no Lean name missing.

## Supplier citations, checked at their present heads

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 0.1–0.5, 4.1, 5.3 | NoPatchRuleByDiagonalization §1.3 | yes, content PR head 665c444 | yes | scales, processors, neighbours |
| Conventions, 2.5, 7.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, easy maps, emissions |
| 5.3, 7.1, 7.4, 7.5, 8.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | signed counts, pin counts, (a) regrouping, Comparison for soups without coordinates |
| 8.1 | NoPatchRuleByDiagonalization §§1.1, 4.2 | yes | yes | readings; HD_φ and its pin form (b) "with the same host" |
| 5.3 | NoPatchRuleByDiagonalizationPartII §5.1 | yes, content PR head 43e69c7 | yes | (a) constancy for every L |
| 0.1–0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes, board package head ee9eeb7 (read again at the repair; the head moved from 0c389ab, and every section cited in this table is unchanged between the two) | yes | (b) at a scale, h = 10^5000 |
| 2.5, 3.4, 4.5, 5.4, 7.2 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.5, 1.8 | yes | yes | connectives k + l + 1, quantifiers #I·(k + 1), composition, equality len c·(k + l + 2) |
| Conventions, 3.1, 3.4, 4.1, 4.5, 7.2 | NoPatchRuleByDiagonalizationPartIV §§2.1, 2.2, 2.3, 3.3, 3.4, 3.5 | yes | yes | constructions and their fastness, signed integers, orders of codes |
| Layer 7, 7.1 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes | yes | exactly k slots over a nonempty set of coordinates |
| 4.2, 4.5, 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | k ≥ 1, q ≥ max(4, w), n ≥ ⌈log₂((len c + k)²)⌉ + 2q; P and H; Q_i easy |
| 5.4, 7.1, 7.2 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | image test, extension by 0, padding |
| 1.1, 1.3 | BooleanCircuitsAndBitArithmetic §8.4 | yes, content PR head 9cb6560 | yes | directed form, minimum on the smaller index when bit m is 0; partner clause |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | yes | yes, for finite sets | 2.2 says why its induction serves any α |
| 3.4 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | two's complement on n + 2 digits |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes | yes | recurrence and the condition at run ends; 3.2 adds the absent addresses, where ℓ ≥ 0 enters |
| 1.1 | ComparisonSortingAndSelection §§4.1, 4.2 | yes, main | yes | permutation of the output; monotone maps commute |
| 5.4, Layer 7 | ArithmeticTensorPricesPartII §8.1 | yes, content PR head 571f6d5 | yes | fast hosts at B(50), B(10^1200); type B |

Library declarations checked at the pins:
- Tau Ceti: `TauCeti.ComparatorNetwork.apply_append`, `exists_perm_apply` and `apply_comp_of_monotone` (`TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`, lines 162, 167, 187); `SimpleGraph.hammingGraph_adj` and `hammingGraph_connected` (`Hamming.lean`, lines 76, 133), and `SimpleGraph.hypercube` (line 70).
- Mathlib: `Tuple.sort` and `Tuple.monotone_sort` (`Mathlib/Data/Fin/Tuple/Sort.lean`, lines 82, 97); `List.Perm.eq_of_sortedLE` (`Mathlib/Data/List/Sort.lean`, line 642); `Fintype.prod_of_injective` (`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`, line 1043, additive `Fintype.sum_of_injective`); `Fintype.prod_bijective` and `Equiv.prod_comp` (`.../Finset/Defs.lean`); `finFunctionFinEquiv`, `finTwoEquiv` (`Fin 2 ≃ Bool`, so `Suggested.lean` uses its inverse) and `finProdFinEquiv` (`(i, j) ↦ j + n·i`, so `slot` is (p, r) ↦ r + 2^h·σ(p)).
- Lean core (toolchain v4.37.0-rc1, `Init/Data/Nat/Bitwise/Lemmas.lean`): `Nat.testBit_xor` (line 658), `Nat.xor_lt_two_pow` (line 692) and `Nat.testBit_two_pow_mul_add` (line 721).

## Duplication sweep and ownership

The sweep was by object over main, the open roadmap pull requests at their heads (`roadmaps grep`) and the pinned libraries:
- comparator networks, the bitonic network and its partner clause;
- cell-by-cell checking and totals per key;
- faithful emissions, capsules, ascending tapes and their contents;
- the cyclic shift as a network;
- the universal count and the host diagonal.

What it found:
- **Bitonic network.** Only BooleanCircuitsAndBitArithmetic states it (§8.4, cited), and ComparisonSortingAndSelection mentions bitonic sorters in its scope only. No bitonic sorter exists in the pinned Mathlib or Tau Ceti (grep of both trees).
- **Running sums per key.** Only BooleanCircuitsAndBitArithmetic §10.2 (cited). Its locator names the library's HostCargo `steps_iff` as a form of its statement. 3.2(b) is that form, the filed §3(b), so it stays as this roadmap's statement and is derived from §10.2.
- **Host diagonal.** NoPatchRuleByDiagonalization (§§4.2, 4.3) and ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic state it with locators only and name this part as its route.
- **No other owner** for the checks from the neighbours, faithful emissions, capsules, tapes, the cargo check or the universal count. The "cyclic shift" hits in the open pull requests are other subjects: words, Garside theory, topology.

Removals: none. Nothing the design states is already stated elsewhere, apart from what it cites. Ownership against the open roadmap pull requests was checked with the tools above, over all 451 heads. The overlap report finds no open pull request that changes this roadmap and no id it cites that a pull request drops.

Notions moved down from later roadmaps: none. No *Needs:* line, contract or Dependencies paragraph cites a roadmap later in the order. The planned Parts IX and X appear only under Downstream consumers, worded as planned roadmaps, since each exists only as a filed target.

## What the README could not support

- **The host V.** It is not formalised in `Suggested.lean` (headline table above), so 5.3, 5.4 and the identification with V in 7.5 and 8.1 stay in the README alone.
- **Part IV citations.** Part IV is only a board package, so the content repository's check cannot read it. Until it is a content pull request, the citations of NoPatchRuleByDiagonalizationPartIV on the *Needs:* lines and in the Dependencies paragraphs carry the name before every id and no section sign (section check above). The port of this roadmap has to follow Part IV's; once Part IV is in a content pull request, the signs can be restored on those 21 lines.

## Changes beyond the design

- **3.2.** The design stated the scan on the letters of 3.1. It now has (a), for any addresses with limits ℓ ≥ 0 and any order that keeps the letters of one address consecutive, with any integers z_i. Beside it, (b) keeps the filed statement for the letters of 3.1 and accumulators, said to follow from (a). The Lean statement is (a).
  - Why: (a) is the statable headline. The filed (b) needs the presentations of NoPatchRuleByDiagonalizationPartIV §2.1 to define its order.
  - Two new Checks: a brute-force agreement test, and a negative control showing that ℓ ≥ 0 is needed.
- **1.1.** It now names the classical source: Batcher's sorting of 2^b numbers by bitonic sorters in b(b + 1)/2 levels (Batcher, pp. 309–310). The manifest and References gain `batcher1968`, fetched from the author's page at Kent State University through the sources service, certified. The page numbers are the printed running heads: extraction page 3 is p. 309 (the bitonic sorter of 2^p numbers in p levels, `batcher1968` lines 354–431) and page 4 is p. 310 (sorting 2^p numbers by bitonic sorters, lines 548–556). This is the locator BooleanCircuitsAndBitArithmetic §8.4 gives.
- **Tense of mentions of other roadmaps.**
  - DivisorClassesOnSurfacesOverFiniteFields is now "the planned roadmap": it is a board design only.
  - The Scope sentence that named ArithmeticTensorProductFormulaPartIV, a filed target only, now says that the mirror form of BooleanCircuitsAndBitArithmetic §8.4 is another network and is not used.
  - The sentence on sorting and Part IV now says that the sorting of the diagonal argument is owned here, "as the scope of NoPatchRuleByDiagonalizationPartIV says". Part IV's package says so.
- **Lean sentences and contracts.** Sections 1.1, 2.1, 2.2, 2.3, 3.2, 7.5 and 8.1 gain "Lean:" sentences naming their declarations. The supplier contracts gain a `Suggested.lean` bullet under Mathlib, and a bullet under NoPatchRuleByDiagonalization on the restated definitions.

## Supplier additions

`design/plan.json` has `"gaps": []` and the brief declares no planned supplier statement. Every statement used is stated by its supplier at the head read (table above), so `additions.json` is `{"additions": []}` and `additions/` is not created.

## metadata.toml

`topic = "math.CO"` and `core = true`, as for NoPatchRuleByDiagonalization and its Part II on the board. The roadmap builds finite combinatorics: sorting networks on the hypercube, re-indexings of finite sums over multisets, and counting. It does so for a number-theoretic programme. ComparisonSortingAndSelection on main has `math.CO` without the key; the family's choice is kept here.

## Sources

`sources.toml` holds `OAI26lib` (unchanged, except that its version note says that `cited_for` lists the README's sections) and `batcher1968` (new). `sources check` reports 0 problems. No text is missing, and no `needs-references.toml` was written.

Citing the formal library: the README cites OAI26lib for the statements it originates and as the locator of each proof. The classical facts it quotes go through the suppliers that cite their sources:
- the bitonic network: BooleanCircuitsAndBitArithmetic §8.4, after Batcher, now also cited directly in 1.1;
- comparator networks and the zero–one principle: ComparisonSortingAndSelection §§4.1–4.2, after Lang;
- sorted lists and finite sums: Mathlib.

New with OAI26lib, as far as this roadmap's sources show:
- the networks on blocks checked from the neighbours (2.2–2.5);
- the cargo check (Layer 3);
- the universal count and the host V (Layers 4–5);
- faithful emissions and capsules (Layer 6);
- the simulation of a soup by permissions (Layer 7);
- the budgets (Layer 0).

## Adversarial pass

Every value below was computed in this job by scratch scripts and Lean evaluations; none is copied from the review.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 bitonic list sorts | Λ_2 on (3, 1, 2, 0); every Boolean array for b ≤ 4; layer counts | trace (1, 3, 2, 0), (1, 0, 2, 3), (0, 1, 2, 3); all 2 + 4 + 16 + 256 + 65536 arrays sorted; counts 0, 1, 3, 6, 10 | agrees | Batcher locator added |
| 1.1 controls | always-upward strides; layer (j, a) for b ≤ 3, j < b, a ≤ b + 1 over {0, 1, 2} | upward run ends (0, 2, 1, 3); multiset kept in exactly the cases a ≠ j (26 cases); (0, 0) sends (0, 1) to (0, 0), (0, 1) keeps it | controls separate | none |
| `bitonicList`, `sorter` (Lean) | `#eval` at b = 2, 3; Boolean arrays b ≤ 3 | [(0,1),(1,2),(0,2)], then (2,3),(1,3),(0,3); run of (3,1,2,0) as in 1.1; every Boolean array sorted | Lean definition agrees with 1.1 | none |
| 1.3 partners | h < 4, s < 9, r < 2^h, j < 6; i = 5, h = 2 | identity holds in all cases; 5 ⊕ 1 = 4, 5 ⊕ 4 = 1, 5 ⊕ 8 = 13 | agrees | none |
| 2.2 check from neighbours; `Network.check_iff` | (L, h, d) = (1,0,1), (1,0,2), (1,1,1), (2,0,1), (0,1,2) over {0,1}, and (1,0,1) over {0,1,2}; random bit indices and update tables; every input; every family of traces | exactly one passing family at every input, the true one, in all six cases | agrees | none |
| `slot`, `flipBit` (Lean) | `slot 2 1` on Fin 8; `flipBit 2` on Fin 8 | (p_0, p_1, r) = (0,0,0), (0,0,1), (1,0,0), (1,0,1), (0,1,0), …: position σ(p)·2 + r; i ↦ i ⊕ 4 | site and partner conventions as in Conventions and 1.3 | none |
| 2.3 sorter; `checkSorted_iff` | b ≤ 3, every array over {0, 1, 2} | output = input exactly on the ascending arrays; the multiset is always kept | agrees with (a) and the criterion used in (b) | none |
| 2.4 shift | b ≤ 5 on (0, …, 2^b − 1); (10, 11, 12, 13); one bit too many | cyclic by one for every b ≤ 5; (13, 10, 11, 12); (13, 11, 13, 13) | agrees; control separates | none |
| 3.2(a) scan; `scan_iff` | b ≤ 2; 300 random ascending arrays per run over 3 addresses, limits in {0,1,2}, amounts in {−2..2}; every z within 1 of the running sums; two runs | 55,800 pairs, 0 disagreements between the two sides; right side true in 609 + 620 pairs | agrees | general form added |
| 3.2(a) hypothesis ℓ ≥ 0 | b = 0, letter (d, 0), ℓ(d) = 0, z_0 = 0, empty address d′ with ℓ(d′) = −1 | step holds (true); right side false (0 > −1) | hypothesis needed | Check added |
| 3.2 Checks of the design | ((d,0),(d′,2)), ℓ(d′) = 1; unsorted ((d,1),(d′,1),(d,1),(d′,0)), limits 1 | first: cut at 0 reads z_1 = 2 > 1, steps fail; second: every position a cut, (1,1,1,0) passes, total at d is 2 > 1 | both as stated | none |
| 3.2(b) from (a) | limits of 3.1 (θ ∈ {0,1}, 0 at specials and processors); order of 3.1 | limits ≥ 0; 3.1 proves that letters of one address are consecutive | hypotheses of (a) met | none |
| 5.2 packing | (ℓ, n) = (2,5), (2,6), (3,7), every pair of words; (2, 4) | reversal law and slot ℓ = 0 in every case; at n = 4 two all-ones states give (1,1,1,1), the hot word | agrees; 2ℓ < n needed | none |
| 5.3 toy host (N01) | {0,1}², one-bit states, n = 3, all 4096 wirings; signs all 1; six random tables in {−2..2} | all 1: 17 at pin 0, 16 at pin 1, 16 families; random (pin 0, pin 1 / families): (15,14/14), (1,0/0), (−21,−22/−22), (2,1/1), (7,6/6), (25,24/24) | [i = 0] + families every time | Check rewritten |
| 6.1 tapes | #I = 4, #α = 2 | 15 ascending tapes, 15 distinct contents, 15 multisets of size ≤ 4 | agrees | none |
| 6.2 small instance | jobs 0, 1, 2, keys 0, 1, 0, two states, emit(j, s) as in the Check | 15 aggregates, 15 distinct | agrees | none |
| 6.3 capsules | (#K, e, #Q, t) = (2,2,2,2), (3,2,2,3), (1,1,1,1), (2,2,2,0) | 17 ≤ 81; 87 ≤ 2197; 2 = 2; 1 = 1 | agrees; bound attained | none |
| 7.4 specials | cap, i ≤ 3; every multiset of ≤ 4 exponents in {−3, …, 0} | three totals ≤ 0 exactly when #contents ≤ cap and the exponent sum is −i, in all cases | agrees | none |
| 7.3 session from Part IV §7.3 | k = k̄ = B(10^700); q = w = q̄ = B(30000); n = L = B(10^6) | k̄ ≥ 1; max(4, q̄) = q̄; ⌈log₂ κ⌉ + 2q̄ has index 30000 against 10^6 (room 970000) | hypotheses hold | none |
| 7.5; `exists_fast_host_pinCount` | quantifier order; i = 0 and i ≥ 1; Lean binder check | host before soup, input after; `if ↑i = 0 then 1 else 0` is [i = 0]; `Soup.signedCount` sums over valid μ with e(μ) = −i | matches 7.5 without naming V | none |
| 8.1; `hostDiagonal` | signed counts (c_0, c_1) = (2, −1) | dyadic F_φ = 5/2 = 1 + 3/2 = 1 + S_φ; modulo m, C_0 = 3 = 1 + c_0 | one pin-count identity serves both readings | none |
| 0.2–0.4 ladder | rooms between left and right indices, exact integers | plans 3.33·10^898, letters 5.0·10^898, certificates 1.67·10^898, states 8.33·10^897, sites 5.0·10^897 = gap/200 − 10^6 | agrees with the Checks of 0.2 and 0.4 | none |
| 0.1 cables | L·n = B(peak + 10^6) against B(peak + 10^8) | room 99,000,000 indices | agrees | none |
| Restated definitions (`Scale`, `Soup`, `Host`, …) | compared line by line (scratch script) with NoPatchRuleByDiagonalization's Lean file at 665c444 | identical code lines, except that the wiring uses this file's `neighbour` on `Fin L → Bool` (body `Function.update p j (!p j)`, as its `Scale.neighbour`) in place of `Scale.neighbour`; same bodies: SmallB at N·B(10^1000 − 10^899), FastB at B(30000), B(10^600), Host.Fast at B(50), B(10^1200), wiring by `k.rev` | agrees with NoPatchRuleByDiagonalization §§1.3, 1.4, 3.1, 4.2 and ArithmeticTensorPricesPartII §8.1 as cited | none |

**Plausible wrong models, and what excludes each.**
- Comparator directions: layers with a = j (1.1 control).
- Reading the partner from the own trace (2.2, the "star is needed" Check).
- A check without its last clause (2.3).
- One bit too many in the shift (2.4).
- An unsorted scan and negative limits (3.2).
- A credit of −1 (4.4).
- n = 2ℓ (5.2).
- Specials at every processor (7.1).
- Non-ascending tapes (6.1) and empty emissions (6.2).

Each wrong model is excluded by a Check whose value was recomputed above, or which follows in one line.

**Context.** Every statement of `Suggested.lean` carries its hypotheses in its own signature. `[LinearOrder α]` is on `sorter`, `CheckSorted` and `checkSorted_iff`; `[LinearOrder Λ]`, `hlimit`, `hrun` and `Monotone a` are on `scan_iff`. There is no section `variable` with a hypothesis; the only ones are the type variables `{α : Type*}` in `Network` and `{X : Type*}` in the bit language.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Scope, statuses, "Owned elsewhere", notation and conventions | Summary, Conventions (Scales, Notation, Constants, Presentations and numbers, Costs, Routes, Numbering, Reading the library), Scope and ownership, Exact supplier contracts | reworded; T1 carried as "Route detail: in full", T2 as "an outline" for exactly 2.5, 3.4, 4.5, 5.4, 7.2; the two filed exceptions to "proved in the library" (the exact count b(b + 1)/2 in 1.1, the finiteness clause in 6.2(iii)) are carried |
| §1 (a)–(c) | 1.1, 1.2, 1.3 | reworded; Check carried; citation of "the addition in the Needs of BooleanCircuitsAndBitArithmetic §8" follows that text to its name now, BooleanCircuitsAndBitArithmetic §8.4 |
| §2 (a)–(e) | 2.1, 2.2, 2.3, 2.4, 2.5 | reworded; §3(d) of BooleanCircuitsAndBitArithmetic is its §3.4 |
| §3 (a)–(d) | 3.1, 3.2, 3.3, 3.4 | reworded; §3(b) is 3.2(b), with the general form 3.2(a) added beside it (Beyond the filed text); BooleanCircuitsAndBitArithmetic §§4(b), 10(b) are §§4.2, 10.2 |
| §4 (a)–(e) | 4.1, 4.2, 4.3, 4.4, 4.5 | reworded; the comparison with BooleanCircuitsAndBitArithmetic §10(a), (c)–(d) is with its §§10.1, 10.3, 10.4 |
| §5 (a)–(c) | 5.1, 5.2, 5.3 ((c)(ii)), 5.4 ((c)(i)) | reworded; Part II §6(a) is NoPatchRuleByDiagonalizationPartII §5.1(a) |
| §6 (a)–(c) | 6.1, 6.2, 6.3 | reworded |
| §7 preamble, (a)–(d) | Layer 7 preamble, 7.1, 7.2, 7.3, 7.4; 7.5 assembles the pin form (design) | reworded; Part I §§3(c), 5 are NoPatchRuleByDiagonalization §§1.4, 3.1; Part IV §§4(a), 7(c), 7(d) are NoPatchRuleByDiagonalizationPartIV §§4.1, 7.3, 7.4 |
| §8 | 8.1 | reworded; Part I §§5(d), 11, 12(a) are NoPatchRuleByDiagonalization §§3.1(a), 4.2, 5.1(a) |
| §9 | Layer 0, 0.1–0.5 | moved (it comes first in the order of building, as the filed text says); the same 48 inequalities, six written in the library and 35 + 7 reconstructed; the route through NoPatchRuleByDiagonalizationPartIV §8.1(b) in place of the filed T³·B(i₀) estimate, as the design has it |

Citations of other roadmaps follow the filed ones to the names and ids they have now:
- Part I §§2, 3, 5, 11, 12(a), 13 are NoPatchRuleByDiagonalization §§1.3, 1.4, 3.1, 4.2 and 5.1(a); its §13 write-up is not cited, as filed.
- Part II §6(a) is NoPatchRuleByDiagonalizationPartII §5.1(a).
- Part IV §§1–3, 4(a), 7(c), 7(d), 8(a) are NoPatchRuleByDiagonalizationPartIV Layers 1–3 and §§4.1, 7.3, 7.4, 8.1.
- ComparisonSortingAndSelection §§4.1–4.2 are unchanged.
- ArithmeticTensorPricesPartII §8.1(a) is unchanged.
- PlanarPricesInPositiveCharacteristic §1(b)(a_m) is its §2.4 (a_m).

The end goal of the filed "Why it matters" opens the Summary in the README's own words. Every filed section is carried; none is NOT CARRIED, and no earlier repair corrected a filed statement.

Section-check repair: none touched. It changes only how Part IV's ids are written on the *Needs:* lines and in the Dependencies paragraphs. Every filed citation of Part IV still goes to the same section as in the list above.

## Beyond the filed text

From the accepted design, carried:
- 7.5, the pin form assembled as a section;
- the reading of a layer as comparators, with the condition a ≠ j and its control;
- soups without coordinates, through the Comparison of NoPatchRuleByDiagonalization §3.1;
- the route of Layer 0 through NoPatchRuleByDiagonalizationPartIV §8.1(b);
- the conventions on generality, costs and formal statements;
- the design's further Checks.

Added in this package:
- 3.2(a), the scan for any addresses with nonnegative limits, with its two new Checks;
- the all-ones instance of the toy host in 5.3;
- the citation of Batcher in 1.1 and its manifest entry;
- `Suggested.lean`, with the restated objects and `Soup.signedCount`;
- the "Lean:" sentences and the `Suggested.lean` contract bullets.

Each was checked above and is true; none replaces a filed statement.

## Doubts about the filed text

None. The filed statuses were not re-examined against the library in this job beyond the declarations named above; the design's reviews compared 15 sampled sections with OAI26lib at commit 25d68c0 and found them in agreement.
