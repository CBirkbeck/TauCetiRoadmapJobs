# Review of SymbolicMethodAndCombinatorialClasses (pull request #8013 at a7eb065)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 48 changed lines since `d6212b7`. I checked the supplier addition §6.6 (a splitting lemma for non-crossing sets of integer pairs, and a prose corollary on the triangles of a triangulation) by hand, by a full Lean proof of its signature at the pins, by recomputing its exhaustive Check, for duplication against the pinned libraries and other roadmaps, and against its use in NoPatchRuleByDiagonalizationPartVI §3.2(a). Accepted with no findings: there are two small corrections (a downstream-consumer entry is missing, and "every diagonal" should say "of the triangulation") and one format note on inventories that this pull request may not edit, none of them blocking. One provenance and licence fact is left to the human reviewers.

## C01 — The downstream consumers list does not name the roadmap that §6.6 was added for

A reader of this roadmap cannot tell why Layer 6 states a splitting lemma for arbitrary sets of non-crossing pairs. Nothing here says that NoPatchRuleByDiagonalizationPartVI §3.2(a) uses it (its README, line 262, applies §6.6 to the chords of a non-crossing relation). The supplier-addition rule allows one line under `## Downstream consumers` (line 1399). For example: "NoPatchRuleByDiagonalizationPartVI: the splitting of 6.6, for the interval trees of its non-crossing relations."

## C02 — In the triangle corollary of §6.6, "every diagonal (a, b)" should say "of the triangulation"

The bullet at line 1369 can be read as quantifying over every diagonal of the polygon, and under that reading it is false. Take the hexagon triangulated by the fan `(0, 2), (0, 3), (0, 4)`. The diagonal `(1, 4)` is not in the triangulation, and for neither `m = 2` nor `m = 3` are both other sides polygon sides or members of the triangulation: `(2, 4)` and `(1, 3)` are neither. The route (line 1379) shows that the diagonals of the triangulation are meant, so this is a matter of wording. Writing "every diagonal `(a, b)` of the triangulation" settles it.

## N01 — Untouched text: the inventories in the module docstring of Suggested.lean and in Scope and ownership do not name §6.6

The module docstring's list of headline theorems (Layer 6 line) does not include `exists_split_of_not_crosses`. Two lists in the README's Scope and ownership also omit §6.6: the prose headlines (line 1416 on) and "Owned here". The supplier-addition rule does not let this pull request change those old lines. This is for the roadmap's next revision, and nothing is asked of this pull request.

## Verified sound

Previous review (of an earlier pull request revising this roadmap, at b831d87): it had no R-numbered findings. Its open remarks (C04 and N05, on §2.3) concern untouched text that this change does not affect, so they are not raised again.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 6.6 Splitting, `exists_split_of_not_crosses` | `D = {(0,3)}`, `(a,b) = (0,5)` | candidates `m ∈ {1,3}`; `m=3`: `(0,3)`, `(3,5)` cross nothing; `m=1`: `0<1<3<5`, so `(1,5)` crosses | true; Check 1 correct | none |
| 6.6 Splitting, exhaustive Check | all non-crossing `D` on `0 ≤ i < j ≤ 6`, all `(a,b)` with `a+2 ≤ b ≤ 6` | 25,216 sets (= 197·2⁷, since the sides cross nothing); 164,992 cases; route failures 0; smallest-candidate failures 48,256 | Check 2's counts exact | none |
| 6.6 Splitting, degenerate cases | `D = ∅`; `b = a+2`; `b = a+1`; `(a,b) ∈ D` | `m = a+1` works; `m = a+1` forced, `(a,a+1)` and `(a+1,a+2)` cross nothing; no `m` exists; a pair never crosses itself | hypotheses `a+2 ≤ b` necessary, rest fine | none |
| 6.6 Splitting, Lean truth | a proof by the README's route (`Nat.findGreatest` on offsets) | proof elaborates at the pins without `hD`; `simp` alone leaves the existential open | true, not padding; `hD` only fixes the domain of "cross" | none |
| 6.6 Crossing vs `Polygon.Crosses` | `(0,2),(1,3)`; `(0,2),(0,3)`; `(0,4),(1,3)` | interleave, so cross; shared endpoint, no; nested, no; the two definitions give the same three values | agree | none |
| 6.6 Triangles of a triangulation | `N=3`, `T=∅`; pentagon `T={(0,2),(0,3)}`; hexagon fan | side `(0,2)`: `m=1`; `(0,4)`: `m=3`; `(0,3)`: `m=2`; `(0,2)`: `m=1`; fan, `(1,4) ∉ T`: no `m` | true for members of `T` | C02 |
| 6.6 Check 3 and negative control | pentagon; `(a,a+1)` | `(0,3) ∈ T`, `(3,4)` side; no integer in `(a,a+1)` | both true | none |
| Consumer use, PartVI 3.2(a) | `χ = {(0,3)}`, `(0,5)` on ℕ | `D` = pairs of `χ` with `i<j`; integer `m > a ≥ 0` is a natural number; `a+1<b` ⇔ `a+2≤b` | §6.6 covers the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.6 | this roadmap §6.1 | yes, README line 1193 | yes: `Polygon.IsDiagonal`, `Polygon.Crosses`, `Polygon.IsTriangulation` for the corollary | §6.6 cites no other roadmap |
| NoPatchRuleByDiagonalizationPartVI 3.2(a) (consumer) | §6.6 | yes, line 1360 | yes: non-crossing `D`, `(a,b)` crossing none, `a+2 ≤ b` | consumer row, for context |

