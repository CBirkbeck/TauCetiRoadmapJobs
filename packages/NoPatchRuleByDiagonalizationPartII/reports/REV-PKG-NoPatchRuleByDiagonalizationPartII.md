<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42355#issuecomment-7938055891 -->
Review (codex) of 1c1a1ca

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The subject is combinatorics and finite-dimensional linear algebra. OAI26lib is the sole cited headline source, a non-refereed code repository; decision 1 covers its port-map criterion, routing, sparse minors, cables and grids. The arbitrary-rotation criterion and genus limitation are expressly written here and not carried by that source; no refereed source for those added headlines was supplied or verified. Their coverage by the decision needs a human determination.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 target/prose passages compared with one source work, OAI26lib, across its modules; no copied prose established. OAI26lib accounts for all 15 explicit Locator paragraphs. Its module/section structure was compared: the roadmap splits DiskEuler’s functions, counts and labels, splits DiskRouting across routing and sparse minors, and separates grids from the cable argument. Dependencies force area/flow calculus before the criterion, routing before contraction, and contraction before the slot estimate; no unsupported copying of an expository chapter order was found.

**Research link:** The README connects this finite-map area theory to the diagonal patch-rule programme and its arithmetic consumers. OpenAI’s 2026 formal library supplies the routing, sparse-minor, cable and grid results. This describes the stated research connection, not an independent verification of the programme’s arithmetic end theorems.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The acceptance theorem omits the sharper sparse-minor bound promised in the summary.

   A proof of the Lean acceptance theorem need not establish the headline bound. The Summary of `packages/NoPatchRuleByDiagonalizationPartII/README.md`, line 10, and §4.3, line 384, promise at most `109·#S + 54k` arcs, whereas `PortMap.sparse_of_limited` in `packages/NoPatchRuleByDiagonalizationPartII/Suggested.lean`, lines 263–264, concludes only `G.Sparse k`; that definition, lines 116–118, bounds the arcs by `200·(#S + k)`. For #S = 4 and k = 0 these right sides are 436 and 800. Thus the acceptance statement loses a substantive numerical conclusion, rather than changing notation.

   State the sharper conclusion as the owned headline, keeping the supplied 200-bound as a cited consequence. Its signature elaborates at the pins using the existing definitions, without an additional hypothesis or carrier:

   ```lean
   open TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII in
   example {V : Type} [Fintype V] (G : PortMap V) {k : ℕ} (h : G.Limited k)
       (I : Type) [Fintype I] (p : V → I) (hp : G.IsConnectedPartition p) (S : Finset I) :
       (G.arcs p S).card ≤ 109 * S.card + 54 * k := by
     sorry
   ```

   This retains the original constant on the four-block instance. It also preserves the filed §5 bound and the stronger estimate explicitly recorded in its route.

2. **F02** (P2) The two class theorems have competing owners in this package and PlanarPricesInPositiveCharacteristic.

   An implementer is assigned the same theorem twice. This README says “Prove” in §3.2(b), line 290, and §4.3, line 384, and its Lean file declares `exists_nodup_openLift` and `sparse_of_limited`. At the head of pull request 7654, `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md`, §2.2(a)–(b), lines 153–154, already states exactly the open-lift and 200-bound sparse-minor theorems for finite port maps. Its Scope and ownership, beginning at line 608, expressly owns the local-certificate theory of §2.2. The closing ownership discussion says these steps are its targets, not statements supplied by another roadmap. The factor-two area convention does not distinguish the results: both sides of each identity scale together. The finite-map, stub-set and limitation hypotheses also coincide.

   Carry the filed class statements here by citations of that earlier owner, and keep this part’s genuinely additional linear routing theorem, sharper bound, and supporting constructions as its targets. Remove the duplicate class acceptance declarations in favour of those stronger owned headlines. Calling the existing class theorem a “complete route” does not by itself transfer its ownership. A different ownership decision would require a coordinated change to the earlier roadmap, rather than two contradictory ownership claims.

