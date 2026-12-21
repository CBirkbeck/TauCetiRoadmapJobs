# FIX-DESIGN-EdgeSeparatorsOfMinorSparseGraphs~3

This round repairs the design against review `REV-DESIGN-EdgeSeparatorsOfMinorSparseGraphs~2`, at d356df5. It changes two files: `packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md` and `design/plan.json`. `sources.toml` is unchanged, because no new source is cited. The review has three findings, all P2, and no small corrections or format notes.

## F01 (P2) — applied differently

Old → new: PlanarMaps §1.8 was a planned supplier addition, cited by 3.1 and 3.3. It is now a section of this roadmap, **3.5 Total genus; deleting and contracting an edge of a map**, at the end of Layer 3. The mathematics is unchanged. A sentence says the section belongs with PlanarMaps Layer 1. `plan.json` loses its `gap:` entry and gains target 3.5.

**Why not the requested form.** The finding is right: PlanarMaps on main has no §1.8. Its Layer 1 ends with `### 1.7` and then `### Examples`. The repair the review asks for (`additions.json` plus `additions/map-edge-deletion-contraction.md`) cannot be made in this lane. The brief limits edits to `design/README.md`, `design/plan.json` and `sources.toml`. The brief's rule for gap findings offers a second repair: "writing the addition (or by stating the statement in this roadmap) and citing it". That is the one this lane can make, so 3.5 states the section here. The general statement is kept, for every combinatorial map of any genus, connected or not. It is not narrowed to rotation systems of simple graphs.

**Ownership.** I searched main and the open roadmap heads by object (`roadmaps grep` for first-return deletion, deletion and contraction of a map edge, rotation systems, total genus). No roadmap states deletion or contraction of a map edge with its face and genus changes:
- PlanarMaps §3.5 deletes and reinserts only the root edge of a planar disk.
- SurfaceTopology (open, and on the list of roadmaps never to cite) has rotation systems of multigraphs but not this surgery.
- UniformInfinitePlanarTriangulation imports its finite maps from PlanarMaps.

So nothing is duplicated, and 3.5 has no other owner. If a later stage that can write supplier additions prefers it in PlanarMaps, it can move 3.5 there whole. The section rests only on PlanarMaps §§1.1–1.2 and Tau Ceti declarations, so it would become the next free id of PlanarMaps Layer 1, which is 1.8.

**Pattern, every occurrence:**
- README overview, item 2 of "Within Tau Ceti";
- the Layer 3 introduction;
- 3.1, the *genus of the map* bullet and its Needs line;
- 3.3, the deletion and contraction steps and its Needs line;
- Layer 3 Examples and Dependencies;
- Scope and ownership, a new bullet for 3.5 and the paragraph that described the addition;
- the Tau Ceti contract, now with the left-multiplication transposition lemmas;
- the PlanarMaps contract, where the §1.8 block is removed and §§1.1–1.2 are listed as used in 3.5;
- `plan.json`: 3.1 and 3.3 (prerequisites `gap:…` → `target:3.5`, API text, 3.3 locator), new target 3.5, the PlanarMaps supplier record (sections `§1.1`, `§1.2`), and `gaps: []`.

No `1.8` and no `gap:` is left in either file.

**One correction made along the way.** The planned contract cited `TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle` and `TauCeti.orbitCount_mul_swap_of_sameCycle`. Both are for multiplication on the right (σ · swap). The deletion's face permutation is τσα, with the transposition on the left. 3.5 therefore cites the left forms, `TauCeti.orbitCount_swap_mul_add_one_of_not_sameCycle` (SwapFactors.lean:306) and `TauCeti.orbitCount_swap_mul_of_sameCycle` (:332). For the merge of vertex cycles in στ it cites `TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle` (:371). The splitting lemma on the right is not used, because d and αd always lie in different σ-cycles.

**New Checks in 3.5:**
- three parallel edges on the torus, where deletion lowers γ from 1 to 0;
- the middle edge of the path on four vertices, which tests that γ uses c;
- the single loop, which tests the non-loop hypothesis.

The three planned Checks are kept: single edge, triangle, random maps.

## F02 (P2) — applied

Old → new, `plan.json` target 6.1, test "small graphs": "tw(K1) = 0, tw(K2) = 1, paths have treewidth 1" → "tw(K1) = 0, tw(K2) = 1, paths on at least two vertices have treewidth 1".

