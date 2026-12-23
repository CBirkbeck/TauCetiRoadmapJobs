<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44001#issuecomment-8001472132 -->
Red team round 1 pass a (claude) of 8e29085

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources, none shared (2.1 test and route against Feuilloley2021 lines 323–347; 2.2 and 2.6 against lines 349–361; 3.1 against lines 288–300; 3.3 against the caption at lines 436–442; 1.5 against GoosSuomela2016 lines 159–194; 1.7 and 3.2 against lines 1013–1035; 3.6 against lines 694–726; 2.5 against lines 1063–1067; the route of 2.1(b) uses the argument of the source, a vertex of largest distance on a cycle, in other sentences); largest share GoosSuomela2016, 21 of 43 source mentions on the locator lines; contents compared with GoosSuomela2016: independent (its Sect. 7.1 on port numbers is in Layer 1, its Sect. 5.1 in Layer 2, its Sects. 6 and 7.1 come before its Sects. 5.3–5.4 in Layer 3, and Layer 4 has no counterpart there).

**Research link:** Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes, the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps. Rests on the README Summary and the three sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and three format notes, none blocking. All 17 theorems of `Suggested.lean` were checked as typed on boundary instances and against the routes of the README, all 27 sections were read, and every supplier citation, library name and source locator was opened. Two questions on licence go to the human reviewers.

## C01 — The rows of 4.5 are a sum scheme in the sense of `SumScheme` only when the monoid lies in the lowest universe

A reader who wants the filed form of 4.8 (rows, any commutative monoid) from the Lean statements must instantiate `S : SumScheme k A M W` with the rows, and cannot do so for a monoid in a higher universe. In `Suggested.lean` the structure `SumScheme` takes `A : Type*` and has the field `Label : Type` (its elaborated type is `ℕ → (A : Type u_1) → [AddCommMonoid A] → ℕ∞ → Set A → Type (max 1 u_1)`), while `Row k A = (ℕ × Fin k) × A × A` lies in the universe of `A`. So for `A : Type 1` the sentence of 4.6, "the rows of 4.5 with the sum check and t(λ, σ, τ) = τ form a sum scheme for (⊤, A)", has no counterpart for this structure, and the last statement of 4.8 ("With S the rows of 4.5 … the statements hold for every commutative monoid A") is not a case of `BlockSystem.existsUnique_test`. The four theorems of 4.8 are true as typed; the README's "Lean:" sentence of 4.6 names the restriction on the labels but not its consequence for the rows.

The smallest change: give the field its own universe (`Label : Type*` in the structure, which makes the structure universe-polymorphic in the labels; the vertex types of the two fields can stay in `Type`), and check that the four theorems of 4.8 still elaborate. Or keep the file and add to the "Lean:" sentence of 4.6 that the rows are a `SumScheme` for monoids in the lowest universe only.

## C02 — The second Check of 3.5 says that at an even n "no instance has n vertices", and the class F contains the even cycles

Read literally the sentence is about F, which by the hypothesis of 3.5 contains every cycle on n vertices; what has no member with n vertices is the property (i). The conclusion s(n) = 0 and the computation (4 > (2/3)√n fails from n = 36 on) are right. Write "no instance of the property has n vertices", as the fourth Check of the same section does for F when it means F.

## N01 — Layer 4 opens with 4.2 and no sentence says that the number 4.1 is not used.

A reader looks for a missing section; one clause in the layer's opening paragraph ("the number 4.1 is not used; the triangular lemma is cited under Scope and ownership") would settle it and keep a later unit from taking the number.

## N02 — In the Scope bullet on NoPatchRuleByDiagonalizationPartIII the citations "(§1.3)", "(§1.4)", "(§§2.1–2.3)", "(§6.1)", "(§6.2)" carry no roadmap name, and this roadmap has sections 1.3, 1.4 and 2.1–2.3 of its own; likewise "1.1–1.2" in the bullet on ExpanderConstructions.

