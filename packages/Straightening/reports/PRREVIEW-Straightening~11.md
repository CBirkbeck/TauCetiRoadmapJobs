# Review of Straightening (pull request #5273 at 753287a)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/Straightening/`
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 77 lines changed since `bd807f5`, and both findings of the previous review are repaired with no new problem. The Tau Ceti cleavage results are now cited in §5.1.8, §5.5.7 and §5.5.8 with a correct account of what the targets add to them, and Scope and ownership states the boundary with EnhancedDerivedSheaves §E0.5 for the corepresented functor; the *Needs:* line of §6.5.2 is complete. There are no small corrections and no format notes; the three matters for the human reviewers stand as before, and the dependency block of the description is still the deferred point D01.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §5.1.8 "The dual statement is Tau Ceti's `…CoGrothendieck.isStronglyCartesian_iff_isIso_fiber`"; §5.5.7 "The cartesian form of this target adds two things: the isomorphism in place of the equivalence … and the invariance of `IsFibered` under an isomorphism over `C`"; the declarations are listed under "From Tau Ceti" and in the Lean docstring.
- R02 — repaired: "Boundary with EnhancedDerivedSheaves §E0.5. That section plans … the coherent representable `Map_C(x, −)` as a functor into its `Spaces_u` …; this roadmap does not restate that target for `Spaces_u`. §5.7.9 is the corresponding statement for Kerodon's `𝒮`".
- C01 — not repaired: deferred (D01)
- N01 — repaired: "*Needs:* §6.2.3, §6.2.6, §6.5.1; Part CartesianFibrations §2.3 (tag 028B), §5.2; Part InfinityCategoryFoundations §7.2 (tag 01DK)", and the route names the two criteria.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §5.1.8, dual half (now a citation) | elaborated type of the pinned lemma | library: `IsStronglyCartesian (forget F) φ.base φ ↔ IsIso φ.fiber`; README: strongly cartesian over `f` iff `u` invertible | same statement; cited, not restated |
| §5.5.7, "most of the cartesian form is in the libraries" | `U` fibered, `L := IsPreFibered.cleavage U`, at the universes of the Lean statement | `⟨L.pseudofunctor, L.fromCoGrothendieck, inferInstance, L.fromCoGrothendieck_comp_eq_forget⟩` elaborates; `L.pseudofunctor` sends `S` to `Fiber U S` | as the README says |
| §5.5.7, "bijective on objects" | object `X` of `E`; two objects `(S, ⟨x, hx⟩)`, `(T, ⟨y, hy⟩)` with `x = y` | preimage `(U.obj X, ⟨X, rfl⟩)` closes by `rfl`; `S = U(x) = U(y) = T`, so injective | true; equivalence bijective on objects is an isomorphism |
| §5.5.7, converse and invariance | `F` arbitrary; `E ≅ ∫ᶜ F` over `C` | `(CoGrothendieck.forget F).IsFibered` by `inferInstance` (Mathlib); `E` itself needs transport along `G`, `H`: not an instance | both additions are real |
| §5.5.7, cocartesian form through the duality | `op_iff_exists_isStronglyCocartesian` at the pin | library: `p.op.IsFibered ↔ ∀ a S (f : p.obj a ⟶ S), ∃ b φ, p.IsStronglyCocartesian f φ`; README: the same sentence; then §5.1.1 `∫^{Cᵒᵖ} Fᵒᵖ ≅ (∫_C F)ᵒᵖ` | route correct |
| `isFibered_iff_exists_coGrothendieck` | docstring against the statement | statement unchanged; docstring's two additions are those of §5.5.7; not closed by the library term (isomorphism, not equivalence) | not padding |
| §5.5.8, dual statement | the two pinned declarations | `p.IsFiberedInGroupoids ↔ ∀ S, IsGroupoid (L.pseudofunctor.obj S)` under `[p.IsFibered]`; instance `(forget F).IsFiberedInGroupoids` under `∀ S, IsGroupoid (F.obj ⟨op S⟩)` | as the README says |
| §6.5.2, last statement | the three inputs now listed | §6.2.3: `𝒬` an ∞-category; Part InfinityCategoryFoundations §7.2: pointwise criterion, tag 01DK; Part CartesianFibrations §2.3.10: fiberwise criterion, tag 028B | *Needs:* complete |
| Scope and ownership, boundary with §E0.5 | EnhancedDerivedSheaves on main, E0.5; §5.7.9 | E0.5: `C` locally `u`-small (`SSet.IsLocallySmall`), `Map_C(x, −)` into `Spaces_u`, value at `y` equivalent to `Map_C(x, y)`; §5.7.9: uniqueness, `C_{X/}`, route by §4.3.12 | paragraph true on both sides |

