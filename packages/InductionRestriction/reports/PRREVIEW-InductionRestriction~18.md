# Review of InductionRestriction (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines that changed since `45a4865`. All 38 are the text of `main`, brought in by a merge: the pull request's own change to this folder is the same 81 README lines (§6.2) that the previous review accepted, and `Suggested.lean` is identical to `main`'s. The merged-in passages (the action of `G` on isotypic components in §5.2, one renamed declaration in §7.4, the restated `cliffordObstruction_eq_native`) are mathematically correct and every declaration they name exists at the pins. Accepted, with no finding, one small correction and two format notes, none blocking and all three about text this pull request shares with `main`; Deligne's paper stays unread behind a paywall, as before, for the human reviewers.

## C01 — The new API bullet of §5.2 asks for an action and three theorems that the pinned Tau Ceti already has

The bullet "the action behind the orbit statement" (README lines 749–766) says "package `TauCeti.Representation.conjSubrep` as an action of `G`", "Prove first that `ρ(g)` carries the isotypic component …", "then prove that the action on components is transitive, that the stabilizer … is `TauCeti.inertia` of `σ`, and that `Representation.isotypicComponentsEquivQuotientInertia` is `G`-equivariant". An implementer reads this as open work. At the pin all of it is done: `Representation.conjSubrepHom` (`G →*` order automorphisms, in `TauCeti/RepresentationTheory/Induction/Clifford/Basic.lean`), and in `TauCeti/RepresentationTheory/Induction/Clifford/Orbit/Index.lean` the instance `Representation.isotypicComponentsMulAction` (`g · c = ρ(g)(c)`), `Representation.conjSubmoduleHom_isotypicComponent`, `Representation.isPretransitive_isotypicComponents`, `Representation.stabilizer_conjSubrepIsotypicComponent_one` and `Representation.isotypicComponentsEquivQuotientInertia_smul`. I checked each with `#check` at the pin.

The statements stay as they are; the smallest change is a line after the bullet, `*In Tau Ceti:*` followed by those six names, and the same names in the Tau Ceti entry of the supplier contracts. The bullet is `main`'s text (the merge brought it here unchanged), so the repair can equally be made on `main` and arrive by the next merge.

## N01 — Four names in the merged-in §5.2 text carry a `TauCeti.` prefix that the declarations do not have

`TauCeti.Representation.conjSubrep`, `TauCeti.Representation.conjSubrepOrderIso`, `TauCeti.Representation.isAtom_conjSubrep_iff` and `TauCeti.Representation.isotypicComponents_eq_range` (README lines 749–760, repeated at 1579–1580) are declared in the root namespace `Representation`: `#check @TauCeti.Representation.conjSubrep` fails at the pin and `#check @Representation.conjSubrep` succeeds. The same bullet writes the other four names correctly without the prefix. Drop the prefix from these four. (The older Route paragraph has the same slip on `exists_isAtom_forall_nonempty_linearEquiv_conjSubrep`.)

## N02 — `cliffordObstruction_eq_native` now elaborates with two linter warnings besides `sorry`

`Suggested.lean` lines 313–316: the statement opens with `letI : Nontrivial V := …`, the proof repeats it where the goal is a proposition (the linter asks for `let`/`have`), and `fun c hc => hc.symm` leaves `c` unused. Writing the instance as a binder `[Nontrivial V]` (or passing it explicitly to `TauCeti.cliffordObstruction`), and `fun _ hc`, removes both warnings and the `letI` from the signature. The file is `main`'s, line for line.

<details><summary>What was checked</summary>

Of the worker's automatic checks, two reported on this head, both on the same declaration (N02); every other check passed. The check that suppliers come earlier in the merge order and that no roadmaps cite each other in a cycle reported 37 roadmaps, 163 edges and no problem (no upward citation, no cycle). `Suggested.lean` elaborates with 13 `sorry` warnings and the two linter warnings of N02, no error. The pull request's change to this folder against `main` is the same 81 lines as at `45a4865` (the two diffs compare equal line for line); the diff of `Suggested.lean` against `main` is empty; every file the pull request changes lies under `TauCetiRoadmap/`, and under `TauCetiRoadmap/RepresentationTheory/` only in the three named folders. The description's sentences about this roadmap (it gains §6.2, loses or renumbers no section, gains no supplier, `Suggested.lean` unchanged) agree with the head. The seeded-sample target in the changed text is §5.2; its new passage carries no source locator. No changed section cites another roadmap, so there is no table of supplier citations.

## Previous findings

- none: the previous report (of `45a4865`) had no finding, no small correction and no format note.

## Not verifiable

- Deligne 1973, Proposition 1.5 and Scholie 1.6, p. 510 (§6.2, untouched since `45a4865`): Springer LNM 349 is behind a paywall and the source is recorded as cited by its locator without the text.

Automatic checks set aside as false positives: eight Lean names in the README that the citation resolver found nowhere (six names of §7.1 and one of §2.1 are declared in this roadmap's `Suggested.lean`, the eighth is the roadmap's own namespace); and a signature lead that the commutator subgroup of the free group in §7.1 lost a `[Group G]` binder (a free group is a group for any index type). All are in untouched text.
</details>

## Verified sound

