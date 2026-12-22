<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42355#issuecomment-7946952123 -->
Red team round 2 pass a (claude) of 189c723

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: combinatorics of maps and linear algebra, mathematics. OAI26lib (github.com/openai/math, an unrefereed code repository, verified from its files) carries the central notions and the headlines 3.2(a), 4.3, 5.1(c), 5.2 and the criterion in the forms 2.2 and 2.5; decision 1 meets those. The headlines 2.6(b) and 4.4(b), the count form 2.3(c) and the PlanarMaps addition are written here: the library does not carry them and the README cites no refereed source. The pull request's author matches no source owner.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 1 source (the header and the six docstrings of Disk.lean, the headers of DiskEuler, DiskRouting, DiskCable and DiskWindow and the comment on contraction, against the README's introduction, the Conventions, the openings of Layers 2–5, 3.2, 4.1 and eight docstrings of `Suggested.lean`), none shared beyond formulas and runs of at most three words; largest share OAI26lib, 15 of 15 Locator lines; contents compared with OAI26lib's files: independent (Layer 3 joins the first half of DiskRouting with DiskWindow, Layer 4 takes its second half, Layer 5 joins DiskCable and DSLGrid, and 2.3, 2.6, 3.3(b) and 4.4 have no counterpart; the order is forced by the needs 2.2 → 1.1 and 1.2, 3.2 → 1.1 and 1.2, 4.1 → 3.2, 5.1 → 4.3).

**Research link:** 3.2 and 4.3 are complete routes of the open-lift and sparse-minor classes that the formal library of the OpenAI Math Release (OpenAI, 2026, unrefereed) feeds into the diagonal argument of NoPatchRuleByDiagonalization; 2.6 and 4.4 relate them to Euler's formula for maps and to rotation genus. Rests on the README Summary and the library's file headers. No refereed article is named.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headlines 2.6(b) and 4.4(b), the count form 2.3(c) and the PlanarMaps addition are written here, with no refereed source and outside the OpenAI library. That flag is for the maintainers and does not change the verdict. Second round: the one finding of the first round (the same in both passes) is repaired, and its repair introduced no error. The full pass was run again with my own exact computations (disc criterion, maps with stubs, the routing construction itself, rank against genus, cable assemblies, grids); every statement, Check and worked example that I recomputed agrees. No finding. One small correction and one format note, neither blocking.

## The findings of the first round, at this head

| earlier remark | state | witness at this head |
|---|---|---|
| pass a F01 and pass b F01 (P2), first passage: the classical reading of A, ker B, C, ∂ and the citation of PlanarMaps §1.5 were not carried in Layer 2 | repaired | 2.2 now has a paragraph "Comparison. The spaces of 2.1 are classical ones. ker B is the space of rational flows on the multigraph of G … C is the space of functions on the faces cut at t … the dimension count of (b) says exactly that ∂ maps C onto ker B … The route of PlanarMaps §1.5 shows the same for a planar map without stubs and over the field with two elements … What is OAI26lib's own … is the area identity as the definition of a disk, the equivalence (b) and the labels of 2.4 and 2.5" (README line 161); the *Needs:* line of 2.2 (line 155) and the Dependencies of Layer 2 (line 263) list PlanarMaps §1.5 |
| the same finding, second passage: the reading of disc substitution through the count criterion | repaired | 3.3(b) ends "For k ≥ 1 a window is a boundary net along its ports, and by 2.3 and 2.6(c) it is a disk along them exactly when, as a map with stubs, it is a disc with boundary s in the sense of PlanarMaps §1.8; read so, (a) with (b) replaces a sub-disc without terminals of a panel by any window without terminals that is a disc with a boundary of the same length" (line 321); the *Needs:* line of 3.3 lists 2.3 and 2.6 (line 325) |
| C01 of both passes: the Lean statement of 4.4 gave 2Γ ≥ 0 only | repaired | `PortMap.exists_limited_twice_totalGenus` reads `∃ g : ℕ, (2 * g : ℤ) = 2 * G.componentCount − (…) ∧ G.Limited (2 * g)` (`Suggested.lean` lines 260–263) |
| pass b N01: the Comparison of 3.2 uses 2.6 | repaired | *Needs:* of 3.2: "1.1, 1.2, 2.3, 2.6, 3.1; …" (line 296) |
| pass a N03: BelyiMaps in Scope without a user | repaired | "BelyiMaps §§0.1, 0.5 and 0.6: … used by the addition PlanarMaps §1.8 only, through the Tau Ceti declarations it names" (line 523) |
| pass a N01: "the section this roadmap adds" in the Conventions and the contracts | repaired where applied | Conventions: "They are defined in PlanarMaps §1.8, at the end of PlanarMaps Layer 1" (line 23); the ownership item of Scope keeps the phrase, which is its purpose |
| pass a C02 and pass b C03 (two additions take PlanarMaps §1.8); pass a C03 (first-return map); pass a N02 and pass b C02 (the *Needs:* lines cite the addition by layer and title) | left as they were, by the reasons the repair gives | the reasons hold: the addition cannot cite a section that is not on main, and an id that main does not have is not resolvable on a *Needs:* line. The first is C01 below, once, as the rule for two adders asks |

