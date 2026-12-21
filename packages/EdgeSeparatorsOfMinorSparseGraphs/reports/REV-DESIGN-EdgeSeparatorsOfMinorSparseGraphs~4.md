<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41167#issuecomment-7923366528 -->
Review (codex) of 96c7e71

Verdict: needs_changes

**Source independence:** 20 passages compared with 4 sources (JLS, AST, AKS, OAI26lib), with no non-forced prose copying found; largest share JLS, 11 of 27 source attributions in 34 target Locator paragraphs; contents compared with JLS: independent. JLS has Introduction, Preliminaries, The proofs; this roadmap's ten layers do not reproduce that arrangement. The needed order is forced by 5.1→7.2→7.3, 6.1→6.3→7.3, and 6.2→7.4; merging and division form independent branches. The 20 comparisons comprise the 11 source-backed sampled passages plus 1.2, 4.1, 5.1, 5.2, 5.3, 6.1, 7.3, 7.4 and 8.1. Diestel6Ch7 remains waived and unread.

**Research link:** AST (1990) supplies the excluded-minor vertex separator; Joret–Lochet–Seweryn (2023) derives edge separators via line-graph treewidth and relates them to expansion. Layers 8–9 generalize OpenAI's formal merging and partition results. This rests on AST, JLS Theorems 1–3/Corollary 4, and OAI26lib `Step.progress`/`iterates`, all read here.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI partition development's unrefereed status. The remaining subject is finite graph theory: JLS, Electronic Journal of Combinatorics 30(4) (2023), and AST, Journal of the American Mathematical Society 3(4) (1990), verified in JLS's header and reference [1]. Native graph/permutation APIs provide the starting objects.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The filed division headline has become a Check instead of a target.

   A consumer asking for the theorem as filed cannot identify its acceptance target. The filed text, board issue 40679, §9(a), asks for both edge and vertex division for r ≥ 1 with bound `(2 + 2√2)βn/√r + 2γn/r`. In `packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md`, 10.2(c), line 1051, this is replaced by the stronger constant `2 + √2` and r > 0. Line 1068 mentions the old constant only in a Check; `design/plan.json`, target 10.2, likewise has only the stronger target. No repair records this replacement as a correction of a false filed statement.

   Keep the stronger theorem, and add the filed r ≥ 1 theorem, with its original constant and both vertex and edge conclusions, as an explicit corollary target in 10.2 and the plan. This is a specification issue, not a counterexample to the improvement: the dyadic calculation gives 3.41421356 versus 4.82842712, and for β = 4·5^(3/2) the two coefficients are 152.6882723 and 215.9338255. The latter follows from the former because βn/√r ≥ 0.

2. **F02** (P2) The filed rotation-system interface for loopless multigraphs has been replaced by rotations of the simplification.

   The design loses the data needed to discuss an individual rotation of a multigraph. The filed text, board issue 40679, §3, defines rotations on the edge-end darts of every finite loopless multigraph and defines Γ for each such rotation; §3(d) identifies its zero-genus existence predicate with the componentwise Euler-characteristic notion of planarity. README 3.1, lines 266–277, instead defines rotations only on simple graphs and assigns a multigraph the genus predicate of its simplification. Lines 1135–1138 put the rotation-system comparison outside this roadmap. This change is also explicit in `reports/DESIGN-EdgeSeparatorsOfMinorSparseGraphs.md`, lines 52–55; it is not a recorded correction following a finding.

   The distinction is visible on the two-vertex graph with three parallel edges. Equal cyclic orders at the two ends give V = 2, E = 3, F = 1 and Γ = 1; opposite orders give F = 3 and Γ = 0. Its simplification is K₂, whose only rotation has Γ = 0. Thus the simplification predicate cannot replace the filed per-rotation object, even if the minimum genus can be related to it. Restore the loopless-multigraph rotation interface, retain the simple-graph construction as its specialization, and state the filed zero-genus comparison. Use PlanarMaps' existing map carrier; do not introduce a dependency on SurfaceTopology, which is not an allowed supplier. The original comparison can name SurfaceTopology Layer 10 as a comparison only: at pull request 271, `TauCetiRoadmap/SurfaceTopology/README.md`, lines 1733–1744, its face count includes isolated vertices and its plane-map condition is χ = 2c. A single isolated vertex then has χ = 2, c = 1, Γ = 0 on both sides.

3. **F03** (P2) The filed isoperimetric conclusion loses its degree-only bound and its limit.

   The roadmap no longer states the conclusion that makes the separator estimate usable for a growing family. The filed text, board issue 40679, §6(d), includes both
   `i(G) ≤ 3(t−1)⌊√((t−3)e(G)Δ)+Δ⌋/n ≤ 3(t−1)(Δ√((t−3)n/2)+Δ)/n`
   and convergence to zero for fixed t and Δ as n tends to infinity. README 7.5(e), line 832, and plan target 7.5 stop after the first inequality. Neither the second inequality nor the limiting statement appears elsewhere as a target.

   Append these two conclusions to 7.5(e) and its plan target. The stated route supplies them: e(G) ≤ Δn/2 and floor x ≤ x, followed by `1/√n → 0` and `1/n → 0`. On K₄ with t = 5 and Δ = 3 the complete comparison is `2 ≤ 27 ≤ 27`; with fixed t = 3 and Δ = 2, the last expression is `12/n`, giving 3 at n = 4 and 0.12 at n = 100. All existing hypotheses can stay.

