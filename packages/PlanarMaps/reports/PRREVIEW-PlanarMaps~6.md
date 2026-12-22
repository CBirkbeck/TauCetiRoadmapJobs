# Review of PlanarMaps (pull request #7764 at 473b646)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 188 changed lines since `fede61a`. I checked the added §1.8 (deletion and contraction of a non-loop edge, the total genus, the first-return map) and its eight Lean declarations. I checked each clause and Check by hand, and the clauses, the components paragraph and the route identities by brute force on 27,692 non-loop edges of random maps, with no failure; I also checked its Tau Ceti citations at the pin, the signatures, the dependency and section checks and the elaboration. Accepted with no finding: there are four small corrections and six format notes, none blocking; two of the corrections and four of the notes concern untouched text and are carried over from the previous review. Nothing is left for a human to decide.

## C01 — The ribbon-graph paragraph of 1.8 cites "the clause on the components of `M / e`", but no clause list has one

A reader cannot tell whether the change in the number of components is a target of `edgeContraction_spec` or only a step of the route. The clause lists of `edgeDeletion_spec` and `edgeContraction_spec` (README lines 528–536, and both Lean statements) say nothing about `componentCount`. The statement about components is a plain paragraph (lines 538–540), and the paragraph at lines 576–579 calls it "the clause on the components of `M / e`". The paragraph is true (my random test checks it in every case).

The paragraph would need to say which it is. If it is a target, add it to the clause list. If not, the paragraph at lines 576–579 would read "gives, on the component of `e`, the statement on the components of `M / e`, which the total-genus clause uses".

## C02 — The first-return map of 1.8 is the `firstReturn` of UniformInfinitePlanarTriangulation 1.1, and neither text says so

This leaves the library with two definitions of one map. UniformInfinitePlanarTriangulation 1.1 (on main) defines `firstReturn f S d`, the first `f^(k+1) d` in `S`. It also proves that the first return of `σ` to a set of darts closed under `α` carries a submap that is unique up to isomorphism. On a finite dart type that map is the `ρ` of `IsFirstReturn σ (· ∈ S) ρ` (1.8, line 511), and `M ∖ e` is that submap for `S = D ∖ {d, α d}`. UniformInfinitePlanarTriangulation needs PlanarMaps 1.1, 1.5 and 1.6, so 1.8 cannot cite it, and stating the notion here is right: the notion moves down to the earlier roadmap.

What is missing is the link that leaves one owner. Either of two changes would add it: a sentence after the definition in 1.8 saying that on finite dart types UniformInfinitePlanarTriangulation's `firstReturn` restricts to this map, or a later revision of UniformInfinitePlanarTriangulation 1.1 that cites PlanarMaps §1.8 for the finite case.

## C03 — Untouched text: README lines 82, 1987 and 1994 still name PlanarTopology and SurfaceTopology, which the project has dropped

A reader who looks for these names finds neither roadmap on main. Line 1994 also says what "SurfaceTopology Layer 2 can cite", which plans another roadmap's content. The mathematics there is right; only the names need to change. Possible wording:
- line 82: "The relations with the topology of surfaces, with GeometricTopology and with Foams and KhovanovHomology";
- line 1987: open the bullet with "**The topology of maps.**";
- line 1994: "A presentation of surfaces by generalized maps converts to and from this carrier and cites 1.1 for it."

## C04 — Untouched text: README 1.3, line 310 — invariance is proved for `relabel` but never for `transport e`, which every class-level statement uses

The closures of 2.3 and 2.5 and the isomorphism of 3.6 reach `Fin (2n)` or `Fin (4n)` through `transport e`, and no item says that `transport e` preserves anything. One clause in the first bullet of 1.3 would cover it: "relabelling, and likewise `transport e` with the bijections of cells that `e` induces, preserves `V`, `E`, `F`, degrees, connectedness, genus, planarity, bipartiteness and (1.6) distances".

## N01 — The last Check of 1.8 (lines 602–603) reports a random experiment, and no Check tests a pendant edge

