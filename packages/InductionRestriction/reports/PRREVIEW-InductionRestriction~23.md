# Review of InductionRestriction (pull request #6696 at 7ef63cc)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `9fa97cc`, so this round read the pull request's title and description against this head. Every sentence they make about this folder is true at this head, the counts in them (4 theorems, three roadmaps, 9 files) are those of this head, and both points the previous review raised about the description are repaired. No finding; one small correction and one format note are carried over, both about untouched text, and neither blocks. For the human reviewers: Deligne's paper, the only source of §6.2, is behind a paywall and was not read.

## C01 — Untouched text: Layer 2 and §6.1 name three declarations that the pinned Tau Ceti does not have

In Layer 2's *In Tau Ceti* line (line 247), in §6.1 (line 952) and in the Layer 6 supplier contract (line 1610), `TauCeti.Rep.finrank_ind`, `TauCeti.Rep.indSubtypeEquivPi` and `TauCeti.ClassFunction.linearIndependent_character_fdRep` are declared nowhere at the pin: a search of the pinned Tau Ceti and Mathlib finds no `indSubtypeEquivPi` and no `linearIndependent_character_fdRep`, and the only `finrank_ind` is in `TauCeti/Algebra/Category/FiniteIsocrystal/Induction.lean`, about isocrystals. The nearest declarations are `Representation.finrank_indV`, `TauCeti.Rep.coindSubtypeEquivPi`, and `TauCeti.linearIndependent_character` or `TauCeti.ClassFunction.linearIndependent_ofCharacter`. This text is on `main` and is for a separate pull request.

## N01 — Untouched text: six names in §5.2 and the Layer 5 supplier contracts carry a `TauCeti.` prefix their declarations do not have

`TauCeti.Representation.conjSubrep`, `…conjSubrepOrderIso`, `…isAtom_conjSubrep_iff`, `…isotypicComponents_eq_range`, `…exists_isAtom_forall_nonempty_linearEquiv_conjSubrep` and `…isSemisimpleRepresentation_comp_subtype` (lines 749–773, 829, 1584–1597) are declared in the namespace `Representation` (`conjSubrep` in `TauCeti/RepresentationTheory/Induction/Clifford/Basic.lean`, under `namespace Representation`). For a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `9fa97cc`) had no finding; its remarks are accounted for here.

- C01 — repaired: the description now reads "#3027 adds §6.2 as well, with the older route, and the two texts conflict; when `main` is merged into #3027 after this part, this text replaces its own."
- C02 — repaired: "AnalyticNumberTheoryPartI adds no section. It corrects the sign of the norm power in §2.3a's idelic form"; "Of the 9 files" agrees with the 9 files this head changes; four section theorems in three roadmaps.
- C03 — not repaired: untouched text, written again as C01.
- N01 — not repaired: untouched text, written again as N01.

What was checked, in brief. The worker's automatic checks all passed on this head. The dependency check, run again, reported no upward citation and no cycle. `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else. The folder on `main` has not changed since the merge base, and BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a on `main` is as the description's paragraph on it says (its section at line 100, its ownership paragraph at line 1075).

The description against this head, sentence by sentence for this folder:
- "One section each: … Brauer's theorem in degree zero (InductionRestriction §6.2)": the one heading the folder's change adds.
- "InductionRestriction §5.2 gains an *In Tau Ceti* line naming the six declarations …": line 767 names six, from `Representation.conjSubrepHom` to `Representation.isotypicComponentsEquivQuotientInertia_smul`; all six are declared at the pin, and the Layer 5 contract lists them.
- "its `Suggested.lean` takes `[Nontrivial V]` … in place of a `letI`": so the diff against `main` shows.
- "§6.2 also names Tau Ceti's theorem … its *Needs* line, the Layer 6 dependencies and the supplier contracts name the declarations the route now uses": true of all four places.
- "three are byte-identical to their versions in #3027 (… InductionRestriction's `Suggested.lean`)": this folder's `Suggested.lean` agrees line for line with the one at #3027's head, and the two READMEs differ, as the description says.
- The title's "4 published theorems in three roadmaps": the head adds §§0.1b and 4.1a (ArithmeticDirichletSeriesPartII), §0.7 (ExplicitNumberFields) and §6.2 here.
- Nothing a reader must know of is unstated for this folder: it revises a roadmap on `main`, removes or renumbers no section, removes no declaration, and adds no roadmap as a supplier.

## Verified sound