3. **F03** (P2) The cable predicate does not determine a unique map without hypotheses on the terminals.

   The unconditional uniqueness sentence in the docstring of `IsCableAssembly`, `packages/NoPatchRuleByDiagonalizationPartII/Suggested.lean`, line 298, is false for the data that its signature admits. Take L = n = 1 and a = 0. Give processor 0 two vertices, both labelled with terminal 0, processor 1 no vertices, and let each piece have only stubs. There is no vertex at the opposite end of either cable, so every equation in the first conjunct is vacuous. The second conjunct fixes the six nonzero-port darts but imposes nothing on the two port-0 darts. Both the identity involution and the involution exchanging those two darts satisfy the predicate; their partners at the first port-0 dart are different.

   Change that sentence to say that the predicate determines G when every piece with its terminal map is a panel. Under that hypothesis each cable endpoint exists uniquely, so the first conjunct fixes every cable dart and the second fixes every remaining dart. The limitation theorem already has this hypothesis at line 315 and needs no weakening. The counterexample fails the repaired hypothesis because terminal 0 is duplicated at one processor and absent at the other.

4. **F04** (P2) The package drops the filed comparison citations to SurfaceTopology.

   The comparison mathematics remains, but the filed references no longer tell a reader where that comparison came from. In the filed text, board issue 40722, §2 Comparison names SurfaceTopology Layer 5 item (vii) and Layer 7, and §5 Comparison (iii) names Layer 10. The accepted design carries these as comparisons outside prerequisite clauses. In the package, the corresponding Scope paragraph, `packages/NoPatchRuleByDiagonalizationPartII/README.md`, line 524, and §4.4 Comparison, line 419, omit the name and locators altogether. No earlier correction identifies these citations as mathematically wrong or relocates their content.

   Restore the filed comparison citations as comparisons, without making SurfaceTopology a supplier or placing it on a Needs line. If the publication tooling refuses even a non-supplier reference, that conflict needs a maintainer decision; silent deletion is not a fidelity-preserving repair. This finding concerns the observable departure from the filed text, not a claim that the unexamined current SurfaceTopology head proves or fails to prove those results.

5. **F05** (P2) The cable connectedness route incorrectly infers nonempty pieces from n ≥ 1 alone.

   The proof of §5.1(b) invokes a hypothesis of the join theorem that does not hold throughout its stated range. In `packages/NoPatchRuleByDiagonalizationPartII/README.md`, line 456, it says that for n ≥ 1 every piece is nonempty because it has terminals. But §5.1 allows L = a = 0. With n = 1 and the sole piece the empty map, the number of terminals is `a + L·n = 0`; this piece is a panel under the roadmap’s convention, and its vertex set has cardinality 0. The claimed nonemptiness would require cardinality at least 1. OAI26lib, D/DiskCable.lean, `joinCables_preconn`, extraction lines 98–101, instead obtains a terminal using both positive L and positive n.

   Split the route into L = 0 and L ≥ 1. In the first case the assembly is the single panel and is connected by its panel hypothesis, including the empty example. In the second, n ≥ 1 implies `a + L·n ≥ 1`, supplies a vertex in every piece, and permits §1.3(b). The theorem itself can retain its present generality.

**Summary.** Possibly out of scope: the arbitrary-rotation disc criterion and genus limitation are additional headlines whose cited support does not establish coverage by the maintainers’ exception. Changes are needed for five P2 findings: the missing sharper Lean headline, overlapping ownership, two overbroad cable assertions, and omitted filed comparison citations. The main acceptance file elaborates, and the computed disc and genus tests agree with its mathematics. There is one small correction and no format notes; scope is a human decision and is not counted as a finding.

## C01 — The second PlanarMaps addition to merge must be renumbered with its citations.

This package’s `additions.json` assigns §1.8 to maps with stubs. Pull request 7764 assigns §1.8 to deletion and contraction of an edge; `TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md`, line 1117, identifies that addition and its ownership. Main currently ends PlanarMaps Layer 1 at §1.7. These are different units, not interchangeable supplier references. The second to merge renumbers its addition and its citations. This package does not depend on the other addition merely because the two temporarily share an id.

## Verified sound

Read all five layers, the conventions, comparisons, Checks, supplier contracts, Lean definitions and eight headline declarations, and both supplier-addition files. The package is a Part II extension rather than a second copy of a roadmap on main. No sorry-valued data, `set_option`, executable algorithm target, selected-prime shortcut, or machine path was found in the reviewed mathematical files. `core = true` is appropriate for this combinatorial subject. No maintainer notes were supplied for this round.