A reader cannot redo a sample of 20,000 random maps or confirm the count 80,116. The Checks also cover `δ = 0` and `δ = 2` but never `δ = 1`. That bullet could become the path of two edges with the edge at a leaf deleted. The deletion has `V = 3 − 1 = 2` and `F = 1 + 1 − 1 = 1`, and the contraction has `V = 2` and `F = 1`, with total genus `0` throughout.

## N02 — `### From Tau Ceti` in the Exact supplier contracts does not list the Tau Ceti lemmas that 1.8 adds

These are `TauCeti.orbitCount_swap_mul_add_one_of_not_sameCycle`, `TauCeti.orbitCount_swap_mul_of_sameCycle` and `TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle` (`TauCeti/GroupTheory/Perm/SwapFactors.lean`), and `TauCeti.isPretransitive_closure_swap_mul_swap_mul` (`TauCeti/Combinatorics/RibbonGraph/Contraction.lean`). An entry there would keep the contract list exact.

## N03 — Untouched text: `Suggested.lean` line 4 imports another roadmap's module

The import is `TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested`. The form rule allows only Mathlib and `TauCeti.*` modules, but nothing in Layers 2–4 can be stated without that roadmap's `PlaneTree`.

## N04 — Untouched text: README 1.2, lines 270–277 — Tau Ceti lemma names appear without their namespace

`eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits` and `eulerChar_one` are `TauCeti.PermutationTriple.…` lemmas, as the *Needs:* line below them writes. Giving the full name at first mention would let a search find them.

## N05 — Untouched text: README 2.2, line 670 — the successor rule is on p. 8 of Mz17, not p. 7

§2.3 of Mz17 begins on p. 7, and the rule follows the figure on p. 8. "Mz17, §2.3, pp. 7–8" would be right.

## N06 — Untouched text: `Suggested.lean` is much larger than its headlines need

The file now has 1839 lines. A later change of convention costs most in the fine specifications of 3.5 and 4.7 and in the loop-written `blossomPairs`, and the README already gives them in prose.

## Verified sound

