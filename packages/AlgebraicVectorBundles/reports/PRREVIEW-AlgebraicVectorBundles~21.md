# Review of AlgebraicVectorBundles (pull request #6894 at 3e1b18c)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 194 changed lines since `377d9a8`. Layer 5 (§§5.1, 5.2), its ownership bullet, its Tau Ceti contract paragraph, the three added locators, the new theorem of `Suggested.lean` and the description were read against the pinned Mathlib and Tau Ceti and the cited sources; every finding of the previous review is repaired. One thing blocks: the exactness statement of §5.2 item 1, the only Layer 5 statement given in Lean, is already a theorem of the pinned Tau Ceti and is not cited (R01). There are two small corrections, one format note and one question, none blocking; nothing is left for a human to decide.

## R01 (P2) — §5.2 item 1, exactness of tensoring with a finite locally free sheaf, is already proved at the pinned Tau Ceti and is presented as work to do

An implementer who takes item 1 as a target proves a second copy of a library theorem, and the acceptance test for Layer 5 tests nothing new. The pin has `AlgebraicGeometry.Scheme.Modules.shortExact_map_tensorLeft` in `TauCeti/AlgebraicGeometry/VectorBundle/Dual/Basic.lean`: for `E : X.Modules` locally free of finite type and a short exact `S`, the complex `S.map (tensorLeft E)` is short exact. Its proof is the route item 1 suggests, and it establishes `PreservesLimits (tensorLeft E)` on the way. The text (line 809) says only that the item "extends `Scheme.Modules.preservesFiniteLimits_tensorLeft_free` from free sheaves", and the ownership list claims "exactness of tensoring with a finite locally free sheaf" for Layer 5.

The declaration `preservesFiniteLimits_tensorLeft_of_isFiniteLocallyFree` of `Suggested.lean` closes, on a copy of the file that also imports `TauCeti.AlgebraicGeometry.VectorBundle.Dual.Basic`, by three lines from pinned declarations: the instance `FiniteLocallyFreeSheaf.exactPairingObjDual ⟨E, hE⟩`, then `(tensorLeftAdjunction E (FiniteLocallyFreeSheaf.dual ⟨E, hE⟩).obj).rightAdjoint_preservesLimits`, then `inferInstance`; the elaboration then reports seven `sorry` warnings instead of eight.

The smallest change: in item 1 name `Scheme.Modules.shortExact_map_tensorLeft` as the statement at the pin, and say what, if anything, the item adds (the `PreservesFiniteLimits` form is a corollary by the adjunction already cited); add the declaration to the *Needs:* line and the contract paragraph; reword the ownership bullet so that exactness is cited, not owned; remove the sorried theorem from `Suggested.lean` and end the Layer 5 bullet of the module docstring at "are data", since nothing of the layer is then stated there. The third Check of §5.2 can stay as it is, citing the library theorem.

## C01 — §5.2 item 5 attributes an evaluation `dual (P~) ⊗ P~ → 𝒪` to the pairing whose evaluation has the factors in the other order

Mathlib's `ExactPairing X Y` has `evaluation : Y ⊗ X ⟶ 𝟙_ C` (`Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`). `FiniteLocallyFreeSheaf.exactPairingDualObj E` is an `ExactPairing (dual E).obj E.obj`, so its evaluation is `E ⊗ dual E → 𝒪`, the evaluation of the internal Hom; the evaluation `dual E ⊗ E → 𝒪` that item 5 composes with (line 839) is that of `FiniteLocallyFreeSheaf.exactPairingObjDual E`, which is the former preceded by the braiding. Either name `exactPairingObjDual` there, or write the composite with `P~` on the left; the identity asserted is true in both forms.

## C02 — "The vector-bundle category is not abelian" is stated for every scheme, and the Check shows it for `Spec k[t]`

On `Spec k` the category of finite locally free sheaves is that of finite-dimensional vector spaces, which is abelian, and on the empty scheme it is the zero category. The sentence in the opening of §5.2 (line 806) would read true as "need not be abelian (Checks)"; the closing sentence of the first Check is about `Spec k[t]` and could say so.

## N01 — The *Needs:* line of §5.2 lists a declaration no statement of the section uses

`QuasicoherentSheaf.nonempty_hasLeftDual_iff_isFiniteLocallyFree` (line 857) is used by no item of §5.2 since the dualizability paragraph left the section; only the second Check mentions a dual. Drop it from the line, or mark it as used by the Check only.

## Questions for the author

- In §5.1 (line 776), "On a scheme that is not affine, global sections are neither an equivalence nor strong monoidal": is this meant for every non-affine scheme? The Check on `ℙ¹_k` shows it for one scheme (`Γ(𝒪(1)) ⊗ Γ(𝒪(−1)) = 0` while `Γ(𝒪) = k`). I could not decide the monoidal half on a quasi-affine scheme such as `𝔸²_k ∖ {0}`, where the examples I computed (`𝒪_U/(x)`, `𝒪_U/(xy)`, the ideal sheaf of a point) all give an isomorphism. "need not be" would be safe.

