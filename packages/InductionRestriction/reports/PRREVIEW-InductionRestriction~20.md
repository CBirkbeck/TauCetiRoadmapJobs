# Review of InductionRestriction (pull request #6696 at 9fa97cc)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 102 changed lines since `2eed295`. I checked the new §6.2 with its rewritten route, the record line added to §5.2, the declarations added to the supplier contracts and the changed `cliffordObstruction_eq_native`, against the pinned libraries and the roadmaps on `main`; the statement of §6.2 holds on every instance computed, its route now reduces to Tau Ceti's theorem over an algebraically closed field and each step of it was recomputed, and every declaration the change names resolves at the pins. No finding remains: the one finding of the previous review (two owners of Brauer's theorem in degree zero on `main`) is deferred to a change outside this folder. There are three small corrections, one of them about untouched text, and one format note about untouched text; none blocks. For the human reviewers: Deligne's paper, the only source of §6.2, is behind a paywall and was not read.

## C01 — §6.2 is added to this roadmap by two open pull requests

#3027 and this pull request both add `### 6.2 Brauer's theorem in degree zero` to this README, and the two texts now differ (this one names Tau Ceti's theorem and routes through it; #3027's head has the earlier route). The second to merge renumbers its addition and its citations, or, as the description intends, drops its copy when `main` is merged into it. The description's first paragraph says #3027 "no longer carries these files" after that merge; it would help to add that #3027's §6.2 is then replaced by this text, since its version is the older one.

## C02 — The description's list of sections does not match this head for AnalyticNumberTheoryPartI, and its file count is not this head's

The description says "AnalyticNumberTheoryPartI, 5 sections" (§§1.4e, 1.6a, 1.7a, 1.7b, 2.42a), while at this head that folder's change is nine lines of its README and adds no section; the title and the second paragraph say "4 published theorems in three roadmaps", while this head adds ten section headings in four roadmaps; and "Of the 9 files" stands against 11 files changed at this head. Everything the description says of this folder is true at this head: §6.2 with its Tau Ceti theorem and route, the §5.2 record line, the `[Nontrivial V]` binder, the paragraph on BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a. The repair is to the other folders' bullets, once their content is settled: drop the AnalyticNumberTheoryPartI bullet, or say what that folder's change now is, and make the counts those of the final head.

## C03 — Untouched text: Layer 2 and §6.1 name three declarations that the pinned Tau Ceti does not have

In Layer 2's *In Tau Ceti* line (line 247), in §6.1 (line 952) and in the Layer 6 supplier contract (line 1610), `TauCeti.Rep.finrank_ind`, `TauCeti.Rep.indSubtypeEquivPi` and `TauCeti.ClassFunction.linearIndependent_character_fdRep` do not resolve at the pin (each fails under `#check`). The previous review named the nearest declarations (`Representation.finrank_indV`, `TauCeti.Rep.coindSubtypeEquivPi`, `TauCeti.linearIndependent_character` or `TauCeti.ClassFunction.linearIndependent_ofCharacter`). This is for a separate pull request.

## N01 — Untouched text: six names in §5.2 and the Layer 5 supplier contracts carry a `TauCeti.` prefix their declarations do not have

`TauCeti.Representation.conjSubrep`, `…conjSubrepOrderIso`, `…isAtom_conjSubrep_iff`, `…isotypicComponents_eq_range`, `…exists_isAtom_forall_nonempty_linearEquiv_conjSubrep` and `…isSemisimpleRepresentation_comp_subtype` (lines 749–773, 829, 1584–1597) resolve only as `Representation.…`; `#check @TauCeti.Representation.conjSubrep` fails and `#check @Representation.conjSubrep` succeeds. For a separate pull request.

## Deferred findings

- D01 — stands

<details><summary>What was checked</summary>

The worker's automatic checks all passed on this head. The dependency check, run again, read 135 edges among 38 roadmaps and reported no problem: no supplier is cited from later in the merge order and there is no cycle. `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else.

