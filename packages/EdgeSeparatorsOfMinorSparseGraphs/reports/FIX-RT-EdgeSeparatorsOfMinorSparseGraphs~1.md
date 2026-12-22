# FIX-RT-EdgeSeparatorsOfMinorSparseGraphs~1

Repair of red-team round 1 (passes a and b). Both passes raise one finding, the same one: the
restated Lemma 2 of [AKS] in 2.2 is false for the graph with no vertex. It is settled once below.
The small corrections are applied. One format note, raised by both passes, is disputed because
the worker's section check refuses it. The other format notes are applied.

## RT-EdgeSeparatorsOfMinorSparseGraphs~1a/F01, RT-EdgeSeparatorsOfMinorSparseGraphs~1b/F01 (P2) — applied

Old (2.2, first Prove item): "Let H be a graph on at most N vertices with minimum degree at least
N/6". New: "Let H be a graph with at least one vertex and at most N vertices, in which every vertex
has degree at least N/6". Added the negative-control Check "Lemma 2 needs a vertex". The route of
Theorem 1 now says where the hypothesis holds.

**Verification.** The finding is right. Take H with no vertex, N ≥ N₀, s = 1 and A₁ = ∅. Every
hypothesis of the old wording holds, and the degree condition holds vacuously. B ⊆ V(H) = ∅ forces
B = ∅, which does not meet the complement of A₁, because that complement is empty. The source
states the lemma without the hypothesis ([AKS] Lemma 2, p. 1; AKS line 29). Its proof uses
|V| > δ(H) ≥ n/6 for Pr[B ⊆ A_j] = (|A_j|/|V|)^s < (6|A_j|/n)^s (AKS line 63), and that needs a
vertex. Under the new wording the instance fails the hypothesis. With a vertex, |V(H)| ≥ δ(H) + 1 > N/6,
which is the inequality the proof uses. I wrote the degree condition as "every vertex has degree at
least N/6", so the reading is fixed and no junk value of a library minimum degree enters.

**The use is unaffected.** [AKS] applies the lemma with H := H_i and n := 2d (AKS line 115). There
H_i is connected and has every degree above d/3 = (2d)/6 (AKS lines 111–112). So H_i has a vertex
and meets the new hypothesis. The route sentence of 2.2 (Theorem 1, second bullet) now says this in
one sentence. The statement of Theorem 1 (`exists_hasMinor_completeGraph_of_density`) already has
n ≥ 1 (`[Nonempty W]`), and it is unchanged.

**Pattern.** I searched the README, `Suggested.lean` and the addition for other minimum-degree
hypotheses and for "every vertex" conditions on a graph that might be empty:
- The route of 2.1 (the neighbourhood of a non-isolated vertex) and the route of Theorem 1 in 2.2
  (the neighbourhood of a vertex of the minimal minor, whose degree exceeds d) both apply them to
  graphs with a vertex.
- The density statements (2.1, 2.2 Theorem 1, and the strict form of the consequence) all carry
  n ≥ 1. In Lean they carry `[Nonempty W]`.
- The "degrees at most Δ" hypotheses of Layers 7–10 are upper bounds, and they are harmless on an
  empty graph.

No other occurrence.

## RT-EdgeSeparatorsOfMinorSparseGraphs~1a/C01 (small correction) — applied

3.3 route: "it suffices to treat four steps" → "it suffices to treat three steps". LaplacianSpectraAndSpanningTrees §11.3 (minors in steps, on main) lists exactly three steps: deleting an edge, deleting an isolated vertex, contracting an edge. The three bullets of the route treat those three steps.

## RT-EdgeSeparatorsOfMinorSparseGraphs~1a/C02, RT-EdgeSeparatorsOfMinorSparseGraphs~1b/C01 (small correction) — applied

7.3 Needs: "1.2, 6.1, 6.3, 7.2" → "1.2, 5.2, 6.1, 6.3, 7.2". Layer 7 Dependencies: "7.3 uses 1.2, 6.1, 6.3 and 7.2" → "7.3 uses 1.2, the coveys of 5.2, 6.1, 6.3 and 7.2". 7.3(a) takes a covey, which 5.2 defines. 5.2 needs only 1.2 and 5.1, so the edge adds no cycle. The section check confirms this (0 findings).

## RT-EdgeSeparatorsOfMinorSparseGraphs~1a/C03 (small correction) — applied