The headline groups are the two disc criteria; routing and open lifts; sparse minors; limitation by total genus; cable limitation; and grid panels. All have acceptance declarations, subject to R01 and R02. The actual finite-type, injectivity, distinct-stub, nonzero-boundary and panel hypotheses survive elaboration. All 42 own declarations were checked with `#check @name`; no silently dropped binder was found. `MapWithStubs.totalArea` chooses a cycle representative, but its use in `IsDisk` is restricted to flows, for which the cycle sum is zero and area is rotation invariant.

The prescribed main `lake env lean` elaboration passed with exactly eight warnings, all for `sorry`. On a copy, each of its eight admitted theorems was tested with `rfl`, `infer_instance` and `simp`; none closed. The three supplier-addition theorems also resisted these probes. No verified one-library-lemma replacement was found in the object search at the pins. No padding correction is proposed.

Appending the addition to the full main PlanarMaps acceptance file could not be checked because that file imports an unavailable object for `TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested`. An isolated elaboration using the exact main definitions of `CombinatorialMap`, `facePerm`, `toPermutationTriple`, `IsConnected`, `eulerChar`, `genus` and `IsPlanar`, together with the unchanged addition, passed with only its three `sorry` warnings. This verifies the addition’s interface, not the full supplier import closure.

The addition belongs after PlanarMaps §1.7, before its Examples; its id is the next one on main. Its counts agree with the permutation-triple convention, including fixed points, and its connectedness excludes the empty dart type. Its proof of stub deletion explicitly handles a vertex made entirely of stubs rather than losing its contribution of 2 to Euler characteristic.

### Adversarial computations

