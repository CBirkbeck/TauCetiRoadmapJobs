# Review of AlgebraicVectorBundles (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 69 changed lines since `88b1f7a`. The change adds §1.3, a supplier addition for FunctionFieldArithmeticPartII on the coordinates of sections of the free rank-one sheaf, plus one consumer paragraph and one line in the guide to the labels. I opened all 22 library names in §1.3 at the pins and computed every clause and both Checks; all are true. No finding. There are three small corrections: §1.3 uses `E ⊗ F` for two different tensor products of the library without naming the isomorphism between them; Tau Ceti already proves the scheme case of its unit clause and §1.3 does not name it; and, in untouched text, §2.1 cites two Tau Ceti lemmas that do not exist at the pin. There are also three format notes. None of these blocks, and nothing is left for a human to decide.

## C01 — §1.3 writes `E ⊗ F` for two different tensor products of the pinned library and does not name the isomorphism between them

An implementer who follows §1.3 will meet a type mismatch between the second and third bullets and has to find the bridge without help. The opening defines `s ⊗ t` as the image of the pure tensor under the sheafification unit (line 242). That object is Tau Ceti's `TauCeti.SheafOfModules.tensorProduct`, which is the sheafified sectionwise tensor product (`tensorProductIso` is `Iso.refl`, TensorProduct/Basic.lean). The isomorphisms of the second bullet, `tensorProductFreePUnitIsoRight` and `tensorProductFreePUnitIsoLeft` and through them `InvertibleSheaf.tensorTrivialRightIso` and `tensorTrivialLeftIso`, are built on that construction and its unitors `tensorProductUnitIsoRight` and `tensorProductUnitIsoLeft`. The other side is different. The comparison `δ` of the third bullet and `SheafOfModules.pullback_δ_app_unit_tmul` both live on the monoidal product `M ⊗ N`, and so do `Scheme.Modules.tmulRight` and the unitor laws cited at line 244 (`ρ_`, `λ_`). The library identifies the two by `SheafOfModules.tensorUnderlyingIso`. It matches `s ⊗ t` on the two sides by `TauCeti.SheafOfModules.forget_μ_comp_tensorUnderlyingIso_hom`, and on schemes by `Scheme.Modules.tensorUnderlyingIso_hom_app_tmulRight` (TensorProduct/Monoidal.lean and Modules/Tensor/Sections.lean at the pin). No statement of §1.3 becomes false, since the two readings agree under this identification.

The smallest repair is one sentence after the definition of `s ⊗ t`, for example: "the isomorphisms below are stated on Tau Ceti's sheafified tensor product `TauCeti.SheafOfModules.tensorProduct`, which `SheafOfModules.tensorUnderlyingIso` identifies with the monoidal product, matching the two `s ⊗ t`." Add the two identification lemmas to the *Needs:* line (line 280).

## C02 — Tau Ceti already proves the unit clause of §1.3 on schemes, but §1.3 asks for it to be proved without naming it

§1.3 says "prove the remaining coordinate comparisons below" (line 251), and the third bullet includes the claim that the unit isomorphism `f^*𝒪_X → 𝒪_Y` sends `f^♯ r` to `φ(r)` (line 267). On schemes the pin has this exact statement: `Scheme.Hom.pullbackObjUnitIso_hom_app_pullbackSections_ε` (Modules/Pullback/Sections.lean). In that file, `f^♯` is `Scheme.Hom.pullbackSections` and the forward tensor formula is `Scheme.Hom.δ_app_pullbackSections_μ`. Only the ringed-space form remains to be proved. That form is more general, so the clause is not a duplication. But the consumer works on schemes and would want the existing declaration, just as the opening names `Scheme.Modules.tmulRight` for the scheme case of the tensor of sections. A clause "on schemes this is Tau Ceti's `Scheme.Hom.pullbackObjUnitIso_hom_app_pullbackSections_ε`, with `f^♯` the map `Scheme.Hom.pullbackSections`" after the unit clause would repair it.

