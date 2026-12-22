# PORT-NoPatchRuleByDiagonalizationPartII: report

## Branch, build, gate

- Branch `roadmap/no-patch-rule-by-diagonalization-part-ii`, head commit `43e69c7` ("NoPatchRuleByDiagonalizationPartII: roadmap (README, Suggested.lean, metadata)"), on top of `ccca994` (the supplier addition PlanarMaps §1.8, already applied by the worker). Only `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/{README.md,Suggested.lean,metadata.toml}` are added; nothing else in the tree changed.
- Build outcome line: `⚠ [3141/3142] Built TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII.Suggested (2.7s)`, then `Build completed successfully (3142 jobs).` Warnings: 7, all `declaration uses 'sorry'` (lines 150, 208, 236, 247, 260, 303, 357, one per headline theorem); no other warning.
- Gate summary line: `gate NoPatchRuleByDiagonalizationPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

This roadmap serves the end goals of the programme on the failure of the patch rule: the two statements that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make given named inputs (for smooth projective schemes of dimension at most 2 over finite fields, line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1); for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds), and the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. NoPatchRuleByDiagonalization proves the failure of the patch rule given named classes and inputs, and it reaches the first two modulo a prime through PlanarPricesInPositiveCharacteristic and the others in the dyadic reading through ArithmeticTensorProductFormula. This second part writes complete routes for two of those classes, open lifts (OL) and sparse minors (SR), which PlanarPricesInPositiveCharacteristic §2.2 states, and builds the theory of discs on port maps they rest on, with no surface defined anywhere: the area identity of flows stands in for planarity, and maps "limited" by a few linear tests stand in for bounded genus. Its headlines are the disc criterion (a connected port map on a finite set is a disk along distinct stubs t₀, …, t_(b−1), b ≥ 1, exactly when #V − E + F₀ = 1 and the tᵢ lie in this cyclic order on one face cycle, and the same holds for maps with stubs of any rotation); the routing theorem (every connected port map routes boundary flows linearly, with exact boundary area, along some enumeration of any set of its stubs, which gives (OL)); the bound of 109·#S + 54k ≤ 200(#S + k) on the arcs of a map limited by k, for every partition into connected blocks (which gives (SR)), together with limitation of every finite port map by twice its total genus; and cable assemblies of panels over the hypercube, limited by one test per cable, and rectangular grids as panels. It also adds a new section to PlanarMaps, maps with stubs and discs with a boundary (§1.8, at the end of its Layer 1), and identifies the disc criterion with that notion.

## Roadmaps this one depends on that are still pull requests

NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII and EdgeSeparatorsOfMinorSparseGraphs (the last for comparisons only, on the *Needs:* lines of 4.3 and 4.4 marked "for the comparison only"). All four are earlier in the merge order. PlanarMaps, GraphSearchStructure, YoungIntegrationAndRoughPaths and BelyiMaps (named in Scope only, for the addition) are on main.

The overlap report lists PlanarMaps §1.8 as "defined only by an open revision", namely the EdgeSeparatorsOfMinorSparseGraphs pull request. That is a different unit with the same number, "Deleting and contracting an edge"; this roadmap's §1.8 is its own addition, already applied in `ccca994`. The two additions share the id (review remark C01). The second to merge renumbers its addition and its citations. EdgeSeparatorsOfMinorSparseGraphs is earlier in the merge order, so this one is likely to be second. Its citations of PlanarMaps §1.8 are on README lines 23, 26, 239, 245, 247, 263, 321, 325, 342, 413, 417, 419, 438, 505, 516, 523, 525, 546, 565 and 566, and in three docstrings of `Suggested.lean` (lines 37, 38 and 158).

## What moved from the Lean file to the README

Nothing. The package's `Suggested.lean` already meets the Lean form: 7 headline theorems (2.3(c), 2.6(b), 3.2(a), 4.3, 4.4(b) with (c), 5.1(c) and 5.2) and the 32 definitions they need, all with real bodies. It has no sorried data, no padding, no `set_option` and no `example`. It is kept byte for byte. Imports: `Mathlib.Algebra.Module.Pi`, `Mathlib.Logic.Equiv.Fin.Rotate` and `TauCeti.GroupTheory.Perm.OrbitCount.Basic`, all present at the pins. A temporary `#min_imports` at the end of the file (removed again, so the file is byte-identical to the package's) printed "Imports are minimal."

