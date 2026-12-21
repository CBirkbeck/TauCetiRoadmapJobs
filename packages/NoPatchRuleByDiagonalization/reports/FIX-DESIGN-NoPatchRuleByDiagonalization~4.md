# FIX-DESIGN-NoPatchRuleByDiagonalization~4

Repair of the design of NoPatchRuleByDiagonalization after the review REV-DESIGN-NoPatchRuleByDiagonalization~3. That review has one finding (F01, P2), one small correction (C01) and no format notes. Files changed: `packages/NoPatchRuleByDiagonalization/design/README.md` and `packages/NoPatchRuleByDiagonalization/design/plan.json`. `sources.toml` is unchanged: no source was added and no locator changed, since 2.1 already cites D/Disk.lean (Flow, Disk, OpenLift).

The suppliers were read at their open heads through `roadmaps show`: PlanarPricesInPositiveCharacteristic at #7654 and ArithmeticTensorPricesPartII at #6991.

## F01 (P2) — applied

2.1 now defines flows with values in ℚ or ℚ² exposed on any list of darts, total area, disks and open lifts along any list. It adds (d) on coordinates and three Checks. Distinct stubs stay the hypothesis of (a) and the case the supplier citation covers. Conventions, Layer 2 intro, Examples, Scope, contracts and plan.json follow.

## Evidence for F01

**The finding is right.**

- Filed §4(b) defines a flow "for a list b of darts, … with values in ℚ or ℚ²". It defines disk and open lift for that list. It says that the disk identity is *used* with distinct stubs; it does not restrict the definition to them.
- OAI26lib, D/Disk.lean (OAI26lib extraction of Disk.lean, lines 57–70):
  - `Flow` takes any `[AddCommGroup A]` and any `boundary : List (Dart V)`.
  - `Disk` and `OpenLift` take any list.
  - The docstring of `Disk` says "used with boundary a duplicate-free list of stubs".
