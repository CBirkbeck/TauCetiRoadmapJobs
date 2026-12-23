# Review of SchemeAndStackFoundations (pull request #8221 at 2cd9baa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 46 changed lines since `e335bcb`. The restated `EtaleLocal.baseChange` (the second projection of any `IsPullback` square in `AlgSpace`) is true and equivalent to the removed wrapper form, and the closure instance §1.8 now asks for follows from `isAlgebraicSpace_pullback` and Tau Ceti's `IsAlgebraicSpace.of_iso`. Mathlib's full-subcategory instances then give the pullbacks of `AlgSpace`, and the old wrapper conclusion follows from the new theorem in one term; I checked all of this by elaborating at the pins. There are no findings. Accepted with two small corrections (which object property should carry the new instance, and, as untouched text, §1.4's missing record of what the pinned Tau Ceti already builds) and one format note, none blocking; nothing is left for a human to decide.

## C01 — §1.8 does not say which object property carries the closure instance, and the choice decides whether the library's `AlgSpace` gets pullbacks

The new sentence (README lines 3077–3081) asks for "an instance of Mathlib's `ObjectProperty.IsClosedUnderLimitsOfShape` for `WalkingCospan`" on "that subcategory". The roadmap's `Spaces.AlgSpace` is built on its own `Spaces.isAlgebraicSpace`, which is a plain `def`. The pinned Tau Ceti's `TauCeti.AlgebraicGeometry.Spaces.AlgSpace` (`AlgebraicSpace/Category.lean`) is built directly on `TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`. The two types are equal by `rfl`, but instance search does not unfold the `def`. Elaborated at the pins, an instance stated on `Spaces.isAlgebraicSpace` makes `HasPullbacks` resolve for the roadmap's `AlgSpace` and fail to resolve for Tau Ceti's. An implementer who follows the sentence literally could therefore write an instance that the library's category never uses. Naming the property would fix this, for example: "state this, for Tau Ceti's object property `TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`, as an instance of …".

## C02 — Untouched text: §1.4 (README lines 2983–2984) says the embedding of schemes, the terminal and initial objects and the equivalence with spaces over `h_S` are specified only in the README, but the pinned Tau Ceti has all of them

At the pin, `TauCeti/AlgebraicGeometry/AlgebraicSpace/Category.lean` declares `TauCeti.AlgebraicGeometry.Spaces.AlgSpace`, `AlgSpace.toPresheaf`, `AlgSpace.ofScheme` (with `Full` and `Faithful` instances), `AlgSpace.homFromSchemeEquiv`, `AlgSpace.specZIsTerminal` and `AlgSpace.emptyIsInitial` (with `HasTerminal` and `HasInitial` instances). `AlgebraicSpace/Over.lean` declares `AlgSpace.overEquiv`. So §1.4 is a completed item without the `*In Tau Ceti:*` line that names what realises it, and the sentence "are specified in this README only" is out of date. A separate pull request would add that line after §1.4's statement and drop the out-of-date clause, keeping the statement and its Checks. This pull request does not touch §1.4, so this does not block it.

## N01 — "no wrapper is named" (README line 3077) and "no wrapper is defined" (docstring of `EtaleLocal.baseChange`, `Suggested.lean` line 578) only make sense to a reader who knows the earlier text

