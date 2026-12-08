# Review of EnrichedHomotopyTheory (pull request #4666 at c932b1b)
Folder: `TauCetiRoadmap/ModelCategoryTheory/EnrichedHomotopyTheory/`
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the missing smallness hypothesis in §5.1.1) is repaired, and so are its three small corrections; the repairs introduce no new problem. This was an incremental re-review of the 90 lines changed since `8b13ee6`. There are no small corrections and three format notes, none blocking. Left for a human: the overlap with pull request #2269 and with GeneralizedCohomology §G2.11, and the Tau Ceti declarations that are not yet at the pinned revision.

## N01 — `Suggested.lean` still imports two other roadmaps' `Suggested` modules

Lines 4–5 import `TauCetiRoadmap.EnrichedCategories.Suggested` (for `enrichedCatCategory`) and `TauCetiRoadmap.ModelCategoryTheory.KanQuillen.Suggested` (for `IsWeakHomotopyEquivalence`); both roadmaps are still pull requests. The docstring says why. Once the Tau Ceti pin has `CategoryTheory.EnrichedCat.category` and `SSet.IsWeakHomotopyEquivalence`, the file can import those modules instead.

## N02 — "at Tau Ceti `main`, not yet at the pinned revision" still dates the text

The phrase is gone from the Conventions and §2.2.2, and remains in the scope section (lines 472, 477), the supplier contracts (line 518) and the module docstring (lines 13, 20). The supplier contracts are the one place that needs it.

## N03 — One line of §4.5.1 is not wrapped

README line 367 runs to 128 characters, where the rest of the file wraps at about 110.

## Previous findings

- R01 — repaired: "Suppose that the free maps `C(c, −) ⊙ i` and `C(c, −) ⊙ j` of `[C, M]` … admit the small object argument, and that the relative cell complexes of the free maps on `J` are levelwise weak equivalences."
- C01 — repaired: §4.5.1 reads "for excellent `V` (…), with no further condition on the monoidal structure (it need not be Cartesian)", §4.5.2 "for excellent `V` as in §4.5.1"; the *Needs* line cites §3.2.2, §4.3.1.
- C02 — repaired: §3.1.2 defines Muro's notion (a member of `G` maps to any two distinct objects isomorphic in `π₀ K`); §4.2.1 defines Berger–Moerdijk's (retract of the target of a trivial cofibration out of a member) and says they differ.
- C03 — repaired: the last clause is `∀ T (hT : Limits.IsTerminal T) C, fibrations (hT.from C) ↔ IsLocallyKan C`, on the fibration structure of `M`, with no `letI`.
- N01 — not repaired: form only, written again as N01.
- N02 — partly repaired: written again as N02.
- N03 — repaired: the contract line now lists "§6.1.1 (agreement with the Kan–Quillen structure of GeneralizedCohomology, in Scope and ownership)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.1.1 projective structure | Guillou–May Def. 4.31, Thm 4.32; Part ModelCategories §5.1.3 at its head; `C` with cofibrant homs, `M` combinatorial | source: `F I_M`, `F J_M` small, `F J_M` acyclic; supplier: `I.map F`, `J.map F` small, `U` of `(J.map F).rlp.llp` weak equivalences; README: same two conditions. Special case: `C(c,d) ⊙ j` trivial cofibration, smallness by presentability | agrees | none |
| §3.1.2 generating set of intervals | Muro Def. 4.10; sets with trivial structure | source: `I ∈ G`, `φ : I ⟶ K`, `φ(0) = x`, `φ(1) = y` for distinct `x ≅ y` in `π₀ K`; README the same. Sets: `G` = {walking isomorphism} works, matching the Check of Layer 3 | agrees | none |
| §4.2.1 generating set of Berger–Moerdijk intervals | Berger–Moerdijk Def. 1.11, Lemma 1.12 | source: `G ⟶ K` trivial cofibration in the fiber over `{0,1}`, `H` retract of `K`; README the same; existence for combinatorial `V` by Lemma 1.12 | agrees; differs from §3.1.2 as stated | none |
| §4.5.1 hom objects of a homotopy limit | HTT Prop. A.3.2.27 and its proof; `J` a point | source assumes excellent only; proof uses `K ↦ [1]_K` on injective trivial cofibrations, bijective on objects, no product of `V`. `J` a point: `C ≃ C₁` fibrant gives `C(x,y) ≃ C₁(fx,fy)` | holds without Cartesian | none |
| §4.5.2 converse | HTT Cor. A.3.2.28 | source: excellent; (2) ⇒ (1) by full faithfulness from A.3.2.27 and essential surjectivity from `α ∘ β`; needs §4.5.1, §2.2.1 as listed | agrees | none |
| Lean `exists_modelCategory_simplicialCategories`, last clause | `C` empty; `C` terminal; against clause 4 with `D = T` | empty: locally Kan vacuously, `∅ ⟶ T` fibration; terminal: identity, `Δ[0]` Kan. Clause 4 at `D = T`: local Kan fibration iff `C` locally Kan, `HasIsoLifting` holds with `X' = X` | clauses consistent; equals `IsFibrant C ↔ IsLocallyKan C` | none |