**Signature check.** I appended `#check @name` for all 39 declarations to a temporary copy of the file, built it once with the brief's build command, and restored the file. Then I compared each elaborated type with its README statement. Every hypothesis the prose has is in the signature: `[Fintype V]`, `G.Connected`, `[NeZero b]`, `Function.Injective t`, the stub hypotheses, `[Fintype I]` with `G.IsConnectedPartition p`, the panel hypothesis and `IsCableAssembly` in `limited_of_isCableAssembly`, and `b ≤ m + 1` in `grid_isPanel`. No section binder is lost. Nothing changed.

## Supplier replacements and duplication removals

- **Supplier replacements: none needed.** The package already cites its suppliers instead of restating them. The classes (OL) and (SR) are cited to PlanarPricesInPositiveCharacteristic §2.2(a)–(b), and flows, disks, open lifts and panels to NoPatchRuleByDiagonalization §2.1. Every supplier section, re-read at its head (table below), still states what is used. Part I's head has moved since the accepted review (bc4377d → 665c444); §§1.3, 2.1, 2.2(b) and 4.1 are unchanged in what this roadmap uses.
- **Duplication sweep** of the pinned Mathlib and Tau Ceti, by object: port maps, flows on darts with an area form, maps with stubs, routings, limited maps, the signed area of a list. Nothing found; the Tau Ceti hits for "stub" and "dart" are in quiver theory and unrelated. The library near-match leads give no candidate (Loogle has no hits for the constants; LeanSearch was unavailable, HTTP 500).
- **Duplication sweep of main and the open roadmap pull requests**, with `roadmaps grep` for: maps with stubs, open lifts, routing, limited by, cable assembly, grids as panels, run structure, port map, disc with a boundary, stub deletion, partial merger, slots, total genus. The only owners of shared objects are the cited suppliers, plus the "Deleting and contracting an edge" unit that EdgeSeparatorsOfMinorSparseGraphs adds to PlanarMaps. Scope already tells that unit apart from §1.8. Every other hit is unrelated, for example "clopen liftability" or "wide-open lift". No removal.
- No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap. Part I declares `PortMap`, `wedge`, `area`, `totalArea` and `PortMap.IsDisk`, but in its own namespace.

## Anything unresolved

1. **Grids as panels have two owners on the board.** The board package NoPatchRuleByDiagonalizationPartIV has an accepted design and a package under review (changes requested). It is earlier in the merge order than this roadmap (line 548 against 550). Its design states "grids are panels" as its own §6.5, together with the area identities it uses. It adds: "This statement belongs with the disc theory of port maps that NoPatchRuleByDiagonalizationPartII develops, whose plan includes it; this part comes before that one, so the statement is made here, and that part cites it."
   - This roadmap states the same thing as 5.2, the filed §7, and lists Part IV among its consumers ("NoPatchRuleByDiagonalizationPartIV the grids (5.2)"). That consumer line contradicts Part IV's design.
   - I kept 5.2 and the line as the accepted package has them, for three reasons. Part IV is neither on main nor an open roadmap pull request, so a citation of it cannot be checked by the section check and would come back UNRESOLVED. Its package is not accepted, so §6.5 may still be renumbered. And a port does not re-plan.
   - Why this roadmap can own it: grids as panels are disc theory of port maps; they are filed here as §7; and Part IV's own text says the statement belongs here.
   - It needs a decision by the worker or a maintainer: either move Part IV after this roadmap in the merge order, so that Part IV cites 5.2 (its 6.5 would then go); or, once Part IV is a roadmap pull request, replace 5.2 here by a citation of Part IV §6.5 and drop `grid_isPanel`, `grid`, `gridPartner` and `gridTerminal` from `Suggested.lean`.
