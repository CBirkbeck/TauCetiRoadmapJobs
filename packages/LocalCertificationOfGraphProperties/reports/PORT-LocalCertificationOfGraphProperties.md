# PORT-LocalCertificationOfGraphProperties

Port of the accepted package `packages/LocalCertificationOfGraphProperties` into `TauCetiRoadmap/LocalCertificationOfGraphProperties/{README.md,Suggested.lean,metadata.toml}`.

- Branch: `roadmap/local-certification-of-graph-properties`, from main at `c99ab60`.
- Head commit: `9cd1e7dc0` "LocalCertificationOfGraphProperties: roadmap (README, Suggested.lean, metadata)". It changes only the three files of the folder.
- Build, `lake build TauCetiRoadmap.LocalCertificationOfGraphProperties.Suggested`: `Build completed successfully (3372 jobs).` There are 17 warnings, all `declaration uses 'sorry'`, one per theorem. There are no other warnings and no errors.
- Gate summary line:

      gate LocalCertificationOfGraphProperties: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

## Draft pull request body

This pull request adds the roadmap LocalCertificationOfGraphProperties. It was written for arithmetic end goals, which are stated given named inputs:

- line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1) for smooth projective schemes of dimension at most 2 over finite fields (DivisorClassesOnSurfacesOverFiniteFields);
- abelian varieties over global function fields have finite Ш and satisfy the rank and leading-coefficient formula (DivisorClassesOnSurfacesOverFiniteFields);
- the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

These goals are reached through the failure of the patch rule in NoPatchRuleByDiagonalization: through PlanarPricesInPositiveCharacteristic for the first two, and through ArithmeticTensorProductFormula for the others. The diagonal argument there runs on schemes with exactly one accepted labelling, on maps with four ports and values in ℕ, which NoPatchRuleByDiagonalizationPartIII states for it. This roadmap is the general theory behind those schemes, and it proves no arithmetic. It treats local certification of graph properties on three kinds of instance: graphs with identifiers, graphs with port numberings, and port maps with any number k of ports. It covers:

- verifiers, schemes and label size, the passages between the models, invariance under coverings, and locally checkable labellings;
- spanning trees certified by distances and by parent pointers;
- rooted forests, with subtree totals in any commutative monoid, interval numbers and depth-first times, and schemes for sums, counts and names;
- the universal schemes with identifiers and with port numbers only;
- lower bounds on label size:
  - by crossing edges on paths at radius one;
  - by gluing cycles at any radius, through a count of bipartite graphs without a four-cycle, for four properties of cycles;
  - a quadratic bound for symmetry;
- schemes with exactly one accepted labelling: parent labels by depth and least port, sum and name schemes, sum schemes as a class, and systems of equations in block totals compiled to a test of radius one.

## Roadmaps this one depends on that are still pull requests

- **NoPatchRuleByDiagonalizationPartIII.** Its §1.1, the triangular lemma, is how filed §10(a) is carried. It is listed under `## Exact supplier contracts` and cited in `## Scope and ownership`. No `*Needs:*` line names it. It is earlier in the merge order.

These open roadmaps are named only for comparison, in Scope and ownership, and are not suppliers: BooleanCircuitsAndBitArithmetic §3.1, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2.

The Summary names the roadmaps of the end goal and the chain to it. They are consumers or end goals, not suppliers: DivisorClassesOnSurfacesOverFiniteFields, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula. TateShafarevichFiniteness is on main.

Every `*Needs:*` line names only roadmaps on main: GraphSearchStructure §§1.1, 1.2, 2.1; ExpanderGraphs §5.1; GraphSymmetryAndCayleyGraphs §9.2. The supplier contracts also list two more roadmaps on main: SpanningTreesAndShortestPaths §§3.4, 3.6 and ExpanderConstructions §§1.1, 1.2.

## What changed in the port

Nothing moved from the Lean file to the README. The package's `Suggested.lean` already satisfied the Lean form:
- its 17 theorems are the headline theorems the Summary lists (2.1, 3.5, 3.6, 4.3, 4.5, 4.8);
- each of its 28 definitions is needed to state one of them, and each has a real body;
- there is no sorry'd data, no `set_option`, no padding and no example.

No headline that can be stated at the pins is missing.