Writing the name before each (`NoPatchRuleByDiagonalizationPartIII §1.3`, `ExpanderConstructions §§1.1–1.2`) removes the ambiguity. No `*Needs:*` line or Dependencies paragraph is affected.

## N03 — The `version_note` of GoosSuomela2016 in `sources.toml` says the copy was "supplied in answer to this job's references request", and its `resolution` field is a link to a board comment: process words in a file that is ported.

## The pass: Lean declarations

`Suggested.lean` has 44 declarations: 27 definitions and structures with real bodies and 17 theorems with `sorry`. No `set_option`, `lemma`, `#eval`, sorry'd data or Tau Ceti import. No Lean was run in this pass (the brief forbids builds); the elaborated types are those the worker recorded for the head, compared here one by one with the README. No declaration lost a section binder: `[NeZero k]` is on every Layer 4 theorem and test, `[Fintype V]` on 4.5 and 4.8, `[Nonempty X] [Nonempty Y]` on 3.5(i)–(ii), `V : Type` on 4.8.

| declaration | context | instances tried, values computed | result |
| --- | --- | --- | --- |
| `SpanningTreeTest`, `spanningTreeTest_iff` (2.1) | `G.Connected`, `T ≤ G`, `id` injective, any `V` | one vertex, T = ⊥: only (id v, 0), and ⊥ is a tree; K₂ with T = ⊥: d = 0 at both ends forces a = both identifiers, d ≥ 1 needs a T-neighbour, so none accepted and T is no tree; triangle with T a path: 3 labellings; cycle of T: the vertex of largest d has two cycle neighbours with d − 1, against `∃!`; two components (G not connected): two roots accepted, so `hG` is needed | true both ways |
| `IdInstance`, `IdInstance.IsoViews` (1.1, 1.3) | balls for `edist` | two isolated vertices, r = 0: edist = ⊤, ball {u}; path a–b–c at a, r = 1: ball {a, b}, edge bc not compared | as README |
| `IdInstance.IsCycleWithIds`, `IdVerifier`, `IdProperty`, `IdVerifier.HasRadius`, `SoundOnCycles`, `CompleteOnCycles` (1.5, 3.5) | vertex types in `Type` | glued cycle of 3.5: 2n vertices, identifiers ≤ n² ≤ (2n)², so `IsCycleWithIds I (2n)` holds and soundness applies to it | as README |
| `cycle_lowerBound_odd`, `_not_bipartite` (3.5(i), (ii)) | `hodd`, `4r + 3 ≤ n` | blocks: n·⌊n/2⌋ + n·⌈n/2⌉ = n²; recorded vertices 2r + 1 ≤ ⌊n/2⌋ since n ≥ 4r + 3; colours ≤ (2^(β+1) − 1)^(4r+2) < (2^(β+1))^(4r+2); if this is ≤ (2/3)√n a class has > n²/((2/3)√n) = (3/2)n^(3/2) edges, so a four-cycle by 3.4; ball of a₂[t], t ≤ r: a₂[1..t+r] ∪ b₁[1..r−t+1] ⊆ recorded part; a vertex a[t], t > r, is at distance min(t, n − t) > r from b[1]; glued cycle even and bipartite; r = 0, n = 3: triangle and hexagon; even n: `hodd` needed (s = 0, 4 > (2/3)·6 false at n = 36) | true |
| `cycle_lowerBound_uniqueMark` (iii) | `X = Bool` | q = 2 counts the recorded input bits; glued cycle has two marks | true |
| `cycle_lowerBound_spanningTree` (iv) | `Y = Bool` | n-cycle minus the edge a[p]b[q] is a path, a tree; that edge is in no ball of a swapped vertex (they reach a[2r] at most, p ≥ 2r + 1); glued cycle: 2n − 2 selected edges, two paths, not a tree | true |
| `symmetry_lowerBound` (3.6) | inputs in `Unit`; soundness on finite connected asymmetric instances | n = 3k; the centre of the path is the only balanced bridge (k even) or balanced cut vertex (k odd), so an automorphism fixes the path as a set; identity on it forces identity on both copies, reversal gives G₁ ≅ G₂; classes: ≥ 2^(k(k−1)/2)/k!, half asymmetric for large k (supplier §9.2), half of those connected (complement); window of 2r + 1 path vertices carries ≤ (2r + 1)(9εk² + 1) bits against log of order k²/2 | true; ε depends on r, as stated |
| `PortMap`, `PortMap.graph`, `PortMap.env`, `Env`, `Env.map`, `PortMap.IsConnectedPartition` (1.2, 1.3) | any `V` | loop flip(v, 0) = (v, 1): no edge (`fromRel` needs u ≠ w), peers v, back ports 1, 0; two parallel darts: one edge; k = 4, L = 2: 2·8⁴ = 8192 environments; empty map: preconnected | as README |
| `ParentTest`, `parentTest_depth`, `parentTest_unique`, `exists_parentTest_iff` (4.3) | `[NeZero k]`, any `V`, any roots | one vertex, k stubs, root: (0, 0) valid, infimum 0; ray without root: (P3) gives an infinite descent of depths, none valid, and the right side fails; triangle r, a, b with δ = (0, 1, 2): fails (P1) at b; 4-cycle: least-port clause picks one of two; π at a stub or loop gives δ = δ + 1, impossible; V empty: both sides hold | true |
| `Row`, `Sends`, `read`, `RowCheck`, `SumCheck`, `NameCheck`, `sumCheck_sound`, `existsUnique_sumCheck`, `nameCheck_sound`, `existsUnique_nameCheck` (4.5) | `[Fintype V]`, `∃!` root | path u–r–v: σ = (1, 3, 1), τ = (1, 0, 2); parallel edges: the child sends through one dart only; ([3], max): closed form needs no cancellation; counts: Mk(MB + 1)² ≤ k(M + B + 2)⁵, kM²(M + 1) ≤ k(M + 2)⁵; V empty excluded by `∃!` | true |
| `SumScheme` (4.6) | `A : Type*`, `Label : Type` | M = 1, weight B + 1: σ > MB, (S) vacuous; M = 0: no map; rows for `A : Type 1` are not labels | C01 |
| `maskEnv` (4.7) | — | p constant: the environment; p injective: loops kept, other ports stubs | as README |
| `BlockSystem`, `BlockSystem.IsSolution`, `BlockSystem.Test`, `existsUnique_blockSum`, `blockSum_total`, `BlockSystem.headers_of_test`, `BlockSystem.existsUnique_test` (4.8) | `V : Type`, `[Fintype V]`, led and injective names | V empty: empty labelling, any solution serves; singleton blocks: rows ((0, 0), w, w); absent block: z = 0 for every Hd, so χ(i, Hd₀(i), 0) carries over; parity system with blocks of sizes 1 and 2: unique solution (1, 0, 0, …); `blockSum_total` and `headers_of_test` carry neither `hM` nor weights in W, as the README says | true |

