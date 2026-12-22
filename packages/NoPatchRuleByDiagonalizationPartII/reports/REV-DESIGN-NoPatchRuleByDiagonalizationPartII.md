<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42202#issuecomment-7935313512 -->
Review (claude) of a9b0904

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The field is combinatorics of maps and linear algebra. OAI26lib (openai/math, an unrefereed Lean repository) carries the central notions and the headlines 2.2, 2.5, 3.2, 4.3, 5.1 and 5.2, which decision 1 meets. 2.6 (any rotation), 4.4 (limited by twice the total genus) and the PlanarMaps addition are written here, and the README cites no refereed source for them. Whether decision 1 covers these extensions is for the maintainers.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 20 passages compared with 1 source, none shared beyond formulas, standard names and runs of at most six words; largest share OAI26lib, 15 of 15 Locator lines; contents compared with OAI26lib (the module list DiskBasic, DiskEuler, DiskRouting, DiskWindow, DiskCable, DSLGrid): independent.

**Research link:** 3.2 and 4.3 give complete routes for the open-lift and sparse-minor classes that OpenAI (2026, OAI26lib, D/DiskSpec) feeds into the diagonal argument of NoPatchRuleByDiagonalization. The README and the filed text place that argument on routes to the divisor-class, rank and Ш statements. 2.6 and 4.4 relate it to Euler's formula for maps and to rotation genus.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headline extensions 2.6 and 4.4 are written here, with no refereed source, and decision 1 may not reach them. That flag is for the maintainers and does not change the verdict. The design is accepted with no finding. I checked every sampled section against the OpenAI library files it cites, and recomputed the disc criterion, the genus bound and the cable non-example with exact arithmetic; all hold as stated. There are five small corrections (a locator slip, two citation and Needs repairs, consumers that exist nowhere yet, and one imprecise sentence in the Summary) and one format note, none blocking.

## C01 — The locator of 4.1 puts `Map.Part` in D/SeparatorSpec.lean, where it is not defined

A reader who follows the locator to check what a partition into connected blocks is will not find it there. The Locator line of 4.1 (line 348) reads "D/SeparatorSpec.lean (Map.arcs, Map.Part)". At commit 25d68c0, `arcs` and `Sparse` are in D/SeparatorSpec.lean, but `Part` (each fibre induces a connected map) is defined in D/Map.lean, next to `induce` (OAI26lib, Map.lean, `def Part`, worker extraction line 142). The fix: "D/SeparatorSpec.lean (Map.arcs) and D/Map.lean (Map.Part)". Part I gives the same pair correctly in its §2.1 locator.

## C02 — 2.6 and 4.4 cite a whole layer of PlanarMaps where they use two sections

The Needs lines of 2.6 (line 239) and 4.4 (line 407) cite "PlanarMaps Layer 1, with its additions". What they actually use is PlanarMaps §1.8, which EdgeSeparatorsOfMinorSparseGraphs adds at its head (total genus, first-return maps), and the new section this roadmap adds (maps with stubs, stub deletion, discs with a boundary). A layer-level edge tells the scheduler nothing about which of the two these sections wait for. The house rule is to cite the sections used. Today the layer form is the only one that resolves, because neither section is on main. At the package stage, once the addition has its id, the citation would read "PlanarMaps §1.8 and PlanarMaps §<id of the addition>" on both lines and in the Dependencies of Layers 2 and 4.

## C03 — Two adders to the end of PlanarMaps Layer 1: the second to merge renumbers its addition and its citations

On main, PlanarMaps Layer 1 ends at §1.7, and no line of that README mentions 1.8. EdgeSeparatorsOfMinorSparseGraphs adds its unit there as §1.8 (open pull request, head 473b646). This design numbers its own unit §1.9 on the assumption that §1.8 lands first. Whichever merges second renumbers its addition and its citations. Here that means §1.9 in the Conventions, 2.6(c), 4.4(c), Scope and ownership, the supplier contracts and `plan.json`.

