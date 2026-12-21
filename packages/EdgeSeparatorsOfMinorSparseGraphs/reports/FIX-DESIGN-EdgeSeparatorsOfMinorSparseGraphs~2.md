# FIX-DESIGN-EdgeSeparatorsOfMinorSparseGraphs~2

Repair of the design (`packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md` and `design/plan.json`) against the review `REV-DESIGN-EdgeSeparatorsOfMinorSparseGraphs` of f37b8a9. Files changed: `design/README.md` and `design/plan.json`. `sources.toml` is unchanged, since no new source was needed.

## F01 (P2) — disputed

The review asks for `additions.json` and an `additions/` unit for PlanarMaps §1.8. The mathematics and placement are not in dispute. Only the stage is.

**Placement.** The placement and the id are right. On content main (0cd4930), `TauCetiRoadmap/PlanarMaps/README.md` is an active roadmap, not under `Completed/`.
- Its Layer 1 runs from `### 1.1` (line 202) to `### 1.7` (line 465), followed by `### Examples` (502) and `### Dependencies` (509).
- No line of that README mentions `1.8` (grep), so `1.8` is the next free id.
- The open revision of PlanarMaps has no 1.8 either (`roadmaps resolve`: "checked main, #7229"), so the id has no second adder.
- The statement is general map surgery (total genus, first-return deletion and contraction, for maps of any genus). It belongs in the layer of combinatorial maps, not in this roadmap.

**Stage.** This is a design job, and a design cannot write addition files.
- The worker's fix lane gives a DESIGN job exactly three editable files: `design/README.md`, `design/plan.json` and `sources.toml`. It offers `additions.json` and `additions/<slug>.md` only to a package-stage fix (`lanes/fix.py`, `editable` and `ADDITION_FILES`, added only when the stage is "package"). This brief lists the same three files and nothing else.
- The design lane's planning rule for supplier gaps (prompt section `design-gaps.add`) reads, in substance: a `gap:<slug>` prerequisite with a `gaps` entry is "planning, not a contract". The package writes each entry as a supplier addition, and the design's README lists the planned addition under its supplier in Exact supplier contracts as a section the package adds.
- This brief also names the planned statement as `gap:map-edge-deletion-contraction` for PlanarMaps Layer 1.
- The design does all of this: `plan.json` has the `gaps` entry (slug, needs, supplier, section `Layer 1: combinatorial maps`), and the README describes §1.8 in full under `### From TauCetiRoadmap.PlanarMaps`.

**The section check.** The only section findings are the two lines the planned id produces:
- On content main: `UNRESOLVED: …README.md:292: PlanarMaps §1.8` and `…:353: PlanarMaps §1.8`.
- On a scratch clone of content at 0cd4930 whose PlanarMaps README has a placeholder `### 1.8` unit appended at the end of Layer 1, the same README gives `sections: 0 finding(s)`. That clone is the negative control.
- So the UNRESOLVED lines come from staging alone, and they disappear when the package writes the unit.

**What changed.** The part of F01 that a design can carry is applied. The §1.8 contract under Exact supplier contracts now names the unit's prerequisites (PlanarMaps §§1.1–1.2 and the two Tau Ceti transposition lemmas, "and nothing else"). This matches the `needs` of the `gaps` entry.

**For the maintainer.** Which stage writes addition files is the same disagreement REV-DESIGN-RankTestsAndBlockApproximationPartII~7 flagged for a maintainer. I have not marked this finding not actionable, because the worker refuses that for a gap finding.

## F02 (P2) — applied

Confirmed at the pin. `Graph.Compatible` (Mathlib `Combinatorics/Graph/Basic.lean:428`) asks that shared edges have the same links. The review's example (one edge name e on {0,1} and on {2,3}) has disjoint vertex sets and is not compatible.

Old → new, 1.3: "multigraphs with disjoint vertex sets, so that they are compatible" → "on the same vertex and edge types with disjoint vertex sets and disjoint edge sets", compatible by `Graph.Compatible.of_disjoint_edgeSet` (Basic.lean:455). The new text says vertex-disjointness alone does not suffice and adds a "Shared edge names" Check.

Kept in step with this: the 1.3 Needs line, the Mathlib supplier contract, and `plan.json` 1.3 (statement, hypotheses, prerequisites, new test). No other union statement in the roadmap.

## F03 (P2) — applied

Old → new, overview:
- *Separators*: "Let h ≥ 1". The Joret–Lochet–Seweryn bullet now has "Let t ≥ 3", "maximum degree at most Δ" and "for every vertex weight under which no vertex weighs more than half the total", as in 7.4.
- *Division*: reals β, γ ≥ 0 and ε > 0, the vertex form with its every-weight hypothesis, and the edge form with admissible-weight separators and w(v) ≤ εW, as in 10.2(a)–(b).

Same pattern elsewhere: `plan.json` 10.2(b) lacked the admissible-weight hypothesis on the class and now has it. 7.1, 7.4 and 10.2 in the README already had their hypotheses.

## F04 (P2) — applied