4. **F04** (P2) The strict density consequence filed with the asymptotic minor bound is absent.

   A reader gets non-strict minor-sparsity but loses the separately filed strict edge estimate. The filed text, board issue 40679, §2(b), states that for some t₀ ≥ 3 and t ≥ t₀, every nonempty simple K_t-minor-free graph satisfies `e(G) < ⌈20t√(ln t)⌉ n`. README 2.2, line 228, and plan target 2.2 retain only the minor-sparsity consequence. The route at line 241 explains the contradiction that proves the missing strict inequality, but does not state it as a target.

   Restore that consequence with n ≥ 1 and t₀ ≥ 3, next to the retained multigraph sparsity conclusion. It follows directly from the stated AKS theorem. The arithmetic at t = 3 gives d = 63 and d/(10√ln d) = 3.0951095 ≥ 3; this checks the conversion, not the unknown threshold d₀. For a three-vertex path the two sides of the strict inequality are 2 and 189. Empty graphs must remain excluded from the strict form, since they give 0 < 0.

5. **F05** (P2) The strong-product statement in the filed edge-separator route has been expressly excluded.

   The filed intermediate theorem is replaced by an equivalent form without retaining the stated comparison. The filed text, board issue 40679, §6(a), Route, explicitly states that the line graph embeds in `H ⊠ K_⌊p⌋` with tw(H) ≤ t−2, citing JLS Theorem 2. README 7.3(b), line 775, gives its graph-partition form, while 6.3, line 707, says the strong-product reformulation is not stated and line 1136 excludes strong products. JLS Theorem 2, printed p. 2, and §2, printed p. 4, give exactly the missing comparison.

   Keep the graph-partition route and add the filed product-embedding statement as a corollary target, with p = √((t−3)Δm)+Δ. Only the product with a finite complete graph and the comparison are needed, not a general product theory. For the star K_(1,3), t = 3 and p = 3, the witness is H = K₁: its line graph K₃ embeds in K₁ ⊠ K₃ = K₃, and tw(H) = 0 ≤ 1. This is a missing filed statement, not an objection to the partition proof.

6. **F06** (P2) The design does not retain the filed distinction between complete routes and source proof outlines.

   An implementer cannot recover which proofs were filed as outlines. The filed text, board issue 40679, Conventions and §§2(b), 6(a), assigns T2 to the AKS theorem and the JLS edge-separator theorem, and T1 to the remaining statements, including the AKS consequence. README 2.2 and 7.4 and their plan records carry no corresponding distinction. Moreover `reports/DESIGN-EdgeSeparatorsOfMinorSparseGraphs.md`, line 63, expressly says “Both T2 headlines became T1, with written routes.” None of the subsequent repairs records a finding correcting those filed statuses.

   Retain the additional proof material, but restore the filed status information: the AKS and JLS source routes are outlines, while the other routes have the filed T1 status. The codes need not clutter every theorem; a precise statement of this distinction suffices. Writing more proof detail is useful, but does not authorize changing the specification's statuses.

**Summary.** The previous blocking finding is repaired, and the sampled mathematics, including the new map surgery and the strengthened division estimate, survives the checks below. Six findings concern fidelity to the filed specification: a replaced division headline, a narrowed rotation-system interface, omitted density and isoperimetric conclusions, an omitted product statement, and changed proof statuses. There are two small corrections and no format notes. The dependency and section checks pass.

## C01 — The opening omits the filed programme's end goals.

The Summary describes the graph theory but not why this supplier was filed. Board issue 40679, “Why it matters for the library”, names the planned NoPatchRuleByDiagonalization programme and its conditional arithmetic goals: Frobenius-fixed divisor classes on surfaces over finite fields, and the rank, leading-coefficient and finiteness statements for abelian varieties over function fields, with the named downstream roadmaps. README lines 3–19 omit that information, and lines 1099–1103 name only immediate planned consumers. Add a short opening statement of those filed end goals and chain, preserving the qualification “given named inputs”; do not present them as consequences already proved by the separator theorem.

## C02 — The grouping route in 4.2(c) needs its exhaustion case.

At README line 483, “Otherwise add flaps until their total reaches W/3” omits what happens when the weight outside X is below W/3. For one vertex of weight 1 and X = V(G), there are no flaps: their total is 0 < 1/3, although the theorem is true with A = B = X. Add “or all flaps have been used”; in that case put all flaps on one side and none on the other. The filed text's §4(c) route already includes this branch. No theorem changes.

## Verified sound

The review read all 34 target sections and their plan records. Unchanged material was checked against the previous review's computed rows; sections without such rows were reviewed afresh, as were all 15 seeded targets and every changed mathematical passage. No new counterexample to the stated headline inequalities was found. All six findings above concern departures from the filed specification, rather than a failure of the stronger mathematics.

**Previous finding and repairs.** Quotations below are from the present design, not instructions from an earlier review.

