# Review of LocalCertificationOfGraphProperties (pull request #8407 at 9cd1e7d)
**Verdict:** accepted

**Summary.** Accepted, with no findings. Every Lean statement and every sampled target was checked against its source and by computation and holds as written, and the automatic checks all pass. There are two small corrections (the k ≥ 1 assumption of 4.8 is not needed for a general sum scheme; one sentence of the description is wrong) and one format note. One licence question about Lean declarations modelled on the Apache-2.0 OpenAI library is left to the human reviewers.

## C01 — The statements of 4.8 for an arbitrary sum scheme do not need k ≥ 1, which the section and its Lean declarations assume

As written, a reader would take 4.8(a) and the two statements after (c) to fail, or to be unproved, for maps without ports. The Lean theorems `existsUnique_blockSum`, `blockSum_total`, `BlockSystem.headers_of_test` and `BlockSystem.existsUnique_test` carry `[NeZero k]`, which they pick up from the variables of the `Blocks` section (I checked this with `#check @`). The route applies (U) and (S) of the sum scheme block by block and never reads a port. The case k = 0 is not empty either. Take labels A, the test "the root bit is 1 and the label is the weight", and the identity as total. This is a sum scheme for (⊤, A) on maps with no ports, because a connected map with no ports has at most one vertex. I checked that it elaborates as a `SumScheme 0 A ⊤ Set.univ` against this file.

Only the case where S is the rows of 4.5 needs k ≥ 1. The smallest repair has three parts:
- open 4.8 with "a port map with k ports";
- write "for k ≥ 1, with S the rows of 4.5 …" in the sentence after (c);
- drop `[NeZero k]` from the `Blocks` section of `Suggested.lean`.

## C02 — The description calls everything in the README that is not on main a consumer, but BooleanCircuitsAndBitArithmetic is not one

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README names BooleanCircuitsAndBitArithmetic §3.1 under Scope and ownership (line 696), and only as a case of the triangular lemma, for comparison. That roadmap is an open pull request and is not in the merge-order paragraph. It uses nothing from this roadmap, even though its own consumer list names this roadmap. Suggested text: "… everything else named in the README is an end goal or a consumer, except BooleanCircuitsAndBitArithmetic, which is named for comparison only."

## N01 — A sentence of the description ends in a colon that introduces nothing

"It was written for arithmetic end goals, which are stated given named inputs:" is followed by the paragraph about the folder. Either end it with a full stop, or name the end goals there, as the summary block does.

## Verified sound

