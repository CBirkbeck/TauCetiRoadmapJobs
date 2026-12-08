# Review of KanQuillen (pull request #4663 at 695da53)
Folder: `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 6 lines changed since `dbed3a0`. The small correction and the format note of the previous review are both applied, and neither repair introduces a new problem: the *Needs:* line of §3.5.3 now lists §1.3.1, and "Downstream consumers" records the use of §6.1.1 by Part MonoidalModelCategories. There are no findings, no small corrections and no format notes; the five points for the human reviewers stand.

## Questions for the author

- Are the cocycle classification of §5.3.3 and the mapping complex of §5.3.7 in May §23, or in §24 (the section on `K(π, n)` and cohomology)? I could not read May: no legal copy was found. (Carried from the earlier reviews; the change does not bear on it.)

## Previous findings

- C01 (consumers of §6.1.1) — repaired: "Part MonoidalModelCategories uses §1.2.1, §1.2.2, §1.3.2, §1.4.3, §2.3.2 and §3.3.2, and §6.1.1 in Scope and ownership"; checked against the Scope and ownership of Part MonoidalModelCategories at its open head.
- N01 (*Needs:* of §3.5.3) — repaired: "*Needs:* §1.3.1, §1.4.3, §3.4.2; Part ModelCategories §3.1.4, §3.2.5, §3.2.6, §6.1.3, §6.2.2."

The previous review had no finding (R) to carry.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §3.5.3, route step now covered by §1.3.1 | `F = J(j, −) · K` with `J` a point; `J = [1]`, `j = 0`; `K = ∅` | point: `K × Δ[0] ⟶ K` the identity; `[1]`: `j ↓ J ≅ [1]`, `K × Δ[1] ⟶ K`, product of `id_K` with `Δ[1] ⟶ Δ[0]`; `∅ ⟶ ∅` | weak equivalence by §1.3.1 (finite products); §1.3.1 is in Layer 1, so no cycle |
| "Downstream consumers", §6.1.1 | citations of Part KanQuillen §6.1.1 at the open heads of the series | Part MonoidalModelCategories: Scope and ownership ("the two structures are the same by Part KanQuillen §6.1.1"); Part EnrichedHomotopyTheory: Scope and ownership; Part CylinderModelStructures: Scope | sentence accurate for both Parts named |
| §4.3 *Needs:* Part ModelCategories §3.2.2–§3.2.4 (supplier text changed since `dbed3a0`) | §3.2.4 at this head | still: parallel weak equivalences, the two-out-of-three in a homotopy cocartesian square, the pasting law, now with its exact hypothesis | citation still resolves, same subject |

The rows for the statements the change does not touch stand as in the previous review, of `dbed3a0`.

- Source locators: the change adds none; of the seeded sample only §3.5 falls in a changed passage, and its locators (Bousfield–Kan, XII.5.2; Hirschhorn, §18.9) are unchanged and remain unread (below).
- Library declarations: the change names none; `Suggested.lean` is unchanged since `dbed3a0`.
- Cross-roadmap citations resolved: Part KanQuillen §6.1.1 as cited by Parts MonoidalModelCategories, EnrichedHomotopyTheory and CylinderModelStructures at their open heads; Part ModelCategories §3.1.4, §3.2.4, §3.2.5, §3.2.6, §6.1.3, §6.2.2 at this head. The changes to Parts ModelCategories and WeakFactorizationSystems since `dbed3a0` come from the branches this one is stacked on; they renumber nothing this README cites, and this README cites no section of Part WeakFactorizationSystems.
- Dependency check output: `CYCLE through open pull requests: KanQuillen (#4663) cites CylinderModelStructures; CylinderModelStructures (#4662) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `CYCLE through open pull requests: KanQuillen (#4663) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `CYCLE through open pull requests: KanQuillen (#4663) cites ReedyCategories; ReedyCategories (#4661) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `depcheck: 49 roadmaps, 186 edges, 3 problem(s)`. No UPWARD line.
- Elaboration of `Suggested.lean` at this head: nine `sorry` warnings (lines 74, 83, 89, 95, 102, 109, 116, 125, 135), nothing else. No statement changed, so the elaborated types and the one-tactic probe of the earlier reviews stand.
- Against its base the pull request changes this folder and 11 lines of the family index only; the family index did not change since `dbed3a0`.
- Pull request text read against this head: no sentence contradicted; the change adds or drops no supplier, section or declaration, so nothing is left unstated.

Overlap check: read CylinderModelStructures, MonoidalModelCategories and EnrichedHomotopyTheory (open, this series), SimplicialCategories (open, #2269), StableHomotopyKTheory and GeneralizedCohomology (main); shared: the Kan–Quillen model structure, owned on main by GeneralizedCohomology §G2.1 and compared in §6.1.1; Quillen's Theorem A, whose form for classifying spaces is owned on main by StableHomotopyKTheory §2.31 and whose simplicial form is §3.5.2 here, with the equivalence stated in Scope; the folder itself, also added by #2269, which the description says this series supersedes.

Source independence: changed passages only; 2 passages compared (the *Needs:* line of §3.5.3 and the sentence of "Downstream consumers"), both lists of section numbers with no source wording, none shared; largest share Kerodon, about 50 of about 98 locators; no layer was added, removed or reordered, so the arrangement stands as compared before: independent. May, Goerss–Jardine, Hirschhorn, Bousfield–Kan and Quillen could not be read.

Research link: Layers 1–2 are Quillen's model structure on simplicial sets (1967) by the route of Cisinski (2019, §3.1) through Kan's `Ex^∞`; §3.5.2 is Theorem A of Quillen (1973); §4.4 is the case of spaces of Lurie, *Higher Topos Theory* (2009), Lemmas 6.5.3.10–6.5.3.11. Rests on the README's References and the texts read.

## Not verifiable

- Bousfield–Kan, XII.5.2 and Hirschhorn, §18.9, for §3.5.3: no legal copy; the statement was checked by its own proof route.
- May, §8 and §23; Goerss–Jardine, §VI.2; Quillen, Theorem A: as in the earlier reviews, cited by locator.

Automatic checks set aside as false positives: the three reported cycles through open pull requests, which arise only because the older pull request that this series is to supersede carries its own copies of the KanQuillen and ModelCategories folders (the stack itself is linear); one Tau Ceti name of the supplier contracts (the lemma that homotopy equivalences are weak homotopy equivalences, on Tau Ceti `main`) read as a name this roadmap's Lean file should declare.

## Source issues

- none

## For the human reviewers

- **Scope.** GeneralizedCohomology §2.1 (G2.1) on main and §1.2.1 here each construct the Kan–Quillen model structure, by different routes; §6.1.1 proves them equal. Which roadmap keeps the construction is undecided.
- **Scope.** Pull request #2269 also adds `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`; the description says this series "will eventually supersede #2269". One of the two must be closed or rebased.
- **Not tested.** Twenty-two Tau Ceti declarations of the supplier contracts are not at the pinned revision `2fd255d`; an earlier review found them at Tau Ceti `7949594`. Until the pin moves, `Suggested.lean` restates `IsWeakHomotopyEquivalence`.
- **Licence.** Kerodon was read from a cached copy of kerodon.net, a host in no licence class of the sources service; Cisinski's book from the author's page, whose cover sheet forbids redistribution.
- **Not tested.** May, Goerss–Jardine, Hirschhorn, Bousfield–Kan and Quillen (1973) were not read; six targets of Layer 5 and §3.5.1–§3.5.3 rest on them by locator.