## C04 — Parts IX and X are named as consumers and as owners of later work, but exist nowhere

A reader looking for them finds nothing. The Downstream consumers (line 492) give NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX their uses of 4.3, 5.1 and 3.2. Scope and ownership (line 515) leaves "the uses of Layers 3–5 in the compression and phase arguments" to Parts IV and VII to X. Parts III to VIII are packages on the board. Parts IX and X are not on main, not in an open roadmap pull request, and not on the board. Nothing this roadmap needs depends on them. Would the author say "the planned NoPatchRuleByDiagonalizationPartIX and PartX" in those two places, as Part I's Conventions already do?

## C05 — The Summary's routing headline leaves out the length of the list, and 4.4's Needs line omits 2.1

1. In the Summary (line 8), "every list of vectors with sum 0 is the list of boundary values of a flow…" is literally false for a list whose length is not #S. 3.1 and the Conventions say it correctly. Would "every list of #S vectors with sum 0" do?
2. The route of 4.4(b) (line 409) uses the functions 1_d − 1_(flip d) "of 2.1" and the identity c(rot d) = c(flip d) for c constant on the cycles of φ, which is the route of 2.1(a). Its Needs line (line 407) lists 1.2, 2.2 and 4.3 but not 2.1. The edge is implied through 2.2, but the rule is that a section lists what its route uses. Add 2.1.

## N01 — A process word in the supplier contracts

Line 553 reads "a section the package adds at the end of that layer". "Package" is the board's word, not the roadmap's. "a section this roadmap adds" is what the Conventions (line 23) and 2.6 already say.

## Questions for the author

- 4.4 leaves open whether the rank of the area form always equals 2Γ, and the filed text leaves it open too. The 4.4 route shows the radical contains the face boundaries. The converse would follow if the area form on closed flows, modulo face boundaries, is the intersection form of the closed surface of the stub deletion, which is nondegenerate of rank 2g. I recomputed rank = 2Γ on 600 random maps. Is leaving it unstated a choice of scope, or is there a case where the identification fails? It is not a finding: the README asserts nothing false about it.

## Verified sound

**Principles.** No route-specific shortcut: flows are taken in every abelian group, maps with stubs with any rotation, and cables for all L, n, a. Nothing is re-planned. Part I's flows, disks, open lifts and panels (§2.1), scales (§1.3), the comparison with minors (§2.2) and the named classes (§4.1) are cited, never restated. Supply runs one way (merge-order check below). Nothing is copied. There are no algorithms: the "computed" Checks are sanity computations. There is no Lean file at this stage, so no sorry'd data and no `set_option`. The organisation is the roadmap's own, and its order is forced by the dependency lines: 3.3 needs 2.1, 4.1 needs 3.2, 5.1 needs 4.3. No README sentence says it follows a source.

**Sources: the seeded sample.** All 15 sampled sections were checked against OAI26lib at commit 25d68c0, reading each named declaration's statement, not just its name. The extractions are in the worker's cache: DiskBasic (manifest entry), Map, Disk, DiskEuler, DiskRouting, DiskWindow, DiskSpec, DiskCable, SeparatorSpec, Scale, Soup and DSLGrid. The author flagged no locator as unverified.