| target | instances tried | values: README / computed | locator at the text | result |
| --- | --- | --- | --- | --- |
| 1.1 | C₄ with port 0 to v_(i−1), 1 to v_(i+1); K₂ with ids 3, 8 | each N(v_i) gets {0, 1} / same; swap is in Aut(K₂) but sends id 3 to 8 / not an instance isomorphism | GS Sect. 2 p. 3 (ids), p. 5 (labelled graphs), 7.1 pp. 25–26; F Sect. 3 p. 5 | holds |
| 1.2 | one vertex, k = 2, flip(v,0) = (v,1); k stubs; C₃ at k = 3; two parallel darts | peers v, v, back ports 1, 0, no edge / same; K₂ of degree 1 vs two non-stub ports / same; empty map preconnected, not `Connected` | GS 7.1 pp. 25–26; OAI Map.lean `Map`, `Adj`, `Reach`, `Preconn`, `induce`, `Part` exist (k = 4) | holds |
| 1.4 | C₆ → C₃, v ↦ v mod 3; P₃ → K₂; stubs and loops | N(0) = {5, 1} ↦ {2, 1}, a bijection / covering; middle of P₃ has two neighbours with one image / not covering; stub ↦ stub, loop ↦ loop | GS 7.1 p. 26 (covering maps, lifts) | holds |
| 1.5 | accept-all scheme; P with no n-vertex instance; three bit strings | s(n) = 0 (empty strings) / 0; sup ∅ = 0; some length ≥ log₂ 4 − 1 = 1 / ε, 0, 1 force ≥ 1 | GS 2.1, Def. 2.2 pp. 5–6 (ball, induced G[v, r]); GS 3.1 p. 8; F Defs. 2–6 pp. 6–7 | holds |
| 1.6 | K₂ with ids 3, 8, verifier "label = larger id of my star" | ((8,8,x),(8,8,x)) rejected at 3 / yes; ((8,3,x),(8,8,x)) accepted / yes; forged id 3 at vertex 8: star of no instance, rejected | GS 2.1, Def. 2.2; 3.1 p. 8 (gap closed by adding hidden local data) | holds |
| 2.3 | root with children a, b, w = (1, 2, 4) in ℕ; ray v₀, v₁, …; ([3], max) | s = (7, 2, 4), sum over roots 7 = Σw / same; on the ray every constant s solves s(v_i) = s(v_(i+1)) | written here; OAI SeparatorTree `Totals`, `totals`, `Totals.root_val`, `Totals.bound` (k = 4, ℕ) | holds |
| 2.6 | path u–r–v, ports 0 → u, 1 → v; C₃, C₄ with S odd; one marked vertex at k = 0, 1 | σ = (1,3,1), ν = (1,0,2) / same; root totals 3 ∈ S, 4 ∉ S; k = 0 has no pointer; k = 1 accepts (0,0,1,0) | F 4.2 p. 9 (counters); GS 5.1 pp. 11–12 (n, odd n); GS Thm 7.2 pp. 26–27 | holds |
| 3.2 | C₆ with alternating (0,0)/(1,1) vs cyclic C₃, test "back port at 0 is 1"; C₄ with port-symmetric P | C₃ all accept, C₆ none / same; the identity covering makes the non-P C₄ a lift of the P one / same | GS Thm 7.1 with proof p. 26 (degree, neighbour images, covering map) | holds |
| 3.3 | n = 10, i = 2, j = 8; n = 3 | C on v₃…v₈; v₃ at port 0 sees λ(v₂), port 1 / as on the path; indices {2,5,8}: ⌊10/3⌋ = 3; n = 3: {2}, ⌊3/3⌋ = 1 | F 4.3, Fig. 4 p. 11 (crossing, proof-labelling model, o(log n)) | holds |
| 3.4 | n = 1, 2, 3, 4 | maxima 1, 3, 6, 9 vs (n/2)(1 + √(4n − 3)) = 1, 3.24, 6, 9.21 / same; (3/2)n^(3/2) = 1.5, 4.24, 7.79, 12 | FS Thm 3.2, inequality (3.4), p. 25 | holds |
| 3.5 | r = 0, n = 2^20 + 1; even n ≥ 36; X = ∅; r = 0, n = 3; n = 4r + 3 | (2/3)√n ≈ 682.7, 4⁴ < 682.7 < 4⁵, so s ≥ 4 / same; 4 > (2/3)√36 = 4 false; ⌊n/2⌋ = 2r + 1 keeps a[last]–b[last] unrecorded | GS Thm 5.1 p. 12; 5.3–5.4 pp. 13–17 (blocks ⌊n/2⌋, ⌈n/2⌉, C(a, b), edge colouring) | holds; working form in Lean checked clause by clause |
| 3.6 | bridges of the joining path; k ≥ 2r + 1; splice at path position r + 1 | sides k + j and 2k − j (min ≥ k) vs < k inside a copy; ≥ 2^(k(k−1)/2)/(4·k!) classes; ε < 1/(18(2r + 1)) suffices | GS Thm 6.1 p. 17, proof pp. 17–18 (shifted copies, path (k+1, 1, …, k, 2k+1), U = {1, …, 2r+1}) | holds |
| 4.3 | triangle r, a, b, δ = (0, 1, 2); C₄ r, a, c, b; one vertex with k stubs; rootless ray; V = ∅ | (P1) fails at b: 2 > 0 + 1 / yes; c has two depth-1 peers, both π pass without least port / yes; (0, 0) valid; ray: none | written here; OAI `Parent.Test` has (P1)–(P3) at k = 4; `Valid.unique` uses no finiteness | holds |
| 4.4 | path r–a–b, ports r: 0 → a; a: 0 → r, 1 → b; b: 0 → a | π(a) = π(b) = 0; flip(a, 0) = (r, 0), flip(b, 0) = (a, 1): r receives a at 0, a receives b at 1 / same | OAI `Parent.child`, `Valid.child_lt`, `Valid.topDown` (k = 4) | holds |
| 4.6 | bounded rows, M = 1, weight B + 1; M = 0 | σ = B + 1 ∉ [MB + 1], nothing passes, (S) vacuous / same; M = 0: no labels and no one-root map with ≤ 0 vertices | OAI SeparatorSpec `SumScheme` (valid for w ≤ B, sound for any w) | holds |
| 4.7 | p constant; p injective; two singleton blocks joined at port 0 | environment unchanged; on {v} loops kept, other ports stubs / same | OAI `Block.mask`, `masked` (= environment of `induce`), `Checks`, `onFiber`, `checks_iff` | holds |
| 2.1 (headline) | K₃ with T a path; two components each with a tree; four-vertex counts | 3 labellings, one per root; accepted though T is not spanning; 16·8 + 15·16 + 6·32 + 64 = 624 / same | F 4.2 pp. 8–9; GS 5.1 p. 11 | holds; Lean iff = (a) + (b) |
| 4.5 (headline) | path u–r–v; empty map; row counts | σ = (1,3,1), τ = (1,0,2); empty labelling passes; Mk(MB+1)² ≤ k(M+B+2)^5, 4X^5 ≤ X^7 for X ≥ 2 / same | OAI `Row`, `read`, `Check`, `CountCheck`, `NameCheck`: same clauses at k = 4, ℕ | holds |
| 4.8 (headline; C01) | singleton blocks; parity system with block sizes 1 and 2; k = 0 | rows ((0,0), w, w); Hd = 1 at the size-1 block, 0 elsewhere / same; a `SumScheme 0 A ⊤ Set.univ` elaborates | OAI `Block.System`, `Block.Test`, `compile`; SeparatorProgress `Led` | holds; k ≥ 1 unused (C01) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ExpanderGraphs §5.1 | main | yes: surjective, bijective on neighbourhoods | Tau Ceti `SimpleGraph.Hom.IsCovering` realises it |
| 2.3 | GraphSearchStructure §1.1 | main | yes: `IsAncestor parent`, reflexive-transitive closure | Desc(v) = {u : IsAncestor par v u} |
| 2.5 | GraphSearchStructure §1.2 | main | yes: (D1)–(D6) on any relation, no finiteness | the three Checks' times satisfy them |
| 2.5 | GraphSearchStructure §2.1 | main | yes: parenthesis theorem | |
| 3.2 | ExpanderGraphs §5.1 | main | yes | |
| 3.6 | GraphSymmetryAndCayleyGraphs §9.2 | main | yes: proportion of classes with a nontrivial automorphism → 0 | gives at least half asymmetric classes for large k |
| 4.3 (Comparison) | SpanningTreesAndShortestPaths §3.4 | main | yes: `IsBellman.isDist`, finite V, positive cycles | comparison only; y = δ + 1 solves the equations at weight 1 |
| 4.3 (Comparison) | SpanningTreesAndShortestPaths §3.6 | main | yes | comparison only |
| Scope | NoPatchRuleByDiagonalizationPartIII §1.1 | open head | yes: same hypotheses and conclusion | on no *Needs:* line |
| Scope | NoPatchRuleByDiagonalizationPartIII §§1.2–1.4, 2.1–2.3, 6.1, 6.2 | open head | yes: four-port, ℕ-valued forms | "the case k = 4, A = ℕ" holds |
| Scope | BooleanCircuitsAndBitArithmetic §3.1 | open head | yes: unique solution of the gate equations | comparison only |
| Scope | ArithmeticTensorPricesPartII §8.1 | open head | yes: maps with four darts per vertex | |
| Scope | PlanarPricesInPositiveCharacteristic §2.2 | open head | yes: environments, tests, names and sums (c) | |
| Contracts | ExpanderConstructions §§1.1–1.2 | main | yes: rotation maps, `adjCount`, spectral parameter | on no *Needs:* line |

