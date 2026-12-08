# Review of MonoidalModelCategories (pull request #4665 at d138105)
Folder: `TauCetiRoadmap/ModelCategoryTheory/MonoidalModelCategories/`
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: §4.2.4 now assumes both halves of HKRS's underlying-cofibrant replacements (the replacement maps and the lifts of maps of modules), and its proof route supplies all three hypotheses of the cylinder criterion of Part ModelCategories §5.2.1; the format note on the Hovey 1998 locator is repaired too. There are no small corrections and no format notes. Hovey's book and the older plan in #2269 remain for the human reviewers.

## Previous findings

- R01 — repaired: "every right `A`-module `N` has a map of modules `ε_N : QN ⟶ N` … and every map of modules `f : N ⟶ N'` lifts to a map of modules `Qf : QN ⟶ QN'` with `Qf ≫ ε_N' = ε_N ≫ f`".
- N01 — repaired: "Hovey 1998, the text after Def. 1.2, for the equivalence", in §2.1.1 and in the References.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.2.4 hypothesis against HKRS Thm 2.2.1 (1)–(2), Terminology 2.2.2 | direction of the lift square | `Qf ≫ ε_N' : QN ⟶ N'` and `ε_N ≫ f : QN ⟶ N'`; HKRS has `ε_Y ∘ Qf = f ∘ ε_X`, the same square | agrees with source | none |
| §4.2.4 proof route against Part ModelCategories §5.2.1 | the criterion's three hypotheses | maps `QX ⟶ X`: `ε_N`; "every map lifts": `Qf`; fold factorization: `QN ⊔ QN ⟶ Cyl(𝟙) ⊙ QN ⟶ QN`, with `QN` underlying-cofibrant | all three supplied | none |
| §4.2.4 Check | every object of `M` cofibrant, `Q = id` | `ε_N = 𝟙` a weak equivalence, `N` cofibrant, `f ≫ 𝟙 = 𝟙 ≫ f`; HKRS Thm 2.2.3 names this case | true; fails to apply when some module has no cofibrant replacement, so it tests the hypothesis | none |
| §2.1.1 unit-axiom equivalence | Hovey 1998, text after Def. 1.2 | both maps `X ⟶ Hom_ℓ(QS, X)`, `X ⟶ Hom_r(QS, X)` weak equivalences for fibrant `X`; README: fibrant `X`, both adjoints | agrees with source | none |

Rows for the untouched statements stand as in the previous review, of `7422758`.

- Source locators checked against the text: 4 (HKRS Thm 2.2.1, Terminology 2.2.2, Thm 2.2.3 at HKRS lines 372–398, 452–478; Hovey 1998, the text after Def. 1.2, lines 108–121).
- Cross-roadmap citations resolved: Part ModelCategories §5.2.1 and §1.1.1, Part AccessibleLimits §5.2.2, at this head; §5.2.1 still states the three hypotheses the route names. None unresolved.
- Elaboration: `Suggested.lean` is unchanged since `7422758` and elaborates with `sorry` as the only warning (10 theorems); no `set_option`, no sorry'd data.
- Automatic checks: all pass; the targeted build passes. Dependency check output: `depcheck: 49 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: title and description agree with this head (new roadmap, the family index as the only other file, six suppliers, §5.2.4, the relation to GeneralizedCohomology §G2.11); the change since the previous head alters nothing they describe.
- Overlap check: read GeneralizedCohomology (main), ModelCategories, KanQuillen, EnrichedCategories (this series, at this head); the changed passages share nothing new: the cylinder criterion is owned by Part ModelCategories §5.2.1 and cited; the other shared objects and their owners stand as in the previous review (GeneralizedCohomology §G2.4, §G2.11, cited).
- Source independence: changed passages only; 3 passages compared with 2 sources (HKRS, Hovey 1998), none shared beyond what the hypotheses force (the list of two conditions and the equation of the lift); largest share Hovey's book, 22 of 77 locators at the earlier count, not readable; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 4 states the model structures of Schwede–Shipley (2000), Hovey (1998) and Lurie, Higher Algebra §4.1.8, §4.5.4, the inputs to rectification of algebras; §4.2.4 is Hess–Kędziorek–Riehl–Shipley (2017); §5.2.4 extends Riehl (2017). Rests on the sources read.

## Not verifiable

- Hovey, *Model Categories* (1999): no legal copy; its locators were not checked against the text.
- Schwede–Shipley in the journal's numbering: only the arXiv version was read at an earlier review; untouched here.
- The uses that "Downstream consumers" attributes to Parts EnrichedHomotopyTheory and BousfieldLocalization: their files were not read.

Automatic checks set aside as false positives: the list of files changed outside the folder since the previous head (they belong to the Parts below in the stack and to the base branch; against its base this pull request touches only this folder and the family index, which is its own); the lead that thirteen declarations lost a section binder (the file is unchanged and its elaborated types keep every instance); three phantom declarations read from the words "whose", "on" and "holds," at the start of docstring lines; the lead that `IsLeftQuillenBifunctor.cofibration_map` is found nowhere (this roadmap's `Suggested.lean` declares it).

## Source issues

- **Misprint** in HKRS at Theorem 2.2.3 (proof): the source says the cylinder on the unit is chosen in order to prove condition (2) of Theorem 2.2.1; it should be condition (3), the factorization of the fold map, (1) and (2) being the hypothesis; affects nothing.
- **Gap** in HKRS at Theorem 2.2.3 (proof): the source says the tensoring of `M` over `V` lifts to right `A`-modules; it should be assumed that the action of `V` commutes with the tensor product of `M`; affects the proof.

## For the human reviewers

- Scope overlap: the older open pull request #2269 plans monoidal, enriched and simplicial model categories in `ModelCategoryTheory/SimplicialCategories` Layer 1. The description says this series supersedes it; which plan stands is yours to decide.
- Not tested: Hovey's book carries the largest share of the locators (22 of 77 at the earlier count) and could not be read legally; wording and arrangement were not compared with it.
