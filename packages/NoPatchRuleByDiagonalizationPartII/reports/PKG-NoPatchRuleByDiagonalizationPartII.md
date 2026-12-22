# PKG-NoPatchRuleByDiagonalizationPartII: report

## The repair in this run

**What was refused.** The worker's checks gave two problems.

- `dropped=2`: two README lines named SurfaceTopology. That roadmap is on the project's dropped-names list, and the gate refuses any mention of it. The lines were the Comparison of 4.4, about the planar edge bound and closure under minors, and the paragraph "Not proved and not used" in Scope and ownership, about Euler's formula on surfaces with boundary, cellular chains, and rotation systems against drawings.
- `section-needs=13`, all `UNRESOLVED`:
  - 11 lines `NoPatchRuleByDiagonalization §<id>: no roadmap has that name`. Part I is an accepted board package, earlier in the merge order, with no roadmap pull request yet. The section check reads only main and the heads of open roadmap pull requests, so it cannot see Part I.
  - 2 lines `PlanarMaps §1.8: not in the README`, on the *Needs:* lines of 2.6 and 4.4. §1.8 is this package's own addition, and the package's section check (`sections.check_overlay`) applies no addition.

**What changed.** Only `README.md` and this report changed, 18 README lines in all.

1. **The two SurfaceTopology mentions** are reworded without the name, and the mathematics is unchanged.
   - 4.4 Comparison: "For Γ = 0 this is the classical edge bound for planar graphs together with the closure of planarity under minors."
   - Scope and ownership: Euler's formula for cellular drawings in compact surfaces with boundary, the Euler–Poincaré count for the cellular chains of a surface map, and the correspondence between rotation systems and drawings on closed surfaces are named as comparisons only, on which no statement rests.
2. **Part I in the bare form.** On the nine *Needs:* lines of 1.2, 1.3, 2.1, 3.1, 3.2, 3.3, 4.3, 5.1 and 5.2, and in the Dependencies paragraphs of Layers 1, 2, 3, 4 and 5, every citation of Part I now reads `NoPatchRuleByDiagonalization <id>`: one id per item, directly after the name, with no section sign. The list `§§1.3 and 2.1` of 5.1 is written as two items. The ids cited are the same: 1.3, 2.1, 2.2 and 4.1. Prose outside the statements of dependency keeps its signs (Conventions, Downstream consumers, Scope and ownership, Exact supplier contracts). This is the form the board package ContinuousRankLatticesAndFiltrationsPartIV used for suppliers the check could not yet read. Its port restored the signs once those suppliers were readable, and so can this one's. It departs from the brief's rule that a section of another roadmap carries a sign on these lines. The content reader names an unknown roadmap only before a sign, so the bare form is the one that keeps the edge without a refused line.
3. **The addition on the two *Needs:* lines.**
   - 2.6 reads "PlanarMaps §1.2; PlanarMaps Layer 1 (its section on maps with stubs and discs with a boundary)".
   - 4.4 reads "PlanarMaps §§1.2 and 1.5; PlanarMaps Layer 1 (its section on maps with stubs and discs with a boundary)".
   - The Dependencies sentences of 2.6 and 4.4 follow.
   - The addition is still cited by its id, `PlanarMaps §1.8`, in 2.6(c), 4.4(c), the Conventions, Downstream consumers, Scope and ownership and the supplier contracts, and the worker's additions check finds it there.
   - This is the form of the board package ArithmeticTensorProductFormula (its FIX-PKG round 3) for the same limitation. It departs from the design review's note C02, which asked for the section ids on these lines; the reason is the check above. Once the addition is applied in the tree the check reads, as at the port, the two lines can go back to "PlanarMaps §§1.2 and 1.8" and "PlanarMaps §§1.2, 1.5 and 1.8".

**Evidence.**

- The section check on the README gives `sections: 0 finding(s)` (output under "Section check" below).
- The dependency check gives `0 problem(s)`, the same 74 roadmaps and 265 edges as before.
- The worker's citation-form check, run against the README before the repair and in full, gives `depgraph.sign_problems` → `[]` and `sign_refusal` → `[]`.
- `depgraph.supplier_edges` finds the same seven suppliers before and after: ArithmeticTensorPricesPartII, EdgeSeparatorsOfMinorSparseGraphs, GraphSearchStructure, NoPatchRuleByDiagonalization, PlanarMaps, PlanarPricesInPositiveCharacteristic and YoungIntegrationAndRoughPaths.
- **The content reader with the suppliers in place.** I made a scratch clone of content main 04079ef and wrote in:
  - Part I's package README at 5751f3d;
  - the READMEs of the three open suppliers at their heads;
  - the PlanarMaps addition, applied by `additions.apply_package`.

  In that clone, `gen_goals` read this roadmap's stated edges with the README before the repair and after it:
  - before: 67 edges and 0 findings; after: 78 edges and 0 findings;
  - all 67 edges before are still read after, including every edge to Part I §§1.3, 2.1, 2.2 and 4.1 and to PlanarMaps §1.8, so no bare id is lost or read as one of this roadmap's own;
  - the internal edges are exactly those of the *Needs:* lines (for example, no 1.2 → 2.1 and no 2.1 → 2.1);
  - the 11 new edges are 2.6 → PlanarMaps §§1.1, 1.3, 1.4, 1.5, 1.6, 1.7 and 4.4 → PlanarMaps §§1.1, 1.3, 1.4, 1.6, 1.7, the coarsening of item 3.
- `gates.scan_folder` with the dropped-names list and the merge order: all counts 0, `dropped` included.
- `additions.package_problems` → `[]`.

`Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, the units under `additions/` and `design/plan.json` are unchanged. No statement, Check or worked example changed.

## What the package contains

- `packages/NoPatchRuleByDiagonalizationPartII/README.md`: the accepted design written out in TauCetiRoadmap form (overview, Conventions, five layers of 18 sections with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References). Every target, Check and worked example of the design stays; the changes are listed under "Corrections" below.
- `packages/NoPatchRuleByDiagonalizationPartII/Suggested.lean`: the acceptance test, 8 headline theorems with `sorry` and the simple definitions they need (370 lines, module form).
- `packages/NoPatchRuleByDiagonalizationPartII/metadata.toml`: `topic = "math.CO"`, `core = true` (combinatorics of maps and linear algebra; compare `TauCetiRoadmap/PlanarMaps/metadata.toml`).
- `packages/NoPatchRuleByDiagonalizationPartII/sources.toml`: the one source, OAI26lib; service-recorded fields unchanged, version note brought up to date (2.3, 2.6, 3.3(b), 4.4 and the PlanarMaps addition are written here).
- The supplier addition realising the plan's only `gaps` entry, `maps-with-stubs-and-discs-with-a-boundary`: `additions/maps-with-stubs-and-discs-with-a-boundary.md` (the unit `### 1.8 Maps with stubs and discs with a boundary`, for the end of PlanarMaps Layer 1), `additions/maps-with-stubs-and-discs-with-a-boundary.lean` (its declarations), and `additions.json` with its record (supplier PlanarMaps, layer "Layer 1: combinatorial maps", id 1.8).

## Headline theorems

Listed before writing `Suggested.lean`; all are statable at the pins, and all are stated.