2. **The shared id PlanarMaps §1.8** (C01, above). The worker renumbers at whichever merge comes second.
3. **Summary length.** The opening runs to about 576 words, against the brief's "up to about 500" for a long roadmap. It carries the filed end goal with its chain, four headlines with their hypotheses, four neighbours and a guide to the layers. I did not shorten it further, so as to drop none of that.
4. The later parts named under Downstream consumers (Parts III, V–X) exist only as board targets. Their citations of this roadmap come from their filings and triage. Part V's triage suggests citing Tau Ceti's hypercube instead of 5.1(a). The consumer list is informational and creates no edge.

## Review remarks applied (accepted review REV-PKG~2) and review-pass fixes

- **C01** (two units numbered PlanarMaps §1.8): no change, as the remark says; recorded above.
- **N01** (needs lines named the addition by a layer and a description): applied. The *Needs:* lines of 2.6, 3.3 and 4.4, and the Dependencies paragraphs of Layers 2, 3 and 4, now cite `PlanarMaps §1.8` (with §1.2 as `PlanarMaps §§1.2 and 1.8`). The section check now resolves it, because the addition is in the tree.
- **N02** (needs lines list sections used only for a comparison): applied in the second form the remark offers, the form main uses for Check-only needs. The line now says what the item is for:
  - 1.1: YoungIntegrationAndRoughPaths §3.1 and Layer 3 (for the comparison only).
  - 2.2: PlanarMaps §1.5 (for the comparison only).
  - 3.2: 2.3 and 2.6, and GraphSearchStructure §4.2 (for the comparison only). 3.2's route uses neither 2.3 nor 2.6, so they no longer stand unmarked.
  - 4.3: NoPatchRuleByDiagonalization §2.2 and EdgeSeparatorsOfMinorSparseGraphs §1.1 (each for the comparison only).
  - 4.4: PlanarMaps §1.5 and EdgeSeparatorsOfMinorSparseGraphs §§3.1 and 3.4 (for the comparison only). 4.4's route gets its dimensions directly and names PlanarMaps §1.5 only for comparison.
  - The Layer 4 Dependencies sentence for 4.4 was rewritten to match.
- **Review-pass fixes** (my own reading as an upstream reviewer; no statement changed):
  - 3.2(b) and 4.3 said of PlanarPricesInPositiveCharacteristic "that roadmap states and owns it, it is not restated here as a target". The brief keeps ownership statements for Scope and ownership, which already lists the two classes. Both now read "This is the statement of PlanarPricesInPositiveCharacteristic §2.2(a) [(b)], the class (OL) [(SR)] of NoPatchRuleByDiagonalization §4.1, and … is a complete route to it."
  - The Lean sentence of 3.2 now reads "(b) is not stated there".
  - Summary, sparse-minors headline: "every set S of blocks" became "every finite set S of blocks", since the bound counts #S. 4.3 and the Lean statement (`S : Finset I`) already had this.
  - Downstream consumers and Scope said "the planned" before Parts IX and X only, although the list opens "planned as roadmaps of their own". The duplicates were removed and the list in Scope was punctuated as one list.
- Shape: the package README was already in the brief's order: Summary, Conventions, Layers 1–5, Downstream consumers, Scope and ownership, Exact supplier contracts, References. Its Summary opens with the end goal and its chain. No reordering was needed.
- `metadata.toml`: `topic = "math.CO"`, `core = true`, as for a combinatorics roadmap (compare PlanarMaps on main). Kept.

## Dependency check

