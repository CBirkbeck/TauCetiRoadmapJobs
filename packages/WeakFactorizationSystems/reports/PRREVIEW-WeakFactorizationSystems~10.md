# Review of WeakFactorizationSystems (pull request #7683 at 39f634f)
Folder: `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 177 changed lines since `784cd2c`. The change deletes Layer 5 of this roadmap (nine items, two Checks, three Lean declarations) and hands its subject to `AlgebraicWeakFactorizationSystems`; every deleted statement was found again, with the same mathematics, in that roadmap at this head, and the mutual citation the previous review raised is gone. One finding blocks: a roadmap on `main` is the record of what it asks for, and a layer of it may not be removed, so Layer 5 is to be restored under its ids. There is one small correction, not blocking, and one question for the human reviewers: whether the transfer of ownership agreed between the authors may stand against that rule.

## R01 (P1) — The head removes Layer 5, "Algebraic weak factorization systems", with its items §5.1.1–§5.3.2, its Checks and its three Lean declarations, from a roadmap that is on `main`

A roadmap on `main` is read as the record of what the library is asked to contain: its layer ids key the progress record, and other texts cite its items by id. A layer that disappears takes its ids with it. At `main` the family's `STATUS.md` carries a coverage entry for "Layer 5" of this roadmap and the sentence "Layers 2–5 are untouched: … and algebraic weak factorization systems", and `AlgebraicWeakFactorizationSystems` on `main` cites `WeakFactorizationSystems Layer 5` and §5.1.1, §5.1.2, §5.1.3, §5.1.4, §5.2.1, §5.2.2 and §5.3.1 on some twenty lines (its §2.1.1, §2.3.1, §3.1.2, §3.2.2, §6.2.3, §7.1.1 and §7.2.2 among them). This pull request rewrites those citations, so nothing dangles at this head, but the ids §5.1.1–§5.3.2 then name nothing, and the layer list of this roadmap goes from five to four.

How I know: the README at the merge base has `## Layer 5: Algebraic weak factorization systems` with `### 5.1 Definitions` (5.1.1–5.1.4), `### 5.2 Garner's small object argument and accessibility` (5.2.1–5.2.3), `### 5.3 Lifting` (5.3.1, 5.3.2), the two Checks (modules over `ℤ/6`; sets with an action of `{1, e}`) and `### Dependencies`; the head has none of these headings or labels, and `Suggested.lean` loses `AlgebraicWFS`, `AlgebraicWFS.IsAccessible` and `isAccessibleWFS_iff_exists_algebraicWFS`, with the third headline of the Summary. The statements themselves are not lost to the repository: at this head they stand in `AlgebraicWeakFactorizationSystems` as §2.1.1, §2.1.3, §3.1.2, §3.2.2, §2.1.4, §6.2.3, §7.4.1, §7.2.2 and §7.4.2, and the two Checks under §7.4 (the table below pairs them). The mathematics of the move is sound; the defect is the removal.

The smallest change: restore Layer 5 in this README under its id, with the statements, locators, `*Needs:*` lines, Checks and Dependencies of §5.1.1–§5.3.2 as they stand on `main`, with its line in the Summary, its headline, its sentence in "How to read the build" and the references it cites (HKRS, Garner, Bourke–Garner, and the GKR and Rosický locators), and restore the three declarations in `Suggested.lean`. So that each object keeps one owner, `AlgebraicWeakFactorizationSystems` then cites these items where it uses them, as it does on `main`, and states only what goes beyond them (the form over strict double categories, cofibrant generation by double categories, the characterization, the cloven comparison if it is to live there). Supply then runs one way, from this roadmap to that one, as on `main`. Whether instead the transfer may stand is put to the human reviewers below; it is not something the text can settle.

## C01 — The Mathlib contract still lists `Monad`, `Comonad`, `Monad.Algebra` and `Comonad.Coalgebra`, which no remaining section uses