- Downstream use: the splitting as used by NoPatchRuleByDiagonalizationPartVI 3.2(a), 5 clauses: pairs of integers → `D : Set (ℤ × ℤ)`; non-crossing → `hnc`; compatible → `hcross`; `a+1 < b` → `hab`; split with both halves compatible → the conclusion.
- Record: compared with the README at `d6212b7`, no layer or item is removed, retitled or renumbered. `6.6` is the next free id (the base README mentions no 6.6). The section sits after 6.5 and before Layer 6's `### Dependencies`; no fingerprint changes; `core = true` unchanged; no change outside the pull request's three folders.
- Duplication: no splitting or polygon-triangle lemma in Mathlib or Tau Ceti at the pins (searched by object: non-crossing, laminar, nested-or-disjoint, triangulation; Tau Ceti `Order/NestedOrDisjoint.lean`, `Data/Finset/Laminar.lean` are different objects). No roadmap on main or open states it; this roadmap owns the polygon triangulations (§6.1).
- Library and source objects opened: Tau Ceti `LinearRecurrence.isSolution_iff_aeval_charPoly_apply`, `isSolution_eval_mul_pow` (Algebra/LinearRecurrence/ClosedForm.lean); Mathlib `PowerSeries.coeff_subst'` (RingTheory/PowerSeries/Substitution.lean); OAI26lib PatchCut.lean `Noncrossing`, `Allowed`, `Allowed.split`.
- Dependency check: `depcheck: 83 roadmaps, 325 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on Suggested.lean, 0 errors, 67 warnings, all `sorry`. The new signature matches the README (binders `D`, `hD`, `hnc`, `hab`, `hcross` all explicit; no section variable involved).
- PR text: the description's sentence on supplier additions ("new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes") matches this folder's change. No seeded-sample target falls in the changed or affected passages, so the sample was not checked this round.
- Filed text: none found.

Overlap check: read RandomMappingsAndFunctionalGraphs, TransferMatrixMethod and FiniteOperatorCalculus (open), and ExponentialFormulaAndLabelledStructures, LatticePointEnumeration and ExponentialStructuresAndPartitionLattice (main), for non-crossing sets, chords and polygon triangulations. Nothing is shared with §6.6. FactorizationStatisticsOfRandomPolynomials and PolymerModelsAndClusterExpansion were not in the checkout list, and their subjects are unrelated.

Source independence: changed passages only; 5 passages compared with 2 sources (OAI26lib PatchCut.lean: the crossing definition, the splitting statement, its proof and the docstring; Flajolet–Sedgewick pp. 35–36: the root-triangle decomposition). The route takes the same proof idea, the largest `m` with `m = a+1` or `(a, m) ∈ D`, in its own prose; no wording is shared. §6.6 adds no locator; the earlier audit records stanley-ec1 as the largest share, 25 of 83 locators. No layer was added, removed or reordered.

Research link: Layers 2 and 6 are the rational-series reciprocity and Catalan enumeration of Stanley (EC1 2012; Catalan Numbers 2015, Thm 1.5.1) and Beck–Sanyal 2018, as the README cites them. §6.6's triangles are the root-triangle decomposition behind the Catalan count of triangulations (Flajolet–Sedgewick 2009, pp. 35–36, read). Its splitting feeds NoPatchRuleByDiagonalizationPartVI §3.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and fit tests for the §6.6 splitting lemma. It is `Allowed.split` of openai/math PatchCut.lean at 25d68c0 (read; there over ℕ, same proof). Field: combinatorics. The corollary is in Flajolet–Sedgewick, Analytic Combinatorics (CUP 2009, venue read), pp. 35–36. No source is CBirkbeck's.

## Filed text

Filed text: none found.

## Not verifiable

- Nothing in the changed passages. The seeded-sample locators lie in untouched passages that this change does not affect, so they were not re-read this round.

Automatic checks set aside as false positives: the flag on three backticked names that Suggested.lean does not declare, because all three are library declarations at the pins (`LinearRecurrence.isSolution_eval_mul_pow`, `LinearRecurrence.isSolution_iff_aeval_charPoly_apply`, `PowerSeries.coeff_subst'`); and the four flags on definitions that choose their datum (`Sequences.IsRational.ratFunc`, `MvPowerSeries.IsRational.frac`), because the value does not depend on the choice, as `ratFunc_eq` and `frac_eq` state. Both lie in untouched text that this change does not affect.

## Source issues

- none

## For the human reviewers

- Provenance: §6.6's statement and route are `Allowed.split` of openai/math, `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchCut.lean` (25d68c0), restated over ℤ. This README does not name that file; NoPatchRuleByDiagonalizationPartVI's references give it as Apache-2.0, and the cached file has no licence header.