Here area is the unhalved area used in this package. The finite enumerations used exact rational arithmetic and independently formed the nullspace of the flow equations and restricted the skew area matrix to it. They test identities, not their proposed proofs. They are separate from the author’s random samples.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 concatenation, reversal, scaling | a = [(1,0)], b = [(0,1)]; closed unit square | concatenation 1 = 0+0+1; square 2, reverse −2, doubled edges 8 | agrees; omitting cross term gives 0 instead of 1 | none |
| 1.1 cyclic invariance | two open edges, then closed square | open orders 1 and −1; closed rotations 2 and 2 | closedness matters | none |
| 1.2 vanishing and boundary sum | four stubs; values (1,1,0,0) in Z/2, boundary port 0 | vertex sum 0, oddness 1=−1, boundary sum 1 rather than 0 | negative control succeeds | none |
| 1.2 no 2-torsion | Z/3 stub equation | 2·0=0, 2·1=2, 2·2=1; only 0 vanishes | weaker hypothesis justified | none |
| 1.2 disk to closed disk | torus, boundary all four darts; closed square flow | boundary identity 2=2; empty-boundary identity would be 2=0 | stub hypothesis necessary | none |
| 1.3 join connectedness | one singleton piece, one empty piece, no wires | join components 1; index components 2 | nonemptiness needed for reverse implication | none |
| 1.3 fixed wiring and area sum | one singleton, one chosen stub fixed by wiring | partner unchanged; total 2 = single-piece 2 on square assignment | agrees | none |
| 2.1 spaces and maps | one vertex, four stubs, boundary port 0 | dim A=1, rank B=1, dim ker B=0, dim C=1; D(r)=(0,r) | onto/injective counts agree | none |
| 2.1 connectedness control | two all-stub vertices, one boundary dart at first | rank B=1<2; indicator on second vertex has D=0 and is nonzero | connectedness necessary | none |
| 2.2 area formula | x=(1,1,−2), y=(0,1,−1), c=(0,1,2) | area=1; weighted sum=0+3−2=1; unweighted sum=−1 | sign and factor 2 confirmed | none |
| 2.2 open formula | x=(1,2), y=(3,4), c=(5,6,8) | area=−2; correction=(10+3)·7=91; RHS=11·3+14·4=89 | −2+91=89 | none |
| 2.3 disc criterion | all involutions on four darts, all nonempty ordered distinct-stub lists | 88 cases; 52 with zero restricted discrepancy matrix; count-and-order predicate true in the same 52 | 0 mismatches | none |
| 2.3 order control | four stubs; boundary (0,2,1); values (1,0),(0,1),(−1,−1),0 | total area 1, boundary −1; V−E+F0=1 | count alone insufficient | none |
| 2.4 unique local labels | unmarked transposition, keys 0,1, M=2 | exactly one passing assignment: (0,0,none),(0,1,none); distance equation 1=0+1 | agrees | none |
| 2.4 priority control | transposition, second dart marked 0 but keys 0,1 | root of first is first; end mark none rather than 0 | priority hypothesis necessary | none |
| 2.5 label count and order | four stubs, marks in orders (0,1,2) and (0,2,1) | roots+V=3+1=4; selected darts+1=3+1=4 in both; successor mark 1 versus 2 | first ordered, second not | none |
| 2.6 arbitrary rotations | all permutations and involutions on three darts, connected, all nonempty distinct-stub lists | 42 cases; 36 zero discrepancy matrices and 36 count/order successes | 0 mismatches | none |
| 2.6 degree one | one dart, both permutations identity | only flow 0; area 0=0; V−E+F0=1−0+0=1 | agrees | none |
| 3.1 duplicate boundary | one all-stub vertex, list (d,d) | routed admissible data have 2x(d)=0 hence area 0=0; desired values (1,0),(−1,0) cannot equal (u(d),u(d)) | routing does not imply open lift without Nodup | none |
| 3.2 routing versus disk | stated two-vertex genus-one map | E=3, face count=1, chi=0, F0=0, V−E+F0=−1; two boundary vectors (a,−a) have area 0 | routing can exist when disk criterion fails | none |
| 3.3 substitution | one all-stub window, no ports or terminals | only closed flow 0; old and new terminal areas 0; terminal occurrence counts 0=0 | zero-terminal case valid | none |
| 4.1 contraction | G(1,1), singleton blocks | four neighbour lists of length 2; length sum 8 = 8 arcs | agrees | none |
| 4.2 slot count | three distinct indices, one pair | 1 successful colouring among 27; 27·2=54 ≤ 54·1+27=81 | constants agree | none |
| 4.2 repeated target | list of 1000 copies of one target, k=0, one active index | alternating area 0 for every assignment; length 1000>109 and >200 | Nodup necessary | none |
| 4.3 headline bound | four blocks, k=0 | promised RHS 436; Lean RHS 800 | acceptance loses sharper conclusion | R01 |
| 4.3 grid bound | G(2,3), singleton blocks | V=12,E=17,F=7; arcs 34 ≤ 1308 ≤ 2400 | agrees | none |
| 4.4 rank and genus | all-stub vertex; torus; figure eight | flow dimensions 0,2,2; matrices empty, [[0,2],[−2,0]], zero 2×2; ranks 0,2,0; 2c−chi=0,2,0 | agrees | none |
| 4.4 empty map | no vertices/darts | c=V=E=F=0; rank=0; 2Gamma=0 | agrees | none |
| 5.1 cable reversal | block [(1,0),(0,1)] and reverse-negative block [(0,−1),(−1,0)] | areas 1 and −1, sum 0; unreversed negative block area 1, sum 2 | reversal law agrees | none |
| 5.1 uniqueness outside panels | L=n=1,a=0; two duplicate terminals at processor 0, no processor-1 vertices | 0 cable equations; six other darts fixed; two admissible partners at first cable dart: itself or the other cable dart | unconditional uniqueness false | R03 |
| 5.1 zero dimension | L=a=0,n=1, empty sole panel | terminal count 0+0·1=0; vertex count 0; assembly connected vacuously | proof’s claimed nonemptiness false | R05 |
| 5.2 grids | G(0,0); G(2,3) | first: V=1,E=0,F=1,chi=2, b≤1; second: 12−17+7=2 | counts agree | none |
| PlanarMaps addition | all-stub 4-cycle; one loop with two stubs | first chi=1+4+1−4=2, deletion chi=0, z=1, 2=0+2; second V=1,E=1,F=2,chi=2, deletion chi=2,z=0 | deletion formula agrees | none |

