# Review of InductionRestriction (pull request #6696 at 3ec8b4d)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 96 changed lines since `2eed295`. I checked the new §6.2, the record line added to §5.2, the six declarations added to the supplier contracts and the changed `cliffordObstruction_eq_native`, against the pinned libraries, the roadmaps on `main` and #3027's head. The mathematics of §6.2 is right: the statement holds, its two Checks compute as written, and every declaration the change names exists at the pins. One finding remains. On `main`, BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a already states and owns the complex case of the same theorem, and the edit that makes 10.0a cite §6.2 stays behind in #3027, so merging this part alone leaves the theorem with two owners (R01). There are also three small corrections, one of them about untouched text, and one format note about untouched text; none of these block. The only matter for the human reviewers is that Deligne's paper, the sole source of §6.2, is behind a paywall and was not read.

## R01 (P2) — After this part merges, Brauer's theorem in degree zero has two owners on `main`: §6.2 here and BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a

An implementer, or the progress tools, would find the same theorem planned in two roadmaps with no citation between them. The roadmap that consumes it would also go on owning the weaker form instead of citing the general one.

On `main`, `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups/README.md` states 10.0a (line 100): for finite `G` and a complex representation `ρ`, `tr ρ − dim ρ` is an integral combination of `Ind_H^G χ − Ind_H^G 1` with `H` a subgroup and `χ` linear. Its ownership paragraph (line 1075) lists "Brauer's theorem in degree zero (10.0a)" among the statements that roadmap owns. Its *Needs* cites only InductionRestriction Layer 6. §6.2 here states the same identity over every field of characteristic zero containing a primitive `e`-th root of unity, with `H` elementary. Taking `k = ℂ` gives 10.0a. The scope of this roadmap (line 1472) owns every statement of Layers 0–7. This pull request does not touch BaseChangeAndGaloisRepresentationsForUnitaryGroups. At #3027's head, 10.0a reads "*Corollary of:* InductionRestriction §6.2" and its ownership paragraph says the theorem "is owned by InductionRestriction §6.2". This part carries the new owner without that citation. BaseChangeAndGaloisRepresentationsForUnitaryGroups consumes InductionRestriction Layer 6, so only §6.2 can be the owner.

The smallest repair would be to bring #3027's two edits to BaseChangeAndGaloisRepresentationsForUnitaryGroups into this pull request: the *Corollary of* line of 10.0a and the ownership sentence. The alternative is to leave §6.2 to the rest of #3027, which merges it together with that citation. Either way, the description would say which was done.

## C01 — §6.2 does not say that the pinned Tau Ceti already proves its algebraically closed case, and its route asks for a lemma the pin has

An implementer who follows the route would prove again a theorem and a lemma that Tau Ceti already has. This also contradicts the scope paragraph's rule (line 1479) that a statement the pinned Tau Ceti has names the declarations that realise it.

Tau Ceti's `RepresentationTheory/Induction/Brauer/DegreeZero.lean` has `FDRep.character_sub_finrank_mem_indLinearCharacterDiffSpanInt`. It assumes `[IsAlgClosed k] [CharZero k]` and a finite `G`, and puts `V.character − finrank k V` in `TauCeti.ClassFunction.indLinearCharacterDiffSpanInt k G`, the additive closure of `indClassFun χ − indClassFun 1` over all subgroups `H` and all `χ : H →* kˣ`. The same file has the inflation and induction closure lemmas `Subgroup.comp_mk'_mem_indLinearCharacterDiffSpanInt` and `Subgroup.indClassFun_mem_indLinearCharacterDiffSpanInt`. The route says "On the way prove the compatibility of induction with inflation along `G → G/Z`" (line 986). That compatibility is `Subgroup.indClassFun_map_mk'` (`Induction/ClassFunction.lean`): for `N ≤ H` and a class function `f`, inducing to `G ⧸ N` from `H ⧸ N` and then inflating equals inducing `f ∘ mk'` from `H`. I checked all five with `#check` at the pin. The target stays: it is stronger on two counts, since `H` must be elementary and `k` need not be algebraically closed.