Mathlib contracts: "`Mathlib/GroupTheory/Perm/Cycle/Basic.lean`: `Equiv.Perm.SameCycle`; `Function.Involutive.toPerm`" → "… `Equiv.Perm.SameCycle`; `Mathlib/Logic/Equiv/Basic.lean`: `Function.Involutive.toPerm`". At the pin, `Function.Involutive.toPerm` is defined in `Mathlib/Logic/Equiv/Basic.lean` (namespace `Function.Involutive`, line 768) and `Equiv.Perm.SameCycle` in `Mathlib/GroupTheory/Perm/Cycle/Basic.lean` (line 54).

## RT-EdgeSeparatorsOfMinorSparseGraphs~1a/N01, RT-EdgeSeparatorsOfMinorSparseGraphs~1b/N01 (format note) — disputed

The notes ask for the Needs lines of 3.1 and 3.3 to cite `PlanarMaps §§1.1, 1.2 and 1.8` and
`PlanarMaps §1.8`. I made exactly that edit and ran the brief's section check. It refused both
lines:

```
UNRESOLVED: TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md:312: PlanarMaps §1.8: not in the README
UNRESOLVED: TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md:375: PlanarMaps §1.8: not in the README
sections: 2 finding(s) against 7a5fe9e67317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check reads the supplier on main and applies none of the package's additions. So
§1.8, which this package adds to PlanarMaps, is "not in the README" for it until the port, and an
UNRESOLVED line is a defect under the brief. Both Needs lines keep the layer citation
`PlanarMaps Layer 1 (deleting and contracting an edge of a map, the section this roadmap adds at
the end of that layer)`. The section check accepts that form, and it names the unit unambiguously.
After reverting, the check reports 0 findings again. Everywhere outside the Needs lines, the README
cites the unit as `PlanarMaps §1.8`: the layer guide, the routes, the Dependencies, Scope and the
contracts. At the port, when PlanarMaps has the unit, the two lines can take the `§1.8` form. That
is a change for the porter, not one this package can make now.

## RT-EdgeSeparatorsOfMinorSparseGraphs~1a/N02 (format note) — applied

Conventions, "The formal library": "OAI26lib is the formal library of …" → "OAI26lib, called the collection below, is the formal library of …". Also "for port maps, with fixed constants" → "for port maps, its multigraphs of degree at most 4, with fixed constants". The degree 4 is the four ports of the collection's carrier (`Port` sums to 4, OAI26lib line 173), as the Scope already says.

## RT-EdgeSeparatorsOfMinorSparseGraphs~1b/C02 (small correction) — applied

- Route of the consequence in 2.2. Old: "satisfies d ≤ t⁴, so …". New: "satisfies d ≤ t⁴. For t ≥ 4, d ≤ 20t√(ln t) + 1 ≤ 21·t^(3/2) ≤ t⁴ …; at t = 3, d = 63 ≤ 81. So ln d ≤ 4 ln t, and …".
- Filed Checks restored: K_(t−1) in 2.1; growth for fixed t, with 3⌊√(mΔ) + Δ⌋ at t = 4, in 7.4.

## RT-EdgeSeparatorsOfMinorSparseGraphs~1b/C03 (small correction) — applied

`division_weighted_edge` and `division_size_edge` changed in two ways:
- `hsep` now applies to members with `V(G').Finite → E(G').Finite → …`;
- each theorem gains `(hE : E(G).Finite)`.

This is the README's "class of finite multigraphs" (10.2, Conventions). The statements stay true, because the route applies `hsep` only to induced subgraphs of G, and every edge of G.induce D is an edge of G.

**Pattern.** Every other theorem of the file that counts edges with `Set.ncard` already makes those edges finite:
- `exists_balanced_edge_separator_of_nonloopIncidenceCount_le` and `exists_connected_partition` carry `hE`;
- `exists_balanced_edge_separator` and the density theorems are on a `Fintype`;
- quotients are on a `Finset`.

`division_weighted_vertex` counts only vertices of the finite V(G), so it needs no change.

## RT-EdgeSeparatorsOfMinorSparseGraphs~1b/C04 (small correction) — applied

Conventions: "7.1, 7.4, 9.2 and 10.2(a)–(c)" → "7.1, 7.4, 9.2, 10.2(a), (b) and the edge form of 10.2(c)". The module docstring of `Suggested.lean` had the same pattern, "(README 10.2(a)–(c))". It now reads "(README 10.2(a), (b) and the edge form of 10.2(c))".

## RT-EdgeSeparatorsOfMinorSparseGraphs~1b/N02 (format note) — applied

Added one "From Tau Ceti" contract: `TauCeti/Combinatorics/SimpleGraph/StrongProduct.lean`, with `SimpleGraph.strongProd` (the strong product of LovaszThetaFunction §3.1) and `SimpleGraph.eq_or_strongProd_adj_iff`, used in 6.3. Both are at the pin, lines 83 and 99. For consistency, the Needs line of 6.3 names both after its LovaszThetaFunction §3.1 citation, which stays.

## Checks run

- **Elaboration.** `lake env lean packages/EdgeSeparatorsOfMinorSparseGraphs/Suggested.lean` was run from the content checkout. It gave no error. There were 11 warnings, each "declaration uses `sorry`", one per theorem.
- **Signatures.** A scratch copy of the file had `#check @name` for all 22 declarations. I elaborated it once and read every type.
  - The two changed theorems now show `G'.edgeSet.Finite →` inside `hsep` and `G.edgeSet.Finite →` after `G.vertexSet.Finite`. This agrees with 10.2(b) and (c).
  - The other 20 are unchanged against the elaborated signatures supplied with the job.
  - The file has no `variable` block, so no binder can be lost.