### Sources checked

All 15 requested targets were examined. No locator in the package is explicitly marked unverified. OAI26lib is a code library, so file and declaration are its locators; there is no printed page or theorem number to invent. All cited modules were obtained through the sources service at commit 25d68c0, retaining the author’s manifest entry. The initially unsuccessful DiskEuler fetch succeeded once the author-page licence class was supplied; no source request remains outstanding.

| target | source location opened | support and limits |
|---|---|---|
| 1.1 | OAI26lib D/DiskBasic.lean, area_append through area_replicate_zero, extraction lines 35–90 | identities and signs agree |
| 1.2 | D/DiskBasic.lean, Flow.zero, Flow.boundary_sum, Disk.closed, Disk.limited, Panel.limited, lines 98–155; D/Disk.lean definitions | source assumes IsAddTorsionFree; README explicitly gives and proves the no-2-torsion extension |
| 1.3 | D/DiskBasic.lean, flow_rename_iff, totalArea_comp, join, join_reach_iff, join_preconn_iff, totalArea_sigma, lines 163–353 | injections, stub values, involution and nonempty-piece hypotheses agree |
| 2.1 | D/DiskEuler.lean, Net, A, B, C, deriv, D, D_injective, B_surjective | finite connected net with positive boundary and injective stub list; no missing net assumption |
| 2.2 | D/DiskEuler.lean, potential_exists, area_formula, integrate, integrated_area, disk_iff, criterion, lines 43–82, 303–395 | open formula is the displayed area_aux identity; closed formula and finite-dimensional criterion agree |
| 2.4 | D/DiskEuler.lean, Runs, Check, valid, unique, Ordered.each, lines 453–678 | injective finite keys and marked-key priority present; the distance equation is an equation of natural values, not modular addition |
| 2.5 | D/DiskEuler.lean, criterion_runs, lines 746–752, with finrank_A, finrank_C and follows_iff | root count and boundary order agree |
| 2.6 | README route through 2.1–2.3 and PlanarMaps addition | explicitly an extension written here, not attributed to an OAI theorem; tested at degrees 1 and 3 |
| 3.1 | D/DiskRouting.lean, Routing and Routing.openLift, lines 48–82 | Nodup is required and present |
| 3.3 | D/DiskWindow.lean, Window, Subs, glue_subs, lines 22–51, 188–222 | finite nonempty windows, disjoint terminal/port stubs, and preservation or absence of terminals agree; disc-to-open-lift clause is separately derived here |
| 4.2 | D/DiskRouting.lean, slot_bound and length_bound, lines 749–830 | source conclusion is 200; its slot estimate is 2#S+k, from which README’s 109#S+54k follows by the stated averaging |
| 4.3 | D/DiskRouting.lean, contraction and SparseGenus.assemblyStep, lines 462–465, 838–856; D/DiskSpec.lean | source proves 200-bound; ownership issue R02 is independent of truth |
| 4.4 | README rank/radical proof; PlanarMaps 1.5 and permutation-triple declarations below | explicit written-here result; rational argument is supplied rather than importing the F2 argument unchanged |
| 5.1 | D/DiskCable.lean, neighbor_const, joinCables, joinCables_preconn, joinCables_limited, lines 54–100, 174–185; D/Scale.lean and D/Soup.lean | source uses a positive scale; README labels its arbitrary-natural extension and half-test improvement; R05 identifies one missed zero case in its route |
| 5.2 | D/DSLGrid.lean, turn, disk, terminal_iff, panel, lines 27–31, 130–139, 176–200 | n,m natural, b≤m+1, port convention and terminal order agree |

The remaining routing headline was compared with D/DiskRouting.lean `exists_routing`, lines 344–382. The four additional prose comparisons used for wording checks were the area route, the integrability route, the label uniqueness route and the substitution route; the cable docstring and grid route were also compared. These are mathematical paraphrases of formal statements and arguments rather than copied source prose. No source error was established.

### Library and ownership audit

The following pinned declarations were opened, with their hypotheses, rather than inferred from names:

- `Mathlib/Algebra/Group/Monoid.lean:526`, `IsAddTorsionFree`: cancellation of multiplication by a nonzero natural for commuting elements; applicable to the additive commutative groups here.
- `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173`, `LinearMap.finrank_range_add_finrank_ker`, and line 204, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`: finite-dimensional inputs are available for the finite rational function spaces.
- `Mathlib/LinearAlgebra/Dimension/Constructions.lean:160`, `Module.finrank_prod`, and line 288, `Module.finrank_pi`; `Mathlib/LinearAlgebra/Dimension/StrongRankCondition.lean:540`, `LinearMap.finrank_le_finrank_of_injective`.
- `TauCeti/Combinatorics/SimpleGraph/Hamming.lean:70`, `SimpleGraph.hypercube`; lines 76 and 133, `hammingGraph_adj` and `hammingGraph_connected`. The latter needs a nonempty alphabet, satisfied by Bool even when L=0.
- `TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean:120`, `TauCeti.orbitCount`: Nat.card of the SameCycle quotient, including fixed points; lines 208, 231 and 238, conjugation, inversion and permCongr invariance.
- `TauCeti/Combinatorics/PermutationTriple/Basic.lean:107`, `ofTwo`: its third component is `(σ1*σ0)⁻¹`; line 450, `IsConnected`: positive degree and transitive monodromy. Empty transitivity alone does not suffice.
- `TauCeti/Combinatorics/PermutationTriple/EulerCharacteristic.lean:67`, `eulerChar`; lines 112, 149, 169 and 208, parity, connected Euler bound, genus and `IsConnected.two_sub_two_mul_genus`.

An object search of both pinned libraries found no port-map flow/area criterion, routing, limited-map sparsity, or stub-map carrier replacing these targets. The unrelated analytic `IsDisk` in Tau Ceti is a parametrized Euclidean disk and is not a match. Searching main and open roadmap heads found the overlapping class targets discussed in R02. The new stub carrier is distinct from PlanarMaps’ fixed-point-free carrier and from the three-involution presentation of a surface. The main PlanarMaps scope and UniformInfinitePlanarTriangulation scope assign the finite map carrier to PlanarMaps; neither supplies the arbitrary-stub flow criterion.

Overlap check: read PlanarPricesInPositiveCharacteristic, EdgeSeparatorsOfMinorSparseGraphs, ArithmeticTensorPricesPartII, PlanarMaps on main and the described addition at pull request 7764, and UniformInfinitePlanarTriangulation; port-map vocabulary belongs to ArithmeticTensorPricesPartII, limited/sparse predicates and the class statements to PlanarPricesInPositiveCharacteristic (R02), minor-sparsity and rotation-genus comparison to EdgeSeparatorsOfMinorSparseGraphs, and map carriers/Euler theory to PlanarMaps. The stub extension is this package’s PlanarMaps addition; the competing §1.8 numbering is C01. The nearest-results/headings list supplied no additional roadmap.

### Supplier resolutions and order

NoPatchRuleByDiagonalization has a readable retained design at `packages/NoPatchRuleByDiagonalization/design/README.md`, with §§1.3, 2.1, 2.2 and 4.1. These were read; they contain the cited scales, arbitrary-list flows, zero-terminal panels, minor comparison and named classes. Its publishable README and current open head were not available, so the table distinguishes design resolution from current-head verification. The absence of that head is not reported as nonexistence of the roadmap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | YoungIntegrationAndRoughPaths §3.1 | yes, main, line 333 | yes | signature and Chen identity; rational polygon embeds in real plane |
| 1.1 | YoungIntegrationAndRoughPaths Layer 3 | yes, main | yes | signature/Lévy-area comparison |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | retained design, line 145 | yes in design | finite rational forms; extension to no 2-torsion proved here |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | yes, PR 6991, line 683 | yes | four-port involution and area identity |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes, PR 7654, line 140 | yes | limited maps; panel has positive terminal count there |
| 1.3 | NoPatchRuleByDiagonalization §2.1 | retained design | yes in design | arbitrary-list notions |
| 2.1 | NoPatchRuleByDiagonalization §2.1 | retained design | yes in design | flows and boundary sums |
| 2.6 | PlanarMaps §1.2 | yes, main, line 262 | yes | connectedness and planarity |
| 2.6 | PlanarMaps Layer 1, stub addition | supplied unit §1.8 | yes | addition checked, distinct from PR 7764’s §1.8 |
| 3.1 | NoPatchRuleByDiagonalization §2.1 | retained design | yes in design | open lift along a list |
| 3.2 | NoPatchRuleByDiagonalization §4.1 | retained design, line 351 | yes in design | names (OL); assigns later route to Part II |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes, PR 7654 | yes | also owns theorem: R02 |
| 3.2 | GraphSearchStructure §4.2 | yes, main, line 518 | yes | finite connected simple-graph spanning-tree comparison |
| 3.3 | NoPatchRuleByDiagonalization §2.1 | retained design | yes in design | includes panels with zero terminals |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes, PR 7654 | yes | connected partitions, arcs and limitation |
| 4.3 | NoPatchRuleByDiagonalization §4.1 | retained design | yes in design | names (SR) |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes, PR 7654 | yes | overlapping supplied theorem: R02 |
| 4.3 | NoPatchRuleByDiagonalization §2.2 | retained design, line 175 | yes in design | simple minor on nonempty blocks; two arcs per edge |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | yes, PR 7764, line 75 | yes | labelled connected families and minor-sparsity |
| 4.4 | PlanarMaps §1.2 | yes, main | yes | connected genus |
| 4.4 | PlanarMaps §1.5 | yes, main, line 372 | yes | route gives E−V+1 and F−1 over F2; rational argument supplied here |
| 4.4 | PlanarMaps Layer 1, stub addition | supplied unit §1.8 | yes | deletion and isolated all-stub component |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §3.1 | yes, PR 7764, line 279 | yes | faces include isolated vertices |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §3.4 | yes, PR 7764, line 385 | yes | (3,2g)-minor-sparsity |
| 5.1 | NoPatchRuleByDiagonalization §1.3 | retained design, line 87 | yes in design | positive-scale special case |
| 5.1 | NoPatchRuleByDiagonalization §2.1 | retained design | yes in design | panels |
| 5.2 | NoPatchRuleByDiagonalization §2.1 | retained design | yes in design | panels |
| addition 1.8 | PlanarMaps §§1.1, 1.2 | yes, main, lines 202, 262 | yes | native supplier carrier and triple invariants |
| addition 1.8 | BelyiMaps §§0.1, 0.5, 0.6 via Tau Ceti | pinned declarations opened above | yes | carrier, cycle count and Euler/genus theorem are already implemented |

Mechanical outputs:

```text
depcheck: 74 roadmaps, 265 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against 7c6feffdfb46 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These outputs do not settle ownership or compensate for the unavailable base-roadmap head. No upward or cyclic edge was found in the resolved material. The comparisons with Young integration and spanning trees need no imported analytic or graph-search construction in the actual proofs.

