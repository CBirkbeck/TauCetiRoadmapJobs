# Review of OcneanuRigidity (pull request #6725 at ccec213)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 52 changed lines since `bf9de10`. The one added section, 1.9 (duals in the relative centre), was checked in full: both mate formulas were typed by hand against the pinned conventions, the Turaev–Virelizier locator was read, and the pinned libraries and the other roadmaps were searched for the same statement. The mathematics is correct, but the section is stated only for a subcategory inclusion into a rigid category, narrower than the layer's own object Z(F) and than the pinned library's statement for the ordinary centre: one finding (P2). There are two small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — Section 1.9 is stated for a subcategory inclusion B → A with A rigid, while the layer's object, and the pinned carrier, is Z(F) for a monoidal functor F, where the same statement holds object by object

An implementer cannot write 1.9 as it stands without first choosing what "a monoidal subcategory stable under both dualities, with the evaluation and coevaluation maps inherited from A" is at the pin, and the two consumers already read it differently: GradedCentresAndHQFTComparison §0.2 takes "a monoidal inclusion", BraidedFusionAndModularData §5.2 (open) a full tensor subcategory, and the cited source's own subcategories include non-full ones (the one-object, one-morphism subcategory in its §4.2). Whatever is chosen, the result is then a lemma about inclusions in a layer whose every other section is about an arbitrary monoidal `F : C ⥤ D`.

How I know the general form is the right one. The pinned carrier is `CategoryTheory.Functor.RelativeCenter F` for any (lax) monoidal `F` (`TauCeti/CategoryTheory/Monoidal/Center/Relative/Basic.lean`). The pinned proof for the ordinary centre is already object by object and uses less than rigidity of the ambient category: `CategoryTheory.Center.hasRightDual (X : Center C) [HasRightDual X.1]` under `[LeftRigidCategory C]` (`TauCeti/CategoryTheory/Monoidal/Center/Rigid.lean`); its module docstring records that naturality and the tensor law need no dual but that of X, and that only invertibility uses duals of the objects braided against. The argument of 1.9 goes through verbatim for `F`: the dual of `F Y` is `F` of the dual of `Y` through `Functor.mapExactPairing`, which the Conventions of this README already name, and naturality of σ is applied to the images under `F` of the evaluation and coevaluation of `Y`. The general statement elaborates at the pin:

```lean
theorem probe_rightDual {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [RigidCategory C]
    {D : Type u₂} [Category.{v₂} D] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal]
    (X : F.RelativeCenter) [HasRightDual X.obj] :
    ∃ R : F.RelativeCenter, Nonempty (ExactPairing X R) ∧ R.obj = X.objᘁ := sorry
```

The smallest change: state 1.9 for a monoidal functor `F : C ⥤ D` with `C` rigid. An object (X, σ) of Z(F) whose underlying object has a right dual R in D has the right dual (R, mate of σ⁻¹) in Z(F), and one with a left dual L has the left dual with inverse half-braiding the mate of σ; in the two displayed composites write `F Y` for `Y`, and take the dual of `F Y` from `Functor.mapExactPairing`. If D is rigid, Z(F) is rigid. Then keep the present text as the special case: for `F` the inclusion of a subcategory stable under both dualities this is the statement of Turaev–Virelizier §4.2, and the sentence on the source says that the functor form is not stated there. The title, the id and both consumers' citations stay as they are.

## C01 — The needs line of 1.9 describes its inputs in words where the roadmap and the pin have names for them

"Tau Ceti's native relative centre, its tensor and faithful forgetful functor" and, in the first Check, "the native identity-inclusion equivalence" are §§1.1 and 1.2 of this README, realised at the pin by `CategoryTheory.Functor.RelativeCenter`, `Functor.RelativeCenter.forget` (with its `Faithful` and `Monoidal` instances) and `Functor.RelativeCenter.centerEquiv`. A reader of 1.9 alone cannot tell that these are the same objects as 1.1 and 1.2, and the first Check compares with "the ordinary centre" without saying where its duals come from: they are `CategoryTheory.Center.hasRightDual` and `CategoryTheory.Center.rigidCategory`, whose left duals are obtained from the braiding of the centre, not from the mate formula for L, so that half of the comparison has content. Naming §§1.1–1.2 and these declarations on the needs line (line 378) and in the Check (line 388) would settle it.

## C02 — Neither Check of 1.9 can tell the mate of σ⁻¹ from the mate of σ

The second Check uses the symmetric interchange of representations of C₂ against trivial representations, which is its own inverse, so the R-formula written with σ_Y in place of σ_Y⁻¹ gives the same lift; and that "the lifted evaluation and coevaluation are the ordinary pairings" holds by construction. The first Check states no value. One that could fail: in the centre of `Vec(C₃)` over ℂ, the object (δ_g, χ) with χ(h) = ω a primitive cube root of unity has dual (δ_{g⁻¹}, χ⁻¹); the half-braiding of R ⊗ X is then ω⁻¹·ω = 1, the unit's, and the evaluation is a morphism of the centre. With σ in place of σ⁻¹ the product is ω² ≠ 1 and the evaluation is not a morphism. For C₂ the same computation gives (−1)² = 1 and detects nothing.

## N01 — The list under References has no entry for the paper 1.9 cites

Turaev–Virelizier is cited in 1.9 by a link only (line 383). An entry with the others, giving the arXiv version and the published one (J. Pure Appl. Algebra 217 (2013), 1895–1941) with the locators §2.3 and §4.2, would let a reader find it the way every other source of the README is found.

## N02 — The two displayed composites of 1.9 are plain paragraphs

