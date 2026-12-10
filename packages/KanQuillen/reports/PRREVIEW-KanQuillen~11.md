# Review of KanQuillen (pull request #4663 at 129ccff)
Folder: `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 106 lines changed since `a271281`. The change applies the three small corrections of the previous review: `Suggested.lean` now imports the pinned `SSet.IsWeakHomotopyEquivalence` instead of restating it, and the README and the docstring no longer call pinned declarations "not yet at the pin". There are no findings and one small correction, not blocking: one file path in the Tau Ceti supplier contracts names a file that is not at the pin. The points for the human reviewers are below.

## C01 — The supplier contracts place `SSet.kanComplex_of_group` in a file that does not exist at the pin

A reader who opens the file named under "From Tau Ceti" (line 789), `SimplicialSet/KanComplex/SimplicialGroup.lean`, finds nothing: at the pinned revision `f98bd9c` that path is a directory, and `SSet.kanComplex_of_group` is declared in `TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/SimplicialGroup/Basic.lean`. The declaration itself exists with that name, so no statement is affected. Write `SimplicialSet/KanComplex/SimplicialGroup/Basic.lean`. (The line is not one the change rewrote; the list it stands in is now headed "at the pinned revision", and the other 32 names of the list are in the files given.)

## Previous findings

The previous review, of `a271281`, had no finding. Its three small corrections:

- C01 — repaired: `Suggested.lean` imports `TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence`; the copied class is gone; the docstring says "Weak equivalences are Tau Ceti's `SSet.IsWeakHomotopyEquivalence`" and gives the true reason for `SSet.exInfty`.
- C02 — repaired: one list "Under `TauCeti/AlgebraicTopology/`, at the pinned revision"; the Conventions bullet and the Scope paragraph carry no "not yet at the pin".
- C03 — repaired: the description reads "The Tau Ceti declarations the supplier contracts of both roadmaps cite are at the pinned revision `f98bd9c`".

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| `weakHomotopyEquivalences` (body now the library's class) | `example : weakHomotopyEquivalences = fun _ _ f ↦ SSet.IsWeakHomotopyEquivalence f := rfl`; `#print` of the class | `rfl` closes; class has one field: `Function.Bijective (mapπ₀ ((MonoidalClosed.pre f).app Z))` for Kan `Z : SSet.{u}` | the definition is the library's class, same body as the deleted copy |
| the nine theorems, now about `SSet.IsWeakHomotopyEquivalence` | `#check @isWeakHomotopyEquivalence_of_isPushout`; the worker's elaborated types of all ten | `IsPushout f i j g → ∀ [Mono i] [IsWeakHomotopyEquivalence f], IsWeakHomotopyEquivalence g`, the class resolving to `SSet.`; no section binder lost | agree with README §1.2.2, §2.3.1, §2.3.2, §3.2.3, §3.3.2, §3.4.1, §6.1.1 |
| `isWeakHomotopyEquivalence_iff_weakEquivalence` (padding probe, with the library now imported) | `simp`; `constructor <;> infer_instance`; `exact` with the pinned lemma | `simp`: no progress; instances: neither implication synthesized; the pinned `weakEquivalence_of_isWeakHomotopyEquivalence` gives the forward direction only | not closed by one tactic; the converse is the content of §6.1.1 |
| `rlp_monomorphisms_eq`, `anodyneExtensions_eq` against the pinned lemmas | `#check` of `SSet.rlp_monomorphisms_iff_isWeakHomotopyEquivalence`, `SSet.anodyneExtensions_iff_isWeakHomotopyEquivalence` | both carry `[Y.KanComplex]` resp. `[B.KanComplex]` on the target; the headline has no such hypothesis | the pin proves the Kan-target case only, as the README says; not a duplicate |
| docstring: `SSet.exInfty` not statable | search of both pins for `exInfty`, for a map `𝟭 ⟶ ex`, for iterates of `ex` | Mathlib: `SSet.ex`, `SSet.sdExAdjunction` only; Tau Ceti: `TauCeti.SSet.lastVertex : sd ⟶ 𝟭`, `sdIter`, `lastVertexIter`; no comparison, no colimit | the stated reason is true; matches README §2.1.3, §2.2.1 |
| "From Tau Ceti", 33 names in 17 files | each file and declaration at `f98bd9c` | 32 found where stated; `SSet.kanComplex_of_group` is in `KanComplex/SimplicialGroup/Basic.lean`, not `KanComplex/SimplicialGroup.lean` | C01 |

