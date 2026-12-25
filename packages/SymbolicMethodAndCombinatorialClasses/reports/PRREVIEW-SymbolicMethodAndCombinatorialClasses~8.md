# Review of SymbolicMethodAndCombinatorialClasses (pull request #8013 at 65875e2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 48 changed lines since `d6212b7`. The folder's text is the same as at the head the previous review read, so I checked again the supplier addition §6.6 (a splitting lemma for sets of pairwise non-crossing integer pairs, and a prose corollary on the triangles of a triangulation): by a complete Lean proof of its signature at the pins, by recomputing its exhaustive Check, by degenerate cases, for duplication, and against its use in NoPatchRuleByDiagonalizationPartVI §3.2(a). Accepted with no findings; the previous review's two small corrections and one format note are not repaired and are repeated, none blocking. One provenance and licence fact is left to the human reviewers.

## C01 — The downstream consumers list does not name the roadmap that §6.6 was added for

A reader of this roadmap cannot tell why Layer 6 states a splitting lemma for arbitrary sets of non-crossing pairs: `## Downstream consumers` (line 1399) lists LatticePointEnumeration, LabelledPosetsAndRankSelection and TableauEnumeration, and not NoPatchRuleByDiagonalizationPartVI, whose §3.2(a) (its README, line 262) applies §6.6 to the chords of a non-crossing relation. A supplier addition may add one entry to that list, for example: "NoPatchRuleByDiagonalizationPartVI: the splitting of 6.6, for the interval trees of its non-crossing relations."

## C02 — In the triangle corollary of §6.6, "every diagonal (a, b)" should say "of the triangulation"

The bullet "Triangles of a triangulation" (line 1369) can be read as quantifying over every diagonal of the polygon, and so read it is false. In the hexagon triangulated by the fan `(0, 2), (0, 3), (0, 4)`, the diagonal `(1, 4)` is not in the triangulation, and for `m = 2` the side `(2, 4)`, for `m = 3` the side `(1, 3)`, is neither a side of the polygon nor a member of the triangulation. The route (line 1379: "`(a, b)` crosses none of them") shows that members of the triangulation are meant, so this is wording only. "every diagonal `(a, b)` of the triangulation" settles it.

## N01 — Untouched text: the inventories in the module docstring of Suggested.lean and in Scope and ownership do not name §6.6

The module docstring's list of headline theorems and the two lists of the README's Scope and ownership (the prose headlines and "Owned here") do not mention §6.6 or `exists_split_of_not_crosses`. A supplier addition may not change those old lines; this is for the roadmap's next revision, and nothing is asked of this pull request.

## Verified sound

Previous review (at a7eb065, accepted): no findings. Its C01 ("The downstream consumers list does not name the roadmap that §6.6 was added for"): not repaired, repeated as C01. Its C02 ("every diagonal (a, b)" should say "of the triangulation"): not repaired, line 1369 unchanged, repeated as C02. Its N01: not repaired (and not repairable by this pull request), repeated as N01.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 6.6 Splitting, `exists_split_of_not_crosses` | `D = {(0,3)}`, `(a,b) = (0,5)` | route's `m = 3`: `(0,3)`, `(3,5)` cross nothing; `m = 1`: `0<1<3<5`, `(1,5)` crosses `(0,3)` | true; Check 1 correct | none |
| 6.6 exhaustive Check | all pairwise non-crossing `D` on `0 ≤ i < j ≤ 6`; all `(a,b)`, `a+2 ≤ b ≤ 6`, crossing none | 25,216 sets; 164,992 cases; route failures 0; `m = a+1` always: 48,256 failures | counts exact; the choice of `m` matters | none |
| 6.6 Splitting, degenerate cases | `D = ∅`; `b = a+2`; `b = a+1`; `(a,b) ∈ D` | `m = a+1` works; `m = a+1` forced and both halves have no interior integer; no `m`; a pair does not cross itself | `a+2 ≤ b` necessary | none |
| 6.6 Splitting, Lean truth and padding | full proof by the route (maximum of a filtered `Finset.Ioo a b`, then `omega`); one-tactic probe `simp` | proof elaborates at the pins, without using `hD`; `simp` leaves the existential open | true, not padding; `hD` only records the domain "pairs with `i < j`" of the README | none |
| 6.6 Lean vs README | `hnc` one pattern over ordered pairs `p, q`; `hcross` and conclusion both patterns | `hnc` at `(p,q)` and `(q,p)` gives both interleavings; binders all explicit, no section variable | same generality (ℤ, arbitrary `Set`) | none |
| 6.6 Crossing vs `Polygon.Crosses` | `(0,2),(1,3)`; `(0,2),(0,3)`; `(0,4),(1,3)` | cross; shared endpoint, no; nested, no, on both definitions | agree | none |
| 6.6 Triangles of a triangulation | `N = 3`, `T = ∅`; pentagon `T = {(0,2),(0,3)}`; hexagon fan | `(0,2)`: `m = 1`; `(0,4)`: `m = 3`, `(0,3)`: `m = 2`; fan, `(1,4) ∉ T`: no `m` | true for members of `T` and the side `(0, N−1)` | C02 |
| 6.6 Check 3, negative control | pentagon; `(a, a+1)` | `(0,3) ∈ T`, `(3,4)` a side; no integer strictly between | both true | none |
| Consumer use, PartVI §3.2(a) | `χ = {(0,3)}`, `(a,b) = (0,5)` | `D` = pairs of `χ` with `i < j`; `a+1 < b` ⇔ `a+2 ≤ b` over ℤ | §6.6 covers the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.6 | this roadmap §6.1 | yes, README line 1193 | yes: `Polygon.IsDiagonal`, `Polygon.Crosses`, `Polygon.IsTriangulation`, used by the corollary | §6.6 cites no other roadmap |