| earlier remark | status | present passage and verification |
|---|---|---|
| F01, exact size asserted for every star separator | repaired | 7.4, line 822: “every balanced edge separator has at least ⌈101/2⌉ = 51 edges”. Deleting 50, 51, 100 edges leaves centre components of 51, 50, 1 vertices, against 50.5. |
| C01, home of the map surgery | settled, remains here | 3.5, line 384: “This section belongs with PlanarMaps Layer 1”. It is stated in full and locally cited; no missing supplier is presumed. The repair's staging reason does not make the mathematics unusable. |
| C02, edgeless case of 7.4 | repaired | Line 807: “If m = 0, F = ∅ works”. Its components are singletons of weight ≤ W/2; the separator size is 0. For m ≥ 1, Δ ≥ 1. |
| C03, reason for t₀ | repaired | Line 250: “The restriction t ≥ t₀ comes from [AKS] Theorem 1, which holds only for d ≥ d₀.” AKS Theorem 1, printed p. 1, has exactly this threshold. |
| C04, manifest pointers | repaired for the README | OAI26lib now lists `decay`; AST's cited-for list no longer assigns 10.1 or 10.3 to its Proposition 4.1. All five works retain their existing keys. |
| C05, consumers' existence | repaired | Line 1103: “All three are planned roadmaps”. This makes no claim that their folders already exist. |
| N01, AST page positions | repaired | AST is cited by theorem/section; its References entry says the copy has no printed page numbers. |
| N02, JLS models across a page break | repaired | 1.2 cites “pp. 3–4”; the definition begins on printed p. 3 and ends on p. 4. |
| N03, reading order in Layer 3 | repaired | Line 262: “Section 3.5 is read first”. Its dependencies do not return to 3.1 or 3.3. |
| N04, h used twice | repaired | 4.3 and 7.5 use i(G) for expansion and h for the excluded order. |

The repair's additional weight qualifications are correct. K₄ has least balanced edge-cut sizes 4 for weights (1,1,1,1) and 5 for (1,1,1,0), checked over all 64 edge subsets. The star Check in 7.1 now specifies the uniform weight. The lower-bound pattern also holds in 4.3, 5.3 and 6.2. The earlier repaired empty-family forest case remains `0 ≤ 0`, and the one-vertex tree still has width 0.

**Seeded source sample.** “Written here” means that the displayed derivation, rather than a supposed published theorem, was checked. The source keys keep the manifest's identities.

| target | source passage read | result |
|---|---|---|
| 1.1 | OAI26lib, SeparatorSpec.lean, `Map.arcs`, `Map.Sparse` (lines 38–48) | Source counts ordered adjacent pairs, hence factor 200 becomes c = 100. Its k is natural; the design's real c,k and occupied-label form are explicit generalizations. |
| 2.2 | AKS Theorem 1, printed p. 1; Lemma 2, pp. 1–2; proof, pp. 2–3 | Thresholds, constants 1/10 and 3.1, six components, and at most N vertices agree. The missing filed strict consequence is R04. |
| 3.2 | Written here; PlanarMaps §1.1 face-degree sum, §1.2 Euler characteristic | No external theorem is falsely claimed. Degree-2 faces occur only on single-edge components; the n ≥ 3 restriction is necessary. |
| 3.5 | Written here; PlanarMaps §§1.1–1.2; pinned transposition identities | Face composition and δ corrections agree; 1,105 exhaustive non-loop cases pass. |
| 4.2 | AST §1 after Theorem 1.2; JLS introduction, printed p. 1 | Separation balance is 2W/3; vertex/edge passages are local derivations. C02 records the omitted exhaustion branch. |
| 4.3 | JLS introduction, printed p. 1; Corollary 4 proof, p. 3 | Star bound and n/3 ≤ size ≤ n/2 grouping support the claimed constants. |
| 6.2 | JLS proof of Theorem 1, printed p. 8 | Source anchors original vertices to bags of the line graph. Arbitrary anchor maps and ordinary balanced bags are correct generalizations via a weighted tree centroid. |
| 6.3 | JLS §2, printed p. 4, graph-partitions and Fact 5 | Parts must be nonempty; extra host edges and rooted cliques agree. Blow-up, gluing and adding a nonempty part follow as stated. |
| 7.2 | JLS Lemma 7 and proof, printed p. 5 | Design correctly replaces the erroneous exact-edge tree assertion by a connected edge set and a spanning tree. Isolated vertices and 0 < r < 1 for k ≥ 2 are handled explicitly. |
| 8.2 | OAI26lib, SeparatorProgress.lean, `Step.led`, `Step.load_le`, `Step.cross_le` (lines 109, 235, 312) | Source constant 1025 is C+1 at C=1024. Its cut counts darts; the design's undirected cut inequality is stronger and locally proved. |
| 9.1 | OAI26lib, SeparatorProgress.lean, `decay`, `iterates` (lines 363–435) | Source uses 4096b rounds and degree 4; general geometric recurrence and denominator C−2c are supplied locally. |
| 9.2 | Same `iterates`; SeparatorSpec.lean, `Cut` (lines 74–78) | Source includes connected parts, leaders, sizes and a uniform-in-k cut bound. Design promises the relevant partition conclusion, with its own constants. |
| 9.3 | Written here from 2.1, 3.4, 9.2 | Substitution k=0 or k=2g is valid. The filed n+2gK also follows from the explicitly retained weaker conclusion of 9.2. |
| 10.1 | Written here; pinned `Real.sum_sqrt_mul_sqrt_le` | Laminar mass bands are disjoint; Cauchy–Schwarz and both geometric sums give the stated constants. |
| 10.2 | Written here; AST Proposition 4.1 | AST has normalized weights, 0<ε≤1 and an O-bound, not the design's explicit coefficient. The design identifies it as comparison only and gives its own proof. R01 concerns retention of the filed target. |