| Statement | Instance | Values computed | Result | Change |
|---|---|---|---|---|
| §5.2 bullet, Check | `S₃ ⊵ A₃` over `ℂ`, `W` of dimension 2 | `Res = λ ⊕ λ²`; a transposition inverts `A₃`, so swaps the two lines; stabilizer `A₃`; `[G:T] = 2` components | Check true | none |
| §5.2 bullet, stabilizer = inertia | `C₄` on `ℚ²`, `N = ⟨g²⟩`; `Q₈`, `N = Z`, faithful `W` | both: `Res` = 2 copies of the sign, 1 component, stabilizer `G`, `T = G`, `G ⧸ T` one point | holds | none |
| §5.2 bullet, degenerate | `N = G`; `N = 1` | `N = G`: 1 component `W`, `T = G`; `N = 1`: `Res` = `dim W` trivial copies, 1 component, `T = G` | holds | none |
| §5.2 bullet, action laws and equivariance | `conjSubrep_conjSubrep`, `…EquivQuotientInertia_conjSubrepIsotypicComponent` at the pin | `g·(h·σ) = (gh)·σ` (left action); component of `g·σ` ↦ `gT`; `g·(c_h) = c_{gh}` ↦ `ghT = g·(hT)` | left cosets, consistent | none |
| §5.2 bullet, stabilizer lemma | `conjSubrepIsotypicComponent_eq_iff` at the pin | `c_g = c_h ↔ g⁻¹h ∈ T`; at `g = 1`: `h` fixes `c_1 ↔ h ∈ T` | matches the bullet | none |
| §5.2 bullet, transitivity lemma | `isotypicComponents_eq_range` at the pin | `[ρ.IsIrreducible]`, `σ` an atom: components `= range (g ↦ component of g·σ)` | matches | none |
| §7.4, "the kernel is central" | `TauCeti.FactorSet.range_inl_le_center_iff` | `range inl ≤ center ↔ ∀ g a, g • a = a`; trivial action on `kˣ` gives central | supports the sentence; old name `inl_range_le_center` no longer exists there | none |
| `cliffordObstruction_eq_native` | signature at the pin | `TauCeti.cliffordObstruction` takes `c • 𝟙 A = f`; file's `hScalar` is `f = c • 𝟙 V`, converted by `.symm`; `Nontrivial V` from simplicity | elaborates, proved, no `sorry` | N02 |
| Module docstring, §5.2 paragraph | `Representation.conjSubrep_one`, `conjSubrep_conjSubrep` | `conjSubrep ρ 1 σ = σ`; `conjSubrep ρ g (conjSubrep ρ h σ) = conjSubrep ρ (g*h) σ` | names and laws as stated | none |

The rows of the previous review, of `45a4865`, for untouched statements (§6.2 and the headlines §§5.2, 5.3, 7.1, 7.5) stand as they are there.

- Source locators of the changed text: 0 (the merged-in passages add none).
- Library declarations opened at the pins: 19 by `#check` (Tau Ceti `Induction/Clifford/Basic.lean`, `Induction/Clifford/Orbit/Basic.lean`, `Induction/Clifford/Orbit/Index.lean`, `Induction/Clifford/Obstruction/Basic.lean`, `GroupTheory/GroupExtension/Of/FactorSet.lean`; Mathlib `MulAction.orbitEquivQuotientStabilizer`); the four prefixed names of N01 fail as written and resolve without the prefix, 1 old name is gone and correctly replaced.
- Cross-roadmap citations resolved: 0 in the changed text.
- Overlap check: read ModularInduction, ModularCharactersAndBlocksPartII, CharacterTheory (main) and FiniteGroupInvariants, ArtinRepresentations (open); nothing shared: they cite Clifford theory from InductionRestriction Layer 5 or from Tau Ceti and state no action on isotypic components. No other open pull request changes this roadmap and none drops an id it cites.
- Elaboration: 13 `sorry` warnings, 2 linter warnings (N02), no error. No sorried declaration was added or changed, so no one-tactic probe was needed.
- README at the merge base against the head: unchanged from the previous review (12 layer ids kept, §6.2 added, nothing removed).
- Order of suppliers: the check of the merge order read 37 roadmaps and 163 edges and reported no problem (no upward citation, no cycle).

Source independence: changed passages only; 0 passages compared with 0 sources (the changed passages cite no source; their wording is that of `main`). Largest share of locators as in the previous review: Serre GTM 42, 11 of 36. Arrangement not compared: no layer is added, removed or reordered.

Research link: §6.2 is Deligne's degree-zero form of Brauer's induction theorem (Deligne 1973, Proposition 1.5), by which the Langlands–Deligne local constants are inductive in degree zero; BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a uses it. Layers 5 and 7 are Clifford theory and Schur multipliers (Isaacs 1976). Rests on the README's references and that consumer.

## Source issues

- none

## For the human reviewers

- Not tested: Deligne 1973 (Springer LNM 349), the only source of §6.2, is behind a paywall; §6.2's wording was not compared with it, and its locator (Proposition 1.5, Scholie 1.6, p. 510) and field hypothesis are unverified.
- Neither recorded decision applies to this folder: BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a keeps its statement and cites §6.2 as its general form.
- C01, N01 and N02 concern lines identical on `main` (README §5.2 bullet, `Suggested.lean` lines 313–316); whether they are repaired here or on `main` is a choice of where to edit.