A reader a year from now cannot tell which wrapper is meant. Either say what is meant ("use these directly, with no separate fibre-product construction") or drop the clause.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.8 `EtaleLocal.baseChange`, canonical square | `X = pullback f g` in `AlgSpace`, `snd = pullback.snd f g` (closure instance in scope) | `EtaleLocal.baseChange P (IsPullback.of_hasPullback f g) hf : EtaleLocal P (pullback.snd f g)` elaborates | old wrapper conclusion recovered | none |
| 1.8 `EtaleLocal.baseChange`, arbitrary square | `e : X ≅ F ×_H G`, `snd = e.hom ≫ pullback.snd` | square `(U, V, a, b, h)` for `pullback.snd` gives `(U, V, a ≫ e.inv, b, h)` for `snd`; atlas by Tau Ceti `EtaleAtlas.comp_iso` | equivalent forms, as the description says | none |
| 1.8 route, base change only | atlas `c : h_W → G`; `V' = V ×_H W`, `U' = U ×_V V'` | `h' = h ×_V V'` has `P` by base change; `U' → F ×_H W → F ×_H G` composite of base changes of `a` and `c`: étale surjective; `U' → V' → W` = `U' → W` | holds; the two locality classes are unused, as README says | none |
| 1.8, degenerate `g = 𝟙_H` | `X ≅ F`, `snd ≅ f` | conclusion = hypothesis up to the iso of row 2 | holds | none |
| 1.8, degenerate `F = h_∅` | initial algebraic space | `hf` forces `U = ∅` and `P(∅ → V)`; conclusion needs `P(∅ → V ×_H W)`, a base change of it | holds | none |
| 1.8, `P = ⊤` and `P = @Etale` with `f = 𝟙_H` | `X ≅ G` | `⊤`: needs only an atlas of `X` and étale chart of `G`, both exist; étale: `snd` iso, étale | holds | none |
| 1.8 closure instance on `isAlgebraicSpace` for `WalkingCospan` | any limit presentation of a cospan of algebraic spaces | proved in Lean from `isAlgebraicSpace_pullback`, `IsAlgebraicSpace.of_iso`, `diagramIsoCospan`, `HasLimit.isoOfNatIso` (no other input) | derivable | none |
| 1.8 "Mathlib's instances … give the pullbacks … and … creates them" | closure instance in scope | `HasPullbacks AlgSpace` and `CreatesLimitsOfShape WalkingCospan isAlgebraicSpace.ι` by `inferInstance` (Mathlib `hasLimitsOfShape_of_closedUnderLimits`, `createsLimitsOfShapeFullSubcategoryInclusion`) | true | none |
| 1.8, which property carries the instance | instance on `Spaces.isAlgebraicSpace`; target Tau Ceti `Spaces.AlgSpace` | the two `AlgSpace` types are equal by `rfl`; `HasPullbacks` found for the roadmap's, not for Tau Ceti's | readings differ in Lean only | C01 |
| 1.8, pullback in `AlgSpace` vs in presheaves | `sq : IsPullback fst snd f g` in `AlgSpace` | `sq.map isAlgebraicSpace.ι` is an `IsPullback` of presheaves (elaborated); agreement rests on Stacks 02X2 | both readings agree | none |
| 1.8 first Check (reworded) | Mathlib `pullback.snd f g` | the one-term derivation of row 1 | true | none |
| removed `AlgSpace.pullbackObj`, `AlgSpace.pullbackSnd` | pinned Tau Ceti; main; 466 open heads | no Tau Ceti declaration of these names or of an `AlgSpace` pullback API; cited only in this roadmap's own copies (old text) | no record lost, no citation broken | none |
| 1.4 record (untouched) | Tau Ceti `AlgebraicSpace/Category.lean`, `Over.lean` | `AlgSpace`, `toPresheaf`, `ofScheme`, terminal/initial, `overEquiv` all declared at the pin | README sentence out of date | C02 |

§1.8 cites no other roadmap: its *Needs:* line is §1.3, §1.6 and Mathlib declarations, so it gets no supplier-citation table.