The repair has three parts:
- Add one sentence to §6.2 saying that the algebraically closed case, with `H` ranging over all subgroups, is `FDRep.character_sub_finrank_mem_indLinearCharacterDiffSpanInt`, and that the target sharpens it.
- In the route, cite `Subgroup.indClassFun_map_mk'` in place of "On the way prove …".
- List these names in the Layer 6 entry of the Tau Ceti supplier contracts.

## C02 — The description names only §6.2 for this folder; the change does two other things here

The description's one mention of this roadmap is "Brauer's theorem in degree zero (InductionRestriction §6.2)". The change to the folder also adds a record line to §5.2, naming six Tau Ceti declarations (`Representation.conjSubrepHom` through `Representation.isotypicComponentsEquivQuotientInertia_smul`), and adds the same six to the supplier contracts. It also changes the signature of `Suggested.lean`'s `cliffordObstruction_eq_native`, which now takes `[Nontrivial V]` as an instance binder in place of a `letI`. Adding a clause would fix this: "InductionRestriction §6.2; alongside, a record line in §5.2 for the Tau Ceti action on isotypic components, and `cliffordObstruction_eq_native` takes `[Nontrivial V]` as a binder." Separately, the head contradicts the title ("15 published theorems in six roadmaps"), "the text of all 12 files" and the paragraph saying QuasiRiemannHypothesis §5.4a is not in this part. The head has 13 files, and QuasiRiemannHypothesis gains §5.4a. The review of that folder covers this.

## C03 — Untouched text: Layer 2 and §6.1 name three declarations that the pinned Tau Ceti no longer has

These are in Layer 2's *In Tau Ceti* line (line 247), §6.1 (line 952) and the Layer 6 supplier contract (line 1604). `#check` fails at the pin for `TauCeti.Rep.finrank_ind`, `TauCeti.Rep.indSubtypeEquivPi` and `TauCeti.ClassFunction.linearIndependent_character_fdRep`. The nearest declarations at the pin are:
- `Representation.finrank_indV` and `TauCeti.Rep.coindSubtypeEquivPi`, the latter for coinduction over right cosets (both in `Induction/FiniteDimensional/Basic.lean`);
- for linear independence, `TauCeti.linearIndependent_character` (`Character/LinearIndependent.lean`, algebraically closed) or `TauCeti.ClassFunction.linearIndependent_ofCharacter` (`CharacterTable/Independence.lean`, with `|G|` invertible).

This is for a separate pull request.

## N01 — Untouched text: six names in §5.2 and the Layer 5 supplier contracts carry a `TauCeti.` prefix that their declarations do not have

The six are `TauCeti.Representation.conjSubrep`, `…conjSubrepOrderIso`, `…isAtom_conjSubrep_iff`, `…isotypicComponents_eq_range`, `…exists_isAtom_forall_nonempty_linearEquiv_conjSubrep` and `…isSemisimpleRepresentation_comp_subtype` (lines 749–773, 829, 1578–1591). Each fails to resolve as written and resolves as `Representation.…`. The previous review raised this as N01, and it is not repaired.

<details><summary>What was checked</summary>

The worker's automatic checks all passed on this head. The check that every supplier this roadmap cites comes earlier in the merge order read 144 citations among 38 roadmaps and found no supplier cited from later in the order and no cycle, so nothing holds this revision behind another roadmap. `Suggested.lean` elaborates with the 13 `sorry` warnings and nothing else.

Previous review's remarks:
- C01 is repaired: §5.2 now ends "*In Tau Ceti:* `Representation.conjSubrepHom`, `Representation.isotypicComponentsMulAction`, …", and the same six names are in the supplier contracts. Each resolves at the pin and states what the bullet asks for.
- N02 is repaired: `cliffordObstruction_eq_native` takes `[Nontrivial V]` and `fun _ hc`, and the two linter warnings are gone.
- N01 is not repaired (N01 above).

Other checks:
- This folder's text is byte-identical to #3027's head, so the two heads agree on this roadmap.
- The README at the merge base and the head have the same 12 layer ids. §6.2 is a new id that the README at the merge base never mentions, and nothing is removed or retitled.
- A probe statement of §6.2 elaborates against the pins with Mathlib and Tau Ceti carriers only.
- No changed section cites another roadmap as a supplier.