Confirmed at the pin. `SimpleGraph.dist` is `(edist u v).toNat` (`Metric.lean:210`), and `dist_eq_zero_of_not_reachable` (line 268) makes unreachable pairs have distance 0.

Old → new, 5.1 route: "measure distances … (`SimpleGraph.dist`)" → d(u) = 1 + least `SimpleGraph.edist` from the first copy of A₁, ∞ when unreachable or A₁ is empty. The route now uses `SimpleGraph.edist_eq_top_of_not_reachable` and `SimpleGraph.exists_walk_of_edist_eq_coe`, and the layers are {d = j} for 1 ≤ j ≤ ⌈r⌉. This follows AST Lemma 2.1's proof, which assigns ∞ to the unreachable case (AST line 208).

Also changed: the Needs line and the Mathlib contract. There is a new "Unreachable sets" Check, and `plan.json` 5.1 has new prerequisites, API text and a test. The theorem itself is unchanged. Nothing else in the roadmap uses `SimpleGraph.dist`.

## F05 (P2) — applied

Confirmed. `SimpleGraph.IsTree` is connected and acyclic (`Acyclic.lean:56`), so K₁ is a tree, and 6.1 gives tw(K₁) = 0.

Old → new, 6.2 Check: "A tree has treewidth 1" → "A tree with at least two vertices has treewidth 1 …; the tree K₁ has treewidth 0 (6.1), and both give its one vertex". The `plan.json` 6.2 test now says the same. Elsewhere, 6.1 already says "forests have treewidth at most 1" and "the path on n ≥ 2 vertices".

## F06 (P2) — applied

Confirmed. With X = ∅ the old statement made ∅ a part, and {V(G)} = {∅} when n = 0.

Old → new, 6.3 *Adding a part*: X ⊆ V(G) is now nonempty with |X| ≤ p. H is a (k, p)-partition of G[V(G) ∖ X] rooted at {X₁,…,X_h}, h ≤ k, and no edge of G joins X to a vertex outside X ∪ X₁ ∪ … ∪ X_h. The conclusion is a partition of G.

The One part Check is restricted to n ≥ 1, and n = 0 takes the empty partition. A new Check uses the review's K₁ example. The `plan.json` 6.3 statement, API and tests are updated to match. The uses in 7.3 ("add E_i back as a part (6.3)") meet the new hypotheses: each E_i is nonempty, and when A_i = ∅ no edge of E_i meets C.

## F07 (P2) — applied

Confirmed with 40-digit arithmetic: (1 − 1/1600)^1600 = 0.3677644488986117… > 0.36776.

Old → new, 9.2 Check: "≤ 0.36776 < e^(−1) = 0.36788" → "< 0.36777 < e^(−1) = 0.367879… < 1/2". The Check now records that the values increase with c and that the maximum is 0.3677644… at c = 200. The `plan.json` 9.2 test is updated.

Other numerical Checks recomputed:
- 9.1: λ^4096 = 0.0399544… < 1/16.
- 10.1: 2 + √2 = 3.414213…
- 10.3: 44.72136…, 152.68827… and 215.93383…

Each matches its stated rounding.

## Small corrections and format notes

- **C01** (applied). The Empty labels Check (1.1) now says that counting all labels weakens this one inequality to 6 ≤ 6. The |T| variant still rejects K₄ through T⁺ (6 > 4), and for c ≥ 0 the two predicates agree. Proof: empty parts add no joined pair, and |T⁺| ≤ |T|. The `plan.json` test is updated.
- **C02** (applied). Conventions, Formal statements: the list now includes 7.4 and 10.2(a)–(c).
- **C03** (applied). The local minor model is restated "in this roadmap's own namespace, with the field names of §11.3 …, so that it agrees field by field with the `MinorModel` of §11.3, which remains its owner". Checked: `TauCetiRoadmap/LaplacianSpectraAndSpanningTrees/Suggested.lean:739–747` declares these fields in that roadmap's namespace, and neither Tau Ceti nor Mathlib has a graph `MinorModel` at the pins.
- **N01** (applied). The README's two consumer entries and the three `plan.json` consumer entries lose "a filed target". The Scope sentence on surface topology no longer says "under review and not on main … once it is on main".