- **Dependency check:** `depcheck: 71 roadmaps, 251 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line.
- **Section check:** `sections: 0 finding(s) against 7a5fe9e67317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. This is the final README. The trial with the N01 wording gave the 2 UNRESOLVED lines quoted above.
- **Full gate on a scratch copy** of README, `Suggested.lean` and `metadata.toml`:
  - every check is 0 (latex, tex, residue, statement-hygiene, readme-ids-missing, imports, layer-ids, target-ids, depcheck and the rest);
  - `git=1`, because the scratch directory is not a repository;
  - the section check was skipped there, and it was run separately above.
- **Gate failures listed in the brief:** none.

## Adversarial pass on what changed

| statement | instances | values on each side | result | change |
|---|---|---|---|---|
| 2.2 Lemma 2, old wording | V(H) = ∅, s = 1, A₁ = ∅ | hypotheses: 0 ≤ N vertices, degrees vacuous, 1 ≤ N/√(ln N), 0 ≤ N·e^(−√(ln N)/3); conclusion: B = ∅ misses V ∖ A₁ = ∅ | false | F01 |
| 2.2 Lemma 2, new wording | same instance; s = 0 on any H with a vertex; H = K_m, m ≤ N, m − 1 ≥ N/6 | V(H) = ∅ now fails the hypothesis; s = 0: B = ∅ works; K_m has m > N/6, so (|A_j|/m)^s < (6|A_j|/N)^s | consistent with the source's proof | none |
| Lemma 2, source's bound | ln N = 10⁵, s = 3.1√(ln N) | 6^s·e^(−s√(ln N)/3) = N^(3.1 ln 6/√(ln N) − 3.1/3) = N^(−1.0158) < 1/N | holds for large N, as N₀ allows | none |
| 2.2 route, Lemma 2 applied to H_i | N = 2d | \|V(H_i)\| ≤ 2d = N; H_i connected, so nonempty; δ(H_i) > d/3 = N/6; \|A_j\| ≤ 2d·e^(−√(ln 2d)/3) | hypotheses met | route sentence added |
| 2.2 consequence, d ≤ t⁴ | t = 3, 4, 5, 10, 100, 10⁵ | 20t√(ln t) = 62.889, 94.193, 126.864, 303.485, 4291.93, 6786140.4; d = 63, 95, 127, 304, 4292, 6786141; 21t^(3/2) (t ≥ 4) = 168, 234.8, 664.1, 21000, 6.64·10⁸; t⁴ = 81, 256, 625, 10⁴, 10⁸, 10²⁰ | d ≤ 21t^(3/2) ≤ t⁴ for t ≥ 4; t = 3: 63 ≤ 81 | route completed |
| ln d ≤ 4 ln t; ratio ≥ t | same t | ln d = 4.143, 4.554, 4.844, 5.717, 8.365, 15.730 against 4.394, 5.545, 6.438, 9.210, 18.421, 46.052; ratio 3.095, 4.452, 5.770, 12.714, 148.4, 171101 | holds | none |
| 2.1 Check K_(t−1) | t = 3, 4, 5, 10 | edges 1, 3, 6, 36 against 2^(t−3)(t−1) = 2, 6, 16, 1152; t − 2 < 2^(t−2): 1 < 2, 2 < 4 | holds; constant (t−2)/2 at t = 4: K₃ has 3 ≥ 1·3 edges, no K₄ minor, so refuted | Check added |
| 7.4 Check, growth | t = 4, n = 100, Δ = 4 and Δ = 50; t = 3; n = 0 | via 2.1 (m < 2n): 96.85 and 450.0; via degrees (m ≤ Δn/2): 96.85 and 1210.66; t = 3: bound 2Δ = 2(0 + Δ), so "at most" (equality); n = 0 excluded (m < 0 false) | holds as worded | Check added |
| 7.4 at t = 4 | formula | (t − 1)⌊√((t − 3)mΔ) + Δ⌋ = 3⌊√(mΔ) + Δ⌋ | holds | Check added |
| 10.2(b) Lean with `hE` | G with E(G) infinite; G finite and D ⊆ V(G); 𝒢 = ∅; W = 0 | excluded by `hE`; E(G.induce D) ⊆ E(G) finite, so `hsep` applies; vacuous; F = ∅, components weigh 0 ≤ 0 | true | binders added |
| 10.2(c) Lean with `hE` | r < 1 and one vertex with infinitely many loops in 𝒢; r ≥ n | that member no longer constrains `hsep`, and `hE` excludes it as G; F = ∅ | true; the old form was true only vacuously there (1 ≤ 1/2 fails) | binders added |
| 3.3 three steps | LaplacianSpectraAndSpanningTrees §11.3 | delete an edge, delete an isolated vertex, contract an edge: 3 bullets | agrees | wording |
| 7.3 needs 5.2 | cycle test | 5.2 needs 1.2, 5.1; 7.3 is later | no cycle (section check 0) | Needs |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | unchanged Needs; only a Check added |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | `IsMinor.trans`; unchanged Needs |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | minors in steps: exactly the three steps the route now names |
| 3.3 | PlanarMaps Layer 1 (the added §1.8) | the package's addition, unchanged | yes | form kept, see N01 |
| 6.3 | LovaszThetaFunction §3.1 | yes, main | yes | `strongProd`; Tau Ceti's `SimpleGraph.strongProd` and `eq_or_strongProd_adj_iff` added beside it, at the pin |