- Source locators: the changed text's two, Stacks §65.7 and §67.22 (03MJ, 04RD), read at the tags: Lemma 65.7.3 (02X2) says that `F ×_H G` is an algebraic space and is the fibre product in the category of algebraic spaces because that category is a full subcategory of presheaves. Lemma 67.22.1 and Definition 67.22.2 match the definition of `EtaleLocal`, and Remark 67.22.4 (0AMM) is the base-change statement. The seeded sample (15 targets) lies wholly outside the changed and affected text.
- Library declarations opened at the pins: Mathlib `ObjectProperty.IsClosedUnderLimitsOfShape` and `limitsOfShape` (CategoryTheory/ObjectProperty/LimitsOfShape.lean), `hasLimitsOfShape_of_closedUnderLimits` and `createsLimitsOfShapeFullSubcategoryInclusion` (CategoryTheory/Limits/FullSubcategory.lean), `LimitPresentation` (Limits/Presentation.lean). Tau Ceti `IsAlgebraicSpace`, `IsAlgebraicSpace.of_iso` and `EtaleAtlas.comp_iso` (AlgebraicSpace/Basic.lean); `Spaces.AlgSpace` and its API (AlgebraicSpace/Category.lean); `AlgSpace.overEquiv` (AlgebraicSpace/Over.lean).
- Record: the README at `e335bcb` against the head: no layer, section, Check or heading removed or retitled. The two removed declarations named the fibre product that the head still specifies, now through Mathlib's `pullback`.
- Affected text: §§1.9, 1.9a, 1.10, 1.11 and later sections citing §1.8 use only fibre products and `EtaleLocal`, both still provided. On main, StackPointsAndResidualGerbes, ShimuraCompactifications, AbelianSchemesAndArithmeticModuli, AlgebraicModuliForArithmeticGeometry, ComplexComparisonPartII and LanglandsParameterStacks cite §1.8 or Layer 1, and none names a removed declaration.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 88 roadmaps, 384 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e335bcb5a91d (CYCLE, UNRESOLVED and HELD block)`. Supplier-gap check: no gap. No change outside the folder other than its own fingerprint record.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with 66 warnings, all `declaration uses sorry`. `#check @EtaleLocal.baseChange` gives `P`, the three classes, `{F G H X}`, `{f g fst snd}`, `IsPullback fst snd f g`, `EtaleLocal P f → EtaleLocal P snd`, as the README says; no binder lost.
- Fingerprints: §1.8 is recorded `strengthened`, and the check reads it so. That is right, since the section now also asks for the closure instance. No unit is recorded `editorial`.
- Downstream use: `EtaleLocal.baseChange` as §1.9a's base-change stability uses it, 6 clauses. `P` local on the source → Mathlib `MorphismProperty.IsLocalAtSource`. Local on the target → Mathlib `IsLocalAtTarget`. Stable under base change → Mathlib `IsStableUnderBaseChange`. Objects → §1.4 `Spaces.AlgSpace`. The pullback square → Mathlib `IsPullback`, which exists by §1.8's closure instance. `EtaleLocal` → §1.8 `Spaces.EtaleLocal`.
- Filed text: none found.

Overlap check: read StackPointsAndResidualGerbes, PurityForFlatCohomology and FunctorOfPoints on main, and EtaleCohomologyFoundations and PurityForFlatCohomology at their open heads. I also searched every roadmap on main and at the open heads for fibre products of algebraic spaces, a closure instance on algebraic spaces and the removed names. Only this roadmap owns them. StackPointsAndResidualGerbes and ShimuraCompactifications consume §1.8, and FunctorOfPoints puts algebraic spaces outside its scope. The open pull requests that change this roadmap merge cleanly with this one and leave §1.8 as main has it.

Source independence: changed passages only. I compared 5 passages (the restated base-change sentence, the fibre-product and closure paragraph, the first Check, the *Lean:* line, the theorem's docstring) with 1 source (Stacks, Lemma 65.7.3 and §67.22). Nothing is shared beyond standard terms ("full subcategory", "fibre product"). Largest share of the changed locators: Stacks, 2 of 2. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: §1.8 supplies fibre products and étale-local properties of algebraic spaces. Layer 1's Artin bootstrap and Keel–Mori targets (Keel–Mori via Conrad 2005 in the README's References) are built on them, and so are the moduli roadmaps on main that cite §1.8. This rests on the README's Summary and on Stacks, Lemma 65.7.3.

Scope: mainstream mathematics — the change corrects §1.8 and adds no target or source. §1.8 states Stacks Lemma 65.7.3 and §67.22, read at the tags. The roadmap's headlines include de Jong's alterations, Publ. Math. IHÉS 83 (1996) (venue read from the README's Numdam item id). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description says the Tau Ceti library declined the wrappers, citing a library commit. That commit is not at the pin and I did not open it. The roadmap's text does not depend on it.

## Source issues

- none

## For the human reviewers

- none