Pattern: README 6.1 already says "the path on n ≥ 2 vertices" and README 6.2 already separates K₁. Plan 6.2 was repaired earlier. No other treewidth value of a path or tree is stated.

## F03 (P2) — applied

Old → new, README 1.4 *Forests*: "An acyclic graph has fewer edges than vertices (`…`)." → "A nonempty acyclic quotient has fewer edges than vertices (`SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card`, which assumes a nonempty vertex type). For the empty family S = ∅ the required inequality is 0 ≤ 0."

The pin confirms the hypothesis: `[Finite V] [Nonempty V]` at `Mathlib/Combinatorics/SimpleGraph/Acyclic.lean:501`.

Pattern: the other use is 2.1's base case t = 3, which already assumes n ≥ 1. The Mathlib contract already says "finite nonempty type". Plan 1.4 has no proof sentence.

## Checks

The dependency check:

```text
candidate: EdgeSeparatorsOfMinorSparseGraphs is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 227 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

The section check:

```text
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The two `UNRESOLVED: … PlanarMaps §1.8` lines of the last review are gone.

Other checks:
- **Citation resolver** (`roadmaps resolve` on the README): no cross-roadmap citation and no Lean name found nowhere. The resolver does not check names outside TauCetiRoadmap on this host, so I checked the five new Tau Ceti names by hand at the pin:
  - `TauCeti.orbitCount_swap_mul_add_one_of_not_sameCycle`, `TauCeti/GroupTheory/Perm/SwapFactors.lean:306`;
  - `TauCeti.orbitCount_swap_mul_of_sameCycle`, :332;
  - `TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle`, :371;
  - `TauCeti.PermutationTriple.even_eulerChar`, `TauCeti/Combinatorics/PermutationTriple/EulerCharacteristic.lean:112`;
  - `TauCeti.PermutationTriple.eulerChar_le_two_mul_card_monodromyOrbits`, the same file, :137.
- **Plan validation**: the worker's `validate_plan` on `design/plan.json` returns no problem.
- **Elaboration**: not run. There is no `Suggested.lean` at the design stage, so no `#check @name` comparison applies.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main README:976 | yes | "Two minor facts": K₃ is a minor iff there is a cycle |
| 3.1 | PlanarMaps §1.1 | yes, main README:202 | yes | `CombinatorialMap`, `facePerm` = σα, cells counted by `orbitCount` |
| 3.1 | PlanarMaps §1.2 | yes, main README:262 | yes | `eulerChar`, `genus`, χ ≤ 2c, χ even |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main README:976 | yes | "Minors in steps": edge deletion, isolated-vertex deletion, edge contraction |
| 3.5 | PlanarMaps §1.1 | yes, main README:202 | yes | maps of any genus, loops and multiple edges allowed; σ, α, φ = σα; vertices, edges, faces as cycles |
| 3.5 | PlanarMaps §1.2 | yes, main README:262 | yes | χ = V − E + F, evenness, χ ≤ 2c through the monodromy orbits; `IsConnected` needs n ≠ 0 (Tau Ceti `PermutationTriple.IsConnected`, Basic.lean:450), so the empty map is not connected and γ = genus is claimed only for connected maps |
| 3.5 (remark) | PlanarMaps §3.5 | yes, main README:1064 | yes | "rotate to the next surviving dart in its old cyclic order" is the first-return rotation; the remark is restricted to a root edge that is not a loop |

## Adversarial pass on the changed statements

I checked the formulas of 3.5 by exhaustive enumeration (scratch script). D has 2m darts, α = (0 1)(2 3)…, and σ runs over all permutations of D, which includes disconnected maps and maps with loops and multiple edges. For every non-loop edge the script checks:
- that the deletion's face permutation is the first return to D′ of τσα, and also of σατ (the two agree), and that the contraction's is the first return of σα;
- the face, vertex and genus formulas;
- that the two darts of a bridge lie in one face.

