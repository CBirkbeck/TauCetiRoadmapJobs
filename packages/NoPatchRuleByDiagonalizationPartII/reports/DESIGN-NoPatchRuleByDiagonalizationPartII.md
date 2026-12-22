# DESIGN-NoPatchRuleByDiagonalizationPartII: report

## What the design covers

The design (`packages/NoPatchRuleByDiagonalizationPartII/design/README.md`, `design/plan.json`) is the second part of NoPatchRuleByDiagonalization. It states the disc theory of port maps with complete routes and closes the two classes (OL) and (SR) that Part I names in its §4.1 (which are PlanarPricesInPositiveCharacteristic §2.2(a) and (b), stated there with outline routes). Five layers, 18 sections:

- **Layer 1, signed areas, flows and joins.** 1.1 the area calculus of lists in ℚ²; 1.2 flows with boundary a list in any abelian group, vanishing at stubs and boundary sums for groups without elements of order 2 (the filed torsion-free form kept as its instance), disks to closed disks and limited maps; 1.3 renaming and joins with their connectivity and additivity of total areas.
- **Layer 2, the disc criterion.** 2.1 the spaces A, B, C and the map 𝒟; 2.2 the key identity and the criterion (integrability and dimension forms); 2.3 the criterion in counts (#V − E + F₀ = 1 and the cyclic order of the boundary along φ); 2.4 run structures and labels with unique local checks; 2.5 the criterion by labels; 2.6 the criterion for maps with stubs of any rotation, identified with discs with a boundary (the filed Comparison of §2).
- **Layer 3, routing and substitution.** 3.1 routings give open lifts; 3.2 the routing theorem by partial mergers and the class (OL); 3.3 windows and substitution in panels, with the remark that a disc window lifts openly.
- **Layer 4, sparse minors.** 4.1 families of lists of low rank and contraction; 4.2 the slot bound 109·#S + 54k ≤ 200(#S + k); 4.3 the class (SR) and the comparison with (100, k)-minor-sparsity; 4.4 limitation by the rank of the area form and by twice the total genus, with the classical comparison through rotation genus.
- **Layer 5, cable assemblies and grids.** 5.1 constancy on the hypercube, connectedness and limitation of cable assemblies; 5.2 grids are panels.

A planned addition to PlanarMaps (maps with stubs, their Euler characteristic and stub deletion, discs with a boundary) is written in full in the README's Exact supplier contracts as PlanarMaps §1.9, at the end of PlanarMaps Layer 1, and recorded as the gap `maps-with-stubs-and-discs-with-a-boundary` in plan.json.

The Summary names the end goal as filed ("Why it matters"): the two statements of DivisorClassesOnSurfacesOverFiniteFields and those of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through the failure of the patch rule (NoPatchRuleByDiagonalization) modulo a prime via PlanarPricesInPositiveCharacteristic and dyadically via ArithmeticTensorProductFormula.

## Decisions

1. **Layers by mathematics.** The filed text has three layers (§1; §§2–4; §§5–7). The design splits by what each block needs: Layer 2 (criterion, labels) is independent of routing; routing and substitution (Layer 3) need only Layer 1 and 2.1; sparse minors (Layer 4) need routing; cables and grids (Layer 5) are the families the later parts use. The ids are the design's own; the correspondence is the table under "Filed text".
2. **Generality (triage G1–G3, G6).** 2.6 states the criterion for every finite connected map with stubs of any rotation, beside the filed four-port statements (2.1–2.3), which are its instance σ = rot. 1.2 states the vanishing and the boundary sums for groups without elements of order 2, beside the filed torsion-free form (1.2(c)). 5.1 is stated for all L, n, a ∈ ℕ ((b) needs n ≥ 1; a Check shows that n = 0 disconnects), with the scale of Part I as the filed instance N·L; it also records that one test per cable suffices (2^(L−1)·L), since the two ends' tests are opposite on closed flows (computed). 4.2 and 4.3 state both 109·#S + 54k and the filed 200(#S + k).
3. **(OL) and (SR) are cited, their routes written (triage C3).** 3.2(b) and 4.3 say "this is the class (OL)/(SR) of NoPatchRuleByDiagonalization §4.1, which is PlanarPricesInPositiveCharacteristic §2.2(a)/(b); this section writes its complete route". "A panel is limited by 0" (PlanarPricesInPositiveCharacteristic §2.2(b), panels with b ≥ 1) is cited in 1.2(d), which states it for every b (Part I's panels).
4. **Hypercube connectivity from Tau Ceti (triage C6).** 5.1(a) is routed through `SimpleGraph.hammingGraph_connected` for `SimpleGraph.hypercube` (read at the pin, `TauCeti/Combinatorics/SimpleGraph/Hamming.lean` lines 64–70 and 133–138); the library's induction is mentioned in the route.
5. **The PlanarMaps addition is §1.9, not §1.8.** At its package head (dca424a, the head of its accepted package review), EdgeSeparatorsOfMinorSparseGraphs no longer has a §3.5: it moved the total genus of a map, first-return maps and edge deletion/contraction into its own addition to PlanarMaps, §1.8 "Deleting and contracting an edge" (its `additions.json`: supplier PlanarMaps, layer "Layer 1: combinatorial maps", id 1.8). EdgeSeparatorsOfMinorSparseGraphs precedes this roadmap in the merge order, so this roadmap's addition takes the next id, §1.9, and rests on §1.8 for first-return maps; 4.4(c) cites the total genus of PlanarMaps §1.8. The triage's "EdgeSeparatorsOfMinorSparseGraphs 3.5" is therefore not cited. No other package on the board plans a PlanarMaps addition (searched `*/additions.json` and the design plans), and PlanarMaps Layer 1 ends at §1.7 on main and at the head of open pull request #7229.
6. **Additions on Needs lines use the layer form** "PlanarMaps Layer 1, with its additions" (2.6, 4.4), as PlanarPricesInPositiveCharacteristic's accepted design did for its addition; the exact ids §1.8 and §1.9 appear in the statements, routes, Dependencies paragraphs, Scope and the contracts. The addition's own prerequisites are written as prose inside the contract (no `*Needs:*` marker there, which the tools would read as this roadmap's ids).
7. **SurfaceTopology is never a supplier.** It is on the brief's list of roadmaps never to cite as suppliers and is an open pull request (#271) outside the merge order. Its Layers 5 (item (vii)), 7 and 10 are named in prose comparisons only (2.6 is silent about it; Scope and 4.4's Comparison name them), with its Lean names unbackticked. Each claim was checked at #271's head: Layer 5's Natural intermediate result (vii) is Euler's formula for compact surfaces with boundary; its `CellularDrawings` ask an empty surface boundary (closed surfaces) for the rotation-system correspondence; Layer 7 holds the chain complex and Euler–Poincaré; Layer 10 holds `edge_bound_of_isPlanar` and `isPlanar_of_isMinor`.
8. **Comparisons on Needs lines.** As filed, the comparisons of 1.1 (YoungIntegrationAndRoughPaths §3.1 and Layer 3), 3.2 (GraphSearchStructure §4.2, and 2.3), 4.3 (NoPatchRuleByDiagonalization §2.2, EdgeSeparatorsOfMinorSparseGraphs §1.1) and 4.4 (PlanarMaps §1.5, EdgeSeparatorsOfMinorSparseGraphs §§3.1 and 3.4) are on the Needs lines; all are on main or earlier in the merge order. The 3.2 comparison's reference to 2.6 is prose only, so that (OL) is not scheduled behind the PlanarMaps addition.
9. **No Lean names of this roadmap are backticked**: the design has no Suggested.lean; the "Formal statements" convention says which headlines the companion file will state (2.3, 2.6, 3.2, 4.3, 4.4(b), 5.1(c), 5.2) and which simple definitions it restates. Proposed names are in plan.json only.

## Adversarial pass

Exact rational computations in the scratch directory (`check1.py`–`check7.py`, Python `fractions`, run with `-I`). "computed" in the README refers to these.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a) concatenation | 2,000 random pairs of lists of length ≤ 5, entries in [−4, 4]; a = ((1,0)), b = ((0,1)) | equality in 2,000/2,000; 1 = 0 + 0 + 1 | holds | Check "cross term" added |
| 1.1(b) rotation of closed lists | 2,000 random closed concatenations; (1,0),(0,1) not closed | 2,000/2,000; 1 vs −1 when not closed | closedness needed | non-example Check |
| 1.1(c) reversal, negation, zeros | 2,000 random lists each; unit square and square of side 2 | 2,000/2,000; −2; 8 | holds | none |
| 1.2(a)–(b) stubs, boundary sums | one vertex, four stubs, ℤ/2 values 1,1,0,0, l = ((v,0)); ℤ/3 | ℤ/2: u(v,1) = 1 ≠ 0, Σ_l = 1 ≠ 0; ℤ/3: 2a = 0 ⇒ a = 0 | hypothesis "no element of order 2" sharp; weaker than torsion-free | generalised (G2), filed form kept as (c) |
| 1.2(d) disk ⇒ closed disk | one-vertex torus (0↔2, 1↔3), l = its four darts | Disk along l: true; closed flow (1,0),(0,1),(−1,0),(0,−1): total area 2 ≠ 0 | "members of l are stubs" needed | non-example Check |
| 1.3(a)–(b) joins | G_2 empty; G_1 two isolated vertices; ψ = id | join connected / indices not joined; one index / join disconnected; stub stays stub | both hypotheses needed | Checks |
| 1.3(c) total area of joins | totalArea_sigma read at the pin (finite I, finite V_i) | finite sum regrouped | holds | none |
| 2.1(a) 𝒟 injective, B onto | one vertex t = ((v,0)); two vertices with only stubs | dims A = C = 1, ker B = 0; second: c = 1 on the other vertex has 𝒟c = (0,0); B(A) = span 1_v | connectivity needed | Checks |
| 2.2(a) key identity | 2,000 random open instances m ≤ 5; x = (1,1,−2), y = (0,1,−1), c = (0,1,2) | 2,000/2,000; 1 = 1, wrong variant Σ c_i y_i = −1 | holds; factor 2 and x_i term needed | Check |
| 2.2(b) dimension form alone | one vertex, t = (0,2,1) | dim C + #V = 3 + 1 = dim A + 1 = 4 but not a disk | follows-condition needed | Check |
| 2.3 criterion in counts | 1,500 random connected port maps ≤ 4 vertices, random distinct-stub lists | 690 disks; criterion agrees 1,500/1,500 | holds | Check (filed sample 3,496/1,688 not reproduced; own sample) |
| 2.3 one vertex, b = 3 | t = (0,2,1), flow (1,0),(0,1),(−1,−1),(0,0) | total area 1, boundary area −1 | not a disk, as filed | Check |
| 2.3 orders at one vertex | t = (0,1,2), (0), (2,3,0,1), (0,2,1,3) | disk T, T, T, F; criterion T, T, T, F | agree | none |
| 2.4 labels pass and are unique | 300 random run structures, ≤ 3 elements, M ≤ 4, b ≤ 2, brute force over all labellings | dist < M: 300; labels pass: 300; exactly one passing labelling: 300 | holds | Check |
| 2.4(c) each mark once | 20,000 random structures, 1,484 ordered with one mark 0 | 0 counterexamples | holds | Check |
| 2.4 priority of keys | π = (d e), e marked 0, κ(d) = 0 < κ(e) = 1 | root(d) = d, unmarked; label³(d) = none | priority needed | non-example Check |
| 2.4 unmarked cycle | π = (d e), keys 0, 1 | labels (0,0,none), (0,1,none); all four conditions hold at d and e | correct | Check |
| 2.5 criterion by labels | one vertex, t = (0,1,2) and (0,2,1), keys 0..3 | roots 3, 3 + 1 = 3 + 1 both; ordered: marks 1,2,0 vs mark 2 at φ(v,0) | disk / not disk, agrees with 2.3 | Checks |
| 2.6 maps with stubs of any rotation | 1,500 random connected maps with stubs, ≤ 9 darts, arbitrary σ | 1,214 disks; area identity ⟺ count+order ⟺ disc with boundary: 1,500/1,500 | holds | Check |
| 2.6 degree 3, degree 1 | σ = (0 1 2), α = id; D = {0} | areas wedge(p,q) vs −wedge(p,q); V − E + F₀ = 1 | disc / not disc in reversed order; degree 1 disc | Checks |
| §1.9 addition: χ = χ(M°) + 2z, face permutation of M°, dichotomy | 1,999 random connected maps with stubs ≤ 9 darts | 1,999/1,999 each | holds | Check in contract |
| §1.9 addition: figure-eight-with-stubs | one vertex, ports 0,1 paired, 2,3 stubs | χ = 1 − 1 + 2 = 2; M° = loop (σ° = α = (0 1)), χ(M°) = 1 − 1 + 2 = 2, z = 0 | holds | Check |
| Conventions: φ = rot ∘ flip | one vertex, ports 0,1 paired | φ: (v,0) ↦ (v,2) ↦ (v,3) ↦ (v,0), fixes (v,1); flip ∘ rot fixes (v,0) | witness distinguishes the two composites | witness in Conventions |
| 3.1 routing ⇒ open lift | one vertex, l = ((v,0),(v,0)), R x = (x(v,0),0,0,0) | R is a routing (only x(v,0) = 0 admitted, area 0 = 0), no open lift | duplicate-free needed | non-example Check |
| 3.2 routing construction | 400 random connected port maps ≤ 5 vertices, random S, 3 random input pairs each | list enumerates S without repetition; Rx flows; area identity: 400/400 | holds | Check |
| 3.2 genus one | v: (v,0),(v,1) stubs, (v,2)↔(w,0), (v,3)↔(w,2), (w,1)↔(w,3) | φ one 8-cycle: χ = 2 − 3 + 1 = 0; routing along ((v,0),(v,1)); V − E + F₀ = −1: not a disk | routing without disk | Check |
| 3.3(a) substitution | windows read at the pin (Window, Subs, glue_subs); terminal-free replacement | a window with terminal 0 replaced by one without loses terminal 0 | definition excludes it | Check |
| 3.3(b) disc window lifts openly | route via 1_d − 1_flip d (span of vertex functions of sum 0) and Disk | written here; one window with no ports, b = 0: zero flow | holds | Check |
| 4.1 contraction | grid G(1,1), singletons | Σ|l(i)| = 8 = arcs | consistent | Check |
| 4.2 slot bound | S empty; l(i) = 1,000 copies of j; #I = 3 | 0 ≤ 54k; rank 0 (areas of repeated vector vanish) with length 1,000 > 200; 27·2 = 54 ≤ 54 + 27 | duplicate-free needed | non-example Check; 109#S + 54k derived (54·(2#S + k) + #S) |
| 4.3 (SR) on grids | G(0,0), G(1,1), G(2,3), singletons | arcs 0, 8, 34 = 2(2nm + n + m) | within 109(n+1)(m+1) | Check |
| 4.4(a) Limited ⟺ rank ≤ k | one-vertex torus | form 2(st′ − ts′), rank 2: limited 2, not 1 (agrees with PlanarPricesInPositiveCharacteristic §2.2 Checks) | holds | Check |
| 4.4(b) limited by 2Γ | 800 random port maps ≤ 4 vertices, connected or not | rank ≤ 2Γ: 800/800; rank = 2Γ: 800/800 | holds; converse observed, not stated | Check; open question kept as filed |
| 4.4 figure eight | ports 0,1 and 2,3 paired | F = 3, χ = 2, Γ = 0; closed flows a,−a,c,−c have total area 0 | holds | Check |
| 5.1(c) cables | (L, n, a, rows) ∈ {(1,1,0,1), (1,2,0,1), (1,2,1,2), (2,1,0,1), (2,2,0,1), (2,1,1,2), (2,2,1,1)}, grid panels | reversed wiring: area vanishes on closed flows with the N·L tests: 7/7; with half the tests: 7/7 | holds; one test per cable suffices | strengthening added beside the filed bound |
| 5.1(c) without reversal | same, wiring j ↦ j | (2,2,0,1) and (2,2,1,1): rank 2 and not killed by the tests | reversal needed | non-example Check |
| 5.1(b) n = 0 | L ≥ 1, nonempty panels | 2^L components | n ≥ 1 needed | Check |
| 5.2 grids | n, m ≤ 2, every b ≤ m + 1; b = 3 reversed (G(2,2)) | identity holds in all cases; reversed fails | holds; order left to right (φ((0,0),0) = ((0,0),1), φ((0,0),1) = ((0,1),0)) | Checks |
| 5.2 counts | G(n, m) | V = (n+1)(m+1), E = 2nm + n + m, F = nm + 1, V − E + F = 2 | consistent with 2.3 | Check |

Context and generality (pass items 2, 3): every statement's hypotheses are in its sentence (V finite for sums and total areas; connectedness for 2.1–2.6, 3.2, 3.3; b ≥ 1 for boundary nets; duplicate-free lists of stubs where sums are taken). The general carriers admit: maps with stubs with a vertex of degree 1 or 3 (Checks), groups with odd torsion (ℤ/3), empty index sets in joins and n = 0 in cables (Checks). Definitions determine their object (item 5): φ is pinned against flip ∘ rot; the key identity against Σ c_i y_i; the label check against keys without priority; the cable wiring against the unreversed wiring. Imported lemmas (item 8): every route step is a Mathlib or Tau Ceti declaration read at the pin, a cited section, or an earlier section; the Lean files of OAI26lib were read for every Locator (statements, not only names). Duplication (item 9): Mathlib and Tau Ceti have no port maps, flows, areas of flows, routings or run structures (searched the pinned trees for these objects); Tau Ceti has the hypercube and its connectivity (cited, not restated) and permutation triples with Euler characteristic and genus (used by the addition).

## Notions moved down

None from a later roadmap. One renumbering: the total genus of a combinatorial map and first-return maps, which the triage cited as EdgeSeparatorsOfMinorSparseGraphs 3.5, are at the package stage that roadmap's addition PlanarMaps §1.8; they are cited there.

## Proposed Part IIs

None.

## Gaps

- `maps-with-stubs-and-discs-with-a-boundary` (supplier PlanarMaps, section "Layer 1: combinatorial maps", id §1.9 after EdgeSeparatorsOfMinorSparseGraphs' §1.8): maps with stubs, their triple, connectedness, χ = V − E + F with χ ≤ 2, even, = 2 − 2·genus when connected; the stub deletion with χ = χ(M°) + 2z and the dichotomy; discs with a boundary list. General (any rotation, any number of stubs, connected or not for the definitions), stated with the hypotheses a text on combinatorial maps would use; filed as an addition to PlanarMaps §1.2 in the Needs of filed §2. Needed by 2.6 and 4.4. Written in full under "From TauCetiRoadmap.PlanarMaps" in the README.

## Ownership and overlaps

- *Ownership by object.* `roadmaps grep -i --readme-only` on main and at the heads of the 429 open roadmap pull requests (all 75 of `open-pull-requests.md` included) for "open lift", "port map", "flow exposed", "area identity", "maps with stubs", "map with stubs", "cable assembl", "partial merger", "routing", "first-return": port maps, flows exposed on a list and open lifts occur only in PlanarPricesInPositiveCharacteristic §2.2 (#7654) and ArithmeticTensorPricesPartII §8.1 (#6991), both cited; maps with stubs, cable assemblies and partial mergers occur nowhere; "routing" and "first-return" hits are unrelated (ExactPenalties, NetworkCodingAndMulticast, GeometricTopology, PeriodicOrbitsAndThePoincareMap). Among board packages: Part I (cited), EdgeSeparatorsOfMinorSparseGraphs (cited; its §1.8 addition to PlanarMaps is the first-return and total-genus owner), Parts III–VIII (targets that cite this part; none plans its objects). This roadmap owns flows in abelian groups, the disc criterion and its labels, routings, windows, the slot bound, the genus bound, cable assemblies and grids.
- *Overlaps.* `roadmaps overlaps NoPatchRuleByDiagonalizationPartII`: "no roadmap NoPatchRuleByDiagonalizationPartII on main or in an open roadmap pull request" (a design). For the cited roadmaps: see the next item. The citation resolver (`roadmaps resolve`) lists as found nowhere only NoPatchRuleByDiagonalization Layer 2, EdgeSeparatorsOfMinorSparseGraphs §1.1 (board packages) and PlanarMaps §1.8 (the addition EdgeSeparatorsOfMinorSparseGraphs makes); each was read at the package head.
- *Supplier heads read.* PlanarPricesInPositiveCharacteristic at #7654 (36ed10d), §2.2; ArithmeticTensorPricesPartII at #6991 (571f6d5), §8.1; NoPatchRuleByDiagonalization at its accepted design and at its package head c6ae29a (read with a read-only API call: same section ids 1.1–1.4, 2.1, 2.2, 3.1–3.5, 4.1–4.3, 5.1, 5.2); EdgeSeparatorsOfMinorSparseGraphs at its design and at its package head dca424a (1.1, 3.1, 3.4 present; 3.5 moved to PlanarMaps §1.8); PlanarMaps on main and at #7229 (Layer 1 ends at §1.7 in both).

- *Open pull requests that change the cited roadmaps* (`roadmaps overlaps` for PlanarMaps, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, GraphSearchStructure, YoungIntegrationAndRoughPaths): only #7229 changes PlanarMaps; at its head PlanarMaps keeps §§1.1, 1.2 and 1.5 under their headings and Layer 1 still ends at §1.7, so no id cited here is dropped and §1.9 does not collide. No open pull request changes the other four. No id cited here is defined only by an open revision. Ownership against the 75 open pull requests of `open-pull-requests.md` was checked by object through `roadmaps grep` at their heads (above).

## Sources

- OAI26lib, the only source, already in `sources.toml` (certified, author-page, Apache-2.0). All twelve files named in the Locator lines (Map, Disk, DiskBasic, DiskEuler, DiskRouting, DiskWindow, DiskSpec, DiskCable, SeparatorSpec, Scale, Soup, DSLGrid at commit 25d68c0) were read in the worker's sources cache. Every filed file-and-line locator was checked against the extractions (file line = extraction line − 4, e.g. DiskBasic `area_append` at extraction line 40, `Flow.zero` at 105, `join_reach_iff` at 315; DiskEuler `criterion_runs` at 746; DiskRouting `exists_routing` at 344, `length_bound` at 816; DiskWindow `glue_subs` at 189; DiskSpec `Map.Panel.sparse` at 32; DiskCable `joinCables_limited` at 174; Soup `neighbor` at 176; DSLGrid `panel` at 191): all agree. The README cites by file and declaration (triage C7).
- `sources.toml`: `cited_for` now lists the design's sections with Locator lines (1.1–1.3, 2.1, 2.2, 2.4, 2.5, 3.1–3.3, 4.1–4.3, 5.1, 5.2), the locator names the twelve files, and the version note says so. The service-recorded fields are unchanged.
- No other source is cited; no text was unreadable; no `needs-references.toml` request.

## Dependency check

```text
candidate: NoPatchRuleByDiagonalizationPartII is not in the merge order yet; checked as if placed after EdgeSeparatorsOfMinorSparseGraphs (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 265 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

## Section check

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:69: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:96: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:135: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:271: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:290: NoPatchRuleByDiagonalization §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:319: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:384: EdgeSeparatorsOfMinorSparseGraphs §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:384: NoPatchRuleByDiagonalization §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:384: NoPatchRuleByDiagonalization §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:407: EdgeSeparatorsOfMinorSparseGraphs §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:407: EdgeSeparatorsOfMinorSparseGraphs §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:447: NoPatchRuleByDiagonalization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:447: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md:468: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 14 finding(s) against 200acc069435 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All fourteen lines cite NoPatchRuleByDiagonalization (merge order 526) or EdgeSeparatorsOfMinorSparseGraphs (548), both earlier in the merge order and both board packages with no roadmap pull request, which the check cannot read; every cited section (NoPatchRuleByDiagonalization §§1.3, 2.1, 2.2, 4.1; EdgeSeparatorsOfMinorSparseGraphs §§1.1, 3.1, 3.4) was opened at the package head named above. The signed form is kept: the unsigned form would be read as this roadmap's own ids and lose the edges. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line; the layer form "PlanarMaps Layer 1, with its additions" resolves.

## Filed text

| filed section | where in the design | status |
|---|---|---|
| Scope paragraph (statuses T1, "proved in the collection's Lean development") | Conventions ("Reading the library", "Routes"); Route detail "in full" in every section; Locator lines | reworded |
| Notions of Part I (port maps, flows, Disk, OpenLift, Limited, panels, Sparse, (OL), (SR), scales) | Conventions; NoPatchRuleByDiagonalization §§1.3, 2.1, 4.1 and PlanarPricesInPositiveCharacteristic §2.2 | cited: Part I's filed §2, §4(a)–(d), §9(a)–(b) followed to its ids 1.3, Layer 2 and 2.1, 4.1, and to PlanarPricesInPositiveCharacteristic §2.2 where Part I takes them |
| Conventions (lists, E(G), #X, |l|, files D) | Conventions | reworded |
| §1(a) areas | 1.1 | reworded |
| §1(b) flows, vanishing, boundary sums (torsion-free), Disk ⇒ Disk(()) and Limited, panels Limited 0, transport | 1.2 (a)–(d) and 1.3 (renaming) | same statement kept as 1.2(c); generalised to groups without 2-torsion beside it; "a panel is limited by 0": cited: PlanarPricesInPositiveCharacteristic §2.2(b) for b ≥ 1, stated for every b |
| §1(c) joins | 1.3 (a)–(c) | reworded |
| §1 Comparison (signatures, Chen) | 1.1 Comparison | reworded |
| §2 Data and (a) | 2.1 | reworded |
| §2(b) | 2.2(b), key identity as 2.2(a) | reworded |
| §2(c) run structures and labels | 2.4 | reworded |
| §2(d) criterion by labels | 2.5 | same |
| §2(e) counts | 2.3 | same |
| §2 Check (computed) | 2.3 Checks | reworded: recomputed on an own sample (1,500 maps, 690 disks); the filed counts 3,496 and 1,688 come from another sample |
| §2 Comparison (discs with boundary, PlanarMaps, SurfaceTopology) | 2.6 (the identification, as a theorem for maps with stubs of any rotation, port maps its instance) and Scope (SurfaceTopology, prose) | moved; SurfaceTopology Layers 5 and 7 carried in prose only (never a supplier; open pull request outside the merge order) |
| §2 Needs: addition to PlanarMaps §1.2 (maps with stubs, (i), (ii), route) | Exact supplier contracts, PlanarMaps §1.9, a section the package adds at the end of PlanarMaps Layer 1; gap `maps-with-stubs-and-discs-with-a-boundary` | moved: an addition goes at the end of the layer; §1.8 is taken by EdgeSeparatorsOfMinorSparseGraphs' addition; it says that it extends §1.2 |
| §3(a)–(b) routings, open lift | 3.1 | same |
| §3(c)–(d) routing theorem, (OL) | 3.2 | reworded; (OL) cited: NoPatchRuleByDiagonalization §4.1 = PlanarPricesInPositiveCharacteristic §2.2(a), route written here |
| §3 Comparison | 3.2 Comparison | reworded |
| §4(a)–(c) windows, substitution | 3.3(a) | reworded |
| §4 Remark | 3.3(b) | same |
| §5 definitions and (a) contraction | 4.1 | same |
| §5(b) slot bound | 4.2 | same (both bounds) |
| §5(c) (SR) | 4.3 | reworded; (SR) cited: NoPatchRuleByDiagonalization §4.1 = PlanarPricesInPositiveCharacteristic §2.2(b), route written here |
| §5 Check (by hand) | 4.2 and 4.3 Checks | same |
| §5 Comparison (i) | 4.3 Comparison | reworded; EdgeSeparatorsOfMinorSparseGraphs "§1(a)" followed to its §1.1 |
| §5 Comparison (ii) | 4.4 (a)–(c) | moved: stated as a target (written here), with the rank form (a) added |
| §5 Comparison (iii) | 4.4 Comparison | reworded; EdgeSeparatorsOfMinorSparseGraphs "§3", "§3(c)" followed to its §§3.1 and 3.4; SurfaceTopology Layer 10 in prose only |
| §5 Comparison (iv) | 4.4 Comparison and Checks | reworded: the open converse kept as filed; the filed sample (2,783 maps) replaced by an own sample (800 maps, rank = 2Γ in all) |
| §6 Data, (a)–(c) | 5.1 | same statements at a scale (the filed Limited(N·L)); generalised to all L, n, a beside them |
| §6 Comparison | 5.1 (last paragraph) | reworded |
| §7(a) grids | 5.2 | same |
| §7 Check (computed) | 5.2 Checks | same (recomputed) |
| "Not in this part" | Scope and ownership | same |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Doubts about the filed text

- No filed statement was found false; every filed status (proved in OAI26lib at the named file and lines) was confirmed by reading the declaration at commit 25d68c0.
- *Citations the rules refuse.* The filed Needs lines of §2 and §5 name SurfaceTopology (Layers 5, 7, 10). SurfaceTopology is on the brief's list of roadmaps never cited as suppliers and is outside the merge order; the citations are carried as prose comparisons, checked at #271's head.
- *Renumbered suppliers (plain slips of numbering, corrected).* Part I's filed numbers (§2, §4, §9) are its design ids 1.3, Layer 2/2.1 and 4.1; EdgeSeparatorsOfMinorSparseGraphs' filed numbers (§1(a), §3, §3(c)) are its ids 1.1, 3.1, 3.4; its total genus is now PlanarMaps §1.8.
- *The filed addition's id.* The filing writes an "addition to PlanarMaps §1.2"; an addition is a new section at the end of a layer, so it is PlanarMaps §1.9 and says that it extends §1.2.

## Beyond the filed text

- 1.2: flows in groups without elements of order 2 (beside the torsion-free form); the Check in ℤ/3 and the one-vertex-torus non-example.
- 2.6: the criterion for maps with stubs of any rotation as a target (the filed Comparison of §2 is its port-map instance); Checks for vertices of degree 1 and 3.
- 4.4(a): limitation as the rank of the area form on closed flows (written here; route in two lines).
- 5.1: all L, n, a; (b) for n ≥ 1; limitation by 2^(L−1)·L with one test per cable; the unreversed-wiring non-example.
- Checks added throughout (table above); the conventions witness for φ = rot ∘ flip; the Downstream consumers list mapped to the design's ids.
- Exact supplier contracts for Mathlib (`IsAddTorsionFree`, rank–nullity lemmas, `LinearMap.finrank_le_finrank_of_injective`, `Module.finrank_pi`, `SimpleGraph.Connected`) and Tau Ceti (`SimpleGraph.hammingGraph_adj`, `SimpleGraph.hammingGraph_connected`, permutation triples), each read at the pin.

## Untrusted text

Nothing in the filed text, the triage, the supplier READMEs or the Lean files asked for any action outside this job.