Padding: none found. No declaration follows from the library in one step, restates a definition or mirrors a Check; `Env.map` is used by `RowCheck` and `BlockSystem.Test`.

Headline theorems of the README (its Summary): the spanning-tree scheme (2.1), the lower bounds for four properties of cycles (3.5) and for symmetry (3.6), parent labels (4.3), sum and name schemes with exactly one accepted labelling (4.5), block systems at radius one (4.8). Each is stated; the module docstring says that none is left unstated. The working forms of 3.5 and 3.6 imply the forms with s(n) by completeness and are not stand-ins.

## The pass: README targets

| section | instances tried, values computed | result |
| --- | --- | --- |
| 1.1 | cycle ports 0, 1 for m = 3; K₂ with identifiers 3, 8 | holds |
| 1.2 | from port numberings: involution since flip(u, port_u(v)) = (v, port_v(u)); converse fails with parallel darts (degree 1, two non-stub ports); empty map | holds |
| 1.3 | radius r′ ≤ r: distances from v inside B(v, r) are those of G; L(Lk)^k | holds |
| 1.4 | 2m-cycle over m-cycle; P₃ → K₂ is no covering; stubs i ≥ deg on both sides | holds |
| 1.5 | accept-all scheme: s = 0, largest size would be ⊤; three strings: one of length ≥ 1 | holds |
| 1.6 | (b) on K₂ with 3, 8: three labellings as stated; a proof-labelling verifier is a star verifier since isomorphic stars have isomorphic proof-labelling stars | holds |
| 1.7 | triangle and 6-cycle, one mark pulled back to two opposite marks | holds |
| 1.8 | triangle: no 2-colouring; hexagon: two | holds |
| 2.2 | pointer cycle: vertex of largest d owns both cycle edges; triangle without condition 1 accepted with two marks | holds |
| 2.3 | ray: constants solve for w = 0; (1, 2, 4) ↦ (7, 2, 4); well-foundedness of "a = par(b)" equals termination of the walk | holds |
| 2.4 | c = (4, 2, 1, 1), ν = (0, 1, 3, 2); sibling count gives ν(b) = 2 = ν(a′); s = 0 gives (0, 1, 1) | holds |
| 2.5 | pre(u₁) = pre(v) + 1, pre(u_(j+1)) = post(u_j) + 1, post(u_m) + 1 = post(v) from the formulas; times (0, 3), (1, 2); (0, 5), (1, 4), (2, 3); (0, 5), (1, 2), (3, 4) | holds |
| 2.6 | path: σ = (1, 3, 1), ν = (1, 0, 2); triangle 3 odd, 4-cycle 4; k = 0 has no label, k = 1 label (0, 0, 1, 0) | holds |
| 3.1 | 383,985 = 265 · 1449 (5 + 20 + 240 instances, 1449 nonempty descriptions on subsets of [5]); path 1–2 with D = path ⊔ {7} | holds |
| 3.2 | triangle: back port at port 0 is 1; alternating 6-cycle: 0; 4-cycle with ports (0, 0), (1, 1) in P, cyclic numbering not | holds |
| 3.3 | indices i ≡ 2 (mod 3) in [2, n − 1]: ⌊n/3⌋; cycle on v_(i+1..j) has j − i ≥ 3 vertices; ports at the new edge 0 and 1 as before; log₂(√⌊n/3⌋ + 1) − 1 ≥ ½ log₂⌊n/3⌋ − 1 | holds |
| 3.4 | e² − ne − n²(n − 1) ≤ 0 gives (n/2)(1 + √(4n − 3)): 1, 3.24, 6, 9.21 against 1, 3, 6, 9 | holds |
| 3.5 | Check 1: (2/3)√(2²⁰ + 1) = 682.7, 4⁴ < 682.7 < 4⁵; Check 2 | holds; C02 |
| 3.6 | as in the Lean table | holds |
| 4.2 | two λ₁ and one λ_s: two labellings | holds |
| 4.3 comparison | y(s) = 0, y = δ + 1: (P1) is the inequality at every arrow, (P2) or (P3) the equality; all weights 1, so closed walks are positive | holds |
| 4.4 | path r–a–b: flip(a, 0) = (r, 0), flip(b, 0) = (a, 1); a stub that received would give δ = δ − 1 | holds |
| 4.6, 4.7, 4.8 | as in the Lean table | holds; C01 |
| Summary, Scope, Conventions | 38 connected graphs on four vertices (16 + 15 + 6 + 1), 624 pairs; `Nat.clog 2 1 = 0`; fewer than 2^b strings shorter than b | holds |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ExpanderGraphs §5.1 | on main, "5.1 Coverings" | yes: `IsCovering`, surjective and bijective on neighbourhoods; composition | realised by Tau Ceti `SimpleGraph.Hom.IsCovering`, `.bijOn_neighborSet`, `.comp` (`TauCeti/Combinatorics/SimpleGraph/Covering.lean`) |
| 2.3 | GraphSearchStructure §1.1 | on main, "1.1 Ancestors" | yes: `IsAncestor parent`, closure of "b has parent a" | — |
| 2.5 | GraphSearchStructure §§1.2 and 2.1 | on main | yes: (D1)–(D6) as used; `IsDFSForest.isAncestor_iff` with the two inequalities | — |
| 3.2 | ExpanderGraphs §5.1 | on main | yes | — |
| 3.6 | GraphSymmetryAndCayleyGraphs §9.2 | on main, "9.2 Asymmetry" | yes: `tendsto_card_nontrivialAut_div_card_isoClasses`, the proportion of classes tends to 0 | gives "at least half" for large k |

