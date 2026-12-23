# Review of PlanarMaps (pull request #7764 at 35a6ed3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 188 changed lines since `fede61a`. I checked the added §1.8 (deletion and contraction of a non-loop edge, the total genus, the first-return map) and its eight Lean declarations: each clause and Check by hand, and every clause, the components paragraph and the route identities by brute force on 160,524 non-loop edges of random maps, with no failure; the Tau Ceti citations at the pin, the signatures, the dependency and section checks and the elaboration. The folder is unchanged since the previous review, so its remarks stand. Accepted with no finding: five small corrections and six format notes, none blocking; one correction is new (another open pull request now adds a different §1.8). Nothing is left for a human to decide.

## C01 — Another open pull request adds a different PlanarMaps §1.8, and the description does not say that the second to merge renumbers

A reader of either pull request takes "PlanarMaps §1.8" to be one section. Pull request #7944 (NoPatchRuleByDiagonalizationPartII, at `43e69c7`) adds `### 1.8 Maps with stubs and discs with a boundary` at the same place, the end of Layer 1, and its heads conflict with this one in `TauCetiRoadmap/PlanarMaps/README.md` and `Suggested.lean`. The description's sentence "Supplier additions: `TauCetiRoadmap/PlanarMaps` (a new section, §1.8, at the end of Layer 1, cited from this roadmap; …)" names no clash, and its merge-order block gives the two "no fixed order".

The second to merge renumbers its addition and its citations. A sentence after "Supplier additions" would say so: "#7944 also adds a PlanarMaps §1.8, on maps with stubs; whichever of the two merges second renumbers its section to §1.9 and its citations with it (here: EdgeSeparatorsOfMinorSparseGraphs §§3.1 and 3.3, its Layer 3 Dependencies, its Scope and ownership and its supplier contracts)." Nothing in the folder changes.

## C02 — The ribbon-graph paragraph of 1.8 cites "the clause on the components of `M / e`", but no clause list has one

A reader cannot tell whether the change in the number of components is a target of `edgeContraction_spec` or only a step of the route. The clause lists of `edgeDeletion_spec` and `edgeContraction_spec` (README lines 528–536, and both Lean statements) say nothing about `componentCount`. The statement about components is a plain paragraph (lines 538–540), and the paragraph at lines 576–579 calls it "the clause on the components of `M / e`". The paragraph is true (my random test checks it in every case: `c` drops by one exactly when both ends have degree `1`).

If it is a target, add it to the clause list. If not, lines 576–579 would read "gives, on the component of `e`, the statement on the components of `M / e`, which the total-genus clause uses".

## C03 — The first-return map of 1.8 is the `firstReturn` of UniformInfinitePlanarTriangulation 1.1, and neither text says so

This leaves the library with two definitions of one map. UniformInfinitePlanarTriangulation 1.1 (on main) defines `firstReturn f S d`, the first `f^(k+1) d` in `S`, and proves that the first return of `σ` to a set of darts closed under `α` carries a submap. On a finite dart type that map is the `ρ` of `IsFirstReturn σ (· ∈ S) ρ` (1.8, line 511), and `M ∖ e` is that submap for `S = D ∖ {d, α d}`. UniformInfinitePlanarTriangulation needs PlanarMaps 1.1, 1.5 and 1.6, so 1.8 cannot cite it, and stating the notion here is right: the notion moves down to the earlier roadmap.

What is missing is the link that leaves one owner: a sentence after the definition in 1.8 saying that on finite dart types UniformInfinitePlanarTriangulation's `firstReturn` restricts to this map, or a later revision of UniformInfinitePlanarTriangulation 1.1 that cites PlanarMaps §1.8 for the finite case.

## C04 — Untouched text: README lines 82, 1987 and 1994 still name PlanarTopology and SurfaceTopology, which the project has dropped

