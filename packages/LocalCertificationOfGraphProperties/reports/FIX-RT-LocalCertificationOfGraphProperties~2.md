# FIX-RT-LocalCertificationOfGraphProperties~2

Repair of red-team round 2 (passes a and b) of the package LocalCertificationOfGraphProperties. Neither pass raised a finding: both verdicts are "accepted". Pass a gave two format notes (N01, N02). Pass b gave one small correction (C01) and two format notes (N01, N02). All are applied. Pass a's N02 and pass b's N01 are the same note, so they share one section. The `## For the human reviewers` sections (licence questions) list no finding, and nothing changed because of them.

## RT-LocalCertificationOfGraphProperties~2b/C01 (small correction) — applied

Old (1.7): only "Hence no local test certifies, on the connected port maps with k ≥ 2 ports and inputs in {0, 1}, that exactly one vertex has input 1." New: that filed sentence is kept, and two sentences follow it. The first states the same claim on the nonempty connected port maps, says the route proves it, and says it implies the filed sentence by the API of 1.5. The second says the filed sentence also holds trivially because of the empty map. The route now says "the marked m-cycle has the property, and the 2m-cycle is nonempty and connected".

Evidence that the correction holds:
- By the Conventions, a port map is connected when its underlying graph is `SimpleGraph.Preconnected`. So the map on the empty set is connected.
- The empty map has no vertex of input 1, so it lacks the property.
- Its only labelling is the empty function. That labelling is accepted, because 1.5 defines "accepted" as "accepted at every vertex". This holds even when Λ is empty.
- So soundness fails for every local test on a class that contains the empty map, and the filed sentence asks for no covering argument.

The covering route proves the nonempty form:
- the marked m-cycle lies in P;
- the 2m-cycle with the inputs pulled back is nonempty and connected, and covers it;
- by the first statement of 1.7 the 2m-cycle would lie in P, but it has two marks.

The nonempty form implies the filed one. By the API of 1.5, a scheme on the connected maps restricts to a scheme for P ∩ F′ on the class F′ of nonempty connected maps. F′ is closed under isomorphism, and P ∩ F′ is the same property on F′.

Pattern: I looked for other impossibility statements, and other statements over classes that might contain the empty instance.
- The third Check of 3.2 assumes a class that contains the triangle and the 6-cycle. Its use of 1.7 is real, not vacuous.
- 3.5 already treats the empty instance in its fourth Check.
- 2.1, 2.2, 3.1–3.3 and 3.6 use Mathlib's `SimpleGraph.Connected`, which is nonempty.
- 2.6(c), 4.5 and 4.6 assume exactly one mark or root.
- In 4.3 and 4.8, V empty makes both sides true; it does not make a claim vacuous.

No other change.

## RT-LocalCertificationOfGraphProperties~2a/N02, RT-LocalCertificationOfGraphProperties~2b/N01 (format note) — applied

Old (1.7): "*Needs:* 1.4, 1.5." New: "*Needs:* 1.2, 1.4, 1.5." The route uses the port map of the m-cycle from 1.2. The Layer 1 Dependencies paragraph changes to match: "1.7 uses 1.2 and 1.4–1.5". 1.2 comes before 1.7, so no order changes and no cycle appears (section check below).

## RT-LocalCertificationOfGraphProperties~2a/N01 (format note) — applied

Old (1.5, Lean sentence): "`IdVerifier`, a verifier on the instances with identifiers on every vertex type". New: "… on every vertex type of the lowest universe". The elaborated types confirm this: `IdVerifier : Type u_1 → Type u_2 → Type u_3 → Type (max (max (max 1 u_1) u_2) u_3)` and `IdProperty : Type u_1 → Type u_2 → Type (max (max 1 u_1) u_2)`, where the `1` comes from the binder `⦃V : Type⦄`. The sentence on `IdProperty` and `IdVerifier.HasRadius` says "such instances", so it now carries the same restriction. 4.6 and 4.8 already say this of their own declarations. The Lean sentences of 3.5 and 3.6 use `IdVerifier` and inherit the restriction through 1.5, so they need no edit. No statement changes. As pass a notes, a hypothesis that holds on fewer vertex types makes the theorems of 3.5 and 3.6 stronger.

## RT-LocalCertificationOfGraphProperties~2b/N02 (format note) — applied