Downstream use: 4.5(a) `existsUnique_sumCheck` and `sumCheck_sound`, 7 clauses: port map with k ≥ 1 ports → 1.2 `PortMap`, Mathlib `NeZero`; finite V → Mathlib `Fintype`; exactly one root → `Bool`, `∃!`; weights → Mathlib `AddCommMonoid`; connectivity → 1.2 `PortMap.graph`, Mathlib `Preconnected`; environment → 1.3 `PortMap.env`; sum check → 4.5 `SumCheck` on 4.3 `ParentTest`, `Sends`, `read`, `RowCheck`; route → 4.3, 4.4, 2.3, 4.2.

Downstream use: 4.8 `BlockSystem.existsUnique_test`, 8 clauses: port map → 1.2 `PortMap`; injective names → Mathlib `Function.Injective`; connected blocks → 1.2 `PortMap.IsConnectedPartition`; leaders → the hypothesis `hled`; sum scheme → 4.6 `SumScheme`; #V ≤ M and ω ∈ W → hypotheses; system and solution → 4.8 `BlockSystem`, `BlockSystem.IsSolution`; compiled test → 4.8 `BlockSystem.Test` on 4.7 `maskEnv`; route → 4.7, 4.8(a), 4.2.

Downstream use: 4.3 parent test, 5 clauses: port map → 1.2 `PortMap`; roots → `Bool`; environment → 1.3 `PortMap.env`; test → 4.3 `ParentTest`; distance and reachability → Mathlib `SimpleGraph.edist`, `SimpleGraph.Reachable` on `PortMap.graph`.