Also opened: JLS Theorems 1–3 and their proofs, Fact 5, Lemma 8; AST Proposition 1.3, Theorem 1.5 and its proof, and Theorems 1.1 and 1.4; OAI26lib SeparatorDecision.lean `Before`, `Rule`, `Rule.step` (lines 135, 152, 214), and DiskSpec.lean `SparseGenus` (lines 28–30). The three OAI files previously unreadable were fetched legally through the sources service and read this round. The existing manifest entry was preserved.

**Adversarial table.** These are computed witnesses for the sample, headline targets, repairs and findings; they are not claims of formal proofs by finite testing.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1, quotient versus multiplicity | two vertices, five parallel edges and one loop | quotient e=1 ≤ (1/2)·2=1; multiplicity would give 5>1; empty family 0≤0 | correct | none |
| 1.1, occupied labels and subfamilies | K₄ with 6 labels; K₅ plus 100 isolated vertices | 6>4 on occupied labels; 6≤6 on all labels but occupied subset still fails; 10>5 versus covering-family s≥101 | correct | none |
| 1.2, minor form | C₅ with branches {1},{2},{3,4,5}; K₄ versus K₅ | quotient K₃: e=3≤3; 5 nonempty disjoint branches cannot fit into 4 vertices | correct | none |
| 1.3, union and apex | two K₄; wheel on 6 vertices | 12≤8+4=12, but 12>8+2; wheel e=10≤12 and 10>6 | correct; shared edge identities need the repaired disjointness hypothesis | none |
| 1.4, complete and empty cases | K₁, K₅, K₆; empty forest | thresholds c≥0, c≥2, c≥2.5; empty quotient 0≤0 rather than 0<0 | correct | none |
| 2.1, Mader induction | t=3; step with density coefficient d | a forest has e≤n−1<n; e=dn and e−1−τ<d(n−1) imply τ>d−1, hence τ≥d | correct | none |
| 2.2, inversion of density threshold | t=3,4,5,10,100,100000 | d=63,95,127,304,4292,6786141; ratios=3.0951,4.4518,5.7702,12.7142,148.4019,171101.2146, all ≥t; d≤t⁴ | correct conversion; t≥t₀ still needed | R04 retains strict consequence |
| 3.1, isolated vertices | edgeless n=0,1,2 | (c,e,F)=(n,0,n), 2Γ=2n−n−n=0; omitting isolated faces gives 2Γ=n | correct simple-graph definition | none |
| 3.1 versus filed §3 | three parallel edges, equal/opposite endpoint orders; K₂ | (V,E,F,Γ)=(2,3,1,1)/(2,3,3,0); simplification (2,1,1,0) | per-rotation data lost | R02 |
| 3.2, Euler and triangle-free bounds | K₄, K₅, K₃,₃, K₂; three isolated vertices | 6=6; 10>9; 9≤12 but 9>8; 1>0 (n≥3 needed); 0≤9 | correct | none |
| 3.4, excluded orders | g=0,1,2 | h=5,8,9; (h−3)(h−4)=2,20,30 > 0,12,24; K₇ at g=1 gives 21=21 | correct | none |
| 3.5, face and genus changes | single edge; planar triangle; toroidal three-edge dipole | faces 1→0/0; 2→1/2; 1→2/1 for deletion/contraction; genera 0→0/0, 0→0/0, 1→0/1 | correct | none |
| 3.5, disconnected output and loop control | middle edge of P₄; single loop | (F,χ,c)=(1,2,1)→(2,4,2), γ=0→0; loop deletion F=0 while excluded formula predicts 1 | non-loop hypothesis necessary | none |
| 3.5, exhaustive permutation test | all rotations on 2m darts, α=(01)(23)…; m≤3 | 1,105 non-loop cases, 72 genus drops, 0 failures of face permutations/counts or genus inequalities | confirms the convention independently | none |
| 4.1–4.2, weights and exhaustion | K₂ weights (1,0); K₁ weight 1, X=V | delete heavy vertex: flap 0≤1/2; delete light vertex: 1>1/2; no edge separator; no remaining flaps: total 0<1/3 | theorem true; grouping route needs exhausted case | C02 |
| 4.2, half versus two-thirds | uniform K₃, X={a} | remaining component 2≤2W/3=2 but 2>W/2=1.5 | correct distinction | none |
| 4.3, stars and expansion | stars on 2,3,4,5,6 vertices; K₄ | least edge cuts 1,2,2,3,3=ceil(n/2); i(K₁,₃)=1≤1.5; i(K₄)=2≤3 | correct | none |
| 5.2–5.3, havens and separators | edgeless graph; h=1; uniform K₃ | β(∅)={u} cannot contain a {u}-flap; no K₁ minor forces n=0 and separator size 0; K₃ needs 2≤4^(3/2)√3=13.8564 vertices | correct | none |
| 6.1–6.2, bags | K₁, P₃, K₄ | tw=0,1,3; bag bounds 1,2,4; centroid separators 1,1; K₄ uniform least separator 2≤4 | correct | none |
| 6.3, graph-partitions | empty graph; one-part K₄; empty added part | empty host with one empty tree bag: 0≤1·0; K₄ blow-up 4≤(0+1)·4; empty new part has size 0≤1 but violates nonemptiness | correct | none |
| 7.2, edge connecting lemma | isolated common vertex; P₃ with its ends, k=2, r=1 | common U size 1≤2; P₃ needs 2 edges>1, but F of size 1≤(2−1)·2/1=2 separates the ends | correct | none |
| 7.3, line-graph partition and filed product | star K₁,₃, t=3, Δ=m=3 | p=3; L(G)=K₃; one part of size 3; bag bound (3−1)·3=6≥3; K₁⊠K₃ has 3 vertices and 3 edges | partition correct; product target omitted | R05 |
| 7.1 and 7.4, star repair | K₁,₁₀₀, uniform, remove j=50,51,100 | centre size 51>50.5, 50≤50.5, 1≤50.5; minimum 51; JLS bound 200≥51, wrong radical placement 20<51 | repaired | none |
| 7.4, edgeless case | m=0, Δ=0; zero weight on K₁ | F empty, size 0≤0, component weights 0≤0; positive weight on K₁ violates admissibility | repaired route covers degeneracy | none |
| 7.5, weights and missing expansion tail | K₄, g=0, Δ=3; t=5 | least cuts 4 and 5 for uniform and (1,1,1,0); bound 44; i=2≤27≤27 | repaired weights correct; filed tail absent | R03 |
| 8.1–8.2, merge | singleton P₃, Q=1; C=4 and C=2 | loads (2,3,2), total 7=2·2+3; C=4 merged load 3≤7≤15, cut identity 0+2=2; C=2 no merge, cut 2+0=2 | correct | none |
| 8.3, progress | same P₃, c=1,k=0,M=3,C=2 | x=y=x_c=2; Cx_c=4≤7; C²y=8≤(4−2+2)·2+3=11 | correct | none |
| 9.1, recurrence endpoints | C=1,c=0; C=4,c=1; source constants | λ=0, 7/8, 1−824/2²⁰; source λ^4096=0.03995444<1/16; C=1,c=0 forces an edgeless sparse graph | denominator positive; 0⁰ at R=0 is 1 | none |
| 9.2, constants and uniform k | c=3,Δ=4,a=10; Δ=0; c=200 | b=6,R=144,K=13^144·41; Δ=0 gives b=R=0,K=1 and 0≤n+Kk/2; (1−1/1600)^1600=0.36776445<1/2 | correct; rounds chosen independently of k | none |
| 9.3, instances | genus g, k=2g; K₆ | Kk/2=gK; retained weaker 9.2 bound Kk=2gK; K₆ density 15/6=2.5, versus c=16 from no K₇ | correct | none |
| 10.1, laminar family | uniform dyadic blocks, J=0,1,2,3, a=1 | counts 0,1,3,7≤2,4,8,16; sums 0,1.4142,4.8284,12.4853≤3.4142,6.8284,13.6569,27.3137 | correct | none |
| 10.2(b), heavy vertex | component weights (6,2,2), global threshold 6 | modified weights (4,2,2), total 8, max=4; component containing heavy vertex has original weight 6, others ≤4<5 | admissible reweighting gives required stopping rule | none |
| 10.2, zero and large thresholds | W=0; r≥n; planar Δ=4 coefficients | delete 0; delete 0; improved 152.68827 versus filed 215.93383 | stronger theorem true; filed target relegated to Check | R01 |
| filed proof statuses | AKS and JLS targets | filed T2 count 2; explicit T2 distinctions in present README/plan 0; design report upgrades 2 to T1 | specification mismatch | R06 |

