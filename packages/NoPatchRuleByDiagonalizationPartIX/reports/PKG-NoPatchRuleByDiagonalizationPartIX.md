# PKG-NoPatchRuleByDiagonalizationPartIX

Package of `NoPatchRuleByDiagonalizationPartIX` from the accepted design (REV-DESIGN~2, accepted, 0 findings, two small corrections and one format note). Files written:
- `packages/NoPatchRuleByDiagonalizationPartIX/README.md`
- `packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean`
- `packages/NoPatchRuleByDiagonalizationPartIX/metadata.toml`
- `packages/NoPatchRuleByDiagonalizationPartIX/additions.json`
- this report

`design/plan.json` is unchanged: its `gaps` list is empty, so the package adds no supplier section. `additions.json` is `{"additions": []}`. `sources.toml` is unchanged; it still records the one source, OAI26lib.

## The README

The README is the design's text with the changes below. Every layer, target, Check and worked example of the design is kept: 12 layers and 37 targets. No section id changed, so the filed citations of Part X (§§1(c), 3(c), 4(a), 4(b), 11 → 1.3, 3.3, 4.1, 4.2, 11.1) stay valid.

- **C01 of REV-DESIGN~2 (applied).**
  - The four-clause definition "(GA) holds at (w, f)" moves from the opening of 1.3 into 1.1, next to the four words it is written in. It is stated there for a width and any fuels, which is the generality of the Lean `GradedArithmeticAt`.
  - 1.2's last rule now cites "(1.1)".
  - 1.2 is dropped from the Needs line of 1.3 and from the Dependencies of Layer 1. The route of 1.3 uses only 1.1 and NoPatchRuleByDiagonalizationPartIV §§3.3 and 3.4 (checked step by step, as the review says).
  - 1.3 now states only the theorem and its class corollary. No statement changed.
- **C02 (applied).** The receipts Check of 5.4 now gives all three cases:
  - two labels (p, x(p)): the charge at (1, p, x(p)) is 2 − 1 = 1;
  - the labels (p, 0) and (p, 1): the charge at (1, p, 1 − x(p)) is 1 − 0 = 1;
  - two labels (p, 1 − x(p)): the charge at (1, p, 1 − x(p)) is 2 − 0 = 2.
- **N01 (applied, and extended to 5.1).** "Defined in OAI26lib at …" replaces "Proved in" under 5.3, 6.2, 6.3, 6.4 and 9.2, and also under 5.1, whose named declarations are all definitions. The "Reading the library" convention gains one sentence for the new phrase.
- **Lean names.** The README now names every `Suggested.lean` declaration:
  - a closing "Lean: …" sentence in the Conventions bullets on readings, scales, the bit language, grades, maps and certificates, values and classes, as Parts I and VIII of the family do;
  - a "Lean: …" sentence at 1.1, 1.3, 2.1, 3.3, 4.1, 5.1, 5.3, 5.4, 11.1 and 11.2.
  - A script compared the two (106 declarations): none is missing from the README, and no backticked name the README presents as this roadmap's own is undeclared.
- **Formal statements convention rewritten.** The design had promised a Lean statement for 4.1, 5.2, 6.5(iv) and 7.3 as well. They are steps of the routes, not headlines, so the convention now lists the headline theorems the file states and says the other targets are in the README only.
- **1.1 wording.** The opening fixes "a width w, fuels f(0), f(1), …" instead of a cubic budget, since the words and (GA) at (w, f) make sense for any fuels. The facts to prove are "for every cubic budget", and the API line says "at a cubic budget".
- **Mathlib contract.** It also lists the declarations the Lean file uses: `Nat.le_pow_clog`, `Nat.testBit_eq_false_of_lt`, `Nat.testBit`, `Int.testBit`, `LinearMap`, `Real` and `finsum`.

What the README could not support: nothing. Every target of the design is stated with its route and status.

## Headline theorems

From the Summary and the filed scope:

| headline | README | Lean | status |
| --- | --- | --- | --- |
| Compression implies phase A, given (SR) and (MS), in every reading: the input (I3_φ) | 11.1 | `phaseA_of_compressionProperty` | stated |
| Phase A given (SR) alone | 11.2 | `phaseA_of_compressionProperty_of_sparseMinorClass` | stated |
| (GA) at every cubic budget | 1.3 | `gradedArithmeticAt_of_isCubicBudget` | stated |
| The class (GA), the filed form | 1.3 | `gaClass` | stated |
| (MS) given (GA) | 3.3 | `msClass_of_gaClass` | stated |
| The soup of a cut has the loom's value, for a regular loom, every separator scheme and an injective naming | 5.4(ii) | `Loom.value_soupOfCut` | stated |
| The soup of a cut is small of type A at the mesoscopic constants | 5.4(iii) | `Loom.smallA_soupOfCut` | stated |

Every headline is statable at the pins, and none is left unstated.

The other theorems are steps of the routes to these: weaving (7.3), the value of the loom of a bus (6.5(iv)), socket charges (Layer 4), the count of values (5.2), the budget inequalities (Layer 0) and the costs (Layers 9–10). They stay in the README, as the module docstring says.

`Suggested.lean` restates the definitions these statements need, as the cited roadmaps define them:
- readings, nearness and scales;
- derivability, presentations, easy maps and emissions;
- port maps, disks, panels, limited and sparse maps, cuts, environments and separator schemes;
- soups, hosts and phase A;
- sockets, the assembly condition, configurations, local rules, kits, cost gates, bundle values, slabs, compressions and CP_φ;
- looms.