Previous review's remarks:
- R01 — not repaired: deferred (D01)
- C01 — repaired: §6.2 now reads "For an algebraically closed `k`, with `H` running over all subgroups of `G`, it is Tau Ceti's `FDRep.character_sub_finrank_mem_indLinearCharacterDiffSpanInt`", its route applies that theorem on each elementary subgroup, the sentence "On the way prove …" is gone, and the *Needs* line, the Layer 6 dependencies and the Layer 6 supplier contract name the declarations the route uses. `Rep.res` and `QuotientGroup.mk'`, which only the old route used, left the *Needs* line and the Mathlib contract.
- C02 — repaired for this folder: the description now has "InductionRestriction §5.2 gains an *In Tau Ceti* line naming the six declarations …" and the `[Nontrivial V]` sentence. What remains of it concerns other folders (C02 above).
- C03 — not repaired; untouched text (C03 above).
- N01 — not repaired; untouched text (N01 above).

Other checks:
- The README at the merge base and the head have the same 12 layer ids; §6.2 is a new id; nothing is removed or retitled. The family's index files are unchanged.
- No changed section cites another roadmap as a supplier.
- #6769 and #3027 conflict with this head in this README, #6847 merges cleanly; the description's shared-folder paragraph states how the order is settled (the second to merge is rebased on the first).
- BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a on `main` is as the previous review found it (line 100, ownership at line 1075), and the description's paragraph on it is accurate.

Not verifiable: Deligne 1973 (below). Automatic checks set aside as false positives: six Lean names the citation resolver found nowhere are declared in this roadmap's `Suggested.lean` (five of §7.1, one of §2.1), and a seventh is the roadmap's own namespace; the signature lead that `AbstractUCE.derived` lost `[Group G]` is wrong, since a free group is a group for every index type. All lie in untouched text. The resolver's two other leads are real and are C03.
</details>

## Verified sound

| Statement | Instance | Values computed | Result | Change |
|---|---|---|---|---|
| §6.2, first Check | `S₃`, `k ∋ ζ₃`; classes `1`, transpositions, 3-cycles | `Ind_{A₃}ω − Ind_{A₃}1 = (2,0,−1)−(2,0,2)`; `Ind_{C₂}sign − Ind_{C₂}1 = (3,−1,0)−(3,1,0)`; sum `(0,−2,−3) = ψ−2` | true | none |
| §6.2, second Check | `S₃` over `ℚ` | elementary subgroups `1`, three `C₂`, `A₃`; `Hom(A₃,ℚˣ)=1`; span `ℤ·(0,−2,0)`; `ψ−2` is `−3` on 3-cycles | true; hypothesis needed | none |
| §6.2 route, Brauer expansion of `1` | `S₃` | `1 = Ind_{C₂}1 − Ind_{A₃}ω = (3,1,0)−(2,0,−1)`; both subgroups elementary | holds | none |
| §6.2 route, projection formula | `S₃`, `f = ψ−2 = (0,−2,−3)` | `f·Ind_{C₂}1 = (0,−2,0) = Ind_{C₂}(sign−1)`; `f·Ind_{A₃}ω = (0,0,3) = Ind_{A₃}(f·ω)`, since `−3ω−3ω² = 3`; difference `(0,−2,−3)` | holds | none |
| §6.2 route, product identity | `d = dim ρ`, `w = dim W` | `(χ_ρ−d)χ_W = (χ_ρχ_W − dw) − d(χ_W − w)`; both sides `χ_ρχ_W − dχ_W` | identity true | none |
| §6.2 route, subgroups of `E` | `L ≤ E`, `E` elementary | `IsElementary.subgroup : IsElementary G → ∀ K, IsElementary ↥K`; `Ind_E^G(Ind_L^E χ − Ind_L^E 1) = Ind_L^G χ − Ind_L^G 1` | elementary `H` obtained | none |
| §6.2 route, descent to `k` | `χ : H → k̄ˣ`, `H ≤ G` | `χ(h)^e = 1`; `k` has `e` distinct `e`-th roots, mapping onto `μ_e(k̄)`; `k → k̄` injective | identity over `k` follows | none |
| §6.2, trivial group | `G = 1`, `e = 1` | `χ_V − dim V = 0` | holds | none |
| §6.2, `C₂` over `ℚ` | `ζ = −1` | regular `(2,0)−2 = (0,−2) = Ind_G(sign−1)` | holds | none |
| §6.2 against the pin | `FDRep.character_sub_finrank_mem_indLinearCharacterDiffSpanInt` | pin: `[IsAlgClosed k] [CharZero k]`, closure over all `H`; §6.2: primitive `e`-th root, `H` elementary | README describes the pin exactly; target stronger | none |
| `FDRep.character_baseChange` | `K`, `L` | pin: `{K L : Type u_1}`, `[Algebra K L]`; `AlgebraicClosure k : Type u_1` | "one universe" true; applies to `k → k̄` | none |
| `cliffordObstruction_eq_native` | elaborated at this head | binder `[Nontrivial V]`; proved, no warning | agrees with docstring | none |
| §5.2 record line | six names | unchanged since the previous review's `#check`s; pin unchanged | resolve | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.2 *Needs* | no other roadmap | n/a | n/a | this roadmap's Layers 0, 2, 6, Tau Ceti and Mathlib only |
| Layer 6 opening | CharacterTheory (link) | yes, on `main` | n/a | a consumer, not a supplier |