The unchanged 3.1 and 3.3 large rotation distributions are supported by the previous review's computed tables, not merely its summary: K₄ has counts 2/14, K₃,₃ has 0/40/24, K₅ has 0/462/4974/2340, and K₅ minus two disjoint edges has 2/58/36. This round independently recomputed the entire non-loop surgery test on at most six darts, rather than repeating the previous random experiment.

**Pinned library and duplication audit.** The pins match the plan: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following declarations and their signatures/bodies were opened; paths are relative to their library repositories.

| library file and lines | declarations and decisive content |
|---|---|
| Mathlib/Combinatorics/Graph/Simple.lean:101,120,133 | `Graph.toSimpleGraph`, `Graph.ofSimpleGraph`, `Graph.toSimpleGraphOfSimpleGraphIso`; simplification removes loops and forgets parallel identities, with adjacency `u ≠ v ∧ G.Adj u v`. |
| Mathlib/Combinatorics/Graph/Delete.lean:99,154,176 | `Graph.deleteEdges`, `Graph.induce`, `Graph.deleteVerts`; edge deletion preserves vertices; induced vertex sets need the README's subset hypothesis. |
| Mathlib/Combinatorics/Graph/Basic.lean:455; Graph/Connected/EdgeCut.lean:35 | `Graph.Compatible.of_disjoint_edgeSet`, `Graph.edgeCut`; a cut requires opposite sides and therefore excludes loops. |
| Mathlib/Combinatorics/SimpleGraph/Dart.lean:31; GroupTheory/Perm/Cycle/Basic.lean:54 | `SimpleGraph.Dart`, `Equiv.Perm.SameCycle`; simple darts are adjacent ordered endpoint pairs, not multigraph edge-end data. |
| Mathlib/Combinatorics/SimpleGraph/Acyclic.lean:56,501,506 | `SimpleGraph.IsTree`, `IsAcyclic.ncard_edgeSet_add_one_le_card`, `exists_isCycle_of_card_le`; tree includes connectedness, and the edge-count lemma requires Nonempty. |
| Mathlib/Combinatorics/SimpleGraph/Metric.lean:54,86,115; CycleGraph.lean:33; LineGraph.lean:37; Basic.lean:325 | `edist`, `edist_eq_top_of_not_reachable`, `exists_walk_of_edist_eq_coe`, `cycleGraph`, `lineGraph`, `completeGraph`; unreachable distance is ∞. |
| Mathlib/Probability/UniformOn.lean:60; Independence/Basic.lean:893; Moments/SubGaussian.lean:771,850 | `ProbabilityTheory.uniformOn`, `iIndepFun_pi`, `measure_sum_ge_le_of_iIndepFun`, `hasSubgaussianMGF_of_mem_Icc`; finite uniform products supply independence and integrability; lower tails follow by negating centered variables. |
| Mathlib/MeasureTheory/Integral/Bochner/Basic.lean:1183; OuterMeasure/Basic.lean:78 | `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`, `measure_biUnion_finset_le`; the finite probability application meets the nonnegative/integrable hypotheses. |
| Mathlib/Analysis/Complex/Exponential.lean:667; ExponentialBounds.lean:71; Analysis/Real/Sqrt.lean:505 | `Real.one_sub_le_exp_neg`, `Real.exp_neg_one_lt_half`, `Real.sum_sqrt_mul_sqrt_le`; the last requires both summands nonnegative. |
| TauCeti/Combinatorics/Graph/Union.lean:39; Isomorphism/Basic.lean:45; Mathlib/Combinatorics/SimpleGraph/Dart.lean:96 | `Graph.Compatible.union`, `Graph.Iso`, `SimpleGraph.Dart.symm`; union uses compatibility, isomorphisms preserve actual vertex and edge identities, and dart reversal swaps endpoints. |
| TauCeti/Combinatorics/Graph/Connectivity/Component.lean:98,464,542 | `Graph.Connected`, `connected_iff_toSimpleGraph_connected`, `componentCount`; connectedness includes a nonempty actual vertex set. |
| TauCeti/Combinatorics/Graph/Connectivity/Walk/OfSimpleGraph.lean:462; Graph/Delete.lean:148; Graph/Incidence/Basic.lean:81 | `Graph.toSimpleGraph_reachable_iff`, `toSimpleGraphDeleteVertsIso`, `nonloopIncidenceCount`; the latter is the cardinality of incidence edges minus loop edges. |
| TauCeti/Combinatorics/SimpleGraph/Isoperimetric.lean:225,244 | `SimpleGraph.isoperimetricConstant`, `isoperimetricConstant_le`; infimum over nonempty S with 2 size(S)≤n, junk value 0 for n≤1. |
| TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean:120; SwapFactors.lean:306,332,371 | `TauCeti.orbitCount` and the three cited swap identities; splitting needs distinct points, supplied by the fixed-point-free edge involution. |
| TauCeti/Combinatorics/PermutationTriple/EulerCharacteristic.lean:112,137,169 | `even_eulerChar`, `eulerChar_le_two_mul_card_monodromyOrbits`, `genus`; total genus uses c−χ/2, not the connected/truncated `(2−χ)/2`. |