The rows for the statements the change does not touch stand as in the previous review, of `8b13ee6`.

- Source locators checked against the text this round: 7 (Muro Def. 4.10, Prop. 4.11; Berger–Moerdijk Def. 1.11, Lemma 1.12; Guillou–May Def. 4.31, Thm 4.32; HTT Prop. A.3.2.27 with Cor. A.3.2.28); all at the cited numbers.
- Cross-roadmap citations resolved at the suppliers' open heads: Part ModelCategories §5.1.3, Part KanQuillen §6.1.1, EnrichedCategories' `CenterUnitGradedNatTrans.vcompApp`, `vcompApp_naturality` and `enrichedCatCategory` (its `Suggested.lean`); all present with the cited subject.
- Library at the pin: the Tau Ceti pin is `2fd255d`; `SimplicialHomotopyCategory`, `IsDwyerKanEquivalence` and `EnrichedCat.category` are absent from it, as the README and the description say.
- Dependency check output: "depcheck: 49 roadmaps, 186 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: one warning, the `sorry` of line 129. `#check` of the theorem, `HasIsoLifting` and `IsLocallyKan` on a scratch copy: no section variable lost. One-tactic probe (`simp`, `rfl`, `infer_instance`, one `exact`): the theorem does not close; no padding. No `set_option`, no `lemma`.
- Pull request text against the head: adds one roadmap and the family index entry; suppliers and the pin statement as described; no sentence contradicted, no change left unstated.

Overlap check: read SimplicialCategories (#2269), MonoidalModelCategories (#4665), BousfieldLocalization (#4667), GeneralizedCohomology (main), AccessibleLimits (main), as in the previous review; the changed passages add no object. Shared: the model structure on simplicial categories and simplicial diagram structures, also in GeneralizedCohomology §G2.11 on its own base, relation stated in the scope section; the general-base structures, also planned in SimplicialCategories Layers 5–6 (#2269), left to the human reviewers; monoidal and `V`-model categories: owner Part MonoidalModelCategories, cited.

Source independence: changed passages only: 4 passages compared with 4 sources (Muro, Berger–Moerdijk, HTT, Guillou–May), none shared beyond what a definition forces (longest shared run 5 words, in §3.1.2); largest share HTT, 17 of 39 locator groups, unchanged; no layer added, removed or reordered, so the contents comparison stands as in the previous review: independent.

Research link: The headline is Muro's Dwyer–Kan model structure (2015), with Berger–Moerdijk (2013) and Lurie (2009) for fibrant objects and Bergner (2007) for simplicial categories; these underlie differential graded and spectral categories and the comparison of simplicial categories with quasicategories. Rests on the README's references and the texts read.

## Not verifiable

- Dwyer–Kan, *Simplicial localizations of categories* (1980), §§4–7, and Schwede–Shipley (2000), Thm 4.1: cited by locator only, as before; no changed passage rests on them.

Automatic checks set aside as false positives: the report that files outside the folder are changed. The sibling roadmaps of the stacked series appear because the base branch carries them under other commits; comparing the tip of the base with this head directly shows this folder, the four-line entry in the family index, and differences in sibling folders that come from the base having moved since. The longer list of files changed since the previous review comes from the main branch having been merged into the stack.

## Source issues

- none

## For the human reviewers

- **Scope.** The open pull request #2269 (another author) plans the same general-base model structure and enriched diagram structures in SimplicialCategories Layers 5–6; this description says the series "will eventually supersede #2269". Neither text settles which proceeds.
- **Scope.** GeneralizedCohomology §G2.11 on main states the model structure on simplicial categories for its own Kan–Quillen base; §4.4.3 and the Lean headline here state it again as an instance of the general theorem (README scope section).
- **Pins.** Three Tau Ceti declarations the README uses are not at the pinned revision `2fd255d`; `Suggested.lean` meanwhile imports the `Suggested` modules of EnrichedCategories and Part KanQuillen as stand-ins (lines 4–5).
- **Licence.** HTT was read from the author's own page (the URL the README gives).