The rows for the untouched statements stand as in the previous review, of `bd807f5`.

- Library declarations opened at the pins: 10 of Tau Ceti (`Cleavage`, `IsPreFibered.cleavage`, `Cleavage.pseudofunctor`, `Cleavage.fromCoGrothendieck` with its `IsEquivalence` instance, `fromCoGrothendieck_comp_eq_forget`, `isFiberedInGroupoids_iff_isGroupoid_pseudofunctor_obj`, `isStronglyCartesian_iff_isIso_fiber`, `IsFiberedInGroupoids`, `isFiberedInGroupoids_forget`, `IsFibered.op_iff_exists_isStronglyCocartesian`), each in the file "From Tau Ceti" gives; Mathlib's instance `IsFibered (forget F)` in `Mathlib/CategoryTheory/FiberedCategory/Grothendieck.lean`. Seven were elaborated with `#check`; `isFiberedInGroupoids_forget` and `op_iff_exists_isStronglyCocartesian` were read in source.
- Cross-roadmap citations resolved for the changed sections: 9 (table below).
- Source locators: the change adds none; §5.1.8 (Kerodon, Prop. 5.6.1.16, tag 025S), the sampled target in a changed passage, keeps the statement verified in the previous review.
- Dependency check: `depcheck: 36 roadmaps, 154 edges, 0 problem(s)`; no upward or cyclic edge. The change touches no file outside the folder.
- Elaboration: `Suggested.lean` elaborates at the pins with 10 warnings, all `declaration uses sorry`; no `set_option`, no `lemma`; only a docstring changed, so the 24 elaborated types are those of the previous review.
- Automatic checks: all passed on this head.
- Pull request text: the prose of the description agrees with this head; the change adds no section, declaration or supplier roadmap that it would have to state.

Overlap check: read EnhancedDerivedSheaves E0.5 and GeneralizedCohomology §2.11 on main and in this pull request, and the previous review's reading of the Parts of #2270 and of ModelCategories stands. The functor corepresented by an object, into `Spaces_u`: owner EnhancedDerivedSheaves §E0.5, now named in Scope and ownership, with §5.7.9 the statement for `𝒮` and its additions. Marked straightening and the equivalence with `Fun(S, Cat∞)`: owner GeneralizedCohomology §2.11. Cleavages, the pseudofunctor of a cleavage and its equivalence: Tau Ceti, cited. Nothing else shared.