## C03 — Untouched text: README §2.1 (line 318) and the Tau Ceti supplier contracts (lines 929–930) cite two scheme lemmas that the pin does not have, while the pin proves §2.1 itself

`Scheme.Hom.exact_map_pullback_of_flat` and `Scheme.Hom.preservesKernel_pullback_of_flat` occur nowhere in the pinned Tau Ceti. Its Modules/Pullback/Flat.lean declares only the instances `Scheme.Modules.preservesMonomorphisms_pullback_of_flat`, `preservesHomology_pullback_of_flat` and `preservesFiniteLimits_pullback_of_flat`. The pin also has `TauCeti.SheafOfModules.preservesHomology_pullback_of_flat` and `TauCeti.SheafOfModules.preservesFiniteLimits_pullback_of_flat` (Algebra/Category/ModuleCat/Sheaf/Pullback/Flat.lean). These state §2.1 exactly: exactness of pullback on all module sheaves along a morphism of ringed spaces whose stalk maps are flat. Under the record rule, §2.1 keeps its statement and would name these declarations on an `*In Tau Ceti:*` line. Line 318 and the contract entry would then cite the existing names. This text is not changed by this pull request; the repair belongs to a separate one.

## N01 — The added guide line "Its §1.3 gives the coordinates…" (line 62) is ambiguous: its nearest antecedent is Tau Ceti's Modules/TensorProduct.lean, not the label L0A

Writing "L0A also covers §1.3, the coordinates of sections of the free rank-one sheaf" would make the reference clear.

## N02 — Neither the Mathlib nor the Tau Ceti supplier contracts list the 22 library declarations that §1.3 names

Lines 873–985 enumerate the library declarations the roadmap uses, at older pins. A sentence at the end of each list naming the new ones, with the pin at which they were checked, would keep the contracts complete. The same applies to the Layer 1 Dependencies paragraph (line 306), which does not mention free sheaves or their basis.

## N03 — Untouched text: the Layer 4 heading (line 641) still has no `<a id="layer-4-linear-schemes-as-module-schemes"></a>` line for its former title

This is carried over from the previous review. No roadmap on `main` links to the old anchor, so nothing breaks.

## Previous findings

The previous review had no finding (R) and no small correction.

- N01 (previous), the old anchor of the retitled Layer 4 heading: not repaired. Line 641 is still the bare heading. It lies in text this change does not affect and is restated above as N03.

## Verified sound

### Adversarial table

