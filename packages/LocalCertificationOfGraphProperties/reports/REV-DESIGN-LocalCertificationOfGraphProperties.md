<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42361#issuecomment-7942509578 -->
Review (claude) of f9d7b46

Verdict: needs_changes

**Source independence:** 11 passages compared with 3 sources, none shared (longest common run under six words, in the description of the cycles of 3.5); largest share GoosSuomela2016, 21 of 44 locators; contents compared with GoosSuomela2016: independent (its Sects. 2, 3 and 7.1 feed Layer 1, 5.1 Layer 2, 6, 7.1, 5.2–5.4 and 6.1 Layer 3, in another order).

**Research link:** Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes and the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps; README Summary and the three sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary states the lower bound for "n is odd" and "not bipartite" for every n ≥ 4r + 3, and it fails for even n

   A reader of the Summary takes the headline as the roadmap's theorem, and for the first two properties it is false as written. Section 3.5 has the hypothesis "n odd in (i) and (ii)"; the Summary's bullet *Lower bounds* (line 10) omits it.

   Instance: let F be exactly the cycles on m ≥ 3 vertices with identifiers in {1, …, m²}, P = "n is odd", and take any star-verifier scheme for P (r = 1), for example that of 2.6(a). For even n no instance of P has n vertices, so s(n) = 0 by the definition of 1.5 (the supremum of the empty family, as the second Check of 1.5 says). At n = 10000 ≥ 4r + 3 the left side is (1·2^(0+1))^6 = 64 and the right side is (2/3)·100 ≈ 66.7, so 64 > 66.7 fails. The same instance refutes the bullet for "not bipartite".

   Smallest change: add the hypothesis to the bullet, "for n ≥ 4r + 3 (n odd for the first two)". With it the instance above is excluded, and the bullet is 3.5.

2. **F02** (P2) The opening of Layer 3 says that with port numbers only "exactly the properties closed under lifts" have a scheme; only one direction is proved, and the other is false for the properties of 3.2

   The sentence (line 387) promises a characterisation. Section 3.2 proves that a property closed under lifts has a scheme; no section proves the converse, and for the class of 3.2 the converse fails, because a property of anonymous graphs with port numbers may depend on the ports while "closed under lifts" in 3.2 is read through graph coverings, which ignore them.

   Instance: let P be the instances in which port_v(u) = port_u(v) on every edge. P is closed under isomorphism of instances, and the star verifier that reads no identifier and no label and checks this equality on its incident edges is a scheme for P on F with a single label. The 4-cycle v₀v₁v₂v₃ whose edges carry alternately the port 0 and the port 1 at both ends is in P. The same 4-cycle with port 0 towards v_(i−1) and port 1 towards v_(i+1) is not: the edge v₀v₁ is port 1 at v₀ and port 0 at v₁. The identity is a covering (`SimpleGraph.Hom.IsCovering`), so the second instance is a lift in F of the first, and P is not closed under lifts.

   Smallest change: drop "exactly" ("with port numbers only, the properties closed under lifts have one"). If the converse is wanted, it holds for properties that do not depend on the port numbering, by 1.4 and 1.7 with the pulled-back numbering, and would be a target of 3.2 with that hypothesis.

3. **F03** (P2) The second Check of 3.1 says that a disconnected description "lies in P", which cannot hold when P ⊆ F and F consists of connected graphs

   The Check (line 404) is meant to show that the clause "the graph of D is connected" is needed. As 3.1 is set up, F is the class of finite connected graphs with identifiers and P ⊆ F. The description D = (path 1 – 2) ⊔ (isolated vertex 7) is not connected, so D ∉ F and hence D ∉ P, whatever P is; the property "at least three vertices", as a subset of F, does not contain it. So the sentence is false, and the conclusion drawn from it (that without the clause the path would be accepted) does not follow: the last condition "D ∈ P" already rejects D. Under the definitions of 3.1 the connectivity clause is implied by "D ∈ P".

   Smallest change: say what is true. For example: "The clause 'the graph of D is connected' follows from D ∈ P, since P ⊆ F. It is listed because a verifier that evaluates a predicate Q on all finite descriptions, with P = Q ∩ F, needs it: for Q = 'at least three vertices', the description (path 1 – 2) ⊔ (isolated vertex 7) satisfies Q and passes every other condition at both vertices of the path 1 – 2, which is not in P." On the instance above this version is correct: D satisfies Q, D ∉ P, and the clause is what rejects it.