A reader who looks for these names finds neither roadmap on main, and line 1994 says what "SurfaceTopology Layer 2 can cite", which plans another roadmap's content. Only the names need to change. Possible wording:
- line 82: "The relations with the topology of surfaces, with GeometricTopology and with Foams and KhovanovHomology";
- line 1987: open the bullet with "**The topology of maps.**";
- line 1994: "A presentation of surfaces by generalized maps converts to and from this carrier and cites 1.1 for it."

## C05 — Untouched text: README 1.3, line 310 — invariance is proved for `relabel` but never for `transport e`, which every class-level statement uses

The closures of 2.3 and 2.5 and the isomorphism of 3.6 reach `Fin (2n)` or `Fin (4n)` through `transport e`, and no item says that `transport e` preserves anything. One clause in the first bullet of 1.3 would cover it: "relabelling, and likewise `transport e` with the bijections of cells that `e` induces, preserves `V`, `E`, `F`, degrees, connectedness, genus, planarity, bipartiteness and (1.6) distances".

## N01 — The last Check of 1.8 (lines 602–603) reports a random experiment, and no Check tests a pendant edge

A reader cannot redo a sample of 20,000 random maps or confirm the count 80,116. The Checks cover `δ = 0` and `δ = 2` but never `δ = 1`. That bullet could become the path of two edges with the edge at a leaf deleted: the deletion has `V = 3 − 1 = 2` and `F = 1 + 1 − 1 = 1`, the contraction has `V = 2` and `F = 1`, with total genus `0` throughout.

## N02 — `### From Tau Ceti` in the Exact supplier contracts does not list the Tau Ceti lemmas that 1.8 adds

These are `TauCeti.orbitCount_swap_mul_add_one_of_not_sameCycle`, `TauCeti.orbitCount_swap_mul_of_sameCycle` and `TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle` (`TauCeti/GroupTheory/Perm/SwapFactors.lean`), and `TauCeti.isPretransitive_closure_swap_mul_swap_mul` (`TauCeti/Combinatorics/RibbonGraph/Contraction.lean`). An entry there would keep the contract list exact.

## N03 — Untouched text: `Suggested.lean` line 4 imports another roadmap's module

The import is `TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested`. The form rule allows only Mathlib and `TauCeti.*` modules, but nothing in Layers 2–4 can be stated without that roadmap's `PlaneTree`.

## N04 — Untouched text: README 1.2, lines 270–277 — Tau Ceti lemma names appear without their namespace

`eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits` and `eulerChar_one` are `TauCeti.PermutationTriple.…` lemmas, as the *Needs:* line below them writes. The full name at first mention would let a search find them.

## N05 — Untouched text: README 2.2, line 670 — the successor rule is on p. 8 of Mz17, not p. 7

§2.3 of Mz17 begins on p. 7, and the rule follows the figure on p. 8. "Mz17, §2.3, pp. 7–8" would be right.

## N06 — Untouched text: `Suggested.lean` is much larger than its headlines need

The file has 1839 lines. A later change of convention costs most in the fine specifications of 3.5 and 4.7 and in the loop-written `blossomPairs`, which the README already gives in prose.

## Verified sound

