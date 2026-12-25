# Review of PlanarMaps (pull request #7944 at 43e69c7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 198 changed lines since `be860fc`. The change adds one section, 1.8 (maps with stubs, their Euler characteristic, the stub deletion and discs with a boundary), with sixteen Lean declarations, and touches no existing line. Every statement and Check of the section was recomputed on all maps with stubs on at most five darts and on random larger ones, and all hold; the Lean file elaborates and its signatures say what the README says. Accepted, with two small corrections and two format notes, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — A second open pull request adds a section 1.8 to this layer and is to merge first, so this section and every citation of it will be renumbered

Pull request #7764 (EdgeSeparatorsOfMinorSparseGraphs) adds `### 1.8 Deleting and contracting an edge` at the same place, the end of Layer 1, and the description of this pull request puts #7764 before it in the merge order. The second to merge renumbers its addition and its citations: here the section becomes 1.9, and the citations `PlanarMaps §1.8` and `PlanarMaps §§1.2 and 1.8` in `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md` (its Conventions, 2.6, 3.3, 4.4, the Dependencies of Layers 2–4 and the supplier contracts), the `1.8:` docstrings of the sixteen declarations and the description's "§1.8" follow it. The two heads also conflict in `README.md` and `Suggested.lean`, both appending at the same line. After the rebase, the rotation of the stub deletion is the first-return map of `σ` to the darts that are not stubs, which that section states as `IsFirstReturn`; the section may then say so in a clause and list that section on its `*Needs:*` line, or stay as written.

## C02 — The description's summary says that PlanarMaps builds on the new roadmap; it is the reverse

The summary block ends "Later parts and PlanarMaps build on it." At this head PlanarMaps §1.8 needs only 1.1, 1.2 and Tau Ceti's permutation triples, and cites nothing of NoPatchRuleByDiagonalizationPartII; a reader would take the sentence for a dependency of a roadmap on `main` on one that is not. The text that is right is the one the description's prose already has: "It also adds a new section to PlanarMaps, maps with stubs and discs with a boundary", so the block's sentence would read "Later parts build on it, and PlanarMaps receives a section from it."

## N01 — The layer's Dependencies and the list of consumers do not mention the new section

`### Dependencies` of Layer 1 says which section uses which up to 1.7, and `## Downstream consumers` names no user of 1.8. A sentence at the end of each ("1.8 uses 1.1 and 1.2"; NoPatchRuleByDiagonalizationPartII uses 1.8 for its disc criterion and total genus) would let a reader of those lists find the section. The section could also say in a clause how its stubs relate to the stems of the blossoming trees of 3.6 (AP, §§2.1–2.3), the one place in the cited literature where dangling half-edges appear; this is an offer, not a request.

## N02 — Untouched text: the Lean header imports another roadmap's file, and 1.2 writes four Tau Ceti names without their namespace

`Suggested.lean`, line 4, imports `TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested`; a roadmap file is meant to import Mathlib and Tau Ceti modules only. In README 1.2 (lines 270–293) `eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits` and `eulerChar_one` are Tau Ceti's declarations written in short, so they read as names this roadmap declares. Both are for a separate pull request; this change does not touch them.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.8 `eulerChar_eq`: χ = V − E + F | all 3,390 pairs (σ, α) on 0–5 darts; 20,000 random on 6–10 | triple: V + (E+s) + F − (2E+s); equal to V − E + F in every case; n = 0 gives 0 = 0 | holds | none |
| 1.8 stub deletion exists, unique | same; all-stub maps (empty subtype) | first-return of σ is a permutation of the non-stubs in every case; α restricted is a free involution | holds | none |
| 1.8 face clause | same | face permutation of M° at d = first non-stub of φd, φ²d, … for every non-stub d | holds | none |
| 1.8 χ(M) = χ(M°) + 2z | same; four stubs on one vertex | 2 = 0 + 2·1 for the four-stub vertex; equal in all cases | holds | none |
| 1.8 dichotomy for connected M | 1,860 connected of the exhaustive set, 8,616 random | either E = 0, V = 1, or z = 0 with M° connected and χ equal; never neither | holds | none |
| 1.8 `eulerChar_eq_two_iff` | same connected maps; α = 1 with M° on no dart | χ = 2 ⇔ (E = 0 or M° connected with χ = 2); α = 1: χ = 1 − 0 + 1 = 2, M° not connected | holds both ways | none |
| 1.8 χ ≤ 2, χ even (connected) | same | max 2, always even | holds | none |
| 1.8 `IsDiscWithBoundary` | Check 3; b = 1; sublist (0, 2) of the four-stub vertex | (0,1,2) on σ = (0 1 2): yes; (0,2,1): first after 0 is 1 ≠ 2, no; b = 1: return to t₀ always; (0,2): 0→2→0 | definition separates the two orders | none |
| 1.8 Check, loop with two stubs | σ = (0 1 2 3), α = (0 1) | φ: 0→2, 2→3, 3→0, 1→1; V, E, F = 1, 1, 2; χ = 2; z = 0; M° rotation swaps 0, 1; its φ = id | as stated; ασ instead of σα would fix 0 | none |
| 1.8 Check, four stubs | σ a 4-cycle, α = 1 | 1 + 4 + 1 − 4 = 2; stubs as edges: 1 − 4 + 1 = −2 | as stated | none |
| 1.8 maps of 1.1 read as maps with stubs | definitions at both places | both use `PermutationTriple.ofTwo (e.permCongr σ) (e.permCongr α)` with `Fintype.equivFin D` | same triple | none |
| 1.2 (cited by 1.8) `IsPlanar` | definition in the Lean file | connected and χ = 2; a map on no dart is not connected (degree 0) | consistent with the use in `eulerChar_eq_two_iff` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.8 | BelyiMaps 0.1 | on main, `#### 0.1 The carrier` | yes | `ofTwo` with third component `(σ1 σ0)⁻¹` |
| 1.8 | BelyiMaps 0.5 | on main, `#### 0.5 Cycle data` | yes | orbit counts with fixed points, invariance under conjugation and change of type |
| 1.8 | BelyiMaps 0.6 | on main, `#### 0.6 Euler characteristic and genus` | yes | χ, parity, χ ≤ 2 and χ = 2 − 2g for connected triples |

