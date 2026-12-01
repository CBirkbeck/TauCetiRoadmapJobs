# Review of FunctorOfPoints (pull request #2465 at 37a2358)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason of form that the project treats as blocking: the new definition `descentComparisonAppIso` in `Suggested.lean` elaborates only under a `set_option`. The mathematics of the change is sound: the unit identity `descentCoalgebraHom_ofObj` was recomputed and holds, and the three remarks of the previous review are repaired. Replacing one `rw` by `erw` removes the need for the option (checked on a copy of the file). There is one small correction and one format note, neither blocking; the questions left for the human reviewers are unchanged.

## R01 (P2) — `descentComparisonAppIso` elaborates only under `set_option backward.isDefEq.respectTransparency false`

`Suggested.lean` line 204 puts `set_option backward.isDefEq.respectTransparency false in` before the definition. The acceptance file may carry no `set_option` of any kind: a statement that elaborates only with an override is not a statement against the pinned defaults, and here the definition that depends on it carries `descentComparison` and `descentComparison_isIso`, the whole of the natural-isomorphism form of the Beck compatibility.

The option is needed as the proof stands: with line 204 deleted, the `rw` of line 215 fails ("Did not find an occurrence of the pattern `Functor.map ?self (𝟙 ?X)`"), because `M` has type `(F.obj _).obj` where `toDescentData` of `F.comp Adj.forget₁` expects `((F.comp Adj.forget₁).obj _)`, which agree only after unfolding.

The smallest change that was checked: delete line 204 and replace `rw` by `erw` in line 215, leaving the `change` and the final `exact` as they are. On a copy of the file this elaborates at the pins with `sorry` the only warning (the same 23 admitted theorems), and `descentComparison` and `descentComparison_isIso` elaborate unchanged. Any other proof of the compatibility field that needs no option serves equally.

## C01 — §1.4 asks an implementer to prove naturality and `descentComparison_isIso`, which hold by construction

README lines 283–285 read "Prove naturality and `descentComparison_isIso` for this specified transformation". In `Suggested.lean` both are already proved (naturality inside `descentComparison`, lines 225–230; invertibility at lines 234–238), since the components are identities; the only obligation the comparison leaves open is the unit identity `descentCoalgebraHom_ofObj`. As with the two `descentToCoalgebra` sanity checks, a clause saying so ("naturality and invertibility then hold by construction") and a word in the docstring of `descentComparison_isIso` would tell an implementer that the work is the unit identity.

## N01 — Line 215 of `Suggested.lean` is longer than 100 characters

The `rw [CategoryTheory.Functor.map_id, …]` line runs to about 105 characters; breaking it (or shortening the names to `Functor.map_id`) when it is changed for R01 brings it within the limit.

## Previous findings

- C01 — repaired: README lines 296 and 299–300 now cite "`Bicategory.mateEquiv` (`CategoryTheory/Bicategory/Adjunction/Mate.lean`)", where `mateEquiv` is declared at line 146 at the pin.
- C02 — repaired: both docstrings now begin "Sanity check, by definition:" (`Suggested.lean` lines 180, 185).
- N01 — repaired, with a new problem: the equality of functors is replaced by the natural transformation `descentComparison` with identity components and `descentComparison_isIso`; the repair introduced the `set_option` of R01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 `descentCoalgebraHom_ofObj` | object `M ∈ F(S)`, indices `i, j`; one-tactic probe | mate ∘ `f_i^*(η_j)` = `p_*q^*(ε f_j^*) ∘ p_*q^*(f_j^*η) ∘` transpose = transpose by the triangle identity; so coaction is `f_i^*(η_j M)`; `rfl`, `simp`, `aesop_cat`, `exact?` all fail | holds; right side is the `hom` field of Mathlib's `toDescentDataAsCoalgebra` | none |
| 1.4 `descentComparisonAppIso` | compatibility field of `isoMk`; file without line 204; `erw` variant | field reduces to `ofObj` after `map_id`, `comp_id`, `id_comp`; without the option `rw` fails; with `erw` and no option it elaborates | data is `Iso.refl`, correct; option not needed | R01 |
| 1.4 `descentComparison`, `descentComparison_isIso` | naturality on `φ : M ⟶ N`; components | both sides `f_i^*φ` composed with identities; components are `Iso.hom`, so invertible | hold by construction, proved in the file | C01 |
| 1.4 singleton family (cited text, lines 286–288) | `ι = PUnit` | `coalgebraEquivalence` and `toDescentDataAsCoalgebraCompCoalgebraEquivalenceFunctorIso` exist at the pin; composite with `descentComparison` gives Beck's comparison up to isomorphism | holds | none |