Overlap check: read NoPatchRuleByDiagonalizationPartIII, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartVIII, EdgeSeparatorsOfMinorSparseGraphs (open), GraphSearchStructure, SpanningTreesAndShortestPaths, ExpanderConstructions (main). Shared objects and their owners:
- the four-port, ℕ-valued parent labels, totals, preorder numbers, rows, masked environments and block systems: NoPatchRuleByDiagonalizationPartIII §§1.2–1.4, 2.1–2.3, 6.1–6.2, which assigns the general forms to this roadmap; this roadmap owns the k-port forms with values in any commutative monoid;
- four-port maps: ArithmeticTensorPricesPartII §8.1;
- rotation maps on finite sets: ExpanderConstructions §1.1;
- depth-first forests: GraphSearchStructure;
- Bellman equations: SpanningTreesAndShortestPaths §3.4.

Nothing else is shared.

- Filed text: 13 sections compared (board issue 40836); departures: none. §10(a) is carried as a citation of NoPatchRuleByDiagonalizationPartIII §1.1. The rows marked corrected for §5(c), §7(c) and the Check of §8 agree with their findings. The nonempty input sets in §9(b) say precisely what "any inputs" presupposes. The "M − 1" of §11(c) is read as "below M".
- Source locators checked at the text: 34 (GS 19, F 7, FS 1, and 7 OAI26lib locators naming about 60 declarations in 5 files).
- Library declarations opened at the pins: 11 in Mathlib (`zarankiewicz`, `fromRel_adj`, `Free`, `sq_sum_le_card_mul_sum_sq`, `Connected.exists_isTree_le`, which needs no finiteness, `isTree_iff_existsUnique_path`, `dist_eq_zero_of_not_reachable`, `edist`, `IsBipartite`, `cycleGraph`, `deleteEdges`). 6 in Tau Ceti (`SimpleGraph.Hom.IsCovering`, `isCovering_iff`, `bijOn_neighborSet`, `IsCovering.comp`, `TauCeti.adjCount`, `TauCeti.isSymm_adjCount`). Neither library at the pin has a four-cycle bound, port maps, or depth-first forests.
- Cross-roadmap citations resolved: 21 (9 on main, 12 at open heads).
- Automatic checks rerun and passing: the targeted build, the dependency check ("depcheck: 101 roadmaps, 439 edges, 0 problem(s)"), the section check ("sections: 0 finding(s) against c99ab60ec787") and the supplier-gap check (no gap). The text checks report 0 everywhere, and nothing changes outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 17 `sorry` warnings and nothing else. A one-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `trivial`, `aesop`) closes none of the 17 theorems. `#check @` of the Layer 4 declarations agrees with the README; the binders are kept, and the `Blocks` section adds `[NeZero k]` (C01).
- `metadata.toml`: topic math.CO, no core key. That is right, since local certification is distributed-computing theory, which the content README lists as theoretical computer science.

