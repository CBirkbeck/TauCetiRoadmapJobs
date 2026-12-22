<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42355#issuecomment-7942210358 -->
Red team round 1 pass a (claude) of 70a6c48

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The field is combinatorics (maps, flows, minors). The central notions and the headlines 3.2(a), 4.3, 5.1(c), 5.2 are carried by the OpenAI formal library (openai/math, unrefereed; covered by the maintainers' decision 1). The headlines 2.3(c), 2.6(b) and 4.4(b), and the unit added to PlanarMaps, are "written here": neither development carries them and no refereed source is cited (the README's only reference is that library). They are classical in kind (Euler's count, genus and the rank of the intersection form), with full routes.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 11 passages compared with 1 source (the header and the six docstrings of Disk.lean, the structure and theorem of routings in DiskRouting.lean, the boundary-sum lemmas of DiskBasic.lean, the grid of DSLGrid.lean, the limitation theorem of DiskCable.lean), none shared, the source being Lean code with one-line docstrings; largest share OAI26lib, 15 of 15 locator lines; contents compared with OAI26lib's files: independent (Layer 3 and Layer 4 split one file, DiskRouting; 2.3, 2.6, 3.3(b), 4.4 have no counterpart; the order of the layers is forced by the needs 2 → 1, 3 → 1 and 2, 4 → 3, 5 → 1 and 4).

**Research link:** the targets are the disc, routing and sparse-minor steps of the diagonal argument of the formal library of the OpenAI Math Release (OpenAI, 2026, unrefereed), by which NoPatchRuleByDiagonalization proves the failure of the patch rule; rests on the README Summary and the header of Disk.lean in OAI26lib. No refereed article is named.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Two comparison passages of the filed text are not carried: the classical reading of the spaces A, B, C, ∂ in the disc criterion, and the reading of disc substitution through the count criterion

   A reader of Layer 2 is no longer told what the spaces of 2.1 are in classical terms, and the filed citation of PlanarMaps §1.5 for the disc criterion is gone from that layer, so the roadmap covers less than the filed text names. The filed text, in the Comparison of its §2 (board issue 40722), says three things that Layer 2 of the README does not say anywhere: that ker B is the space of rational flows of the multigraph of G that may leave through the stubs t, C the space of functions on the faces cut at t and ∂ their boundary map; that the dimension count of the criterion says that the boundaries of face functions fill the flows, as the face boundaries span the cycle space of a planar map in the route of PlanarMaps §1.5 (there without stubs and over the field with two elements); and that what is the collection's own is the area identity as the definition of a disc, the equivalence of 2.2(b), and the labels of 2.4–2.5. The README keeps the disc-with-boundary identification (2.6) and the remark on drawings (Scope, "Not proved and not used"), and uses PlanarMaps §1.5 only in the route of 4.4 (README line 417), which carries the filed §5 Comparison (ii), a different passage. Second instance of the same kind: the filed Remark of §4 ends by saying that substitution of disc windows, read through the count criterion (filed §2(e), README 2.3), is the replacement of sub-discs without terminals of a disc by discs with the same boundary in the sense of the addition to PlanarMaps; README 3.3(b) (line 319) stops at "may be replaced by another such window" and the *Needs:* line of 3.3 (line 323) has no 2.3. Both passages are true (for a disk, 𝒟 onto ker B × ℚ says exactly that ∂ : C → ker B is onto; 2.3(c) with 2.6(c) gives the second), so nothing forbids carrying them.

   Smallest repair: add a "Comparison." paragraph to 2.2 (or 2.6) with the three sentences above in the README's own words, and add "PlanarMaps §1.5" to that section's *Needs:* line and Dependencies sentence as used for the comparison; add to 3.3(b) the one sentence reading the substitution through 2.3 and PlanarMaps §1.8 (the filed "addition"), and 2.3 to the *Needs:* line of 3.3 as used by that remark. (The filed citations of SurfaceTopology in the same passages are a settled matter, see "Verified sound"; they are not part of this finding.)

**Summary.** Possibly out of scope: three headline theorems (2.3(c), 2.6(b), 4.4(b)) are written by the roadmap itself, carried neither by the formal library nor by a refereed source. One finding (P2, a departure from the filed text: two filed comparison passages are not carried). Three small corrections and three format notes, none blocking. No false statement was found: every theorem, Check and worked example that could be recomputed was recomputed and agrees.

## C01 — The Lean statement of 4.4 gives that 2c − χ is a natural number, not that it is twice one, while the README says it carries "the integrality of (c)"

README 4.4(c) says Γ(G) is a natural number, and the Lean sentence of 4.4 (line 413) and the Conventions (line 26) say that `PortMap.exists_limited_twice_totalGenus` states (b) "with the integrality of (c)". The declaration (`Suggested.lean` line 259) is `∃ k : ℕ, (k : ℤ) = 2 * componentCount − (#V − E + F) ∧ G.Limited k`: it gives 2Γ ≥ 0 and the limitation, but not that k is even, which is what (c) adds. Either say "with the non-negativity of 2Γ" in the two README sentences, or state it as `∃ g : ℕ, (2 * g : ℤ) = … ∧ G.Limited (2 * g)`, which is true (each component has even χ ≤ 2; on 300 random port maps with at most four vertices the rank of the area form on closed flows equals 2c − χ and is even, by exact computation).

## C02 — "PlanarMaps §1.8" names two different sections once the open EdgeSeparatorsOfMinorSparseGraphs addition is counted

The second to merge renumbers its addition and its citations. At the open head of EdgeSeparatorsOfMinorSparseGraphs, PlanarMaps §1.8 is "Deleting and contracting an edge" (total genus, first-return maps); this package adds "Maps with stubs and discs with a boundary" to the same layer under the same id, and the README's Scope paragraph (line 521) speaks of both sections in one sentence, one by title and one as "PlanarMaps §1.8". Nothing needs to change now; when the id moves, lines 23, 26, 237, 245, 411, 417, 514, 521, 523, 544, 563–564 follow it.

## C03 — The stub deletion of the addition restates a first-return map that the neighbouring addition to the same layer defines

The unit added to PlanarMaps defines the rotation of the stub deletion as "the first of σ d, σ² d, … that is not a stub" and proves the same for the face permutation, and `IsStubDeletion` spells this out; the section "Deleting and contracting an edge" that EdgeSeparatorsOfMinorSparseGraphs adds to the same layer defines `IsFirstReturn π p ρ` for exactly this, with existence and uniqueness. The README says so in prose (Scope, line 521). The addition cannot cite a section that is not on main, so no change is asked for in the package; when both are on main, the stub deletion would read better as "the first-return map of σ (and of φ) to the darts that are not stubs" with that citation.

## N01 — "the section this roadmap adds at the end of PlanarMaps Layer 1" (lines 23, 514, 564, and line 503) describes the change, not the mathematics; once the unit is in PlanarMaps, "PlanarMaps §1.8" alone says it.

## N02 — The *Needs:* lines of 2.6 and 4.4 and the two Dependencies sentences cite the new unit as "PlanarMaps Layer 1 (its section on maps with stubs and discs with a boundary)", while the statements cite "PlanarMaps §1.8"; write the id in the *Needs:* lines too once the unit is on main.

## N03 — Scope (line 521) lists BelyiMaps §§0.1 and 0.6 among what is "stated by other roadmaps", but no section of this roadmap and no entry of the supplier contracts uses BelyiMaps; only the added PlanarMaps unit does, through Tau Ceti. Say "used by the addition PlanarMaps §1.8 only", or drop the mention.

## Verified sound

Counts: 39 declarations of `Suggested.lean` read (all lines), 18 README sections and 18 bold targets read (all lines), the added PlanarMaps unit and its 14 declarations read; 15 Locator lines verified (105 declaration names, each found in the named file of OAI26lib at the cited commit); 45 of 53 Checks tested (49 of the README, 4 of the addition; the 8 not recomputed are under "Not verifiable"); 17 sibling citations checked against the cited roadmaps on main or at their open heads; 14 pinned library names opened at the pins.

Dependency check, output: `depcheck: 77 roadmaps, 273 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).

Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at bc4377d); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)` / `sections: 0 finding(s)`.

Elaborated signatures: the elaborated types of the 39 declarations were compared with the README statements; none lost a binder (`PortMap.rot` drops `G`, which its type does not mention and its statement does not need; `card_arcs_le_of_limited`, `exists_routing`, `limited_of_isCableAssembly` and `grid_isPanel` carry `[Fintype V]`, connectedness, the stub hypothesis, the panel hypothesis and `b ≤ m + 1` respectively). No Lean was run in this pass.

Headline theorems (README lines 7–10) and their statements: disc criterion → `PortMap.isDisk_iff_counts`, `MapWithStubs.isDisk_iff_counts`; routing → `PortMap.exists_routing`; sparse minors → `PortMap.card_arcs_le_of_limited`, `PortMap.exists_limited_twice_totalGenus`; cables and grids → `limited_of_isCableAssembly`, `grid_isPanel`. All seven are stated; the classes (OL) and (SR) are statements of PlanarPricesInPositiveCharacteristic §2.2(a), (b) and are cited, not restated. No padding: every definition is used by a headline statement; no boundary-case theorem, no example, no `set_option`, no sorry'd data (`grid` has a proved `involutive` field).

Ownership: maps with stubs, discs with a boundary, routings, run structures, limited maps by genus: searched by object in the roadmaps on main and at the open heads; no other owner (the only neighbour is the edge-deletion unit of C02/C03). No declaration of `Suggested.lean` shares a fully qualified name with a roadmap file that could be read (the PlanarMaps unit declares `TauCetiRoadmap.PlanarMaps.MapWithStubs`, this file `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII.MapWithStubs`).

Settled finding kept settled: the earlier repair marked the restoration of the filed SurfaceTopology citations (filed §2 and §5 Comparisons) "not actionable in this package" because that roadmap may not be named. The reason holds (it is on the list of roadmaps never cited), so it is not re-raised; it is reported to the human reviewers below.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.2 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | port maps, stubs, connectedness, area identity along distinct stubs |
| Conventions, 1.2, 1.3, 2.1, 3.1, 3.3, 5.1, 5.2 | NoPatchRuleByDiagonalization §2.1 | yes (open head) | yes | flows exposed on any list in ℚ, ℚ²; disks, open lifts, panels with b ≥ 0; (a) boundary sums; Checks on a repeated dart and on non-stubs exist as cited |
| 5.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, N = 2^L, processors, neighbours |
| 4.3 | NoPatchRuleByDiagonalization §2.2 | yes | yes | (b): a k-sparse map has at most 100(#s + k) edges in the minor of blocks |
| 3.2, 4.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL), (SR) named, routes planned for this part |
| Conventions, 1.2, 3.2, 4.1, 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes (open head) | yes | limited, connected partitions, arcs, sparse up to k with 200(#s + k); (a), (b); "a panel is limited by 0"; areas are half of those here; its Check finds the one-vertex torus limited by 2, not by 1 |
| 1.1 | YoungIntegrationAndRoughPaths §3.1 | yes (main) | yes | `sigCoord_chen` for p < 2; the word convention (first letter integrated first) gives the cross term wedge(Σa, Σb) as the README says |
| 1.1 | YoungIntegrationAndRoughPaths Layer 3 (Examples) | yes | yes | `sigCoord X [0,1] − sigCoord X [1,0]` is twice the Lévy area |
| 3.2 | GraphSearchStructure §4.2 | yes (main) | yes | spanning trees of finite connected simple graphs; comparison only |
| 2.6, 4.4 | PlanarMaps §1.2 | yes (main) | yes | `IsConnected`, `eulerChar`, `genus`, `IsPlanar` (connected and χ = 2) |
| 4.4 | PlanarMaps §1.5 | yes | yes | route over 𝔽₂: dim Z = E − V + 1, face boundaries span dimension F − 1 |
| 2.6, 4.4 | PlanarMaps Layer 1, the added unit (§1.8) | in the package's addition | yes | χ = V − E + F, χ = χ(M°) + 2z, the dichotomy, discs with a boundary |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | yes (open head) | yes | (c, k)-minor-sparsity and the labelled form; with nonempty parts only, which is what the comparison needs in both directions |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §3.1 | yes | yes | rotation systems, 2Γ(σ) = 2c − n + e − F with isolated vertices counted |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §3.4 | yes | yes | (3, 2g)-minor-sparse from rotation genus ≤ g |
| addition | PlanarMaps §§1.1, 1.2 | yes | yes | `CombinatorialMap`, `toPermutationTriple`, the invariants; "the loop of the Conventions" exists |
| addition | Tau Ceti `PermutationTriple.ofTwo`, `orbitCount`, `eulerChar`, … | at the pin | yes | `ofTwo σ0 σ1` has `σinf = (σ1 * σ0)⁻¹`, i.e. (α σ)⁻¹ as the unit says; `IsConnected` asks n ≠ 0 |

Pinned names opened: `SimpleGraph.hammingGraph`, `SimpleGraph.hypercube` (on `Fin d → Bool`), `SimpleGraph.hammingGraph_adj`, `SimpleGraph.hammingGraph_connected`, `TauCeti.orbitCount` (classes of `SameCycle`, fixed points included), `TauCeti.PermutationTriple.ofTwo`, `TauCeti.PermutationTriple.IsConnected`; Mathlib `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`, `Module.finrank_prod`, `Module.finrank_pi`, `LinearMap.finrank_le_finrank_of_injective`, `Equiv.Perm.SameCycle.setoid`, `IsAddTorsionFree` (in `Mathlib/Algebra/Group/Monoid.lean`, as the README says).

### Adversarial pass (values computed)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, φ = rot ∘ flip | one vertex, ports 0, 1 paired | φ: (v,0)→(v,2)→(v,3)→(v,0), (v,1) fixed; flip∘rot fixes (v,0) | agrees | none |
| Conventions, area | unit square | pairs: 1, 0, −1, 1, 0, 1; sum 2 | agrees | none |
| 1.1(a)–(c) | a = ((1,0)), b = ((0,1)); square rotated, reversed; side 2 | 1 = 0 + 0 + 1; 2; −2; 8 | agree | none |
| 1.1 Comparison | piecewise linear path, increments l | S⁰¹ − S¹⁰ = Σ_(i<j)(x_i y_j − y_i x_j) = area(l); Chen cross term = wedge(Σa, Σb) | agrees | none |
| 1.2(a), (b) | ℤ/2 flow 1,1,0,0, l = ((v,0)); ℤ/3 | not 0 at (v,1), sum over l = 1; in ℤ/3 2u = 0 ⇒ u = 0 | hypotheses exact | none |
| 1.2(d) | one-vertex torus along its 4 darts and along () | both sides area of the same 4 vectors; closed flow of total area 2 ≠ 0 | stubs needed | none |
| 1.3(a)–(c) | empty piece; disconnected piece; fixed point of ψ | join connected, indices not joined; one index, join disconnected; stub stays | agree | none |
| 2.1(a) | one vertex, t = ((v,0)); two vertices of stubs | A = ⟨1_(v,0)⟩, C constants, ker B = 0, 𝒟 r = (0, r); 𝒟 not injective, B not onto | agree | none |
| 2.2(a) | m = 1, 2 (open form, symbolic); m = 3 example | m = 2: both sides 2c₀(y₀+y₁) + x₀y₀ + 2x₀y₁ + x₁y₁; m = 3: 1 = 1, variant −1 | agrees | none |
| 2.3(c), `PortMap.isDisk_iff_counts` | 400 random connected port maps, ≤ 4 vertices, 1–4 distinct stubs (exact rational linear algebra); one vertex, t in and out of order; b = 1; the genus-one map of 3.2 | 219 disks, criterion and area identity agree on all 400; total area 1 against −1 out of order; φ one 8-cycle, V − E + F₀ = −1 | agrees | none |
| 2.4(b), (c) | 2-cycle without marks; fixed point with a labelling below every key; mark of large key | labels (0,0,none), (0,1,none) pass; λ² = λ² + 1 impossible; root(d) = d unmarked | agree | none |
| 2.5 | one vertex, t = ports 0,1,2 and 0,2,1, keys 0..3 | 3 + 1 = 3 + 1 both; marks after φ: 1, 2, 0 against 2 | agrees | none |
| 2.6(b), `MapWithStubs.isDisk_iff_counts` | 400 random connected maps with stubs, ≤ 9 darts, any rotation; degree 3; degree 1; two vertices of degree 2 with one edge | 314 disks, agreement on all 400; wedge(p,q) against −wedge(p,q); only flow 0; flow (a,−a,a,−a), both sides 0 | agrees | none |
| 2.6(c), addition χ = V − E + F | α with E two-cycles and s fixed points | V + (E + s) + F − (2E + s) | agrees | none |
| addition, χ = χ(M°) + 2z, dichotomy | four stubs at one vertex; loop with two stubs on `Fin 4` | 2 = 0 + 2; φ = (0 2 3), 1 fixed, χ = 2 = χ(M°), z = 0 | agrees | none |
| 3.1 | l = ((v,0),(v,0)) | routing exists (zero flow), no open lift for ((1,0),(−1,0)) | duplicate-free needed | none |
| 3.2(a), `exists_routing` | V empty; S empty; one vertex, S two opposite stubs; genus-one map; the extension step (values −Σ_(l′)x at d, Σ_(l′)x at e) | R = 0 works; flow (a,0,−a,0), areas 0 = 0; lift a·f isotropic; area(l′ ++ k′) = area(l′) + area(k′) since Σl′ = −Σk′ | agrees | none |
| 3.3(a), (b) | a port fixed by ψ; no ports, b = 0 | value 0 on both sides; OpenLift(W, ()) by the zero flow | agrees | none |
| 4.2 | #I = 3; #I < 3; S empty; 1000 copies of j | 27·2 ≤ 54 + 27; no pair, Σ ≤ #S; 0 ≤ 54k; rank 0 with Σ = 1000 | agrees | none |
| 4.3, `card_arcs_le_of_limited` | G(n, m) singletons; K_n minors | 2(2nm + n + m) ≤ 109(n+1)(m+1); n(n−1) ≤ 109n + 54k forces k ≳ n²/54, below 2Γ ≈ n²/6 | consistent with 4.4 | none |
| 4.4(a), (b) | one-vertex torus; figure eight; empty map; 300 random port maps ≤ 4 vertices, connected or not | form 2(st′ − ts′), rank 2 = 2Γ; rank 0, χ = 2; 0; rank = 2c − χ on all 300 | agrees | C01 |
| 5.1(c), `limited_of_isCableAssembly` | L = n = 2, a = 0, one-row grid panels, wiring reversed and not; (3,1,0), (3,1,1), (3,2,0) with all and with half the tests; L ≤ 2 instances; n = 0; L = 0 | unreversed: rank 2, form not 0 on the test kernel; reversed: rank 0; L = 3: rank 2, vanishes on the kernel of 24 and of 12 tests; L ≤ 2: rank 0; `2 ^ L * L / 2` exact (even for L ≥ 1, 0 for L = 0) | agrees | none |
| 5.2, `grid_isPanel` | n, m ≤ 2, every b ≤ m + 1 (b = 0 included); reversed list at b = 3; counts; m = 1 row by hand | disk in all 9 grids; reversed fails in all 3; χ = 2; both sides w(u₀,u₁) − w(u₁,d₀) − w(u₀,d₀) | agrees | none |

Filed text: 7 sections compared, with the opening paragraphs on scope, statuses, notions and conventions; departures: R01 (the SurfaceTopology citations of the filed §2 and §5 are a settled matter, see above). Carried with a stronger added form beside the filed one: filed §5(b) (200(#S + k), with 109·#S + 54k stated first), filed §6 (L, n ≥ 1 widened to all natural numbers, the N·L tests kept in 5.1(c)), filed §1(b) (torsion-free kept as 1.2(c)). Filed §3(d) and §5(c) are carried as citations of PlanarPricesInPositiveCharacteristic §2.2(a), (b), whose statements agree with the filed ones.

Source independence: 11 passages compared with 1 source (the header and the six docstrings of Disk.lean, the structure and theorem of routings in DiskRouting.lean, the boundary-sum lemmas of DiskBasic.lean, the grid of DSLGrid.lean, the limitation theorem of DiskCable.lean), none shared, the source being Lean code with one-line docstrings; largest share OAI26lib, 15 of 15 locator lines; contents compared with OAI26lib's files: independent (Layer 3 and Layer 4 split one file, DiskRouting; 2.3, 2.6, 3.3(b), 4.4 have no counterpart; the order of the layers is forced by the needs 2 → 1, 3 → 1 and 2, 4 → 3, 5 → 1 and 4).

Research link: the targets are the disc, routing and sparse-minor steps of the diagonal argument of the formal library of the OpenAI Math Release (OpenAI, 2026, unrefereed), by which NoPatchRuleByDiagonalization proves the failure of the patch rule; rests on the README Summary and the header of Disk.lean in OAI26lib. No refereed article is named.

Scope: POSSIBLY OUT OF SCOPE — the field is combinatorics (maps, flows, minors). The central notions and the headlines 3.2(a), 4.3, 5.1(c), 5.2 are carried by the OpenAI formal library (openai/math, unrefereed; covered by the maintainers' decision 1). The headlines 2.3(c), 2.6(b) and 4.4(b), and the unit added to PlanarMaps, are "written here": neither development carries them and no refereed source is cited (the README's only reference is that library). They are classical in kind (Euler's count, genus and the rank of the intersection form), with full routes.

## Not verifiable

- That `Suggested.lean` and the declarations added to PlanarMaps elaborate: no Lean is run in this pass; the elaborated signatures supplied for the 39 declarations were read instead, and the added declarations were read against the PlanarMaps file on main (names and fields `σ`, `α`, `α_involutive`, `facePerm`, `eulerChar`, `IsConnected`, `IsPlanar` exist there).
- Checks not recomputed (8): the two random experiments of 2.4 (300 run structures; 2,784 ordered structures), the random routing experiment of 3.2 (310 maps), the random experiment of the added unit (3,000 maps with stubs), the exact counts quoted in 2.3 (786 maps, 388 disks), 2.6 (729, 580) and 4.4 (700), which depend on the sampler, and the "Uniqueness needs panels" Check of 5.1, read and found consistent but not computed. The statements they test were recomputed on independent samples (table above), except 2.4 and the routing construction, which were checked by reading the routes.
- The assignment of this part's sections to the later parts in "Downstream consumers" (line 502): the parts III–VIII exist as packages on the board, but their texts were not read.

## Source issues

- none

## For the human reviewers

- Scope: the headline theorems 2.3(c), 2.6(b), 4.4(b) and the unit added to PlanarMaps are the roadmap's own ("written here"), in neither formal development and with no refereed source (README References, line 581, lists OAI26lib only).
- Licence: `wedge`, `area`, `PortMap.IsFlow`, `IsDisk`, `Limited` and `exists_routing` in `Suggested.lean` agree in shape, and partly in name, with `wedge`, `area`, `Flow`, `Disk`, `Limited` (Disk.lean) and `exists_routing` (DiskRouting.lean) of openai/math, Apache-2.0.
- Filed citations not carried by rule: the filed text (board issue 40722, §2 and §5 Comparisons) cites SurfaceTopology Layers 5, 7 and 10; that roadmap may not be named, so the README states the comparisons without it. A waiver or an exception is a maintainer's decision.
- The sources manifest records the library's repository under the licence class "author-page" (`sources.toml`); the library is machine-written and unrefereed, as the README says.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "70a6c48754af2e626b224dea78279efca00a3208", "job": "RT-NoPatchRuleByDiagonalizationPartII~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