The rows for the statements the change does not touch stand as in the previous review, of `a271281`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| `Suggested.lean` module docstring, combinatoriality | Part ModelCategories §4.1.1 | yes, at this head | yes: defines cofibrantly generated and combinatorial model categories | the only cross-roadmap citation in a changed passage |

- Source locators: the changed lines carry one, Kerodon Def. 3.1.7.12 in the docstring of `weakHomotopyEquivalences`, unchanged from the previous head and consistent with the Conventions bullet; the seeded sample does not fall in the changed passages.
- Library declarations opened at the pin `f98bd9c`: the 33 Tau Ceti names of the supplier contracts in their files; `SSet.IsWeakHomotopyEquivalence` (printed); Mathlib `SSet.ex`, `SSet.sdExAdjunction` in `Mathlib/AlgebraicTopology/SimplicialSet/Subdivision.lean`. No statement of `Suggested.lean` is proved at the pin.
- Cross-roadmap citations resolved: Part ModelCategories §4.1.1; the changed README passages cite no other roadmap.
- Dependency check output: `depcheck: 31 roadmaps, 141 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- The worker's automatic checks all passed at this head. Elaboration of `Suggested.lean`: nine `sorry` warnings (lines 65, 74, 80, 86, 93, 100, 107, 116, 126), nothing else; no `set_option`, no sorried data.
- Outside the folder the change since `a271281` touches only the EnrichedCategories folder, which is this pull request's own and reviewed apart; the family index did not change.
- Pull request text read against this head: nothing contradicted; the paragraph on the pin is now true, and the change adds or drops no supplier, section or headline (the copied class removed from `Suggested.lean` was a restatement, and the description no longer mentions it).

Overlap check: scopes as read for the earlier reviews, not reread, since the change touches no owned object: CylinderModelStructures, MonoidalModelCategories, EnrichedHomotopyTheory (open, this series), InfinityCategoryFoundations (open), StableHomotopyKTheory and GeneralizedCohomology (main); shared: the Kan–Quillen model structure, owned on main by GeneralizedCohomology §G2.1 and compared in §6.1.1; Quillen's Theorem A, whose form for classifying spaces is owned on main by StableHomotopyKTheory §2.31 and whose simplicial form is §3.5.2 here.

Source independence: changed passages only; 5 passages compared (the Conventions bullet, the Scope paragraph, the Tau Ceti contract list, the module docstring, the docstring of `weakHomotopyEquivalences`) with 1 source (Kerodon, Def. 3.1.7.12), none shared: the passages are lists of library names and a one-clause definition; largest share Kerodon, about 50 of about 98 locators; no layer was added, removed or reordered, so the arrangement stands as compared before: independent. May, Goerss–Jardine, Hirschhorn, Bousfield–Kan and Quillen could not be read.

Research link: Layers 1–2 are Quillen's model structure on simplicial sets (1967) by the route of Cisinski (2019, §3.1) through Kan's `Ex^∞`; §3.5.2 is Theorem A of Quillen (1973); §4.4 is the case of spaces of Lurie, *Higher Topos Theory* (2009), Lemmas 6.5.3.10–6.5.3.11. Rests on the README's References and the texts read.

## Not verifiable

- Bousfield–Kan, XII.5.2 and Hirschhorn, §18.9, for §3.5.3: no legal copy; as in the earlier reviews.
- May, §8 and §23; Goerss–Jardine, §VI.2; Quillen, Theorem A: as in the earlier reviews, cited by locator. The earlier question whether §5.3.3 and §5.3.7 are in May §23 or §24 stays open for the same reason; the change does not bear on it.

## Source issues

- none

## For the human reviewers

- **Scope.** GeneralizedCohomology §2.1 (G2.1) on main and §1.2.1 here each construct the Kan–Quillen model structure, by different routes; §6.1.1 proves them equal. Which roadmap keeps the construction is undecided.
- **Scope.** Pull request #2269 also adds `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`; the description says this series "will eventually supersede #2269". One of the two must be closed or rebased.
- **Licence.** Kerodon was read from a cached copy of kerodon.net, a host in no licence class of the sources service; Cisinski's book from the author's page, whose cover sheet forbids redistribution.
- **Not tested.** May, Goerss–Jardine, Hirschhorn, Bousfield–Kan and Quillen (1973) were not read; six targets of Layer 5 and §3.5.1–§3.5.3 rest on them by locator.