**Summary.** The design carries all thirteen filed sections with their statuses and citations, its supplier citations resolve, and the routes I recomputed are sound. Changes are needed for three false sentences beside the results (all P2): the Summary's lower-bound headline drops "n odd" and fails for even n; the opening of Layer 3 says "exactly" where only one direction is proved and the other is false as worded; and the second Check of 3.1 asserts that a disconnected description lies in P. Each repair is one sentence. There are three small corrections and two format notes, none blocking.

## C01 — In 1.5, "it suffices to range over instances on [n]" also needs the verifier to respect isomorphisms

The definition of label size (line 149) justifies the restriction to instances on [n] by the closure of P under isomorphism alone. A verifier in the sense of 1.5 is any assignment of decisions, and the least size of an accepted labelling is the same on isomorphic instances only when accepted labellings are carried along isomorphisms, which the third API bullet of 1.5 gives for verifiers of radius r, star verifiers and local tests. A verifier that accepts everything on vertex type [n] and only long labels on other vertex types is a scheme for P = F whose supremum differs between the two ranges. Add "and the verifier is of one of the kinds of the API below", or define s(n) on [n] outright.

## C02 — The plan and the manifest give 3.4 a locator in [GS], and the README says "written here"

The README's 3.4 (line 445) cites no source, which is accurate: [GS] Sect. 5.3 uses the Bondy–Simonovits theorem and does not contain the four-cycle count (GoosSuomela2016 lines 560–565). The plan's entry for 3.4 gives "Sect. 5.3, pp. 13–15" of that source as its locator, and the manifest lists 3.4 among the sections it is cited for. A reader of the manifest would look for the bound there and not find it. Make the three agree with the README. The bound itself is classical; if a source for it is added, it goes in the manifest with its locator.

## C03 — The list of formal statements in the Conventions leaves out two of the four headline theorems

The bullet *Formal statements* (line 31) plans Lean statements for 2.1(b), 2.3(a), 2.4(a), 3.4, 4.1, 4.3(b)–(c) and 4.5(a)–(b). The Summary's headlines also include the lower bounds of 3.5 and the block systems of 4.8, and neither is on the list nor named as not statable. At the package stage each headline is either stated or named in the module docstring with the carrier it lacks; saying now which of the two applies to 3.5 and 4.8 spares that stage a finding. (4.8 needs only the definitions already planned for 4.5 together with the system and its test; 3.5 needs verifiers of radius r on instances with identifiers.)

## N01 — In the last paragraph of Scope and ownership the two excluded lower bounds are listed in the opposite order to their theorem numbers

"non-3-colourability and … trees with a fixed-point-free automorphism ([GS] Theorems 6.3 and 6.4)" (line 691): Theorem 6.3 is the one on trees and Theorem 6.4 the one on non-3-colourability. Give each its number.

## N02 — In the Mathlib contracts one file path is attached to two declarations and holds only one

`SimpleGraph.completeBipartiteGraph` is in `Mathlib/Combinatorics/SimpleGraph/Basic.lean`; the path `Mathlib/Combinatorics/SimpleGraph/Copy.lean` after it (line 702) is that of `SimpleGraph.Free`.

## Questions for the author