Up to m = 3 there are 1,105 non-loop cases and all pass; this is the reviewer's count. Up to m = 4 there are 81,745 and all pass.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.5 total genus γ = c − χ/2 ∈ ℕ, = genus if connected | empty map; single edge; one-vertex torus (PlanarMaps 1.2 Check); sphere + torus on 6 darts | empty: c = χ = 0, γ = 0, and genus is not claimed because `IsConnected` needs n ≠ 0; edge: 2·1 − 2 = 0; torus: c = 1, χ = 0, γ = 1 = genus; sphere + torus: c = 2, χ = 2, γ = 1, while `genus` gives the junk 0 | holds; the connectedness restriction is needed | none |
| 3.5 deletion face count | single edge (δ = 2); P₃ end edge (δ = 1); triangle (δ = 0, different faces); theta on the torus (δ = 0, one face); single loop | 1+1−2 = 0 = actual 0; 1+1−1 = 1 = actual 1; 2−1 = 1 = actual 1; 1+1 = 2 = actual 2; loop: formula 2−1−0 = 1, actual 0 | holds for non-loop edges; the loop shows the hypothesis is needed | loop Check added |
| 3.5 contraction face count | single edge; triangle; theta on the torus; single loop | 1−1 = 0 = 0; 2 = 2; 1 = 1; loop: formula 2, actual 0 | holds for non-loop edges | loop Check added |
| 3.5 γ(M∖e) ≤ γ(M) ≤ γ(M∖e)+1, with equality on different faces | theta on the torus; triangle; P₄ middle edge (bridge) | theta: γ 1 → 0 (one face, so equality is not claimed); triangle: 0 → 0 on different faces; P₄: c 1 → 2, χ 2 → 4, γ 0 → 0 | holds; 81,745/81,745 | theta and P₄ Checks added |
| 3.5 γ(M/e) = γ(M) | theta on the torus; single edge; triangle | 1 → 1 (V 2 → 1, E 3 → 2, F 1 → 1); 0 → 0 (component vanishes, c 1 → 0, χ 2 → 0); 0 → 0 | holds; 81,745/81,745 | none |
| 3.5 route: τσα's cycles inside {d, αd} | σ fixes αd only; σ fixes d only; both; neither | τσα(d) = τ(σαd) = τ(αd) = d; τσα(αd) = τ(σd) = αd; both fixed: two fixed points (δ = 2); neither: none, since τσα(d) = αd would need σ(αd) = d, which makes e a loop | matches δ | none |
| 3.5 route: a bridge's darts share a face | P₄ middle edge; all enumerated δ = 0 cases with c' = c + 1 | P₄: face (0 2 4 5 3 1) holds d = 2 and αd = 3; enumeration: no counterexample | holds | none |
| 3.1 "2Γ(σ) = 2γ(M_σ) of 3.5" | edgeless graph on n vertices; K₂; K₄ planar | with i isolated vertices, M_σ has c − i components, n − i vertices, F − i faces, so 2γ = 2c − n + e − F = 2Γ; edgeless: M_σ empty, γ = 0 = Γ; K₂: 0 = 0; K₄: 2·1 − 4 + 6 − 4 = 0 | holds | citation only |
| 3.3 route through 3.5 | K₃,₃ edge contraction (README Check); C₅ → K₃ | contraction keeps γ = 1; deleting one edge of each of the 2 parallel pairs (2 common neighbours) does not raise γ; result K₅ minus two disjoint edges, of rotation genus 0 by the 2/96 count (this lowers γ, which is allowed); C₅: γ 0 → 0 | consistent | citation only |
| 1.4 forest step | S = ∅; singleton S; two members joined | 0 ≤ 1·(0 + 0); 0 < 1; 1 < 2 | holds with the nonempty split | sentence repaired |
| plan 6.1 test | P₁ = K₁; P₂ = K₂; P₅ | widths 0; 1; 1 (edge bags along a path) | holds as restricted | test repaired |

## For the maintainer

- **What changed for other roadmaps.** This round adds nothing to PlanarMaps and drops the planned addition `gap:map-edge-deletion-contraction` (`plan.json` `gaps` is now empty). The package stage therefore has no addition to write for this roadmap. If the maintainers would rather have the map surgery in PlanarMaps, a package-stage fix can move section 3.5 there unchanged, as PlanarMaps §1.8, and cite it from 3.1 and 3.3.
- **Names.** No name another roadmap cites has changed. The consumers listed under Downstream consumers use 1.1, 3.1–3.4, 8.1–8.3 and 9.1, and those keep their ids.
- **Why the lane matters.** The same stage conflict, a design fix that cannot write addition files while a design review asks for them, keeps two other design packages in repeated rounds (RankTestsAndBlockApproximationPartII and ResolutionInPositiveCharacteristic). Here it is resolved inside this roadmap, which the brief's gap rule allows. The general question is still the maintainers' to decide.
- **Elaboration.** None: there is no `Suggested.lean` at the design stage.