Lines 356 and 361 are display formulas outside code font; elsewhere the README sets such lines as code spans or indented blocks.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.9, half-braiding of R = Xᘁ | types of the three arrows with η : 𝟙 → X ⊗ R, ε : R ⊗ X → 𝟙, σ_Y : X ⊗ Y → Y ⊗ X | R⊗Y → R⊗Y⊗X⊗R (η on the right); Y⊗X → X⊗Y is σ_Y⁻¹; R⊗X → 𝟙 leaves Y⊗R | well typed; agrees with the pinned `HalfBraiding.rightDualβHom` formula | none |
| 1.9, inverse half-braiding of L = ᘁX | η : 𝟙 → L ⊗ X, ε : X ⊗ L → 𝟙 | Y⊗L → L⊗X⊗Y⊗L (η on the left); X⊗Y → Y⊗X is σ_Y; X⊗L → 𝟙 leaves L⊗Y | well typed; in a braided category it is c_{L,Y}⁻¹, L over Y | none |
| 1.9, convention | `Vec(C₃)`, X = (δ_g, χ), χ(h) = ω | correct mate: ω⁻¹·ω = 1; wrong mate: ω·ω = ω² ≠ 1; C₂: (−1)² = 1 | formula right; the Checks do not detect the wrong one | C02 |
| 1.9, naming of duals against the source | Turaev–Virelizier §2.3 | source's left dual has ev : ∨X ⊗ X → 1; Mathlib's `Xᘁ` (right dual) has ε : Xᘁ ⊗ X → 𝟙 | "opposite left/right names" is true | none |
| 1.9, rigidity statement against the source | Turaev–Virelizier §4.2, printed p. 12 | source: C rigid, D a monoidal subcategory stable under left and right dualities ⇒ Z(C;D) rigid, stated before (18) | locator and hypotheses agree | none |
| 1.9, generality | F = identity; F a general monoidal functor | pin: `Center.hasRightDual` per object under `LeftRigidCategory C`; probe statement for `F.RelativeCenter` elaborates | README narrower than the layer and the pin | R01 |
| 1.9, second Check | trivial representations inside representations of C₂ | subcategory closed under ⊗ and duals; interchange with the sign character is natural and monoidal | true; does not discriminate | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.9 | no other roadmap (Tau Ceti and Mathlib only) | n/a | n/a | the pinned declarations exist: `Functor.RelativeCenter`, `forget` faithful and monoidal, `centerEquiv`; see C01 |

- Source locators checked against the text: 3 (Turaev–Virelizier §2.3, §4.2 with printed p. 12, formula (18)); the seeded sample falls in the changed text only at 1.9.
- Library declarations opened at the pin: `Functor.RelativeHalfBraiding`, `Functor.RelativeCenter`, `RelativeCenter.forget` (`TauCeti/CategoryTheory/Monoidal/Center/Relative/Basic.lean`); `RelativeCenter.centerEquiv` (`.../Relative/Functoriality.lean`); `HalfBraiding.rightDualβHom`, `Center.hasRightDual`, `Center.rigidCategory` (`TauCeti/CategoryTheory/Monoidal/Center/Rigid.lean`). Mathlib has no dual on a centre.
- Cross-roadmap citations resolved: the two consumers of §1.9 (GradedCentresAndHQFTComparison §0.2 in this pull request; BraidedFusionAndModularData §5.2, open); no roadmap on main or open states duals in a relative centre.
- Record against the merge base: no layer or item removed, renumbered or retitled; 1.9 is appended after 1.8, before the layer's Examples; no old line changed; no list line added; no fingerprint changes.
- Automatic checks: all passed. Dependency check: `depcheck: 160 roadmaps, 836 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against bf9de10230f2`. No change outside the two roadmap folders of the pull request. `Suggested.lean` is unchanged and the targeted build passed; the probe statement of R01 elaborates with `sorry` the only warning.
- Pull request text: the description states that §1.9 is added to this roadmap and who consumes it; nothing it says of this folder is contradicted by the head.
- Downstream use: rigidity of Z(C; C_e) for GradedCentresAndHQFTComparison §0.2, 3 clauses: relative centre of the inclusion → `Functor.RelativeCenter` (1.1); duals with half-braidings → 1.9; pairings preserved by forgetting → 1.9, second paragraph.
- Filed text: none found.

Overlap check: read PivotalSpherical, PresentationsOfMonoidalCategories, BraidedFusionAndModularData; the dual of an object of the ordinary centre is the pinned library's (`Center.rigidCategory`, used by PivotalSpherical 11.1), duals in the relative centre are owned here alone; nothing shared.

Source independence: 4 passages compared with 2 sources (Turaev–Virelizier §§2.3, 4.2; the module docstring of the pinned `Center/Rigid.lean`), none shared beyond the displayed composite, which is a formula; changed passages only; arrangement not compared (no layer added, removed or reordered).

Research link: Ocneanu rigidity and its Davydov–Yetter form (Etingof–Nikshych–Ostrik 2005; Gainutdinov–Haferkamp–Schweigert 2023), from the README; the added 1.9 is the rigidity of relative centres that Turaev–Virelizier (2013) use for graded centres, from the source read.

Scope: mainstream mathematics — the added statement is in Turaev–Virelizier, J. Pure Appl. Algebra 217 (2013), 1895–1941 (venue from the Crossref record; text read on arXiv); the roadmap's headlines rest on Ann. of Math. 162 (2005) and Adv. Math. 414 (2023) as its reference list gives them; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The published version of Turaev–Virelizier was not read; §2.3, §4.2 and p. 12 were checked in arXiv:1208.5696v1, the version 1.9 cites.

## Source issues

- none

## For the human reviewers

- none