## The adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| overview, JLS bullet | K₁, uniform w, t = 3; K₁, w = 0; edgeless, m = Δ = 0 | uniform: w(v) = 1 > W/2 = 1/2, so excluded; w = 0: bound 0, component weight 0 ≤ 0; edgeless admissible: F = ∅, components ≤ W/2 | holds with the hypotheses | t ≥ 3 and the weight clause added |
| overview, Division (edge) | K₁, w = 1, ε = 1/2 | w(v) = 1 > εW = 1/2, so excluded; with w = 0, 0 ≤ 0 | holds with w(v) ≤ εW | clause added |
| overview, Division (vertex) | K₁, w = 1, ε = 1/2, β = 1, γ = 0 | X = {v} has no flap, 1 ≤ (2+√2)·√2 = 4.83 | holds | none |
| 1.3 union, both directions of the hypothesis | shared name e on {0,1}, {2,3}; distinct names | IsLink e 0 1: true in G, false in G′, so incompatible; union of two edges: 4 singletons 2 ≤ (1/2)·4, 3 members ≤ 1 ≤ 1.5, 2 members 1 ≤ 1 | (1/2, 0) = (1/2, 0 + 0) | disjoint edge sets added; compatible + vertex-disjoint ⇒ edge-disjoint, so nothing is lost |
| 1.3 Constants add, recomputed | two K₄ via `Graph.ofSimpleGraph` | edge sets disjoint automatically; 12 ≤ 8 + 4, 12 > 8 + 2 | unchanged | none |
| 5.1 route | two isolated vertices, k = 2, r = 1; A₁ = ∅; P₄ ends, r = 2 | d(v) = ⊤ > 1, layer {d = 1} = {u}, Z = {u} or ∅, both ≤ 2; A₁ = ∅: d ≡ ⊤, Z = ∅; P₄: d(end) = 4 > 2, layers sizes 1, 1, so Z of 1 ≤ 1·4/2 | route correct | edist route |
| 5.1, r < 1 and k ≥ 2 | n = 3, r = 1/2 | Z = V(G), 3 ≤ 1·3/(1/2) = 6 | unchanged | none |
| 6.2 Trees Check | K₁, P₂, P₃ | tw 0, 1, 1; bags 1, 2, 2 against centroid 1, 1, 1 | correct for n ≥ 2, K₁ separate | restricted |
| 6.3 Adding a part | K₁ + X = ∅; K₁ + isolated x, h = 1, k = 1; h = 0 | ∅ part refused; {{v},{x}}, H = K₂, tw 1 ≤ 1, parts 1 ≤ 1; h = 0: X isolated in H, tw unchanged | holds with nonemptiness | hypotheses added |
| 6.3 One part | n = 0, n = 1, n = 3 | n = 0: empty partition, tw 0, blow-up bag (0+1)⌊0⌋ = 0; n = 1, 3: one bag of 1, 3 vertices | holds | n ≥ 1 split |
| 7.3 uses of 6.3 | A_i = ∅ case | edges of E_i meeting C lie between C and some U_j, so in E_j, so j = i, so A_i ≠ ∅, a contradiction; hence no E_i edge meets C, and its line-graph neighbours lie in the rooted parts | hypotheses met | none |
| 9.2 decay | c = 1, 2, 200 | 0.3436089…, increasing, 0.3677644… < 0.36777 < 0.3678794… | holds | bound 0.36777 |
| 1.1 Empty labels | K₄ on 6 labels, T, T⁺ | T: 6 ≤ 6 under the variant; T⁺: 6 > 4 under both | variant also rejects, equivalent for c ≥ 0 | Check reworded |
| plan 10.2(b) | heavy vertex, ε = 1/2 | the edge separators are only assumed for admissible w′; reweighting as in the README route | consistent with README | hypothesis added |

## Checks

Dependency check (the brief's command):

```text
candidate: EdgeSeparatorsOfMinorSparseGraphs is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 224 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (the brief's command, against content main 0cd4930):

```text
UNRESOLVED: TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md:292: PlanarMaps §1.8: not in the README
UNRESOLVED: TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md:353: PlanarMaps §1.8: not in the README
sections: 2 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the two citations of the planned PlanarMaps §1.8 (3.1 and 3.3), the same two lines as before this round, at shifted line numbers. The same README against a scratch clone of content with a placeholder `### 1.8` unit at the end of PlanarMaps Layer 1 gives `sections: 0 finding(s) against f6c2249d1f45`. See F01.

`roadmaps resolve` on the README lists only `PlanarMaps §1.8` (planned) and no Lean name found nowhere. The tool did not check names outside TauCetiRoadmap on this host, so the new Mathlib names were checked by hand at the pin:
- `SimpleGraph.edist` (`Mathlib/Combinatorics/SimpleGraph/Metric.lean:54`);
- `SimpleGraph.edist_eq_top_of_not_reachable` (line 86);
- `SimpleGraph.exists_walk_of_edist_eq_coe` (line 115);
- `Graph.Compatible.of_disjoint_edgeSet` (`Mathlib/Combinatorics/Graph/Basic.lean:455`).

All are in the namespaces written.

This is a design: there is no `Suggested.lean`, so no elaboration and no `#check @name` binder comparison could be run. No gate failures were listed for this round.

## For the maintainer

- **F01 staging.** Whether a design repair or the package writes `additions/` units is a recurring point between reviews and repairs. The worker gives addition files only to package-stage fixes. A maintainer's decision would stop it bouncing.
- **No new target, no new owner.** Ownership against open pull requests needed no new check this round: the repairs add hypotheses and Checks only. No cross-roadmap citation was added or changed, apart from the existing planned PlanarMaps §1.8.
- **No renames.** No name that another roadmap cites changed.
- **Downstream consumers.** The consumers named (NoPatchRuleByDiagonalization Parts II, III and IX) read 1.1, 3.1–3.4, 8.1–8.3 and 9.1, none of which changed in substance. The one exception is the 9.2 Check value, which no consumer uses.
