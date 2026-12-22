# PORT-EdgeSeparatorsOfMinorSparseGraphs

- **Branch:** `roadmap/edge-separators-of-minor-sparse-graphs`, created from `68ff410`. That commit already applies the package's supplier addition, PlanarMaps §1.8, to `TauCetiRoadmap/PlanarMaps/{README.md,Suggested.lean}`.
- **Head commit:** `473b646` — "EdgeSeparatorsOfMinorSparseGraphs: roadmap (README, Suggested.lean, metadata)". It adds only `TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/{README.md,Suggested.lean,metadata.toml}`.
- **Build:** `lake build TauCetiRoadmap.EdgeSeparatorsOfMinorSparseGraphs.Suggested` gives `Build completed successfully (4414 jobs).`
  - It prints 11 warnings, all `declaration uses 'sorry'`, at lines 92, 100, 109, 142, 170, 186, 200, 220, 238, 255 and 273.
  - There are no other warnings and no errors.
  - `Suggested.lean` is byte-identical to the accepted package's file. The last edit after the build changed only the README.
- **Gate:** `gate EdgeSeparatorsOfMinorSparseGraphs: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
- **Dependency check:** `depcheck: 73 roadmaps, 261 edges, 0 problem(s)`. It prints no UPWARD, CYCLE or `moved:` line.
- **Section check:** `sections: 0 finding(s) against fede61a495ef (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The needs lines of 3.1 and 3.3 now cite `PlanarMaps §§1.1, 1.2 and 1.8` and `PlanarMaps §1.8`, and the check resolves them.
- **Elaborated signatures:** I appended `#check @…` for all 22 declarations to the module, elaborated it once with the build command above, and restored the file (`cmp` against the package file: identical).
  - All 22 types were printed with no error. Each matches its README statement.
  - The exponent is the real `(3 / 2 : ℝ)`. Every finiteness binder (`V(G).Finite`, `E(G).Finite`), degree bound and weight hypothesis is in the theorem's own signature.
  - Nothing changed.

## Draft pull request body

This roadmap is general graph theory, written for the NoPatchRuleByDiagonalization programme.
- **End goals.** The programme's end goals are arithmetic. One is that line-bundle classes span the Frobenius-fixed part of the ℓ-adic H²(1) of a smooth projective scheme of dimension at most 2 over a finite field. Another is that abelian varieties over global function fields have finite Tate–Shafarevich groups and satisfy the rank and leading-coefficient formula (DivisorClassesOnSurfacesOverFiniteFields). The rest are the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.
- **The chain.** Those goals are reached through NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartIII and NoPatchRuleByDiagonalizationPartIX, which use this roadmap's sparse minors and partition inequalities.

What the roadmap develops:
- **Minor-sparse multigraphs.** A multigraph is (c, k)-minor-sparse when every minor H of its simplification has at most c(|V(H)| + k) edges. Graphs without a K_t minor are (2^(t−3), 0)-minor-sparse, by Mader's bound; Alon, Krivelevich and Sudakov give the order t√(ln t). Graphs whose rotation genus is at most g are (3, 2g)-minor-sparse and have no K_h minor for h = 5 + ⌊√(12g)⌋.
- **Balanced separators.** Vertex and edge separators are balanced relative to vertex weights. The separator theorem of Alon, Seymour and Thomas (h^(3/2)·n^(1/2) vertices when there is no K_h minor) is proved through havens. Its edge forms at bounded degree include the bound (t − 1)⌊√((t − 3)mΔ) + Δ⌋ of Joret, Lochet and Seweryn, proved through tree decompositions of line graphs.
- **A partition theorem.** Merging rounds along heavy edges give connected parts of at most K vertices with a·(edges between parts) ≤ n + K·k, for every k for which the multigraph is (c, k)-minor-sparse.
- **Recursive division.** Iterated separators divide a graph into small pieces, with the constant 2 + √2.
- **Addition to PlanarMaps.** The roadmap adds PlanarMaps §1.8: deleting and contracting a non-loop edge of a combinatorial map of any genus, with the total genus of a possibly disconnected map. Closure of rotation genus under minors rests on it.

## Roadmaps this one depends on that are still pull requests

None. Every supplier is on main: GraphConnectivityAndFlows, LaplacianSpectraAndSpanningTrees, PlanarMaps, ExpanderGraphs and LovaszThetaFunction. The one section that main lacks, PlanarMaps §1.8, is added to PlanarMaps by this branch's own supplier-addition commit `68ff410`.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfied the form:
- It has 22 declarations: 11 theorems and the 11 definitions they need. The theorems are the headline theorems 2.1 (two), 2.2, 3.4, 5.3(a), 7.1, 7.4, 9.2, 10.2(a), 10.2(b) and the edge form of 10.2(c).
- The definitions are `HasMinor`, `IsConnectedFamily`, `quotientGraph`, `IsMinorSparse`, `dartReversal`, `IsRotationSystem`, `twiceRotationGenus`, `HasRotationGenusLE`, `totalWeight`, `FlapsWeighAtMost` and `ComponentsWeighAtMost`. All have real bodies.
- There are no API lemmas, examples, sorry'd data or `set_option`. The imports are four individual modules, and the gate reports `imports=0`.

The file is kept unchanged.

## Supplier replacements and duplication removals

**Removals.** None were needed.

**Duplication sweep, by object, against main, the 430 open roadmap pull requests (`roadmaps grep`) and the pinned Mathlib and Tau Ceti.** Nothing found is restated:
- **Treewidth and tree decompositions.** No owner exists. GraphConnectivityAndFlows and PerfectAndChordalGraphs (on main and in its open revision) both leave treewidth out. There is no `treewidth` or `TreeDecomposition` at the pins.
- **Balanced, vertex and edge separators; r-division.** No other roadmap has them.
- **Havens and brambles.** No graph-theoretic occurrence (every match is the Bramble–Hilbert lemma).
- **Mader's bound, Hadwiger-type density, complete minors.** No graph-theoretic occurrence.
- **Minors.** LaplacianSpectraAndSpanningTrees §11.3 owns them; they are cited.
  - Its `Suggested.lean` declares `MinorModel` with fields `branch`, `pairwise_disjoint`, `connected` and `exists_adj`.
  - `HasMinor` here restates exactly those conditions, field by field, because a roadmap file cannot import another. The README and the docstring say so.
  - Mathlib and Tau Ceti at the pins have no graph minors; only matroid minors match.
- **Isoperimetric constant, strong product, line graph.** Cited: ExpanderGraphs §1.1 with Tau Ceti `SimpleGraph.isoperimetricConstant`; LovaszThetaFunction §3.1 with Tau Ceti `SimpleGraph.strongProd`; Mathlib `SimpleGraph.lineGraph`.
- **Ribbon graphs.** Tau Ceti's `BipartiteRibbonGraph` is a dessin-type carrier, not a rotation system of a given graph.

**Library names checked at the pin.** I grepped every backticked library name of the README in the pinned Mathlib and Tau Ceti, with its namespace. One was wrong and is corrected (3 occurrences: 2.2 route, 2.2 needs line, "From Mathlib"). Hoeffding's inequality is `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` (`Mathlib/Probability/Moments/SubGaussian.lean`, line 771, inside `namespace HasSubgaussianMGF`), not `ProbabilityTheory.measure_sum_ge_le_of_iIndepFun`. All other names resolve, among them:
- `ProbabilityTheory.uniformOn`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` and `Real.sum_sqrt_mul_sqrt_le`;
- `SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card`, `SimpleGraph.edist_eq_top_of_not_reachable` and `SimpleGraph.exists_walk_of_edist_eq_coe`;
- `Graph.nonloopIncidenceCount`, `Graph.componentCount` and `Graph.Iso`;
- `TauCeti.isPretransitive_closure_swap_mul_swap_mul` and the `TauCeti.orbitCount_*swap*` lemmas.

## Other edits of the port (each a small correction or a format change; no claim added)

1. **Needs of 3.1 and 3.3.** They now cite `PlanarMaps §§1.1, 1.2 and 1.8` and `PlanarMaps §1.8`. The old layer-level wording ("PlanarMaps Layer 1 (…, the section this roadmap adds at the end of that layer)") was kept in the package only because the section check could not see §1.8 before the port (FIX-RT~1, N01). The check now resolves both.
2. **Timeless provenance of PlanarMaps §1.8.** "this roadmap adds … as PlanarMaps §1.8", "added by this roadmap" and "the section this roadmap adds at the end of PlanarMaps Layer 1" were rewritten as statements that PlanarMaps states the section. The places are the Summary, the Layer 3 introduction, Scope and ownership, and "From TauCetiRoadmap.PlanarMaps". "planned" was dropped before NoPatchRuleByDiagonalization and its Parts, in the Summary and in Downstream consumers. The latter also loses "later than it in the merge order".
3. **Summary.** It went from 696 to 622 words, to move toward the shape's length.
   - The sentence "Despite its name …" was dropped: the vertex separators are among the headlines just below it.
   - "No roadmap owns tree decompositions …" became "Tree decompositions and treewidth are developed here …". The ownership claim stays in Scope and ownership.
   - The one-line layer guide was dropped, because the full guide stands directly below under "How to read the build".
   - The Partitions headline now says "every k ≥ 0", as 9.2 does.
4. **Conventions.** "c, k, β, γ, ε and r are reals" now adds "except that c is a natural number in 9.2 and 9.3". 9.2 takes c a natural number ≥ 1.
5. **1.3.** The filed §1(d) is now stated explicitly as the case |X| = 1 of "Deleting vertices": adding one vertex to a (c, k)-minor-sparse multigraph, for c, k ≥ 0, gives a (c + 1, k)-minor-sparse one. Before, it was only implicit in the general form.

## Unresolved, for the worker and the human reviewers

- **SurfaceTopology.** This open roadmap is on the brief's never-cite list. It defines rotation systems of multigraphs, plane maps and planarity, with `edge_bound_of_isPlanar`, `isPlanar_of_isMinor` and Kuratowski–Wagner, and its own `SimpleGraph.IsMinor`. Layer 3 here owns rotation genus on PlanarMaps' carrier and compares genus 0 with planarity by plane maps, as mathematics only. Two open roadmaps own overlapping objects, and neither cites the other. This is unchanged from the package (F02 there), and the red-team passes raised it for humans.
- **PlanarPricesInPositiveCharacteristic §2.2.** This open roadmap is earlier in the merge order. It states two port-map facts with certification by local tests:
  - (b) "sparse up to k": 200(#s + k) arcs, that is (100, k)-sparsity in the labelled form of 1.1;
  - (e) cuts from merging rounds with K = 1025^(32768a)·(8a + 1). That is the instance of 9.1 at the collection's constants that the 9.1 Check computes.

  Those are special cases on its own carrier, and it cannot cite this later roadmap. This roadmap's general forms do not depend on it. I added no citation, because a comparison line in Scope would make an open pull request a dependency for no mathematical need. A human may want the two reconciled when that roadmap is revised.
- **Resolver lead.** `roadmaps resolve` lists `PlanarMaps §1.8: PlanarMaps has no 1.8 (checked main, …)` because it reads main. The section is in `TauCetiRoadmap/PlanarMaps/README.md` at this branch's commit `68ff410`, and the section check resolves it. On this host the resolver checked no Lean names outside TauCetiRoadmap, so I checked them as above.
- **Summary length.** At 622 words, the Summary is above the shape's "about 500 for a long one". The rest is the filed end goal (about 110 words) and the headline theorems with their hypotheses. Cutting further would drop hypotheses from headline statements.
- **For humans (inherited).** OAI26lib's licence class (`author-page` in `sources.toml`, Apache 2.0 by the filed text) is noted here only. [Diestel6Ch7] is under a waiver. The scope question on the general constants of 9.2 and 10.2 is from REV-PKG~2.

No fetched or read text asked for any action; nothing suspicious to quote.

## Supplier citations (every cross-roadmap citation of the README)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.3, 3.1, 4.1 | GraphConnectivityAndFlows §1.1 | main | yes | components, `Graph.componentCount`, `Graph.Iso`, `Graph.Compatible.union`, reachability through the simplification |
| 4.1 | GraphConnectivityAndFlows §1.2 | main | yes | `Graph.edgeCut`, deletion of edges |
| Conventions | GraphConnectivityAndFlows Conventions 2 | main | yes | multigraphs as Mathlib `Graph`, finiteness on `V(G)`, `E(G)` |
| 1.2, 1.4, 2.1, 2.2, 3.3, 5.3, 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | `MinorModel`, `IsMinor`, `IsMinor.of_injective`, `IsMinor.trans`; minors in steps (finite V); K₃ minor iff cycle |
| 3.1, 3.2 | PlanarMaps §§1.1 and 1.2 | main | yes | `CombinatorialMap`, `facePerm` = σα, `multigraph`, face degrees sum to the number of darts; `eulerChar`, `genus`, χ ≤ 2c, χ even |
| 3.1, 3.3 | PlanarMaps §1.8 | this branch (`68ff410`) | yes | total genus, first-return maps, deletion and contraction of a non-loop edge with cell counts; deletion does not raise the total genus, and contraction keeps it |
| Scope | PlanarMaps §3.5 | main | yes | `nextAfterRootDeletion`, the root-edge deletion |
| 4.3, 7.5 | ExpanderGraphs §1.1 | main | yes | isoperimetric constant and its bound by any admissible set (Tau Ceti `SimpleGraph.isoperimetricConstant_le`) |
| 6.3 | LovaszThetaFunction §3.1 | main | yes | `strongProd`; K₂ ⊠ K₂ = K₄ checked there |

## Adversarial pass (recomputed in the port)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 deleting vertices, one vertex | general count with the member containing x | bound c(\|S\| − 1 + k) + \|S\| − 1 against (c + 1)(\|S\| + k): difference c + k + 1 ≥ 0; with no member containing x, c(\|S\| + k) ≤ (c + 1)(\|S\| + k) since \|S\| + k ≥ 0 | holds for c, k ≥ 0 | filed §1(d) stated explicitly |
| 1.3 Check, K₄ and 2K₄ | s = 4, 3 members; 8 singletons | 6 ≤ 4 + k forces k ≥ 2; 3 ≤ 3 + k; 2K₄: 12 ≤ 8 + 4 and 12 > 8 + 2 | holds | none |
| 1.3 integer constants, c < 0 | nonempty G; empty G | a one-member family needs 0 ≤ c, which fails, so the premise fails; the empty graph is (0, k)-sparse | holds | none |
| 1.4 complete graphs | K₅, K₆ at c = 2 | 4 ≤ 4; 5 > 4 (15 > 12) | holds | none |
| 2.1 Mader, t = 3; K_(t−1) control | K_(t−1) | (t−1)(t−2)/2 < 2^(t−3)(t−1) ⇔ t − 2 < 2^(t−2) | holds | none |
| 2.2 consequence arithmetic | t = 3; t ≥ 4 | d = ⌈60·1.04815⌉ = 63, 63/(10·√(ln 63)) = 63/20.355 = 3.095 ≥ 3; d ≤ 21t^(3/2) ≤ t⁴ since 21 ≤ 4^(5/2) = 32 | holds | none |
| 2.2 Lean (junk value) | d = 1 | log 1 = 0, √0 = 0, division by 0 is 0, so s = 0 and K₀ is trivially a minor; the statement uses d ≥ d₀ in any case | harmless | none |
| 3.1 `twiceRotationGenus` | K₂; edgeless on n; K₄ planar | 2 − 2 + 1 − 1 = 0; 2n − n + 0 − n = 0; 2 − 4 + 6 − 4 = 0 | holds | none |
| 3.1 enumeration | K₄, K₃,₃, K₅ | (2!)⁴ = 16, (2!)⁶ = 64, (3!)⁵ = 7776 rotation systems; minimum genus 0, 1, 1, which agrees with the known genus distributions | consistent | none |
| 3.2 general bound | derivation | 3(F − c₁ − c₂) + 2c₂ ≤ 2e gives e ≤ 3n − 6c + 6Γ + c₂ + 3c₁ ≤ 3n + 6Γ, as c₁ + c₂ ≤ c | holds | none |
| 3.4 excluded orders | g = 1, h = 7, 8 | (7−3)(7−4) = 12, not > 12 (K₇ toroidal); 5·4 = 20 > 12; agrees with γ(K_h) = ⌈(h−3)(h−4)/12⌉ | holds | none |
| 3.4 Lean, h = 3, 4 | ℕ subtraction | (h−3)(h−4) = 0, and 12g < 0 is false, so the clause is vacuous | harmless | none |
| 4.3 stars and K₄ | K_(1,3); K₄ | 2 edges, i = 1 ≤ 1.5; 4 edges (2 + 2 split; 2 + 1 + 1 cuts 5), i = 2 ≤ 3 | holds | none |
| 5.3 Checks | h = 5 | 5^(3/2) = 11.180 | holds | none |
| 7.1 Check | five parallel edges | 5·3^(3/2)·√2 = 5·5.196·1.414 = 36.74 ≥ 5 | holds | none |
| 7.4 Check, star | K_(1,100), t = 3 | 2⌊0 + 100⌋ = 200 ≥ 51 = ⌈101/2⌉; Δ under the root would give 20 < 51 | holds; the reading is pinned | none |
| 7.5 Checks | K₄, t = 5, Δ = 3 | 4⌊√72 + 3⌋ = 4·11 = 44; 12·⌊√36 + 3⌋/4 = 27; 12(3·2 + 3)/4 = 27; weight 1,1,1,0: 5 cut edges | holds | none |
| 8.1 Check | path a–b–c, Q = 1 | loads 2, 3, 2; C = 4: 2 < 4, merge; C = 2: 2 < 2 fails; (L) 2 ≤ 2 | holds | none |
| 8.3 progress | derivation; collection's constants | Cx ≤ c(2x + n + Mk) + C²(x − y) gives C²y ≤ (C² − C + 2c)x + c(n + Mk); 1048576 − 1047752 = 824 ≥ 256; 100·8192 = 819200 ≤ 2^20 | holds | none |
| 9.1 Check | λ = 1 − 824/2^20 | λ^4096 = exp(−3.2200) = 0.03995 < 0.0625; coefficient 4/4096 + 100/824 = 0.12234 | holds | none |
| 9.2 Lean constants | a = 1, Δ = 1; c = 3, Δ = 4, a = 10; aΔ = 0 | `Nat.clog 2 1` = 0, R = 0, K = 2, singletons with a·e ≤ n/2; b = 6, R = 144, K = 13^144·41; clog 2 0 = 0, K = 1 | holds | none |
| 9.2 route | C = 4c, Q = a | λ = 1 − 1/(8c); c/(Q(C − 2c)) = 1/(2a); a·λ^R·Δn/2 ≤ n/2; total n + Kk/2 | holds | none |
| 9.2 Check decay | c = 200 | (1 − 1/1600)^1600 = e^(−1)·e^(−0.0003125) = 0.367764 < 0.36777 | holds | none |
| 10.1 series and dyadic blocks | J general | Σ 2^(−j/2) = 2 + √2 = 3.41421; 2^J − 1 blocks ≤ 2^(J+1); Σ√\|D\| < (1 + √2)2^J | holds | none |
| 10.2(b) route, heavy vertex | w(v) > w(D)/2 | w′(v) = w(D) − w(v) = W′/2; the component of v has w-weight w(v) ≤ εW and is never split; the others weigh ≤ w(D) − w(v) < w(D)/2 | holds | none |
| 10.3 Check | β = 4·5^(3/2) | 44.721; ×3.41421 = 152.69; ×4.82843 = 215.93 | holds | none |
| Lean `HasMinor` against LaplacianSpectraAndSpanningTrees `MinorModel` | field by field | `branch`, `pairwise_disjoint`, `connected` (`G.induce` connected), `exists_adj`: identical conditions | agrees | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope (statement or topic) | Summary; Conventions; Scope and ownership; Layers 1–10 | reworded. The ten layers are the roadmap's own arrangement. |
| Neighbours | Summary ("Within Tau Ceti"); Scope and ownership; Exact supplier contracts | reworded. SurfaceTopology is not named (never-cite list); see §3(d). |
| Conventions (graphs, partitions, minors, weights, status words, sources) | Conventions | reworded. Connected partitions are carried as labelled partitions (1.1), possibly with empty parts. The status words are the *Routes* convention. The collection is cited by file and declaration name, not by line. |
| §1 (a)–(e) | 1.1–1.4 | reworded. (a): 1.1 (labelled form) and 1.2 (minor form). (b): 1.1 and 1.2. (c): 1.3 disjoint unions. (d): 1.3, now stated explicitly as the case \|X\| = 1 (this port). (e): 1.4. |
| §2 (a), (b) | 2.1, 2.2 | reworded; same statements. |
| §3 definitions, (a)–(c) | 3.1–3.4 | reworded. (a) is 3.2, for simple H; (b) is 3.3; (c) is 3.4. |
| §3(d) | 3.1 comparison paragraph, 3.4 | reworded as mathematics. NOT CARRIED: the name SurfaceTopology Layer 10 and its declaration names, because that roadmap is on the never-cite list and the gate refuses it. This is unchanged from the package. |
| §3, addition to PlanarMaps | PlanarMaps §1.8 (supplier addition, commit `68ff410`), cited from 3.1 and 3.3 | moved to the end of PlanarMaps Layer 1 as §1.8. The needs lines of 3.1 and 3.3 now cite it by id. |
| §4 (a)–(e) | 4.2 (a)–(c), 4.3 | reworded |
| §5 (a)–(d) | 5.1–5.3 | reworded. A tree is a connected set together with a spanning tree of it. |
| §6 (a) | 7.4; route in 6.1–6.3, 7.2, 7.3 | same. The filed normalisation W = 1 and its rescaling are both in 7.4 (scaling, 4.1). |
| §6 (b) | 7.1 | reworded. It is the multigraph form, which contains the filed simple-graph form through `Graph.ofSimpleGraph`. |
| §6 (c) | 7.5 (a)–(d) | reworded. The min of the two edge bounds is stated as the two bounds (b) and (c). |
| §6 (d) | 7.5 (e) | same |
| §7 (a)–(f) | 8.1–8.3 | reworded, for labelled partitions with possibly empty parts. |
| §8 (a) | 9.1 | same |
| §8 (b) | 9.2 | same. It also states the stronger n + K·k/2. |
| §8 (c) | 9.3 | same |
| §9 (a) | 10.2 (d) | same. The stronger 10.2 (c) stands beside it. |
| §9 (b) | 10.3 | reworded, for classes of multigraphs. |
| Why it matters (end goal) | Summary, first two sentences | reworded. "planned" was dropped (timeless). |

No row is `corrected:`: no repair report has one.

## Beyond the filed text

All of this is already in the accepted package, except the last bullet.
- The Lean acceptance test: 22 declarations.
- Labelled partitions with empty parts.
- The weighted division forms 10.2(a)–(c), with the constant 2 + √2.
- The r > 0 extension of 5.1 and 7.2.
- Tree decompositions, balanced bags and graph-partitions as their own layer (Layer 6).
- In PlanarMaps §1.8: the total genus, component counts, vertex and edge counts, uniqueness, and the comparison with Tau Ceti's ribbon-graph contraction.
- The threshold predicates of 4.1.
- The Checks with their computed values.
- This port adds nothing beyond the filed text. Its edits are the corrections and format changes listed above.

## Doubts about the filed text

- §3(d) names SurfaceTopology Layer 10 and three of its declarations. The comparison is carried as mathematics only (see the row above). I read SurfaceTopology at its open head, read-only, through `roadmaps grep`. Its `PlaneMap`/`IsPlanar` (spherical on each component, one face for each isolated vertex) agrees with rotation genus 0 here.
- §3's addition is filed "to PlanarMaps §1.2". The addition rule puts it at the end of PlanarMaps Layer 1 as §1.8.
- The filed text cites the collection's Lean files by line. The README cites them by file and declaration name.


Pull request: #7764 (roadmap/edge-separators-of-minor-sparse-graphs at 473b646)