Cited outside the needs lines and also opened: SpanningTreesAndShortestPaths §§3.4 and 3.6 on main (`IsBellman.isDist` with V finite and positive closed walks; shortest-path trees); ExpanderConstructions §§1.1–1.2 on main; NoPatchRuleByDiagonalizationPartIII §1.1 at its open head (well-founded r on I, nonempty A, exactly one fixed point: the statement the Scope bullet words) and its §§1.2–1.4, 2.1–2.3, 6.1, 6.2 (four ports, labels in [M] × [4]); BooleanCircuitsAndBitArithmetic §3.1 at its open head; ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2 with its clause (c) at their open heads. All are earlier in the merge order or on main. No roadmap but NoPatchRuleByDiagonalizationPartIII mentions proof-labelling schemes, locally checkable proofs or port numberings; it states the four-port forms and names this roadmap for the general theory. Its Lean namespace differs, so no fully qualified name is shared.

Library names at the pins, each opened: `SimpleGraph.fromRel`, `completeBipartiteGraph`, `neighborSet` (`SimpleGraph/Basic.lean`); `induce`, `Iso` (`Maps.lean`); `edist`, `dist`, `dist_eq_zero_of_not_reachable` (`Metric.lean`); `IsTree`, `IsAcyclic`, `isTree_iff_existsUnique_path`, `Connected.exists_isTree_le` (`Acyclic.lean`); `Reachable`, `Preconnected`, `Connected` (`Connectivity/Connected.lean`); `degree`, `LocallyFinite` (`Finite.lean`); `cycleGraph`; `Coloring`, `Colorable`; `IsBipartite` (`Bipartite.lean`); `zarankiewicz` (its file proves no bound for the four-cycle); `Free`; `deleteEdges`; `sq_sum_le_card_mul_sum_sq`; `Function.Involutive`; `Nat.clog`; `Prefunctor.IsCovering`; Tau Ceti `adjCount`, `isSymm_adjCount`.