The edits applied the package review's non-blocking remarks that the red-team rounds had left open:

1. **REV-PKG C01 (small correction).** The names now carry `[DecidableEq I]`, in `maskEnv`, in the `BlockSystem` namespace (`IsSolution`, `Test`) and in the section of the four theorems of 4.8.
   - The reason: the root bit `decide (n v = p v)`, the masking `if` and the filter in `IsSolution` used to elaborate with `Classical.propDecidable`. A consumer with names in `Fin M` then met an instance mismatch.
   - Verified: the review's four-port consumer term `existsUnique_blockSum G hn hp hled S hM w hw`, with `n p : V → Fin M` and `S : SumScheme 4 ℕ M {x | x ≤ B}`, now elaborates as written. I checked this in a temporary copy of the file, removed afterwards.
   - The README's Lean sentences of 4.7 and 4.8 now say that the names have decidable equality.
2. **REV-PKG C03 (small correction).** `metadata.toml` is now `topic = "math.CO"` with no `core` line. My own reading agrees: the roadmap builds the theory of distributed certification, from a Theory of Computing article and a DMTCS survey, and theoretical computer science leaves the key out. GraphSearchStructure, its nearest neighbour on main, has no `core` line either. Layers 2 and 4 are combinatorics of labelled graphs, but they serve the schemes.
3. **REV-PKG N02 (format note).** The structure fields `IdInstance.id_injective`, `PortMap.involutive`, `SumScheme.unique` and `SumScheme.sound` now have docstrings.
4. **REV-PKG C02 and N01** were already applied in the package (FIX-RT~2: 1.5's Lean sentence; `SumScheme.Label : Type*`; the sentence that the number 4.1 is not used). Nothing more was done.
5. **Summary.** Its opening now begins with the end goal the filed "Why it matters" gives, and then names the chain to it: NoPatchRuleByDiagonalization, through PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula, and NoPatchRuleByDiagonalizationPartIII. That chain is taken from NoPatchRuleByDiagonalization's and NoPatchRuleByDiagonalizationPartIII's own Summaries. What the roadmap builds follows. Two headlines changed wording:
   - The symmetry headline was "labels of order n² bits". It now says "no scheme of any radius with labels of o(n²) bits", which is what 3.6 states.
   - The block-systems headline now names k ≥ 1, injective names and a sum scheme that covers the map and the weights, the hypotheses of 4.8.
   - The Summary is 582 words with the title, above the guide's rough 500. The required end-goal chain takes about 150 of them.
6. The README already had the target order (Summary, How to read the build, Conventions, Layers 1–4, Scope and ownership, Exact supplier contracts, References), so no reordering was needed.

Reading the whole README again as an upstream reviewer found nothing else that is wrong, vacuous or unsourced. Every identity and count in the Checks and Examples was recomputed (table below).

**Elaborated signatures.** I appended `#check @name` for all 45 declarations, plus `@SumScheme.Label`, to a temporary copy of the file, built it once, then restored the clean file. Each elaborated type agrees with its README statement:
- the `Fintype V` binder is present on `existsUnique_sumCheck` and `existsUnique_nameCheck`;
- `NeZero k` is present on every Layer 4 theorem;
- `blockSum_total` carries neither the connectivity of the blocks nor `#V ≤ M`, as 4.8(a) says;
- `BlockSystem.headers_of_test` carries neither `#V ≤ M` nor weights in `W`, as 4.8 says;
- `SumScheme : … → Type (max u_1 (u_2 + 1))`, with `Label : Type u_2`, as 4.6 says;
- `IdVerifier` and `IdProperty` range over vertex types in `Type`, as 1.5 says.

The only change is the new `[DecidableEq I]` on `maskEnv`, `IsSolution`, `Test` and the four theorems of 4.8.

**Imports.** `#min_imports` says the six Mathlib imports are minimal but normalise to two: `Mathlib.Analysis.Real.Sqrt` and `Mathlib.Combinatorics.SimpleGraph.Acyclic`. I kept all six, since each names a module the statements use. No Tau Ceti module enters a statement.

## Supplier replacements and duplication removals

None in this port: no restatement was found to delete. The package already cites the triangular lemma (NoPatchRuleByDiagonalizationPartIII §1.1) and does not restate it.

Duplication sweep, by object, against main and the open roadmap pull requests (`roadmaps grep` at their heads, and the checkouts listed for the closest roadmaps):

| object | where else it occurs | outcome |
| --- | --- | --- |
| C₄-free bipartite graphs, the Zarankiewicz bound | no roadmap on main or open; "zarankiewicz" and "Kővári" match nothing | 3.4 owned here |
| Pinned Mathlib bound for the Zarankiewicz number | `SimpleGraph.zarankiewicz` is defined in `Mathlib/Combinatorics/SimpleGraph/Extremal/Zarankiewicz.lean`; no upper bound for s = t = 2 there | cited as a definition only |
| Port maps, environments, tests | NoPatchRuleByDiagonalizationPartIII, PlanarPricesInPositiveCharacteristic §2.2 and ArithmeticTensorPricesPartII §8.1 (four ports, finite) | the case k = 4, already in Scope and ownership |
| Port maps, rotation maps | ExpanderConstructions §1.1 (finite V, on main); ExpanderGraphsPartII (consumes it) | comparison, already in Scope and ownership |
| Rooted forests, subtree totals, preorder or interval numbers | NoPatchRuleByDiagonalizationPartIII §§1.2–1.4 (four ports, ℕ); no other match | already in Scope and ownership |
| Depth-first forests | GraphSearchStructure §§1.1, 1.2, 2.1 (main) | cited |
| Coverings of graphs | ExpanderGraphs §5.1, Tau Ceti `SimpleGraph.Hom.IsCovering` | cited |
| Asymmetry of almost all graphs | GraphSymmetryAndCayleyGraphs §9.2 (main) | cited |
| "local certification", "proof-labelling", "locally checkable", "port numbering" | only NoPatchRuleByDiagonalizationPartIII, which names this roadmap as the owner of the general theory | owned here |

Ownership against open work: the open pull requests closest to this roadmap were read at their heads, from the checkouts the brief lists:
- NoPatchRuleByDiagonalizationPartIII, NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic, ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic;
- in vocabulary, EdgeSeparatorsOfMinorSparseGraphs, NoPatchRuleByDiagonalizationPartII and NoPatchRuleByDiagonalizationPartVIII, through `roadmaps grep`.

No object has two owners. No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap: they all live in `TauCetiRoadmap.LocalCertificationOfGraphProperties`.

## Checks

Dependency check, whole output:

    depcheck: 99 roadmaps, 420 edges, 0 problem(s)

Section check, whole output:

    sections: 0 finding(s) against c99ab60ec787 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Citations: `roadmaps resolve` on the ported README reports no cross-roadmap citation and no Lean name found nowhere. It ran against main `4117d13` and the open heads.

Fingerprint check (`check_fingerprint_changes.py --base origin/main`): 0 sections changed. The roadmap is new, so it needs no entry.

## Adversarial pass

I computed the Layer 4 rows, 2.1 and 3.4 by exhaustive enumeration with a script in the job's scratch directory. The other rows were computed by hand.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: among L distinct bit strings one has length ≥ log₂(L + 1) − 1 | L = 1, 3, 4 | strings shorter than b number 2^b − 1. L = 1: 0 ≥ log₂2 − 1 = 0. L = 3: need one of length ≥ 1 = log₂4 − 1, since only the empty string is shorter. L = 4: ≥ log₂5 − 1 ≈ 1.32; three strings have length ≤ 1, so one has length ≥ 2 | holds | none |
| Conventions: balls by `edist`, not `dist` | two isolated vertices u, w | edist(u, w) = ⊤ and dist(u, w) = 0, so B(u, 0) = {u} with edist and {u, w} with dist | holds (Check of 1.3) | none |
| 1.1 port numbering of the cycle | m = 3 | each N(v_i) = {v_(i−1), v_(i+1)} has 2 elements, which get ports 0 and 1 | holds | none |
| 1.2 `PortMap.graph` (`fromRel`, so u ≠ w); loops and parallel edges | one vertex, k = 2, flip(v, 0) = (v, 1); two vertices with flip(u, 0) = (w, 0) and flip(u, 1) = (w, 1); the empty map | loop: no edge, and one vertex is preconnected. Parallel: one edge uw, degree 1, but 2 non-stub ports per vertex, so "no parallel edges" is needed. Empty: preconnected but not `Connected` | holds | none |
| 1.3 number of environments L·(L·k)^k | k = 4, L = 2; k = 1, L = 1 | 2·8⁴ = 8192; 1·1¹ = 1 | holds | none |
| 1.4 environments pull back | 6-cycle → triangle, v ↦ v mod 3 | flip_H(v_i, 1) = (v_(i+1), 0) maps to flip_G(v_(i mod 3), 1) = (v_((i+1) mod 3), 0) at all 12 darts, and port 0 likewise | holds | none |
| 1.4 non-covering | P₃ → K₂ with the ends sent to one vertex | middle vertex: 2 neighbours with 1 image; 2 non-stub ports against 1 | holds (Check) | none |
| 1.5 label size | accept-all verifier with P = F; P with no n-vertex instance | s(n) = 0 from the empty strings, against ⊤ for "largest accepted"; sup ∅ = 0 | holds | none |
| 1.6(b) | K₂ with ids 3, 8; star verifier "label = larger id" | ((8, 8, x), (8, 8, x)) is rejected at 3 (second entry 8 ≠ 3); ((8, 3, x), (8, 8, x)) is accepted; a claimed id 3 at vertex 8 gives a star with two 3s, which is rejected | holds | none |
| 1.7 | triangle marked at v₀ and the hexagon pulled back, k = 2, 3; the empty map | 1 mark against 2 marks (v₀, v₃), with the hexagon nonempty and connected; the empty map has 0 marks and its empty labelling is accepted | holds | none |
| 1.8 colourings | triangle and hexagon, outputs in [2] | triangle: 0 of the 8 labellings are proper; hexagon: 2 | holds | none |
| 2.1 `spanningTreeTest_iff` | all connected graphs on ≤ 4 vertices with ids 10, 20, 30, 40; every T ⊆ E; first entry constant among the ids ∪ {0} (condition 1 on a connected G); d ≤ n | 624 pairs on four vertices (16·2³ + 15·2⁴ + 6·2⁵ + 2⁶); 533 accepted labellings over all n ≤ 4. For a tree T the accepted labellings are exactly the n labellings (id r, dist_T(·, r)); otherwise there are none. 0 failures | holds | none |
| 2.1 connectivity of G needed | two components, each one selected edge | each component accepts its own (id of its root, distance) | holds (Check) | none |
| 2.2 condition 1 needed | triangle, two vertices marked with (own id, 0, 0), the third (a, 1, q) pointing to one | conditions 2 and 3 hold everywhere; two marks are accepted | holds (Check) | none |
| 2.3 subtree totals | root r with children a, b, w = (1, 2, 4); the ray with w = 0 | s = (7, 2, 4) and 7 = Σw; on the ray every constant solves, so finite Desc is needed | holds | none |
| 2.4 interval numbers | r with children a < b and a′ under a; s = 0 on a root with two children | c = (4, 2, 1, 1), start(b) = 3, ν = (0, 1, 3, 2), a bijection onto [4]; counting siblings gives ν(b) = 2 = ν(a′); s = 0 gives (0, 1, 1) | holds | none |
| 2.5 depth-first times | general recursion; three trees | pre(u₁) = 2(ν(v) + 1) − (h(v) + 1) = pre(v) + 1; pre(u_(j+1)) = pre(u_j) + 2c(u_j) = post(u_j) + 1; post(u_m) + 1 = 2ν(v) + 2c(v) − h(v) − 1 = post(v). Trees: (0, 3), (1, 2); (0, 5), (1, 4), (2, 3); (0, 5), (1, 2), (3, 4) | holds | none |
| 2.6 | path u–r–v; triangle and 4-cycle with S odd; k = 0 | σ = (1, 3, 1), ν = (1, 0, 2); root totals 3 ∈ S and 4 ∉ S; with k = 0 the pointer ranges over [0] = ∅ | holds | none |
| 3.1 size | n = 3, N = 5, #X = 2 | 3·3 + 3 + 3·1 = 15 bits | holds | none |
| 3.2 numbering Checks | triangle ports (0 → v_(i−1), 1 → v_(i+1)); 6-cycle with edges alternately (0, 0) and (1, 1) | the back port at port 0 is 1 at 3/3 triangle vertices and 0 at 6/6 hexagon vertices | holds | none |
| 3.3 crossing | indices i ≡ 2 (mod 3) in [2, n − 1] at n = 3, 10, 199; ports after crossing | ⌊(n − 3)/3⌋ + 1 = ⌊n/3⌋: 1, 3, 66. At v_(i+1) port 0 sees λ(v_j) = λ(v_i) with back port 1; at v_j port 1 sees λ(v_(i+1)) = λ(v_(j+1)) with back port 0 | holds | none |
| 3.4 | all bipartite graphs on n + n vertices, n ≤ 4 | largest without a four-cycle: 1, 3, 6, 9; (n/2)(1 + √(4n − 3)) = 1, 3.236, 6, 9.211; (3/2)n^(3/2) = 1.5, 4.243, 7.794, 12 | holds | none |
| 3.5 `cycle_lowerBound_odd`, `_not_bipartite`, `_uniqueMark`, `_spanningTree` | block sizes; colour count; n = 4r + 3; the unselected edge of (iv); even n = 36; n = 2^20 + 1; X = ∅ | n(⌊n/2⌋ + ⌈n/2⌉) = n²; colours ≤ (q(2^(β+1) − 1))^(4r+2) < (q·2^(β+1))^(4r+2); a class of more than n²/((2/3)√n) = (3/2)n^(3/2) edges contains a four-cycle by 3.4; ⌊n/2⌋ ≥ 2r + 1; the unselected edge a[⌊n/2⌋]b[⌈n/2⌉] lies outside a[1..2r] ∪ b[1..2r]; the glued cycle has ids in {1, …, n²} ⊆ {1, …, (2n)²}, 2n vertices, 2 marks and 2n − 2 selected edges; (2/3)√36 = 4 is not < 4; (2/3)·1024.0005 ≈ 682.67, with 4⁴ < 682.67 < 4⁵; X = ∅ gives no cycle | holds | none |
| 3.6 `symmetry_lowerBound` | bridges of the glued graph; the verifier that rejects everything | the joining path's k + 1 edges split 3k into (k + j, 2k − j); a bridge inside a copy cuts off fewer than k vertices. The reject-all verifier is sound, and the conclusion holds because no labelling is accepted on the symmetric path Pₙ (n ≥ 2). This is the working form; completeness turns it into s(n) > εn² | holds | none |
| 4.2 composition | two λ₁ passing T₁, T_s ignoring λ₁ | 2 labellings pass the conjunction | holds (Check) | none |
| 4.3 `parentTest_depth`, `parentTest_unique`, `exists_parentTest_iff` | every port map with n ≤ 3, k ≤ 2, every root set, depths ≤ n | 694 cases, 379 with a valid labelling, never two; one exists exactly when every vertex reaches a root; depths equal the distances; 0 failures | holds | none |
| 4.3 (P1) and the least port needed | triangle r, a, b with δ = (0, 1, 2); 4-cycle r, a, c, b | (P1) fails at b (2 > 0 + 1); c has two peers at depth 1, so two π pass without "π ≤ i" | holds (Checks) | none |
| 4.4 receiving ports | path r–a–b with ports (r: 0 → a; a: 0 → r, 1 → b; b: 0 → a) | flip(a, π(a)) = flip(a, 0) = (r, 0) and flip(b, 0) = (a, 1), so par(a) = r and par(b) = a | holds | none |
| 4.5 `sumCheck_sound`, `existsUnique_sumCheck` | n ≤ 3, k ≤ 2, one root, weights in ℤ/3 and ([3], max), all σ, τ | 13,410 cases (5,454 connected): exactly one passing labelling when connected, none otherwise; τ ≡ Σw in every passing one; 0 failures | holds | none |
| 4.5 `nameCheck_sound`, `existsUnique_nameCheck` | same maps, σ ≤ n + 1, τ ≤ n | 267 cases: exactly one when connected, none otherwise; τ is a bijection onto [n]; 0 failures | holds | none |
| 4.5 counts and Comparison | X = M + B + 2 | MB + 1 ≤ X², so Mk(MB + 1)² ≤ kX⁵; kM²(M + 1) ≤ k(M + 2)³; at k = 4, 4 ≤ X² gives X⁷, and 4 ≤ (M + 2)² gives (M + 2)⁵ | holds | none |
| 4.6 admissible weights | M = 1, weight B + 1 | σ = B + 1 > MB = B, so no bounded row passes; (U) is not required | holds | none |
| 4.7 masked environments | p constant; p injective | the environment itself; one vertex with its loops kept and every other port a stub | holds | none |
| 4.8(a) `existsUnique_blockSum`, `blockSum_total` | port maps with n ≤ 3, k ≤ 2; every partition into connected blocks; every bijective naming in which each block has a leader; two weight vectors in ℤ/3; the row scheme on masked environments | 4,886 cases: exactly one passing labelling, and τ equals the block sum of w at every vertex; 0 failures | holds | none |
| 4.8 `headers_of_test`, `existsUnique_test` | V empty; an absent name | V empty: the empty labelling passes, and the solutions are the Hd with χ(i, Hd(i), 0) for all i; an absent block has z_i = 0 whatever the headers | holds | none |
| 4.8, the Lean statements' instance | consumer with names in `Fin M` | before: `propDecidable` where `instDecidableEqFin` is expected (REV-PKG C01); after: the term elaborates unchanged | fixed | `[DecidableEq I]` |
| 4.8 Example, the parity system | blocks of sizes 1 and 2, weight 1, χ: h = z mod 2 | headers 1 and 0 on the two blocks, 0 at absent names (z = 0); the solution is unique | holds | none |

## Unresolved

- Main moved from `c99ab60` to `4117d13` while I worked (the resolver's run). The branch is based on `c99ab60`. The overlap report listed no second copy and no dropped id, and I made no further check of the new main.
- The Summary is 582 words with the title, above the guide's rough 500 for a long roadmap. The mandated end-goal chain takes about 150 of them.

## Filed text

Board issue #40836: thirteen numbered sections in four layers, plus Notation, Relation to the tree, Statuses, Owned elsewhere, Not in this roadmap, and Why it matters. This port changed no filed statement. The rows repeat the package's table; the earlier corrections are carried as corrected.

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §1(a)–(b) identifiers, port numberings | 1.1 | reworded |
| §1(c)–(d) port maps, from and to port numberings | 1.2 | reworded |
| §1(e) views, stars, environments | 1.3 | reworded (balls by `SimpleGraph.edist`) |
| §1(f) coverings, with the Check | 1.4 (Checks of 1.2 and 1.4) | reworded |
| §2 preamble | 1.5 | reworded (label size in ℕ∞) |
| §2(a), (c) | 1.6(a), (c) | reworded |
| §2(b) | 1.6(b) | reworded (a star of no instance is rejected) |
| §2(d) | 1.7 | moved; the filed sentence stands, with the nonempty form beside it |
| §3(a)–(c) with the Check | 1.8 | reworded |
| §4(a)–(c) with the Checks | 2.1 | same |
| §5(a)–(b) with the Check | 2.2 | reworded |
| §5(c), pointer on port maps | 2.2(d) | corrected: FIX-DESIGN-LocalCertificationOfGraphProperties~4/F01. Filed: "on a port map with k ports it is a port in [k]". Now: "on port maps with k ≥ 1 ports the pointer is a port in [k]" |
| §6 preamble and (a) | 2.3 | reworded |
| §6(b) | 2.4 | moved |
| §6(c) | 2.5 | moved |
| §7(a)–(b) with the Check | 2.6 | reworded |
| §7(c) | 2.6(c) | corrected: FIX-DESIGN-LocalCertificationOfGraphProperties~4/F01. Filed: "On finite port maps or finite anonymous graphs with port numbers … the same tests with the entry a removed". Now: "On finite port maps with k ≥ 1 ports, or on finite anonymous graphs with port numbers, … take the tests of (b) without the entry a" |
| §8(a) with the Checks | 3.1 | same |
| §8(b) | 3.2 | reworded (closure under lifts read through graph coverings) |
| §8, its Check | 3.2, first Check | corrected: FIX-DESIGN-LocalCertificationOfGraphProperties~5/F01. Filed: "so by §2(d) no local test certifies it on a class containing both". Now: "… on a class of port maps with k ≥ 2 ports that contains the port map of the triangle, under a port numbering and inputs, and that of the 6-cycle with the numbering and the inputs pulled back along the covering v ↦ v mod 3 (1.4)" |
| §9(a) with the Check | 3.3 | same |
| §9(b), the four-cycle count in its route | 3.4 | moved |
| §9(b) | 3.5 | reworded: nonempty input sets, bit inputs named in (iii) and (iv), a working form added; the filed inequality is unchanged |
| §9(c), status T2 | 3.6 | same statement and status; a working form added |
| §10 preamble and (b) | 4.2 | reworded |
| §10(a) | Scope and ownership; Exact supplier contracts | cited: NoPatchRuleByDiagonalizationPartIII §1.1. It states the same hypotheses and conclusion (a well-founded relation on I, a nonempty A, Φ determined at i by the values below i; exactly one fixed point). The filed comparison with "BooleanCircuitsAndBitArithmetic §3(a)" follows that text to its id §3.1 ("3.1 The unique solution") |
| §11(a)–(d) with the Comparison and the Checks | 4.3 | reworded ("within distance M − 1" read as "distance below M", a plain slip) |
| §11(e) | 4.4 | moved |
| §12(a)–(b) with the Comparison and the Checks | 4.5 | same |
| §13 preamble, masked environments | 4.7 | moved |
| §13(a)–(c), statement and count, with the Checks | 4.8 | reworded: stated for every sum scheme of 4.6, with the filed form for the rows of 4.5 kept as its case. In this port the Lean statements gained `[DecidableEq I]` on the names; the mathematics is unchanged |
| Statuses (T1 except §9(c), T2) | Conventions, Routes; 3.6 | same |
| Relation to the tree; Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded. The sentence "No roadmap of the tree … treats labelling schemes with a local verifier" is not carried: four-port cases are stated in NoPatchRuleByDiagonalizationPartIII and PlanarPricesInPositiveCharacteristic §2.2 |
| Not in this roadmap | Scope and ownership, last paragraph | same |
| Why it matters (end goal) | Summary, first paragraph | reworded. In this port it opens the Summary, followed by the chain through NoPatchRuleByDiagonalization (with PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula) and NoPatchRuleByDiagonalizationPartIII |

## Beyond the filed text

Inherited from the package and unchanged:
- 4.6, sum schemes as a class, with 4.8 stated for every sum scheme;
- 3.4 as a section of its own;
- the API lists of 1.1–1.5 and 2.3;
- the explicit forms of 2.4(c), 2.5, 2.6(c), 3.5 and 3.6;
- the working forms of 3.5 and 3.6;
- the added Checks and Examples;
- the comparisons with ExpanderConstructions, SpanningTreesAndShortestPaths, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2;
- the supplier GraphSearchStructure §1.1;
- the Lean statements, definitions and "Lean:" sentences.

Added in this port:
- `[DecidableEq I]` on the names in the Lean statements of 4.7 and 4.8, with a clause saying so in their "Lean:" sentences;
- docstrings on four structure fields;
- the Summary's chain to the end goal, taken from NoPatchRuleByDiagonalization's and NoPatchRuleByDiagonalizationPartIII's Summaries: PlanarPricesInPositiveCharacteristic for the first two goals and ArithmeticTensorProductFormula for the others.

## Doubts about the filed text

These are carried from the package and are still valid. Nothing new was found in this port.
- **§9(b), "with any inputs".** With an empty input set, F contains no cycle and the filed inequality fails: at r = 0 and odd n = 37, 4 > (2/3)√37 ≈ 4.055 is false. The README reads "any inputs" as presupposing nonempty input sets, and carries this instance as a Check. The inequality, the properties and the constants are as filed.
- **§11(c), "within distance M − 1".** At M = 0 this fails if M − 1 is read in ℕ. It is a plain slip, corrected to "distance below M".
- **§1(e), "dist".** It is read as `SimpleGraph.edist`, since Mathlib's `dist` is 0 between components.
- **Relation to the tree.** The sentence that no roadmap treats labelling schemes does not hold: four-port cases are stated elsewhere. It is not carried.
- The licence file of the repository openai/math was not opened in this port. The filed text and the manifest state Apache-2.0.


Pull request: #8407 (roadmap/local-certification-of-graph-properties at 9cd1e7d)
