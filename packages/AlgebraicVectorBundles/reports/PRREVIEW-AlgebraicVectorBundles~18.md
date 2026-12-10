# Review of AlgebraicVectorBundles (pull request #5304 at 82c775f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 69 changed lines since `88b1f7a`. The folder is identical to the head the previous review read, so I re-checked the change itself: §1.3 (coordinates of sections of the free rank-one sheaf, a supplier addition for FunctionFieldArithmeticPartII), the line added to the guide to the labels, and the consumer paragraph. Every library name §1.3 cites exists at the pins with the statement the text gives it, and every clause and both Checks compute as stated; there is no finding. Three small corrections and two format notes remain from the previous review, unrepaired and none blocking (§1.3 writes `E ⊗ F` for two different tensor products of the library, it does not name the scheme case of its unit clause that Tau Ceti already proves, and, in untouched text, §2.1 cites two Tau Ceti lemmas the pin does not have); nothing is left for a human to decide.

## C01 — §1.3 writes `E ⊗ F` for two different tensor products of the pinned library and does not name the isomorphism between them

An implementer who follows §1.3 meets a type mismatch between its second and third bullets and has to find the bridge unaided. The isomorphisms of the second bullet (line 256) are stated on Tau Ceti's sheafified sectionwise tensor product: `TauCeti.SheafOfModules.tensorProductFreePUnitIsoRight` has source `tensorProduct R M (free PUnit)` and is `tensorProductCongrRight` followed by `tensorProductUnitIsoRight` (Algebra/Category/ModuleCat/Sheaf/Invertible/TensorProduct/Basic.lean), and `InvertibleSheaf.tensorTrivialRightIso` is built from it (AlgebraicGeometry/LineBundle/TensorProduct.lean). The opening's `Scheme.Modules.tmulRight` and its unitor laws (line 244), and the `δ` of the third bullet with `SheafOfModules.pullback_δ_app_unit_tmul`, live on the monoidal product: `tmulRight` lands in `Γ(F ⊗ L, U)` and the laws are about `ρ_` and `λ_` (AlgebraicGeometry/Modules/Tensor/Sections.lean). The library identifies the two by `SheafOfModules.tensorUnderlyingIso` and matches the two `s ⊗ t` by `TauCeti.SheafOfModules.forget_μ_comp_tensorUnderlyingIso_hom` and, on schemes, `Scheme.Modules.tensorUnderlyingIso_hom_app_tmulRight`. No statement of §1.3 is false: the two readings agree under this identification.

The smallest repair is one sentence after the definition of `s ⊗ t`, for example: "the isomorphisms below are stated on Tau Ceti's sheafified tensor product `TauCeti.SheafOfModules.tensorProduct`, which `SheafOfModules.tensorUnderlyingIso` identifies with the monoidal product, matching the two `s ⊗ t`", with the two identification lemmas added to the *Needs:* line (line 280).

## C02 — Tau Ceti already proves the unit clause of §1.3 on schemes, and §1.3 asks for it to be proved without naming it

§1.3 says "prove the remaining coordinate comparisons below" (line 251), and its third bullet includes that the unit isomorphism `f^*𝒪_X → 𝒪_Y` sends `f^♯ r` to `φ(r)` (line 267). For a morphism of schemes the pin has exactly this: `Scheme.Hom.pullbackObjUnitIso_hom_app_pullbackSections_ε` (AlgebraicGeometry/Modules/Pullback/Sections.lean), where `f^♯` is `Scheme.Hom.pullbackSections`; the same file has the scheme form of the forward tensor formula, `Scheme.Hom.δ_app_pullbackSections_μ`. The ringed-space form is more general, so the clause is no duplication, but the consumer works on schemes and would use the existing declaration. A clause after the unit clause, "on schemes this is Tau Ceti's `Scheme.Hom.pullbackObjUnitIso_hom_app_pullbackSections_ε`, with `f^♯` the map `Scheme.Hom.pullbackSections`", repairs it, in the way the opening already names `Scheme.Modules.tmulRight` for the scheme case.