## Previous findings

All of the previous review (at `fcb2591`):

- R01 (targets of §5.2 named without a statement): repaired. Item 1 states the exactness, item 4 the square "commutes up to a monoidal natural isomorphism whose components are identities of underlying sheaves", item 5 the compatibility with evaluation.
- R02 (four pinned objects not cited): repaired. `FinitelyPresentedSheaf.tildeEquiv`, `QuasicoherentSheaf.tildeEquivFunctorCompPullbackIso`, `FiniteLocallyFreeSheaf.toQuasicoherent` and `finiteProjectiveEquivDualIso` are named where used, on the *Needs:* lines and in the contract paragraph, each with what remains.
- C01 (locators): repaired; Stacks Lemmas 26.7.5 and 26.7.2 and Section 30.9 stand at the claims.
- C02 (direction of the tensorator): repaired; item 2 of §5.1 gives `affineEquiv X : QuasicoherentSheaf X ≌ ModuleCat Γ(X, ⊤)` and puts the associated-sheaf structure on its inverse.
- C03 (two unused aliases; docstring): repaired; the aliases are gone and the docstring has a Layer 5 bullet.
- C04 (overview stops at Layer 4): repaired, lines 52–54 and 101–104.
- N01 (instructions): repaired but for "Give it the composite…" in §5.1 item 2. N02 (antecedent of "Its §1.3"): repaired, line 64. N03 (untouched contracts for §1.3): untouched text, not examined again.

## Verified sound

### Adversarial table

| Statement | Instance | One side (computed) | Other side (computed) | Result |
| --- | --- | --- | --- | --- |
| §5.2 item 1, `tensorLeft E` preserves finite limits | probe on a copy of the Lean file | closes in three lines from `exactPairingObjDual`, `tensorLeftAdjunction` | pin: `shortExact_map_tensorLeft`, same content | true; already in the library (R01) |
| §5.2 item 1, negative control | `E = ℤ/2` on `Spec ℤ`, `2 : ℤ → ℤ` | tensored map is `0` on `ℤ/2 ≠ 0` | `ℤ/2` not locally free | hypothesis needed; third Check true |
| §5.1 item 1, comparisons of `tilde.functor` | `tilde_ε`, `tilde_η` at the pin | `ε = tildeSelf.inv`, `η = tildeSelf.hom` | README: `ε : 𝒪 → A~` inverse of `tildeSelf` | agree |
| §5.1 item 2, tensor comparison of `Γ` | `s ⊗ t`, `s ∈ Γ(F)`, `t ∈ Γ(G)` | transferred structure: unit, `μ⁻¹`, counit give `s ⊗ t` | sectionwise tensor map gives `s ⊗ t` | agree; bijective by `bijective_μ_sectionsFunctor` on affine `⊤` |
| §5.1 item 2, direction | `affineEquiv`, `affineEquiv_inverse` at the pin | `QuasicoherentSheaf X ≌ ModuleCat Γ(X, ⊤)`; inverse `tildeEquiv.functor ⋙ pullback X.isoSpec.hom` | README item 2 | agree |
| §5.1 item 3, `(m/s)⊗(n/t) ↦ (m⊗n)/(st)` | `A = ℤ`, `f = 2`, `(1/2)⊗(3/4)` | `3/8` | product in `ℤ[1/2]`: `3/8`; `(m⊗n)/s` would give `3/2` | agree |
| §5.1 item 4 | `tildeEquivFunctorCompPullbackIso` at the pin | `tildeEquiv.functor ⋙ pullback (Spec φ) ≅ extendScalars φ.hom ⋙ tildeEquiv.functor` | README: from `M~` pulled back to `(B ⊗_A M)~` | agree; `extendScalars` monoidal in Mathlib |
| §5.2 item 3, Noetherian case | `FinitelyPresentedSheaf.tildeEquiv`, `tildeFunctor_comp_inclusion` | `FGModuleCat R ≌ FinitelyPresentedSheaf (Spec R)` under `IsNoetherianRing R`; equality by `rfl` | README item 3 | agree |
| §5.2 item 4, identity components | `finiteProjectiveEquivFunctorMonoidal` | `μ`, `ε` are `isoMk` of those of `tilde.functor` | `ιOfLE_μ = 𝟙`, `ιOfLE_ε = 𝟙` | square commutes on the nose on underlying sheaves |
| §5.2 item 5, evaluation | `ExactPairing (dual E).obj E.obj` | evaluation `E ⊗ dual E → 𝟙` | README: `dual (P~) ⊗ P~ → 𝒪` | order is that of `exactPairingObjDual` (C01) |
| §5.2, "not abelian" | `Spec k`; `Spec k[t]` | f.d. vector spaces: abelian | `t : 𝒪 → 𝒪` mono, epi, not iso | true for `k[t]`, not for `k` (C02) |
| §5.1 Check, `ℙ¹_k` | `𝒪(−1)` | `Γ = 0` | sheaf nonzero | true |
| §5.2 Check, rank | `Spec k ⨿ Spec k`, ranks 1, 2 | module `k × k²` over `k × k` projective | rank `(1, 2)` not constant | true |

