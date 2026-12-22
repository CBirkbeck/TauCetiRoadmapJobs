# DESIGN-LocalCertificationOfGraphProperties: design report

Deliverables: `packages/LocalCertificationOfGraphProperties/design/README.md`, `packages/LocalCertificationOfGraphProperties/design/plan.json` (34 targets, no gaps), `packages/LocalCertificationOfGraphProperties/sources.toml` (`cited_for` moved to the README ids, `sources check`: 0 problems).

## What the design covers

A new roadmap, not a Part II, with four layers and 27 numbered sections. Every filed section has a place (table under "Filed text" below).

- **Layer 1: Instances, schemes and locally checkable labellings** (1.1–1.8). Covers graphs with identifiers, inputs and port numberings; port maps with k ports; views, stars and environments; coverings; verifiers, schemes and label size (in ℕ∞); the passages between the models and products; the fact that anonymous tests are fooled by coverings; and locally checkable labellings.
- **Layer 2: Spanning trees, rooted forests and aggregates** (2.1–2.6). Covers the spanning tree certified by root identifier and distance; parent pointers with one marked vertex; rooted forests with subtree totals in any commutative monoid; interval numbers; depth-first times (an `IsDFSForest` of GraphSearchStructure); and schemes for sums, counts and names.
- **Layer 3: Universal schemes and lower bounds on label size** (3.1–3.6). Covers the universal schemes with identifiers and with port numbers only; paths by crossing; the four-cycle count, which is Mathlib's `SimpleGraph.zarankiewicz n n 2 2` bounded, in a section of its own; four properties of cycles at every radius; and symmetry, whose route is an outline (T2).
- **Layer 4: Schemes with a unique accepted labelling** (4.1–4.8). Covers triangular systems; unique accepted labellings and composition; the parent test (4.3) and receiving ports (4.4); sum and name schemes (4.5); sum schemes as a class (4.6, added); masked environments (4.7); and block totals and systems compiled to radius one (4.8), stated for any sum scheme, with the rows of 4.5 as the filed instance.

Suppliers, all on main:
- GraphSearchStructure §§1.1, 1.2, 2.1;
- ExpanderGraphs §5.1, realised in Tau Ceti as `SimpleGraph.Hom.IsCovering`;
- GraphSymmetryAndCayleyGraphs §9.2.

Library declarations:
- Mathlib (checked at 9a422c5): `SimpleGraph.edist`, `SimpleGraph.zarankiewicz`, `sq_sum_le_card_mul_sum_sq`, `SimpleGraph.Connected.exists_isTree_le`, `SimpleGraph.isTree_iff_existsUnique_path` and the others listed in the contracts.
- Tau Ceti (checked at f98bd9c): `SimpleGraph.Hom.IsCovering` with `bijOn_neighborSet` and `comp`; `TauCeti.adjCount` and `TauCeti.isSymm_adjCount`.
- Lean core (v4.37.0-rc1, `Init/WF.lean`): `WellFounded.fix`, `WellFounded.fix_eq` and `WellFounded.induction`.

Comparisons, not suppliers:
- SpanningTreesAndShortestPaths §§3.4, 3.6 (on main), in 4.3;
- BooleanCircuitsAndBitArithmetic §3.1 (open, merge order 547), in 4.1;
- ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2 (open, merge order 521 and 524), in Scope and ownership.

## Adversarial pass