Old: `## Exact supplier contracts` listed NoPatchRuleByDiagonalizationPartIII §1.1 as a comparison, but not the two roadmaps on main that the layers also cite for comparison. New: two subsections.
- `### From TauCetiRoadmap.ExpanderConstructions`, with:
  - §1.1: rotation maps on finite V and P, and `adjCount`, symmetric for an involutive R. Port maps (1.2 above) are the involutive rotation maps on vertex types that may be infinite. The entry says that 1.2 uses the Tau Ceti declarations and that this section is on no *Needs:* line.
  - §1.2: the spectral parameter, named in Scope and ownership; not used.
- `### From TauCetiRoadmap.SpanningTreesAndShortestPaths`, with:
  - §3.4: `IsBellman`, `IsBellman.isDist`;
  - §3.6: `exists_shortestPathTree`.

  Both are cited in the Comparison of 4.3 and are used by no route.

Each entry was compared with main:
- SpanningTreesAndShortestPaths "3.4 The Bellman equations": `IsBellman.isDist` assumes that V is finite and that every closed walk of positive length has positive weight. The weights lie in a linearly ordered cancellative commutative monoid. Its Conventions define "finite arrow family" as `[Finite V]` and finite arrow types. §3.4 assumes only V finite, so the entry says "an arrow family on a finite vertex set".
- SpanningTreesAndShortestPaths "3.6 Shortest-path trees": `exists_shortestPathTree` is stated on a finite arrow family whose closed walks at reachable vertices have nonnegative weight.
- ExpanderConstructions "1.1 Rotation maps and adjacency counts" and "1.2 The spectral parameter": rotation maps on `Fintype` V and P (Conventions); the symmetry of `adjCount R` for an involutive R; `secondEigenvalue`.

Pattern: three other roadmaps are cited only in `## Scope and ownership`, as owners of neighbouring objects: BooleanCircuitsAndBitArithmetic §3.1, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2. No section of the layers cites them, so they get no contract entry. All three are open pull requests, so an entry would also add a supplier edge to an open roadmap that nothing uses. The NoPatchRuleByDiagonalizationPartIII §1.1 entry stays because filed §10(a) is carried as that citation.

## Checks run

**Elaboration.** I ran `lake env lean packages/LocalCertificationOfGraphProperties/Suggested.lean` from the content checkout. Result: no error, and 17 warnings "declaration uses `sorry`", one for each of the 17 theorems (lines 67, 146, 156, 166, 176, 190, 253, 260, 267, 316, 324, 332, 340, 413, 422, 431, 441). `Suggested.lean` is unchanged in this round and imports no Tau Ceti module.

**Elaborated signatures.** The Lean file is unchanged, so the 45 recorded signatures of this head stand. I compared them with the README sections this round touched. For N01 I elaborated a scratch copy of the file with `#check @IdVerifier`, `#check @IdProperty` and `#check @IdVerifier.HasRadius` appended. The types are the ones quoted under N01, and `HasRadius : {X : Type u_1} → {Y : Type u_2} → {Λ : Type u_3} → IdVerifier X Y Λ → ℕ → Prop`. No binder is lost, and nothing changed.

**Dependency check** (output, whole):

    depcheck: 97 roadmaps, 408 edges, 0 problem(s)

**Section check** (output, whole):

    sections: 0 finding(s) against bfd89959a6d6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Citations.** `roadmaps resolve` on the README lists no cross-roadmap citation and no Lean name as found nowhere. That includes the new names `adjCount`, `IsBellman`, `IsBellman.isDist` and `exists_shortestPathTree`, which stand in the READMEs of ExpanderConstructions and SpanningTreesAndShortestPaths on main.

