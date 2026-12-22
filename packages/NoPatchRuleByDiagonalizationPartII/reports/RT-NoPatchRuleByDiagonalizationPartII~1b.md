<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42355#issuecomment-7942597450 -->
Red team round 1 pass b (claude) of 70a6c48

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: combinatorics of maps and linear algebra, mathematics. OAI26lib (github.com/openai/math, an unrefereed Lean repository, verified from its files) carries the central notions and the headlines 2.2, 2.5, 3.2, 4.3, 5.1, 5.2, which decision 1 meets. The headlines 2.3(c) in counts, 2.6(b), 4.4(b) and the PlanarMaps addition are written here; the README cites no refereed source for them and the library does not carry them. Whether decision 1 reaches them is the maintainers' to say.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 16 passages compared with 1 source (the module and section docstrings of Disk, DiskEuler, DiskRouting, DiskCable and DiskWindow against the README's introduction, 2.2, 2.4, 3.2, 4.1, 4.2, 5.1 and eight docstrings of `Suggested.lean`), none shared beyond formulas and runs of at most four words; largest share OAI26lib, 15 of 15 Locator lines; contents compared with OAI26lib (the files DiskBasic, DiskEuler, DiskRouting, DiskWindow, DiskCable, DSLGrid): independent, since Layer 3 joins the first half of DiskRouting with DiskWindow, Layer 4 takes its second half, and 2.3, 2.6 and 4.4 have no counterpart; the order of the layers is forced by the Needs lines (2.2 needs 1.1, 3.2 needs 1.1 and 1.2, 4.1 needs 3.2, 5.1 needs 4.3).

**Research link:** 3.2 and 4.3 give complete routes for the open-lift and sparse-minor classes that OpenAI's formal library (2026, OAI26lib, Diagonal/DiskSpec) feeds into the diagonal argument of NoPatchRuleByDiagonalization; 2.6 and 4.4 relate it to Euler's formula for maps and to rotation genus. Rests on the README and the library text.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed comparison of the spaces of the disc criterion with the classical flow and face spaces, and its citation of PlanarMaps §1.5, are not carried in Layer 2

   A reader of Layer 2 is not told what the spaces A, ker B, C and the map ∂ are in classical terms, nor which part of the layer is the collection's own, although the filed text says both; and the layer loses a supplier citation the filed text makes.

   The filed text, §2 Comparison (board issue 40722), has three parts. The first (maps with stubs, discs with a boundary, the dichotomy "one vertex without edges, or planar stub deletion") is carried in 2.6 and the addition. The third (the drawing in a closed disc is not proved and not used) is carried in "Scope and ownership". The second is carried nowhere: that ker B is the space of rational flows of the multigraph of G that may leave through the stubs t, that C is the space of functions on the faces cut at t and ∂ their boundary map, that the dimension count of §2(b) says that boundaries of face functions fill the flows, as face boundaries span the cycle space of a planar map in the route of PlanarMaps §1.5 (there without stubs and over the field with two elements), and that the collection's own contributions are the area identity as the definition of a disc, the equivalence (b) and the labels with unique local checks. The filed Needs of §2 list "PlanarMaps §§1.1–1.2, 1.5" for this comparison. In the README, PlanarMaps §1.5 is cited only in 4.4 (its Needs, line 415, and route, line 417), for closed flows; the Needs lines of 2.1–2.5 (lines 135, 155, 176, 200, 218) cite no PlanarMaps section, and 2.6 (line 243) cites §1.2 and the addition only. A search of the README for "classical" finds only the edge bounds of 4.4.

   The filed §4 Remark has a sentence of the same kind that is carried only in part: that substitution of disc windows, read through §2(e), is the replacement of sub-discs without terminals of a disc by discs with the same boundary in the sense of the addition. 3.3(b) (line 319) keeps the substitution statement and drops this reading.

   Smallest repair: add a "Comparison." paragraph to 2.2 (or 2.3), in the roadmap's own words, stating the classical reading of ker B, C and ∂ and of the count 2.2(b), with the relation to PlanarMaps §1.5 as filed (no stubs there, coefficients in the field with two elements) and the sentence on what is the collection's own; add "PlanarMaps §1.5" to that section's Needs line and to the Dependencies paragraph of Layer 2, marked as used by the comparison; and add to 3.3(b) the clause that, by 2.3 and 2.6(c), such a replacement is that of a sub-disc without terminals by a disc with the same boundary in the sense of PlanarMaps §1.8. I checked the content to be restored on the one-vertex net of the Check of 2.1: ker B = 0 is the flow space of a graph with no edge and one exit, C is the constants on the one cut face, and 𝒟 is an isomorphism, as the count says.