- Source locators of the changed text: 1 (Deligne, Proposition 1.5 and Scholie 1.6, p. 510), not readable (recorded as uncertified). The seeded sample falls in changed text only at §6.2.
- Library declarations opened at the pins: 12 by `#check`, in Tau Ceti `RepresentationTheory/Induction/Brauer/DegreeZero.lean` (the definition of the span, the induction-stability theorem and the proof of the main theorem read), `GroupTheory/Elementary.lean`, `RepresentationTheory/BaseChange.lean`, with `Subgroup.indClassFun` and Mathlib `AlgebraicClosure` by `#check` alone. The seven names the change adds resolve; four untouched names fail (C03, N01).
- Cross-roadmap citations resolved: BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a and its ownership paragraph on `main`; CharacterTheory on `main`.
- Overlap check: read ModularInduction, ModularCharactersAndBlocksPartII and FiniteGroupInvariants as they are on `main` (their open revisions were not read); nothing shared with the change. The one shared object, Brauer's theorem in degree zero with BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a, has owner InductionRestriction §6.2 (D01).
- Elaboration: 13 `sorry` warnings, no error. No sorried declaration was added or changed, so no one-tactic probe was needed.
- Headlines: the four of the Summary are untouched; §6.2 is not among them and `Suggested.lean` states nothing for it.
- Downstream use: §6.2, 7 clauses: finite `G` → Mathlib `Finite`; `e` → `Monoid.exponent`; primitive root → `IsPrimitiveRoot`; `V`, its character → `FDRep`, `FDRep.character`; induced class function → Tau Ceti `Subgroup.indClassFun`; elementary → `TauCeti.IsElementary`; `ℤ`-span → `AddSubgroup.closure`. The statement elaborates on these carriers; `[FiniteIndex]` is inferred.
- Dependency check output: `depcheck: 38 roadmaps, 135 edges, 0 problem(s)`.

Source independence: changed passages only; 5 passages compared (§6.2's statement, route and Checks, the Layer 6 opening, the Dependencies sentence) with 1 source, Deligne 1973, which could not be read; the route's wording was compared with the docstrings of Tau Ceti's `DegreeZero.lean` instead, none shared. Largest shares of the README's locators: Serre GTM 42 and Isaacs 1976, about 10 of 27 each. Arrangement not compared: no layer added, removed or reordered.

Research link: §6.2 is Deligne's degree-zero form of Brauer's induction theorem (Deligne 1973, Proposition 1.5), which Deligne uses to make local constants inductive in degree zero; BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a uses it for the local Langlands comparison. Layers 5 and 7 are Clifford theory and Schur multipliers (Isaacs 1976). Rests on the README's references and that consumer.

## Not verifiable

- Deligne 1973, Proposition 1.5 and Scholie 1.6, p. 510 (§6.2): Springer LNM 349 is behind a paywall and the manifest records the source as cited by its locator alone. Whether the source states `H` elementary was not checked; the route of §6.2 gives elementary `H` in any case.

Automatic checks set aside as false positives: six Lean names the citation resolver found nowhere are declared in this roadmap's `Suggested.lean`, and a seventh is the roadmap's own namespace; the signature check's lead that `AbstractUCE.derived` lost `[Group G]` is wrong, since a free group is a group for every index type.

## Source issues

- none

## For the human reviewers

- Not tested: Deligne 1973 (Springer LNM 349), the only source of §6.2, is behind a paywall. §6.2's wording was not compared with it and its locator (Proposition 1.5, Scholie 1.6, p. 510) is unverified.
- Tau Ceti's `RepresentationTheory/Induction/Brauer/DegreeZero.lean` names Levent Alpöge's formalization as a reference. `Suggested.lean` declares nothing for §6.2, so no declaration of this folder is adapted from it.