| Statement | Instance | Values computed | Result | Change |
|---|---|---|---|---|
| §6.2, first Check (cited by the description) | `S₃`; classes `1`, transpositions, 3-cycles | `Ind_{A₃}ω − Ind_{A₃}1 = (2,0,−1)−(2,0,2) = (0,0,−3)`; `Ind_{C₂}sign − Ind_{C₂}1 = (3,−1,0)−(3,1,0)`; sum `(0,−2,−3) = ψ−2` | true | none |
| §6.2 against the pin (the description's "algebraically closed, `H` over all subgroups") | `FDRep.character_sub_finrank_mem_indLinearCharacterDiffSpanInt` | `#check`: `[IsAlgClosed k] [CharZero k]`, `[Finite G]`, membership in `indLinearCharacterDiffSpanInt k G` | description true | none |
| `cliffordObstruction_eq_native` (the description's `[Nontrivial V]`) | this head | binder `[Simple V] [Nontrivial V]`; no `letI`; proved, no warning | agrees | none |
| §5.2 record line | six names | each declared in `TauCeti/RepresentationTheory/Induction/Clifford/` (`Basic.lean`, `Orbit/Index.lean`), namespace `Representation` | resolve | none |

The rows for the untouched statements stand as in the previous review, of `9fa97cc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed since `9fa97cc`) | n/a | n/a | n/a | §6.2's *Needs* cites this roadmap, Tau Ceti and Mathlib only |

- Source locators checked against the text: 0 new (no changed passage); Deligne 1973 for §6.2 remains unreadable.
- Library declarations opened at the pins: 5 by `#check` (the degree-zero theorem, its span, its induction stability, `TauCeti.IsElementary.subgroup`, `FDRep.character_baseChange`), 7 by search of the pinned sources (the six of §5.2, `conjSubrep`); 3 names of untouched text are absent (C01).
- Cross-roadmap citations resolved: BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a and its ownership paragraph on `main`.
- Overlap check: read ModularInduction, ModularCharactersAndBlocksPartII and FiniteGroupInvariants as the previous review did (no change since); nothing shared. The one shared object, Brauer's theorem in degree zero with BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a, has owner InductionRestriction §6.2 (D01). #3027 adds §6.2 too; the description states that this text replaces it. #6769 conflicts with this head in the README, #6847 and #6911 merge cleanly; the description's shared-folder paragraph states the order rule.
- Elaboration: 13 `sorry` warnings, no error, no other message. No statement changed, so no one-tactic probe.
- Dependency check output: `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`.
- Automatic checks: all passed.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage since `9fa97cc`; largest shares of the README's locators Serre GTM 42 and Isaacs 1976, about 10 of 27 each, as the previous review counted; arrangement not compared, no layer added, removed or reordered. Deligne 1973 could not be read.

Research link: §6.2 is Deligne's degree-zero form of Brauer's induction theorem (Deligne 1973, Proposition 1.5), which Deligne uses to make local constants inductive in degree zero; BaseChangeAndGaloisRepresentationsForUnitaryGroups 10.0a uses it for the local Langlands comparison. Layers 5 and 7 are Clifford theory and Schur multipliers (Isaacs 1976). Rests on the README's references and that consumer.

Scope: mainstream mathematics — finite-group representation theory. Serre, Linear Representations of Finite Groups (Springer GTM, 1977) and Deligne in Modular Functions of One Variable II (Springer LNM, pp. 501–597), both verified in Crossref's records; Isaacs (Academic Press 1976), Curtis–Reiner (Wiley 1981), Weibel (AMS GSM 145, 2013) as the README gives them, not opened.

## Not verifiable

- Deligne 1973, Proposition 1.5 and Scholie 1.6, p. 510 (§6.2): Springer LNM 349 is behind a paywall and the source is recorded as cited by its locator alone.
- The description's "#3027 stays open and is unchanged": the state of that pull request was not examined beyond the two files of this folder at its head.

Automatic checks set aside as false positives: six Lean names the citation resolver found nowhere are declared in this roadmap's `Suggested.lean` (five of §7.1, one of §2.1), and a seventh is the roadmap's own namespace; the signature check's lead that `AbstractUCE.derived` lost `[Group G]` is wrong, since a free group is a group for every index type. The resolver's two other leads are real and are C01.

## Source issues

- none

## For the human reviewers

- Not tested: Deligne 1973 (Springer LNM 349), the only source of §6.2, is behind a paywall. §6.2's wording was not compared with it and its locator (Proposition 1.5, Scholie 1.6, p. 510) is unverified.
- Tau Ceti's `RepresentationTheory/Induction/Brauer/DegreeZero.lean` names Levent Alpöge's formalization as a reference. `Suggested.lean` declares nothing for §6.2, so no declaration of this folder is adapted from it.