Downstream use: disc criterion, 5 clauses: finite connected port map → Conventions/1.2; distinct nonempty stub boundary → Layer 2 boundary net; flow area → 1.1/1.2; Euler count → 2.3(a); cyclic successor order → 2.3(b); the equivalence is 2.3(c) and `PortMap.isDisk_iff_counts`, with general rotation supplied by 2.6 and its theorem.

Downstream use: routing/open lift, 4 clauses: arbitrary stub subset → 3.2(a); duplicate-free enumeration → 3.2(a); linear flow lift → 3.1/3.2(a); prescribed zero-sum boundary values and equal areas → 3.1, yielding the supplied class in 3.2(b). No assumption of genus zero enters this route.

Downstream use: sparse minors, 5 clauses: k-test limitation → 1.2; arbitrary connected block partition → 4.1; one neighbour per arc → 4.1 contraction; slot estimate → 4.2; sharp global arc bound → 4.3. The final clause is absent from the Lean acceptance statement, as R01 records; the supplied 200-bound has the separate owner identified in R02.

Filed text: 9 sections compared (scope/notions, §§1–7, and motivation); departures: R04. The numbered mathematical statements are carried, sometimes as stronger targets with the filed case explicitly recoverable; statuses remain complete routes and proved source statements where filed as such. Part I’s old §2, §4 and §9 citations follow the retained design’s §1.3, §2.1 and §4.1. The PlanarMaps addition is moved from an extension of §1.2 to the new end-of-layer §1.8. EdgeSeparators’ filed §1 and §3 references resolve to §§1.1, 3.1 and 3.4. The reported random-sample totals are new experiments, not substitutes for the filed mathematical targets; their historical counts were not independently reproduced.

