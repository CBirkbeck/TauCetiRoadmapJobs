# Review of AlgebraicVectorBundles (pull request #5304 at d2b4281)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 16 lines of §1.3 changed since `82c775f`, and of the pull request's title and description against this head. The two sentences added to §1.3 repair the previous C01 and C02: each of the six library names they introduce exists at the pin and states what the text says of it, and the identification of the two tensor products preserves the order of the factors. There is no finding; one small correction and two format notes are carried over from the previous review, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: README §2.1 (line 330) and the Tau Ceti supplier contracts (line 942) cite two scheme lemmas the pin does not have, while the pin proves §2.1 itself

`Scheme.Hom.exact_map_pullback_of_flat` and `Scheme.Hom.preservesKernel_pullback_of_flat` occur nowhere in the pinned Tau Ceti. Its AlgebraicGeometry/Modules/Pullback/Flat.lean declares the instances `preservesHomology_pullback_of_flat` and `preservesFiniteLimits_pullback_of_flat`, and Algebra/Category/ModuleCat/Sheaf/Pullback/Flat.lean has `TauCeti.SheafOfModules.preservesHomology_pullback_of_flat` and `TauCeti.SheafOfModules.preservesFiniteLimits_pullback_of_flat`, under the hypothesis that every stalk map of `φ` is flat: that is §2.1 as stated. §2.1 keeps its statement and would name these on an `*In Tau Ceti:*` line, and line 330 and the contract entry would cite the names that exist. This pull request did not write that text; the repair may go in a separate one.

## N01 — The guide line "Its §1.3 gives the coordinates…" (line 62) has an unclear antecedent

The nearest noun before "Its" is Tau Ceti's Modules/TensorProduct.lean, not the label L0A. "L0A also covers §1.3, the coordinates of sections of the free rank-one sheaf" would be clear.

## N02 — The Mathlib and Tau Ceti supplier contracts do not list the library declarations §1.3 names

The lists under `### From Mathlib` and `### From Tau Ceti` (from lines 885 and 928) enumerate what the roadmap uses; the declarations of §1.3's *Needs:* line, now 28 with the six added at this head, are absent from them. A sentence at the end of each list would keep them complete.

## Previous findings

The previous review had no finding. Its remarks:

- C01 (two tensor products under one symbol) — repaired: lines 245–250 say which product each statement lives on and name `SheafOfModules.tensorUnderlyingIso` with the two lemmas matching `s ⊗ t`; all three are on the *Needs:* line.
- C02 (scheme case of the unit clause) — repaired: lines 273–275 name `Scheme.Hom.pullbackObjUnitIso_hom_app_pullbackSections_ε` and `Scheme.Hom.pullbackSections`.
- C03 (untouched text, §2.1's two missing lemma names) — not repaired: lines 330 and 942 are as they were. Restated as C01.
- N01 (antecedent of "Its §1.3") — not repaired: line 62 unchanged. Restated as N01.
- N02 (supplier contracts lack the §1.3 declarations) — not repaired. Restated as N02.

The repairs introduce no new problem.

## Verified sound

### Adversarial table

| Statement | Instance | Left side (computed) | Right side (computed) | Result |
| --- | --- | --- | --- | --- |
| Added sentence: `tensorUnderlyingIso` matches the two `s ⊗ t` | `Spec ℤ`, `E = F = 𝒪`, `s = 2`, `t = 3` | monoidal side: `tmulRight F e t = μ(t ⊗ₜ e)`, right unitor value `3·2 = 6` | sheafified side: sheafification unit on `t ⊗ₜ e`, unit isomorphism value `6` | agree (`tensorUnderlyingIso_hom_app_tmulRight`) |
| same, order of factors | `F = 𝒪`, `L = O_X`, `t = 1`, `e = (1+ε)g` over `ℤ[ε]/(ε²)` | `tmulRight` puts `e` in the second factor | the lemma's right side is `t ⊗ₜ e`, `e` second | no swap; a swapped identification would need the braiding |
| same, which product each object uses | `tensorProductFreePUnitIsoRight`; `tmulRight`; `pullback_δ_app_unit_tmul` | source `tensorProduct R M (free PUnit)`, the sheafified sectionwise product | target `Γ(F ⊗ L, U)`; `δ` of the monoidal `pullback` | as the sentence says |
| same, general (non-scheme) lemma | any site, `M`, `N` | `forget.μ ≫ forget.map (tensorUnderlyingIso).hom` | unit of `sheafificationForgetAdjunction` at `M.val ⊗ N.val` | is the statement "pure tensor ↦ sheafification unit" |
| Added clause: unit isomorphism on schemes | `Spec 𝔽_p → Spec ℤ`, `r = p`, `r = 1` | `pullbackObjUnitIso.hom` on `pullbackSections(ε r)` | `ε(g.app U r)`: `0`, `1` | agrees with `f^♯ r ↦ φ(r)`; the zero map fails at `r = 1` |
| same, `f^♯ = pullbackSections` | any `g : Y ⟶ X`, `M`, `U` | `pullbackSections g M U s` | `((pullbackPushforwardAdjunction g).unit.app M).app U s` (by `rfl`) | the map on sections of the adjunction unit, as the bullet defines `f^♯` |

The rows of the previous review for the statements this change does not touch stand as in that review, of `82c775f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3 | AlgebraicVectorBundles §1.2 (same roadmap) | yes | yes: the comparison `δ` and its invertibility | the changed passages cite no other roadmap |

### Counts

- Change since `82c775f`: 14 insertions and 2 deletions, all in §1.3 of `TauCetiRoadmap/AlgebraicVectorBundles/README.md` (one sentence after the definition of `s ⊗ t`, one parenthesis in the unit clause, six names on the *Needs:* line). No heading, layer, id or Lean declaration changes; against the merge base the folder has 81 insertions and no deletion.
- Library declarations opened at the pin: 6 new names, namespaces as cited. `SheafOfModules.tensorUnderlyingIso` and `TauCeti.SheafOfModules.forget_μ_comp_tensorUnderlyingIso_hom` (Algebra/Category/ModuleCat/Sheaf/TensorProduct/Monoidal.lean), `TauCeti.SheafOfModules.tensorProduct` (…/TensorProduct/Basic.lean), `Scheme.Modules.tensorUnderlyingIso_hom_app_tmulRight` (AlgebraicGeometry/Modules/Tensor/Sections.lean), `Scheme.Hom.pullbackSections` and `Scheme.Hom.pullbackObjUnitIso_hom_app_pullbackSections_ε` (AlgebraicGeometry/Modules/Pullback/Sections.lean); also `tmulRight`, `tensorProductFreePUnitIsoRight` and `pullbackObjUnitIso` for the table.
- Source locators: none in the changed passages; the seeded sample (1.1–4.2) lies in text the change does not touch and was not re-read.
- Cross-roadmap citations: none in the changed passages. The consumer FunctionFieldArithmeticPartII still cites §1.3 (its §§1.8, 1.31, 1.64), and the change keeps what those uses rely on.
- Automatic checks: all pass at this head. Dependency check, verbatim: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The pull request changes no file outside `TauCetiRoadmap/`, and the other folders it changes are its own.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicVectorBundles/Suggested.lean` gives seven `declaration uses sorry` warnings (lines 101, 120, 134, 152, 170, 208, 215) and nothing else. The file is unchanged since the merge base.
- Pull request text, read against this head: the row "AlgebraicVectorBundles | §1.3 | FunctionFieldArithmeticPartII" holds; "No existing statement of a supplier is moved or renumbered" holds for this folder (no deletion, one heading added, no layer changed); the units of the table sum to 46 in 17 suppliers and 32 + 3 = 35 as the title says; the row that leaves SpringerResolutionAndCharacteristicCycles `associated-bundle-descent` declared against this roadmap matches the head, which adds nothing for it. The quoted description is cut inside its table of declarations not closed; what follows the cut was not read.

Overlap check: read SchemeAndStackFoundations (`main` and its open heads), FunctorOfPoints (`main`); nothing shared. The other open pull requests listed as overlapping conflict in other folders of this pull request, not in this one.

Source independence: changed passages only; 2 passages (the sentence on the two tensor products, the scheme clause of the unit isomorphism) compared with 1 source (the docstrings of the pinned declarations they name), none shared; largest share Stacks, 22 tags against 1 Hartshorne locator (the change adds none); contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 3's determinant of an extension (Stacks Tags 0FJB–0FJE; Hartshorne 1977, II, Ex. 5.16) feeds the Picard-valued determinant of SchemeAndStackFoundations and KTheoryLowDegrees; §1.3 supplies the line-bundle coordinates behind FunctionFieldArithmeticPartII's root-stack sections (§§1.8, 1.31, 1.64). Rests on the README's overview and consumers section and the consumer's README.

## Not verifiable

- Hartshorne, *Algebraic Geometry*, II, Exercise 5.16: recorded as uncertified; cited only in text this change does not touch.
- The part of the pull request's description after the cut of the quoted text.

## Source issues

- none

## For the human reviewers

- none