```text
depcheck: 79 roadmaps, 291 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against be860fc9a9fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations (resolved at the heads named above, main at be860fc, pins of this manifest)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | YoungIntegrationAndRoughPaths §3.1 and Layer 3 | main, `### 3.1` and Layer 3 Examples | yes | Chen's identity for p < 2; twice the Lévy area as `sigCoord [0,1] − [1,0]`; comparison only |
| 1.2, 1.3, 2.1, 3.1, 3.3, 5.1, 5.2 | NoPatchRuleByDiagonalization §2.1 | head 665c444, `### 2.1 Flows and the area identity` | yes | flows exposed on any list in ℚ, ℚ²; disks, open lifts; panels for every b; (a) boundary sums; Checks on repeated and non-stub lists |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | head 571f6d5 | yes | maps with four ports, stubs, connectedness, area identity along distinct stubs ("Patch rule" item) |
| 1.2, 3.2, 4.1, 4.3, 4.4 (Check) | PlanarPricesInPositiveCharacteristic §2.2 | head 36ed10d | yes | limited maps, connected partitions, arcs, sparse up to k, panels b ≥ 1 limited by 0, (a), (b); its Check finds the one-vertex torus limited by 2 and not by 1; its area is half of ours, and every identity is homogeneous |
| 2.2 (comparison), 4.4 (comparison) | PlanarMaps §1.5 | main | yes | dim Z = E − V + 1 and face boundaries span F − 1, over 𝔽₂ |
| 2.6, 4.4 | PlanarMaps §1.2 | main | yes | `IsPlanar`, genus, χ = 2 − 2·genus |
| 2.6, 3.3, 4.4 | PlanarMaps §1.8 | this branch (`ccca994`) | yes | maps with stubs, χ = V − E + F, stub deletion with χ = χ(M°) + 2z, the dichotomy, discs with a boundary |
| 3.2, 4.3 | NoPatchRuleByDiagonalization §4.1 | head 665c444 | yes | (OL) and (SR) as named statements; "its route is planned for Part II" |
| 3.2 (comparison) | GraphSearchStructure §4.2 | main | yes | spanning trees of connected graphs |
| 4.3 (comparison) | NoPatchRuleByDiagonalization §2.2 | head 665c444 | yes | (b): the minor of blocks has at most 100(#s + k) edges |
| 4.3 (comparison) | EdgeSeparatorsOfMinorSparseGraphs §1.1 | head 35a6ed3 | yes | (c, k)-minor-sparsity and its labelled form |
| 4.4 (comparison) | EdgeSeparatorsOfMinorSparseGraphs §§3.1, 3.4 | head 35a6ed3 | yes | rotation genus of loopless multigraphs; (3, 2g)-minor-sparsity |
| 5.1 | NoPatchRuleByDiagonalization §1.3 | head 665c444 | yes | scales, processors, neighbours |
| 5.1 | Tau Ceti `SimpleGraph.hypercube`, `SimpleGraph.hammingGraph_adj`, `SimpleGraph.hammingGraph_connected` | pin f98bd9c, `TauCeti/Combinatorics/SimpleGraph/Hamming.lean` lines 70, 76, 133 | yes | connectedness needs a nonempty alphabet; `Bool` is one |

Also checked at the pins: Mathlib 9a422c5 has `IsAddTorsionFree` (`Mathlib/Algebra/Group/Monoid.lean` 526), `LinearMap.finrank_range_add_finrank_ker` and `LinearMap.injective_iff_surjective_of_finrank_eq_finrank` (`Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean` 173, 204), `Module.finrank_prod` and `Module.finrank_pi` (`Mathlib/LinearAlgebra/Dimension/Constructions.lean` 160, 288), `LinearMap.finrank_le_finrank_of_injective` (`Mathlib/LinearAlgebra/Dimension/StrongRankCondition.lean` 540), `Equiv.Perm.SameCycle.setoid`, `Function.Involutive.toPerm`, `finRotate` and `Function.minimalPeriod`. Tau Ceti f98bd9c has `TauCeti.orbitCount` (fixed points counted, `GroupTheory/Perm/OrbitCount/Basic.lean` 120), `TauCeti.orbitCount_conj`, `Equiv.Perm.orbitCount_inv`, `Equiv.orbitCount_permCongr`, and `TauCeti.PermutationTriple` with `ofTwo`, `IsConnected`, `eulerChar`, `genus`, `even_eulerChar`, `IsConnected.eulerChar_le_two` and `IsConnected.two_sub_two_mul_genus`. BelyiMaps on main has #### 0.1, 0.5 and 0.6.

The citation lead list (`roadmaps resolve`) gives 11 Lean names "found nowhere". All 11 are this roadmap's own declarations, confirmed by the `#check @` run.

## Ownership

Ownership against open work was checked by object in the roadmaps on main, at the heads of all open roadmap pull requests (with `roadmaps grep`, which covers the 58 heads of the brief's list), and in the board's packages (NoPatchRuleByDiagonalizationPartIII–X, DivisorClassesOnSurfacesOverFiniteFields).

- This roadmap owns:
  - flows in abelian groups;
  - the disc criterion and its labels;
  - maps with stubs, as the PlanarMaps addition;
  - routings and windows;
  - the slot bound and the bound 109·#S + 54k, which no other roadmap states (PlanarPricesInPositiveCharacteristic's outline gives 200);
  - the genus bound, cable assemblies and grids.
- The classes are owned as statements by PlanarPricesInPositiveCharacteristic §2.2 and cited.
- The one board-level conflict is grids as panels with NoPatchRuleByDiagonalizationPartIV §6.5 (unresolved item 1).

## Adversarial pass (values computed in this port)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, φ = rot ∘ flip | one vertex, ports 0, 1 paired, 2, 3 stubs | φ: (v,0)→(v,2)→(v,3)→(v,0), (v,1) fixed; flip ∘ rot sends (v,0) to (v,0) | witness separates the two composites | none |
| Conventions, area witness; 1.1 Checks | unit square; (1,0),(0,1) and reversed; square of side 2 | 2; 1 and −1; −2 backwards; 8 | as stated | none |
| 1.2(a),(b) Check, ℤ/2 | one vertex, values 1, 1, 0, 0, l = ((v,0)) | vertex sum 0; u(d) = −u(d) everywhere; u(v,1) = 1 ≠ 0; Σ over l = 1 | 2-torsion breaks both | none |
| 1.2 Check "stubs are needed in (d)" | one-vertex torus (0,2), (1,3) paired | along all four darts no oddness condition, both sides area(u(v,·)); closed flow (1,0),(0,1),(−1,0),(0,−1) satisfies u(v,2) = −u(v,0), u(v,3) = −u(v,1), total area 2 ≠ 0 | disk along its darts, not along () | none |
| 2.2(a) key identity | x = (1,1,−2), y = (0,1,−1), c = (0,1,2) | c_(i+1) − c_i = 1, 1, −2 = x; area = 1 − 1 + 1 = 1; Σ(2c + x)y = 0 + 3 − 2 = 1; Σ c·y = −1 | identity holds, variant fails | none |
| 2.2 Check "count alone" | one vertex, t = ((v,0),(v,2),(v,1)) | dim A = 3 ((v,3) forced 0), dim C = 3 (c(v,3) = c(v,0)), 3 + 1 = 3 + 1; indicator of (v,1): c(φ t₀) = 1, c(t₁) = 0; flow (1,0),(0,1),(−1,−1),(0,0): total area 1, along t: −1 + 1 − 1 = −1 | count holds, not a disk | none |
| 2.1(a), B onto | general boundary net | 1_(t₀) ∈ A (t₀ a stub, so flip d = t₀ only for d = t₀); 1_d − 1_(flip d) ∈ A with image 1_(v(d)) − 1_(v(flip d)) | span ℚ^V by connectedness, b ≥ 1 used | none |
| 2.3 Check / 4.3 Check, counts | one vertex, four stubs; G(n, m) at b = 1 | E = 0, F = 1, F₀ = 0, 1 − 0 + 0 = 1; (n+1)(m+1) − (2nm + n + m) + nm = 1; G(2,3): 17 edges, 34 arcs ≤ 1,308 | as stated | none |
| 2.4 Check, cycle without marks | π = (d e), keys 0, 1 | labels (0,0,none), (0,1,none); at e: 0 ≤ 1, 0 ≠ 1, 1 = 0 + 1, λ′¹ = 0, λ′³ = none; at d: 0 = 0, λ² = 0, λ³ = none | pass | none |
| 2.4 Check, priority of marked keys | π = (d e), e marked 0, κ = 0, 1 | violates κ(marked) ≤ κ(unmarked); root(d) = d, third label entry none | shows why the condition is needed | none |
| 2.5 Check, port order | one vertex, t = ((v,0),(v,1),(v,2)), keys 0..3 | roots: 3 marked darts, root(v,3) = (v,0); marked count 3; 3 + 1 = 3 + 1; successor marks 1, 2, 0 | ordered: disk | none |
| 2.6 Checks | σ = (0 1 2), α = 1; D = {0} | area(p,q,r) = wedge(p,q) (r = −p − q); area(p,r,q) = wedge(p,r) = −wedge(p,q); flow 0 only, 1 − 0 + 0 = 1 | as stated | none |
| 2.6, final sentence | connected port map with or without an edge | no edge: one vertex, φ = rot; with an edge: z = 0, M° connected, χ(M°) = χ (PlanarMaps §1.8) | dichotomy as stated | none |
| 3.1 Check | l = ((v,0),(v,0)) | Σ over l = 2x(v,0) = 0, so x(v,0) = 0, Rx = 0, area 0 = area of two zero vectors | routing without open lift | none |
| 3.2 Check, genus one | two vertices of the Check | φ: (v,0)→(v,1)→(v,2)→(w,1)→(w,0)→(v,3)→(w,3)→(w,2)→(v,0), one 8-cycle; V − E + F = 2 − 3 + 1 = 0; V − E + F₀ = −1 | routed, never a disk | none |
| 4.1 Check, square | G(1,1), singletons, S all | 4 edges, 4 vertices: closed flows a line; values parallel, every wedge 0; each vertex 2 neighbours, Σ|l(i)| = 8 = arcs | limited by 0; arcs agree | none |
| 4.2 constants | general; #I = 3 | Σ_c slots(i) = ⌊|l|/2⌋·3^(#I−3), so 54·Σ_c = 2⌊|l|/2⌋·3^#I ≥ (|l| − 1)·3^#I; sum: Σ|l| ≤ 54(2#S + k) + #S = 109#S + 54k; #I = 3: 27·2 = 54 ≤ 81; #I ≤ 2: no pair, |l(i)| ≤ 1 | constants agree | none |
| 4.2 Check, duplicates | 1,000 copies of j | area of repeated vector = Σ wedge(v,v) = 0; 1,000 > 109 > … | duplicate-free needed | none |
| 4.3, constants | k = 0, #S = 4 | 436 against 800; 200(#S + k) − (109#S + 54k) = 91#S + 146k | as stated | none |
| 4.4(a) | rank form | ker τ ∩ Z ⊆ rad ω, codim ≤ k; conversely Z → Z/rad ≅ ℚ^r extended to all darts | iff holds | none |
| 4.4(b) route | connected G | ∂c(d) = c(flip d) − c(d) for c φ-invariant, 0 at stubs; ker = constants, so dim F − 1; total area of (∂c, y) = Σ_d (c(d) + c(flip d)) y(d) = 0 (odd under flip, y = 0 at stubs); rank ≤ (E − V + 1) − (F − 1) = 2 − χ | bound holds | none |
| 4.4 Checks | torus; figure eight; empty map | (s,t,−s,−t): form 2(st′ − ts′), rank 2, χ = 0; χ = 1 − 2 + 3 = 2, area 0; c = V = E = F = 0 | as stated | none |
| 5.1(c) | L = 0, 1, 3; reversed ends | other end = −(reversed block): area −area(block); test at other end = −test; number of ends with p_i = 0: 0 at L = 0, 1 at L = 1, 12 at L = 3; Lean 2^L·L/2 = 0, 1, 12 | one test per cable suffices | none |
| 5.1(b) | L = 0, a = 0, empty panel | one index, chain of no steps (1.3(a)) | connected | none |
| 5.2 Check | φ at the top row | flip((0,0),0) = itself, rot gives ((0,0),1); flip((0,0),1) = ((0,1),3), rot gives ((0,1),0); V − E + F = (n+1)(m+1) − (2nm+n+m) + nm + 1 = 2 | top stubs met left to right | none |
| Lean context | all 7 theorems | `#check @`: every binder of the prose present (listed above) | no lost hypothesis | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope paragraph | Summary, Conventions, Layers 1–5, Scope and ownership | reworded (the filed three layers are five layers of the roadmap's own) |
| Statuses (T1; with a Lean declaration, proved in the collection's development at its Source line) | Conventions "Routes"; Locator line and "Route detail: in full" in every section | same |
| Notions of Part I | Conventions; NoPatchRuleByDiagonalization §§1.3, 2.1, 4.1 and PlanarPricesInPositiveCharacteristic §2.2 | cited: NoPatchRuleByDiagonalization §§1.3, 2.1, 4.1 (the filed Part I §2, §4, §9 followed to their present ids) and PlanarPricesInPositiveCharacteristic §2.2, where Part I takes limited maps, partitions, arcs and k-sparsity |
| Conventions | Conventions | reworded |
| §1(a) | 1.1 | reworded |
| §1(b) | 1.2(a)–(d) (with 1.2(c) the torsion-free form as filed), 1.3 (renaming) | same; "a panel is Limited(G, 0)" stated for every b in 1.2(d), which says that for b ≥ 1 it is PlanarPricesInPositiveCharacteristic §2.2(b) |
| §1(c) | 1.3(a)–(c) | reworded |
| §1 Route, Comparison, Needs, Source | routes of 1.1–1.3, 1.1 Comparison, *Needs:*, Locators | reworded; the comparison citation of YoungIntegrationAndRoughPaths is marked "(for the comparison only)" on the *Needs:* line, as filed "(comparison)" |
| §2 Data, (a) | 2.1 | reworded |
| §2(b) | 2.2(b), key identity as 2.2(a) | reworded |
| §2(c) | 2.4 | reworded |
| §2(d) | 2.5 | same |
| §2(e) | 2.3 | same; Lean `PortMap.isDisk_iff_counts` |
| §2 Check | 2.3 Checks | reworded (recomputed on another sample) |
| §2 Comparison | 2.6 (a target for maps with stubs of any rotation, port maps its instance), 2.2 Comparison, Scope ("Not proved and not used") | moved; the filed citations of SurfaceTopology Layers 5 and 7 are NOT CARRIED by name: SurfaceTopology is on the brief's list of roadmaps never cited and the gate refuses its name (settled as F04 of round 1); the mathematics of those comparisons is kept in prose |
| §2 Needs: addition to PlanarMaps §1.2 | PlanarMaps §1.8 (applied in `ccca994`), cited by id in 2.6(c), 3.3(b), 4.4(c) and now on the *Needs:* lines of 2.6, 3.3 and 4.4 | moved: an addition is a new section at the end of the layer, so the filed "§1.2" is §1.8 (a placement, not a change of statement) |
| §3(a)–(b) | 3.1 | same |
| §3(c) | 3.2(a) | same; Lean `PortMap.exists_routing` |
| §3(d), the class (OL) | 3.2(b) | cited: PlanarPricesInPositiveCharacteristic §2.2(a), the class (OL) of NoPatchRuleByDiagonalization §4.1, as following from 3.2(a) with 3.1. The cited statement is the filed one; its area is half of this roadmap's, and the identity is homogeneous |
| §3 Comparison | 3.2 Comparison | reworded |
| §4(a)–(c) | 3.3(a) | reworded |
| §4 Remark | 3.3(b) | same |
| §5 definitions, (a) | 4.1 | same |
| §5(b) | 4.2 | same (both bounds) |
| §5(c), the class (SR), and "a panel satisfies Sparse(G, 0)" | 4.3 | cited: PlanarPricesInPositiveCharacteristic §2.2(b), which states both, as following from the bound of 4.3. That bound is the filed route's 109#S + 54k, for every partition and every S, with the panel case at 109·#S. PlanarPricesInPositiveCharacteristic states 200(#s + k); the filed statement is the same |
| §5 Check | 4.2 and 4.3 Checks | same |
| §5 Comparison (i) | 4.3 Comparison | reworded (EdgeSeparatorsOfMinorSparseGraphs "§1(a)" is its §1.1) |
| §5 Comparison (ii) | 4.4(a)–(c) | moved: a target written here |
| §5 Comparison (iii) | 4.4 Comparison | reworded (EdgeSeparatorsOfMinorSparseGraphs "§3", "§3(c)" are its §§3.1, 3.4); the filed SurfaceTopology Layer 10 is NOT CARRIED by name (dropped-names list, F04); the planar edge bound with closure under minors stays as a classical fact |
| §5 Comparison (iv) | 4.4 Comparison and Checks | reworded (the open converse kept; another sample) |
| §6 Data, (a)–(c) | 5.1 | same at a scale (the last paragraph of 5.1, limited by N·L); stated for all L, n, a beside it; Lean `limited_of_isCableAssembly` with one test per cable |
| §6 Comparison | 5.1, last paragraph | reworded |
| §7(a) | 5.2 | same; Lean `grid_isPanel`. The board package NoPatchRuleByDiagonalizationPartIV states the same as its §6.5 (unresolved item 1) |
| §7 Check | 5.2 Checks | same |
| Not in this part | Scope and ownership | same |
| Why it matters (end goal) | Summary, first two sentences; draft pull request body | reworded |
| Known sources | References, `sources.toml` | same |

No row is `corrected`.

## Beyond the filed text

Nothing beyond the accepted package was added in this port. The package's additions stand:
- flows and boundary sums for groups without elements of order 2;
- the criterion for maps with stubs of any rotation as a target (2.6);
- the rank form of limitation and the integrality of the total genus (4.4(a), (c));
- cable assemblies for all natural L, n, a, with one test per cable;
- the PlanarMaps §1.8 addition beyond the filed one (`eulerChar_eq`, `eulerChar_eq_two_iff`, its Checks);
- the Checks and witnesses throughout, and `Suggested.lean`.

The port's own textual changes are listed under "Review remarks applied".

## Doubts about the filed text

- No filed statement is false as far as computed (table above).
- The filed citations of SurfaceTopology (Layers 5, 7, 10) cannot be carried by name (brief's never-cite list; the gate refuses the name). This is F04 of round 1, raised for a maintainer under "For the human reviewers" in the accepted review.
- I did not open the named formal development (OAI26lib, commit 25d68c0) in this port. The accepted review read its files at that commit and found the filed statuses borne out at the declarations named.
- Plain slips corrected in the package, unchanged here: Part I's filed §2, §4, §9 are its §1.3, Layer 2/§2.1 and §4.1; EdgeSeparatorsOfMinorSparseGraphs' filed §1(a), §3, §3(c) are its §§1.1, 3.1, 3.4; the filed "addition to PlanarMaps §1.2" is the new section PlanarMaps §1.8.

## Untrusted text

Nothing I read asked for any action outside this job: the filed text, the reports, the supplier READMEs at their heads, and the board's designs and targets of Parts III–X.


Pull request: #7944 (roadmap/no-patch-rule-by-diagonalization-part-ii at 43e69c7)