Searches by object found no balanced-separator, minor-sparsity or graph-treewidth implementation at the pins. Tau Ceti's `BipartiteRibbonGraph` in `Combinatorics/RibbonGraph/Basic.lean:51` has two vertex colours, surjective endpoint maps and no isolated vertices; its `genus` in `Genus.lean:41` is the connected/truncated invariant. It does not duplicate the general map surgery or the graph rotation interface here. `TauCetiRoadmap/LaplacianSpectraAndSpanningTrees/Suggested.lean:739` defines the existing roadmap's `MinorModel` fields exactly as the acceptance-file plan says; a minimal local signature adapter is distinguished from re-owning its theory.

There is no second copy of this roadmap on main. The open-head audit found no dropped supplier id, conflicting revision of this roadmap, or second owner of balanced separators, graph-partitions or merging progress. Scope and ownership were read on main and, where applicable, at pull requests 271, 7215, 5447 and 3515. PerfectAndChordalGraphs excludes tree decompositions/treewidth at its open head, `TauCetiRoadmap/PerfectAndChordalGraphs/README.md:510`; GraphConnectivityAndFlows excludes them on main at line 2190. SurfaceTopology's multigraph rotations are relevant to R02, but its planarity interface is not a permitted incoming dependency.

Overlap check: read SurfaceTopology, PerfectAndChordalGraphs, LaplacianSpectraAndSpanningTrees, SpanningTreesAndShortestPaths, NowhereZeroFlowsAndCycleDoubleCovers, GraphConnectivityAndFlows, UniformInfinitePlanarTriangulation and StrongPerfectGraphTheorem; minors → LaplacianSpectraAndSpanningTrees §11.3; multigraph connectivity/cuts → GraphConnectivityAndFlows §§1.1–1.2; finite map carrier and planar root surgery → PlanarMaps §§1.1–1.2, §3.5; locally finite submaps → UniformInfinitePlanarTriangulation §1.1; multigraph rotation/plane-map comparison → SurfaceTopology Layers 5/10 (comparison only, R02); the present design's balanced separators, treewidth and general non-loop surgery have no second owner in these texts.