**Summary.** Possibly out of scope: the headlines 2.3(c), 2.6(b) and 4.4(b) and the PlanarMaps addition are written here, with no refereed source and outside what the OpenAI library carries. That flag is for the maintainers and does not change the verdict. One finding (P2), a departure from the filed text: the comparison of the spaces of the disc criterion with the classical flow and face spaces, with its citation of PlanarMaps §1.5, is not carried in Layer 2. No mathematical defect was found: every headline statement was recomputed with exact rational arithmetic and holds, every Locator name is in the library file it names, every supplier section exists and states what is used, and both mechanical checks are clean. Three small corrections and one format note, none blocking.

## C01 — The Lean statement of 4.4 gives that 2Γ is a natural number, not that Γ is

Line 413 and the Conventions (line 26) say that `PortMap.exists_limited_twice_totalGenus` is "(b) with the integrality of (c)", and 4.4(c) says that Γ(G) is a natural number. The Lean conclusion is `∃ k : ℕ, (k : ℤ) = 2c − χ ∧ G.Limited k`: it gives 2c − χ ≥ 0 and says nothing of the parity of k, so an implementer who proves it has not proved that Γ is an integer. The parity does hold (on 1,000 random port maps with at most four vertices, 2c − χ was even every time, and equal to the rank of the area form). Either add the conjunct `Even k` to the Lean statement, or say in the two README sentences and in the docstring that the Lean statement carries the nonnegativity of 2Γ only.

## C02 — The Needs lines of 2.6 and 4.4 cite PlanarMaps Layer 1 as a whole for one section

Lines 243 and 415, and the Dependencies paragraphs of Layers 2 and 4 (lines 261, 436), cite "PlanarMaps Layer 1 (its section on maps with stubs and discs with a boundary)" where the statement and the route use one section, the addition, which the prose of the same sections cites by its id. A reader of the Needs line alone, and the tools that build edges from it, take this as a dependency on every section of that layer. When the addition is in PlanarMaps, these four places should cite it by its id, as 2.6(c) and 4.4(c) do.

## C03 — The addition and the addition of EdgeSeparatorsOfMinorSparseGraphs both take the id PlanarMaps §1.8; the second to merge renumbers its addition and its citations

At the head of the open pull request that adds EdgeSeparatorsOfMinorSparseGraphs, PlanarMaps §1.8 is "Deleting and contracting an edge". That roadmap is a supplier of this one (4.3, 4.4), so it merges first; this package's addition then takes the next id, and the citations of "PlanarMaps §1.8" on eleven lines of the README (lines 23, 26, 237, 245, 411, 417, 514, 521, 523, 544, 564) and the docstrings of `Suggested.lean` (lines 37, 38, 158) follow it. The sentence of "Scope and ownership" (line 521) that names both sections already tells them apart by title.

## N01 — The Comparison of 3.2 uses 2.6, which its Needs line does not list

Line 300 ends "(2.6)"; the Needs line of 3.2 (line 294) lists 2.3 for the comparison and not 2.6. Add 2.6 there, marked as used by the comparison, and in the Dependencies paragraph of Layer 3.

## Declarations of `Suggested.lean`