Earlier remarks at this head. The previous review (of another pull request on this folder) raised no finding. Its remarks at this head:
- C01 (names of dropped roadmaps): not repaired; line 82 reads "PlanarTopology and SurfaceTopology, with GeometricTopology and with Foams and KhovanovHomology" (C03 above).
- C02 (`transport`): not repaired; line 310 reads "relabelling is an action of `Perm D` preserving `V`, `E`, `F`, degrees, connectedness and genus" (C04 above).
- N01–N04: not repaired, in untouched text (N03–N06 above; the line count of `Suggested.lean` grew from 1761 to 1839 by the addition).

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.8 `totalGenus = c − χ/2`; `two_mul_totalGenus` | empty map; two disjoint single edges; sphere ⊔ torus of 1.2 | `c = χ = 0 → 0`; `c = 2, χ = 4 → 0`; `c = 2, χ = 2 → 1`, while `genus` gives junk `0` | true; tells it from `genus` |
| `IsFirstReturn`: exactly one per predicate | `π = (0 1 2 3)`, `p` true on `{0, 2}`; `p` false everywhere | `ρ = (0 2)`, least return times `k = 2`; empty subtype, unique `ρ` | true |
| Deletion cells, darts in different faces | triangle (`δ = 0`) | `V 3→3`, `E 3→2`, `F 2→1 = 2 − 1 − 0`; path `P₃`, `γ = 0` | agrees with Check |
| Deletion cells, one face | theta with equal cyclic orders, `d = a₁` | `φ` one 6-cycle; after: `(a₂ b₃)(a₃ b₂)`, `F 1→2 = 1 + 1 − 0`, `V 2→2` | agrees |
| Deletion cells, `δ = 2` and `δ = 1` | single edge; leaf edge of `P₃` | `V 2→0`, `F 1→0 = 1 + 1 − 2`; `V 3→2`, `F 1→1 = 1 + 1 − 1` | agrees |
| Deletion: `γ(M∖e) ≤ γ(M) ≤ γ(M∖e) + 1` | same theta | `χ = 2 − 3 + 1 = 0`, `γ 1→0`: `0 ≤ 1 ≤ 1` | agrees; drop is real |
| Components paragraph | middle edge of `P₄` (bridge); single edge; leaf edge of `P₃` | `c 1→2`, `χ 2→4`, `γ 0→0`; `c 1→0`; `c 1→1` | agrees |
| Contraction cells and `γ` | same theta; triangle; single edge | `στ` cycle `(a₃ a₁ b₂ b₃ b₁ a₂)` → `V 2→1`, `F 1→1`, `γ 1→1`; `V 3→2`, `F 2→2`; `V 2→0`, `F 1→0` | agrees |
| Non-loop hypothesis | single loop `σ = α = (0 1)` | `φ = 1`, `F = 2`, `δ = 0`; removal gives `F = 0`, not `1` nor `2` | hypothesis needed |
| Route identities: faces of `M∖e`, `M/e`; `στ`, `τσ` same first return | 27,692 random non-loop edges, maps with ≤ 6 edges | first return of `τφ`, of `φ`; agreement of `στ`, `τσ`; every clause; 0 failures | agrees |
| Route: fixed points of `τφ` are the `δ` | `σ(αd) = αd` | `τφ(d) = τ(σ(αd)) = τ(αd) = d`; `τφ(d) = αd` would need `σ(αd) = d`, a loop | agrees |
| 3.5 `nextAfterRootDeletion` is the first return, non-loop root | its body in `Suggested.lean` | skips `r`, `αr` at most once for `d ∉ {r, αr}`, since they lie in different `σ`-cycles | agrees |
| Ribbon-graph comparison | Tau Ceti `Contraction.lean` at the pin | faces of `α * ρ = α(σα)α⁻¹`; new rotation `swap d (αd) * ρ = τσ`; `τα` fixes `d`, `αd` | agrees |
| Wrong model: faces always merge (`F − 1 − δ`) | same theta | would give `0`; actual `2` | excluded by the third Check |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.8 (*Needs:*) | BelyiMaps §0.6 | yes, on main | yes | lists `even_eulerChar` and `eulerChar_le_two_mul_card_monodromyOrbits` as Tau Ceti declarations, which the probe found at the pin |
| 1.8 (route, forward pointer) | 3.5, this roadmap | yes | yes | `nextAfterRootDeletion` is the first return of `σ` for a non-loop root |

Downstream use: EdgeSeparatorsOfMinorSparseGraphs §§3.1 and 3.3 (closure of rotation genus under minors), 4 clauses: `γ` is a natural number equal to `c − χ/2` and to `genus` when connected → `two_mul_totalGenus`; deletion exists, with first-return rotation → `edgeDeletion_spec`, existence clause; deletion does not raise `γ` → `edgeDeletion_spec`, `M'.totalGenus ≤ M.totalGenus`; contraction keeps `γ` → `edgeContraction_spec`, last clause.

- The diff adds 110 README lines and 78 Lean lines and removes none. All 4 layer ids of `fede61a` keep their titles. The new unit `### 1.8` ends Layer 1 before its `### Examples`, takes the next free id, adds no section tag and changes no existing id.
- Tau Ceti declarations opened at the pin: 5 by `#check` (`orbitCount_swap_mul_add_one_of_not_sameCycle`, `orbitCount_swap_mul_of_sameCycle`, `orbitCount_mul_swap_add_one_of_not_sameCycle`, `PermutationTriple.even_eulerChar`, `PermutationTriple.eulerChar_le_two_mul_card_monodromyOrbits`), and 2 read in source (`PermutationTriple.eulerChar`, and `isPretransitive_closure_swap_mul_swap_mul` in `Contraction.lean`). Their hypotheses match the uses.
- Lean probe: `#check @` of the 8 new declarations matches the README clause by clause. The one-tactic probes (`simp`, `omega`) on `two_mul_totalGenus` fail, so nothing is padding. No `set_option`, no sorry'd data.
- Elaboration of `Suggested.lean`: exit 0, 71 `sorry` warnings (68 before the change, plus the three new theorems), nothing else.
- Dependency check: `depcheck: 76 roadmaps, 269 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against fede61a495ef (CYCLE, UNRESOLVED and HELD block)`. Supplier gaps: none.
- Duplication by object: Mathlib has no first-return permutation, and Tau Ceti has contraction (`Contraction.lean`) but no deletion, no cell counts of either and no genus statement. No roadmap on main or open states deletion and contraction of maps with their genus. The first-return map is UniformInfinitePlanarTriangulation 1.1's `firstReturn` (C02).
- Files changed outside the folder are only those of EdgeSeparatorsOfMinorSparseGraphs, the pull request's own roadmap. The description's sentence on the supplier addition ("a new section, §1.8, at the end of Layer 1 …; nothing else in those folders changes") holds at this head.
- Filed text: none found.