In "From Mathlib" (line 375) the entry "`CategoryTheory/Monad/`: `Monad`, `Comonad`, `Monad.Algebra`, `Comonad.Coalgebra`" served Layer 5 only: at this head the words monad and comonad occur nowhere else in the README outside the title of an AccessibleLimits section, and Layers 3 and 4 work with algebras and coalgebras for pointed and copointed endofunctors, which come from Part AccessibleLimits §5.1.2. A reader of the contracts would look for a use that is not there. Restoring Layer 5 (R01) settles this; otherwise drop the entry.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.1.1 (removed), definition of an algebraic weak factorization system | identity factorization `f = 𝟙 ≫ f` | `Lfun f = 𝟙`, `Rfun f = f`; `δ`, `μ` identities; distributive-law squares read `𝟙 = 𝟙` | same definition at AWFS §2.1.1 of this head | R01 |
| §5.1.2 (removed), underlying classes | sets, `X ⟶ X ⊔ Y ⟶ Y` | coalgebras: injections with chosen complement; algebras: maps with a section; retract closures: injections, surjections | a weak factorization system; found at AWFS §2.1.3 | R01 |
| §5.1.3, §5.1.4 (removed) | split epimorphisms of sets | composite of `(g, s)`, `(h, t)` is `(g ≫ h, t ≫ s)`; identity carries the section `𝟙` | found at AWFS §3.1.2, §3.2.2 | R01 |
| §5.2.1, §5.2.2 (removed) | `J` discrete on `∅ ⟶ ∗` in sets | algebras: maps with a chosen preimage of each point; underlying pair (injections, surjections) `= (I.rlp.llp, I.rlp)` | found at AWFS §2.1.4, §6.2.3 | R01 |
| §5.2.3 (removed), `isAccessibleWFS_iff_exists_algebraicWFS` | identity factorization on locally presentable `C`; `C` not locally presentable | first: `Z` is the domain functor, accessible, both sides true for (isomorphisms, all maps); second: both sides false | found at AWFS §7.4.1; GKR Prop. 3.5 read (GKR line 586) | R01 |
| §5.3.1, §5.3.2 (removed) | direction of each lifting | left adjoint: coalgebras pulled back; right adjoint: algebras pulled back | found at AWFS §7.2.2, §7.4.2 | R01 |
| Layer 5 Check, `ℤ/6` (removed) | `V = ℤ/2 ⊗ −`, `M = ℤ/6` | `V M = ℤ/2`, order 2; nonzero free modules have order `6ⁿ` or are infinite; `ℤ/6 = ℤ/2 × ℤ/3`, so `ℤ/2` projective | true; found under AWFS §7.4 | R01 |
| §4.2.3 (cited by the new consumer line), `isAccessibleWFS_leftLifted`, `_rightLifted` | `V = 𝟭`; GKR Thm 2.6 hypotheses | `L.inverseImage 𝟭 = L`, `L.rlp = R`; source asks `M`, `C`, `K` locally presentable, Lean has `C` through `h`, `K` by instance | agrees (GKR line 257) | none |
| Downstream consumers, new sentence | ids AWFS cites of this roadmap at this head | computed set: §3.1.1, §3.1.2, §3.2.1, §3.3.1, §3.3.2, §4.2.3; README lists the same six | equal | none |
| "From Mathlib", `CategoryTheory/Monad/` entry | uses in Layers 1–4 | 0 occurrences of monad or comonad in the layers at this head | unused | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership ("Not in this roadmap") | AlgebraicWeakFactorizationSystems (no section) | yes | yes | at this head it states the definition (§2.1.1), Garner's argument (§6.2.3) and the comparison (§7.4.1); no `*Needs:*` line of this roadmap cites it |

- Previous review's remarks at this head: its R01 (the two roadmaps cite each other) is repaired, since this README names `AlgebraicWeakFactorizationSystems` only as a consumer and in the scope paragraph, and that roadmap needs Layers 3 and 4 here; the route taken is the removal R01 above raises. Its C01, C02 and N01 concerned Layer 5 text that is no longer here.
- Source locators read at the text: 2 in GKR (Thm 2.6, Prop. 3.5). The seeded sample (1.1–4.2) lies in untouched text the change does not affect.
- Library at the pins: no `AlgebraicWFS` in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: the six ids of the consumer sentence against AWFS at this head; the added AccessibleLimits consumer sentence and the family index line are the pull request's own and agree with the head. No open pull request cites `WeakFactorizationSystems §5.x` or `Layer 5`; on `main` only `AlgebraicWeakFactorizationSystems` does.
- Record: 5 layers at the merge base, 4 at the head; Layer 5 and nine items removed (R01); Layers 1–4 unchanged line for line in the layers.
- Fingerprints: 37 units of Layers 1–4 and two reference entries recorded `editorial`; their own text is unchanged and only the opening material lost its mention of Layer 5, so the kind is right. The removed units have no entry.
- Automatic checks pass. Dependency check: `depcheck: 75 roadmaps, 256 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with four `sorry` warnings, one per theorem, and nothing else; the targeted build of both modules succeeds.
- The pull request's text agrees with the head: it says the roadmap loses Layer 5, its third headline and that layer's references, and gains a consumer. Changes outside the folder are the other two roadmap folders, the family index and the record file, all the pull request's own.
- Filed text: none found.

Overlap check: read AlgebraicWeakFactorizationSystems (at this head and on `main`) and the ModelCategoryTheory family index; algebraic weak factorization systems, their double categories, Garner's small object argument, their liftings and the comparison with accessible weak factorization systems are shared with AlgebraicWeakFactorizationSystems: on `main` this roadmap owns them (Layer 5) and that one cites them; at this head that one owns them and this one drops them (R01).

Source independence: changed passages only; 3 added passages (the consumer sentence, the scope clause, the module docstring) compared with 1 source (GKR), none shared; largest share GKR; a layer is removed and none added or reordered, and the remaining four layers keep their order and scope, so nothing new follows a source's contents.

Research link: Layer 4 is the lifting theorem of Garner–Kędziorek–Riehl (2020) for accessible weak factorization systems, the input to induced model structures (Hess–Kędziorek–Riehl–Shipley 2017); Layers 2–3 give Rosický's accessible weak factorization systems (2017). Rests on the README's sources and on GKR §2.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines are GKR Thm 2.6 (J. Topol. 13 (2020), 59–76, verified in Crossref, DOI 10.1112/topo.12123) and the small object argument (Lurie, Higher Topos Theory, as the README cites it); the pull request's author is a co-author of the refereed GKR.

## Filed text

Filed text: none found.

## Not verifiable

- Whether the family index merges with the open revision of the family that also edits it was not tested.
- Bourke–Garner's text was not opened; the statements that moved were compared with `main`'s Layer 5 and with GKR, not with that paper's own numbering.

## Source issues

- none

## For the human reviewers

- The description says the removal of Layer 5 is an agreed transfer of ownership to `AlgebraicWeakFactorizationSystems`, where all nine items now stand. The record rule forbids removing a layer of a roadmap on `main` (R01). Whether the transfer stands is yours to decide.