Did a repair introduce an error? I recomputed each new sentence. In the Comparison of 2.2: for c ∈ C and d ∉ t one has flip d ∉ t (t consists of stubs), so ∂c(d) = c(flip d) − c(d) as stated; the kernel of ∂ on C is the constants because 𝒟 is injective and 𝒟(r) = (0, r); and dim C + #V = dim A + 1 is dim C − 1 = dim ker B, that is, ∂ onto. PlanarMaps §1.5 on main does give dim Z = E − V + 1 and face boundaries spanning dimension F − 1 over 𝔽₂. In 3.3(b): a window (finite, nonempty, connected, k ≥ 1 distinct stubs) is a boundary net, so 2.3 and 2.6(c) apply. The new Lean statement of 4.4: on 800 random port maps with at most four vertices, connected or not, 2c − χ was even, nonnegative and equal to the rank of the area form (values 0: 667, 2: 120, 4: 13). No new error.

## C01 — Two additions take the id PlanarMaps §1.8; the second to merge renumbers its addition and its citations

At the open head of EdgeSeparatorsOfMinorSparseGraphs, PlanarMaps §1.8 is "Deleting and contracting an edge" (total genus, first-return maps); this package adds "Maps with stubs and discs with a boundary" under the same id. EdgeSeparatorsOfMinorSparseGraphs is a supplier of this roadmap (4.3 and 4.4 cite its §§1.1, 3.1 and 3.4), so it merges first, and this package's unit then takes the next id. Until then a reader who follows "PlanarMaps §1.8" from the eleven README lines that cite it (23, 26, 239, 247, 321, 413, 419, 516, 523, 525, 546), or from the three docstrings of `Suggested.lean` (lines 37, 38, 158), into that open head lands on the other section. Nothing to change now; the citations follow the id when it moves. The sentence of Scope (line 523) already tells the two sections apart by title.

## N01 — Five Checks use a section that their *Needs:* line does not list: the Checks of 2.2 and 5.2 use 2.3, and those of 4.1, 4.3 and 5.1 use the grids of 5.2 (a later section). Either list them as "used by the Check only" or leave the Checks self-contained; no statement or route depends on them.

## Verified sound

Counts: 39 declarations of `Suggested.lean` read (every line), with the 14 declarations of the addition; 18 README sections (1.1–5.2) and the added PlanarMaps unit read (every line); 15 Locator lines verified, 145 declaration names, each found in the file of OAI26lib it is cited from, at the commit the README gives; 49 Checks of the README and 4 of the addition tested; 18 sibling citations opened at main or at the open head; 23 pinned declarations opened.

Headline theorems (README lines 7–10) and their statements: the disc criterion → `PortMap.isDisk_iff_counts`, `MapWithStubs.isDisk_iff_counts`; routing → `PortMap.exists_routing`; sparse minors → `PortMap.card_arcs_le_of_limited`, `PortMap.exists_limited_twice_totalGenus`; cables and grids → `limited_of_isCableAssembly`, `grid_isPanel`. All seven are stated, none through a stand-in; the classes (OL) and (SR) are statements of PlanarPricesInPositiveCharacteristic §2.2(a), (b) and are cited. No padding: each of the 32 definitions is used by a headline statement, no declaration follows from the library in one step (the pins have no port maps, flows or area forms), no boundary-case theorem, no `example`, no `set_option`, no `lemma`, no datum left as `sorry` (`grid` proves its `involutive` field). Every Lean name is named in the README and every backticked name of the roadmap's own is declared.