All 39 declarations, read in full. Context: namespace `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII`, `open Classical Equiv`, `noncomputable section`. The three `variable` lines are `{V : Type*} (G : PortMap V)` (twice, in `namespace PortMap`) and `{D : Type*} [Fintype D] [DecidableEq D] (M : MapWithStubs D)`. No section variable is a hypothesis: every `[Fintype V]`, connectedness, injectivity and stub hypothesis is a binder of the declaration that needs it (compared with the elaborated types; none lost).

| declaration | layer | binders beyond the section variables | instance computed | result |
|---|---|---|---|---|
| `PortMap` | 1 | `V : Type*` | one vertex, ports 0, 1 paired: an involution of 4 darts with 2 stubs | as Conventions |
| `wedge` | 1 | none | wedge((1,0),(0,1)) = 1 | as 1.1 |
| `area` | 1 | none | unit square 2; reversed −2; ((1,0),(0,1)) 1 | as 1.1 |
| `totalArea` | 1 | `[Fintype V]` | one-vertex torus, flow (1,0),(0,1),(−1,0),(0,−1): 2 | as Conventions |
| `PortMap.Connected` | 1 | none | empty map: true; two vertices with stubs only: false | as Conventions |
| `PortMap.IsFlow` | 1 | `A`, `[AddCommGroup A]`, `l`, `u` | values 1,1,0,0 in ℤ/2, l = ((v,0)): a flow, nonzero at the stub (v,1) | as 1.2 |
| `PortMap.IsDisk` | 1 | `[Fintype V]`, `l` | one vertex, four stubs: true along ports 0,1,2, false along 0,2,1 (1 against −1) | as 1.2 |
| `PortMap.Limited` | 1 | `[Fintype V]`, `k` | torus: form 2(st′ − ts′), rank 2, limited by 2 and not by 1 | as Conventions |
| `PortMap.IsConnectedPartition` | 4 | `I`, `p` | path u–v–w, blocks {u,w},{v}: false | as PlanarPricesInPositiveCharacteristic §2.2 |
| `PortMap.arcs` | 4 | `I`, `p`, `S : Finset I` | G(1,1), singletons: 8 | as Conventions |
| `PortMap.IsPanel` | 1 | `[Fintype V]`, `b`, `terminal` | one vertex with four stubs, b = 0 and b = 1: true | as Conventions |
| `PortMap.rot` | 2 | `V` only (does not mention `G`) | (v,3) ↦ (v,0) | as Conventions |
| `PortMap.facePerm` | 2 | none | ports 0,1 paired: (v,0)→(v,2)→(v,3)→(v,0), (v,1) fixed | rot ∘ partner, as Conventions |
| `PortMap.edgeCount` | 2 | `[Fintype V]` | G(2,3): 34 non-fixed darts, 17 | as Conventions |
| `cyclesAvoiding` | 2 | `X`, `φ`, `b`, `t` | G(n,m), b ≥ 1 top stubs: nm | F₀ of 2.3 |
| `FollowsInOrder` | 2 | `[NeZero b]` | b = 1: k the cycle length, holds; one vertex, t = ports 0,2,1: fails at i = 0 | order condition of 2.3(b) |
| `PortMap.isDisk_iff_counts` | 2 | `[Fintype V]`, `hG`, `[NeZero b]`, `ht`, `hstub` | 2,014 random nets, 924 disks: both sides agree | 2.3(c) |
| `MapWithStubs` | 2 | `[Fintype D] [DecidableEq D]` | D = {0,1,2}, σ = (0 1 2), α = 1 | as PlanarMaps §1.8 |
| `MapWithStubs.facePerm` | 2 | none | σ = (0 1 2 3), α = (0 1): (0 2 3), 1 fixed | σ α |
| `MapWithStubs.Connected` | 2 | none | empty D: false | as 2.6 |
| `MapWithStubs.edgeCount` | 2 | none | α = (0 1) on four darts: 1 | as 2.6 |
| `MapWithStubs.IsFlow` | 2 | `A`, `l`, `u` | degree-1 vertex, l = (0): only 0 | as 2.6 |
| `MapWithStubs.cycleList` | 2 | `u`, `d` | degree 3: (p, q, r) from 0 | as 2.6 |
| `MapWithStubs.totalArea` | 2 | `u` | degree 3, p + q + r = 0: wedge(p, q) from any dart | as 2.6 |
| `MapWithStubs.IsDisk` | 2 | `l` | degree 3: true along (0,1,2), false along (0,2,1) | as 2.6 |
| `MapWithStubs.isDisk_iff_counts` | 2 | `hM`, `[NeZero b]`, `ht`, `hstub` | 1,432 random connected maps with stubs on at most nine darts, 1,190 disks: both sides agree | 2.6(b) |
| `PortMap.IsRouting` | 3 | `[Fintype V]`, `l`, `R` | one vertex, l = ((v,0),(v,0)), x ↦ (x(v,0),0,0,0): a routing | as 3.1 |
| `PortMap.exists_routing` | 3 | `[Fintype V]`, `hG`, `S`, `hS` | V empty: l = [], any R; S empty: R = 0; one vertex, S = ports 0,2: l = ((v,0),(v,2)), R the restriction | 3.2(a) |
| `PortMap.card_arcs_le_of_limited` | 4 | `[Fintype V]`, `k`, `h`, `I`, `[Fintype I]`, `p`, `hp`, `S` | G(1,1): 8 ≤ 436; S empty: 0 ≤ 54k; empty fibres only raise #S | 4.3 |
| `PortMap.componentCount` | 4 | none | empty map 0; two vertices with stubs only 2 | c of 4.4 |
| `PortMap.exists_limited_twice_totalGenus` | 4 | `[Fintype V]` | empty map k = 0; torus k = 2; figure eight k = 0; 1,000 random maps: 2c − χ ≥ 0 and rank ≤ 2c − χ | 4.4(b); see C01 |
| `neighbour` | 5 | `L`, `p`, `i` | involution without fixed points | ν of 5.1 |
| `cableTerminal` | 5 | `a`, `L`, `n`, `i`, `j` | a + i·n + j < a + L·n; injective in (i, j) | as 5.1 |
| `IsCableAssembly` | 5 | `Gp`, `terminal`, `G` | n = 0: G the disjoint union; panels: first clause fixes the cable stubs, second every other dart | as 5.1 |
| `limited_of_isCableAssembly` | 5 | `[∀ p, Fintype (V p)]`, `hp`, `hG` | (L,n,a) = (3,1,0), (3,1,1), (3,2,0): form of rank 2, killed by the 12 tests; L = 0: bound 0 | 5.1(c) |
| `gridPartner` | 5 | `n`, `m` | ((0,0),0) fixed; ((0,0),1) ↦ ((0,1),3) | as 5.2 |
| `grid` | 5 | `n`, `m` | involutivity proved in the file | as 5.2 |
| `gridTerminal` | 5 | `n`, `m`, `b` | (0, j) ↦ j for j < b | as 5.2 |
| `grid_isPanel` | 5 | `hb : b ≤ m + 1` | n, m ≤ 2, every b ≤ m + 1 (b = 0 included): disk; reversed list fails for b = 3 | 5.2 |