## C03 — Untouched text: README §2.1 (line 318) and the Tau Ceti supplier contracts (lines 929–930) cite two scheme lemmas the pin does not have, while the pin proves §2.1 itself

`Scheme.Hom.exact_map_pullback_of_flat` and `Scheme.Hom.preservesKernel_pullback_of_flat` occur nowhere in the pinned Tau Ceti. Its AlgebraicGeometry/Modules/Pullback/Flat.lean declares the instances `preservesHomology_pullback_of_flat` and `preservesFiniteLimits_pullback_of_flat`, and Algebra/Category/ModuleCat/Sheaf/Pullback/Flat.lean has `TauCeti.SheafOfModules.preservesHomology_pullback_of_flat` and `TauCeti.SheafOfModules.preservesFiniteLimits_pullback_of_flat`, under the hypothesis that every stalk map of `φ` is flat: that is §2.1 as stated. §2.1 keeps its statement and would name these on an `*In Tau Ceti:*` line, and line 318 and the contract entry would cite the names that exist. This pull request did not write that text; the repair belongs to a separate one.

## N01 — The added guide line "Its §1.3 gives the coordinates…" (line 62) has an unclear antecedent

The nearest noun before "Its" is Tau Ceti's Modules/TensorProduct.lean, not the label L0A. "L0A also covers §1.3, the coordinates of sections of the free rank-one sheaf" would be clear.

## N02 — The Mathlib and Tau Ceti supplier contracts do not list the library declarations §1.3 names

The lists under `### From Mathlib` and `### From Tau Ceti` (lines 873–984) enumerate what the roadmap uses; the 22 declarations of §1.3's *Needs:* line are absent from them, and the Layer 1 Dependencies paragraph (line 306) does not mention free sheaves or their basis. A sentence at the end of each would keep them complete.

## Previous findings

The previous review had no finding. Its remarks, against a folder that has not changed since:

- C01 (two tensor products under one symbol): not repaired; lines 242–267 are as they were. Restated as C01.
- C02 (scheme case of the unit clause): not repaired; line 267 names no scheme declaration. Restated as C02.
- C03 (untouched text, §2.1's two missing lemma names): not repaired, in text the change does not affect. Restated as C03.
- N01 (antecedent of "Its §1.3"): not repaired. Restated as N01.
- N02 (supplier contracts lack the §1.3 declarations): not repaired. Restated as N02.
- N03 (untouched text, no anchor line for the former title of the Layer 4 heading): not repaired; no roadmap on `main` or in this pull request links to the old anchor, so nothing breaks, and I do not raise it again.

## Verified sound

### Adversarial table

| Statement | Instance | Left side (computed) | Right side (computed) | Result |
| --- | --- | --- | --- | --- |
| §1.3 `s ⊗ t`, sheafification unit | `Spec ℤ`, `E = F = 𝒪`, `s = 2`, `t = 3` | pure tensor `2 ⊗ 3`, unitor value `3·2 = 6` | `rightUnitor_hom_app_tmulRight`: `r • t = 6` | agree |
| §1.3 `coord`, `t = coord(t)·g|_U` | `Spec ℤ/4`, `t = 2g` | `freeBasis` coefficient `2` (`freeBasis_apply`: basis vector is `freeSection`) | `freePUnitIsoUnit` (inverse `ιFree`, `1 ↦ g`): `2` | agree |
| same, degenerate open | `U = ∅` | `Γ(∅, O) = 0` over the zero ring | `coord(g) = 1 = 0` there | consistent |
| bullet 2, `E ⊗ O ≅ E` | `ℤ[ε]/(ε²)`, `E = 𝒪`, `s = 1`, `t = (1+ε)g` | `coord(t)·s = 1+ε` | wrong model "forget `t`" gives `1 ≠ 1+ε` | law excludes it |
| bullet 2, `O ⊗ O ≅ O` | same, `t ⊗ t` | right iso: coordinate `(1+ε)(1+ε) = 1+2ε` | left iso: `1+2ε` | agree; symmetric |
| bullet 2, `g ⊗ g ↦ g` | any `X` | `coord(g)·g = 1·g` | `g` | agree |
| bullet 3, `δ` and `δ⁻¹` | `Spec 𝔽₅ → Spec ℤ`, `s = 2`, `t = 3` | `f^♯(2 ⊗ 3)`: coordinate `6 mod 5 = 1` | `f^♯ 2 ⊗ f^♯ 3`: `2·3 = 1` in `𝔽₅` | agree with `pullback_δ_app_unit_tmul` |
| bullet 3, unit clause | `Spec 𝔽_p → Spec ℤ`, `r = p`, `r = 1` | adjunct of `pullbackObjUnitToUnit` is `unitToPushforwardObjUnit`, app `= φ`: `0`, `1` | `φ(p) = 0`, `φ(1) = 1`; zero map fails at `1` | agree |
| bullet 3, free clause | same, `t = pg`, `t = g` | `pullback_map_ιFree_comp_pullbackObjFreeIso_hom`: `f^♯ g ↦ g_Y`, `f^♯(pg) ↦ 0` | coordinates `φ(p) = 0`, `φ(1) = 1` | agree |
| bullet 3, not an affine map of schemes | origin `→ 𝔸¹_k`, `t = (a + bx)g` | coordinate `φ(a + bx)` | `a` | agree |
| Check 1 | `ℤ[ε]/(ε²)`; `ℤ/4` | `(1+ε)² = 1+2ε`; `2 ≠ 0`, `2·2 = 4 = 0` | reduce-first model: `1`; ignore-coefficients model: `1 ≠ 0` | true, and separates both |
| Check 2 | `ℤ → 𝔽_p` | `p ↦ 0`, `1 ↦ 1` | coordinate `0`; `g ↦ g` | true |
| §1.2, used by §1.3 for `δ⁻¹` | Stacks Tag 01CD | pullback commutes with `⊗`, any morphism of ringed spaces, any modules | §1.2: same hypotheses | supported |
| §1.1 (seeded sample) | Stacks Tag 0098 | `(f^*G)_x = G_{f(x)} ⊗ 𝒪_{X,x}` for ringed spaces | §1.1: same, any module `G` | supported |
| Consumer paragraph (line 734) | FunctionFieldArithmeticPartII at this head | §1.8, §1.31, §1.64 exist (lines 225, 725, 1411) | §1.64's route cites §1.3; §§1.8, 1.31 cite L0A, which line 62 maps to §1.3 | holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3 | AlgebraicVectorBundles §1.2 (same roadmap) | yes, line 192 | yes: invertibility of `δ` gives `δ⁻¹` | §1.3 cites no other roadmap |
| Downstream consumers | FunctionFieldArithmeticPartII §1.64 | yes, line 1411 | route cites §1.3 for section and unit comparisons | a consumer, not a supplier |
| Downstream consumers | FunctionFieldArithmeticPartII §§1.8, 1.31 | yes, lines 225, 725 | unit-section coordinate; product of coordinates | cite L0A |

### Counts

- Change: §1.3 (lines 238–300), the guide line 62 and the consumer paragraph (lines 734–736); 69 insertions, 0 deletions, all in `TauCetiRoadmap/AlgebraicVectorBundles/README.md`. The folder is byte-identical to the head of the previous review, and the library pins are unchanged since then. Against the merge base no layer or item is removed or retitled; §1.3 is the next free id after §1.2 and stands before `### Examples`. No roadmap on `main` and no open head cites an AlgebraicVectorBundles §1.3 with another meaning (the one near match on `main` is JacobianChallengePartII's own §1.3a).
- Library declarations opened at the pins: the 9 Mathlib names (Algebra/Category/ModuleCat/Sheaf/Free.lean, PullbackContinuous.lean, PullbackFree.lean) and 13 Tau Ceti names (Sheaf/Free/Basic.lean, Sheaf/Invertible/TensorProduct/Basic.lean, Sheaf/TensorProduct/Pushforward.lean, AlgebraicGeometry/Modules/Tensor/Sections.lean, LineBundle/Basic.lean, LineBundle/TensorProduct.lean) of §1.3; for C01–C03 also Sheaf/TensorProduct/Basic.lean and Monoidal.lean, Modules/Pullback/Sections.lean and both Pullback/Flat.lean files. `(Opens.map f).Final` is an instance (`final_opensMap`, Topology/Sheaves/Functors.lean), so `pullbackObjFreeIso` applies to every morphism of ringed spaces. `freeBasis` needs a sheaf of commutative rings, which the Conventions give.
- Source locators checked against the text: 2 (Tag 0098 = Sheaves on Spaces, Lemma 6.26.4, `stacks-0098` line 1441; Tag 01CD = Sheaves of Modules, Lemma 17.16.4, `stacks-01CD` line 1036). §1.3 has no source line; its statement derives from the cited declarations through the route it gives. Sample targets 2.1–4.2 lie in untouched text the change does not affect.
- Supplier-addition form: §1.3 has a title, statement and *Needs:* line, no record line and no gap; the two added list lines name only what §1.3 gives and which roadmap uses it.
- Ownership: searched `main` and the open heads for `freePUnitIsoUnit`, `tensorProductFreePUnitIso…`, `pullbackObjFreeIso`; only this roadmap and FunctionFieldArithmeticPartII name them. The other open pull requests listed as overlapping conflict in other folders of this pull request, not in this one.
- Automatic checks: all pass at this head. Dependency check, verbatim: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The pull request changes 37 roadmap folders, all its own, and no file outside `TauCetiRoadmap/`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicVectorBundles/Suggested.lean` gives seven `declaration uses sorry` warnings (lines 101, 120, 134, 152, 170, 208, 215) and nothing else. The file is unchanged since the merge base; the elaborated types show no lost binder.
- Pull request text: its row "AlgebraicVectorBundles | §1.3 | FunctionFieldArithmeticPartII" matches the head; the table's units sum to 46 in 17 suppliers, as the description says.
- Downstream use: FunctionFieldArithmeticPartII §1.31 (the coordinate of the transported `n`-th power of a section is the `n`-th power of its coordinate), 5 clauses: trivial line → `InvertibleSheaf.trivial`; coordinate → §1.3 bullet 1; tensor of sections → §1.3 opening (`Scheme.Modules.tmulRight`, through `tensorUnderlyingIso`, C01); right unit on `s ⊗ t` → §1.3 bullet 2 (`tensorTrivialRightIso`); transport by a trivialisation → that roadmap's §1.16.

Overlap check: read SchemeAndStackFoundations (`main` and its open heads), FunctorOfPoints (`main`); nothing shared. The coordinates of sections of the free rank-one sheaf are owned here (§1.3) and consumed by FunctionFieldArithmeticPartII.

Source independence: changed passages only; 7 passages of §1.3 (the tensor of sections, the coordinate, the three bullets, the route, the Checks) compared with 2 sources (Stacks Project, Sheaves of Modules §17.16 with Tag 01CD, and the docstrings of the pinned declarations named), none shared beyond formulas; largest share Stacks, 22 tags against 1 Hartshorne locator (the change adds none); contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 3's determinant of an extension (Stacks Tags 0FJB–0FJE; Hartshorne 1977, II, Ex. 5.16) feeds the Picard-valued determinant of SchemeAndStackFoundations and KTheoryLowDegrees; §1.3 supplies the line-bundle coordinates behind FunctionFieldArithmeticPartII's root-stack sections (§§1.8, 1.31, 1.64). Rests on the README's overview and consumers section and the consumer's README.

## Not verifiable

- Hartshorne, *Algebraic Geometry*, II, Exercise 5.16: recorded as uncertified; cited only in text this change does not touch.
- The locators of sample targets 2.1–4.2 were not re-read: untouched text the change does not affect.

## Source issues

- none

## For the human reviewers

- none