Earlier remarks at this head. The previous review raised no finding; the folder has not changed since the head it read, so none of its remarks is repaired:
- its C01 (components "clause"): not repaired; lines 576–579 read "gives, on the component of `e`, the clause on the components of `M / e`" (C02 above).
- its C02 (first return and UniformInfinitePlanarTriangulation 1.1): not repaired; line 511 defines `IsFirstReturn π p ρ` with no link (C03 above).
- its C03 (dropped names): not repaired; line 82 reads "PlanarTopology and SurfaceTopology, with GeometricTopology and with Foams and KhovanovHomology" (C04 above).
- its C04 (`transport`): not repaired; line 310 reads "relabelling is an action of `Perm D` preserving `V`, `E`, `F`, degrees, connectedness and genus" (C05 above).
- its N01–N06: not repaired (N01–N06 above, same numbers).

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.8 `totalGenus = c − χ/2`; `two_mul_totalGenus` | empty map; two disjoint single edges; 40,000 random maps | `c = χ = 0 → 0`; `c = 2, χ = 4 → 0`; `2c − χ` even and `≥ 0` on every sample | true |
| `IsFirstReturn`: exactly one per predicate | `π = (0 1 2 3)`, `p` on `{0, 2}`; `p` empty | `ρ = (0 2)`, return times `2`; empty subtype, one `ρ` | true |
| Deletion cells, darts in different faces | triangle (`δ = 0`) | `(V,E,F) = (3,3,2) → (3,2,1)`, `F = 2 − 1 − 0`; `γ 0→0` | agrees with Check |
| Deletion cells, one face | theta, equal cyclic orders | `(2,3,1)`, `γ = 1`; after: `F = 1 + 1 − 0 = 2`, `γ = 0` | agrees |
| Deletion, `δ = 2` and `δ = 1` | single edge; leaf edge of `P₃` | `(2,1,1) → (0,0,0)`; `(3,2,1) → (2,1,1)` | agrees |
| Deletion: `γ(M∖e) ≤ γ(M) ≤ γ(M∖e) + 1`, equality off one face | 160,524 random non-loop darts, ≤ 7 edges | drop `1`: 30,512 cases, all `δ = 0`, one face; different faces: 49,476, drop `0` | agrees |
| Components paragraph | same sample; `P₄` middle edge | `δ = 2`: `c − 1` (11,026); `δ = 1`: `c` (57,372); `δ = 0`: `c + 1` in 12,138, all one face; `P₄`: `c 1→2`, `γ 0→0` | agrees |
| Contraction cells and `γ` | same sample; theta | `V − 1`, `F`, `γ` kept; both ends degree 1: `V − 2`, `F − 1`, `c − 1`; 0 failures | agrees |
| Non-loop hypothesis | single loop `σ = α = (0 1)` | `(V,E,F) = (1,1,2)`, `δ = 0`; removal gives `F = 0`, not `1` nor `2` | hypothesis needed |
| Route: faces of `M∖e` = first return of `τφ`; of `M/e` = first return of `φ`; `στ`, `τσ` same first return | same sample | all three identities hold on 160,524 cases | agrees |
| Wrong model: faces always merge (`F − 1 − δ`) | theta, equal orders | would give `0`; actual `2` | excluded by the third Check |
| Theta with opposite orders (third Check) | `σ = (0 2 4)(5 3 1)` | `(2,3,3)`, `γ = 0` | planar, as stated |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.8 (*Needs:*) | BelyiMaps §0.6 | yes, on main | yes | `even_eulerChar`, `eulerChar_le_two_mul_card_monodromyOrbits` are Tau Ceti declarations at the pin |
| 1.8 (route, forward pointer, not a need) | 3.5, this roadmap | yes | yes | `nextAfterRootDeletion` is the first return of `σ` for a non-loop root |

Downstream use: EdgeSeparatorsOfMinorSparseGraphs §§3.1 and 3.3 (closure of rotation genus under minors), 4 clauses: `γ` a natural number equal to `c − χ/2`, and to `genus` when connected → `two_mul_totalGenus`; deletion exists with first-return rotation → `edgeDeletion_spec`, existence; deletion does not raise `γ` → `edgeDeletion_spec`, `M'.totalGenus ≤ M.totalGenus`; contraction keeps `γ` → `edgeContraction_spec`, last clause. Each citation of PlanarMaps §1.8 in that README (its §§3.1, 3.3, Dependencies, scope, contracts) uses only these.