Headline theorems of the README: 2.3(c), 2.6(b), 3.2(a), 4.3, 4.4(b), 5.1(c), 5.2. All seven are stated; none is forced through a stand-in. No declaration is padding: each of the 32 definitions is used by a headline statement, and no theorem follows from the library in one step (the library has no port maps, flows or areas). No `set_option`, no `lemma`, no data left as `sorry`.

## The adversarial pass

Exact rational arithmetic, my own scripts, independent of the package's.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a)–(c) | unit square, its rotation, its reversal; ((1,0),(0,1)) | 2, 2, −2; 1 = 0 + 0 + wedge 1; swapped −1 | holds | none |
| 1.2(a), (b) | ℤ/2 with values 1,1,0,0; ℤ/3 | ℤ/2: flow nonzero at a stub, boundary sum 1; ℤ/3: 2u = 0 gives u = 0 | holds; counterexample is one | none |
| 1.2(d) | one-vertex torus along its four darts and along () | both sides the same four vectors; closed flow of total area 2 | holds; stubs needed | none |
| 1.3(a), (b) | empty piece; a disconnected piece; ψ with a fixed point | join connected with indices unjoined; one index, join disconnected; stub stays | hypotheses needed, as the Checks say | none |
| 2.1(a) | one vertex, t = ((v,0)); two vertices with stubs | A of dimension 1, C the constants, ker B = 0, 𝒟 : r ↦ (0, r); second: 𝒟 not injective | holds | none |
| 2.2(a) | m = 3, x = (1,1,−2), y = (0,1,−1), c = (0,1,2) | area 1 − 1 + 1 = 1; Σ(2c + x)y = 0 + 3 − 2 = 1; Σ c·y = −1 | holds | none |
| 2.2(b), 2.3(c) | 2,014 random connected port maps with at most four vertices and random lists of distinct stubs (two seeds); one vertex with t = ports 0,2,1 | area identity by linear algebra on the flows against the count and order: equal in all, 924 disks; 3 + 1 = 3 + 1 yet 1 against −1 | holds | none |
| 2.4(b) | 400 random run structures with at most three elements, M ≤ 4, b ≤ 2 | exhaustive search over all labellings: exactly one passes, the labels; dist < M | holds | none |
| 2.4(c) | the summation identity checked case by case for d unmarked, marked j, marked j + 1, marked otherwise, and for b = 1 | both sides 0 or 1 and equal in each case | holds | none |
| 2.5 | one vertex, t = ports 0,1,2, keys 0..3 | roots 3, 3 + 1 = 3 + 1, marks after φ: 1, 2, 0 | holds | none |
| 2.6(b), (c) | 1,432 random connected maps with stubs on at most nine darts; degree 1; degree 3; D = {0,1,2}, σ = (0 1), α = (1 2) | equal in all, 1,190 disks; 1 − 0 + 0 = 1; wedge(p,q) against −wedge(p,q); 2 − 1 + 0 = 1 and only the zero flow | holds | none |
| 3.1 | l = ((v,0),(v,0)) | a routing exists, no open lift | nodup needed | none |
| 3.2(a) | V empty; S empty; one vertex; the extension step d·l′, e·k′ | area(l′) + area(k′) = area(l′ ++ k′) since Σl′ + Σk′ = 0 | route sound | none |
| 3.2 Check, genus one | the two-vertex map | φ one cycle of 8 darts; 2 − 3 + 1 = 0; V − E + F₀ = −1 | as stated | none |
| 3.3(b) | k = 0; a window with one port | zero flow; port value 0 | holds | none |
| 4.2 | #I = 3, l(i) = (a,b); slot identity with rest of sum (s₁, s₂) | 27·2 ≤ 54 + 27; t² + t(s₂ − s₁) + area(rest) | 109 = 2·54 + 1 confirmed | none |
| 4.2 Check | l(i) = 1,000 copies of j | rank 0, length 1,000 > 200 | nodup needed | none |
| 4.3 | G(1,1), G(2,3), S empty | 8 ≤ 436; 17 edges, 34 arcs; 0 ≤ 54k | holds | none |
| 4.4(a), (b) | 1,000 random port maps with at most four vertices, connected or not, the empty map included; torus; figure eight | rank of the area form on closed flows ≤ 2c − χ in all (equal in all); 2 and 2; 0 and 0 | holds | none |
| 4.4 Comparison | unpairing an edge | 2Γ changes by −1 ∓ 1 when c is unchanged, by +2 − 1 − 1 = 0 at a bridge | "does not raise Γ" holds | none |
| 5.1(c) | (L,n,a) = (0,1,0), (0,2,1), (1,1,0), (1,1,1), (1,2,1), (2,2,0), (2,1,1), (3,1,0), (3,1,1), (3,2,0), one-row grid panels; (3,1,0) with two-row panels; unreversed (2,2,0) | closed flows of dimension 0, 0, 0, 0, 1, 5, 1, 5, 5, 17, 21; rank 0 for L ≤ 2 and 2 for L = 3; the 2^L·L/2 tests kill the form in all; unreversed: rank 2, the 8 tests do not kill it | holds | none |
| 5.2 | n, m ≤ 2, b ≤ m + 1 | F = nm + 1; V − E + F = 2; disk for every b; reversed list fails at b = 3 | holds | none |
| addition PlanarMaps §1.8 | four stubs; loop with two stubs; {0,1,2} with σ = (0 1 2) | 1 + 4 + 1 − 4 = 2; φ = (0 2 3), χ = 2, stub deletion σ° = (0 1) with χ = 2; order (0,1,2) yes, (0,2,1) no | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | YoungIntegrationAndRoughPaths §3.1 | main | yes: Chen's identity for continuous paths of finite p-variation, p < 2 | comparison only |
| 1.1 | YoungIntegrationAndRoughPaths Layer 3 | main | yes: its Examples give the difference of the words [0,1] and [1,0] as twice the Lévy area | comparison only |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | open head | yes: flows exposed on any list, disks, panels for every b, statement (a) | |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | open head | yes: maps with four darts, stubs, connectedness, the area identity | |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.2 | open head | yes: limited maps; "a panel is limited by 0" in (b), for b ≥ 1 | |
| 1.3 | NoPatchRuleByDiagonalization §2.1 | open head | yes: disks, open lifts, panels | |
| 2.1 | NoPatchRuleByDiagonalization §2.1 | open head | yes | |
| 2.6 | PlanarMaps §1.2 | main | yes: `IsPlanar` is connected with Euler characteristic 2 | |
| 2.6 | PlanarMaps Layer 1 (the addition, §1.8) | the unit under `additions/` | yes: χ = V − E + F, the dichotomy, discs with a boundary | C02, C03 |
| 3.1 | NoPatchRuleByDiagonalization §2.1 | open head | yes: open lifts along any list | |
| 3.2 | NoPatchRuleByDiagonalization §4.1 | open head | yes: (OL) named, its route planned for this part | |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.2 | open head | yes: statement (a) | owner of the class |
| 3.2 | GraphSearchStructure §4.2 | main | yes: spanning trees of finite connected simple graphs | comparison only |
| 3.3 | NoPatchRuleByDiagonalization §2.1 | open head | yes | |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head | yes: limited maps, connected partitions, arcs | |
| 4.3 | NoPatchRuleByDiagonalization §4.1 | open head | yes: (SR) named | |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | open head | yes: statement (b), with 200(#s + k) | owner of the class |
| 4.3 | NoPatchRuleByDiagonalization §2.2 | open head | yes: (b), at most 100(#s + k) edges of the minor | comparison only |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | open head | yes: (c, k)-minor-sparsity and the labelled form; its Check says that counting empty labels changes nothing for c ≥ 0 | comparison only |
| 4.4 | PlanarMaps §§1.2 and 1.5 | main | yes: genus; cycle space of dimension E − V + 1 and face boundaries of dimension F − 1 over 𝔽₂ | |
| 4.4 | PlanarMaps Layer 1 (the addition, §1.8) | the unit under `additions/` | yes: the dichotomy for connected maps with stubs | C02, C03 |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §§3.1 and 3.4 | open head | yes: 2Γ(σ) = 2c − n + e − F with isolated vertices counted as faces; (3, 2g)-minor-sparsity | comparison only |
| 5.1 | NoPatchRuleByDiagonalization §1.3 | open head | yes: scales, processors, neighbours | |
| 5.1 | NoPatchRuleByDiagonalization §2.1 | open head | yes: panels | |
| 5.2 | NoPatchRuleByDiagonalization §2.1 | open head | yes | |
| addition §1.8 | PlanarMaps 1.1, 1.2 | main | yes: `CombinatorialMap` with fields `σ`, `α`, `α_involutive`, `α_free`; `facePerm`, `IsConnected`, `eulerChar`, `IsPlanar` | same supplier |

The dependency check:

```text
depcheck: 77 roadmaps, 273 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at bc4377d); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against 0486d19174c2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All four open suppliers are earlier in the merge order; PlanarMaps, BelyiMaps, GraphSearchStructure and YoungIntegrationAndRoughPaths are on main.

## Verified sound

- Declarations read: 39 of 39 in `Suggested.lean`, and the 16 of the addition's Lean unit. Targets read: 18 sections (1.1–5.2) and the addition, every line.
- Locators verified: the 15 Locator lines name 149 declarations in 12 files of OAI26lib; every name is declared in the file named, at the commit the README gives. Statements compared at the source for the definitions (flows, disks, open lifts, limited maps, panels: OAI26lib Disk.lean lines 45–84), 1.2 (DiskBasic.lean lines 100–155; the library asks a torsion-free group from line 103 on, as the README says), 2.1–2.5 (DiskEuler.lean lines 99–176, 361–399, 453–472, 652–656, 746–750), 3.1–3.2 (DiskRouting.lean lines 48–54, 344–346), 4.1–4.2 (lines 411–418, 462–465, 749–751, 816–819: the library's `length_bound` has 200, its private `slot_bound` has 2#s + k, as the README says), 4.3 (DiskSpec.lean lines 22–35; SeparatorSpec.lean lines 38–48), 5.1 (DiskCable.lean lines 54–66, 83–103, 174: N·L tests at a scale, as the README says) and 5.2 (DSLGrid.lean lines 27–31, 130–131, 176–177, 191).
- Checks tested: the 49 Check items of the README and the 4 of the addition. Each was recomputed or rederived by hand, except the two that report a random sample of a construction (the routing of 3.2 and the last Check of the addition), where I checked the construction's steps instead; none false, none vacuous.
- Sibling citations checked: 26 rows above, each opened at main or at the open head; 0 missing, 0 stating less than is used.
- Pinned declarations: `IsAddTorsionFree`, `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`, `Module.finrank_prod`, `Module.finrank_pi`, `LinearMap.finrank_le_finrank_of_injective`, `Equiv.Perm.SameCycle.setoid`, `Function.minimalPeriod`, `Function.Involutive.toPerm`, `finRotate` (Mathlib, in the files the README names); `SimpleGraph.hammingGraph`, `SimpleGraph.hypercube`, `SimpleGraph.hammingGraph_adj`, `SimpleGraph.hammingGraph_connected`, `TauCeti.orbitCount`, `TauCeti.orbitCount_conj`, `Equiv.Perm.orbitCount_inv`, `Equiv.orbitCount_permCongr`, `TauCeti.PermutationTriple.ofTwo`, `.IsConnected` (at least one sheet), `.eulerChar` (the three orbit counts less the degree), `.genus`, `.IsConnected.eulerChar_le_two`, `.even_eulerChar`, `.IsConnected.two_sub_two_mul_genus` (Tau Ceti): all present at the pins with the stated meaning.
- Duplication by object: the pinned Tau Ceti has bipartite ribbon graphs and permutation triples, and no port maps, maps with stubs, flows or area forms; no roadmap on main or at an open head defines maps whose edge involution may fix darts.
- The addition: placed after the last unit of PlanarMaps Layer 1 (1.7), before its Examples, as a heading of the same level with Checks and a Needs line as 1.7 has; no source line, no record line, no gap; its route derives every clause from 1.1, 1.2 and the Tau Ceti statements it names; its Lean unit uses only fully qualified names and no command.
- Filed text: 9 sections compared (the scope and notions paragraphs, §§1–7, and "Why it matters"); departures: R01. The filed citations of SurfaceTopology (§2 and §5 Comparisons) remain uncarried by name; the last repair marked that finding not actionable in this package, the reason (the roadmap is on the list of roadmaps never cited) holds, and it is not re-raised: see "For the human reviewers".

## Not verifiable

- Elaboration of `Suggested.lean` and of the addition's Lean unit: no Lean was run in this pass. The addition's unit was read against the supplier's file: it is appended after the supplier's namespace closes, inside its file-level `noncomputable section`, and uses only declarations the supplier has.
- The counts of the package's own random samples (786 and 388 in 2.3, 729 and 580 in 2.6, 300 and 2,784 in 2.4, 310 in 3.2, 700 in 4.4): my samples are different ones and agree in every conclusion.
- Whether the later parts cite the sections the "Downstream consumers" paragraph names: Parts III–VIII are packages on the board and were not opened.

## Source issues

- none

Source independence: 16 passages compared with 1 source (the module and section docstrings of Disk, DiskEuler, DiskRouting, DiskCable and DiskWindow against the README's introduction, 2.2, 2.4, 3.2, 4.1, 4.2, 5.1 and eight docstrings of `Suggested.lean`), none shared beyond formulas and runs of at most four words; largest share OAI26lib, 15 of 15 Locator lines; contents compared with OAI26lib (the files DiskBasic, DiskEuler, DiskRouting, DiskWindow, DiskCable, DSLGrid): independent, since Layer 3 joins the first half of DiskRouting with DiskWindow, Layer 4 takes its second half, and 2.3, 2.6 and 4.4 have no counterpart; the order of the layers is forced by the Needs lines (2.2 needs 1.1, 3.2 needs 1.1 and 1.2, 4.1 needs 3.2, 5.1 needs 4.3).

Research link: 3.2 and 4.3 give complete routes for the open-lift and sparse-minor classes that OpenAI's formal library (2026, OAI26lib, Diagonal/DiskSpec) feeds into the diagonal argument of NoPatchRuleByDiagonalization; 2.6 and 4.4 relate it to Euler's formula for maps and to rotation genus. Rests on the README and the library text.

Scope: POSSIBLY OUT OF SCOPE — field: combinatorics of maps and linear algebra, mathematics. OAI26lib (github.com/openai/math, an unrefereed Lean repository, verified from its files) carries the central notions and the headlines 2.2, 2.5, 3.2, 4.3, 5.1, 5.2, which decision 1 meets. The headlines 2.3(c) in counts, 2.6(b), 4.4(b) and the PlanarMaps addition are written here; the README cites no refereed source for them and the library does not carry them. Whether decision 1 reaches them is the maintainers' to say.

## For the human reviewers

- Scope: 2.3 (README line 168), 2.6 (line 231), 4.4 (line 405) and the PlanarMaps addition are marked "written here", with no refereed source; OAI26lib carries the rest. Decide whether the maintainers' decision 1 extends to them.
- Licence: `wedge`, `area`, `PortMap.arcs`, `PortMap.Limited`, `PortMap.IsPanel`, `grid` and `gridTerminal` of `Suggested.lean` agree in statement, and partly in name and binders, with openai/math `Diagonal/Disk.lean`, `SeparatorSpec.lean` and `DSLGrid.lean` (repository licence Apache-2.0).
- Filed citations: the filed text cites SurfaceTopology (Layers 5, 7, 10) in two comparisons; the README keeps the mathematics without the name, since that roadmap is never cited. Decide between an exception and a waiver of the filed citation.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "70a6c48754af2e626b224dea78279efca00a3208", "job": "RT-NoPatchRuleByDiagonalizationPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