Each row gives the statement, the instances tried, the values computed, the result, and any change.

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2 port map from a port numbering | C₃ with ports 0 back, 1 forward, k = 3 | flip(v₀,1) = (v₁,0), flip(v₁,0) = (v₀,1); flip∘flip = id on all 9 darts; (vᵢ,2) stubs | holds | none |
| 1.2 "nonempty V" for connectivity | empty V | empty map connected (vacuous); empty graph not `Connected` (needs `Nonempty`) | hypothesis needed | Check added |
| 1.2 converse, no parallel edges | 2 vertices, flip(u,0)=(w,0), flip(u,1)=(w,1) | underlying K₂, deg 1; non-stub ports 2 | hypothesis needed | Check added |
| 1.2 converse, no loop | 1 vertex, flip(v,0)=(v,1) | underlying graph edgeless, deg 0; 2 non-stub ports | hypothesis needed | Check (filed) kept |
| 1.3 ball | two isolated vertices u, w | Mathlib dist(u,w) = 0, so {x : dist ≤ 0} = {u,w}; edist(u,w) = ⊤, so B(u,0) = {u} | the filed text says dist; Mathlib's junk value would break views | ball defined with `SimpleGraph.edist`; Check added |
| 1.3 environment count | k = 4, L = 2; k = 0 | 2·8⁴ = 8192; at k = 0, L·1 = L | holds | none |
| 1.4 environments pull back | C₆ → C₃, v ↦ v mod 3 | at v₀ of C₆: (λ(v₂), back 1), (λ(v₁), back 0); at v₀ of C₃: the same | holds | none |
| 1.4 graph coverings | P₃ → K₂, ends to one vertex | middle vertex: 2 neighbours, both with one image | not a covering, as required | Check added |
| 1.5 label size | accept-all scheme, Λ = List Bool | least accepted size 0, so s(n) = 0; largest accepted size ⊤ | the "least" in the definition matters | Check added |
| 1.5 empty family | P with no instance on n vertices | sup ∅ = 0 in ℕ∞ | the filed "0 if there is none" | none |
| 1.6(a) local test has radius 1 | vertex of degree 2, k = 4 | ports 2, 3 are stubs, read from deg = 2 in the radius-1 view | holds | none |
| 1.6(b) adding id and input | K₂ with ids 3, 8; verifier "label = max id in my star" | ((8,8,x),(8,8,x)) rejected at 3; ((8,3,x),(8,8,x)) accepted at both | holds; the proof-labelling star carries both ports | triage C1 not applied (see Doubts) |
| 1.6(c) product radius | radii 1 and 3 | the radius-3 view determines the radius-1 view (API of 1.5) | holds | none |
| 1.7 coverings fool local tests | C₆ over C₃, one mark | pulled-back marks: 2 | holds | none |
| 1.8(a) colourings | triangle, hexagon, c = 2 | triangle: 0 of 8 labellings accepted; hexagon: 2 of 64 | holds | Check added |
| 1.8(c) zero bits | single label (empty string) | s(n) = 0; ⌈log₂ 1⌉ = `Nat.clog 2 1` = 0 | holds | none |
| 2.1(a)–(b) spanning tree scheme | K₃ with T a path a–b–c; T all of K₃; two components | 3 accepted labellings (roots a, b, c; root b gives d = (1,0,1)); none on the triangle (the vertex of largest d fails condition 3); disconnected G accepted | holds; G connected needed | none (filed Check kept) |
| 2.1 Check count | connected labelled graphs on 4 vertices | 38 graphs (16 + 15 + 6 + 1 by edge count 3–6); Σ 2^e = 128 + 240 + 192 + 64 = 624 (recomputed by script) | filed count confirmed | breakdown added |
| 2.1(c) | n = 1 | d = 0 ∈ [1] | holds | none |
| 2.2(b) condition 1 | triangle with two marks, third pointing to one | accepted without (1); rejected with (1) at a marked vertex (neighbour's first entry differs) | (1) needed | Check added |
| 2.2(c) max(Δ, 1) | one vertex, Δ = 0 | q = 0 ∈ [1] = [max(0,1)] | the max is needed | none |
| 2.3 rooted forest, well-founded form | par(v) = some v | walk never reaches a root; "a = par b" has v ≺ v, not well-founded | characterisation consistent | API added |
| 2.3(a) totals | ray v₀ ← v₁ ← … (Desc infinite); tree r{a,b} with w = (1,2,4) | every constant solves at w = 0; s = (7,2,4), roots' sum 7 = Σw | finiteness of Desc needed; holds | Check added (ray filed) |
| 2.4(a) interval numbers | r{a{a′}, b}, a < b | c = (4,2,1,1), start(b) = 3, ν = (0,1,3,2), bijection onto [4]; the sibling-count variant gives ν(b) = 2 = ν(a′) | holds; wrong variant excluded | Check added |
| 2.4(b) any s | s = 0 on a root with 2 children | ν = (0,1,1), unique, not injective | the window statement is for s = c only | Check added |
| 2.4(c) ν ≥ h | path r, a, b | ν = (0,1,2), h = (0,1,2), equality | holds | stated (needed in 2.5) |
| 2.5 depth-first times | root+child; path of 3; root+2 children; 320 random trees on 1–8 vertices | (0,3),(1,2); (0,5),(1,4),(2,3); (0,5),(1,2),(3,4); script: times fill [2n], (D3), (D4), (D6) and parenthesis ⇔ ancestor in all 320 | holds; no ℕ truncation, as 2ν ≥ h and c ≥ 1 | none |
| 2.6(a)–(b) sums, names | path u–r–v; S = odd numbers | σ = (1,3,1), ν = (1,0,2); triangle root 3 ∈ S, 4-cycle root 4 ∉ S | holds | Check added |
| 2.6(c) no identifiers | two components, mark in one | the component without the mark has no walk to d = 0, so no accepted labelling | "exists iff connected" | made precise |
| 3.1 universal | path 1–2, D = path ⊔ {7}, P = "≥ 3 vertices" | without "D connected", both vertices pass the other conditions and D ∈ P | connectivity of D needed | Check added |
| 3.2 lifts | C₆ → C₃ | bipartite C₆ over non-bipartite C₃ | non-bipartiteness not lift-closed | none |
| 3.3 paths | n = 3, 9, 10; crossing i = 2, j = 8 at n = 10 | ⌊n/3⌋ = 1, 3, 3; indices {2}, {2,5,8}, {2,5,8}; C on v₃…v₈ has 6 vertices; bound ½·log₂1 − 1 = −1 at n = 3 | holds | none |
| 3.4 four-cycle bound | n = 1…4 by exhaustion (script) | z = 1, 3, 6, 9 against (n/2)(1+√(4n−3)) = 1, 3.236, 6, 9.211 and 1.5n^1.5 = 1.5, 4.243, 7.794, 12 | holds; equality at n = 1, 3 | own section |
| 3.5 cycles | r = 0, n = 3; r = 1, n = 7 | blocks 1 & 2 (≥ 2r+1 = 1 and ≥ 2r+2 = 2); blocks 3 & 4 (≥ 3, ≥ 4); glued C₆ bipartite, even; (iv) 2n − 2 = 4 selected edges on 6 vertices, short of 5 | holds; n ≥ 4r + 3 is exactly what the route uses | the working form uses β (no clash with the blocks b_j) |
| 3.5 numeric | r = 0, q = 1, n = 2²⁰ | (2/3)·1024 ≈ 682.7 < 4^(s+1) gives s ≥ 4 | consistent | Check added |
| 3.5 C ∈ F | identifiers of the glued 2n-cycle | ⊆ {1,…,n²} ⊆ {1,…,(2n)²} | holds | stated in the route |
| 3.6 count "for large k" | k = 6 | 2^15/(4·720) ≈ 11.4, but only 8 asymmetric graphs on 6 vertices (GraphSymmetryAndCayleyGraphs §9.2 Check) | the bound fails at k = 6; "for large k" is needed | kept "for large k" |
| 4.1 triangular | v = ¬v; v = v; I = ℕ, Φ(f)(i) = 1 + Σ_(j<i) f(j); A = ∅ | 0 / 2 solutions; f = 1, 2, 4 = 2^i; no f | well-foundedness and A ≠ ∅ needed | Checks added |
| 4.2 composition | two λ₁ pass T₁ | conjunction has ≥ 2 passing labellings | hypothesis needed | Check added |
| 4.3(b) parent test (P1) | triangle r, a, b, root r | δ = (0,1,2), b → a: (P2), (P3) hold; (P1) fails at b (2 > 0 + 1) | (P1) needed | Check added |
| 4.3(b) least port | 4-cycle r, a, c, b | c has two depth-1 peers; without π ≤ i, 2 valid labellings | clause needed | Check added |
| 4.3(a)–(c) | 300 random port maps, ≤ 4 vertices, k ≤ 3 (script) | at most one valid; exists iff all reach R; δ = BFS distance: all true | filed Check (720 cases) consistent | none |
| 4.3(c) "below M iff within distance M − 1" | M = 0, V = {v} with ρ(v) = 1 | depth 0 is not below 0, but distance 0 ≤ M − 1 = 0 in ℕ | the ℕ reading of the filed wording fails at M = 0 | reworded "distance below M" |
| 4.3(c) #(V∖R) | path r – a – b | depths 0, 1, 2 ≤ 2 = #(V∖R), equality | holds | none |
| 4.3 Bellman comparison | path r – a – b, weight 1 | y = (s:0, r:1, a:2, b:3) satisfies `IsBellman` at s | consistent | none |
| 4.4 receiving | path r – a – b; a stub at v | port 0 of r receives a, port 1 of a receives b; a receiving stub would give δ(v) = δ(v) − 1 | holds | Check added |
| 4.5(a) sums | one vertex, root, k stubs, w = c; M = B = 1, k = 4 | the passing row is ((0,0), c, c); 16 rows ≤ 4⁷ = 16384; names: 4·1·2 = 8 ≤ 3⁵ = 243 | holds | none |
| 4.5(b) nonempty | empty map | the empty labelling passes everything | "V nonempty" needed | Check added |
| 4.5 name check | path u–r–v, ports r: 0→u, 1→v | σ = (1,3,1), τ = (1,0,2), agreeing with 2.6 | holds | Check added |
| 4.6 admissible weights | bounded rows, M = 1, one vertex, w = B + 1 | σ = B + 1 ∉ [B + 1]: no passing labelling; (S) vacuous | (U) needs W | Check added |
| 4.7 masking | p constant; p injective | environment unchanged; the map induced on {v}, loops kept, other ports stubs | holds | Check added |
| 4.8 systems | blocks of sizes 1, 2, χ = parity; absent name with χ(i, h, 0) false for all h | unique solution (1, 0); no solution, yet a labelling passes (no vertex checks absent names) | "some solution exists" needed for the first claim | Example added; filed Check kept |
| Conventions: L strings | L = 3 | some string of length ≥ log₂4 − 1 = 1 | holds | none |

Context: every statement that needs a standing hypothesis states it in its own section: k ≥ 1 in 4.3–4.8, V finite in 4.5–4.8, Desc finite in 2.3–2.4, G connected in 2.1–2.2 and 2.6(a)–(b). Generality: the prose and the planned Lean statements have the same hypotheses; k ports and any `AddCommMonoid` throughout Layer 4, as filed.

## Notions moved down from later roadmaps

None. Every supplier is on main.

Some statements are owned here because no roadmap on main states them:
- port numberings, and port maps for every k on any vertex type: ExpanderConstructions has involutive rotation maps on finite types, compared in 1.2, and ArithmeticTensorPricesPartII §8.1 (open) has only k = 4;
- rooted forests given by parent maps;
- the four-cycle bound (3.4);
- triangular systems: the general form of BooleanCircuitsAndBitArithmetic §3.1, which is still a pull request, so the general statement is planned here.

## Ownership against open work

Searches with `roadmaps grep -i --readme-only` on main and at all open heads:
- "locally checkable", "proof.label", "labell?ing scheme", "interval number", "leader election": no match;
- "port numbering": only an unrelated use;
- "subtree total": only PlanarPricesInPositiveCharacteristic (route step 3 of its §2.2);
- "parent pointer": only GraphSearchStructure, whose parent maps belong to depth-first forests;
- "triangular system", "unique solution", "port map": only unrelated uses.

`roadmaps overlaps LocalCertificationOfGraphProperties` answered "No roadmap LocalCertificationOfGraphProperties on main or in an open roadmap pull request", as expected for a new roadmap.

Read in full at their heads:
- PlanarPricesInPositiveCharacteristic §2.2;
- ArithmeticTensorPricesPartII §8.1;
- BooleanCircuitsAndBitArithmetic §3.1 (board package README);
- EdgeSeparatorsOfMinorSparseGraphs: no port maps of its own;
- NoPatchRuleByDiagonalizationPartIII (target).

PP §2.2(c) is the case k = 4, A = ℕ of 4.5, recorded under Scope and ownership with the letter counts of 4.5's Comparison. The other classes of PP §2.2 stay PP's.

No declaration of the planned `Suggested.lean` takes the fully qualified name of a declaration in a roadmap I could read. The names planned are `PortMap`, `PortMap.induce`, `PortMap.env`, `IsRootedForest`, `IsSubtreeTotal`, `IsIntervalNumbering`, `ParentTest`, `SumCheck` and `NameCheck`.

## Proposed Part IIs

None needed for the filed scope. The items the filing excludes could form a later roadmap ("LocalCertificationOfGraphPropertiesPartII"):
- the lower bounds by communication complexity for non-3-colourability ([GS] Theorem 6.4) and for fixed-point-free symmetry of trees ([GS] Theorem 6.3);
- the LCP hierarchy: [GS] Sects. 7.3–7.5;
- minimum spanning trees.

## Gaps

None (`gaps: []`). No prerequisite is a statement that a roadmap on main should state and does not.

## Sources

Every source was read in the worker's cache. Printed pages equal the page markers in both papers.
- GoosSuomela2016:
  - Sect. 2, p. 3: line 105;
  - Table 2, p. 5: lines 140–154;
  - Sect. 2.1: line 158;
  - local verifiers, p. 6: lines 169–181;
  - Def. 2.2, p. 6: line 186;
  - Sect. 2.2: line 182;
  - Sect. 3, p. 7: line 237;
  - Sect. 3.1, p. 8: lines 257–274;
  - Sect. 5.1, pp. 11–12: lines 391–418;
  - Thm 5.1, p. 12: line 421;
  - Sect. 5.3, pp. 13–15: lines 448–580;
  - Sect. 6, p. 17: lines 675–688;
  - Thm 6.1 with its proof, pp. 17–18: lines 693–726;
  - Sect. 7.1 and Thm 7.1, pp. 25–26: lines 999–1035;
  - Thm 7.2 with its proof, pp. 26–27: lines 1043–1067.
- Feuilloley2021:
  - LCL, p. 4: lines 132–136;
  - parent pointers with distances, p. 4: lines 164–166;
  - Sect. 3, p. 5: line 196;
  - Defs. 2–6, pp. 6–7: lines 243–270;
  - Sect. 4.1, pp. 7–8: lines 288–300;
  - Sect. 4.2, pp. 8–9: lines 301–361;
  - Sect. 4.3 with Fig. 4, p. 11: lines 424–442.
- OAI26lib: Map.lean, SeparatorTree.lean, SeparatorSpec.lean, SeparatorBlock.lean and SeparatorProgress.lean at 25d68c0, all in the cache (file line = extraction line − 4). Every declaration the README names exists there. Examples: Map.lean `Map` at extraction line 35, `Map.env` at line 67, `Map.induce` at line 122, `Map.Part` at line 142; SeparatorTree.lean `Valid.unique` at line 119, `exists_valid` at line 122, `sumScheme` at line 426.

No text is missing, and no `needs-references.toml` was written.

## Dependency check

```
candidate: LocalCertificationOfGraphProperties is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 74 roadmaps, 261 edges, 0 problem(s)
```

## Section check

```
sections: 0 finding(s) against 460bf5450ab7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. Library names outside TauCetiRoadmap were not checked by that tool, so I checked them by hand at the pins: the files and lines are in the exact supplier contracts.

## Suspicious text

None found in the filed text, the triage, the open pull requests or the fetched files.

## Filed text

The filing is board issue #40836: thirteen numbered sections in four layers, with Notation, Relation to the tree, Statuses, Owned elsewhere, Not in this roadmap and Why it matters.

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §1(a)–(b) identifiers, port numberings | 1.1 | reworded |
| §1(c)–(d) port maps, from and to port numberings | 1.2 | reworded |
| §1(e) views, stars, environments | 1.3 | reworded: the ball uses the hop distance as `SimpleGraph.edist` (Mathlib's `dist` is 0 across components) |
| §1(f) coverings, with the Check | 1.4 (Checks of 1.2 and 1.4) | reworded |
| §2 preamble (verifiers, schemes, label size, models) | 1.5 | reworded: label size in ℕ∞ |
| §2(a)–(c) | 1.6 | reworded |
| §2(d) | 1.7 | moved (own section) |
| §3(a)–(c) with the Check | 1.8 | reworded: (c) names the instances' inputs in O |
| §4(a)–(c) with the Checks | 2.1 | same |
| §5(a)–(c) with the Check | 2.2 | reworded: the pointer variants of (c) are 2.2(d) |
| §6 preamble and (a) | 2.3 | reworded: Desc(v) through GraphSearchStructure §1.1 `IsAncestor` |
| §6(b) | 2.4 | moved; the linear order of the children is given by a key injective on siblings |
| §6(c) | 2.5 | moved |
| §7(a)–(c) with the Check | 2.6 | reworded: (c) says that an accepted labelling exists exactly on connected instances |
| §8(a) with the Checks | 3.1 | same |
| §8(b) with the Check | 3.2 | reworded: "closed under lifts" is read through graph coverings, which makes P independent of the port numbering (the triage's C2) |
| §9(a) with the Check | 3.3 | same |
| §9(b): the four-cycle count inside its route | 3.4 | moved (own section, against Mathlib's `zarankiewicz`) |
| §9(b) | 3.5 | reworded: the working form with a bit bound β; ⊤ read for s(n) = ⊤ |
| §9(c), status T2 | 3.6 | same; status kept (Conventions, Routes) |
| §10 preamble and (b) | 4.2 | reworded |
| §10(a) | 4.1 | same; the citation of BooleanCircuitsAndBitArithmetic §3(a) follows that text to its id §3.1, and is carried as the comparison it states, not on the *Needs:* line (see Doubts) |
| §11(a)–(d) with the Comparison and the Checks | 4.3 | reworded: "within distance M − 1" is now "distance below M" (see Doubts) |
| §11(e) | 4.4 | moved |
| §12(a)–(b) with the Comparison and the Checks | 4.5 | same |
| §13 preamble (masked environments) | 4.7 | moved |
| §13(a)–(c), statement and count, with the Checks | 4.8 | reworded: stated for any sum scheme of 4.6, with the filed statement for the rows of 4.5 kept as its instance |
| Statuses (T1 except §9(c) T2) | Conventions, Routes; 3.6 | same |
| Relation to the tree, Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded: the sentence "no roadmap of the tree treats labelling schemes with a local verifier" is not carried, as PlanarPricesInPositiveCharacteristic §2.2 states the four-port case (the triage's C3) |
| Not in this roadmap | Scope and ownership, last paragraph | same |
| Why it matters (end goal) | Summary, first paragraph | reworded |

Filed numbering to README ids, for the consumers that cite the filed numbers (NoPatchRuleByDiagonalizationPartIII):

| Filed § | README |
| --- | --- |
| 1(a)–(b) | 1.1 |
| 1(c)–(d) | 1.2 |
| 1(e) | 1.3 |
| 1(f) | 1.4 |
| 2 preamble | 1.5 |
| 2(a)–(c) | 1.6 |
| 2(d) | 1.7 |
| 3 | 1.8 |
| 4 | 2.1 |
| 5 | 2.2 |
| 6(a) | 2.3 |
| 6(b) | 2.4 |
| 6(c) | 2.5 |
| 7 | 2.6 |
| 8(a) | 3.1 |
| 8(b) | 3.2 |
| 9(a) | 3.3 |
| 9(b) | 3.4 and 3.5 |
| 9(c) | 3.6 |
| 10(a) | 4.1 |
| 10 preamble and (b) | 4.2 |
| 11(a)–(d) | 4.3 |
| 11(e) | 4.4 |
| 12 | 4.5 |
| 13 preamble | 4.7 |
| 13(a)–(c) | 4.8 |

## Beyond the filed text

- **4.6, sum schemes as a class.** This is an added general target. 4.8 is stated for every sum scheme, and the filed §13, for the rows of §12, stays as its instance. This answers the request G3 of the NoPatchRuleByDiagonalizationPartIII triage, which asks for §13 for an abstract scheme with a validity and a soundness property.
- **3.4 as a section of its own.** It states Mathlib's `SimpleGraph.zarankiewicz n n 2 2 ≤ (n/2)(1 + √(4n − 3))`.
- **APIs added:**
  - 1.1: transport and induced instances;
  - 1.2: compatibility with Tau Ceti's `TauCeti.adjCount`, isomorphisms, induced maps, and partitions into connected blocks;
  - 1.3: naturality, stub entries, induced environments and the environment count;
  - 1.4: coverings compose and keep stubs;
  - 1.5: radius monotonicity, restriction and transport;
  - 2.3: the well-founded form of a rooted forest, the decomposition of Desc, and the finiteness criteria;
  - 2.4(c): ν ≥ h.
- **Statements made explicit:**
  - 2.5: pre and post are computed without truncation;
  - 2.6(c): an accepted labelling exists exactly on connected instances;
  - 3.5: the working form with β and the reading of s(n) = ⊤;
  - 3.6: "not o(n²)" written as s(n) > ε·n² for infinitely many n.
- **Checks added** (with computed values in the table above):
  - 1.1 (the identifiers kept);
  - 1.2 (parallel edges, the empty map);
  - 1.3 (the ball, the count);
  - 1.4 (a non-covering);
  - 1.5 (least versus largest, the empty family);
  - 1.6(b);
  - 1.8 (the triangle);
  - 2.1 (the 624 breakdown);
  - 2.2 (condition 1);
  - 2.3 (a small tree);
  - 2.4 (the sibling-count variant, s = 0);
  - 2.5 (small trees, 320 random trees);
  - 2.6 (parity);
  - 3.1 (D disconnected);
  - 3.5 (numeric, n = 3);
  - 4.1 (powers of two, A empty);
  - 4.2;
  - 4.3 ((P1), the least port);
  - 4.4 (the path);
  - 4.5 (the empty map, the path);
  - 4.6;
  - 4.7.
- **Examples** at the end of every layer.
- **Comparisons** with ExpanderConstructions (rotation maps), ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2, in Scope and ownership.
- **The supplier GraphSearchStructure §1.1** (`IsAncestor`), for Desc.
- **The plan for the companion Lean file**, in Conventions.

## Doubts about the filed text

- **Triage C1 (§2(b)): not applied.**
  - The filed preamble of §2 defines the proof-labelling model as the star verifiers that read neither the identifiers nor the inputs of the neighbours. Such a verifier still reads, for each incident edge, the edge input and both ports.
  - So the star read from labels in Λ × ℕ × X is the true star, and §2(b) holds as filed (route of 1.6(b), Check on K₂).
  - The triage's C1 assumed a model without far ports. That model is narrower than the filed one, so no correction is needed.
- **Triage C2 (§8(b)): a precise reading, not a change.** "Closed under lifts" with graph coverings includes the identity map between two port numberings of one graph. So P cannot depend on the port numbering, and "D ∈ P" is well defined.
- **"Relation to the tree" claim.** The sentence "No roadmap of the tree, completed or active, treats labelling schemes with a local verifier" does not hold: PlanarPricesInPositiveCharacteristic §2.2 (open) states local tests on four-port maps and the name and sum schemes. It is not a numbered statement. The README does not repeat it and records the relation in Scope (the triage's C3).
- **§11(c), a plain slip.** "Below M iff every vertex is within distance M − 1 of R" fails at M = 0 if M − 1 is read in ℕ (instance in the table). It is reworded as "every vertex has distance below M from R", which is the intended statement for every M.
- **§1(e).** "dist" is read as the hop distance with ⊤ across components (`SimpleGraph.edist`), not Mathlib's `dist`, which is 0 there. This is a reading, recorded in Conventions.
- **§10, Needs line.** The filed line lists "BooleanCircuitsAndBitArithmetic §3(a)". That text is §3.1 "The unique solution" in that roadmap, which is still a pull request. 4.1's route uses only Lean's `WellFounded` and does not use it: §3.1 is the special case for gates. So the citation is carried as the comparison the filed (a) states, and not on the *Needs:* line, where it would be a false prerequisite.
- **Label sizes (the triage's C4).** Sizes are in ℕ∞, so "it may be infinite" is part of the definition. The inequality of 3.5 is read as true when s(n) = ⊤.

## For the maintainer

- **Placement.** The dependency check places this roadmap after NoPatchRuleByDiagonalizationPartII, at the end of the order. Its suppliers are all on main, so it could equally stand before ArithmeticTensorPricesPartII (521) and PlanarPricesInPositiveCharacteristic (524). PP §2.2(c) could then cite 4.5 for its name and sum schemes. Otherwise PP §2.2(c) stays the k = 4, A = ℕ case of 4.5, as Scope and ownership says.
- **BooleanCircuitsAndBitArithmetic.** Its package lists this roadmap among its consumers, for its §3.1. This roadmap uses §3.1 only as a comparison (4.1 is the general statement), so that line could become a comparison there.
- **NoPatchRuleByDiagonalizationPartIII.** Its triage cites this roadmap by the filed numbers; the table above maps them to the README ids. Its request G3 is met by 4.6 and 4.8.