**Supplier resolution.** All direct section-level citations were resolved again on main; open revisions were inspected for drift, not imported as suppliers. Main locators: GraphConnectivityAndFlows §§1.1–1.2 at lines 241 and 342; LaplacianSpectraAndSpanningTrees §11.3 at line 976; PlanarMaps §§1.1–1.2 at lines 202 and 270 and §3.5 at line 1064; ExpanderGraphs §1.1 at line 120.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphConnectivityAndFlows §1.1 | yes, main | yes | connected sets, simplification and graph isomorphisms |
| 1.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | branch sets, subgraphs and transitivity |
| 1.3 | GraphConnectivityAndFlows §1.1 | yes, main | yes | compatible graph union |
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | K₃ minor iff cycle |
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | minors and complete-minor extension |
| 3.1 | PlanarMaps §1.1 | yes, main | yes | finite dart map, face permutation and cells |
| 3.1 | PlanarMaps §1.2 | yes, main | yes | connected genus and triple comparison |
| 3.2 | PlanarMaps §1.1 | yes, main | yes | face-degree sum |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | minors by the three elementary steps |
| 3.5 | PlanarMaps §1.1 | yes, main | yes | carrier, cells, φ=σα |
| 3.5 | PlanarMaps §1.2 | yes, main | yes | Euler characteristic, connectedness and χ≤2c |
| 3.5 comparison | PlanarMaps §3.5 | yes, main | yes | next surviving dart is the first-return rotation |
| 4.1 | GraphConnectivityAndFlows §1.1 | yes, main | yes | components and simplification/deletion bridge |
| 4.1 | GraphConnectivityAndFlows §1.2 | yes, main | yes | edge deletion and cuts |
| 4.3 | ExpanderGraphs §1.1 | yes, main | yes | expansion constant and admissible-set bound |
| 5.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | an H on h vertices is a minor of K_h |
| 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | induced-subgraph and minor closure |

Conventions, layer dependency summaries and supplier-contract rows use these same resolved objects. There are no supplier additions, gap tokens or upward supplies. Section 3.5's local placement remains the settled resolution of the earlier missing-supplier finding.

Dependency-check output:

```text
candidate: EdgeSeparatorsOfMinorSparseGraphs is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 67 roadmaps, 239 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Headline signatures and padding.** The README's headlines are Mader's sparse-minor bound (2.1), genus sparsity and excluded orders (3.4), AST vertex separators (5.3), the degree-multiplied edge bound (7.1), JLS edge separators (7.4), the partition theorem (9.2), and division (10.2). Conventions also schedules the minor-form equivalence (1.2). There is no Suggested.lean at this design stage: no padding declarations, sorry'd data, import failures or set_option exist to test. Elaboration and `#check @name`: **not available (this lane does not elaborate)**. No Lean process was run. The planned simple predicates and minor-model adapter can express the existing headlines at the pins; R02 and R05 concern additional filed mathematical targets, not a demand to invent heavy Lean carriers.

Downstream use: JLS edge separator (title and 7.4), 6 clauses: finite simple graph → Mathlib SimpleGraph and Conventions; excluded K_t with t≥3 → LaplacianSpectraAndSpanningTrees §11.3; m and degree bound Δ → Conventions; admissible weight → 4.1; balanced edge cut → 4.1; size bound → 7.3 and 7.4.

Downstream use: uniform-in-k partition theorem (Summary and planned Part III), 6 clauses: finite multigraph/non-loop degree → Graph and Tau Ceti nonloopIncidenceCount; explicit c,a,Δ,b,R,K → 9.2; connected parts → 8.2 and 9.1; size bound → 9.1; minor-sparsity for every admissible k → 1.1 and 9.1; one partition with a·e(P)≤n+Kk/2 and hence ≤n+Kk → 9.2, with rounds independent of k by 8.1.

Downstream use: genus-sparsity comparison for the planned Part II, 5 clauses: occupied-label sparsity → 1.1; equivalence with minors → 1.2; genus of a simple rotation → 3.1 on PlanarMaps; (3,2g)-sparsity → 3.2–3.5; filed rotation of a loopless multigraph and its zero-genus comparison → missing as an interface, R02. Simplifying first does not supply that last clause.

**Filed-text comparison.** Nine numbered sections of the filed text of board issue 40679 were compared, including their hypotheses, constants, routes and source attributions. No earlier repair contains a `corrected:` row authorizing the departures below. The prior compatibility and small-graph repairs fix actual mathematical mistakes and have not been undone.