## For the maintainer

- No Lean name changed, and none was added or removed. Two theorems gained binders: `division_weighted_edge` and `division_size_edge`, each with `E(G').Finite →` in `hsep` and `hE`. No roadmap cites them.
- The addition PlanarMaps §1.8 (`additions/`, `additions.json`) is unchanged.
- The two Needs lines of 3.1 and 3.3 cite it as `PlanarMaps Layer 1 (…the section this roadmap adds…)`, because the section check does not apply package additions. After the port they can read `PlanarMaps §1.8`.
- Ownership against open pull requests: unchanged by this round, since no new object was introduced.

## Beyond the filed text

- The hypothesis "at least one vertex" on Lemma 2 of [AKS], and a sentence in the route of Theorem 1 saying that H_i meets it.
- The negative-control Check "Lemma 2 needs a vertex".
- The Tau Ceti strong-product contract and its names on the Needs line of 6.3.
- Edge-set finiteness binders in two Lean statements.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2 (a), (b) | 2.1, 2.2 | same. (a) and (b) are unchanged as statements. Lemma 2 of [AKS] is named by the filed route of (b), not stated there, so the hypothesis added to it changes no filed statement. The filed argument for d ≤ t⁴ (20t√(ln t) + 1 ≤ 21·t^(3/2) ≤ t⁴ for t ≥ 4; 63 ≤ 81 at t = 3) is now in the route, and the filed by-hand Check on K_(t−1) is in 2.1. |
| §3 | 3.3 | same: only the route's count of steps |
| §6 | 7.3, 7.4 | same. The filed Check (growth like √(Δn) via §2(a), and 3·⌊√(mΔ) + Δ⌋ at t = 4) is restored in 7.4. |
| §9 | 10.2(b), (c) | same: the Lean binders now match the filed "finite multigraphs" |