## Beyond the filed text

The substantive extensions are the no-2-torsion formulation of boundary sums, the disc criterion for arbitrary rotations, the rank characterization of limitation, arbitrary natural cable parameters and half as many cable tests. The source locators distinguish these from OAI’s torsion-free, port-map and scale-specific declarations. Additional small counterexamples and the supplier’s named carrier comparisons support them. R03 and R05 concern the cable extension; the broader criterion and genus result are also referred to the humans on scope.

Source independence: 21 target/prose passages compared with one source work, OAI26lib, across its modules; no copied prose established. OAI26lib accounts for all 15 explicit Locator paragraphs. Its module/section structure was compared: the roadmap splits DiskEuler’s functions, counts and labels, splits DiskRouting across routing and sparse minors, and separates grids from the cable argument. Dependencies force area/flow calculus before the criterion, routing before contraction, and contraction before the slot estimate; no unsupported copying of an expository chapter order was found.

Research link: The README connects this finite-map area theory to the diagonal patch-rule programme and its arithmetic consumers. OpenAI’s 2026 formal library supplies the routing, sparse-minor, cable and grid results. This describes the stated research connection, not an independent verification of the programme’s arithmetic end theorems.

Scope: POSSIBLY OUT OF SCOPE — The subject is combinatorics and finite-dimensional linear algebra. OAI26lib is the sole cited headline source, a non-refereed code repository; decision 1 covers its port-map criterion, routing, sparse minors, cables and grids. The arbitrary-rotation criterion and genus limitation are expressly written here and not carried by that source; no refereed source for those added headlines was supplied or verified. Their coverage by the decision needs a human determination.

## Not verifiable

- The author’s exact random samples (786, 729, 700 and other reported totals) lack their seed/data in the reviewed files. Independent deterministic tests are reported above instead; no claim is made to reproduce those particular histories.
- The full PlanarMaps addition/import closure could not elaborate because the main supplier imports an unavailable roadmap object. Only its exact required carriers plus the addition were elaborated successfully. No unpermitted roadmap build was attempted.
- The current published/package head of NoPatchRuleByDiagonalization was unavailable in the supplied main/open-head/package indexes. Its retained design and existing reports establish that it exists; the design resolves the cited statements, but is not a substitute for checking its eventual publication head.
- The conflicting PlanarMaps head at pull request 7229 was not fully compared with the addition. Main and the EdgeSeparators addition establish the concrete §1.8 collision in C01; no broader compatibility claim is made.
- Source licence files were not independently fetched; the manifest records Apache-2.0. The comparison above checks expression, not legal interpretation of that licence.
- The current SurfaceTopology head was not opened. R04 verifies deletion of filed citations, not the current truth of those external comparison claims.
- Automatic near-match search results included failed remote searches; these were not treated as proof of absence. The local object searches and declarations actually opened are the evidence used here.

Automatic checks set aside as false positives: the thirteen own Lean names reported absent from the libraries resolve in this package and elaborate; the PlanarMaps §1.8 revision-dependency alert conflates two different additions and is handled by C01, not by making this package depend on the other §1.8. The base-roadmap missing-name alert remains a head-verification limitation, not a claim of nonexistence.

## Source issues

- none

## For the human reviewers

- The arbitrary-rotation criterion (README §2.6) and genus limitation (§4.4) are marked written here; OAI26lib does not carry them. Please determine whether decision 1 covers these additional headlines or a refereed source is needed.
- The manifest describes OAI26lib as Apache-2.0, but this review did not reopen its licence files. The package’s elementary formal definitions use that development’s mathematical vocabulary; licence interpretation remains with the maintainers.
- R04 exposes a conflict between preservation of filed comparison citations and the package report’s claim that publication tooling refuses any SurfaceTopology mention. The review brief forbids it as a supplier, not as a non-supplier comparison.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "1c1a1ca75b6459288b325b4e37210dcdd6f4ddf0", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartII", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-4"} -->