| filed section | design destination | comparison |
|---|---|---|
| §1 | 1.1–1.4 | reworded; connected-family and labelled forms carry the partition criterion, minors, monotonicity, unions, apex and examples; real-parameter extension is additional |
| §2 | 2.1–2.2 | reworded except strict density consequence absent (R04); AKS outline status not retained (R06) |
| §3 | 3.1–3.5 | simple-graph edge bounds, minors and sparsity carried; general map surgery local; loopless-multigraph rotation interface and zero-genus comparison not carried (R02) |
| §4 | 4.1–4.3 | reworded; both separator conversions, separation balance, stars and expansion bound carried; minor proof omission C02 |
| §5 | 5.1–5.3 | reworded; finite multigraph extension via simplification; connected sets realize the tree branch sets; stated AST theorems and their sources retained |
| §6 | 6.1–6.3, 7.1–7.5 | separators and genus cases carried; min of the two bounds follows by selecting the smaller available cut; product statement absent (R05), expansion tail absent (R03), JLS outline status lost (R06) |
| §7 | 8.1–8.3 | reworded/generalized to labelled partitions; restricting to occupied labels gives the filed partition statements and all six assertions |
| §8 | 9.1–9.3 | reworded; original n+Kk is explicitly retained in 9.2 alongside n+Kk/2; its k=2g instance carries the filed n+2gK bound; all constants and uniformity are retained |
| §9 | 10.1–10.3 | replaced by stronger size theorem; old coefficient mentioned only as a Check (R01); instances remain available |

The filed statuses of the other sections remain part of the restoration requested in R06; there is no assertion that a source formally proves this roadmap's newly generalized constants. The filed SurfaceTopology reference is an explicitly named comparison, not a proposed supplier edge. The citation prohibition cannot be met by silently removing the mathematical interface that was filed.

Filed text: 9 sections compared; departures: R01, R02, R03, R04, R05, R06.

## Beyond the filed text

The additions are labelled partitions with empty labels and real sparsity parameters; subgraph closure and cycles; an explicit total-genus formulation; the triangle-free Euler bound; centroid and separator APIs; tree decompositions, balanced bags and graph-partitions; connecting lemmas extended to r<1 for at least two sets and to isolated vertices; arbitrary labelled merging rounds; the n+Kk/2 improvement; and weighted laminar division with constant 2+√2. Their mathematics was checked as above. These additions need not be removed to repair the fidelity findings.

Source independence: 20 passages compared with 4 sources (JLS, AST, AKS, OAI26lib), with no non-forced prose copying found; largest share JLS, 11 of 27 source attributions in 34 target Locator paragraphs; contents compared with JLS: independent. JLS has Introduction, Preliminaries, The proofs; this roadmap's ten layers do not reproduce that arrangement. The needed order is forced by 5.1→7.2→7.3, 6.1→6.3→7.3, and 6.2→7.4; merging and division form independent branches. The 20 comparisons comprise the 11 source-backed sampled passages plus 1.2, 4.1, 5.1, 5.2, 5.3, 6.1, 7.3, 7.4 and 8.1. Diestel6Ch7 remains waived and unread.

Research link: AST (1990) supplies the excluded-minor vertex separator; Joret–Lochet–Seweryn (2023) derives edge separators via line-graph treewidth and relates them to expansion. Layers 8–9 generalize OpenAI's formal merging and partition results. This rests on AST, JLS Theorems 1–3/Corollary 4, and OAI26lib `Step.progress`/`iterates`, all read here.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI partition development's unrefereed status. The remaining subject is finite graph theory: JLS, Electronic Journal of Combinatorics 30(4) (2023), and AST, Journal of the American Mathematical Society 3(4) (1990), verified in JLS's header and reference [1]. Native graph/permutation APIs provide the starting objects.

## Not verifiable

- Diestel6Ch7, Proposition 7.2.1: waived by the operator. Its text and wording were not checked and it was not requested again. The elementary density argument of 2.1 was checked independently against the displayed induction and the AKS minimality step.
- AST's published journal version was not read; locators were checked in the author's copy that the manifest explicitly designates. The journal venue is corroborated by JLS reference [1].
- The author's random-run totals have no reproducible seed. This review independently enumerated the small map and cut cases stated above; it does not certify those historical random totals.
- No Lean file exists in this design lane, so elaboration, the one-tactic probe and elaborated-binder checks were unavailable.
- Personal-mathematics attribution: the supplied design material does not identify a human author for this package. The cited works name Alon, Seymour, Thomas, Joret, Lochet, Seweryn, Krivelevich, Sudakov, Diestel and OpenAI; identity comparison with an unspecified author cannot be completed.
- No metadata.toml exists at the design stage. The subject is combinatorics; the eventual package should use core=true, but no missing package metadata is charged to this design.
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in JLS at Lemma 7, proof, printed p. 5: the source says a tree in the line graph yields a tree with exactly its vertex-edge set; it should be a connected edge set followed by a spanning tree; affects the proof.
- **Misprint** in JLS at Theorem 1, proof, printed p. 8: the source says Fact 5(iii) places a vertex's incident edges in one bag; it should be Fact 5(i); affects nothing.
- **Misprint** in AST at the introduction to Proposition 4.1, §4 (no printed page): the source says the separating algorithm is Theorem 1.5; it should be Theorem 1.4, while 1.5 is the haven theorem; affects nothing.

## For the human reviewers

- Diestel6Ch7 is waived and unread; the wording of 2.1 was not compared with that source. JLS, the source with the largest locator share, was read and its arrangement checked.
- The supplied files do not identify this package's human author, so author-to-source identity comparison remains unavailable. OpenAI's development is covered by the stated scope decision; no external Lean code is reproduced in this design.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "96c7e71951d9d91c2f2677bfe27efaf0ff0f140b", "job": "REV-DESIGN-EdgeSeparatorsOfMinorSparseGraphs~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
