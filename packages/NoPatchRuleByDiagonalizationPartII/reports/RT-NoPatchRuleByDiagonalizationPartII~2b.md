<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42355#issuecomment-7947549596 -->
Red team round 2 pass b (claude) of 189c723

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The field is combinatorics (maps, flows, minors): mathematics. The only source is OAI26lib (the repository openai/math, a Lean development, unrefereed; read at the cited commit). It carries the central notions and the headlines 3.2(a), 4.3, 5.1(c) and 5.2, which the maintainers' decision 1 meets. The headlines 2.3(c), 2.6(b), 4.4(b) and the unit added to PlanarMaps are written here: the library does not carry them and no refereed source is cited. The repository's owner is not the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 1 source (the module headers of Disk, DiskEuler, DiskRouting, DiskCable and DiskWindow of OAI26lib, the section comments on run labels, on contraction and on the minor edge bound in DiskEuler and DiskRouting, and the six docstrings of Disk.lean, against the README's introduction, 2.4, 3.2, 3.3, 4.1, 4.2, 5.1 and the docstrings of `Suggested.lean`), none shared beyond formulas and runs of at most four words; DiskBasic.lean has no docstring; largest share OAI26lib, 15 of 15 Locator lines; contents compared with OAI26lib's files: independent (Layer 3 joins the first half of DiskRouting with DiskWindow, Layer 4 takes its second half with DiskSpec, and 2.3, 2.6, 3.3(b) and 4.4 have no counterpart; the order of the layers is forced by the needs of 2.2 on 1.1, of 3.2 on 1.1 and 1.2, of 4.1 on 3.2 and of 5.1 on 4.3).

**Research link:** 3.2 and 4.3 are the complete routes of the open-lift and sparse-minor classes that the formal library of the OpenAI Math Release (OpenAI, 2026, unrefereed) feeds into the diagonal argument by which NoPatchRuleByDiagonalization proves the failure of the patch rule; rests on the README Summary and the header of Disk.lean in OAI26lib. No refereed article is named.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headlines 2.3(c), 2.6(b), 4.4(b) and the unit added to PlanarMaps are written by the roadmap itself, with no refereed source. No finding. The one finding of round 1 (both passes) is repaired at this head, and the repair introduced no error: the new Comparison of 2.2, the new sentence of 3.3(b) and the new Lean statement of 4.4 were recomputed and hold. The full pass was run again; every theorem, Check and worked example that could be recomputed agrees. One small correction (the id shared with another open addition to PlanarMaps) and one format note, neither blocking.

Source independence: 14 passages compared with 1 source (the module headers of Disk, DiskEuler, DiskRouting, DiskCable and DiskWindow of OAI26lib, the section comments on run labels, on contraction and on the minor edge bound in DiskEuler and DiskRouting, and the six docstrings of Disk.lean, against the README's introduction, 2.4, 3.2, 3.3, 4.1, 4.2, 5.1 and the docstrings of `Suggested.lean`), none shared beyond formulas and runs of at most four words; DiskBasic.lean has no docstring; largest share OAI26lib, 15 of 15 Locator lines; contents compared with OAI26lib's files: independent (Layer 3 joins the first half of DiskRouting with DiskWindow, Layer 4 takes its second half with DiskSpec, and 2.3, 2.6, 3.3(b) and 4.4 have no counterpart; the order of the layers is forced by the needs of 2.2 on 1.1, of 3.2 on 1.1 and 1.2, of 4.1 on 3.2 and of 5.1 on 4.3).

Research link: 3.2 and 4.3 are the complete routes of the open-lift and sparse-minor classes that the formal library of the OpenAI Math Release (OpenAI, 2026, unrefereed) feeds into the diagonal argument by which NoPatchRuleByDiagonalization proves the failure of the patch rule; rests on the README Summary and the header of Disk.lean in OAI26lib. No refereed article is named.

Scope: POSSIBLY OUT OF SCOPE — the field is combinatorics (maps, flows, minors): mathematics. The only source is OAI26lib (the repository openai/math, a Lean development, unrefereed; read at the cited commit). It carries the central notions and the headlines 3.2(a), 4.3, 5.1(c) and 5.2, which the maintainers' decision 1 meets. The headlines 2.3(c), 2.6(b), 4.4(b) and the unit added to PlanarMaps are written here: the library does not carry them and no refereed source is cited. The repository's owner is not the pull request's author.

## Round 1, finding by finding

**F01 of pass a and F01 of pass b (P2, the same finding: two comparison passages of the filed text, board issue 40722, §2 Comparison and §4 Remark, were not carried): repaired.**

- First passage. 2.2 now has a Comparison paragraph (README line 161): "ker B is the space of rational flows on the multigraph of G … that may leave the graph through the stubs t_i", "C is the space of functions on the faces cut at t", "∂ is their boundary map", "the dimension count of (b) says exactly that ∂ maps C onto ker B: the boundaries of face functions fill the flows", "The route of PlanarMaps §1.5 shows the same for a planar map without stubs and over the field with two elements", "What is OAI26lib's own … is the area identity as the definition of a disk, the equivalence (b) and the labels of 2.4 and 2.5". The *Needs:* line of 2.2 (line 155) and the Dependencies of Layer 2 (line 263) cite PlanarMaps §1.5. Witness that the new text is true: on 300 random boundary nets (1 to 4 vertices, 1 to 4 distinct stubs in random order) ∂ maps a basis of C into ker B, ∂c(d) = c(flip d) − c(d) at every dart off t, dim C − rank ∂ = 1, and rank ∂ = dim ker B exactly when dim C + #V = dim A + 1 (172 of the 300 satisfy the count; 0 violations). PlanarMaps §1.5 on main states dim Z = E − V + 1, face boundaries spanning dimension F − 1, and equality by Euler's formula, over ZMod 2, as cited.
- Second passage. 3.3(b) (line 321) now ends: "For k ≥ 1 a window is a boundary net along its ports, and by 2.3 and 2.6(c) it is a disk along them exactly when, as a map with stubs, it is a disc with boundary s in the sense of PlanarMaps §1.8; read so, (a) with (b) replaces a sub-disc without terminals of a panel by any window without terminals that is a disc with a boundary of the same length, wired to the rest as before." The *Needs:* line of 3.3 (line 325) lists 2.3 and 2.6. True: a window is finite, nonempty and connected with distinct stubs, so for k ≥ 1 it is a boundary net; the one-vertex window with ports (v, 0), (v, 1), (v, 2) is a disk and has #V − E + F₀ = 1 with the ports in φ-order, and with ports (v, 0), (v, 2), (v, 1) it is neither (recomputed). The restriction to k ≥ 1 is needed (2.3 and the discs of the added unit ask b ≥ 1) and the Check "No ports" covers k = 0.

**C01 of both passes (the Lean statement of 4.4 did not carry the integrality of (c)): repaired.** `PortMap.exists_limited_twice_totalGenus` now reads `∃ g : ℕ, (2 * g : ℤ) = 2 * G.componentCount - ((Fintype.card V : ℤ) - G.edgeCount + TauCeti.orbitCount G.facePerm) ∧ G.Limited (2 * g)`. True: on 600 random port maps on 0 to 5 vertices, connected or not, 2c − χ is even and nonnegative (values 0: 412, 2: 140, 4: 44, 6: 4) and equals the rank of the area form on closed flows, so the map is limited by it (4.4(a)).

**C02 of pass a, C03 of pass b (the id PlanarMaps §1.8 is taken by two additions): not edited, still so.** It is C01 below; neither review asked for an edit.

**C03 of pass a (the stub deletion restates a first-return map of the neighbouring addition): not edited, reason holds.** The section "Deleting and contracting an edge" exists only at the head of the open pull request that adds EdgeSeparatorsOfMinorSparseGraphs, not on main, so the unit cannot cite it; the Scope paragraph (line 523) states the relation.

**N01 of pass a: repaired.** Conventions (line 23): "They are defined in PlanarMaps §1.8, at the end of PlanarMaps Layer 1"; contracts (line 566): "§1.8, at the end of Layer 1".

**N02 of pass a, C02 of pass b (the Needs lines cite the layer, not the id): kept, reason verified.** On a copy of the README, the *Needs:* line of 2.6 written `PlanarMaps §§1.2 and 1.8` makes the section check report the citation of PlanarMaps §1.8 as unresolved, because main has no such section yet. The layer form with the section's title is the form that resolves today.

**N03 of pass a: repaired.** Scope (line 523): "BelyiMaps §§0.1, 0.5 and 0.6 … used by the addition PlanarMaps §1.8 only, through the Tau Ceti declarations it names". BelyiMaps on main has the units 0.1 (the carrier), 0.5 (cycle data) and 0.6 (Euler characteristic and genus).

**N01 of pass b: repaired.** The *Needs:* line of 3.2 (line 296) lists 2.6 and the Dependencies (line 342) say "2.3 and 2.6 for its comparison".

No repair introduced a new error.

## C01 — Two open additions take the id PlanarMaps §1.8; the second to merge renumbers its addition and its citations

The unit of this package is `### 1.8 Maps with stubs and discs with a boundary`; the open pull request that adds EdgeSeparatorsOfMinorSparseGraphs adds `### 1.8 Deleting and contracting an edge` to the same layer of `TauCetiRoadmap/PlanarMaps/README.md` (read at its head 35a6ed3). On main the last unit of Layer 1 is 1.7, so 1.8 is the right id for each alone. The README cites "PlanarMaps §1.8" in prose in eleven places (Conventions, 2.6(c), 3.3(b), 4.4(c) and its route, Scope, contracts). Nothing to change now.

## N01 — Five Checks use sections that their *Needs:* lines neither list nor mark as used by the Check only

The Checks of 4.1 and 4.3 use the grids of 5.2, the Checks of 5.1 use the one-row grids of 5.2, the Check "Small grids" of 5.2 and the Check "The count alone does not decide" of 2.2 use 2.3. None creates a cycle (5.2 needs only 1.1 and 1.2; 2.3 needs 2.2 for its statement, and 2.2 uses 2.3 in a Check only). A phrase such as "5.2 (Check only)" on these lines would say so.

## Declarations of `Suggested.lean`

All 360 lines read. Context: the file is `noncomputable section` with `open Classical Equiv`; the two `namespace PortMap` blocks have `variable {V : Type*} (G : PortMap V)`, the `namespace MapWithStubs` block has `variable {D : Type*} [Fintype D] [DecidableEq D] (M : MapWithStubs D)`; every other binder is in the declaration's own signature. The elaborated types supplied for this round were compared with the README statements; no Lean was run.

| declaration | README | context and binders | compared or computed | result |
|---|---|---|---|---|
| `PortMap` (`partner`, `involutive`) | Conventions | `V : Type*`; darts `V × Fin 4` | involution with fixed points allowed | as README |
| `wedge`, `area` | 1.1 | none | unit square: 1 + 0 − 1 + 1 + 0 + 1 = 2; (1,0),(0,1): 1, swapped: −1 | as README |
| `totalArea` | Conventions | `[Fintype V]` explicit | one-vertex torus, flow (1,0),(0,1),(−1,0),(0,−1): 2 | as README |
| `PortMap.Connected` | Conventions | `G` | empty `V`: vacuous, true; two vertices of stubs: false | as README |
| `PortMap.IsFlow` | 1.2 | `G`, `[AddCommGroup A]` | ℤ/2 flow 1, 1, 0, 0 with l = ((v,0)) is a flow | any group, any list, as README |
| `PortMap.IsDisk` | Conventions | `[Fintype V]` explicit | one vertex: ports 0,1,2 true; 0,2,1 false; ((v,0),(v,0)) true | as README |
| `PortMap.Limited` | Conventions | `[Fintype V]`, test into `Fin k → ℚ`, on the first coordinate | torus: rank 2, limited by 2, not 1 | as README |
| `PortMap.IsConnectedPartition` | 4.3 | `p : V → I` | chain kept inside the fibre; empty fibres allowed | as README |
| `PortMap.arcs` | 4.3 | `S : Finset I` | G(1,1), singletons: 8 | as README |
| `PortMap.IsPanel` | Conventions | `[Fintype V]`, `terminal : V → Option (Fin b)`, any `b` | one vertex, b = 0: panel | as README |
| `PortMap.rot`, `PortMap.facePerm` | 2.3 | `rot` does not mention `G` | ports 0,1 paired: (v,0)→(v,2)→(v,3)→(v,0), (v,1) fixed | φ = rot ∘ partner |
| `PortMap.edgeCount` | 2.3 | `[Fintype V]` | non-fixed darts are even in number, the division is exact | as README |
| `cyclesAvoiding`, `FollowsInOrder` | 2.3 | `[NeZero b]` on the second | b = 1: k is the cycle length; one vertex, t = ports 0,2,1: fails at i = 0 | as README |
| `PortMap.isDisk_iff_counts` | 2.3(c) | `[Fintype V]`, connected, `[NeZero b]`, `t` injective, stubs | 500 random connected port maps, 234 disks, 0 disagreements | true as typed |
| `MapWithStubs` (`σ`, `α`, `α_involutive`) | Conventions, 2.6 | `[Fintype D] [DecidableEq D]` | as the added unit of PlanarMaps, in this roadmap's namespace | as README |
| `MapWithStubs.facePerm`, `.Connected`, `.edgeCount` | 2.6 | section variables | `σ * α`; nonempty and transitive | as README |
| `MapWithStubs.IsFlow`, `.cycleList`, `.totalArea`, `.IsDisk` | 2.6 | section variables | degree 3: wedge(p,q) against −wedge(p,q); the representative `c.out` is harmless on flows (1.1(b)) | as README |
| `MapWithStubs.isDisk_iff_counts` | 2.6(b) | connected, `[NeZero b]`, injective, stubs | 500 random connected maps with stubs on at most 9 darts, 410 disks, 0 disagreements, and agreement with "χ = 2 and order" | true as typed |
| `PortMap.IsRouting` | 3.1 | `[Fintype V]` | ((v,0),(v,0)): x ↦ (x(v,0),0,0,0) is a routing | as README |
| `PortMap.exists_routing` | 3.2(a) | `[Fintype V]`, connected, `S` a set of stubs | the route's construction run on 400 random connected maps: 400 routings, 0 failures | true as typed |
| `PortMap.card_arcs_le_of_limited` | 4.3 | `[Fintype V]`, `[Fintype I]`, `S : Finset I` | route recomputed by hand (table below) | as README |
| `PortMap.componentCount` | 4.4 | no `Fintype` in the definition; the theorem has it | one vertex of stubs: 1; empty: 0 | as README |
| `PortMap.exists_limited_twice_totalGenus` | 4.4(b), (c) | `[Fintype V]` | 600 random maps: rank = 2c − χ, even | true as typed |
| `neighbour`, `cableTerminal` | 5.1 | `Fin L → Bool` | a + i·n + j < a + L·n | as README |
| `IsCableAssembly` | 5.1 | all binders explicit | L = n = 1, a = 0 with two terminal-0 vertices: two involutions satisfy it (the README's Check) | as README |
| `limited_of_isCableAssembly` | 5.1(c) | `[∀ p, Fintype (V p)]`, panels | (L,n,a) = (3,1,0), (3,1,1), (3,2,0): rank 2, form vanishes on the kernel of the 12 tests; `2 ^ L * L / 2` exact | true as typed |
| `gridPartner`, `grid`, `gridTerminal` | 5.2 | real bodies; `involutive` proved | counts (n+1)(m+1), 2nm+n+m, nm+1 for n, m ≤ 2 | as README |
| `grid_isPanel` | 5.2 | `hb : b ≤ m + 1` | n, m ≤ 2, every b ≤ m + 1: disk; reversed list at b = 3: not a disk | true as typed |

Headline theorems (README lines 7 to 10): the disc criterion (`PortMap.isDisk_iff_counts`, `MapWithStubs.isDisk_iff_counts`), routing (`PortMap.exists_routing`), sparse minors (`PortMap.card_arcs_le_of_limited`, `PortMap.exists_limited_twice_totalGenus`), cables and grids (`limited_of_isCableAssembly`, `grid_isPanel`). All are stated; none goes through a stand-in; the classes (OL) and (SR) are statements of PlanarPricesInPositiveCharacteristic §2.2 and are cited. No padding: every definition is used by a stated theorem; no `example`, no boundary-case theorem, no `set_option`, no sorry'd data, `theorem` throughout.

## The adversarial pass

Exact rational arithmetic on my own samples; hand computations where a value is small.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, φ and areas | ports 0,1 paired; unit square | φ: (v,0)→(v,2)→(v,3)→(v,0); flip∘rot fixes (v,0); area 2 | agree | none |
| 1.1(a)–(c) and Checks | (1,0),(0,1); square rotated, reversed, side 2 | 1 = 0 + 0 + 1; −1 swapped; 2; −2; 8 | agree | none |
| 1.2(a), (b), Checks | ℤ/2 flow 1,1,0,0; ℤ/3 | value 1 at the stub (v,1), sum over l = 1; 2u = 0 ⇒ u = 0 | hypotheses exact | none |
| 1.2(d) | one-vertex torus along its four darts, along () | both sides the same four vectors; closed flow of area 2 | stubs needed | none |
| 1.3(a)–(c), Checks | empty piece; disconnected piece; fixed point of ψ | join connected, indices not joined; one index, join disconnected; stub stays | agree | none |
| 2.1(a), Checks | one vertex, t = ((v,0)); two vertices of stubs | A = ⟨1_(v,0)⟩, C constants, ker B = 0; 𝒟 not injective, B not onto | agree | none |
| 2.2(a) | m = 3, x = (1,1,−2), y = (0,1,−1), c = (0,1,2) | 1 − 1 + 1 = 1 and 0 + 3 − 2 = 1; variant Σ c_i y_i = −1 | agrees | none |
| 2.2(b), route | the step c′ = c − (s∘v)/2 + (r − z_0) | c′(φd) − c′(d) = c(e) + x(e) − c(d) − (s(v e) − s(v d))/2 = 0 for e = flip d; c′(t_i) = z_i + r − z_0 | route closes | none |
| 2.2 Comparison (new) | 300 random boundary nets | image in ker B, kernel the constants, count ⟺ onto: 0 violations, 172 with the count | holds | none |
| 2.3(c) | 500 random connected port maps; one vertex in and out of order; the genus-one map of 3.2 | 234 disks, 0 disagreements; areas 1 and −1; φ one 8-cycle, #V − E + F₀ = −1 | agrees | none |
| 2.4(b), (c) | 2-cycle without marks; mark of large key; the counting identity | labels (0,0,none), (0,1,none); root(d) = d unmarked; for d marked i, g(πd) = [i = j] = w_j(d) | agree | none |
| 2.5 | 400 random nets with random keys, marked keys least; one vertex, t = 0,1,2 and 0,2,1 | 213 disks, 0 disagreements; 3 + 1 = 3 + 1, marks 1, 2, 0 against 2 | agrees | none |
| 2.6(b), (c) | 500 random connected maps with stubs; degree 1; degree 2 with t = (0,1) and (0); a loop with two stubs | 410 disks, 0 disagreements with (b) and with "χ = 2 and order"; 1 − 0 + 0 = 1; 1 − 1 + 1 = 1 with the stubs in φ-order | agrees | none |
| added unit, χ = χ(M°) + 2z, dichotomy | four stubs; loop with two stubs on `Fin 4`; the count of faces made of stubs | 2 = 0 + 2; φ = (0 2 3), 1 fixed, χ = 2 = χ(M°); a φ-cycle of stubs is a σ-cycle of stubs, so F = F° + z | agrees | none |
| 3.1 | l = ((v,0),(v,0)) | routing to the zero flow; no open lift for ((1,0),(−1,0)) | duplicate-free needed | none |
| 3.2(a) | the route run on 400 random connected port maps (1 to 5 vertices), random S, random inputs with vanishing boundary sums; V empty | list enumerates S; Rx agrees on l, is a flow with boundary l, total area = boundary area: 400 of 400 | agrees | none |
| 3.3(a), (b) | port fixed by ψ; one-vertex windows in and out of order | value 0 on both sides; disk and disc with boundary agree | agrees | none |
| 4.2 | the area of a row with two slots (t,0),(0,t),(s,0),(0,s); the colour count; #I = 3; 1,000 copies | cross terms ts − ts = 0, area t² + s²; 54·⌊n/2⌋·3^(#I−3) ≥ (n − 1)·3^#I; 54 ≤ 54 + 27; rank 0 with 1,000 > 109 | 109·#S + 54k | none |
| 4.1, 4.3 | G(1,1), G(2,3); a list whose members lie off S | 8 arcs; 17 edges, 34 arcs; the balance at j is unaffected when i ∉ l(j) | agrees | none |
| 4.4(a), (b), (c) | torus, figure eight, empty map; 600 random port maps; a bridge unpaired | 2(st′ − ts′), rank 2; 0; 0; rank = 2c − χ, even, in 600 of 600; closed flows of dimension E − #V + c in all; bridge: F + 1, E − 1, c + 1, Γ unchanged | agrees | none |
| 5.1(c) and Checks | (L,n,a) = (2,2,0) unreversed and reversed; (3,1,0), (3,1,1), (3,2,0); (1,2,1), (2,1,1), (1,1,0); L = 0; n = 0 | unreversed: rank 2, does not vanish on the kernel of 8 or of 4 tests; reversed: rank 0; L = 3: rank 2, vanishes on the kernel of 24 and of 12 tests; the others rank 0 | agrees | none |
| 5.2 and Checks | n, m ≤ 2, b ≤ m + 1 (b = 0 included); reversed at b = 3 | disk in all; reversed fails for n = 0, 1, 2; #V − E + F = 2 | agrees | none |

Dependency check, output: `depcheck: 79 roadmaps, 286 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).

Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)` then `sections: 0 finding(s)`.

## Supplier citations

Read again this round, on main or at the open heads named in the section check's output.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.2 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | four darts at the ports 0 to 3, an involution with stubs, connectedness, the area identity along distinct stubs; scales |
| Conventions, 1.2, 1.3, 2.1, 3.1, 3.3, 5.1, 5.2 | NoPatchRuleByDiagonalization §2.1 | yes (open head) | yes | flows exposed on any list in ℚ and ℚ², disks, open lifts, panels for every b; (a) boundary sums; the Checks on a repeated dart and on non-stubs |
| 5.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, N = 2^L, processors, neighbours |
| 4.3 | NoPatchRuleByDiagonalization §2.2 | yes | yes | (b): a k-sparse map has at most 100(#s + k) edges in the minor of blocks |
| 3.2, 4.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) and (SR) named, as PlanarPricesInPositiveCharacteristic §2.2(a), (b) |
| Conventions, 1.2, 3.2, 4.1, 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes (open head) | yes | limited maps, connected partitions with the leaving darts made stubs, arcs, sparse up to k with 200(#s + k); (a), (b); a panel is limited by 0; its Check on the one-vertex torus |
| 1.1 | YoungIntegrationAndRoughPaths §3.1 | yes (main) | yes | Chen's identity for p < 2 |
| 1.1 | YoungIntegrationAndRoughPaths Layer 3 | yes (main) | yes | its Examples; comparison only |
| 2.2, 4.4 | PlanarMaps §1.5 | yes (main) | yes | dim Z = E − V + 1, face boundaries spanning dimension F − 1, over ZMod 2 |
| 2.6, 4.4 | PlanarMaps §1.2 | yes (main) | yes | connectedness, Euler characteristic, genus, `IsPlanar` (connected with χ = 2) |
| 2.6, 3.3, 4.4 | PlanarMaps Layer 1 (the added unit, §1.8) | in the package's addition | yes | χ = V − E + F, χ = χ(M°) + 2z, the dichotomy, discs with a boundary for b ≥ 1 |
| 3.2 | GraphSearchStructure §4.2 | yes (main) | yes | spanning trees; comparison only |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | yes (open head) | yes | (c, k)-minor-sparsity and labelled partitions, counted on the labels with nonempty parts, which the comparison allows in both directions |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §3.1 | yes | yes | rotation systems; 2Γ(σ) = 2c − n + e − F with isolated vertices counted in c and F |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §3.4 | yes | yes | (3, 2g)-minor-sparse from rotation genus at most g |
| added unit | PlanarMaps §§1.1, 1.2 | yes (main) | yes | `CombinatorialMap`, `toPermutationTriple` with third component (α σ)⁻¹, φ = σ α |
| added unit | Tau Ceti (BelyiMaps 0.1, 0.5, 0.6) | at the pin | yes | `TauCeti.PermutationTriple.ofTwo`, `TauCeti.orbitCount`, `TauCeti.orbitCount_conj`, `TauCeti.PermutationTriple.eulerChar`, `even_eulerChar`, `IsConnected.eulerChar_le_two`, `IsConnected.two_sub_two_mul_genus` |

The added unit: its heading and form are those of the last unit of the layer on main (`### 1.7`), it is stated for any rotation and not for port maps, its declarations state what its text states, it has no record line, and no roadmap on main or at an open head states maps whose involution fixes darts (searched by object: maps with stubs, stub deletion, half-edges, legs). The bipartite ribbon graphs of the pinned Tau Ceti are another object.

## Verified sound

- Read: 39 declarations (all 360 lines), 18 numbered sections with their 18 "Prove" targets and the Conventions (all 583 lines), the added unit and its 14 declarations.
- Locators: 15 Locator lines, each of their declaration names (about 145) found in the named file of OAI26lib at the cited commit; the forms the README says are narrower in the library are so (`IsAddTorsionFree` for the vanishing at stubs, the bound 200(#s + k) in `length_bound`, with the factor 54 in the colour count before it, N·L tests in `joinCables_limited`, runs with `priority` and `Ordered.each` with exactly one element marked 0).
- Checks: 48 of the README's 49 tested (four of them, the random samples of 2.3, 2.6, 3.2 and 4.4, on independent samples with the same conclusions), 3 of the 4 of the added unit.
- Sibling citations: 17 rows above. Pinned names opened: 10 of Mathlib (`LinearMap.finrank_range_add_finrank_ker`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`, `Module.finrank_prod`, `Module.finrank_pi`, `LinearMap.finrank_le_finrank_of_injective`, `IsAddTorsionFree`, `Equiv.Perm.SameCycle.setoid`, `Function.minimalPeriod`, `Function.Involutive.toPerm`, `finRotate`, each in the file the README names where it names one) and 3 of Tau Ceti (`SimpleGraph.hypercube` on `Fin d → Bool`, `SimpleGraph.hammingGraph_adj`, `SimpleGraph.hammingGraph_connected`), besides those of the last row above.
- Ownership: cable assemblies, run structures, boundary nets, partial mergers, routings, the genus bound and grids as panels were searched in the roadmaps on main and at the open heads; no other owner. No declaration shares a fully qualified name with a roadmap file read.
- Policy: no pull-request number, process narrative, machine path or source line number in the README, the Lean file or the added unit; the pull request changes only the package folder.
- Settled matter, not re-raised: the filed citations of SurfaceTopology (board issue 40722, §2 and §5 Comparisons) were marked not actionable in the package's second repair, because that roadmap may not be named; the reason holds.

Filed text: 7 sections compared; departures: none

## Not verifiable

- That `Suggested.lean` and the declarations of the added unit elaborate: no Lean is run in this pass; the repair reports an elaboration with seven `sorry` warnings and no other message.
- The sample sizes the README quotes (786 and 388 in 2.3, 729 and 580 in 2.6, 310 in 3.2, 700 in 4.4, 3,000 in the added unit) depend on the sampler; the two random experiments of 2.4 (300 structures, 2,784 ordered structures) were not recomputed, their statements were checked by reading the route.
- The assignment of this part's sections to the parts III to X in "Downstream consumers": those parts are neither on main, nor open pull requests, nor packages on the board, so nothing can be compared; the README calls them planned.

## Source issues

- none

## For the human reviewers

- Scope: 2.3(c), 2.6(b), 4.4(b) (README lines 168, 231, 405) and the unit added to PlanarMaps are marked "written here"; the only reference (line 583) is OAI26lib, unrefereed. Whether the maintainers' decision 1 reaches them is theirs to say.
- Licence: `wedge`, `area`, `PortMap.IsFlow`, `PortMap.IsDisk`, `PortMap.Limited`, `PortMap.IsPanel`, `PortMap.arcs` and `PortMap.exists_routing` of `Suggested.lean` agree in statement, and partly in name, with `Diagonal/Disk.lean`, `SeparatorSpec.lean` and `DiskRouting.lean` of openai/math (Apache-2.0).
- Licence: `sources.toml` records the library's repository under the licence class "author-page"; the repository is a company's, and the library is machine-written.
- Filed citations: the filed text (board issue 40722, §2 and §5 Comparisons) cites SurfaceTopology Layers 5, 7 and 10; the README keeps the mathematics without the name. An exception or a waiver is a maintainer's decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "189c7236f26054ab181c7ca70daca6a531be2bb0", "job": "RT-NoPatchRuleByDiagonalizationPartII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