| Statement | Instance | Left side (computed) | Right side (computed) | Result |
| --- | --- | --- | --- | --- |
| §1.3 `s ⊗ t` via sheafification unit | `X = Spec ℤ`, `E = F = 𝒪`, `s = 2`, `t = 3`, `U = X` | presheaf `ℤ ⊗_ℤ ℤ`: `2 ⊗ 3 ↦ 6` | `ρ(s ⊗ t) = 3·2 = 6` (`rightUnitor_hom_app_tmulRight`) | agree |
| §1.3 `coord` from `freeBasis` | `Spec ℤ/4`, `t = 2g` | `freeBasis` coefficient `2`; `t = 2·g|_U` | `freePUnitIsoUnit(t) = 2` (inverse `ιFree`: `r ↦ r·g`) | agree |
| same, degenerate | `U = ∅` | `Γ(∅, O) = 0` over zero ring | `coord(g) = 1 = 0`: consistent | holds |
| bullet 2, right iso | `Spec ℤ[ε]/(ε²)`, `E = 𝒪`, `s = 1`, `t = (1+ε)g` | `s ⊗ t ↦ coord(t)·s = 1+ε` | wrong model `s ⊗ t ↦ s` gives `1` | law excludes it |
| bullet 2, `O ⊗ O ≅ O` | same, `t ⊗ t` | right iso: `coord(t)·t`, coordinate `(1+ε)² = 1+2ε` | left iso: `coord(t)·t`, same `1+2ε` | agree |
| bullet 2, `g ⊗ g ↦ g` | any `X` | `coord(g)·g = 1·g` | `g` | agree |
| bullet 3, `δ` formula and `δ⁻¹` | `Spec 𝔽₅ → Spec ℤ`, `E = F = 𝒪`, `s = 2`, `t = 3` | `δ(f^♯ 6)` ↦ unitor value `6̄ = 1` | `f^♯ 2 ⊗ f^♯ 3 ↦ 2̄·3̄ = 1` | agree |
| bullet 3, unit clause | `Spec 𝔽_p → Spec ℤ`, `r = p`, `r = 1` | `pullbackObjUnitToUnit(f^♯ r)`: `0`, `1` | `φ(p) = 0`, `φ(1) = 1`; zero map fails at `r = 1` | agree |
| bullet 3, free clause | `Spec 𝔽_p → Spec ℤ`, `t = p·g`, `t = g` | `pullback_map_ιFree_comp_pullbackObjFreeIso_hom`: `f^♯ g ↦ g_Y`, `f^♯(pg) ↦ 0` | coordinates `φ(p) = 0`, `φ(1) = 1`; sign `−1` model fails (`p ≠ 2`) | agree |
| bullet 3, non-scheme instance | origin `{0} → 𝔸¹_k`, `t = (a + bx)g` near `0` | `f^♯ t ↦` coordinate `φ(a+bx)` | `a` (stalk map evaluates at `0`) | agree |
| Check 1 | `ℤ[ε]/(ε²)`; `ℤ/4` | `(1+ε)² = 1+2ε+ε² = 1+2ε`; `2·2 = 4 = 0`, `2 ≠ 0` | as stated | true |
| Check 2 | `ℤ → 𝔽_p` | `p ↦ 0`, `1 ↦ 1` | coordinate `0`; `g ↦ g` | true |
| §1.2 (relied on by §1.3) | Tag 01CD | pullback commutes with tensor product, ringed spaces | §1.2 hypotheses: any morphism of ringed spaces, any modules | supported |
| Consumer paragraph (line 734) | FunctionFieldArithmeticPartII at this head | §1.8 (line 225), §1.31 (line 725), §1.64 (line 1411) exist | §1.64 cites §1.3 (line 1426); §§1.8, 1.31 use L0A for these coordinates | holds |
| Guide line (line 62) | L0A label | L0A is Layer 1 | §1.3 lies in Layer 1 | holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3 | AlgebraicVectorBundles §1.2 (same roadmap) | yes, line 192 | yes: invertibility of `δ` gives `δ⁻¹` | §1.3 cites no other roadmap |
| Consumers paragraph | FunctionFieldArithmeticPartII §1.64 | yes, line 1411 | uses tensor/unit coordinates; route cites §1.3 | consumer, not supplier |
| Consumers paragraph | FunctionFieldArithmeticPartII §§1.8, 1.31 | yes, lines 225, 725 | unit-section coefficient 1; product of coordinates | cite L0A, which line 62 maps to §1.3 |

### Counts