- Downstream use: the splitting as NoPatchRuleByDiagonalizationPartVI §3.2(a) uses it, 5 clauses: integer pairs → `D : Set (ℤ × ℤ)`; non-crossing → `hnc`; compatible → `hcross`; `a + 1 < b` → `hab`; both halves compatible → the conclusion.
- Record: against the README at `d6212b7`, no layer or item removed, retitled or renumbered; 48 insertions, 0 deletions. `6.6` is the next free id, placed after 6.5 and before Layer 6's Dependencies. No fingerprint change; `core = true` unchanged; nothing changed outside the pull request's three folders.
- Supplier addition: no added list line; the section has no record line, no gap wording, no source line (its statement is derived in its own route from §6.1's definitions); the declaration is appended whole after the namespace, under its full name.
- Duplication: no splitting or polygon-triangle statement at the pins (Tau Ceti's non-crossing material is `Finpartition`-based, under `Combinatorics/NoncrossingPartition` and free probability; Mathlib has none) nor in a roadmap on main or open (searched the open heads and main for non-crossing pairs and triangulations of a polygon: FreeProbability, ClusterAlgebras, EuclideanSteinerRatio, Foams state other objects).
- Library declarations opened: Tau Ceti `LinearRecurrence.isSolution_iff_aeval_charPoly_apply`, `LinearRecurrence.isSolution_eval_mul_pow` (Algebra/LinearRecurrence/ClosedForm.lean); Mathlib `PowerSeries.coeff_subst'` (RingTheory/PowerSeries/Substitution.lean).
- Dependency check: `depcheck: 138 roadmaps, 678 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on Suggested.lean, 0 errors, 67 warnings, all `sorry`. Sample: only "6.6" of the seeded sample lies in changed or affected text; it carries no source locator, and its statement was checked by proof. Pull request's text: the sentence on this folder (§6.6, `exists_split_of_not_crosses` appended, "nothing else in those folders changes") agrees with the head.
- Filed text: none found.

Overlap check: read ExponentialFormulaAndLabelledStructures, LatticePointEnumeration and ExponentialStructuresAndPartitionLattice (main) for non-crossing sets and polygon triangulations; nothing shared (LatticePointEnumeration's triangulations are of cones by fans). The open closest roadmaps (ExponentialFormulaAndLabelledStructures, StirlingLahAndBellNumbers, FormalLagrangeInversion, RandomMappingsAndFunctionalGraphs, HadamardProductsAndDFiniteSeries) were searched at their heads by object, not read in full; nothing shared.

Source independence: changed passages only; the passages are byte for byte those the previous review compared (5 passages with 2 sources, the OpenAI collection's PatchCut.lean and Flajolet–Sedgewick pp. 35–36, none shared); not re-read this round. §6.6 adds no locator; largest share stanley-ec1, 25 of 83 locators, as recorded there. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2 and 6 are the rational-series reciprocity and Catalan enumeration of Stanley (EC1 2012; Catalan Numbers 2015, Thm 1.5.1) and Beck–Sanyal 2018, as the README cites them. §6.6's triangles are the root-triangle decomposition behind the Catalan count of triangulations (Flajolet–Sedgewick 2009, pp. 35–36); its splitting feeds NoPatchRuleByDiagonalizationPartVI §3.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and fit tests for the §6.6 splitting lemma. It is `Allowed.split` of openai/math PatchCut.lean at 25d68c0 (read; there over ℕ, same proof). Field: combinatorics. The corollary is in Flajolet–Sedgewick, Analytic Combinatorics (CUP 2009, venue read), pp. 35–36. No source is CBirkbeck's.

## Filed text

Filed text: none found.

## Not verifiable

- Nothing in the changed passages. The other seeded-sample targets lie in untouched text the change does not affect and were not re-read.

Automatic checks set aside as false positives: the flag on three backticked names that Suggested.lean does not declare, because all three are library declarations at the pins (`LinearRecurrence.isSolution_eval_mul_pow`, `LinearRecurrence.isSolution_iff_aeval_charPoly_apply`, `PowerSeries.coeff_subst'`); and the four flags on definitions that choose their datum (`Sequences.IsRational.ratFunc`, `MvPowerSeries.IsRational.frac`), because the value does not depend on the choice, as `ratFunc_eq` and `frac_eq` state. Both lie in untouched text that this change does not affect.

## Source issues

- none

## For the human reviewers

- Provenance: §6.6's statement and route are `Allowed.split` of openai/math, `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchCut.lean` (25d68c0), restated over ℤ. This README does not name that file; NoPatchRuleByDiagonalizationPartVI's references give it as Apache-2.0.