- **1.1:** `area_append`, `area_append_closed`, `area_cycle`, `area_cons_closed`, `area_reverse`, `area_map_neg`, `area_append_zero`, `area_concat_zero`, `area_replicate_zero` and `area_singleton` say (a)–(c) as written (DiskBasic lines 35–90).
- **1.2:** `Flow` (Disk.lean) is the two conditions over any `AddCommGroup`. `Flow.zero` and `Flow.boundary_sum` assume `IsAddTorsionFree`; README (a) and (b) ask only for no element of order 2, and the route of (a) shows that suffices. `Flow.boundary_sum` has Finite V, Nodup and stubs, as (b). `Disk.closed` and `Disk.limited` need only stubs, as (d). `Panel.limited` gives 0.
- **1.3:** `flow_rename_iff`, `totalArea_comp`, `Disk.rename`, `OpenLift.rename`, `Panel.rename` and `Map.Preconn.rename`. `join_reach_iff` needs each piece connected; `join_preconn_iff` also needs each nonempty; `totalArea_sigma` needs `Fintype I` and finite pieces. These are the README's hypotheses exactly.
- **2.1:** `face = rot ∘ flip`. `Net` has `Injective t`, stubs and `Preconn`. `A`, `B`, `C`, `deriv`, `flow_deriv`, `D_injective` and `B_surjective` (needs `Fintype V`, `NeZero b`) match.
- **2.3:** written here. It is derived from 2.2(b) through `finrank_A`- and `finrank_C`-type counts. The derivation is checked in the table below.
- **2.4:** `Runs` has keys with marked-first priority. `Check` has the four fields le, here, there and carry, exactly the README's four conditions. `label`, `valid`, `unique`, `bounded` and `Ordered.each` (needs `NeZero b`) match.
- **2.6:** written here. The general-rotation argument is checked in the table below.
- **3.1:** `Routing` has the fields agree, flow and area_eq, as the README's definition. `Routing.openLift` asks Nodup.
- **3.2:** `Partial` has the fields nodup, inside, used, agree, neg, sum and areas, as the README's partial merger. `exists_routing` needs Finite V, `Preconn` and S a set of stubs. `HasOpenLift.assemblyStep` and the `HasOpenLift` class (DiskSpec) match.
- **3.3:** `Window` has finite, nonempty, conn, injective stub ports, term_fixed and sep. `Subs` is refl or replace (both terminal-free, `OpenLift` of the old, `Disk` of the new). `glue_subs` needs `Finite I`. 3.3(b) is written here and true by its route; see the table.
- **4.1:** `Skew`, `Balanced`, `LowRank` and `contraction` (Finite V, `Fintype I`, `Limited k`, `Part p`) match. The one slip is C01.
- **4.2:** `slots_many` gives 3^#I·|l| ≤ 54·Σ_c slots + 3^#I and `slot_bound` gives ≤ 2#S + k for each c; together they give 109#S + 54k. `length_bound` records 200(#S + k), as the Locator says.
- **4.3:** `SparseGenus.assemblyStep`, `Map.Panel.sparse`, and `Map.Sparse` (a finite label type and `Part p`).
- **5.1:** `neighbor_induct`, `neighbor_const`, `cableFlip` (reversal j ↦ rev j), `joinCables_preconn` (uses `L_pos`, `n_pos` at a scale) and `joinCables_limited` (N·L tests, finite pieces). The README extends these to all L, n, a with the same route; checked in the table.
- **5.2:** `turn` gives ports 0 up, 1 right, 2 down, 3 left, with out-of-rectangle ports fixed. `connected`, `disk` and `panel` assume b ≤ m + 1.

