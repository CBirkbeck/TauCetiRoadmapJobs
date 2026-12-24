# Review of NoPatchRuleByDiagonalizationPartII (pull request #7944 at 43e69c7)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result that was sampled, every headline theorem and every Check with a stated value was recomputed by exact rational linear algebra and agrees with the text; the locators into the formal library resolve to declarations with the hypotheses the README gives; both Lean files elaborate with `sorry` as the only warning. There is one small correction (the new PlanarMaps section takes an id that a pull request merging earlier also takes) and three format notes, none blocking. Two questions are left for a human: the closeness of several Lean definitions to the Apache-2.0 library they are read from, and the filed comparisons with SurfaceTopology that the text keeps in prose without the name.

## C01 — The new PlanarMaps section takes the id 1.8, which EdgeSeparatorsOfMinorSparseGraphs also takes and which merges first: the second to merge renumbers its addition and its citations

A reader who follows "PlanarMaps §1.8" from this roadmap after the earlier pull request has merged lands on total genus and the deletion and contraction of an edge, not on maps with stubs.

The pull request adds `### 1.8 Maps with stubs and discs with a boundary` at the end of PlanarMaps Layer 1. Pull request #7764 (EdgeSeparatorsOfMinorSparseGraphs) adds `### 1.8 Deleting and contracting an edge` at the same place, and cites it as PlanarMaps §1.8 ten times in its own README. This pull request lists #7764 among those that merge first, so it is the second: its section becomes §1.9. The citations that follow are the twenty lines of `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md` that name §1.8 (among them the Conventions on maps with stubs, line 23; 2.6(c), line 239; 3.3(b), line 321; 4.4(c), line 413; the contracts, lines 565–566), the three docstring lines of `Suggested.lean` (37, 38 and 158), the `1.8:` prefixes of the docstrings added to `TauCetiRoadmap/PlanarMaps/Suggested.lean`, and the sentence of the description that reads "maps with stubs and discs with a boundary (§1.8, at the end of its Layer 1)". The scope paragraph already names the other section by its title ("Deleting and contracting an edge"), so only the number changes.

## N01 — The letter D names two things

In the Conventions D is the library's folder (line 24), and one line earlier, and throughout 2.6, it is the dart set of a map with stubs ("For D = {0, 1, 2}", line 254), so "D/DiskEuler.lean" and "transitive on D" read against each other. Another letter for one of the two would do.

## N02 — Two lines of `Suggested.lean` exceed 100 characters

Lines 275 and 285 (the docstrings of `cableTerminal` and `IsCableAssembly`).

## N03 — PlanarMaps does not say who uses its new section