Not verifiable: Deligne 1973 (below). Automatic checks set aside as false positives: six Lean names that the citation resolver found nowhere, all declared in this roadmap's `Suggested.lean` (five of §7.1, one of §2.1), and the roadmap's own namespace; a signature lead that `AbstractUCE.derived` lost `[Group G]` (a free group is a group for every index type). All lie in untouched text. The resolver's two other leads are real and are C03.
</details>

## Verified sound

| Statement | Instance | Values computed | Result | Change |
|---|---|---|---|---|
| §6.2, first Check | `S₃` over `ℚ(ζ₃)`; classes `1`, transpositions, 3-cycles | `Ind_{A₃}ω = (2,0,−1)`, `Ind_{A₃}1 = (2,0,2)`; `Ind_{C₂}sign = (3,−1,0)`, `Ind_{C₂}1 = (3,1,0)`; sum `(0,0,−3)+(0,−2,0) = ψ−2` | Check true | none |
| §6.2, second Check (negative control) | `S₃` over `ℚ` | `Hom(C₃,ℚˣ)` trivial; `C₂` gives only sign; span `= ℤ·(0,−2,0)`, zero at 3-cycles, while `ψ−2 = −3` there | Check true; hypothesis needed | none |
| §6.2, trivial group | `G = 1`, `e = 1`, any characteristic-0 field | `χ_V − dim V = 0`, in every span | holds | none |
| §6.2, cyclic | `C₂` over `ℚ`, `ζ = −1` | `sign − 1 = Ind_G(sign − 1)`; regular `(2,0) − 2 = (0,−2) = Ind_G(sign−1)` | holds | none |
| §6.2, non-abelian 2-group | `Q₈` over `ℚ(i)`; classes `1, −1, ±i, ±j, ±k` | `ψ−2 = (0,−4,−2,−2,−2) = Ind_{⟨i⟩}(λ−1) + Ind_{Q₈}(ε_i−1) = (0,−4,−2,0,0)+(0,0,0,−2,−2)` | holds; `⟨i⟩`, `Q₈` elementary | none |
| §6.2 route, "contains the centre" | `ρ = Ind_K χ` irreducible, `z ∈ Z∖K` | induced character at `z` is `0`; Schur gives `deg ρ · ω(z) ≠ 0` | `Z ≤ K` forced; `Q₈`: `⟨i⟩ ⊇ {±1}` | none |
| §6.2 route, descent to `k` | linear `χ` of `H ≤ G` | `χ(h)^{ord h} = 1`, `ord h ∣ e`; `k` has `e` distinct `e`-th roots, mapping onto `μ_e(k̄)` | descent valid | none |
| §6.2 against the pin | `FDRep.character_sub_finrank_mem_indLinearCharacterDiffSpanInt` | pin: `IsAlgClosed`, `CharZero`, all `H`; §6.2: roots of unity only, `H` elementary | §6.2 strictly stronger | C01 |
| §6.2 against BaseChange… 10.0a on `main` | `k = ℂ` | 10.0a: `ℂ`, `H` any subgroup; follows from §6.2; both own it | two owners | R01 |
| Layer 6 intro, §6.2's field | intro sentence and §6.2's hypotheses | both: characteristic 0, primitive root of order `exp G` | agree | none |
| §5.2 record line | six `#check`s at the pin | stabilizer lemma needs `[FiniteDimensional]`, `[IsIrreducible]`, `σ` an atom; pretransitivity `[IsIrreducible]`; all match the bullet's `W` simple | names correct | none |
| `cliffordObstruction_eq_native` | elaborated type; `Obstruction/Basic.lean` section variable `[Nontrivial A]` | binder `[Nontrivial ↑V.V]`; `Simple → IsIrreducible → Nontrivial` | proved, no warning | none |

The rows of the earlier reviews for the untouched headlines (§§5.2, 5.3, 7.1, 7.5, 7.7) stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 6 opening (rewrapped sentence) | CharacterTheory (link) | yes, on `main` | n/a | not a supplier citation: CharacterTheory consumes the lattice |
| §6.2 *Needs* | no other roadmap | n/a | n/a | only this roadmap's Layers 0, 2, 6, Tau Ceti and Mathlib |