- The cited suppliers define only the special case:
  - PlanarPricesInPositiveCharacteristic §2.2 (at #7654), the bullet "Flows and open lifts": "For a list l of distinct stubs, a flow exposed on l assigns u(d) ∈ ℚ² …".
  - ArithmeticTensorPricesPartII §8.1 (at #6991), the paragraph "Patch rule": "For distinct stubs s_1, …, s_k, a map is a disk …".
- So the design carried neither the ℚ-valued flows nor lists with repeated darts or darts that are not stubs.

**What changed.**

- *2.1, a new definition paragraph:*
  - a flow exposed on b with values in A = ℚ or ℚ², for any list b of darts of a port map;
  - its total area, for values in ℚ²;
  - "disk along b" and "lifts openly along b";
  - one sentence saying that, on a list of distinct stubs, these are the area identity of ArithmeticTensorPricesPartII §8.1 and the flows and open lifts of PlanarPricesInPositiveCharacteristic §2.2, whose areas are half of those here.
- *2.1(a):* the hypothesis "b a list of distinct stubs" is kept. "With values in ℚ or ℚ²" is added.
- *2.1(d), new:*
  - the flows on b form ℚ-vector spaces;
  - a ℚ²-valued function is a flow exactly when both of its coordinates are ℚ-valued flows;
  - the first coordinates of the ℚ²-flows on the empty list, on which limitation is tested, are exactly the ℚ-flows on it.
  - The route has one sentence.
- *2.1, three new Checks:*
  - the review's witness;
  - a repeated dart, which gives a disk that does not lift openly;
  - negative controls showing that each hypothesis of (a) is needed.
- *Conventions, "Inherited objects":*
  - the area identity of ArithmeticTensorPricesPartII §8.1 is now inherited "along a list of distinct stubs";
  - flows, disks and open lifts are no longer attributed to PlanarPricesInPositiveCharacteristic §2.2; they are "defined in 2.1 along every list of darts", with the two suppliers as the case of distinct stubs.
- *Elsewhere in the README:*
  - Layer 2 opening paragraph: one exception clause, and "defines flows, disks and open lifts along any list of darts".
  - Layer 2 Examples: one item added.
  - Scope, owned: flows, disks and open lifts along any list.
  - Scope, stated elsewhere: the ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2 entries now say "along distinct stubs".
  - Contract of PlanarPricesInPositiveCharacteristic §2.2: one clause.
- *plan.json:*
  - the summary;
  - target 2.1: statement, hypotheses, four API entries (the definitions Map.Flow, Map.Disk, Map.OpenLift and the characterisation Map.flow_iff_coordinates) and three tests;
  - the `what` of both supplier entries.

**Pattern sweep.** I compared every other definition of filed §4 with the supplier carrier it is cited to:

- environments and tests;
- induced maps;
- partitions into connected blocks;
- arcs and k-sparseness;
- the cut size;
- limitation by k (τ : ℚ^darts → ℚ^k against k ℚ-linear forms).

Each has the same domain as filed. Partitions indexed by a finite I with empty blocks give the same sparseness condition, because empty blocks add no arc and only enlarge #s.

There was one more case of the pattern: connectedness. The design inherits it from ArithmeticTensorPricesPartII §8.1, which says "connected when the graph of its vertices and edges is". That wording leaves the empty map undecided. Filed §4(a), 2.1(c) and the library's `Map.Preconn` (D/Map.lean: `Preconn := ∀ x y, G.Reach x y`) all make the empty map connected. The Layer 2 opening paragraph now gives filed §4(a)'s definition and cites `Map.Preconn`. That paragraph introduces no target. Panels, slabs (3.4), pieces (3.2) and (OL) (4.1) use lists of distinct stubs and are unchanged.

## Small corrections

- **C01, applied differently.** Conventions, "Formal statements": "states" → "will state" and "names" → "will name", as asked. The sentence no longer describes a file that does not exist yet. I did not add the opening words "At the package stage": that is process narrative, which the README's timeless rule excludes, and this README becomes the package README.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Flow on an arbitrary list (definition) | one vertex v, ports 0, 1 paired, 2, 3 stubs, b = ((v, 0), (v, 1)); values in ℚ and in ℚ² | the stubs are outside b, so u(v, 2) = u(v, 3) = 0. (v, 0) and (v, 1) are in b, so they have no partner condition. The vertex sum gives u(v, 1) = −u(v, 0). Flows: (a, −a, 0, 0) with a ∈ ℚ or ℚ² | the definition applies; the distinct-stub one does not (the darts are not stubs) | added as a Check |
| Disk along a list that is not of stubs | same map, a ∈ ℚ² | total area area(a, −a, 0, 0) = wedge(a, −a) + 0 = −(a₁a₂ − a₂a₁) = 0; area(u(b)) = area(a, −a) = 0 | a disk along b | Check |
| Open lift along that list | same map; l = (x, −x), the only lists of length 2 with sum 0 | u = (x, −x, 0, 0); u(b) = l; total area 0 = area(x, −x) = 0 | lifts openly | Check |
| Disk without an open lift (repeated dart) | one vertex, four stubs, b = ((v, 0), (v, 0)); l = ((1, 0), (−1, 0)) | stubs 1, 2, 3 vanish and the vertex sum gives u(v, 0) = 0, so the only flow is 0. Disk: 0 = area(0, 0) = 0. Lift: u(b) = (u(v, 0), u(v, 0)) = (0, 0) ≠ l | disk yes, open lift no; the two predicates differ | non-example Check |
| (a) without "stub" | ports 0, 1 paired, b = ((v, 0)) | the condition at (v, 1) gives u(v, 0) = −u(v, 1); stubs 2, 3 vanish; flows (a, −a, 0, 0); Σ_b u = a | ≠ 0 for a ≠ 0, so the hypothesis is needed | negative control |
| (a) without "distinct" | four stubs, b = ((v, 0), (v, 0), (v, 1)) | stubs 2, 3 vanish; vertex sum u(v, 0) + u(v, 1) = 0; flows (a, −a, 0, 0); Σ_b u = a + a − a = a | ≠ 0 for a ≠ 0, so the hypothesis is needed | negative control |
| (a) as stated (distinct stubs) | four stubs, b = ((v, 0), (v, 1)) | flows (a, −a, 0, 0); Σ_b u = 0 | holds | none |
| (d) coordinates | the ℚ-flow f = (1, −1, 0, 0) on b = ((v, 0), (v, 1)); one vertex with four stubs on the empty list; the empty map | (f, 0) = ((1, 0), (−1, 0), (0, 0), (0, 0)) satisfies both conditions, and its first coordinate is f. On the empty list both spaces are {0}. The empty map has one function, the empty one, which is a flow | holds; both conditions are homogeneous linear, so 0, sums and multiples are flows | added |
| Agreement with the suppliers along distinct stubs | one vertex, four stubs, b = ports 0, 1, 2, 3 in order, u = unit square (1, 0), (0, 1), (−1, 0), (0, −1) | here: total area 2 = area(u(b)) = 2. Supplier (signed areas): 1 = 1. Flow condition: "d outside l" there, "d not occurring in b" here | the same predicate (both sides are halved) | sentence added |
| Empty map, empty list | V = ∅ | disk: 0 = area([]) = 0; open lift: only l = [], u the empty function, 0 = 0 | holds; agrees with 2.1(c) | none |
| Connectedness (Layer 2 opening paragraph) | V = ∅; one vertex; the path u – v – w | ∅: any two vertices are joined (vacuous), so connected; `Map.Preconn` is ∀ x y, Reach x y, true on ∅. One vertex: Reach is reflexive. The path: chains u → v → w | matches filed §4(a), 2.1(c) and the 2.2 Check "The empty map" | definition stated |

Lean: this design lane has no `Suggested.lean`, so no `#check` comparison was run and nothing was elaborated.

## Checks

Dependency check (the edge count is the same for the unedited README, 255, so the change adds no edge; the review's 252 reflects the corpus at its time):

```text
candidate: NoPatchRuleByDiagonalization is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 255 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Plan validator** (`design.validate_plan`): `[]`. Summary: 5 layers, 16 targets, 53 tests (50 before), 0 gaps.
- **Citation resolver** (a lead check): no cross-roadmap citation and no Lean name is found nowhere.
- **Gate failures:** none were listed for this round.

## For the maintainer

- No section id, layer, heading or `*Needs:*` line changed, and no supplier was added. The Needs of 2.1 already cite ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2, which the new comparison sentence uses.
- **Ownership.** This roadmap now owns flows, disks and open lifts along an arbitrary list of darts, with values in ℚ or ℚ², as filed. I searched by object:
  - On main and at the open heads, `roadmaps grep -i --readme-only 'open lifts|lifts openly|flows? exposed on'` finds the distinct-stub definitions of PlanarPricesInPositiveCharacteristic §2.2 and nothing else on this subject. The other hits are about different things: the "wide-open lift" of ColemanIntegrationPartII, and unrelated lines of AlgebraicModuliForArithmeticGeometry.
  - ArithmeticTensorPricesPartII §8.1, read at #6991, defines the disk identity along distinct stubs only.
  - Among the board's packages, only PlanarPricesInPositiveCharacteristic uses the words, with the same distinct-stub definition.
  - The pinned Mathlib and Tau Ceti have no port maps (as the Tau Ceti contract already says).
  - So there is no other owner of the general form. The suppliers' definitions are cited as its case of distinct stubs.
- **Supplier additions:** none are needed (`gaps` stays empty). The suppliers' own carriers are correct for their uses: every use there is along distinct stubs.
- **Names:** no name that other roadmaps cite changed. The plan gains the proposed names Map.Flow, Map.Disk, Map.OpenLift and Map.flow_iff_coordinates. They are not backticked in the README, so they are not claimed as `Suggested.lean` declarations.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| §4(a) port maps: connectedness (the empty map is connected) | Layer 2 opening paragraph | reworded; now stated, not only inherited from ArithmeticTensorPricesPartII §8.1, whose wording leaves the empty map undecided |
| §4(b) flows with values in ℚ or ℚ² on a list b of darts; total area; disk along b; open lift along b | 2.1 definition paragraph and (d); Conventions, "Inherited objects"; Scope | reworded, restored as filed (F01); the definitions were previously cited to suppliers that state only the case of distinct stubs. That case is still cited. Limitation by k stays cited to PlanarPricesInPositiveCharacteristic §2.2, with the same domain as filed |
| §4 Check | 2.1(b), (c) | same |

## Beyond the filed text

- 2.1(d), the coordinate statement for flows. It is a consequence of the filed definitions and makes the ℚ-valued flows used.
- Three Checks in 2.1: the review's witness, the repeated dart (a disk that does not lift openly), and the two negative controls for (a).
- The sentence comparing the general definitions with those of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2.

## Doubts about the filed text

None.
