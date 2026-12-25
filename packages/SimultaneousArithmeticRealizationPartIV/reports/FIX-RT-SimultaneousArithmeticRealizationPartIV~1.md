# FIX-RT-SimultaneousArithmeticRealizationPartIV~1

Repair of red-team round 1 (passes a and b) on `packages/SimultaneousArithmeticRealizationPartIV`. Both findings are about the same thing, the bare supplier citations on the Needs lines and in the Dependencies paragraphs, so one section below settles both. The small corrections and format notes come after it, one section each.

## RT-SimultaneousArithmeticRealizationPartIV~1a/F01, RT-SimultaneousArithmeticRealizationPartIV~1b/F01 (P2) — not actionable in this package: five suppliers are design submissions in no merge order, only the maintainers can place them, and signing a supplier that has no content pull request makes the section check refuse the package; the one supplier that has since gained a content pull request is now signed

**What changed.** SimultaneousFeasibilityOfPricesPartIII now has a content pull request (#8736 at cd8f9a2). Its citations are now signed: the Needs line of 1.1 and the two mentions in the Layer 1 Dependencies (`SimultaneousFeasibilityOfPricesPartIII 4.13` → `SimultaneousFeasibilityOfPricesPartIII §4.13`). The bullet "The family and the numbering of its suppliers" in Conventions gains a sentence. It names the seven suppliers still written bare and says that such an id always names that roadmap's section, never one of this roadmap's, even where the numbers coincide.

**Why the rest cannot be settled in this package.** I checked the state of the eight suppliers on 2026-12-25:
- `roadmaps list` shows a content pull request for SimultaneousFeasibilityOfPricesPartIII only.
- SimultaneousFeasibilityOfPricesPartIV (line 549 of `merge-order/ORDER.txt`) and SimultaneousArithmeticRealizationPartII (line 601) are board packages with no content pull request.
- SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartIII, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousFeasibilityOfPrices are open design submissions on the board, with heads 0a2018a, f7dc051, 103f10e, d5ed447 and ccc271d. None of them is in the merge order, on `origin/main` either.

I ran the section check on three variants of the README:

| variant | section check |
| --- | --- |
| SimultaneousFeasibilityOfPricesPartIII signed (the change made) | 0 findings; the check now reads it against #8736 |
| that, plus SimultaneousFeasibilityOfPricesPartIV and SimultaneousArithmeticRealizationPartII signed | 34 `UNRESOLVED … no roadmap has that name` (33 for SimultaneousArithmeticRealizationPartII, 1 for SimultaneousFeasibilityOfPricesPartIV) |
| all 167 bare citations signed, as 1b/F01 asks | 81 findings |

The brief makes each `UNRESOLVED` line a defect of the README, and the worker refuses the package for them (`section-needs`). So signing a supplier that has no content pull request is not a repair this package can make.

What 1a/F01 asks for cannot be done from this folder either. It wants the submission held until the five designs are accepted and stand before this roadmap in the merge order. That is a decision about the merge order.

**Evidence on the dependency check (against part of 1b/F01).** 1b/F01 says that the merge order is checked against only three of the eleven suppliers. That is false for the suppliers that are in the merge order: the dependency check reads their bare citations. I ran it on the final README with a scratch copy of the order that puts this roadmap at #549, before SimultaneousFeasibilityOfPricesPartIII and SimultaneousFeasibilityOfPricesPartIV. It printed:

`moved: SimultaneousArithmeticRealizationPartIV moved in the merge order from #549 to #583, right after its last supplier PressureLawsAndTaggedPacketsPartV (SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV also came after it)`

A second scratch order that puts this roadmap just before SimultaneousArithmeticRealizationPartII gave `moved … right after its last supplier SimultaneousArithmeticRealizationPartII`.

For the five suppliers in no merge order, the dependency check returns the same line in the bare form and in the fully signed form (`125 roadmaps, 570 edges, 0 problem(s)` for both), as 1a/F01 also found. No wording of the citations lets it place this roadmap after them; only inserting them into the merge order can.

**For the maintainers.** As each of the seven suppliers gains a content pull request, sign its citations (and drop it from the Conventions sentence). The intake should insert the five design-stage suppliers before line 602 when their designs are accepted.

## RT-SimultaneousArithmeticRealizationPartIV~1a/C01, RT-SimultaneousArithmeticRealizationPartIV~1b/C01 (small correction) — applied

The Check "The junk value is harmless" of 2.3 → "The junk value does not occur". The new Check makes four points:
- the junk 0 would arise only for merits unbounded above;
- that cannot happen in any theater, by 4.13(a), which only this Check uses;
- (a)–(c) use no bound above;
- (d) keeps Rolling(t) as the library does, and its route uses only the cap.

The definition of the award is unchanged. That answers 1b's question for the author too.

## RT-SimultaneousArithmeticRealizationPartIV~1a/C02 (small correction) — applied

The route of 3.8(d) is now the filed induction, run over all finite families at once. Each step splits by π true on min(2^d, #Λ) members and applies the hypothesis of induction to q|π and q|¬π, each indexed by its own subtype. The two sums are recombined with Mathlib `Fintype.sum_subtype_add_sum_subtype`. No product is reindexed. The route says that applying (f) literally would also need the award of a product to be unchanged under an equivalence of index sets. The Needs line and the Mathlib contract name the new lemma.

## RT-SimultaneousArithmeticRealizationPartIV~1a/C03, RT-SimultaneousArithmeticRealizationPartIV~1b/C02 (small correction) — applied

`le_sum_of_dyadic_split` is deleted from `Suggested.lean`. The brief says a theorem about an arbitrary type and free real functions is not a headline. The file now declares nothing, and its docstring names the three headline statements (3.8(e), 3.10(d) and 4.13(a) with (g)) with the carriers each lacks. It says why 3.8(f) is not stated there. The README changes to match:
- the Summary folds dyadic splitting into the tensorization bullet as its combinatorial core;
- Conventions "Formal statements" says the file states nothing;
- the heading of 3.8(f) loses the Lean name.

## RT-SimultaneousArithmeticRealizationPartIV~1a/C04, RT-SimultaneousArithmeticRealizationPartIV~1b/C03 (small correction) — applied

The Needs lines gain the items both reviews listed:
- 2.6: ActivationOfProjectedProductsPartII 1.2 and SimultaneousFeasibilityOfPrices 1.5;
- 4.13: §2.3 and SimultaneousArithmeticRealization 1.1;
- 3.9: SimultaneousArithmeticRealization 1.1;
- 2.3: SimultaneousArithmeticRealization 2.7 and 2.9.

The route of 2.6(a) now cites ActivationOfProjectedProductsPartII §1.2 for the unfolding of the type.

To repair the pattern, I ran a scan of every section for the supplier and own notions that its statement, definitions or route use. It added the following items; a supplier named alone means the sections the Needs line lists for it.

| section | added |
| --- | --- |
| 1.2 | SimultaneousArithmeticRealization 3.13 (the tone of a stretched pile); SimultaneousFeasibilityOfPrices 1.5 (G³) |
| 2.3 | SimultaneousArithmeticRealization 2.8; SimultaneousFeasibilityOfPrices 1.1; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 |
| 2.4 | SimultaneousArithmeticRealization 2.8 (shards); PressureLawsAndTaggedPacketsPartV §1.1 |
| 2.6 | SimultaneousArithmeticRealization 2.8, 2.9 (sites, E(r), Z(r)); SimultaneousFeasibilityOfPrices 1.1; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartV §1.1 |
| 2.7 | SimultaneousArithmeticRealization 2.9 (E(r) in (b)); PressureLawsAndTaggedPacketsPartV §1.1 |
| 3.8 | SimultaneousArithmeticRealization 2.8, 2.9; SimultaneousArithmeticRealizationPartII 2.3, 2.5 (lifts, Rolling); SimultaneousFeasibilityOfPrices 1.1, 1.6 |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.3; SimultaneousFeasibilityOfPrices 1.1, 1.5; PressureLawsAndTaggedPacketsPartIV §2.2 |
| 3.10 | §2.6 (flat); SimultaneousArithmeticRealization 2.8, 2.9, 3.12; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartIII 3.13; SimultaneousFeasibilityOfPrices 1.1, 1.6; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 |
| 3.11 | SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealizationPartIII 3.13; SimultaneousFeasibilityOfPrices 1.1, 1.5, 1.6 |
| 4.12 | PressureLawsAndTaggedPacketsPartIV §2.2 |
| 4.13 | SimultaneousArithmeticRealizationPartII 2.4; ActivationOfProjectedProducts 1.1, 3.7, 3.8, 4.9; ActivationOfProjectedProductsPartII 1.2; SimultaneousFeasibilityOfPrices 1.1; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 |

The Dependencies paragraphs were regenerated from the Needs lines. The supplier contracts list the new uses, and ActivationOfProjectedProductsPartII §1.2 has an entry of its own. Scope and ownership names that section.

Each added section was checked to exist with the content used:
- SimultaneousArithmeticRealization at head 0a2018a: §1.1(e) stocks with slots, §2.7 dials, §2.8 shards, sites and lanes, §2.9 theaters and units.
- ActivationOfProjectedProductsPartII at d5ed447: §1.2 "Sector types on stations".
- SimultaneousFeasibilityOfPrices at ccc271d: §§1.1, 1.4, 1.5 and 1.6.
- SimultaneousArithmeticRealizationPartIII at f7dc051: §3.13, initial supplies.
- PressureLawsAndTaggedPacketsPartIV at #8422: §2.2 with traffic.
- PressureLawsAndTaggedPacketsPartV at #8425: §§1.1 and 1.2.

## RT-SimultaneousArithmeticRealizationPartIV~1a/N01 (format note) — applied

4.13(f) now begins "Let D be the set of lanes of the stage (SimultaneousArithmeticRealization §2.8), not the unit of D/Z". The statement reads `→ D ⊔ D → ℤ/m`, with λ running over D ⊔ D. Its route says "the two copies of D in D ⊔ D", and the Check "Pages count slots" reads "D ⊔ D, two copies of the set D of lanes".

D now names three objects in this roadmap, so the Conventions bullet "Letters with several uses" records it:
- an abelian group in 2.4 and 2.5;
- the unit of depth in D/Z in 4.12 and 4.13;
- the lanes in 4.13(f).

## RT-SimultaneousArithmeticRealizationPartIV~1b/N01 (format note) — applied

The docstring of `Suggested.lean` was rewritten (see C03 above). "The letter environment of a studio" became "the letter environment `lab r` of a shard".

## RT-SimultaneousArithmeticRealizationPartIV~1b/N02 (format note) — disputed

The note asks the README to cite the section PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding as `EntropyAndSourceCoding §1.4`. I applied it once and then reverted it, because the id is contested.

`roadmaps overlaps` on the changed README reported that two open pull requests define EntropyAndSourceCoding §1.4 at their heads:
- #8425 (PressureLawsAndTaggedPacketsPartV): "Entropy of products of independent labels in groups";
- #7099 (EntropyProfilesAndGaussianModels): "The equality case of relabelling".

EntropyProfilesAndGaussianModels comes first in the merge order (line 555, against 581 for PressureLawsAndTaggedPacketsPartV). So #7099's section is expected to take §1.4, and PressureLawsAndTaggedPacketsPartV's addition would be renumbered when it merges. Citing "§1.4" now would then point at the wrong section, and it would make this roadmap depend on #7099. The description used at the three places (1.1, 2.5, Scope and ownership) names the section unambiguously whatever id it ends up with. It stays.

## Checks

**Lean elaboration.** `lake env lean packages/SimultaneousArithmeticRealizationPartIV/Suggested.lean`, run from the content checkout, printed nothing and exited 0. The file is `module`, one import (`Mathlib.Basic.Real.Basic`, which exists at the pin), the module docstring, and the empty namespace. It declares nothing, so the `#check @name` comparison had no declaration to check. No `set_option`, no `sorry`.

**Dependency check** (final README):

```
depcheck: 125 roadmaps, 570 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The baseline run at the start of the round gave `118 roadmaps, 530 edges, 0 problem(s)`; the count moves as the index of open pull requests refreshes.

**Section check** (final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
sections: 0 finding(s) against 4158afe0ba43 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. SimultaneousFeasibilityOfPricesPartIII is now among the roadmaps read.

**Full gate.** I ran it on a scratch clone of the content repository with the three package files in `TauCetiRoadmap/SimultaneousArithmeticRealizationPartIV/`, against base 4158afe. Every counter was 0 (set_option, sorry-data, imports, dropped, readme-ids-missing, layer-ids, target-ids, depcheck, gaps, section-needs, section-check and the rest), and it ended `OK`. The content checkout stayed clean.

**Citations** (`roadmaps resolve`). The same eight leads as before the round, all prose mentions of the board-only suppliers: ActivationOfProjectedProducts, SimultaneousArithmeticRealizationPartII, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPricesPartIV, ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealizationPartV. No Lean name was found missing.

**Overlaps.** With the final README:
- no open pull request changes this roadmap;
- no cited id is dropped by an open pull request;
- no cited id is defined only by an open revision.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| route of 3.8(d), by induction | d = 0, Λ = ∅ and Λ = {λ}; d = 1, #Λ = 2; d = 2, #Λ = 3 with π true on 2 members; d + 1 with #Λ ≤ 2^d (π true everywhere) | ∅: award ≤ 0 = empty sum. {λ}: award ≤ award(q_λ) + fee(v_λ)/G, since vol src(pi q) = v_λ. #Λ = 2: (award₁ + fee₁/G) + (award₂ + fee₂/G) + fee(v₁ + v₂)/G ≤ Σ(award + 2fee/G). #Λ = 3: Σ_{1,2}(award + 2fee/G) + (award₃ + 2fee₃/G) + Σ fee/G = Σ(award + 3fee/G). π everywhere: q\|¬π empty contributes ≤ 0, total Σ(award + (d + 2)fee/G) | holds with depth factor d + 1 | route replaced |
| Check "The junk value does not occur" (2.3) | null entry; any entry of any lift u : r → s | merit ≤ score = −ht + L·e − 2L·toll ≤ L·e ≤ L·vol(adjust_s src) = L·vol(src), using ht, toll, ramp ≥ 0, L ≥ 10^6 > 0 and 4.13(a) | the set of merits is bounded above in every theater | Check rewritten |
| Check "The empty root set" (1.1) | s = ∅, x constant and x non-constant | the empty test is based on ∅ (no reads), so a live x is supported on ∅ (ActivationOfProjectedProducts §3.8(d)); the only sound chart with no root is ∅, and a signal that uses it is constant (ActivationOfProjectedProducts §1.2(i)); constants are supported on ∅, hence live (ActivationOfProjectedProducts §4.9(c)) | "exactly the constants" holds | justification added |
| 4.13(f) and the Check "Pages count slots" | one stock slot, D = {∗}; general | Pair(r) has 2·#slots·#D slots (S(r) on slots × D, twice); D ⊔ D has 2#D elements; one slot and one lane give a page of 2 coordinates per row label, matching the 2 slots of Pair(r) | consistent | wording only |
| route of 2.6(a) with the type unfolded | coordinate (i, z) of sig_x, a face φ with φ(dir σ) ≤ 0 on site(i, colour z) | the tone gives Type(site, coordinate) (SimultaneousArithmeticRealization §3.13(b)); the type gives solo = 0 at φ (ActivationOfProjectedProductsPartII §1.2); the stain gives solo_(st y) ≤ 0, and solo ≥ 0 | = 0, as stated | citation added |
| `Suggested.lean` | elaboration | exit 0, no message | no declaration, no binder to compare | declaration removed |

## Notes for the maintainer

- The intake still has to insert five suppliers before this roadmap at line 602: SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartIII, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousFeasibilityOfPrices. A re-raise of F01 is for a human.
- SimultaneousArithmeticRealization has three open design submissions (#45010, #45034, #45053). I read the latest, 0a2018a, and the ids cited here exist there with the content used.
- 1a's question for the author (the Check "The empty root set") is answered in the Check itself by the clauses quoted in the table above.
- No name that another roadmap cites changed: no section id moved. The Lean name `le_sum_of_dyadic_split` is gone, and no roadmap or package cites it (it was this package's only declaration).
- Ownership against open pull requests: this round adds no construction and changes no ownership, so no new ownership search was needed.

## Beyond the filed text

- A Conventions sentence on how the bare supplier citations read, and the letter D in "Letters with several uses".
- The Needs, Dependencies and contract items listed under C04/C03 above.
- Mathlib `Fintype.sum_subtype_add_sum_subtype` (3.8(d)).
- A contract entry for ActivationOfProjectedProductsPartII §1.2.
- The justification of the Check "The empty root set" through ActivationOfProjectedProducts §§3.8(d) and 4.9(c).

## Filed text

| filed section | here | status |
| --- | --- | --- |
| §1 | 1.1 | same (Needs line: SimultaneousFeasibilityOfPricesPartIII signed; one Check justified) |
| §2 | 1.2 | same (Needs line extended) |
| §3 | 2.3 | same (Needs line extended; the Check on the junk value corrected) |
| §4 | 2.4 | same (Needs line extended) |
| §6 | 2.6 | same (Needs line extended; route (a) names the type it unfolds) |
| §7 | 2.7 | same (Needs line extended) |
| §8 | 3.8 | same (route of (d) is now the filed induction; Needs line extended; 3.8(f), an addition, loses its Lean name) |
| §9 | 3.9 | same (Needs line extended) |
| §10 | 3.10 | same (Needs line extended) |
| §11 | 3.11 | same (Needs line extended) |
| §12 | 4.12 | same (Needs line extended) |
| §13 | 4.13 | reworded: in (f), "lanes" is written D ⊔ D, D being the stage's set of lanes (1a/N01); Needs line extended |