The changed sections cite no other roadmap; §5.2 needs §5.1 of this roadmap only.

### Counts

- Source locators checked against the text: 3 in the change. Stacks Schemes Lemma 26.7.2 (stacks-01I8 line 502) and Lemma 26.7.5 (stacks-01I8 line 614); Cohomology of Schemes Section 30.9, Tag 01XY, with Lemmas 30.9.1–30.9.2 (fetched, line 1082). EGNO Example 2.3.13 was read by the previous review and its sentence is unchanged. The seeded sample for Layers 1–4 lies in untouched text.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): all 26 Tau Ceti names of the two *Needs:* lines, each found with the type the text gives; Mathlib `AlgebraicGeometry.tildeEquiv`, `tilde.toOpen`, `Equivalence.inverseMonoidal`, `ιOfLE_μ`, `ιOfLE_ε`, `tensorLeftAdjunction`, `ExactPairing`, the `Monoidal` instance of `ModuleCat.extendScalars`. No monoidal structure on `tildeEquiv`, `affineEquiv`, `FiniteLocallyFreeSheaf.toQuasicoherent`, `toFinitelyPresented` or `FinitelyPresentedSheaf.tildeEquiv` at the pin: those targets are new.
- Record: Layers 1–4 and their ten numbered sections are unchanged; the head adds Layer 5 and changes two overview sentences and the L0A line.
- Cross-roadmap citations in the changed text: none.
- Automatic checks: dependency check, verbatim `depcheck: 52 roadmaps, 180 edges, 0 problem(s)`; section check, verbatim `sections: 0 finding(s) against 377d9a8eeb5f (CYCLE, UNRESOLVED and HELD block)`. The repository's fingerprint check reports 14 editorial and 1 strengthened, 0 unclassified.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicVectorBundles/Suggested.lean` gives eight `declaration uses sorry` warnings (lines 106, 125, 139, 157, 175, 213, 220, 230) and nothing else. The one-tactic probe was applied to the one added theorem (R01). Its elaborated type has both binders `E` and `hE`.
- Pull request text against the head: "All ten existing numbered sections and their Lean statements are unchanged" holds; the pins named are the manifest's; the list of §5.1 and §5.2 targets matches the head; the record file classifies `5.1` as strengthened and the rest as editorial, as described. No sentence is contradicted.
- Headlines of Layer 5: the monoidal equivalences are data and the docstring says so; the downstream-use check belongs to a full review and was not made.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, AdicSpacesPartIII (all on `main`); nothing shared. AdicSpacesPartIII cites `tildeMonoidal` as a library declaration and owns the analytic comparison only; QuasicoherentSheavesOnPrestacks and EnhancedDerivedSheaves treat derived `QCoh`, another object. No other open pull request changes this roadmap.

Source independence: changed passages only; 7 passages (§5.1 opening and items 1–3, §5.2 opening and items 3 and 5) compared with 3 sources (Stacks Schemes §26.7, Stacks Cohomology of Schemes §30.9, the docstrings of the pinned files named), none shared; largest share Stacks, 24 tags against 1 EGNO and 1 Hartshorne locator; contents compared for the added layer with Stacks Schemes §26.7: independent.

Research link: Layer 5 puts the examples `QCoh(X)`, `Coh(X)`, `VB(X)` of Etingof–Gelaki–Nikshych–Ostrik (2015), Example 2.3.13, on the library's carriers; Layer 3's determinant of an extension (Stacks Tags 0FJB–0FJE) feeds SchemeAndStackFoundations and KTheoryLowDegrees. Rests on the README's references and consumers section and on EGNO p. 29.

Scope: mainstream mathematics — the added layer states textbook facts: Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015, Example 2.3.13 (read by the previous review); Stacks Project, Schemes Lemmas 26.7.2 and 26.7.5 and Cohomology of Schemes Section 30.9 (read). The change is a repair a review asked for; no source is the pull request author's.

## Not verifiable

- Whether global sections fail to be strong monoidal on every non-affine scheme (the question above): no source is cited for it and the quasi-affine case was not decided.

Automatic checks set aside as false positives: the record file under `goals/fingerprint-changes/` is the one file changed outside the folder, and the repository's own rule requires it for a change of fingerprint; the name `FiniteLocallyFreeSheaf.finiteProjectiveEquivDualIso_naturality` in §5.2 is a Tau Ceti declaration (`VectorBundle/Affine/Dual.lean`), not a claim about this roadmap's Lean file.

## Source issues

- none

## For the human reviewers

- none