No gate failure was listed for this round. `additions.json` stays `{"additions": []}`, and `design/plan.json` is unchanged: it declares no gap.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.7, nonempty form | k = 2 and k = 3, m = 3: triangle marked at v₀, hexagon with v ↦ v mod 3 | triangle: one vertex of input 1, so in P; hexagon: inputs 1 at v₀ and v₃, two vertices, not in P; at k = 3 port 2 is a stub on both sides and the covering takes stub to stub; the covering condition holds at ports 0 and 1 (Checks of 1.4) | true: a sound local test would put the hexagon in P | sentence added |
| 1.7, the filed sentence on the empty map | V = ∅, any k; Λ empty and nonempty | underlying graph empty, `Preconnected` holds vacuously; "∃! v, input 1" false; the empty labelling ∅ → Λ exists also for Λ = ∅ and is accepted at every vertex (none) | the filed sentence holds with no covering, as the added sentence says | sentence added |
| 1.7, nonempty form implies the filed one | F = connected maps, F′ = nonempty connected maps | F′ ⊆ F, closed under isomorphism (an equivalence keeps nonemptiness); P ∩ F′ is "exactly one input 1" on F′ | the implication of the added sentence holds by the API of 1.5 | none |
| 1.5, Lean sentence | `#check @IdVerifier` | `Type (max (max (max 1 u_1) u_2) u_3)`: V ranges over `Type` | sentence true | "of the lowest universe" |
| Contract, SpanningTreesAndShortestPaths §3.4 | the zero-cycle and infinite Checks of §3.4 on main | arrows s → a (5), a ⇄ b (0): solutions for every c ≤ 5, so positive closed walks are needed; infinite chain vₙ₊₁ → vₙ of weight 0 with y = 7 off s: finiteness of V is needed | entry carries both hypotheses | entry added |
| Contract, SpanningTreesAndShortestPaths §3.6 | two parallel arrows s → t of one weight (Check of §3.6) | T contains exactly one of them, one walk from s to t | entry true as worded | entry added |
| Contract, ExpanderConstructions §1.1 | one vertex with two ports: identity and swap (Check of §1.1) | both involutive, adjacency count 2, symmetric 1 × 1 matrix | entry true as worded | entry added |

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.7 | none (1.2, 1.4, 1.5 are this roadmap's) | — | — | the *Needs:* line names no other roadmap |
| Exact supplier contracts | SpanningTreesAndShortestPaths §3.4 | on main, "3.4 The Bellman equations" | yes: `IsBellman`, `IsBellman.isDist` with V finite and closed walks of positive length positive | for comparison (4.3); on no *Needs:* line |
| Exact supplier contracts | SpanningTreesAndShortestPaths §3.6 | on main, "3.6 Shortest-path trees" | yes: `exists_shortestPathTree` | for comparison (4.3); on no *Needs:* line |
| Exact supplier contracts | ExpanderConstructions §1.1 | on main, "1.1 Rotation maps and adjacency counts" | yes: `adjCount`, symmetric for involutive R; finite V and P by its Conventions | for comparison (1.2); Tau Ceti `TauCeti.adjCount`, `TauCeti.isSymm_adjCount` stay under From Tau Ceti |
| Exact supplier contracts | ExpanderConstructions §1.2 | on main, "1.2 The spectral parameter" | yes: `secondEigenvalue` of an involutive rotation map | named in Scope and ownership only |

## Beyond the filed text

- 1.7: one sentence states the impossibility on the nonempty connected port maps, beside the filed sentence. One sentence says why the filed sentence also holds for a trivial reason. The route adds that the marked m-cycle has the property and that the 2m-cycle is nonempty.
- `## Exact supplier contracts`: entries for SpanningTreesAndShortestPaths §§3.4 and 3.6 and for ExpanderConstructions §§1.1 and 1.2, all for comparison.

## For the maintainer

- `Suggested.lean`, `sources.toml`, `metadata.toml`, `additions.json` and `design/plan.json` are unchanged. No name that another roadmap cites has changed.
- The new contract subsections add supplier edges to SpanningTreesAndShortestPaths and ExpanderConstructions. Both are on main, and the dependency check reports no problem.
- Ownership against open pull requests: this round adds no object to what the roadmap owns, so I made no new search beyond the citation resolver at the open heads.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §2(d) | 1.7 | same: the filed statement stands unchanged; two sentences follow it, on the nonempty connected maps and on the empty map (C01 of pass b); its *Needs:* line adds 1.2 |
| §2 (verifiers) | 1.5 | same; only the README's Lean sentence now names the universe of the vertex types |
| Relation to the tree; Owned elsewhere and not restated (SpanningTreesAndShortestPaths §§3.4, 3.6) | 4.3 Comparison; Scope and ownership; Exact supplier contracts | cited: SpanningTreesAndShortestPaths §§3.4 and 3.6, now also listed under the supplier contracts |