Dependency check:

    depcheck: 96 roadmaps, 414 edges, 0 problem(s)

Section check:

    sections: 0 finding(s) against 776e4eae2b71 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The pull request changes only the package folder; `additions.json` is empty and the plan declares no gap. No pull-request number, machine path or process narrative in the README or the docstrings.

Source independence: 9 passages compared with 3 sources, none shared (2.1 test and route against Feuilloley2021 lines 323–347; 2.2 and 2.6 against lines 349–361; 3.1 against lines 288–300; 3.3 against the caption at lines 436–442; 1.5 against GoosSuomela2016 lines 159–194; 1.7 and 3.2 against lines 1013–1035; 3.6 against lines 694–726; 2.5 against lines 1063–1067; the route of 2.1(b) uses the argument of the source, a vertex of largest distance on a cycle, in other sentences); largest share GoosSuomela2016, 21 of 43 source mentions on the locator lines; contents compared with GoosSuomela2016: independent (its Sect. 7.1 on port numbers is in Layer 1, its Sect. 5.1 in Layer 2, its Sects. 6 and 7.1 come before its Sects. 5.3–5.4 in Layer 3, and Layer 4 has no counterpart there).

Research link: Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes, the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps. Rests on the README Summary and the three sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

## Verified sound

- Declarations read: 44 (17 theorems, 27 definitions), each against its README statement and its elaborated type. Targets read: 27 sections, with every Check and Example.
- Checks tested: 61 read; 50 recomputed by hand; of the 11 that report a computed family, the counts 624 and 383,985 were reproduced and the families were not rerun.
- Locators verified: 15 in GoosSuomela2016 (Sect. 2, p. 3; Sect. 2.1 and Definition 2.2, pp. 5–6; Sect. 2.2, p. 6; Table 2, p. 5; Sect. 3, p. 7; Sect. 3.1, p. 8; Sect. 5.1, pp. 11–12; Theorem 5.1, p. 12, and Sects. 5.3–5.4, pp. 13–17; Sect. 6 and Theorem 6.1, pp. 17–18; Sect. 7.1 and Theorem 7.1, pp. 25–26; Theorem 7.2, pp. 26–27), printed pages read from the running foot; 6 in Feuilloley2021 (Sect. 2, p. 4; Sect. 3, p. 5; Definitions 2–6, pp. 6–7; Sect. 4.1, pp. 7–8; Sect. 4.2, pp. 8–9; Sect. 4.3 with Figure 4, p. 11); all 70 mentions of declarations of the five files of OAI26lib found in those files.
- Sibling and main citations checked: 16 sections in 9 roadmaps (table and paragraph above).
- The rows `corrected: F01` for the filed §5(c), §7(c) and the Check of §8 agree with the findings of the design rounds they name (k ≥ 1 where a pointer ranges over [k]; the class of the first Check of 3.2 made explicit).
- Filed text: 13 sections compared; departures: none. §10(a) is carried as the citation of NoPatchRuleByDiagonalizationPartIII §1.1, which has the same hypotheses and conclusion; §9(b) "with any inputs" is stated with nonempty input sets, without which the filed inequality fails (X empty, r = 0, n = 37: 4 > 4.055 is false); §11(c) "within distance M − 1" is stated as "distance below M"; §13 is stated for every sum scheme with the filed form for rows beside it (C01 concerns its Lean carrier only); statuses as filed (complete routes, outline for 3.6).