No target of the seeded sample lies in §1.8 or is affected by it (1.1 and 1.2 are cited by 1.8 but not changed), so no locator of the sample was re-read. The README flags no locator as unverified.

Overlap check: read UniformInfinitePlanarTriangulation, BienaymeGaltonWatsonTrees and CondensationInRandomTrees (main), and SurfaceTopology, PlaneTreesAndDissections, GeometricTopology and Foams (open). I also searched every roadmap on main and at open heads for deletion or contraction of maps, rotation systems or ribbon graphs, and for first-return maps; the search also turned up ClassicalErgodicTheory §0.4 (open). The first-return map is shared with UniformInfinitePlanarTriangulation 1.1. By direction its owner is PlanarMaps 1.8, where the notion moves down (C02). ClassicalErgodicTheory's `inducedMap` is the measure-theoretic induced map, not this permutation. Deletion and contraction with their genus belong to PlanarMaps 1.8 alone. The other open pull request that changes this folder, by kim-em, merges cleanly with this one and touches other lines. No id is added twice.

Source independence: changed passages only. 1.8 cites no source. I compared 4 passages (the ribbon-graph paragraph, the faces and vertices route, and the docstrings of `totalGenus` and `IsEdgeContraction`) with the 2 texts they draw on, Tau Ceti's `Contraction.lean` and `SwapFactors.lean`: no shared wording beyond formulas and names. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2 and 4 are the tree codings on which scaling limits of random maps are proved (Le Gall–Miermont 2011; Marckert–Miermont 2007; Janson–Stefánsson 2015). The new 1.8 gives the deletion and contraction behind EdgeSeparatorsOfMinorSparseGraphs' minor-closure of bounded rotation genus (its Layer 3). Rests on the README's Downstream consumers, LGM §§6–7, and that Layer 3.

Scope: mainstream mathematics — The addition, edge deletion and contraction in rotation systems, is standard (Mohar–Thomassen, Graphs on Surfaces, Johns Hopkins 2001; not opened). Headline venues, from texts and References: LGM (Clay Math. Proc. 15, 2012), JS (Ann. Probab. 43, 2015), CS (Probab. Theory Related Fields 128, 2004), K (Electron. J. Combin. 14, 2007).

## Not verifiable

- Mohar–Thomassen, *Graphs on Surfaces* (2001), the book in which Tau Ceti's contraction file places contraction in embedding schemes: not opened, since no legal copy is known. 1.8 cites no source and derives its statements from 1.1, 1.2 and Tau Ceti, so nothing in it depends on the book.
- The count "80,116" in the last Check of 1.8: it comes from a random sample that cannot be reproduced. My own sample of 27,692 non-loop edges agrees with every clause (N01).

Automatic checks set aside as false positives: the check that every backticked name the README presents as its own is declared in `Suggested.lean` flagged `eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits` and `eulerChar_one` in 1.2; these are Tau Ceti library lemmas, and their missing namespace is N04. My own run of the checks also flagged the three files of EdgeSeparatorsOfMinorSparseGraphs as changes outside the folder; that folder is this pull request's own roadmap.

## Source issues

- none

## For the human reviewers

- none