Each restatement follows the Lean of NoPatchRuleByDiagonalization (#7807) and NoPatchRuleByDiagonalizationPartVIII (#8049), with two differences:
- kits carry no heat, as in NoPatchRuleByDiagonalization §3.3, because every compression forgets it;
- port maps carry `@[ext]`, so that "the only port map on which f is woven" in `Loom.Neat` is an equality of maps.

The definitions of this roadmap's own are:
- `IsBudget`, `IsCubicBudget`, `IsAmount`, `GradedArithmeticAt`, `GAClass` and `MSClass`;
- the presentations `Presentation.fin`, `Presentation.prod`, `Presentation.pi` and `Presentation.env`;
- `Loom.Neat` and `Loom.Regular`;
- the soup of a cut: `Loom.Receipt`, `Loom.ticket`, `Loom.money`, `Loom.socketCharge`, `Loom.IsGoodRow` and `Loom.soupOfCut`.

Every definition has a real body. Injectivity of the presentations is proved, not assumed: binary digits via `Nat.le_pow_clog` and `Nat.testBit_eq_false_of_lt`, and products and families componentwise.

## Elaboration

`lake env lean` on `packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean`, run from the content checkout at the pins, gives exactly **7 warnings `declaration uses 'sorry'`** and no other message. The seven are the 7 headline theorems. There are no errors and no other warnings.

- **Imports.** `#min_imports` proposed `Batteries.Data.Int`, which belongs to another package. It was replaced by `Mathlib.Data.Int.Bitwise`, the module Part I uses for `Int.testBit`. The header is:
  - `Mathlib.Algebra.BigOperators.Finprod`
  - `Mathlib.Algebra.Module.Pi`
  - `Mathlib.Basic.Real.Basic`
  - `Mathlib.Data.Int.Bitwise`
  - `Mathlib.Data.Nat.Log`
  - `Mathlib.SetTheory.Cardinal.Finite`

  The file elaborates with this header. It imports nothing from Tau Ceti, which has none of these objects.
- **The `#check @name` comparison.** One scratch file with 73 `#check @…` lines (every theorem, every class and predicate, and every definition a headline mentions) was elaborated once. Each elaborated type matches its README statement, including the explicit hypotheses:
  - `hf : IsCubicBudget f`;
  - `hν : Function.Injective ν` and `hℒ : ℒ.Regular` in both 5.4 theorems;
  - `hΔ : Fintype.card ℒ.Coord ≤ s.B 1` in 5.4(iii);
  - `hSR` and `hMS` in 11.1.

  No `variable` carries a hypothesis: the section variables are types and the objects the definitions are about (a scale, a presentation, a port map, a soup, a host, a kit, a gate, a slab, a loom). Nothing changed after the comparison.
- **Kernel tests.** I tried kernel `decide` tests of `Loom.socketCharge` on the two records of the 4.1 Checks. Classical decidability blocks them in this import set. I computed the values by hand instead (adversarial table, rows 4.1/5.3).

## Duplication sweep and ownership

- **Pinned Tau Ceti.** A grep of the Tau Ceti library finds no port maps, looms, soups, socket charges or derivations; `Circuit` occurs only in matroid and graph files. **Pinned Mathlib** has none of these objects. The one classical fact the README uses comes from Mathlib (`SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one`), and it is cited, not restated.
- **Main and the open heads.** `roadmaps grep -i --readme-only 'socket charge|soup of a cut|regular loom|cubic budget|mesoscopic separator'` finds the objects only where they are named as this part's or as classes:
  - PlanarPricesInPositiveCharacteristic §2.2(g) (the class (MS));
  - NoPatchRuleByDiagonalization §4.1 (the class (MS), with the route left to Part IX);
  - NoPatchRuleByDiagonalizationPartIV (its list of the parts);
  - NoPatchRuleByDiagonalizationPartVII (its consumer entry naming Part IX).

  None of them states them.
- **Overlaps.** The overlaps report lists no other pull request that changes this roadmap, no dropped id and no id that only an open revision defines. Its closest roadmaps are Parts I, IV, VIII, V and III of the family, which REV-DESIGN~2 read for ownership; nothing has two owners.
- **Removals.** None. The design had already deleted and cited everything owned elsewhere:
  - the tests and the separator: NoPatchRuleByDiagonalizationPartIII;
  - environment sockets: NoPatchRuleByDiagonalizationPartVIII §0.1;
  - multisets and configurations: NoPatchRuleByDiagonalizationPartVII §§0.1, 1.1, 1.3;
  - cable assemblies: NoPatchRuleByDiagonalizationPartII §5.1;
  - costs, the slab theorem and the order of monomials: NoPatchRuleByDiagonalizationPartIV.
- **Ownership against open pull requests** was checked with the tools above, which read the heads of all open roadmap pull requests.
- **Notions moved down from later roadmaps:** none.

## Supplier additions

None: the accepted plan has `gaps: []`, and the package found no missing supplier statement. `additions.package_problems` (worker's python) returns `[]`.

## Adversarial pass

The pass covered the statements and definitions written or changed in this package: the Lean definitions and theorems, and the README edits. The other README statements are the design's, which REV-DESIGN~2 recomputed.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| `Presentation.fin k` (binary presentation of [k]) | k = 0, 1, 4, 5 | `Nat.clog 2` gives 0, 0, 2, 3 digits; for k = 5 the floor ⌊log₂ 5⌋ = 2 would send 4 = 100₂ and 0 to the same two digits 00 | injective (proved in the file); the floor variant fails | none |
| `Presentation.env` | len c = 3 | length 3 + 4·(3 + 2) = 23, as the Check of 2.1; the port block is `Presentation.fin 4`, `Nat.clog 2 4` = 2 digits | agrees with 2.1 (len c + 4(len c + 2)) | none |
| `IsAmount` | x = 2^k; x < 2^k variant; X empty | 2^k ≤ 2^k is allowed (digit k = 1), as PlanarPricesInPositiveCharacteristic §2.2 "x ≤ 2^(k_n)"; on an empty X every digit is a constant function, derivable at cost 0 | the PP notion; a strict bound would reject the sum 2^f + 0 used in 1.3(3) | none |
| `GradedArithmeticAt` (1): k = 0, k = 1 | Fin 0, Fin 1 | length 0 ≤ f(1); the image indicator on {0,1}^0 is the constant false (k = 0) or true (k = 1), derivable at cost 0 | holds | none |
| `GradedArithmeticAt` (2) | k = 1; k = 5 with f n = 3 | value 0, constant digits; value < 5 ≤ 2^3 = 2^(clog 5) ≤ 2^(f n), digits ≥ 3 zero | holds | none |
| `GradedArithmeticAt` (3), (4) at f(n) = 4096 | sums, c = 2^(f 0), comparisons | x + y ≤ 2^4097 ≤ 2^(f(n+1)); c·x ≤ 2^8192 ≤ 2^(f(n+1)) as f(n+1) ≥ f(n)³ = 2^36 ≥ 8192; costs 33,587,206, 234,987,532, 33,591,305, 33,591,306 and 33,579,012, all below f(n)³ = 68,719,476,736 | holds at every cubic budget | none |
| `gaClass` from the cubic form | f budget | f(n)³ ≤ f(n)^32 as f(n) ≥ 1 | every budget is cubic | none |
| `MSClass` constants | M°, a°, K°, w°, k° | names `Fin (2 ^ B(10^20))`, shrink `B(2·10^900)` = B(2·gap), block size `B(10^950)`, width `B(1000)`, cost `B(10^100)`: those of NoPatchRuleByDiagonalization §4.1 and PlanarPricesInPositiveCharacteristic §2.2(g); the test reads the environment presentation of (binary name, letter) with ports in 2 digits | matches the class | none |
| `Loom.Valid` | loom with no mark; empty multiset | marked image empty against the N ≥ 1 pairs (p, x p); the empty multiset is weavable (V empty) and still invalid | invalid in both, as NoPatchRuleByDiagonalization §3.5's Checks | none |
| `Loom.Neat` | one vertex, test always true | the involutions of the 4 darts: 1 + 6 + 3 = 10 maps, all weaving the labelling | not neat, as the Check of 5.1 | none |
| 4.1/5.3 `Loom.socketCharge` | sockets (a,b),(b,a),(c,c),(c,c); (a,b),(a,b),(b,a),(c,c) | first: at (a,b) 1 − 1 = 0, at (b,a) 1 − 1 = 0, at (c,c) 2 − 2 = 0; second: at (a,b) 2 − 1 = 1, at (b,a) 1 − 2 = −1, at (c,c) 2 − 2 = 0. The wrong variant e_κ + e_κ̄ gives 2 at (a,b) for the balanced record | the pulse sign separates balanced from unbalanced | none |
| 5.3 `Loom.ticket`, processor charge | sign of the processor ticket | with `ticket (-1)`, at (1,p,β): count − [x p = β]; at (0,p,β): −count + [x p = β]; with `ticket 1` the receipt (1, p, x p) would need count + 1 ≤ 0, so nothing would be valid | the sign forces count = [x p = β] | none |
| 5.4 receipts Check (C02) | three placements of two marks at p | 2 − 1 = 1; 1 − 0 = 1; 2 − 0 = 2; empty multiset 0 + 1 = 1 | each > 0 | Check reworded |
| `Loom.value_soupOfCut` | M = 0 (so no labels); general | M = 0: loom value 0 (no valid multiset, N ≥ 1 marks needed), soup value 0 (only the empty multiset, which fails at (0, p, x p): 0 + 1 > 0); general: the bijection of the route of 5.4(ii), using unique labelling and neatness, not a or K | holds for every (M, a, K) | none |
| `Loom.smallA_soupOfCut` | cap; c = 0 and c = N·B(peak − 3gap/2) | cap = N·B(10^1000 + 10^20) equals the SmallA bound; (c + 1)(1 + B(1)) + 2N + 2c ≤ 8·N·B(peak − 3gap/2 + 1) = N·2^(3 + (peak − 15·10^899 + 1)·T) ≤ N·B(peak − 10^900), margin 2^((5·10^899 − 1)·T − 3) | holds | none |
| 11.1, 11.2 signatures | hypotheses | classes as hypotheses, reading explicit, conclusion CP_φ → PA_φ; no hypothesis contains the conclusion | as README | none |
| 1.3 Needs without 1.2 (C01) | each step of the route | (1) Part IV §3.4 and 4096·f(0) ≤ f(1) (1.1); (2) Part IV §3.4; (3), (4) Part IV §3.3 with the bound (32f)² < f³ (cubic) | no rule of 1.2 is used | Needs line, Dependencies |

## Dependency check

    depcheck: 97 roadmaps, 425 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. This roadmap stands at line 576 of the merge order, after NoPatchRuleByDiagonalizationPartIII (571), PartVII (572), PartVIII (573), PartIV (574) and PartV (575). An earlier run the same hour reported 96 roadmaps and 422 edges; the counts drift as the open-head index refreshes.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartV (#8014 at a594509)
    sections: 0 finding(s) against 776e4eae2b71 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Full gate (scratch clone)

The README, Suggested.lean and metadata.toml were copied into a shared clone of content main and committed there. Then `gate <clone> NoPatchRuleByDiagonalizationPartIX --base 776e4ea` was run:

    gate NoPatchRuleByDiagonalizationPartIX: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The first run gave `readme-ids-missing=1` for the Mathlib name `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one`. This was a false positive: the gate's heuristic read its prefix `Connected` as this file's `PortMap.Connected`. The lemma exists at the pin (`Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`, line 468). The docstring of `PortMap.Connected` now names it as the bridge of the count of 5.2 to Mathlib's simple graphs, and the rerun is OK. `roadmaps resolve` on the README: no citation and no Lean name found nowhere.

## Sources

OAI26lib is the only source, and `sources.toml` is unchanged. No locator changed and no new work is cited, so nothing was fetched and no `needs-references.toml` request was made.

The library is the only entry of `## References`. Every statement of Layers 0–11 is new with it:
- the budget inequalities;
- graded arithmetic and the class (GA);
- the grades of the separator tests;
- the mesoscopic separator;
- socket charges;
- regular looms and the soup of a cut;
- buses, deals and weaving;
- the host as a slab;
- the costs;
- phase A.

The one classical fact, that a connected graph has at most one more vertex than edges, is cited to Mathlib.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1(a) growth lemma | 1.1 | same (budgets, j ≤ 32); the cubic form is added beside it |
| §1(b) rules | 1.2 | reworded; stated for cubic budgets, which include the budgets; its rules given (GA) now cite the definition in 1.1 |
| §1(c) (GA) holds | 1.3 (Lean `gaClass`; cubic form `gradedArithmeticAt_of_isCubicBudget`) | same; the four clauses of Part I §10(b) that (GA) is made of now stand in 1.1 (C01) |
| §2(a) presentations | 2.1 (Lean `Presentation.env`) | same |
| §2(b)(i)–(xi) | 2.2 | same grades; stated for cubic budgets, with the filed form "given (GA), at every budget" |
| §3(a) cheap lemma | 3.1 | same, with the cubic form |
| §3(b) mesoscopic budget | 3.2 | same |
| §3(c) (MS) given (GA) | 3.3 (Lean `msClass_of_gaClass`); budgets M1–M8 in 0.1 | same |
| §4(a), (b), (c) | 4.1, 4.2, 4.3 | (a) same, for every set of keys; (b) same; (c) same, for every set of keys |
| §5(a) neat, regular, checks | 5.1 (Lean `Loom.Neat`, `Loom.Regular`) | same |
| §5(b) values ≤ cross + 1 | 5.2 | same; the sharp bound cross/2 + 1 is added |
| §5(c) soup of a cut | 5.3 (Lean `Loom.soupOfCut`) | same, for every separator scheme (the filed constants as the named case) |
| §5(d)(i), (ii), (iii) | 5.4(i), (ii) (Lean `Loom.value_soupOfCut`), (iii) (Lean `Loom.smallA_soupOfCut`); L1–L2 in 0.2 | same; the general bound is added as (iv); only the receipts Check is reworded (C02) |
| §6(a)–(e) | 6.1–6.5 | same; ℓ_h = 3L + 2, which implies the filed ℓ_h ≤ 3L + 2 |
| §7 theorem, (a), (b) | 7.3, 7.1, 7.2 | same |
| §8(a), (b), (c) | 8.1, 8.2, 8.3; A1–A6 in 0.3 | same |
| §9(a), (b), (c) | 9.1, 9.2, 9.3; the 18 inequalities in 0.4 | same; bounds in full (T1), costs an outline (T2) |
| §10 | 10.1; the 11 inequalities in 0.5 | same; value and smallness in full, fastness an outline |
| §11 | 11.1 (Lean `phaseA_of_compressionProperty`) | same; in full given the cost clauses |
| Statuses (proved in the collection's Lean development; T1, T2) | each section's "Proved in OAI26lib at …" line and its "Route detail" | same; sections that hold definitions only now read "Defined in OAI26lib at …" (N01), which carries the same filed status for definitions |
| Citations of Part I (filed lettered ids) | NoPatchRuleByDiagonalization §§1.1–1.4, Layer 2, §§2.3, 3.1, 3.3–3.5, 4.1–4.3 at #7807 | moved: the filed lettered ids follow Part I's text to its ids (design) |
| Part II §5(c), §6 | NoPatchRuleByDiagonalization §4.1 for (SR); NoPatchRuleByDiagonalizationPartII §§4.3 and 5.1 | moved |
| Part III §§1(b), 3(a), 7(a), 8, 9, 10 | NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1–2.2, 5.1, 6.1–6.2, 7.1–7.3 at #8230 | moved; signed |
| Part IV §§1–4, 3(e), 6(d), 8 | NoPatchRuleByDiagonalizationPartIV §§1.3–1.8, 2.1–2.3, 3.3–3.5, 4.1–4.6, 6.4, 8.1 | moved, by Part IV's key §N(x) = N.m |
| Part V §9 | NoPatchRuleByDiagonalizationPartV §0.1 | moved |
| Part VII §1, (M1)–(M5) | NoPatchRuleByDiagonalizationPartVII §§0.1, 1.1, 1.3 | moved; signed |
| Part VIII §2(b)(i) | NoPatchRuleByDiagonalizationPartVIII §0.1 | moved |
| ArithmeticTensorPricesPartII §8.1(d) | 11.1, contracts | same |
| PlanarPricesInPositiveCharacteristic §1(b)(d_m) | PlanarPricesInPositiveCharacteristic §2.4 (d_m) | corrected slip (design; see Doubts) |
| Part X §10, §§6–8; "Not in this part" | Scope and ownership; Downstream consumers | same |
| "Why it matters": end goals | Summary, first two sentences | reworded |
| Checks of §§1–5 and 11 | Checks of 1.3, 2.2, 3.3, 4.1, 4.3, 5.2, 5.4, 11.1 | same; the 5.4 receipts Check gives the three cases (C02) |

## Beyond the filed text

Everything the design added stays: Layer 0 as exact theorems, the cubic-budget forms (G1), socket charges over any keys (G2), the sharp count cross/2 + 1 (G3), the soup of a cut for every separator scheme with the general bound 5.4(iv) (G4), 11.2 (G5), and the added Checks.

New in the package:
- **The Lean statements of the headline theorems.** The cubic form `gradedArithmeticAt_of_isCubicBudget` stands beside the filed class form `gaClass`.
- **The Lean definitions they need.** These include the binary, product, family and environment presentations, each with injectivity proved.
- **The definition "(GA) at (w, f)" for any fuels.** It makes sense, and the Lean has it, for a width and any fuels, not only for cubic budgets.
- **The three-case receipts Check of 5.4.**

## Doubts about the filed text

These are carried over from the design; the package adds none.
- **The slip §1(b)(d_m).** The design corrected it to PlanarPricesInPositiveCharacteristic §2.4 (d_m).
- **Added forms that rest on the README's routes.** The cubic forms, any keys, any separator scheme, the sharp count and 11.2 rest on the routes written in the README, not on library declarations. The "Reading the library" convention says so.
- **The cost of §2(a).** The filed cost 5k + 24 is looser than the 5k + 21 that the rules give. The README keeps the filed bound and notes 5k + 21 in the route.

No filed statement was found false.

## For the maintainer

- **Merge order.** This roadmap consumes NoPatchRuleByDiagonalization (#7807), PartII (#7944), PartIII (#8230), PartIV (#7992), PartV (#8014), PartVII (#8160), PartVIII (#8049), PlanarPricesInPositiveCharacteristic (#7654) and ArithmeticTensorPricesPartII (#6991). All of these are open new-folder pull requests. The merge order already places this roadmap after all of them.
- **Licence.** REV-DESIGN~2 noted that `sources.toml` records OAI26lib as "author-page" while the filing says Apache-2.0. The manifest entry is the service's record and is unchanged.