- The diff adds 110 README lines and 78 Lean lines and removes none; the folder is identical at `473b646` and at this head. All 4 layer ids of `fede61a` keep their titles; `### 1.8` ends Layer 1 before its `### Examples`, takes the next free id on main, carries no section tag and no record line, and changes no existing line.
- Source locators: 1.8, the one sampled target in changed text, cites no source and derives its statements from 1.1, 1.2 and Tau Ceti; the derivation is the Route, checked by the computations above. The other sampled targets lie in untouched, unaffected text. The README flags no locator as unverified.
- Tau Ceti declarations opened at the pin by `#check`: 6 (`orbitCount_swap_mul_add_one_of_not_sameCycle`, `orbitCount_swap_mul_of_sameCycle` with its `a ≠ b`, `orbitCount_mul_swap_add_one_of_not_sameCycle`, `isPretransitive_closure_swap_mul_swap_mul`, `PermutationTriple.even_eulerChar`, `PermutationTriple.eulerChar_le_two_mul_card_monodromyOrbits`); hypotheses match the uses.
- Lean probe: `#check @` of the 8 new declarations matches the README clause by clause (non-loop as `¬ σ.SameCycle d (α d)`, counts in `ℤ`). `simp` with the definition unfolded does not close `two_mul_totalGenus`; nothing is padding. No `set_option`, no sorry'd data.
- Elaboration of `Suggested.lean`: exit 0, 71 `sorry` warnings, nothing else.
- Dependency check: `depcheck: 85 roadmaps, 350 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against fede61a495ef (CYCLE, UNRESOLVED and HELD block)`. No supplier gap; no fingerprint of an existing unit changes.
- Files changed outside the folder: only EdgeSeparatorsOfMinorSparseGraphs, the pull request's own roadmap. The description's sentence on the supplier addition holds at this head, C01 aside.
- Filed text: none found.

Overlap check: read UniformInfinitePlanarTriangulation, BienaymeGaltonWatsonTrees and CondensationInRandomTrees (main), and NoPatchRuleByDiagonalizationPartII's addition to this folder (open). The first-return map is shared with UniformInfinitePlanarTriangulation 1.1; its owner by direction is PlanarMaps 1.8 (C03). The open addition (maps with stubs, stub deletion, discs with a boundary) states no deletion or contraction of an edge and shares only the id (C01). Deletion and contraction with their genus belong to PlanarMaps 1.8 alone. The third pull request that changes this folder, by kim-em, merges cleanly.

Source independence: changed passages only. 1.8 cites no source. I compared 4 passages (the ribbon-graph paragraph, the faces and vertices route, the docstrings of `totalGenus` and `IsEdgeContraction`) with the 2 texts they draw on, Tau Ceti's `Contraction.lean` and `SwapFactors.lean`: no shared wording beyond formulas and names. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2 and 4 are the tree codings on which scaling limits of random maps are proved (Le Gall–Miermont 2011; Marckert–Miermont 2007; Janson–Stefánsson 2015). The new 1.8 gives the deletion and contraction behind EdgeSeparatorsOfMinorSparseGraphs' minor-closure of bounded rotation genus (its Layer 3). Rests on the README's Downstream consumers, LGM §§6–7, and that Layer 3.

Scope: mainstream mathematics — The addition, edge deletion and contraction in rotation systems, is standard (Mohar–Thomassen, Graphs on Surfaces, Johns Hopkins 2001; not opened). Headline venues, from texts and References: LGM (Clay Math. Proc. 15, 2012), JS (Ann. Probab. 43, 2015), CS (Probab. Theory Related Fields 128, 2004), K (Electron. J. Combin. 14, 2007).

## Filed text

Filed text: none found.

## Not verifiable

- Mohar–Thomassen, *Graphs on Surfaces* (2001), where Tau Ceti's contraction file places contraction in embedding schemes: not opened, no legal copy known. 1.8 cites no source, so nothing in it depends on the book.
- The count "80,116" in the last Check of 1.8: a random sample that cannot be reproduced. My own sample of 160,524 non-loop edges agrees with every clause (N01).

Automatic checks set aside as false positives: the check that every backticked name the README presents as its own is declared in `Suggested.lean` flagged `eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits` and `eulerChar_one` in 1.2; these are Tau Ceti library lemmas, and their missing namespace is N04.

## Source issues

- none

## For the human reviewers

- none