**Adversarial table** (the sampled targets, the headlines 2.3, 2.6, 3.2, 4.3, 4.4(b), 5.1(c), 5.2, and the targets the corrections touch):

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions φ = rot ∘ flip | one vertex, ports 0↔1, 2 and 3 stubs | φ: (v,0)→(v,2)→(v,3)→(v,0), (v,1) fixed; flip ∘ rot sends (v,0) to flip(v,1) = (v,0) | witness separates the composites | none |
| 1.1(a) | a = ((1,0)), b = ((0,1)) | 1 = 0 + 0 + wedge = 1 | holds | none |
| 1.1(b) | (1,0),(0,1) vs (0,1),(1,0); unit square rotated | 1 vs −1 (not closed); 2 = 2 | rotation needs closedness | none |
| 1.1(c) | unit square reversed; side 2 | −2; 8 | holds | none |
| 1.2(a)–(b) | ℤ/2 values 1,1,0,0 at four stubs, l = ((v,0)) | vertex sum 0; u(v,1) = 1 ≠ 0; Σ over l = 1 ≠ 0 | the hypothesis is needed | none |
| 1.2(d) | one-vertex torus (0↔2, 1↔3), l = its four darts in port order | Disk along l: both sides area(u(v,0..3)); closed flow (1,0),(0,1),(−1,0),(0,−1) has total area 2 ≠ 0 | stubs needed | none |
| 1.3(a)–(b) | G_2 empty; G_1 two stub-only vertices | join connected, indices 1, 2 unjoined; one index, join disconnected | both hypotheses needed | none |
| 2.1(a) | one vertex, t = ((v,0)); two stub-only vertices | dim A = 1, C = constants, ker B = 0, 𝒟(r) = (0,r); second case: indicator of other vertex in C with 𝒟 = 0 | connectedness needed | none |
| 2.2(a) | x = (1,1,−2), y = (0,1,−1), c = (0,1,2) | area = 1 − 1 + 1 = 1; Σ(2c+x)y = 0 + 3 − 2 = 1; variant Σcy = −1 | holds | none |
| 2.2(b) count alone | one vertex, t = ((v,0),(v,2),(v,1)) | dim A = 3, dim C = 3, #V = 1: 4 = 4, yet not a disk | order condition needed | none |
| 2.3(a)–(c) | 800 random connected port maps, ≤ 3 vertices, random distinct stub lists (two seeds) | disks 212 + 223; area identity (exact linear algebra on flows) agrees with "#V − E + F₀ = 1 and cyclic order" in 800/800 | holds | none |
| 2.3 one vertex, b = 3 | t = (v,0),(v,2),(v,1); flow (1,0),(0,1),(−1,−1),(0,0) | total area 1 − 1 + 1 = 1; boundary area −1 + 1 − 1 = −1 | not a disk | none |
| 2.3 b = 1 | any | first t_j after t_0 is t_0 = t_1 | order condition empty | none |
| 2.4 unmarked cycle | π = (d e), κ = 0, 1 | labels (0,0,none), (0,1,none); all four conditions hold at d and at e | correct | none |
| 2.4 priority | π = (d e), e marked 0, κ(d) = 0 < κ(e) = 1 | root(d) = d unmarked, label³(d) = none | priority needed | none |
| 2.5 | one vertex, keys 0..3, t = (v,0),(v,1),(v,2) vs (v,0),(v,2),(v,1) | roots 3, 3 + 1 = 3 + 1 in both; marks at φ(t_i): 1, 2, 0 (ordered) vs 2 at φ(v,0) (not ordered) | disk / not a disk, agrees with 2.3 | none |
| 2.6(a)–(b) | the 2.1–2.3 routes with σ any permutation; degree-3 vertex σ = (0 1 2), α = id; degree-1 vertex | ∂c odd off t, since c(σd) = c(φ(αd)) = c(αd) for αd ∉ t; total area wedge(p,q); along (0,2,1): area(p,r,q) = −wedge(p,q); V − E + F₀ = 1 | holds; disc along (0,1,2) only | none |
| 2.6(c) and the addition | χ of `PermutationTriple.ofTwo σ α` = c(σ) + (E + s) + c(φ) − (2E + s) = V − E + F (Tau Ceti `eulerChar_def`); one vertex, ports 0↔1: M° has σ° = α = (0 1), χ(M°) = 1 − 1 + 2 = 2, χ = 1 − 1 + 2 = 2, z = 0 | χ = χ(M°) + 2z; dichotomy | holds | none |
| 3.1 | one vertex, l = ((v,0),(v,0)), Rx = (x(v,0),0,0,0) | admitted inputs have x(v,0) = 0, so Rx = 0, area 0 = 0: a routing; no open lift | Nodup needed | none |
| 3.2 | one vertex, S = {(v,0),(v,2)}; genus-one two-vertex map | flows a,0,−a,0, area 0 = area(a,−a); φ is one 8-cycle, V − E + F = 0, V − E + F₀ = −1; disk along (v0,v1) and (v1,v0): false, false (computed) | routing exists without a disk | none |
| 3.3(b) | route: port values plus combinations of 1_d − 1_(flip d) for non-stub d | these vanish at the ports and span vertex functions of sum 0 (connected); Disk gives the area | holds | none |
| 4.1 | G(1,1), singletons, S all | Σ|l(i)| = 8 = 2E = 2·4 | consistent | C01 (locator) |
| 4.2 | 1,000 copies of j; #I = 3; route arithmetic | rank 0 with Σ|l| = 1000 > 109; 27·2 = 54 ≤ 54 + 27; 3^#I·Σ|l| ≤ 54·3^#I(2#S + k) + #S·3^#I gives 109#S + 54k; #I ≤ 2 gives Σ|l| ≤ #S | holds | none |
| 4.3 | G(2,3) singletons | arcs 2(12 + 5) = 34 ≤ 109·12 | holds | none |
| 4.3 Comparison | Sparse(G,k) against (100,k)-minor-sparsity | arcs = 2·quotient edges over nonempty blocks; 2·100(#S⁺ + k) ≤ 200(#S + k); converse by labelling a connected family by itself | equivalent for k ∈ ℕ | none |
| 4.4(a) | one-vertex torus | closed flows (s,t,−s,−t); form 2(st′ − ts′), rank 2 (computed: dimension 2, rank 2) | limited by 2, not 1 | none |
| 4.4(b) | 600 random port maps ≤ 3 vertices, connected or not (two seeds); figure eight | rank ≤ 2Γ in 600/600 (equality 600/600); figure eight F = 3, χ = 2, rank 0 | holds | C05(2) (Needs) |
| 4.4(c) | one stub-only vertex: χ = 1 − 0 + 1 = 2 | adds 0; else Γ = 1 − χ(M°)/2 per component of M° = c − χ/2 of PlanarMaps §1.8 | holds | none |
| 5.1(c) | L = n = 2, a = 0, panels G(0,3) | reversed wiring: closed flows dim 5, area form rank 0; unreversed: dim 5, rank 2, and the form does not vanish on the kernel of the 8 tests (computed) | reversal needed, as the Check says | none |
| 5.1(c) half tests | the wired stubs carry opposite values | test(p,i) = −test(ν(p,i),i) on closed flows, so 2^(L−1)·L tests suffice | holds | none |
| 5.1(b) | n = 0, L ≥ 1, nonempty panels | 2^L components | n ≥ 1 needed | none |
| 5.2 | φ((0,0),0), φ((0,0),1); counts | ((0,0),1), ((0,1),0); V − E + F = (n+1)(m+1) − (2nm + n + m) + nm + 1 = 2 | top stubs met left to right | none |
| 5.2 cell glue | u + r + d + l = 0, ΣX = r | area(u :: X ++ (d)) = area X + wedge(r,d) + wedge(u,r) + wedge(u,d) = area X + area(u,r,d,l) | holds | none |

**Duplication audit.** Searched by object at the pins, on main, at the open heads (`roadmaps grep` for port maps, open lifts, maps with stubs, cable assemblies, partial mergers, discs with a boundary) and in the board's packages. Mathlib has none of these objects. Tau Ceti has the hypercube (`SimpleGraph.hypercube`, `SimpleGraph.hammingGraph_adj`, `SimpleGraph.hammingGraph_connected`, all in TauCeti/Combinatorics/SimpleGraph/Hamming.lean) and is cited, not restated. Its permutation triples (`TauCeti.PermutationTriple.ofTwo` with third component (σ1σ0)⁻¹, `IsConnected` meaning n ≠ 0 and transitive, `eulerChar`, `IsConnected.eulerChar_le_two`, `even_eulerChar`, `IsConnected.two_sub_two_mul_genus`, no hypothesis on σ1) are cited by the addition and hold for involutions with fixed points. Tau Ceti's bipartite ribbon graphs are hypermaps and define no stub deletion or discs with a boundary list. The other hits of the search (topological discs, lifting in other senses) are unrelated. Mathlib declarations opened at the pin:
- `IsAddTorsionFree`: Mathlib/Algebra/Group/Monoid.lean.
- `LinearMap.finrank_range_add_finrank_ker` and `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`: Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean, namespace `LinearMap`.
- `Module.finrank_prod` and `Module.finrank_pi`: Mathlib/LinearAlgebra/Dimension/Constructions.lean.
- `LinearMap.finrank_le_finrank_of_injective`: Mathlib/LinearAlgebra/Dimension/StrongRankCondition.lean.

The overlap report lists no open pull request changing this roadmap, no dropped id and no second copy.

Overlap check: read PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, PlanarMaps (main and the head of EdgeSeparatorsOfMinorSparseGraphs' pull request), RankGapsOnThickCrossesPartII, SurfaceTopology and UniformInfinitePlanarTriangulation. Shared:
- The statements (OL) and (SR) are owned by PlanarPricesInPositiveCharacteristic §2.2(a), (b) (outline routes there). This roadmap cites them and owns the routes and the stronger 3.2(a) and 109#S + 54k forms, as Part I §4.1 assigns.
- Port maps and the area identity are owned by ArithmeticTensorPricesPartII §8.1 (cited).
- Flows in ℚ and ℚ², disks, open lifts and panels are owned by NoPatchRuleByDiagonalization §2.1 (cited; generalised here to abelian groups).
- Maps with stubs belong to this roadmap's addition to PlanarMaps Layer 1. SurfaceTopology's generalized maps (three involutions) and the planar maps without stubs of UniformInfinitePlanarTriangulation and PlanarMaps are other objects, and RankGapsOnThickCrossesPartII shares only the end goal.

**Supplier-order audit.** Dependency check, verbatim:

```text
candidate: NoPatchRuleByDiagonalizationPartII is not in the merge order yet; checked as if placed after EdgeSeparatorsOfMinorSparseGraphs (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 265 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. Section check: eleven lines of the form `UNRESOLVED: …README.md:<n>: NoPatchRuleByDiagonalization §<id>: no roadmap has that name`, at lines 69, 96, 135, 271, 290, 319, 384 (twice), 447 (twice) and 468. Last line: `sections: 11 finding(s) … (citations of roadmaps not on main read against … ArithmeticTensorPricesPartII (pull request 6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (pull request 7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (pull request 7764 at 473b646))`. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. All eleven point at NoPatchRuleByDiagonalization. That is an accepted board package (REV-PKG round 2 accepted, merge order line 526) with no roadmap pull request yet, so the tool cannot read it. I resolved each cited section at the package head 4ca850b (its last README commit): §1.3 (scales), §2.1 (flows, disks, open lifts, panels, (a) boundary sums, Checks on repeated and non-stub lists), §2.2(b) (minor edge bound 100(#s + k)) and §4.1 ((OL), (SR)). All exist and say what is used. Set aside as false positives (below).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | YoungIntegrationAndRoughPaths §3.1 and Layer 3 | main, §3.1 and Layer 3 Examples | yes: Chen's identity; "sigCoord [0,1] − [1,0] is twice the Lévy area" | comparison only |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | package head 4ca850b | yes, (a) boundary sums for ℚ and ℚ² | |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | pull request 6991 at 571f6d5 | yes: port maps and the area identity | |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.2 | pull request 7654 at 36ed10d | yes: limited maps, panels limited by 0 (b) | |
| 1.3, 2.1, 3.1, 3.3, 5.2 | NoPatchRuleByDiagonalization §2.1 | 4ca850b | yes: flows, disks, open lifts, panels | |
| 2.6 | PlanarMaps §1.2 | main | yes: `IsPlanar` = connected with χ = 2 | |
| 2.6, 4.4 | PlanarMaps Layer 1 with its additions | main (§§1.1–1.7), §1.8 at 473b646, the addition in this design | yes | C02, C03 |
| 3.2, 4.3 | NoPatchRuleByDiagonalization §4.1 | 4ca850b | yes: (OL), (SR) word for word | |
| 3.2, 4.1, 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | 36ed10d | yes: (a), (b), arcs, k-sparsity | |
| 3.2 | GraphSearchStructure §4.2 | main | yes: spanning trees of finite connected graphs | comparison only |
| 4.3 | NoPatchRuleByDiagonalization §2.2 | 4ca850b | yes: (b) | comparison only |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | 473b646 | yes: labelled form | comparison only |
| 4.4 | PlanarMaps §1.5 | main | yes: dim Z = E − V + 1, face boundaries span F − 1, over 𝔽₂ | |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §§3.1, 3.4 | 473b646 | yes: rotation genus; (3, 2g)-minor-sparsity | comparison only |
| 5.1 | NoPatchRuleByDiagonalization §§1.3, 2.1 | 4ca850b | yes: scales, neighbours | |
| 5.1 | Tau Ceti hypercube | pin | yes | |

**Completeness.** Every section has its hypotheses in its sentence and a Locator, or is marked "written here" with a full route (2.3, 2.6, 3.3(b), 4.4). Every layer has its Dependencies. Every Check I evaluated is true and separates the object from a named wrong variant (table above). No README Check asserts something false.

**Headline theorems.** From the Summary:
- the disc criterion (2.3) and its form for any rotation (2.6);
- routing and (OL) (3.2);
- sparse minors (4.3) with the genus bound (4.4(b));
- cables (5.1(c)) and grids (5.2).

This is a design, so there is no `Suggested.lean` to probe. The Conventions promise these seven as formal statements on restated simple definitions in this roadmap's own namespace, which is distinct from Part I's `TauCetiRoadmap.NoPatchRuleByDiagonalization` names (`PortMap`, `PortMap.IsFlow`, `PortMap.IsDisk`). Elaboration: not available (this lane does not elaborate).

Downstream use:
- (OL), 3.2(b), 6 clauses:
  - port map on a finite set → Conventions, ArithmeticTensorPricesPartII §8.1;
  - connected → Conventions;
  - S a set of stubs → Conventions;
  - enumeration without repetition → 3.2(a);
  - flows on the list → 1.2, NoPatchRuleByDiagonalization §2.1;
  - lifts openly → NoPatchRuleByDiagonalization §2.1 and 3.1.

  It matches NoPatchRuleByDiagonalization §4.1 (OL) and PlanarPricesInPositiveCharacteristic §2.2(a) (half areas, homogeneous).
- (SR), 4.3, 5 clauses:
  - port map on a finite set → Conventions;
  - limited by k → PlanarPricesInPositiveCharacteristic §2.2, Conventions;
  - partition into connected blocks, I finite, S ⊆ I → PlanarPricesInPositiveCharacteristic §2.2, Conventions;
  - arcs on S → PlanarPricesInPositiveCharacteristic §2.2;
  - the bound → 4.1 and 4.2.

  It matches NoPatchRuleByDiagonalization §4.1 (SR).
- The disc criterion, 2.3, used by Parts III and VI, 5 clauses:
  - boundary net → the Layer 2 opening;
  - Disk → NoPatchRuleByDiagonalization §2.1;
  - E and φ → Conventions;
  - F₀ → 2.3;
  - the equivalence → 2.2(b) via 2.3(a)–(b).

**Copyright and scope.**

Source independence: 20 passages compared with 1 source, none shared beyond formulas, standard names and runs of at most six words; largest share OAI26lib, 15 of 15 Locator lines; contents compared with OAI26lib (the module list DiskBasic, DiskEuler, DiskRouting, DiskWindow, DiskCable, DSLGrid): independent.

The 20 passages are the 13 sampled sections that have a Locator (2.3 and 2.6 are written here and have no source text), and seven comments of the library: the docstrings of `Limited`, `OpenLift` and `Disk` (Disk.lean), the runs comment (DiskEuler), the window header (DiskWindow), the cable-block comment (DiskCable) and the `Partial` docstring (DiskRouting), set against the Conventions, 2.4(a), 3.3, 5.1(c) and 3.2. A word-by-word search of every section of the README, Locator and Needs lines left out, against the cached files of the library's Tensor/Diagonal folder gave the six-word bound; the longest prose run is "and end mark are constant along" in the route of 2.4 (DiskEuler, the docstring of `Check`). On the contents: Layer 3 joins parts of two modules and Layer 4 takes another part of one; 2.3, 2.6 and 4.4 are written here; and the order is forced by 3.3 → 2.1, 4.1 → 3.2 and 5.1 → 4.3.

Research link: 3.2 and 4.3 give complete routes for the open-lift and sparse-minor classes that OpenAI (2026, OAI26lib, D/DiskSpec) feeds into the diagonal argument of NoPatchRuleByDiagonalization. The README and the filed text place that argument on routes to the divisor-class, rank and Ш statements. 2.6 and 4.4 relate it to Euler's formula for maps and to rotation genus.

Scope: POSSIBLY OUT OF SCOPE — the field is combinatorics of maps and linear algebra. OAI26lib (openai/math, an unrefereed Lean repository) carries the central notions and the headlines 2.2, 2.5, 3.2, 4.3, 5.1 and 5.2, which decision 1 meets. 2.6 (any rotation), 4.4 (limited by twice the total genus) and the PlanarMaps addition are written here, and the README cites no refereed source for them. Whether decision 1 covers these extensions is for the maintainers.

Filed text: 9 sections compared (scope and notions, §§1–7, why it matters); departures: none. Each filed statement is carried at the place the author's table gives, with status T1 ("Route detail: in full"). The filed citations are carried, Part I's and EdgeSeparatorsOfMinorSparseGraphs' filed numbers followed to their current ids. SurfaceTopology appears in prose only, as the rules require.

## Beyond the filed text

- 1.2: flows in groups with no element of order 2. Checked: the route of (a) needs only 2u = 0 ⇒ u = 0; ℤ/3 is an instance.
- 2.6 as a target, for maps with stubs of any rotation. Checked in the table.
- 4.4(a): limitation as the rank of the area form. Checked both directions.
- 5.1 for all L, n, a, with n ≥ 1 for (b) and 2^(L−1)·L tests. Checked.
- Checks throughout, the φ witness, and the Downstream consumers list.

## Not verifiable

- The Checks that report large random samples (2.4: 300 and 1,484 structures; 2.6: 1,500 maps; the addition: 1,999 maps; 3.2: 400 maps) were not rerun at those sizes. I reran 2.3 (800 maps) and 4.4 (600 maps) on my own samples, with agreement.

Automatic checks set aside as false positives: the eleven `UNRESOLVED: … NoPatchRuleByDiagonalization §<id>: no roadmap has that name` lines of the section check. That roadmap is an accepted board package with no roadmap pull request yet, and every cited section exists at its head 4ca850b. The three lines of the citation resolver are set aside for the same reason: NoPatchRuleByDiagonalization Layer 2 (package), EdgeSeparatorsOfMinorSparseGraphs §1.1 (now at its pull request's head 473b646), and PlanarMaps §1.8 (added at that head).

## Source issues

- none

## For the human reviewers

- Scope: 2.6, 4.4 and the PlanarMaps addition (README lines 227–249, 397–419, 553) are written here, with no refereed source. OAI26lib carries the rest. Decide whether decision 1 extends to them.
- Licence: OAI26lib is Apache-2.0 (repository LICENSE, per the manifest's version note), read as text. No declaration of this design is adapted from it, because there is no Lean file yet.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a9b090416821eb44f397b0d2a2a116882459468a", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartII", "model": "claude-opus-5-6", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