| headline | README | stated as |
|---|---|---|
| The disc criterion in counts: a connected port map on a finite set with distinct stubs t_0, …, t_(b−1), b ≥ 1, is a disk along them iff #V − E + F₀ = 1 and the t_i are met in this cyclic order along φ | 2.3(c) | `PortMap.isDisk_iff_counts` |
| The same criterion for every connected map with stubs, any rotation | 2.6(b) | `MapWithStubs.isDisk_iff_counts` |
| The routing theorem: a routing for a duplicate-free enumeration of any set of stubs of a connected port map | 3.2(a) | `PortMap.exists_routing` |
| The class (OL) | 3.2(b) | `PortMap.exists_nodup_openLift` |
| The class (SR): limited by k implies k-sparse | 4.3 | `PortMap.sparse_of_limited` |
| Every port map on a finite set is limited by 2Γ, a natural number, 2Γ = 2c − (#V − E + F) | 4.4(b), (c) | `PortMap.exists_limited_twice_totalGenus` |
| Cable assemblies of panels over {0, 1}^L are limited by 2^L·L | 5.1(c) | `limited_of_isCableAssembly` |
| Grids are panels | 5.2 | `grid_isPanel` |

Not restated in Lean, and said so in the module docstring: 2.6(c), the identification with the discs with a boundary of PlanarMaps §1.8, which is 2.6(b) read through that section's Euler characteristic (a roadmap file imports no other, and the PlanarMaps carrier is declared in the addition). The slot bound 4.2 and the integrability criterion 2.2(b) are deep steps but not headlines of the design's list; they stay README targets.

Definitions in the file: `PortMap` (with `Connected`, `IsFlow` over any additive group, `IsDisk`, `OpenLift`, `Limited`, `IsConnectedPartition`, `arcs`, `Sparse`, `IsPanel`, `rot`, `facePerm`, `edgeCount`, `IsRouting`, `componentCount`), `wedge`, `area`, `totalArea`, `cyclesAvoiding`, `FollowsInOrder`, `MapWithStubs` (with `facePerm`, `Connected`, `edgeCount`, `IsFlow`, `cycleList`, `totalArea`, `IsDisk`), `neighbour`, `cableTerminal`, `IsCableAssembly`, `gridPartner`, `grid` (its involution proved in the file, no `sorry`), `gridTerminal`. All have real bodies; no `def`, `abbrev`, `instance` or `opaque` uses `sorry`. The cable assembly is the predicate `IsCableAssembly` on the involution of a port map of the disjoint union, which determines it; the README says so, and the satisfiability was checked (the Python construction of the adversarial pass builds exactly that involution and finds it an involution).

Port maps, flows, areas, disks follow NoPatchRuleByDiagonalization's `Suggested.lean` at its package head (5751f3d) definition by definition (`PortMap` with `partner`, `area` by the same recursion, `totalArea` in port order), with `IsFlow` taken over any additive commutative group as README 1.2 does; the namespace is this roadmap's, so no fully qualified name of a readable roadmap is reused.

## Elaboration

- `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartII/Suggested.lean` from the content checkout: exit 0, exactly 8 warnings `declaration uses 'sorry'` (one per headline theorem), no other message.
- Header from `#min_imports`: `Mathlib.Algebra.Module.Pi`, `Mathlib.Logic.Equiv.Fin.Rotate`, `TauCeti.GroupTheory.Perm.OrbitCount.Basic` (all `public import`). `#min_imports` also proposed a private `Mathlib.RingTheory.WittVector.IsPoly` and `Std.Internal.Order.Automation`; the file elaborates without them, so they are left out (the second is another package).
- `#check @name` of all 42 declarations in one scratch file: every elaborated type carries the binders the README states (`[Fintype V]`, connectedness, `[NeZero b]`, injectivity of `t` and its stub values on 2.3/2.6; `[Fintype V]` and connectedness on 3.2; the panel hypotheses `hp` and `IsCableAssembly` on 5.1; `b ≤ m + 1` on 5.2). Nothing changed after the check; no hypothesis lives in a section `variable` that a declaration drops.
- The gate's padding probe (each `sorry` replaced by `first | rfl | infer_instance | (simp) | sorry`): no theorem closes. To let the probe act, the theorem bodies are term-mode `:=` / `sorry` rather than `:= by` / `sorry`.
- The worker's folder scans (`gates.scan_folder`, section check off): all counts 0, including `readme-ids-missing`. A first run flagged `TauCeti.PermutationTriple.IsConnected.eulerChar_le_two` and `…two_sub_two_mul_genus` as this roadmap's names, because the file declared `MapWithStubs.IsConnected`; it is renamed `MapWithStubs.Connected` (as `PortMap.Connected`), and the README's Lean sentence follows.
- The addition's declarations: PlanarMaps' `Suggested.lean` imports `TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested`, whose object file is not built and whose build is not among the commands this brief allows. So the declarations were elaborated against a proxy: PlanarMaps' `Suggested.lean` lines 70–255 (the Layer 1 definitions up to `IsConnected.eulerChar_le_two`) copied verbatim with `import Mathlib` and the Tau Ceti permutation-triple and orbit-count modules, its `open` of the two roadmap namespaces left out (the addition uses fully qualified names), then the addition appended after `end TauCetiRoadmap.PlanarMaps`. Result: exit 0, 4 warnings `declaration uses 'sorry'` (PlanarMaps' own `two_mul_edgeCount` and the addition's `eulerChar_eq`, `stubDeletion_spec`, `eulerChar_eq_two_iff`), no other message. The real PlanarMaps file with the addition was not elaborated.
- The worker's additions checks run on the package: `additions.package_problems` → `[]`; `apply_package` puts the unit right after PlanarMaps §1.7 as `### 1.8` with no id remapping; `lean_addition_problems` on the appended `Suggested.lean` → `[]`.

## Corrections and the review's notes

Applied from `REV-DESIGN-NoPatchRuleByDiagonalizationPartII` (accepted, no finding):

- C01: the 4.1 Locator now reads "D/SeparatorSpec.lean (Map.arcs) and D/Map.lean (Map.Part)" (Part at Map.lean, worker extraction line 142).
- C02: the Needs lines of 2.6 and 4.4 first cited the sections used, "PlanarMaps §§1.2 and 1.8" and "PlanarMaps §§1.2, 1.5 and 1.8", and the Dependencies of Layers 2 and 4 did too. The package's section check applies no addition, so the citation of §1.8 there was refused. These lines now cite "PlanarMaps Layer 1 (its section on maps with stubs and discs with a boundary)" beside PlanarMaps §1.2 (and §1.5 for 4.4); see "The repair in this run". The words "with its additions" do not return. 2.6(c), 4.4(c) and the bookkeeping sections cite §1.8 by id.
- C03: the addition carries the id the worker's check requires, the next free id at the end of PlanarMaps Layer 1 on main, §1.8 (main ends Layer 1 at §1.7 and mentions no 1.8; `package_problems` confirms). EdgeSeparatorsOfMinorSparseGraphs' open pull request (#7764, head 473b646) adds its own unit "Deleting and contracting an edge" as PlanarMaps §1.8 too: the second to merge renumbers its addition and its citations. Because the same id would otherwise name two sections, this README no longer cites EdgeSeparatorsOfMinorSparseGraphs' PlanarMaps addition by number: 4.4(c) counts the genus component by component (PlanarMaps §1.2 genus of each component of the stub deletion) instead of citing its total genus, and the addition describes the rotation of the stub deletion directly ("the first of σ d, σ² d, … that is not a stub") instead of citing its first-return maps; Scope and ownership names that unit by its title and says that the rotation is its first-return map. No Lean name of the two additions collides (that one declares `IsFirstReturn`, `componentCount`, `totalGenus`, edge deletion and contraction; this one `MapWithStubs` and its members, and `CombinatorialMap.toMapWithStubs`).
- C04: Parts IX and X are "the planned NoPatchRuleByDiagonalizationPartIX/PartX" in Downstream consumers and Scope; Parts III–VIII (board targets) are "planned as roadmaps of their own".
- C05(1): the routing headline says "every list of #S vectors with sum 0". C05(2): 4.4's Needs line lists 2.1.
- N01: no "package" in the text.
- Question for the author (the converse of 4.4(b)): left unstated, as filed; 4.4's Checks record rank = 2c − χ on 700 random maps.

Other corrections made in writing out:

- The addition text moved from the supplier contracts into `additions/`, in PlanarMaps' style (backticked declarations of its `Suggested.lean`, `*Needs:*` at the end) and with its Lean declarations; the contract keeps a one-paragraph summary of what is used.
- The design's Check "Disk.closed asks the members of l to be stubs" (a library name in a Check) now reads "This is why (d) asks the members of l to be stubs".
- The overview was cut from 682 to 551 words; the routing bullet now names the enumeration "without repetition".
- 2.3(c) and 2.6(b) state the order condition in the form the Lean states it ("for each i the first t_j among φ(t_i), φ²(t_i), … is t_(i+1)"), with "that is, on one cycle of φ in this cyclic order" beside it.
- The Conventions say what a Locator line certifies (the filed status, see the table below) and list the formal statements; each section with declarations has a "Lean: …" sentence.
- The randomised Checks now report my own recomputations (2.3: 786 maps, 388 disks; 2.4: 300 structures and 2,784 ordered structures; 2.6: 729 maps with stubs, 580 disks; 3.2: 310 maps; 4.4: 700 maps; 4.3: G(2, 3) has 17 edges).
- A Dependencies sentence of Layer 3 that put the own id 2.3 after another roadmap's section (the `signs` check flagged it) now lists own ids first.

## What the README could not support

Nothing of the design was dropped. One limitation of the Lean: 2.6(c) is not restated (above).

## Notions moved down

None: every supplier is earlier in the merge order or on main.

## Duplication sweep

By object, with `roadmaps grep -i --readme-only` over main and the heads of 431 open roadmap pull requests (index of 2026-12-22), the 76 of `open-pull-requests.md` included, and grep of the pinned Mathlib and Tau Ceti:

- maps with stubs, stub deletion, cable assemblies, partial mergers, run structures with unique local checks: no match anywhere;
- open lifts, limited maps: only PlanarPricesInPositiveCharacteristic §2.2 (#7654), cited; "port map" and "disc with boundary" hits elsewhere are other words ("support map", topological discs) or progress files (#7627 is a progress report);
- first-return maps: EdgeSeparatorsOfMinorSparseGraphs' PlanarMaps addition (see C03) and unrelated dynamics roadmaps; Tau Ceti's first-return notions are probabilistic (Markov chains, renewal), not permutations; Mathlib has none for permutations;
- Mathlib and Tau Ceti have no port maps, flows of maps, areas of flows, routings or run structures; Tau Ceti has the hypercube and its connectedness (cited in 5.1), permutation triples with Euler characteristic and genus, and `TauCeti.orbitCount` (cited).

Removals: none. Nothing the design states exists elsewhere; the only shared object, first-return maps, is described inline in the addition rather than defined a second time.

## Adversarial pass

Exact rational computations, scripts in the scratch directory (`checks/pm.py`, `check_disc.py`, `check_more.py`, `check_route.py`, Python `fractions`, run with `-I`); "agree" means the two sides were computed independently for every instance.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, φ = rot ∘ flip | one vertex, ports 0↔1, 2 and 3 stubs | φ = ((v,0) (v,2) (v,3)), (v,1) fixed; flip ∘ rot sends (v,0) to flip(v,1) = (v,0) | witness separates the two composites | none |
| Conventions, area witness | unit square | 1 + 0 − 1 + 1 + 0 + 1 = 2 | holds | none |
| 1.1(a) | a = ((1,0)), b = ((0,1)) | 1 = 0 + 0 + 1; without cross term 0 | holds | none |
| 1.1(b) | (1,0),(0,1) and reversed; square rotated | 1 vs −1 (sum (1,1) ≠ 0); 2 = 2 | closedness needed | none |
| 1.1(c) | square reversed; side 2 | −2; 8 = 4·2 | holds | none |
| 1.2(a)(b) | ℤ/2 values 1,1,0,0 at four stubs, l = ((v,0)); ℤ/3 | vertex sum 0, u(v,1) = 1 ≠ 0, Σ_l = 1 ≠ 0; in ℤ/3 2a = 0 ⇒ a = 0 | hypothesis "no element of order 2" needed and suffices | none |
| 1.2(d) | one-vertex torus, l empty | closed flow (1,0),(0,1),(−1,0),(0,−1) (odd across 0↔2, 1↔3): total area 2 ≠ area(()) = 0 | stubs needed | Check reworded (no library name) |
| 2.1(a) | one vertex, t = ((v,0)) | A = ⟨1_(v,0)⟩ (the other stubs forced 0), C = constants, ker B = 0, 𝒟 r = (0, r) | isomorphism | none |
| 2.2(a) | x = (1,1,−2), y = (0,1,−1), c = (0,1,2) | c differences 1, 1, −2 = x; area 1 − 1 + 1 = 1; Σ(2c+x)y = 0 + 3 − 2 = 1; variant Σ c y = −1 | holds | none |
| 2.2(b), count alone | one vertex, t = ((v,0),(v,2),(v,1)) | dim A = 3, dim C = 3 + 0, #V = 1: 4 = 4; disk: false (exact) | order needed | none |
| 2.3(c) and its Lean form | 786 random connected port maps, ≤ 4 vertices, random distinct stub lists; the order test is the Lean `FollowsInOrder`, F₀ the Lean `cyclesAvoiding`, E the Lean `edgeCount` | disk (exact linear algebra on flows) vs "#V − E + F₀ = 1 and order": 786/786 agree, 388 disks; F₀ = F − 1 and #V − E + F = 2 asserted on every positive case | holds | own sample in the Check |
| 2.3, one vertex b = 3 | t = ((v,0),(v,2),(v,1)), flow (1,0),(0,1),(−1,−1),(0,0) | total area 1 − 1 + 1 = 1; along t −1 + 1 − 1 = −1; counts (V,E,F,F₀) = (1,0,1,0), order false | not a disk | none |
| 2.3, b = 1 | t = ((v,2)) | order true, disk true | condition empty | none |
| 2.4(b) | 300 random run structures, ≤ 3 elements, M ≤ 4, b ≤ 2, exhaustive search over all labellings | dist < M in 300/300; the labels are the unique passing labelling in 300/300 | holds | own sample |
| 2.4(c) | 20,000 random structures, 2,784 ordered with one mark 0 | each mark exactly once in 2,784/2,784 | holds | own sample |
| 2.4 priority | π = (d e), e marked 0, κ(d) = 0 < κ(e) = 1 | root(d) = d unmarked, label³(d) = none | priority needed | none |
| 2.5 | one vertex, keys 0..3, t = ((v,0),(v,1),(v,2)) and ((v,0),(v,2),(v,1)) | roots {v0, v1, v2} (root of v3 is v0); 3 + 1 = 3 + 1 both; marks at φ(t_i): 1, 2, 0 vs 2 at φ(v,0) | disk / not a disk, as 2.3 | none |
| 2.6(b), (c) and its Lean form | 729 random connected maps with stubs, ≤ 9 darts, arbitrary σ | disk vs "V − E + F₀ = 1 and order" vs "χ = 2 and order": 729/729 agree, 580 disks | holds | own sample |
| 2.6, degree 3 and 1 | σ = (0 1 2), α = 1; D = {0} | disk along (0,1,2): true, (0,2,1): false; degree 1: (V,E,F,F₀) = (1,0,1,0), disk | holds | none |
| 3.1 | one vertex, l = ((v,0),(v,0)), R x = (x(v,0),0,0,0) | admitted x have 2x(v,0) = 0, R x = 0, area 0 = 0, R x(v,0) = x(v,0): routing; ((1,0),(−1,0)) not of the form (u,u) | Nodup needed | none |
| 3.2(a) route | 310 random connected port maps ≤ 5 vertices, random S, 3 input pairs each, the partial-merger construction as written | list = S without repetition; R x = x on the list; vertex sums 0; odd off the list; total area = boundary area: 310/310 | route correct as written | own sample |
| 3.2, genus one | two vertices, (v,2)↔(w,0), (v,3)↔(w,2), (w,1)↔(w,3) | φ one 8-cycle; (V,E,F,F₀) = (2,3,1,0); V − E + F₀ = −1; disk along (v0,v1) and (v1,v0): false, false | routing without a disk | none |
| 3.3(b) | route: port values + combinations of 1_d − 1_(flip d) | these vanish at ports (non-stub d) and span the sum-zero vertex functions on a connected map | holds | none |
| 4.1 | G(1,1), singletons | Σ|l(i)| = 8 = 2E, E = 2·1·1 + 1 + 1 = 4 | consistent | locator fixed (C01) |
| 4.2 | l(i) = 1,000 copies of j; #I = 3; the constant | area of repeated vector list 0 (rank 0), 1000 > 200; 27·2 = 54 ≤ 54 + 27; 54(2#S + k) + #S = 109#S + 54k ≤ 200(#S + k) | Nodup needed; constants right | none |
| 4.3 | G(2,3), singletons | E = 17 (computed), arcs 34 ≤ 109·12 | holds | Check gives E |
| 4.4(a) | one-vertex torus | closed flows (s,t,−s,−t), dim 2, rank 2 (computed) | limited by 2 not 1 | none |
| 4.4(b), (c) and its Lean form | 700 random port maps ≤ 4 vertices, connected or not; c = components, χ = V − E + F over all cycles of φ | rank of the area form on closed flows ≤ 2c − χ and 2c − χ ≥ 0: 700/700; equality 700/700 | holds | own sample; (c) re-routed without the total genus of the other addition |
| 4.4 Comparison, Γ = 0 (reworded in the repair) | simple planar graphs with s = 0, 1, 2, 3, 4 vertices (maxima 0, 0, 1, 3, 6 edges, K₄ planar); K₅ as the non-example | (3, 0)-minor-sparsity asks ≤ 3s edges in every minor: 0 ≤ 0, 0 ≤ 3, 1 ≤ 6, 3 ≤ 9, 6 ≤ 12, and for s ≥ 3 the planar bound 3s − 6 < 3s; minors of planar graphs are planar, so every minor obeys it; K₅ has 10 > 3·5 − 6 = 9 and is not planar | the classical facts give (3, 0)-minor-sparsity, as the sentence says | wording only (no roadmap named) |
| 4.4, figure eight; empty map | ports 0↔1, 2↔3; V = ∅ | faces {0,2},{1},{3}: χ = 1 − 2 + 3 = 2, closed-flow dim 2, rank 0; empty: c = 0, χ = 0, k = 0 | limited by 0 | empty-map Check added |
| 5.1(c) and the Lean `IsCableAssembly` | (L,n,a,rows) ∈ {(1,1,0,1),(1,2,1,2),(2,1,0,1),(2,2,0,1),(2,2,1,1),(2,1,1,2)}, grid panels, involution built as the predicate prescribes | partner is an involution in all six; assembly connected; the 2^L·L tests kill the form on closed flows: 6/6; the half with p_i = 0: 6/6 | holds | own sample |
| 5.1, reversal | same, wiring j ↦ j | (2,2,0,1), (2,2,1,1): form of rank 2, not killed by the 8 tests; the other four still killed | reversal needed at L = n = 2 | none |
| 5.1(b) | n = 0, L ≥ 1, nonempty panels | 2^L components | n ≥ 1 needed | none |
| 5.2 and the Lean `grid`, `gridTerminal` | n, m ≤ 2, every b ≤ m + 1 (27 cases); G(2,2) reversed top list; G(0,0) | all 27 disks; reversed: false; G(0,0) b = 1 disk; V = (n+1)(m+1), E = 2nm + n + m, F = nm + 1 asserted | holds | none |
| 5.2, Lean involution | `gridPartner` | proved involutive in Lean (no `sorry`) | holds | none |
| Addition: `eulerChar_eq` | one vertex four stubs: triple counts 1 + 4 + 1 − 4 = 2 = V − E + F = 1 − 0 + 1 | wrong model "stubs as edges" gives −2 | holds | Check |
| Addition: `stubDeletion_spec`, `eulerChar_eq_two_iff` | 3,000 random maps with stubs ≤ 9 darts | face clause, χ = χ(M°) + 2z for all; dichotomy, χ ≤ 2, χ even, χ = 2 ⟺ (no edge or M° planar) for every connected one: 3000/3000 | holds | Checks |
| Addition: loop with two stubs | σ = (0 1 2 3), α = (0 1) | φ = (0 2 3)(1); χ = 2, z = 0; M°: σ° = (0 1) = α°, χ(M°) = 1 − 1 + 2 = 2; face of M° identity = first non-stub return of φ | holds | Check |
| Addition: `IsDiscWithBoundary` | σ = (0 1 2), α = 1 | (0,1,2): disc; (0,2,1): after 0 the first boundary dart along φ is 1 ≠ 2 | order separates | Check |

Context (item 2): every theorem's hypotheses are in its own signature (`#check` above). Generality (item 3): README and Lean agree section by section: flows over any additive group (1.2), any rotation and any connected map with stubs (2.6), any set S of stubs (3.2), any partition with finite index type (4.3), any finite port map, connected or not (4.4), all L, n, a with panels on finite sets (5.1), all n, m and b ≤ m + 1 (5.2). The carriers admit: the empty map (2.3 excluded by b ≥ 1; 3.2 with S empty; 4.4 with k = 0, Check added); maps with stubs of degree 1 and 3 (Checks). Definitions determine their object (item 5): φ against flip ∘ rot; `FollowsInOrder` against "all t_i on one cycle" (the one-vertex list (v0, v2, v1) satisfies the latter, not the former); `cyclesAvoiding` and `TauCeti.orbitCount` count fixed points (the figure eight has F = 3, not 1); `edgeCount` counts two-element orbits (one vertex with four stubs: 0, not 4); the cable wiring against the unreversed wiring. Vacuity (item 6): `IsCableAssembly` is satisfiable whenever the pieces are panels (its involution exists: the computations build it), and it ties G to the pieces. Imported lemmas (item 8): every route step is an earlier section, a cited section, or a Mathlib or Tau Ceti declaration opened at the pin; the 4.4 route proves its dimension counts over ℚ directly and uses PlanarMaps §1.5 only as a comparison. Locators (item 9): spot-checked at commit 25d68c0 in the worker's extractions, file line = extraction line − 4: D/Disk.lean `Flow` (extraction line 58), `Disk` (64), `OpenLift` (68), `Limited` (74), `Panel` (79); D/Map.lean `Part` (142); D/SeparatorSpec.lean `arcs` (38), `Sparse` (46, finite label type, every finset s); these agree with the restated definitions.

## Dependency check

```text
depcheck: 74 roadmaps, 265 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

## Section check

Against the content checkout (main 04079ef):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 473b646)
sections: 0 finding(s) against 04079ef5c2d9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The README before the repair gave 13 findings, all `UNRESOLVED`: 11 `NoPatchRuleByDiagonalization §<id>: no roadmap has that name` and 2 `PlanarMaps §1.8: not in the README`. "The repair in this run" above says what changed. Part I's cited ids (§§1.3, 2.1, 2.2 and 4.1) all exist at its package head 5751f3d with the content used (table below).

I also ran the check in a scratch clone of the content checkout at 04079ef, with this package's addition applied by `additions.apply_package` and with Part I's package README (5751f3d) and the three open suppliers' READMEs written in. It gives 0 findings, with every edge of the README before the repair still read. No run gives a CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The `signs` check gives 0 problems on the README and on the addition.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | YoungIntegrationAndRoughPaths §3.1 and Layer 3 | main | yes: Chen's identity (`sigCoord_chen`), Lévy area as `sigCoord [0,1] − [1,0]` over 2 (Layer 3, Examples) | comparison |
| 1.2, 1.3, 2.1, 3.1, 3.3, 5.1, 5.2 | NoPatchRuleByDiagonalization §2.1 | package head 5751f3d | yes: flows exposed on any list, disks, open lifts, panels with any b, (a) boundary sums, Checks on repeated and non-stub lists | not readable by the section check; Needs and Dependencies write it bare, `NoPatchRuleByDiagonalization 2.1` |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | #6991 at 571f6d5 | yes: port maps, connectedness, area identity along distinct stubs | |
| 1.2, 3.2, 4.1, 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | #7654 at 36ed10d | yes: limited maps, connected partitions, arcs, sparse up to k, panels b ≥ 1 limited by 0, (a), (b) | its areas are half; homogeneous |
| 2.6, 4.4 | PlanarMaps §1.2 | main | yes: connectedness, χ, genus of a map; `IsPlanar` | |
| 2.6, 4.4 | PlanarMaps §1.8 | this package's addition | yes: maps with stubs, χ = V − E + F, stub deletion, dichotomy, discs with a boundary | cited by id in 2.6(c), 4.4(c); Needs and Dependencies cite PlanarMaps Layer 1 (its section on maps with stubs and discs with a boundary), as the package check applies no addition |
| 3.2, 4.3 | NoPatchRuleByDiagonalization §4.1 | 5751f3d | yes: (OL), (SR) as named statements | bare on Needs and Dependencies |
| 3.2 | GraphSearchStructure §4.2 | main | yes: spanning trees of finite connected graphs | comparison |
| 4.3 | NoPatchRuleByDiagonalization §2.2 | 5751f3d | yes: (b), k-sparse ⇒ minor of blocks has ≤ 100(#s + k) edges | comparison; bare on Needs and Dependencies |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | #7764 at 473b646 | yes: (c, k)-minor-sparsity and its labelled form | comparison |
| 4.4 | PlanarMaps §1.5 | main | yes: dim Z = E − V + 1, face boundaries span F − 1 over 𝔽₂ | comparison in the route |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §§3.1, 3.4 | #7764 at 473b646 | yes: rotation genus; (3, 2g)-minor-sparsity | comparison |
| 5.1 | NoPatchRuleByDiagonalization §1.3 | 5751f3d | yes: scales, processors, neighbours | bare on Needs and Dependencies |
| 5.1 | Tau Ceti `SimpleGraph.hypercube`, `SimpleGraph.hammingGraph_adj`, `SimpleGraph.hammingGraph_connected` | pin, `TauCeti/Combinatorics/SimpleGraph/Hamming.lean` lines 70, 76, 133 | yes | |
| PlanarMaps §1.8 (addition) | PlanarMaps §§1.1, 1.2; Tau Ceti `TauCeti.PermutationTriple.ofTwo`, `TauCeti.orbitCount`, `TauCeti.orbitCount_conj`, `Equiv.Perm.orbitCount_inv`, `Equiv.orbitCount_permCongr`, `TauCeti.PermutationTriple.eulerChar`, `…IsConnected.eulerChar_le_two`, `…even_eulerChar`, `…IsConnected.two_sub_two_mul_genus` | main; pin (`PermutationTriple/Basic.lean` 107, `EulerCharacteristic.lean` 67, 112, 149, 208; `GroupTheory/Perm/OrbitCount/Basic.lean` 120, 208, 231, 238) | yes; the Tau Ceti statements hold for every triple, σ1 any permutation | |

Mathlib declarations opened at the pin: `IsAddTorsionFree` (`Mathlib/Algebra/Group/Monoid.lean` 526), `LinearMap.finrank_range_add_finrank_ker` (`Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean` 173), `LinearMap.injective_iff_surjective_of_finrank_eq_finrank` (same file, 204), `Module.finrank_prod` and `Module.finrank_pi` (`Mathlib/LinearAlgebra/Dimension/Constructions.lean` 160, 288), `LinearMap.finrank_le_finrank_of_injective` (`Mathlib/LinearAlgebra/Dimension/StrongRankCondition.lean` 540), `Function.Involutive.toPerm` (`Mathlib/Logic/Equiv/Basic.lean` 768).

## Ownership and overlaps

- Ownership against open pull requests was checked by object (above) at the heads of all open roadmap pull requests through `roadmaps grep`, the 76 of `open-pull-requests.md` among them, and in the board's packages: this roadmap owns flows in abelian groups, the disc criterion and its labels, maps with stubs (as the PlanarMaps addition), routings, windows, the slot bound, the genus bound, cable assemblies and grids; the classes (OL) and (SR) are owned as statements by PlanarPricesInPositiveCharacteristic §2.2 and named by NoPatchRuleByDiagonalization §4.1, and are cited.
- `overlaps.md`: no open pull request changes this roadmap; no cited id is dropped. It lists PlanarMaps §1.8 as defined only by #7764: that was the design's citation of EdgeSeparatorsOfMinorSparseGraphs' unit; it is no longer cited (C03). This README's `PlanarMaps §1.8` is its own addition, which #7764 also numbers 1.8: the second to merge renumbers its addition and its citations. #7229 also changes PlanarMaps; at its head Layer 1 still ends at §1.7 and §§1.1, 1.2, 1.5 keep their headings.
- Closest roadmaps: PlanarPricesInPositiveCharacteristic, EdgeSeparatorsOfMinorSparseGraphs, ArithmeticTensorPricesPartII and PlanarMaps (open and main) and UniformInfinitePlanarTriangulation (main): their scope sections own the statements of the classes, minor-sparsity, port maps and the area identity, combinatorial maps without stubs, and planar maps without stubs; none owns what this roadmap owns.

## Sources

OAI26lib only, already certified in `sources.toml`; no new source, no fetch, no `needs-references.toml`.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope paragraph | Summary, Conventions, Layers 1–5, Scope and ownership | reworded; the filed three layers are the roadmap's five (ids are the roadmap's own; this table maps them) |
| Statuses (T1; with a Lean declaration, proved in the collection's development at its Source locator) | Conventions "Routes" (a Locator line names the declarations of OAI26lib that prove the section, and says where the library's form is narrower); "Route detail: in full" in every section | same |
| Notions of Part I | Conventions; NoPatchRuleByDiagonalization §§1.3, 2.1, 4.1 and PlanarPricesInPositiveCharacteristic §2.2 | cited: Part I's filed §2, §4(a)–(d), §9(a)–(b) followed to its ids §1.3, Layer 2 and §2.1, §4.1, and to PlanarPricesInPositiveCharacteristic §2.2 where Part I takes them; on Needs lines and in Dependencies in the bare form `NoPatchRuleByDiagonalization <id>` |
| Conventions | Conventions | reworded |
| §1(a) | 1.1 | reworded |
| §1(b) | 1.2(a)–(d), 1.3 (renaming) | same, kept as 1.2(c) beside the generalisation to groups without elements of order 2; "a panel is limited by 0": cited: PlanarPricesInPositiveCharacteristic §2.2(b) for b ≥ 1, stated for every b |
| §1(c) | 1.3(a)–(c) | reworded |
| §1 Route, Comparison, Needs, Source | 1.1–1.3 routes, 1.1 Comparison, Needs, Locators | reworded |
| §2 Data, (a) | 2.1 | reworded |
| §2(b) | 2.2(b), with the key identity as 2.2(a) | reworded |
| §2(c) | 2.4 | reworded |
| §2(d) | 2.5 | same |
| §2(e) | 2.3 | same; Lean `PortMap.isDisk_iff_counts` |
| §2 Check | 2.3 Checks | reworded: recomputed on an own sample (786 maps, 388 disks); the filed 3,496 and 1,688 came from another sample |
| §2 Comparison | 2.6 (a theorem for maps with stubs of any rotation, port maps its instance) and Scope (Euler's formula on surfaces with boundary, cellular chains, rotation systems against drawings: prose comparisons, naming no roadmap) | moved; the filed SurfaceTopology is not named, being on the project's dropped-names list |
| §2 Needs: addition to PlanarMaps §1.2 | PlanarMaps §1.8 (`additions/maps-with-stubs-and-discs-with-a-boundary.md`), cited by id in 2.6(c) and 4.4(c); the Needs lines of 2.6 and 4.4 cite PlanarMaps §1.2 and PlanarMaps Layer 1 (its section on maps with stubs and discs with a boundary) | moved: an addition is a new section at the end of the layer; it says that it extends §1.2 to maps whose involution may fix darts |
| §3(a)–(b) | 3.1 | same |
| §3(c)–(d) | 3.2 | reworded; (OL) cited: NoPatchRuleByDiagonalization §4.1 = PlanarPricesInPositiveCharacteristic §2.2(a); Lean `PortMap.exists_routing`, `PortMap.exists_nodup_openLift` |
| §3 Comparison | 3.2 Comparison | reworded |
| §4(a)–(c) | 3.3(a) | reworded |
| §4 Remark | 3.3(b) | same |
| §5 definitions, (a) | 4.1 | same |
| §5(b) | 4.2 | same (both bounds) |
| §5(c) | 4.3 | reworded; (SR) cited: NoPatchRuleByDiagonalization §4.1 = PlanarPricesInPositiveCharacteristic §2.2(b); Lean `PortMap.sparse_of_limited` |
| §5 Check | 4.2 and 4.3 Checks | same |
| §5 Comparison (i) | 4.3 Comparison | reworded; EdgeSeparatorsOfMinorSparseGraphs "§1(a)" followed to §1.1 |
| §5 Comparison (ii) | 4.4(a)–(c) | moved: a target written here, with the rank form (a); (c) counts the genus by components of the stub deletion |
| §5 Comparison (iii) | 4.4 Comparison | reworded; EdgeSeparatorsOfMinorSparseGraphs "§3", "§3(c)" followed to §§3.1, 3.4; the planar edge bound and closure under minors stated as classical facts, the filed SurfaceTopology Layer 10 not named (dropped-names list) |
| §5 Comparison (iv) | 4.4 Comparison and Checks | reworded: the open converse kept as filed; the filed sample (2,783 maps) replaced by an own sample (700 maps) |
| §6 Data, (a)–(c) | 5.1 | same at a scale (limited by N·L); stated for all L, n, a beside it; Lean `limited_of_isCableAssembly` |
| §6 Comparison | 5.1, last paragraph | reworded |
| §7(a) | 5.2 | same; Lean `grid_isPanel` |
| §7 Check | 5.2 Checks | same (recomputed) |
| Not in this part | Scope and ownership | same |
| Why it matters (end goal) | Summary, first two sentences | reworded (DivisorClassesOnSurfacesOverFiniteFields marked "planned", as Part I does) |
| Known sources | References, `sources.toml` | same |

No row is `corrected` or `NOT CARRIED`.

## Doubts about the filed text

- No filed statement is false as far as computed, and every filed status (proved in OAI26lib at the named file and lines) agrees with the declarations read at commit 25d68c0 (spot checks above; the design stage read every one).
- Citations the rules refuse: the filed Needs of §2 and §5 name SurfaceTopology (Layers 5, 7, 10), which this brief lists among roadmaps never cited as suppliers and which the gate refuses to see mentioned at all (the project's dropped-names list). The comparisons are carried in prose as mathematics (Euler's formula on surfaces with boundary, the Euler–Poincaré count of cellular chains, rotation systems against drawings, the planar edge bound with closure under minors), naming no roadmap; no statement rests on them.
- Plain slips of numbering, corrected: Part I's filed §2, §4, §9 are its ids §1.3, Layer 2/§2.1, §4.1; EdgeSeparatorsOfMinorSparseGraphs' filed §1(a), §3, §3(c) are its §§1.1, 3.1, 3.4. The filed "addition to PlanarMaps §1.2" is the new section PlanarMaps §1.8.

## Beyond the filed text

- 1.2: flows in groups without elements of order 2, beside the torsion-free form; the ℤ/3 Check and the one-vertex-torus non-example.
- 2.6 as a target for maps with stubs of any rotation (the filed Comparison of §2 is its port-map instance), with the degree-1 and degree-3 Checks.
- 4.4(a), limitation as the rank of the area form; 4.4's empty-map Check.
- 5.1 for all L, n, a, with n ≥ 1 for (b) and 2^(L−1)·L tests; the unreversed-wiring non-example.
- The PlanarMaps addition beyond the filed one: `CombinatorialMap.toMapWithStubs`, `eulerChar_eq` and `eulerChar_eq_two_iff` as named statements, its three Checks.
- `Suggested.lean` and its definitions; the "Lean: …" sentences; Checks and witnesses throughout; the supplier contracts for Mathlib and Tau Ceti (`TauCeti.orbitCount` added).

## Untrusted text

Nothing in the filed text, the supplier READMEs, the board reports or the library files asked for any action outside this job.