- Scope of the change: one section, no source cited in it; its statements derive from 1.1, 1.2 and the Tau Ceti declarations on its `*Needs:*` line, and the derivation is written out in its Route.
- Source locators checked: none in the changed passage; the seeded sample (1.2–4.5) lies outside the changed and affected text. AP read at its abstract and §2 (AP lines 13, 281–297) for the notion of dangling half-edges.
- Library declarations opened at the pin: `TauCeti.PermutationTriple.ofTwo`, `IsConnected` (`TauCeti/Combinatorics/PermutationTriple/Basic.lean`), `eulerChar`, `even_eulerChar`, `IsConnected.eulerChar_le_two`, `genus`, `IsConnected.two_sub_two_mul_genus` (`EulerCharacteristic.lean`), `TauCeti.orbitCount`, `orbitCount_conj`, `Equiv.Perm.orbitCount_inv`, `Equiv.orbitCount_permCongr` (`TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`): 11, all present with the statements used.
- Cross-roadmap citations resolved: 3 (table above). Dependency check: `depcheck: 138 roadmaps, 680 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: no error, `sorry` the only warning. The sixteen new declarations stand after the namespace with every binder in their own signature; each was read against its README statement (`b ≥ 1` is `[NeZero b]`, indices modulo `b` are `Fin b` addition). None of the three new theorems closes in one tactic: each needs the cycle count of an involution or the first-return argument.
- Duplication: no roadmap on main or open, Mathlib or Tau Ceti states maps whose edge involution has fixed points with a rotation; port maps of PlanarPricesInPositiveCharacteristic §2.2 are the four-valent special case. Record against the merge base: no layer or item removed, 0 lines deleted.
- Downstream use: NoPatchRuleByDiagonalizationPartII 2.6(c) and 4.4(c), 4 clauses: map with stubs → 1.8 `MapWithStubs`; χ = V − E + F → `eulerChar_eq`; no edge or connected stub deletion with the same χ → `stubDeletion_spec`, `eulerChar_eq_two_iff`; ordered stubs on one face cycle → `IsDiscWithBoundary`.
- Filed text: none found.

Source independence: changed passages only; 3 passages of 1.8 compared with 1 source (AP, §2), none shared; 1.8 carries no locator; contents not compared, the change adds, removes and reorders no layer.
Research link: Tutte's census and the Cori–Vauquelin–Schaeffer and Bouttier–Di Francesco–Guitter bijections of Layers 2–3 are the inputs of the scaling limits of random maps (Le Gall–Miermont 2011; Marckert–Miermont 2005); rests on the README's Summary and Downstream consumers.
Scope: mainstream mathematics — the change adds no headline; 1.8 formalises maps with dangling half-edges, the blossoming maps of Albenque–Poulalhon (read as arXiv:1305.1312v3, journal venue not verified from the text), and derives its statements from 1.1–1.2; the headline sources are those of the text on `main`, not re-verified.

Overlap check: read UniformInfinitePlanarTriangulation, BienaymeGaltonWatsonTrees and BrownianSnake on main (the first and third consume PlanarMaps 1.1–2.1 and state no map with stubs), and searched PositiveLabelledTrees, BrownianMap and SurfaceTopology at their open heads for an edge involution with fixed points, stubs and dangling half-edges; nothing shared.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for names of roadmaps the project no longer plans fires on PlanarTopology and SurfaceTopology in the Summary and in Scope and ownership, where they are named as the owners of the topological side that this roadmap leaves out, not as suppliers of any section; the lines are untouched by this change.

## Source issues

- none

## For the human reviewers

- none