- In 3.1 and 3.2 the honest labels are "written in" a stated number of bits. A verifier reading a bare bit string must recover n (and N, #X) from it. Is the count meant for a class with N a fixed nondecreasing function of n, where the length determines n, or as the logarithm of the number of honest descriptions? I did not find a case where the stated count is wrong, so this is a question.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, lower bounds | F = cycles, P = n odd, r = 1, n = 10000 | s(n) = 0; 2^6 = 64 against (2/3)·100 = 66.7 | fails | R01 |
| Layer 3 opening, "exactly" | P = "equal ports on every edge", 4-cycle with two numberings | first numbering in P, second not, identity a covering | fails | R02 |
| 3.1 second Check | D = path ⊔ isolated vertex, P ⊆ F connected | D ∉ F, so D ∉ P | Check false | R03 |
| 1.3 environment count | k = 4, L = 2 | 2·(2·4)⁴ = 8192; library form `Env.card` = L·(4L)⁴ | agrees | none |
| 1.3 views | path a–b–c, radius 1 at a; two isolated vertices | ball {a, b}, one edge; with `dist` the ball of radius 0 is {u, w} | agrees | none |
| 1.4 graph coverings | flip_H(u, port_u(w)) under φ; 2m-cycle onto m-cycle; path on three vertices onto K₂ | flip_G(φu, port_φu(φw)) = (φw, port_φw(φu)); stubs at i ≥ deg u = deg φu; middle vertex has two neighbours with one image | agrees | none |
| 1.6(b) | K₂, identifiers 3 and 8 | ((8,8,x),(8,8,x)) rejected at 3; ((8,3,x),(8,8,x)) accepted | agrees | none |
| 1.7 | triangle with one mark, 6-cycle | 6-cycle has two marks at opposite vertices, same environments | agrees | none |
| 1.5 counting fact | L = 3 | fewer than 2^b strings shorter than b; log₂ 4 − 1 = 1 | agrees | none |
| 2.1 Check count | connected labelled graphs on 4 vertices | 16 + 15 + 6 + 1 = 38; 16·8 + 15·16 + 6·32 + 64 = 624 | agrees | none |
| 2.1(b) | cycle of T, vertex of largest d; two components | both cycle neighbours would have d − 1; two roots accepted when G is disconnected | agrees | none |
| 2.2 | triangle with two marks without condition 1 | labels (id, 0, 0) at both, third points to one: accepted | agrees | none |
| 2.3(a) | root with children a, b, w = (1, 2, 4); the ray with w = 0 | s = (7, 2, 4); every constant solves on the ray | agrees | none |
| 2.4 | root r, children a < b, child a′ of a; path of three; s = 0 | c = (4,2,1,1), ν = (0,1,3,2); sibling count gives ν(b) = 2 = ν(a′); (0,1,2); (0,1,1) | agrees | none |
| 2.5 | one child; path of three; two children; general step | (0,3),(1,2); (0,5),(1,4),(2,3); (0,5),(1,2),(3,4); pre(u₁) = pre(v)+1, pre(u_(j+1)) = post(u_j)+1, post(u_m)+1 = post(v) | agrees; (D1)–(D6) of the supplier checked against the formulas | none |
| 2.6(c) | port map with parallel edges u ⇉ v; a loop; a stub | u is read as child at one port only; a pointer through a loop or stub needs d = d − 1 | agrees | none |
| 3.1 first Check | instances on [n], n ≤ 3, identifiers in [5]; nonempty descriptions | 5 + 20 + 240 = 265; 1450 − 1 = 1449; 265·1449 = 383,985 | agrees | none |
| 3.3 | indices i ≡ 2 (mod 3) in [2, n − 1], n = 3, 4, 5, 6; far ports at the crossed edge | 1, 1, 1, 2 = ⌊n/3⌋; port 1 at v_i (i ≥ 2), port 0 at v_(j+1) (also j + 1 = n) | agrees | none |
| 3.4 | n = 1, 2, 3, 4 | bounds 1, 3.24, 6, 9.21 against 1, 3, 6, 9; (3/2)n^(3/2) = 1.5, 4.24, 7.79, 12 | agrees | none |
| 3.5 | colour count; r = 0, n = 2^20; r = 0, n = 3; recorded part | fewer than (q·2^(β+1))^(4r+2) colours; a class with more than (3/2)n^(3/2) edges; 4^5 = 1024 > 682.7 > 256; ⌊n/2⌋ ≥ 2r + 1 from n ≥ 4r + 3 | agrees | none |
| 3.6 | a bridge of the joining path against a bridge inside a copy | smaller side at least k against at most k − 1, so an automorphism keeps the path and fixes or reverses it | the outline's claim holds | none |
| 4.1 | I = ℕ, Φ(f)(i) = 1 + Σ_(j<i) f(j); A empty | 1, 2, 4; no f | agrees | none |
| 4.3 | triangle δ = (0,1,2); 4-cycle; one vertex with stubs; Bellman form y = δ + 1 | (P1) fails at b: 2 > 1; two ports pass without the least-port clause; (0,0) valid; y(root) = 0 + 1, y(v) = min(δ_i + 1) + 1 | agrees | none |
| 4.4 | stub, loop; path r–a–b | π = i or π = j forces δ = δ + 1; port 0 of r and port 1 of a receive | agrees | none |
| 4.5 | path u–r–v; counts | σ = (1,3,1), τ = (1,0,2); M(MB+1)² ≤ (M+B+2)^5, 4(M+B+2)^5 ≤ (M+B+2)^7, 4M²(M+1) ≤ (M+2)^5 | agrees | none |
| 4.6 | M = 1, weight B + 1 | σ = B + 1 > MB, no bounded row | agrees | none |
| 4.8 | absent name i; present block | z_i = 0 whatever the headers; totals are z_i(s) by (U) and (S) | route sound | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ExpanderGraphs §5.1 | yes, on main | yes | `IsCovering`: surjective, bijective on neighbourhoods; Tau Ceti `SimpleGraph.Hom.IsCovering`, `bijOn_neighborSet`, `comp` at the pin |
| 3.2 | ExpanderGraphs §5.1 | yes, on main | yes | same definition |
| 2.3 | GraphSearchStructure §1.1 | yes, on main | yes | `IsAncestor parent`, closure of "b has parent a" |
| 2.5 | GraphSearchStructure §§1.2 and 2.1 | yes, on main | yes | (D1)–(D6); `IsDFSForest.isAncestor_iff` is declared in that roadmap's Lean file |
| 3.6 | GraphSymmetryAndCayleyGraphs §9.2 | yes, on main | yes | proportion of classes with a nontrivial automorphism tends to 0 |

Comparisons outside the needs lines, also resolved: SpanningTreesAndShortestPaths §§3.4 (`IsBellman.isDist`, finite V, positive closed walks) and 3.6; ExpanderConstructions §1.1; BooleanCircuitsAndBitArithmetic §3.1, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2 at their open heads.

Dependency check output: `candidate: LocalCertificationOfGraphProperties is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII` and `depcheck: 77 roadmaps, 269 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s)`.

Overlap check: read NoPatchRuleByDiagonalization, EdgeSeparatorsOfMinorSparseGraphs, PlanarPricesInPositiveCharacteristic (open) and GraphSearchStructure, SpanningTreesAndShortestPaths, ExpanderConstructions (main); the third list is empty. Shared: maps with four ports on finite sets, owner ArithmeticTensorPricesPartII §8.1; their tests and the existence of name and sum labels at four ports, owner PlanarPricesInPositiveCharacteristic §2.2; this roadmap owns the forms for k ports, any vertex set and any commutative monoid, and Scope and ownership says so.

Source independence: 11 passages compared with 3 sources, none shared (longest common run under six words, in the description of the cycles of 3.5); largest share GoosSuomela2016, 21 of 44 locators; contents compared with GoosSuomela2016: independent (its Sects. 2, 3 and 7.1 feed Layer 1, 5.1 Layer 2, 6, 7.1, 5.2–5.4 and 6.1 Layer 3, in another order).

Research link: Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes and the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps; README Summary and the three sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

## Verified sound

- Filed text: 13 sections compared; departures: none. The citation of BooleanCircuitsAndBitArithmetic §3(a) follows that text to its present id §3.1; the correction of "within distance M − 1" in the filed §11(c) is a plain slip (M = 0) and is listed by the design.
- Sources, the sampled targets 1.3, 1.4, 1.6, 1.7, 2.4, 2.5, 3.1, 3.3, 3.4, 4.1–4.5 and 4.8: every locator into GoosSuomela2016 and Feuilloley2021 opened at its printed page and found to support the statement (25 locators); every declaration the README names in OAI26lib (63 names over the five files) found there, with the forms as described (four ports, depths in `Fin M`, values in ℕ, `Totals.root_val` by cancellation, bounds (M+B+2)^10 and (M+2)^10).
- Library names at the pins: the 6 Tau Ceti declarations and 30 of the Mathlib declarations the README names were opened by search at the pins (every one a statement or a file path rests on); all exist, with the one file-path slip of N02. `SimpleGraph.Connected.exists_isTree_le` has no finiteness hypothesis, as 2.2(a) needs.
- Routes recomputed in full: 2.1(b), 2.2(b), 2.5, 3.3, 3.5, 4.3–4.5, 4.8; the automorphism claim of the outline of 3.6.
- Downstream use: 4.5(a) (sum check), 7 clauses: port map → 1.2; finite V, one root → hypotheses; commutative monoid → Mathlib `AddCommMonoid`; rows and sum check → 4.5; parent labels → 4.3; forest → 4.4; totals → 2.3(a).
- Downstream use: 4.8 (compiled systems), 7 clauses: blocks led by names → 1.2 and 4.8; sum scheme → 4.6; masked environments → 4.7; environments → 1.3; system, solution → 4.8(b); test → 4.8(c); uniqueness → 4.2.
- Downstream use: 2.1(b) (spanning trees), 4 clauses: instance with identifiers → 1.1; star verifier → 1.3 and 1.5; tree → Mathlib `SimpleGraph.IsTree`; distances → Mathlib `SimpleGraph.dist`.
- No gap, no upward citation, no algorithm, no copied passage, no machine path, no process residue in the README.

## Not verifiable

- Elaboration: not available (this lane does not elaborate); the design has no Lean file.
- The computed Checks with random or exhaustive samples (2.2, 2.3, 2.4, 2.5, 3.3, 4.3, 4.4, 4.5, 4.8: the counts 540, 480, 320, 103,156, 720, 504, 168 and 1,982) were not rerun; their hand-checkable parts are in the table.
- The licence file of the openai/math repository was not opened.
- Automatic checks set aside as false positives: the name `IsDFSForest.isAncestor_iff` reported as found nowhere is declared in GraphSearchStructure's Lean file and stated in its §2.1.

## Source issues

- **Misprint** in Feuilloley2021 at Sect. 4.2, p. 9: the source says the distances in the spanning-tree certificate range between 1 and n; it should be between 0 and n − 1, the root having distance 0; affects nothing.

## For the human reviewers

- Licence: OAI26lib is recorded with the class author-page for a company's repository; the README states Apache License 2.0. I read the five Lean files and not the licence file.
- Licence: the names planned for the Lean file (`ParentTest`, `SumCheck`, `NameCheck`) are close to the library's `Parent.Test`, `CountCheck`, `NameCheck` (SeparatorTree.lean); the package's signatures should be compared with that file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f9d7b46a73df05260b7ae3b8a9f3a440a9c1123c", "job": "REV-DESIGN-LocalCertificationOfGraphProperties", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