The addition puts nothing in PlanarMaps' "Downstream consumers", so a reader of PlanarMaps cannot tell that 2.6, 3.3 and 4.4 of this roadmap rest on §1.8. A sentence there naming this roadmap and those sections would close the loop.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Signed areas of lists | 300 random pairs of lists, lengths 0–5; unit square; reversed square | area(a++b) = area(a)+area(b)+wedge(Σa,Σb) in all 300; reversal negates in all; square 2, reversed −2; (1,0),(0,1) gives 1 | holds | none |
| 1.2 Flows (Checks) | ℤ/2 flow 1,1,0,0; one-vertex torus | torus: disk along ports 0123 true, along () false; flow (1,0),(0,1),(−1,0),(0,−1) has total area 2; ℤ/2 sum over l is 1 | holds | none |
| 1.3 Renaming and joining | empty piece; disconnected piece; fixed point of ψ; library statements `join_reach_iff`, `join_preconn_iff` | library asks every G_i connected, every V_i nonempty for (b), I and V_i finite for (c): the README's hypotheses | holds | none |
| 2.1 Face functions | one vertex, t=((v,0)); two vertices of stubs | dim A=1, C=constants, ker B=0; second: indicator of w's darts in C with 𝒟=0, B image spanned by 1_v | holds | none |
| 2.2 Key identity and criterion | 300 random open forms, m ≤ 6; m=3 Check; t=(0,2,1) on one vertex | both sides equal in all 300; Check: 1 = 1, variant −1; dim A = dim C = 3, flow areas 1 and −1 | holds | none |
| 2.3(c) Criterion in counts (headline) | 1,896 random connected port maps, ≤ 4 vertices, b ≤ 4 | area identity (exact nullspace of flows) ⇔ (#V−E+F₀=1 and order) in all; 1,062 disks, each with F₀=F−1, χ=2 | holds | none |
| 2.4 Run structures | 120 random structures, ≤ 3 elements, M ≤ 3, b ≤ 2, all labellings enumerated; the three Checks by hand | labels pass; exactly 1 passing labelling in all 120; cycle Check gives (0,0,none), (0,1,none) | holds | none |
| 2.5 Criterion by labels | one vertex, t=(0,1,2) and (0,2,1), keys 0–3 | roots 3, 3+1 = 3+1; marks after φ: 1,2,0 (ordered) against 2 at φ(v,0) (not ordered) | holds | none |
| 2.6(b),(c) Maps with stubs (headline) | 1,670 random connected maps with stubs, ≤ 9 darts; degree 3 and 1 | identity ⇔ (V−E+F₀=1 and order) ⇔ (χ=2 and order) in all; 1,359 discs; degree 3: wedge(p,q) against −wedge(p,q) | holds | none |
| 3.1 Routings and open lifts | l=((v,0),(v,0)); library `Routing.openLift` | routing sends admissible x to 0, areas 0 = 0; library asks l.Nodup, as the README does | holds | none |
| 3.2(a) Routing (headline) | genus-one map on two vertices; one vertex with S of 4 and 2 stubs; library `exists_routing` | φ one 8-cycle, V−E+F = 0, F₀ = 0, disk along neither order; library hypotheses: finite, connected, S of stubs | holds | none |
| 3.3 Windows and substitution | k=0, b=0; (b) for k=0; library `Window`, `Subs`, `glue_subs` | library windows are finite, nonempty, connected, ports distinct stubs, port 0 of terminals not a port; I finite | holds | none |
| 4.1 Contraction | square G(1,1) with singleton blocks | 4 vertices, 4 edges, closed flows of dimension 1, form 0; 8 arcs = Σ of list lengths | holds | none |
| 4.2 Slot bound | S empty; 1,000 copies; #I=3; the averaging step | 54·3^(#I−3)·⌊m/2⌋ = 2·3^#I·⌊m/2⌋ ≥ 3^#I(m−1); sum gives 54(2#S+k)+#S = 109#S+54k | holds | none |
| 4.3 The class (SR) (headline) | grids n,m ≤ 2 and G(2,3); written in Lean from the headline | G(2,3): 12 vertices, 17 edges, F₀ = 6, 34 arcs ≤ 1,308; 200(#S+k) follows by `omega` | holds | none |
| 4.4 Total genus (headline) | 1,500 random port maps, 0–4 vertices, connected or not; 1,500 maps with stubs; torus; figure eight; empty | rank of the area form = 2c − (V−E+F) in all 3,000; torus rank 2, form 2(st′−ts′); figure eight 0; empty 0 | holds | none |
| 5.1(c) Cable assemblies (headline) | (L,n,a) = (2,2,0) with and without reversal; (3,1,0), (3,1,1), (3,2,0); four cases with L ≤ 2, one and two rows | unreversed: rank 2, not killed by 8 tests; L=3: rank 2, killed by 12 and by 24, not by none; L ≤ 2: rank 0 | holds | none |
| 5.2 Grids are panels (headline) | n,m ≤ 2, every b ≤ m+1; reversed top list at b=3 | V,E,F = (n+1)(m+1), 2nm+n+m, nm+1 in all nine; identity holds for every b; reversed list fails for n=0,1,2 | holds | none |
| PlanarMaps §1.8 (addition; C01) | 2,000 random maps with stubs, ≤ 9 darts; loop with two stubs; four stubs | χ(M) = χ(M°)+2z in all; connected ones: χ ≤ 2, even, dichotomy holds; loop: φ=(0 2 3), χ=2; four stubs: 1+4+1−4 = 2 | holds | renumber (C01) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | YoungIntegrationAndRoughPaths §3.1 | yes, main | yes: Chen's identity for p < 2 | comparison |
| 1.1 | YoungIntegrationAndRoughPaths Layer 3 | yes, main | yes: its Examples give [0,1] − [1,0] as twice the Lévy area | comparison |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | yes, open head | yes: flows on any list, disks, open lifts, panels for every b, (a) | |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | yes, open head | yes: port maps, connectedness, area identity | |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes, open head | yes: limited maps; a panel is limited by 0 | |
| 1.3 | NoPatchRuleByDiagonalization §2.1 | yes | yes | |
| 2.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes | |
| 2.2 | PlanarMaps §1.5 | yes, main | yes: cycle space E − V + 1, face boundaries F − 1, over 𝔽₂ | comparison |
| 2.6 | PlanarMaps §1.2 | yes, main | yes: planarity as connected with χ = 2 | |
| 2.6 | PlanarMaps §1.8 | yes, this pull request | yes: χ = V − E + F, dichotomy, discs with a boundary | id: C01 |
| 3.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes: open lifts; the repeated-dart Check | |
| 3.2 | NoPatchRuleByDiagonalization §4.1 | yes | yes: (OL) as a named statement | |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: statement (a) | |
| 3.2 | GraphSearchStructure §4.2 | yes, main | yes: spanning trees of finite connected graphs | comparison |
| 3.3 | NoPatchRuleByDiagonalization §2.1 | yes | yes | |
| 3.3 | PlanarMaps §1.8 | yes, this pull request | yes | id: C01 |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: limited maps, connected partitions, arcs | |
| 4.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes: (SR) | |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: statement (b), sparse up to k | |
| 4.3 | NoPatchRuleByDiagonalization §2.2 | yes | yes: (b), at most 100(#s + k) edges | comparison |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | yes, open head | yes: (c, k)-minor-sparsity, labelled form with nonempty parts | comparison |
| 4.4 | PlanarMaps §§1.2 and 1.8 | yes | yes: genus; stub deletion and dichotomy | id: C01 |
| 4.4 | PlanarMaps §1.5 | yes | yes | comparison |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §§3.1 and 3.4 | yes | yes: 2Γ(σ) with isolated vertices counted as faces; (3, 2g)-minor-sparsity | comparison |
| 4.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: its Check on the one-vertex torus | Check |
| 5.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes: scales, processors, neighbours | |
| 5.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes | |
| 5.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | |
| PlanarMaps §1.8 | BelyiMaps 0.1, 0.5, 0.6 (through Tau Ceti) | yes, main and pin | yes: `ofTwo` has third component (σ1 σ0)⁻¹; `eulerChar` = three orbit counts − n | |

- Source locators: every declaration of OAI26lib named in the 15 Locator lines (about 140 names) found in the named files at commit 25d68c0; statements opened for `criterion`, `criterion_runs`, `Runs`, `Check`, `Ordered.each`, `Routing`, `exists_routing`, `contraction`, `slot_bound`, `length_bound`, `SparseGenus.assemblyStep`, `Window`, `Subs`, `glue_subs`, `joinCables_limited`, `LoomGrid.panel`, `Flow.zero`, `Flow.boundary_sum`, `Disk.closed`, `join_preconn_iff`, `totalArea_sigma`.
- Library declarations opened at the pins: Tau Ceti `orbitCount` (OrbitCount/Basic.lean), `orbitCount_conj`, `Equiv.Perm.orbitCount_inv`, `Equiv.orbitCount_permCongr`, `hammingGraph`, `hypercube`, `hammingGraph_adj`, `hammingGraph_connected` (Hamming.lean), `PermutationTriple.ofTwo`, `eulerChar`; Mathlib `IsAddTorsionFree`, `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`, `Module.finrank_prod`, `Module.finrank_pi`, `LinearMap.finrank_le_finrank_of_injective`, `Equiv.Perm.SameCycle.setoid`, `Function.Involutive.toPerm`. All exist in the files the README names.
- Elaboration: `Suggested.lean` of this roadmap, 7 `sorry` warnings and nothing else; `TauCetiRoadmap/PlanarMaps/Suggested.lean` with the addition, `sorry` warnings only. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded) closes none of the 7 theorems. No `set_option`, no `lemma`, no sorry'd data.
- Dependency check: `depcheck: 104 roadmaps, 470 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, the four open suppliers read at their heads. Nothing changes outside this folder and `TauCetiRoadmap/PlanarMaps`.
- Downstream use: (OL), PlanarPricesInPositiveCharacteristic §2.2(a), 5 clauses: finite set → Conventions; connected map → `PortMap.Connected`; set S of stubs → 3.2(a); enumeration without repetition → the duplicate-free list of 3.2(a); lifts openly → NoPatchRuleByDiagonalization §2.1, through 3.1. Written out as a Lean statement over the file, with a five-line definition of the open lift; it elaborates.
- Downstream use: (SR), PlanarPricesInPositiveCharacteristic §2.2(b), 4 clauses: limited by k → `PortMap.Limited`; partition into connected blocks → `PortMap.IsConnectedPartition`; arcs on S → `PortMap.arcs`; at most 200(#S + k) → 4.3, closed from `PortMap.card_arcs_le_of_limited` by `omega`.
- Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartIII, PartVI, PartVII, PartVIII, PlanarMaps, UniformInfinitePlanarTriangulation; shared objects: port maps, flows, disks, panels (owner NoPatchRuleByDiagonalization §2.1, cited); limited and sparse maps (owner PlanarPricesInPositiveCharacteristic §2.2, cited); maps with stubs (owner PlanarMaps, section added here); the later Parts cite this roadmap by section and restate nothing of it.
- Filed text: 7 sections compared; departures: none. The SurfaceTopology comparisons of the filed §2 and §5 are kept in prose without the name, settled in an earlier round as not actionable; the filed Checks' sample sizes are replaced by other samples.

Source independence: 9 passages compared with 1 source (the docstrings and module headers of Disk, DiskBasic, DiskEuler, DiskRouting, DiskWindow and SeparatorSpec), longest shared run 4 words; largest share OAI26lib, 15 of 15 Locator lines; contents compared with the files of its folder Diagonal: independent (DiskRouting is split over Layers 3 and 4, Layers 3 and 5 each join two files, and 2.3, 2.6, 4.4 have no counterpart; the order is forced by the Needs lines).

Research link: The two classes are steps of the failure of the patch rule in OpenAI's formal library for its Math Release preprints (2026), on which the cited end-goal roadmaps rest; 4.4 ties them to the classical edge bound for graphs of bounded genus (EdgeSeparatorsOfMinorSparseGraphs §3.4). Rests on the README and on OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published- and personal-mathematics tests for 2.3(c) via `criterion`, 2.5, 3.2(a), 4.3, 5.1(c), 5.2, read in openai/math at commit 25d68c0; 2.6(b) and 4.4(b) are written here, and a maintainer has decided that this pull request is in scope. Field: combinatorics. Lowest rung: `TauCeti.orbitCount`, Mathlib rank–nullity.

## Not verifiable

- The sample sizes of the computed Checks (786 and 388 in 2.3; 729 and 580 in 2.6; 300 and 2,784 in 2.4; 310 in 3.2; 700 in 4.4; 3,000 in PlanarMaps §1.8): the seeds are not given. The properties were recomputed on other samples (table above), except the random-routing Check of 3.2 and the count of marks of 2.4(c), which rest on the library's `exists_routing` and `Ordered.each`.
- That the library's files compile: they were read as text, as the README says; nothing was built.

## Source issues

- none

## For the human reviewers

- Licence: several declarations of `Suggested.lean` agree in name, binders and statement with openai/math, folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal: `wedge`, `Limited`, `IsPanel` (Disk.lean), `arcs` (SeparatorSpec.lean), `IsRouting`, `exists_routing` (DiskRouting.lean), `gridTerminal` (DSLGrid.lean). The README gives the repository as Apache-2.0.
- The filed comparisons with SurfaceTopology Layers 5, 7 and 10 (board issue 40722, §2 and §5) stand in the scope paragraph and in 4.4 as prose without the roadmap's name, since that name may not be cited.