Source independence: 13 passages compared with 4 sources. None is shared beyond formulas and the conditions of a test; the longest common run is under six words, in the description of the cycles C(a, b) of 3.5. The passages:
- the test and route of 2.1 against Feuilloley2021 lines 323–347;
- 2.2 and 2.6 against Feuilloley2021 lines 349–361;
- 3.3 against Feuilloley2021 lines 436–442;
- 3.1 against Feuilloley2021 lines 288–300 and GoosSuomela2016 line 682;
- 1.5 against GoosSuomela2016 lines 159–194 and Feuilloley2021 lines 266–270;
- 1.7 against GoosSuomela2016 lines 1017–1022;
- 3.2 against GoosSuomela2016 lines 1023–1035;
- 3.5 against GoosSuomela2016 lines 458–480;
- 3.6 against GoosSuomela2016 lines 693–726;
- 2.5 against GoosSuomela2016 lines 1063–1067;
- 3.4 against FurediSimonovits2013 lines 935–944;
- the docstrings of `ParentTest`, `SumScheme` and `maskEnv` against the OAI26lib declarations.

The largest share of locators is GoosSuomela2016's, 31 of 61. Contents compared with GoosSuomela2016: independent. Its Sects. 2, 3 and 7.1 feed Layer 1; 5.1 feeds Layer 2; 6, 7.1, 5.2–5.4 and 6.1 feed Layer 3, in another order; Layer 4 has no counterpart.

Research link: Layers 1–3 state the locally checkable proofs of Göös and Suomela (2016) and Feuilloley's survey (2021): spanning-tree certificates, universal schemes, Ω(log n) and Ω(n²) lower bounds. Layer 4 generalises the uniquely accepted four-port labellings of the OpenAI formal library (2026) used by the NoPatchRuleByDiagonalization roadmaps; rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the headlines of 4.3, 4.5 and 4.8, which OAI26lib (openai/math, Tensor/Diagonal) carries at four ports and values in ℕ; the k-port, monoid forms generalise them. Headlines 2.1, 3.5, 3.6 pass alone: Theory of Computing 12 (2016) art. 19, DMTCS 23:3 (2021) #9, read on first pages. Field: graph theory/TCS; no author matches.

## Not verifiable

- I did not rerun the counts of the computed Checks (the random cases of 2.3–2.5, 3.1, 3.3, 4.3–4.5 and 4.8); every hand case was recomputed.
- I did not open the published version of [FS]; the README cites the arXiv v2 page, which was read.

## Source issues

- **Misprint** in GoosSuomela2016 at Sect. 5.3, p. 13: the source says the recorded tuple c(a, b) holds what lies within distance 2r + 1 of a[1] or b[1]; it should be distance 2r, as the tuple stops at a[2r + 1] and b[2r + 1]; affects nothing.
- **Misprint** in Feuilloley2021 at Sect. 4.2, p. 9: the source says the distances in the spanning-tree certificate lie between 1 and n; it should be between 0 and n − 1, since the root has distance 0; affects nothing.

## For the human reviewers

- Licence: in `Suggested.lean`, `ParentTest`, `Row`, `read`, `NameCheck`, `SumScheme`, `maskEnv` and `BlockSystem.Test` follow, clause by clause, `Parent.Test`, `Row`, `read`, `NameCheck`, `SumScheme`, `Block.mask` and `Block.Test` of openai/math (Apache 2.0, folder lean/OAI/…/Tensor/Diagonal), generalised to k ports and commutative monoids.