Source independence: changed passages only; 6 passages compared (the additions to §5.1.8, §5.5.7, §5.5.8, §6.5.2, the boundary paragraph and the Lean docstring) with Kerodon §5.6.1, §5.6.5 and Cisinski–Nguyen §5, none shared; largest share Kerodon, 473 of about 595 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The universality theorem (§4.3.11) is Lurie's straightening equivalence on isomorphism classes (HTT, 2009, Thm 3.2.0.1; Kerodon, Thm 5.6.0.2); Layer 6 is the univalence and directed univalence of the universal cocartesian fibration (Cisinski–Nguyen, 2022), after Cisinski (2019), §5.2–§5.3. Rests on the README's locators and on these four texts as read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.5.7 | Part CartesianFibrations §1.3 | yes | yes | tag 01UB occurs in that section |
| §5.5.7 | Part InfinityCategoryFoundations §5.3 | yes | yes | tag 022G occurs in that section |
| §5.5.8 | Part InfinityCategoryFoundations §4.1 | yes | yes | tag 015A occurs in that section |
| §6.5.2 | Part CartesianFibrations §2.3 | yes | yes | §2.3.10, tag 028B: the fiberwise criterion for equivalences of fibrations |
| §6.5.2 | Part CartesianFibrations §5.2 | yes | yes | marked anodyne extensions and marked fibrations, as before |
| §6.5.2 | Part InfinityCategoryFoundations §7.2 | yes | yes | tag 01DK: the pointwise criterion for isomorphisms of `Fun(C, D)` |
| §5.5 (item §5.5.2) | Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes | yes | read on main: §2.1.1 gives the small object argument for a small set of maps in a locally presentable category, §2.1.2 the weak factorization system `(I.rlp.llp, I.rlp)`; with `I` the inner horns of `SSet` this is the inner anodyne / inner fibration factorization of `C → N(hC)` |
| Scope and ownership | EnhancedDerivedSheaves §E0.5 | yes | yes | read on main: the representable into `Spaces_u` for locally `u`-small `C` |
| Scope and ownership | GeneralizedCohomology §2.11 | yes | yes | space-valued straightening and the space-valued Yoneda theorem are in §2.11 |
| §5.5.7, §5.5.8 | §5.1.1, §5.1.8, §5.5.7 of this roadmap | yes | yes | the duality `∫^{Cᵒᵖ} Fᵒᵖ ≅ (∫_C F)ᵒᵖ` is §5.1.1 |

## Not verifiable

- Nguyen, arXiv:1908.06879, Thm 4.45: cited in §6.2.6, §6.3.1 and §6.3.2 through Part CartesianFibrations §6.2.2; the text was not read in this review.
- The proofs of Kerodon Rem. 8.6.8.7 and Prop. 8.6.7.12 use cartesian conjugates, which no roadmap states; the README says so and proves §7.3.3 without them.
- `CategoryTheory.Pseudofunctor.CoGrothendieck.isFiberedInGroupoids_forget` and `CategoryTheory.Functor.IsFibered.op_iff_exists_isStronglyCocartesian` were read in the pinned source and not elaborated: their modules had no object files.

## Source issues

- **Error** in Cisinski–Nguyen at Thm 2.9, pp. 10–11 (and the same hypothesis in Thm 2.11, p. 12): the source says it suffices that, over the edge, an edge is cocartesian if and only if it is cartesian; it should be that the restriction is also a cartesian fibration (`X = Δ^{1,2}`, `Y = X ⊔ pt` over `Δ[2]` is a counterexample); affects a stated result.
- **Misprint** in Cisinski–Nguyen at Thm 4.8, p. 19: the source says the map from the morphism classifier goes to `E × E`; it should be `B × B`; affects nothing.
- **Misprint** in Kerodon at Def. 5.6.6.1 (tag 038A), p. 1284: the source says the comparison map goes from `Fun(F(X), F(Y))` to `Hom_𝒮(X, Y)`; it should be to `Hom_𝒮(F(X), F(Y))`; affects nothing.
- **Misprint** in Kerodon at Def. 8.6.8.1 (tag 019V), p. 2103: the source says "cartesian vibration"; it should be "cartesian fibration"; affects nothing.

## For the human reviewers

- **Licence.** Kerodon (kerodon.net, PDF of 25 June 2026) carries 473 of about 595 locators; it is an online text with stable tags and no printed edition. Its terms of use were not settled here; no passage is copied.
- **Licence.** Layer 6 rests on Cisinski–Nguyen, arXiv:2210.08945v1, cited as a preprint; the README gives no journal reference.
- **Scope of sections.** README §1.1–§1.5 and §2.1–§2.2 treat the subjects of Kerodon §5.4.1–§5.4.9 in the same order, and §6.2, §6.4–§6.7 those of Cisinski–Nguyen §3–§7; in both the *Needs:* chains force the order. Whether these parallels are acceptable is a human's call.