- Change: §1.3 (lines 238–300), the guide line 62 and the consumer paragraph (lines 734–736), 69 insertions and 0 deletions. Against the merge base, every layer id and item is kept and none is retitled. §1.3 takes the first free id: the README at the merge base mentions "1.3" nowhere, and no roadmap on `main` or at an open head cites AlgebraicVectorBundles §1.3. It sits after §1.2, before `### Examples`.
- Library names opened at the pins: all 22 in §1.3's *Needs:* line, 9 Mathlib (Sheaf/Free.lean, PullbackContinuous.lean, PullbackFree.lean) and 13 Tau Ceti (Sheaf/Free/Basic.lean, Invertible/TensorProduct/Basic.lean, TensorProduct/Pushforward.lean, LineBundle/Basic.lean, LineBundle/TensorProduct.lean, Modules/Tensor/Sections.lean). For C01–C03 I also opened TensorProduct/Basic.lean, TensorProduct/Monoidal.lean, Modules/Pullback/Sections.lean and both Pullback/Flat.lean files. No pinned declaration states the ringed-space coordinate comparisons.
- Scratch probe, elaborated: `(Opens.map f).Final` is found by instance search, so `pullbackObjFreeIso` applies to every morphism of ringed spaces. The unit clause is statable on the Conventions' carriers. `pullback_δ_app_unit_tmul` is in the root namespace `SheafOfModules`, as the text cites it.
- Seeded sample: 1.3 has no source locator, and its statement derives from the cited declarations through the route given. The 1.1 locator (Tag 0098) and the 1.2 locator (Tag 01CD) were verified in the text. Targets 2.1–4.2 lie in untouched text this change does not affect.
- Ownership: searched `main` and all 372 open heads for `freePUnitIsoUnit`, `tensorProductFreePUnitIso*`, `pullbackObjFreeIso`, `tensorTrivial*Iso` and for tensor-of-sections statements. Only this roadmap and FunctionFieldArithmeticPartII name them. #4172, the one pull request ordered before this one in this folder, changes only line 660 (`F0.8` to `F0.5`), away from the additions.
- Automatic checks: all pass at this head; the one note is the bare `import Mathlib`, which is never a remark. Dependency check (verbatim): `depcheck: 30 roadmaps, 141 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The diffstat outside the pull request's named folders is empty.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicVectorBundles/Suggested.lean` gives seven `declaration uses 'sorry'` warnings (lines 101, 120, 134, 152, 170, 208, 215) and nothing else. The file is unchanged since the merge base, so the earlier signature comparisons stand. The worker's elaborated types show no dropped binder.
- Downstream use: FunctionFieldArithmeticPartII §1.31 (the coefficient of `c_n(eⁿ(tⁿ))` is `zⁿ`), 6 clauses. The trivial line → `InvertibleSheaf.trivial`. `c_n` → `InvertibleSheaf.tensorProductCongrLeft` with `tensorTrivialRightIso`. The coefficient → §1.3 bullet 1 (`freePUnitIsoUnit`, `freeBasis`). The tensor of sections → §1.3 opening (`Scheme.Modules.tmulRight`), via `tensorUnderlyingIso` (C01). The right unit on `s ⊗ t` → §1.3 bullet 2. Transport by `eⁿ` → that roadmap's §1.16.

Overlap check: read SchemeAndStackFoundations (`main`, §§3.3–3.7, and its open heads #4787, #2450, #4172, #4186, #4189), FunctorOfPoints (`main`) and FunctionFieldArithmeticPartII (`main` and this head). Nothing is shared: the coordinates of sections of the free rank-one sheaf (§1.3) are owned here, and FunctionFieldArithmeticPartII consumes them.

Source independence: changed passages only. I compared 7 passages of §1.3 (the definition of the tensor of sections, the coordinate, the three bullets, the route, the Checks) with 2 sources: the Stacks Project, Sheaves of Modules §17.16 with Tag 01CD, and the docstrings of the pinned declarations it names. Nothing is shared beyond formulas, and §1.3 cites no source. The largest share of locators is The Stacks Project, 27 of 28 (the change adds none). Contents were not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 3's determinant of an extension (Stacks Tags 0FJB–0FJE; Hartshorne 1977, II, Exercise 5.16) supplies the Picard-valued determinant that SchemeAndStackFoundations and KTheoryLowDegrees use. The new §1.3 supplies the coordinates behind FunctionFieldArithmeticPartII's root-stack calculations (its §§1.8, 1.31, 1.64, after Abramovich–Graber–Vistoli 2008, Appendix B). This rests on the README's overview and consumers section and on the consumer's README.

## Not verifiable

- Hartshorne, *Algebraic Geometry*, II, Exercise 5.16: recorded as uncertified, and cited only in text this change does not touch.
- The locators of targets 2.1–4.2 were not re-read this round: they lie in untouched text this change does not affect.

## Source issues

- none

## For the human reviewers

- none