The rows for untouched statements stand as in the previous review, of `f73d1dc`.

- Source locators checked against the text: none new; the changed passages cite no source, and no sampled target lies in them (§1.4 is not in the sample).
- Library declarations opened at the pin: 4 (Mathlib `Bicategory.mateEquiv` `CategoryTheory/Bicategory/Adjunction/Mate.lean:146`; `toDescentDataAsCoalgebra` `CategoryTheory/Sites/Descent/DescentDataAsCoalgebra.lean:177`, `DescentDataAsCoalgebra.hom_ext` `:107`, `DescentDataAsCoalgebra.isoMk` `:121`).
- Cross-roadmap citations: the changed passages add none; the citation search reports none unresolved.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration at the pins: `sorry` the only warning (23 admitted theorems; `toDescentData_comp_descentToCoalgebra` left, `descentCoalgebraHom_ofObj` entered), but with one `set_option` (R01). No definition with a `sorry` body; no change outside the folder.
- Elaborated types of the four new declarations compared with README §1.4: all keep `[Category C]`, `[HasPullbacks C]` and the base-change hypothesis; no binder lost.
- README and Lean agree on the new names: `descentComparison`, `descentComparisonAppIso`, `descentCoalgebraHom_ofObj`, `descentComparison_isIso` are declared; the removed `toDescentData_comp_descentToCoalgebra` is cited nowhere.
- Pull request text: the description already speaks of "a specified invertible natural transformation to the canonical coalgebra comparison, with identity components"; no sentence is contradicted by this head.

Overlap check: read SemiringSchemes (open), SchemeAndStackFoundations (main), QuasicoherentSheavesOnPrestacks (open), AlgebraicModuliForArithmeticGeometry (main), as in the previous review; the change adds no object another roadmap owns: the comparison of ordinary descent data with coalgebra-style data, and its compatibility with the canonical functor, are stated by no roadmap on main or open and are a TODO of the pinned Mathlib. No declaration of `Suggested.lean` has the name of a declaration in another roadmap.

Source independence: changed passages only; 2 passages compared (README lines 279–285, the docstrings of lines 196–233) with 0 sources, since they cite none and paraphrase none; largest share Stacks project, 40 of about 54 distinct in-text locators; contents compared with the Stacks project in the previous review: independent (no layer added, removed or reordered). Demazure–Gabriel, Jantzen, Eisenbud–Harris, EGA II and Bosch–Lütkebohmert–Raynaud could not be read.

Research link: Layers 0–3 are the commutative-ring case of the relative schemes of Toën–Vaquié (2009), consumed by the SemiringSchemes roadmap; Layer 2 is the module theory over functors of Strickland (1999), §2.6 and §3. Rests on the README's Scope and References and on Strickland's text.

## Not verifiable

- Demazure–Gabriel, Jantzen, Eisenbud–Harris, EGA II, Bosch–Lütkebohmert–Raynaud: as in the previous review, not readable; none is cited in the changed passages.

Automatic checks set aside as false positives: of the six backticked names reported as claimed declarations of this roadmap, two are library declarations cited as suppliers (Mathlib's closed-immersion lemma for a surjective ring map, Tau Ceti's properness of the Grassmannian) and four are names the README's Naming paragraph declares to be proposed interfaces. The report that four new declarations lost `[Category C]` and `[HasPullbacks C]` is wrong: both binders are in their elaborated types.

## Source issues

- none

## For the human reviewers

- Scope: README lines 35–43 and 63–76 require the native theory (quasi-compact, separated, proper, LFP, smooth, valuative criteria, Chevalley) proved without Mathlib's scheme theory, which already has these for `Scheme`; the repository README asks not to grow "a redundant theory" beside Mathlib.
- Scope: step 3 of §2.3 and SchemeAndStackFoundations §1.1 (`qcoh_fpqc_descent`) each need the affine descent theorem for modules; this roadmap states it, the one on main uses it unnamed.
- Scope: the headline theorems are textbook results (Demazure–Gabriel 1970, EGA II 1961, Stacks project); the research articles in References are Toën–Vaquié 2009 and Strickland 1999.
- Licence: the description says the text is the author's draft from a `jamesborger/semirings` workspace, contributed under Apache 2.0, integrated with AI assistance; that workspace was not read.
- Not tested: Layers 2, 3 and 5 cite Demazure–Gabriel Chapitre I (§§1, 2, 4); its table of contents could not be read, so their arrangement was not compared with it.
- Process: the description asks that review results go to James Borger and that nothing merge without his approval.