- Source locators of the changed text: 1 (Deligne, Proposition 1.5 and Scholie 1.6, p. 510), not readable (recorded as uncertified).
- Library declarations opened at the pins, 31 by `#check`. In Tau Ceti: `GroupTheory/Elementary.lean`, `Induction/Monomial.lean`, `BaseChange.lean`, `Induction/ClassFunction.lean`, `Induction/Brauer/DegreeZero.lean`, `Induction/Brauer/Induction.lean`, `Clifford/Basic.lean`, `Clifford/Orbit/Index.lean`, `Clifford/Obstruction/Basic.lean`, `Simple/Basic.lean`, `Semisimple/Restriction.lean`, `Induction/FiniteDimensional/Basic.lean`, `CharacterTable/Independence.lean`, `Character/LinearIndependent.lean`. In Mathlib: `Rep.res`, `QuotientGroup.mk'`, `AlgebraicClosure`. All names the change adds resolve; 9 untouched names fail (C03, N01).
- Cross-roadmap citations resolved: BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a and its ownership paragraph on `main` and at #3027's head; CharacterTheory on `main`.
- Overlap check: read ModularInduction, ModularCharactersAndBlocksPartII, CharacterTheory and InductionRestrictionPartII (`main`) and FiniteGroupInvariants (open, #6701's head). Nothing is shared with the change: ModularInduction leaves induction theorems at the level of class functions to this roadmap. The one shared object, found by searching for the theorem, is Brauer's theorem in degree zero with BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a (R01). Its owner should be InductionRestriction §6.2.
- Other open pull requests: #3027 changes this roadmap identically and merges cleanly with this head. No open pull request drops an id this roadmap cites.
- Elaboration: 13 `sorry` warnings, no other warning, no error. No sorried declaration was added or changed, so no one-tactic probe was needed. `cliffordObstruction_eq_native`'s elaborated type was compared with the README (line 1231).
- Downstream use: §6.2, 7 clauses: finite `G` → Mathlib `Finite`; `e` → `Monoid.exponent`; primitive root → `IsPrimitiveRoot`; `V` and its character → `FDRep`, `FDRep.character`; induced class function → Tau Ceti `Subgroup.indClassFun`; elementary → Tau Ceti `TauCeti.IsElementary`; `ℤ`-span → `AddSubgroup.closure`. It elaborates; the `[FiniteIndex]` instances are inferred.

Source independence: changed passages only; 5 passages compared (§6.2's statement, route and Checks, the Layer 6 opening, the Dependencies sentence). The only external source, Deligne 1973, could not be read. The route's wording follows that of BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a (project text, not a source). Largest shares of the README's locators, by a rough count: Serre GTM 42 and Isaacs 1976, 10 of 27 each. Arrangement not compared: no layer added, removed or reordered.

Research link: §6.2 is Deligne's degree-zero form of Brauer's induction theorem (Deligne 1973, Proposition 1.5). Deligne uses it to make the local constants of Langlands and Deligne inductive in degree zero, and BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a uses it for the local Langlands comparison. Layers 5 and 7 are Clifford theory and Schur multipliers (Isaacs 1976). This line rests on the README's references and on that consumer.

## Not verifiable

- Deligne 1973, Proposition 1.5 and Scholie 1.6, p. 510 (§6.2): Springer LNM 349 is behind a paywall, and the manifest records the source as cited by its locator alone. Whether the source states `H` elementary was not checked; the route of §6.2 gives elementary `H` in any case.

Automatic checks set aside as false positives: six Lean names that the citation resolver found nowhere are declared in this roadmap's `Suggested.lean`, and a seventh is the roadmap's own namespace; the signature check's lead that `AbstractUCE.derived` lost `[Group G]` is wrong, since a free group is a group for every index type.

## Source issues

- none

## For the human reviewers

- Not tested: Deligne 1973 (Springer LNM 349), the only source of §6.2, is behind a paywall. §6.2's wording was not compared with it, and its locator (Proposition 1.5, Scholie 1.6, p. 510) is unverified.
- Tau Ceti's `Induction/Brauer/DegreeZero.lean` names Levent Alpöge's formalization (`GlobalTheory.Published.BrauerDegreeZero`) as a reference. `Suggested.lean` declares nothing for §6.2, so no declaration of this folder is adapted from it.