## Not verifiable

- The 11 Checks that report a computation on a random or exhaustive family (among them 540, 480, 320, 720, 504, 168, 1,982 and 103,156 cases) were not rerun; the hand instances beside them were.
- The route of 3.6 is an outline by design; its steps were checked as in the table, the full count of the source's proof was not redone.
- The licence file of the repository openai/math was not opened.

## Source issues

- **Misprint** in Feuilloley2021 at Sect. 4.2, p. 9: the source says the distances in the spanning-tree certificates lie between 1 and n; it should be between 0 and n − 1, the root having distance 0; affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` follows OAI26lib closely: `ParentTest`, `read`, `RowCheck`, `SumCheck`, `NameCheck`, `maskEnv`, `SumScheme`, `BlockSystem.Test` match `Parent.Test`, `read`, `Check`, `CountCheck`, `NameCheck`, `mask`, `SumScheme`, `Block.Test` of openai/math (SeparatorTree.lean, SeparatorSpec.lean, SeparatorBlock.lean) clause by clause, generalised to k ports and a monoid.
- Licence: `sources.toml` records OAI26lib, a company's public repository, with the class author-page; the README states Apache License 2.0; the licence file was not read in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8e2908549951e972f2eb19cf795008781d6b737d", "job": "RT-LocalCertificationOfGraphProperties~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