Policy: the pull request changes only the package folder (README, `Suggested.lean`, the addition's two files and its record, the manifest, the reports); no pull-request number, machine path, gap or line-number locator in the README, the Lean file, the addition or the manifest.

The dependency check:

```text
depcheck: 79 roadmaps, 286 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against 73b98a177be7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or moved line. All four open suppliers are earlier in the merge order; PlanarMaps, BelyiMaps, GraphSearchStructure and YoungIntegrationAndRoughPaths are on main.

Elaborated signatures: the elaborated types supplied for the 39 declarations were compared with the README statements. None lost a binder: `PortMap.rot` drops `G`, which its type does not mention; `[Fintype V]`, connectedness, injectivity of `t`, the stub hypotheses, the panel hypothesis and `b ≤ m + 1` are binders of the theorems that need them. No Lean was run in this pass.

### Declarations of `Suggested.lean`

Context: namespace `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII`, `open Classical Equiv`, `noncomputable section`; the `variable` lines are `{V : Type*} (G : PortMap V)` (twice) and `{D : Type*} [Fintype D] [DecidableEq D] (M : MapWithStubs D)`; no section variable is a hypothesis.

| declaration | layer | own binders | instance computed | agrees with |
|---|---|---|---|---|
| `PortMap` | 1 | `V` | one vertex, ports 0, 1 paired: involution with 2 stubs | Conventions |
| `wedge` | 1 | none | wedge((1,0),(0,1)) = 1 | 1.1 |
| `area` | 1 | none | unit square 2; reversed −2; ((1,0),(0,1)) 1, swapped −1 | 1.1 |
| `totalArea` | 1 | `[Fintype V]` | one-vertex torus, (1,0),(0,1),(−1,0),(0,−1): 2 | Conventions |
| `PortMap.Connected` | 1 | none | empty map true; two vertices of stubs false; relation symmetric since the partner is an involution | Conventions |
| `PortMap.IsFlow` | 1 | `A`, `[AddCommGroup A]`, `l`, `u` | 1,1,0,0 in ℤ/2, l = ((v,0)): a flow, nonzero at the stub (v,1) | 1.2 |
| `PortMap.IsDisk` | 1 | `[Fintype V]`, `l` | one vertex, four stubs, b = 3: a disk for exactly the 12 of 24 orders in cyclic port order | 1.2, 2.3 |
| `PortMap.Limited` | 1 | `[Fintype V]`, `k` | torus: form 2(st′ − ts′), rank 2 | Conventions, 4.4 |
| `PortMap.IsConnectedPartition` | 4 | `I`, `p` | empty fibres pass; path u–v–w with blocks {u,w}, {v} fails | PlanarPricesInPositiveCharacteristic §2.2 |
| `PortMap.arcs` | 4 | `I`, `p`, `S` | G(2,3), singletons: 34 | Conventions, 4.3 |
| `PortMap.IsPanel` | 1 | `[Fintype V]`, `b`, `terminal` | grids n, m ≤ 2 with b ≤ m + 1, b = 0 included: true | Conventions |
| `PortMap.rot` | 2 | `V` only | (v,3) ↦ (v,0) | Conventions |
| `PortMap.facePerm` | 2 | none | ports 0,1 paired: (v,0)→(v,2)→(v,3)→(v,0), (v,1) fixed; the other composite fixes (v,0) | Conventions |
| `PortMap.edgeCount` | 2 | `[Fintype V]` | G(2,3): 17 | Conventions |
| `cyclesAvoiding` | 2 | `X`, `φ`, `b`, `t` | G(n,m), b ≥ 1 top stubs: nm | F₀ of 2.3 |
| `FollowsInOrder` | 2 | `[NeZero b]` | b = 1 holds (also when φ fixes t₀, k = 1); one vertex, ports 0,2,1 fails | 2.3(b) |
| `PortMap.isDisk_iff_counts` | 2 | `[Fintype V]`, `hG`, `[NeZero b]`, `ht`, `hstub` | 600 random nets, 344 disks: both sides agree | 2.3(c) |
| `MapWithStubs` | 2 | `[Fintype D] [DecidableEq D]` | D = {0,1,2}, σ = (0 1 2), α = 1 | PlanarMaps addition |
| `MapWithStubs.facePerm` | 2 | none | σ = (0 1 2 3), α = (0 1): (0 2 3), 1 fixed | σα |
| `MapWithStubs.Connected` | 2 | none | empty D false | 2.6 |
| `MapWithStubs.edgeCount` | 2 | none | α = (0 1) on four darts: 1 | 2.6 |
| `MapWithStubs.IsFlow` | 2 | `A`, `l`, `u` | degree-1 vertex, l = (0): only 0 | 2.6 |
| `MapWithStubs.cycleList` | 2 | `u`, `d` | degree 3 from 0: (p, q, r) | 2.6 |
| `MapWithStubs.totalArea` | 2 | `u` | degree 3, p + q + r = 0: wedge(p, q), from any dart | 2.6 |
| `MapWithStubs.IsDisk` | 2 | `l` | degree 3: true along (0,1,2), false along (0,2,1) | 2.6 |
| `MapWithStubs.isDisk_iff_counts` | 2 | `hM`, `[NeZero b]`, `ht`, `hstub` | 500 random connected maps with stubs on at most nine darts, 406 disks: both sides agree | 2.6(b) |
| `PortMap.IsRouting` | 3 | `[Fintype V]`, `l`, `R` | l = ((v,0),(v,0)), x ↦ (x(v,0),0,0,0): a routing | 3.1 |
| `PortMap.exists_routing` | 3 | `[Fintype V]`, `hG`, `S`, `hS` | V empty: l = [], any R; S empty: R = 0; 400 random connected maps: the list and lift of the route satisfy it | 3.2(a) |
| `PortMap.card_arcs_le_of_limited` | 4 | `[Fintype V]`, `k`, `h`, `I`, `[Fintype I]`, `p`, `hp`, `S` | G(1,1): 8 ≤ 436; S empty: 0 ≤ 54k | 4.3 |
| `PortMap.componentCount` | 4 | none | empty map 0; two vertices of stubs 2 | c of 4.4 |
| `PortMap.exists_limited_twice_totalGenus` | 4 | `[Fintype V]` | empty map g = 0; torus g = 1; figure eight g = 0; 800 random maps: 2c − χ even and equal to the rank | 4.4(b), (c) |
| `neighbour` | 5 | `L`, `p`, `i` | involution without fixed points | ν of 5.1 |
| `cableTerminal` | 5 | `a`, `L`, `n`, `i`, `j` | a + i·n + j < a + L·n | 5.1 |
| `IsCableAssembly` | 5 | `Gp`, `terminal`, `G` | with panels: the two clauses fix the partner of every dart and the prescribed function is an involution (cable stubs are stubs of their panel); n = 0: the disjoint union | 5.1 |
| `limited_of_isCableAssembly` | 5 | `[∀ p, Fintype (V p)]`, `hp`, `hG` | ten instances below; `2 ^ L * L / 2` exact for L ≥ 1, 0 for L = 0 | 5.1(c) |
| `gridPartner` | 5 | `n`, `m` | ((0,0),0) fixed; ((0,0),1) ↦ ((0,1),3) | 5.2 |
| `grid` | 5 | `n`, `m` | involutivity proved in the file | 5.2 |
| `gridTerminal` | 5 | `n`, `m`, `b` | (0, j) ↦ j for j < b | 5.2 |
| `grid_isPanel` | 5 | `hb` | n, m ≤ 2, every b ≤ m + 1: disk; reversed list fails at b = 3 | 5.2 |

### The adversarial pass (values computed)

Exact rational arithmetic, scripts of my own, samples independent of the package's and of the first round's.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, φ = rot ∘ flip | ports 0, 1 paired | (v,0)→(v,2)→(v,3)→(v,0), (v,1) fixed; flip ∘ rot fixes (v,0) | agrees | none |
| 1.1(a)–(c) | a = ((1,0)), b = ((0,1)); square, rotated, reversed, side 2 | 1 = 0 + 0 + 1; 2, 2, −2, 8 | agrees | none |
| 1.2(a), (b) | ℤ/2 values 1,1,0,0; ℤ/3 | nonzero at a stub off l, boundary sum 1; 2u = 0 ⇒ u = 0 | hypothesis exact | none |
| 1.2(d) | one-vertex torus along its four darts and along () | same four vectors both sides; closed flow of total area 2 | stubs needed | none |
| 1.3(a)–(c) | empty piece; disconnected piece; fixed point of ψ | join connected, indices unjoined; one index, join disconnected; stub stays | agrees | none |
| 2.1(a) | one vertex, t = ((v,0)); two vertices of stubs | dim A = 1, C constants, ker B = 0, 𝒟 r = (0, r); 𝒟 not injective and B not onto | agrees | none |
| 2.2(a), Check | m = 3, x = (1,1,−2), y = (0,1,−1), c = (0,1,2) | 1 − 1 + 1 = 1; 0 + 3 − 2 = 1; variant −1 | agrees | none |
| 2.2 Check, Comparison | one vertex, t = ports 0,2,1 | dim A = 3, dim C = 3 (c(v,0) = c(v,3) only), 3 + 1 = 3 + 1; not a disk | agrees | none |
| 2.3(c) | 600 random connected port maps, ≤ 4 vertices, 1–4 distinct stubs; one vertex, all 24 orders of three stubs; flow (1,0),(0,1),(−1,−1),(0,0) | 344 disks, area identity and criterion agree on all, F₀ = F − 1 on every disk; 12 orders are disks, the cyclic ones; total area 1 against −1 | agrees | none |
| 2.4(a)–(c) | 2-cycle without marks with keys (0,1) and (1,2); unmarked d before a marked e; the summation identity of (c) for d unmarked, marked j, marked j + 1, b = 1; mark with the larger key | labels (0,0,none), (0,1,none) forced; first entry below both keys gives λ² = λ² + 2; e forced to (κ(e), 0, m(e)); both sides of the identity equal in each case; root(d) = d unmarked | agrees | none |
| 2.5 | one vertex, keys 0..3, t = ports 0,1,2 and 0,2,1 | 3 + 1 = 3 + 1 in both; marks after φ: 1, 2, 0 against 2 | agrees | none |
| 2.6(b), (c) | 500 random connected maps with stubs, ≤ 9 darts, any rotation; degree 3; degree 1 | 406 disks; area identity, V − E + F₀ = 1 with order, and χ = 2 with order agree on all; wedge(p,q) against −wedge(p,q); 1 − 0 + 0 = 1 | agrees | none |
| addition to PlanarMaps | the same sample before the connectedness filter; four stubs; loop with two stubs | χ(M) = χ(M°) + 2z and the face clause on all; χ ≤ 2, even, and the dichotomy on every connected one; 1 + 4 + 1 − 4 = 2 = 0 + 2·1; φ = (0 2 3), χ = 2 = χ(M°) | agrees | none |
| 3.1 | l = ((v,0),(v,0)) | routing exists, ((1,0),(−1,0)) has no lift | duplicate-free needed | none |
| 3.2(a) | the route implemented: 400 random connected maps, ≤ 5 vertices, random set S of stubs, random choice of merging darts, three random pairs of inputs each | the merged list is duplicate-free and contains every stub; the lift (inputs on S, 0 off S and off the merging edges, odd on merging edges) is a flow with boundary the kept list and its total area equals the boundary area in every case | agrees | none |
| 3.2 Check, genus one | the two-vertex map | φ one cycle of 8 darts; 2 − 3 + 1 = 0; a disk along neither order of its two stubs | agrees | none |
| 3.3(a), (b) | port fixed by ψ; no ports, b = 0 | value 0 both sides; zero flow | agrees | none |
| 4.1 | route read against the definitions; G(1,1) singletons | unchosen darts between blocks are stubs off the routing list and carry 0; 8 arcs | agrees | none |
| 4.2 | the count; #I = 3; 1,000 copies | ⌊\|l(i)\|/2⌋·3^#I = 27·Σ_c slots, so 3^#I·\|l(i)\| ≤ 54·Σ_c slots + 3^#I and Σ\|l\| ≤ 54(2#S + k) + #S = 109#S + 54k; 27·2 ≤ 54 + 27; rank 0 with length 1,000 | agrees | none |
| 4.3 | G(2,3); four blocks | 17 edges, 34 arcs; 436 against 800; 91#S + 146k | agrees | none |
| 4.4(a), (b), (c) | torus; figure eight; empty map; 800 random port maps, ≤ 4 vertices, connected or not | rank 2 = 2Γ; rank 0, χ = 2; 0; rank = 2c − χ, even, on all | agrees | none |
| 4.4 Comparison | unpairing an edge | 2Γ changes by −1 ∓ 1 when c is unchanged; F(φ) of the unpaired map = cycles of σα + isolated vertices, so 2Γ of the simple graph's rotation equals 2Γ of the unpaired map | agrees | none |
| 5.1(c) | (L, n, a; rows of the grid panels) = (0,1,0;1), (0,2,2;2), (1,1,0;1), (1,2,1;2), (2,2,0;1), (2,1,1;2), (3,1,0;1), (3,1,1;1), (3,2,0;1), (3,1,0;2); unreversed (2,2,0); (3,1,0) with no test | closed flows of dimension 0, 1, 0, 5, 5, 9, 5, 5, 17, 21; rank 0 for L ≤ 2 and 2 for L = 3; the 2^L·L/2 tests at the ends with p_i = 0 kill the form in all ten, as do all 2^L·L; unreversed: rank 2, not killed by the 8 tests; no test at L = 3: not killed | agrees | none |
| 5.2 | n, m ≤ 2, every b ≤ m + 1 | E = 2nm + n + m, F = nm + 1; disk for every b; the criterion holds for b ≥ 1; reversed list fails at b = 3 | agrees | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.2 | ArithmeticTensorPricesPartII §8.1 | open head | yes | four darts at the ports, stubs, connectedness, the area identity along distinct stubs |
| Conventions, 1.2, 1.3, 2.1, 3.1, 3.3, 5.1, 5.2 | NoPatchRuleByDiagonalization §2.1 | open head | yes | flows exposed on any list in ℚ, ℚ²; disks, open lifts; panels for every b; (a) boundary sums; its Checks on a repeated dart and on non-stubs |
| 5.1 | NoPatchRuleByDiagonalization §1.3 | open head | yes | scales, N = 2^L, processors, neighbours |
| 4.3 | NoPatchRuleByDiagonalization §2.2 | open head | yes | (b): at most 100(#s + k) edges of the minor; comparison only |
| 3.2, 4.3 | NoPatchRuleByDiagonalization §4.1 | open head | yes | (OL), (SR) named, routes planned for this part |
| Conventions, 1.2, 3.2, 4.1, 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | open head | yes | limited, connected partitions, arcs, sparse up to k with 200(#s + k); statements (a), (b); "a panel is limited by 0"; its areas are half of those here; its Check finds the torus limited by 2 and not by 1 |
| 1.1 | YoungIntegrationAndRoughPaths §3.1 | main | yes | the signature and Chen's identity; comparison only |
| 1.1 | YoungIntegrationAndRoughPaths Layer 3 (Examples) | main | yes | the difference of the words [0,1] and [1,0] is twice the Lévy area |
| 2.2 | PlanarMaps §1.5 | main | yes | over 𝔽₂: dim Z = E − V + 1, face boundaries span dimension F − 1, Euler's formula; comparison only |
| 2.6, 4.4 | PlanarMaps §1.2 | main | yes | `IsConnected`, `eulerChar`, `genus`, `IsPlanar` (connected with χ = 2) |
| 4.4 | PlanarMaps §1.5 | main | yes | the two counts, for the route of (b) |
| 2.6, 3.3, 4.4 | PlanarMaps Layer 1, the added unit | the package's addition | yes | χ = V − E + F; χ = χ(M°) + 2z; the dichotomy; discs with a boundary for b ≥ 1 |
| 3.2 | GraphSearchStructure §4.2 | main | yes | spanning trees of finite connected graphs; comparison only |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | open head | yes | (c, k)-minor-sparsity and the labelled form; its Check says that counting empty labels changes nothing for c ≥ 0, which the comparison needs |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §3.1 | open head | yes | 2Γ(σ) = 2c − n + e − F(σ), isolated vertices counted in F |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §3.4 | open head | yes | (3, 2g)-minor-sparse from rotation genus at most g |
| addition | PlanarMaps 1.1, 1.2 | main | yes | `CombinatorialMap` (fields `σ`, `α`, `α_involutive`, `α_free`), `toPermutationTriple`, the invariants; "the loop of the Conventions" and the disks of 3.5 exist |
| addition | Tau Ceti, as PlanarMaps 1.1 and 1.2 attribute it to BelyiMaps 0.1, 0.5, 0.6 | at the pin | yes | `ofTwo σ0 σ1` has third component `(σ1 * σ0)⁻¹`; `IsConnected` asks n ≠ 0; `orbitCount` counts the classes of `SameCycle`, fixed points included |

Pinned declarations opened: Mathlib `IsAddTorsionFree` (`Mathlib/Algebra/Group/Monoid.lean`), `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`, `Module.finrank_prod`, `Module.finrank_pi`, `LinearMap.finrank_le_finrank_of_injective`, `Equiv.Perm.SameCycle.setoid`, `Function.Involutive.toPerm`, `finRotate`, in the files the README names; Tau Ceti `SimpleGraph.hammingGraph`, `SimpleGraph.hypercube` (on `Fin d → Bool`), `SimpleGraph.hammingGraph_adj`, `SimpleGraph.hammingGraph_connected` (nonempty alphabet), `TauCeti.orbitCount`, `TauCeti.orbitCount_conj`, `Equiv.Perm.orbitCount_inv`, `Equiv.orbitCount_permCongr`, `TauCeti.PermutationTriple.ofTwo`, `.IsConnected`, `.eulerChar`, `.genus`, `.even_eulerChar`, `.IsConnected.eulerChar_le_two`.

Sources: the twelve files of OAI26lib that the README names were read at the cited commit. Statements compared at the source: flows, disks, open lifts, limited maps and panels (OAI26lib Disk.lean lines 45–84, identical in content to the Conventions; flows in any additive commutative group); the torsion-free hypothesis (DiskBasic.lean line 103); routings and the routing theorem (DiskRouting.lean lines 48–54, 344–346); rank at most k, contraction, the private slot bound with 2#s + k and the recorded bound 200 (lines 411–418, 462–465, 749–751, 816–819), and the class (SR) from them (lines 838–856); windows, substitution and gluing (DiskWindow.lean lines 22–50, 107–109, 189–192); cable terminals, the reversed wiring, connectedness at a scale and limitation by N·L (DiskCable.lean lines 54–66, 83–103, 174); grids and their terminals (DSLGrid.lean lines 27–31, 130–131, 176–177, 191). Each says what the README says of it, with the narrower forms the README declares (a torsion-free group, a scale, the bound 200).

The addition: placed after the last unit of PlanarMaps Layer 1 (1.7) and before its Examples, as a heading of the level of 1.7, with route, Checks and a *Needs:* line in the form of 1.1 and 1.2; no source line, no record line, no gap. It is stated at the supplier's generality (any finite dart type, any rotation, connected or not), is not shaped by port maps, and every clause follows from 1.1, 1.2 and the Tau Ceti statements it names, as its route shows. The main README has no mention of an id 1.8. Its Lean unit uses fully qualified names and no command, and falls inside the supplier's file-level `noncomputable section`, which runs to the end of the file. No roadmap on main or at an open head defines maps whose edge involution may fix darts.

Ownership: searched by object (maps with stubs, discs with a boundary, routings, run structures, total genus of port maps) in the roadmaps on main and at the 80 open heads supplied; the only neighbour is the edge-deletion section of C01, which the README names in Scope. No declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap file I could read.

Filed text: 11 sections compared (the paragraphs on scope, statuses, notions and conventions, §§1–7, "Why it matters" and "Known sources" of board issue 40722); departures: none. The citations of SurfaceTopology in the filed §2 and §5 Comparisons remain uncarried by name; an earlier repair marked that not actionable in this package because that roadmap is never cited, the reason holds, and it is not re-raised (see "For the human reviewers"). Carried with a stronger form beside the filed one: filed §1(b) (torsion-free kept as 1.2(c)), §5(b) (200(#S + k) kept after 109·#S + 54k), §6 (L, n ≥ 1 widened to all natural numbers, the N·L tests kept in 5.1(c)). Filed §3(d) and §5(c) are carried as citations of PlanarPricesInPositiveCharacteristic §2.2(a), (b), whose statements agree with the filed ones. The addition filed "to PlanarMaps §1.2" is placed at the end of PlanarMaps Layer 1, as additions are.

Source independence: 12 passages compared with 1 source (the header and the six docstrings of Disk.lean, the headers of DiskEuler, DiskRouting, DiskCable and DiskWindow and the comment on contraction, against the README's introduction, the Conventions, the openings of Layers 2–5, 3.2, 4.1 and eight docstrings of `Suggested.lean`), none shared beyond formulas and runs of at most three words; largest share OAI26lib, 15 of 15 Locator lines; contents compared with OAI26lib's files: independent (Layer 3 joins the first half of DiskRouting with DiskWindow, Layer 4 takes its second half, Layer 5 joins DiskCable and DSLGrid, and 2.3, 2.6, 3.3(b) and 4.4 have no counterpart; the order is forced by the needs 2.2 → 1.1 and 1.2, 3.2 → 1.1 and 1.2, 4.1 → 3.2, 5.1 → 4.3).

Research link: 3.2 and 4.3 are complete routes of the open-lift and sparse-minor classes that the formal library of the OpenAI Math Release (OpenAI, 2026, unrefereed) feeds into the diagonal argument of NoPatchRuleByDiagonalization; 2.6 and 4.4 relate them to Euler's formula for maps and to rotation genus. Rests on the README Summary and the library's file headers. No refereed article is named.

Scope: POSSIBLY OUT OF SCOPE — field: combinatorics of maps and linear algebra, mathematics. OAI26lib (github.com/openai/math, an unrefereed code repository, verified from its files) carries the central notions and the headlines 3.2(a), 4.3, 5.1(c), 5.2 and the criterion in the forms 2.2 and 2.5; decision 1 meets those. The headlines 2.6(b) and 4.4(b), the count form 2.3(c) and the PlanarMaps addition are written here: the library does not carry them and the README cites no refereed source. The pull request's author matches no source owner.

## Not verifiable

- That `Suggested.lean` and the addition's Lean unit elaborate: no Lean is run in this pass. The elaborated types supplied for the 39 declarations were read, and the addition's unit was read against the supplier's file on main (namespace, the fields `σ`, `α`, `α_involutive`, `IsConnected`, `eulerChar`, `IsPlanar`, `facePerm` exist there).
- The counts of the package's own random samples (786 and 388 in 2.3, 729 and 580 in 2.6, 300 and 2,784 in 2.4, 310 in 3.2, 700 in 4.4, 3,000 in the addition): my samples are different ones and agree in every conclusion. The two random experiments of 2.4 were not rerun; 2.4(b) and (c) were checked by the case analysis in the table.
- That the later parts use the sections which "Downstream consumers" assigns to them (line 504): Parts III–VIII are packages on the board whose texts were not read; Parts IX and X are planned, as the README says.

## Source issues

- none

## For the human reviewers

- Scope: 2.3 (README line 170), 2.6 (line 233), 4.4 (line 407) and the PlanarMaps addition are marked "written here", with no refereed source; OAI26lib carries the rest. Whether the maintainers' decision 1 reaches them is theirs to say.
- Licence: `wedge`, `area`, `PortMap.IsFlow`, `IsDisk`, `Limited`, `IsPanel`, `IsRouting`, `exists_routing`, `gridTerminal` and `grid_isPanel` of `Suggested.lean` agree in statement, and partly in names and binders, with openai/math `Diagonal/Disk.lean`, `DiskRouting.lean` and `DSLGrid.lean` (repository licence Apache-2.0).
- Filed citations not carried by rule: the filed text (board issue 40722, §2 and §5 Comparisons) cites SurfaceTopology Layers 5, 7 and 10; that roadmap may not be named, so the README keeps the mathematics without the name. An exception or a waiver is a maintainer's decision.
- The manifest records the library's repository under the licence class "author-page" (`sources.toml`); the library is machine-written and unrefereed, as the README says.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "189c7236f26054ab181c7ca70daca6a531be2bb0", "job": "RT-NoPatchRuleByDiagonalizationPartII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
