# Review of CylinderModelStructures (pull request #4662 at dd5cfeb)
Folder: `TauCetiRoadmap/ModelCategoryTheory/CylinderModelStructures/`
**Verdict:** needs changes

**Summary.** Changes are needed: three findings, all P2. Two are mathematical: §3.3.3 restates, for an arbitrary locally presentable category and exact cylinder, an argument the source gives for simplicial sets, and two of its steps are not available there; and §1.3.4 (last clause) and §3.3.2 drop a cofibration hypothesis that the cited proofs use. The third is that the second headline theorem (final maps, §3.2.3) is statable at the pins and is neither stated in `Suggested.lean` nor named in its docstring. There are five small corrections and two format notes, none blocking, and three points for the human reviewers.

## R01 (P2) — §3.3.3 is stated for every right homotopical structure, but the argument it cites needs universal colimits and needs the generating maps `∂₁ : K ⟶ I K` to be right deformation retracts

An implementer of §3.3.3 is stuck at two steps, because the statement was taken from inside a proof written for simplicial sets (Nguyen, proof of Prop. 4.12) and restated under the standing data of the Conventions.

First, the argument considers the class of maps whose pullbacks along left fibrations are right anodyne and uses that this class is stable under pushouts and transfinite composition. That holds when pullback along a map preserves these colimits (a presheaf category), and nothing in the standing data (a locally presentable `C`) gives it. Second, the argument applies §3.3.2 to the maps `∂₁ : K ⟶ I K`, which requires them to be right deformation retracts. For `Δ[1] × −` they are, through the map `Δ[1] × Δ[1] ⟶ Δ[1]` given by the maximum; for a general exact cylinder they are not. Take simplicial sets, the monomorphisms, and the cylinder `J × −` of §1.1.4 with `J = ∂Δ[2]` and two distinct vertices as ends. A right deformation retraction of `∂₁ : ∗ ⟶ J` would be a map `h : J × J ⟶ J` restricting to the identity on `{0} × J` and to a constant on `{1} × J`; after geometric realization these two circles are freely homotopic in the torus, so the restrictions have the same degree, and the degrees are 1 and 0.

The smallest change: add the two hypotheses to §3.3.3, namely that the generating maps are right deformation retracts (rather than "maps `∂₁ : K ⟶ I K`"), and that pullback along a left fibration preserves pushouts and transfinite composites of cofibrations (for instance `C` is a presheaf category). Both hold in the simplicial case the statement comes from.

## R02 (P2) — "A right deformation retract is a right anodyne extension" (§1.3.4) and §3.3.2 omit the cofibration hypothesis their cited proofs use

As stated, §1.3.4 would make every right deformation retract a cofibration, since an anodyne class consists of cofibrations (§1.2.1), and the definition of §1.3.3 does not ask for that. The cited proof (Nguyen, Lemma 3.15) shows that `i` is a retract of `∂₁ ⊠ i`, and §1.2.1 puts `∂₁ ⊠ i` in the anodyne class only when `i` is a cofibration. In the same way the proof of Nguyen's Prop. 3.16, cited for §3.3.2, lifts against `∂₀ ⊠ j` for the pulled-back map `j`, which is left anodyne only when `j` is a cofibration. In Cisinski's setting (Lemma 2.4.32, Prop. 2.5.7) this is automatic: a split monomorphism of presheaves is a monomorphism, and so is a pullback of one. Under the standing data here it is not given, and §3.3.3 already adds "pullbacks of cofibrations along left fibrations are cofibrations" for exactly this reason.

The smallest change: in §1.3.4, "a right deformation retract that is a cofibration is a right anodyne extension"; in §3.3.2, add "when the pulled-back map is a cofibration". Part KanQuillen uses §3.3.2 for monomorphisms of simplicial sets, where both hold. If the hypothesis is in fact automatic from the standing data, a proof route saying why would do instead.

## R03 (P2) — The second headline theorem, the characterisation of final maps (§3.2.3), is statable at the pins, and `Suggested.lean` neither states it nor says why not

The Lean file is the acceptance test of the roadmap, and it tests only the existence theorem; its docstring says the file "is not exhaustive" and names no headline as not statable. The final-maps theorem needs no carrier beyond those the file already has. With two definitions with real bodies (the first is at most three lines, the second seven) it elaborates against the pinned Mathlib, inside the namespace `FunctorialCylinder` of the file:

```lean
def HomotopicOver {A X W : C} (x : X ⟶ A) (w : W ⟶ A) (f g : X ⟶ W) : Prop :=
  ∃ h : cyl.I.obj X ⟶ W, cyl.d₀.app X ≫ h = f ∧ cyl.d₁.app X ≫ h = g ∧ h ≫ w = cyl.σ.app X ≫ x
-- IsFinal An f: for all y : Y ⟶ A and right fibrations w : W ⟶ A, composition with f is
-- surjective and injective on maps over A modulo Relation.EqvGen (HomotopicOver _ w)
theorem isFinal_iff … (hexact : IsExact.{w} cyl L) (hAn : IsRightAnodyneClass.{w} cyl L An)
    {X Y : C} (f : X ⟶ Y) :
    cyl.IsFinal An f ↔ ∃ (Z : C) (i : X ⟶ Z) (p : Z ⟶ Y), An i ∧ R p ∧ i ≫ p = f := by sorry
```

(the elided hypotheses are those of `exists_modelCategory`). The smallest change: state it, or name it in the module docstring with the reason it is left out. The same relation would let the existence theorem state the weak equivalences as the README's headline does; at present it only asserts that anodyne extensions are among them.

## C01 — The class `R` and the hypothesis `hR` of `exists_modelCategory` occur nowhere in its conclusion

The theorem takes `R` with `hR : R = I₀.rlp` and then concludes nothing about `R`, so the hypothesis is dead. Either drop both, or add the clause they are there for: the trivial fibrations of the model structure are `R` (true, since they are the right class of the cofibrations).

## C02 — §2.2.4 lists Part AccessibleLimits §7.1.2 among its needs, but that statement is about functors between locally presentable categories and `C'` is an arbitrary model category

Part ModelCategories §2.1.1 defines a left Quillen functor as one preserving cofibrations and trivial cofibrations, with no adjoint, so the statement of §2.2.4 needs no adjoint functor theorem; and §7.1.2 would not supply one for a `C'` that is not locally presentable. Drop the item, or say that `F` has a right adjoint when `C'` is locally presentable.

## C03 — The supplier contracts list Part WeakFactorizationSystems §1.2.1 (the two-variable calculus), which no target uses

No `*Needs:*` line names it. Cite it at the target that uses it (if §1.1.4 or §1.2.3 is meant to go through it) or remove it from the contracts.

## C04 — The reference entry for Olschok says "Cited by locator only", and no locator is given

The comparison in "Scope and ownership" names no theorem. The paper is on arXiv (0901.1627), and the statement meant is its Theorem 3.16; give that number, and drop the phrase.

## C05 — "Downstream consumers" does not list §2.1.3 and §2.1.4, which Part KanQuillen cites

Part KanQuillen's supplier contract for this roadmap, at the head of its pull request, names §2.1.3 and §2.1.4 (and its §2.3 uses §2.1.3). Add them to the list.

## N01 — §2.2.2 and §3.1.2 carry no locator. If no source states them, say that they are proved here from the items in their `*Needs:*` lines.

## N02 — The Lean structure `FunctorialCylinder` omits the condition that `X ⊔ X ⟶ I X` is a cofibration, which the README's functorial cylinder includes (the theorem supplies it as `hcyl`). A clause in the docstring saying so would keep the two notions from being confused; the README names none of the six Lean declarations, so a reader cannot match them either.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, three operations | Sets, `I = − × {0,1}`, `i : ∅ ⟶ ∗` | `∂I ⊠ i`: pushout `{0,1}` to `{0,1}`, identity; `∂₁ ⊠ i`: `∗ ⟶ {0,1}` at 1 | agrees with Check | none |
| Conventions, cylinder | `I X = X`, `∂₀ = ∂₁ = 𝟙` on sets | `X ⊔ X ⟶ X` is 2-to-1 for `X ≠ ∅`, not injective | Check true | none |
| Conventions, direction | `Δ[1] ⊗ −`; `{1} ⊆ Δ[1]`, `{0} ⊆ Δ[1]` | `{1} = Λ[1,1]`, in range `0 < k ≤ 1`; `{0} = Λ[1,0]`, outside | agrees with Nguyen Lemma 4.3 | none |
| 1.1 (1.1.2, 1.1.4, 1.1.5) | empty index category; slice | presheaves on ∅: pullback of `∗ ⟶ J ⟵ ∗` is `∗ = ∅`; colimits of `Over A` created in `C` | sound | none |
| 1.2.1 / Lean `IsRightAnodyneClass` | `An = L`; sets example | `An = L`: three axioms reduce to exactness; Lean fields `le`, `exists_isSmall`, `end₁`, `boundary` match | sound | none |
| 1.2.3 and Layer 1 Check | sets, `M = {∅ ⟶ ∗}` | `Λ⁰ = {∗ ⟶ {0,1}}`; `∂I ⊠` of it: 4 points to 4, bijection; `rlp` = surjections and maps from ∅; `llp` = injections with source ≠ ∅, and `𝟙_∅` | Check true | none |
| 1.3.2 and Check | `Δ[0] ⟶ Δ[1]` | homotopy 0 to 1 is the identity edge; 1 to 0 would be an edge `1 → 0`, none | Check true | none |
| 1.3.4, clause 3 | proof of Nguyen 3.15 | retract of `∂₁ ⊠ i`; in `An` only if `i ∈ L`; statement forces `i ∈ An ⊆ L` | hypothesis missing | R02 |
| 1.4.1 | Mathlib `ReedyStructure` against EZ0–EZ3 | `lt₁`, `lt₂`, `nonempty_unique` give EZ1, EZ2; EZ0 follows (isomorphisms are identities); EZ3 added in the README | sound | none |
| 1.4.3 | `n = 0` | `X ∪ Sk₋₁ Y = X`; cells indexed by degree-0 sections outside `X` | sound | none |
| 2.1 (2.1.1–2.1.4) | all-cofibrations class | every `[X, W]` is a point (injective `W`, `∅ ⟶ X ∈ L`), all maps weak equivalences | Check true | none |
| 2.2.1 and Check | sets example | `[X, W]` a point unless `X ≠ ∅ = W`; `∅ ⟶ X`: `[X, ∅] = ∅`, `[∅, ∅] = ∗`; trivial cofibrations = `An` | Check true | none |
| 2.2.4 | arbitrary `C'` | proof uses 2.1.4 and two out of three only; no adjoint needed | sound | C02 |
| 2.2.5 | `Ω × −`, `J` generating | `∂_ε ⊠ i`, `∂I ⊠ j` trivial cofibrations of the given structure, so `An = l(r(J))`; same cofibrations and fibrant objects | sound | none |
| 3.1 (3.1.1, 3.1.2) | `u : A ⟶ B` | composition with `u` preserves cofibrations and anodyne maps; left Quillen by 2.2.4 | sound | N01 |
| 3.2.2, 3.2.3 and Check | sets example; all-cofibrations | final = injection with source ≠ ∅ then surjection = maps with source ≠ ∅, and `𝟙_∅`; all-cofibrations: every map | Checks true | none |
| 3.3.2 | proof of Nguyen 3.16 | lift against `∂₀ ⊠ j`; left anodyne only if pulled-back `j ∈ L` | hypothesis missing | R02 |
| 3.3.3 | `J = ∂Δ[2]` | `h : J × J ⟶ J` would have degrees 1 and 0 on homotopic circles; pushout-stability needs universal colimits | unsupported | R01 |
| Headline 1, Lean `exists_modelCategory` | elaborated; `simp`, `infer_instance`, `aesop` | none closes it; all binders present in the elaborated type; `R`, `hR` unused | sound, not padding | C01 |
| Headline 2 (final maps) | probe statement | elaborates with `sorry` only, two definitions | statable, absent | R03 |

- Downstream use: existence theorem (§2.2.1; Part KanQuillen §1.2.1), 6 clauses: locally presentable `C` → Mathlib `IsLocallyPresentable`; `(L, R)` generated by a small set → Mathlib `IsSmall`, `rlp`, `llp`, Part WeakFactorizationSystems §2.1.2; `∅ ⟶ X ∈ L` → hypothesis; exact cylinder → §1.1.1, Lean `IsExact`; right anodyne class → §1.2.1, Lean `IsRightAnodyneClass`; model structure, cofibrations, fibrant objects → Mathlib `ModelCategory`, `cofibrations`, `IsFibrant`, Part ModelCategories §4.2.3, §2.3.2.
- Downstream use: final maps (§3.2.3; Part KanQuillen §2.3), 4 clauses: slice cylinder and class → §1.1.5, §1.2.4; slice model structure → §3.1.1; final → §3.2.1; factorisation → §3.2.2, §2.1.3, §2.1.4. In Lean: absent (R03).
- Source locators checked against the text: the 26 citations of Nguyen in the layers and Conventions (arXiv v1, each statement number in them, and the printed page 6 of Thm 2.17), the 20 citations of Cisinski (author's PDF), Olschok Thm 3.16 and abstract (arXiv 0901.1627v2), Simpson Thm 9.9.7 (arXiv v1).
- Library declarations opened at the pin: `HomotopicalAlgebra.ReedyStructure` (`AlgebraicTopology/Reedy/Basic.lean`), `SimplexCategory.reedyStructure`, `ModelCategory.mk'`, `ModelCategory.over`, `IsLocallyPresentable`, `MorphismProperty.IsSmall`, `HasSmallObjectArgument`, `IsFibrant`, the three stability classes, `Adhesive/PushoutProduct.lean`, `Presentable/Comma.lean`, `Presentable/Presheaf.lean`; all present. No cylinder, anodyne class or Eilenberg–Zilber category in the pinned Mathlib or Tau Ceti beyond simplicial sets.
- Cross-roadmap citations resolved in the stacked branch: Part AccessibleLimits §7.1.2; Part WeakFactorizationSystems §1.1.1, §1.1.3, §1.2.1, §2.1.2; Part ModelCategories §2.1.1, §2.3.2, §3.3.2, §4.1.1, §4.2.3; each exists and says what is cited, except as in C02 and C03.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning; `#check @name` on all six declarations, each type compared with the README; nothing lost. One `import Mathlib`, no `set_option`, no sorried data.
- Dependency check: no UPWARD line. Its output: `CYCLE through open pull requests: CylinderModelStructures (#4662) cites ModelCategories; EnrichedLocalization (#2269) cites ModelCategoryTheory`; `CYCLE through open pull requests: CylinderModelStructures (#4662) cites WeakFactorizationSystems; WeakFactorizationSystems (#4659) cites ModelCategoryTheory`; `depcheck: 50 roadmaps, 217 edges, 2 problem(s)`. Both set aside (below).
- The pull request's text: title and prose agree with the head (a new roadmap; one other file touched, the family index, three added lines); the three suppliers named are the three cited.
- Changes outside the folder: only `TauCetiRoadmap/ModelCategoryTheory/README.md`, the family index.

Overlap check: read KanQuillen, BousfieldLocalization, ModelCategories, SimplicialCategories, GeneralizedCohomology, StableHomotopyKTheory, and ReedyCategories; nothing shared. KanQuillen consumes this roadmap and owns the simplicial instance; ReedyCategories excludes Eilenberg–Zilber categories by name, so §1.4 here is their only owner; ModelCategories owns Smith's theorem and uniqueness, cited here.

Source independence: 12 passages compared with 2 sources (Nguyen, Cisinski), none shared beyond what the mathematics forces; largest share Nguyen, 26 of 46 locators; contents compared with Nguyen §§2–4: Layer 1 draws on its §2 and §3 and on Cisinski §1.3, Layers 2 and 3 are in the order the `*Needs:*` lines force (§3.1.1 needs §2.2.1): independent.

Research link: The headline is the existence theorem of Nguyen (2019, Thm 2.17), a directed form of Cisinski's (2019, Thm 2.4.19) and Olschok's (2011, Thm 3.16); Nguyen uses it for the covariant, contravariant and (co)Cartesian model structures. Rests on the README's sources, which I read; Part KanQuillen consumes it.

## Not verifiable

- Nguyen's Lemma 4.3 is proved there by reference to Cisinski's Lemma 3.1.3 and to Lurie; I checked the statement at Lemma 4.3 and did not open the references.

Automatic checks set aside as false positives: the two cycle lines of the dependency check. Each arises because the family name `ModelCategoryTheory`, which appears in the heading "From TauCetiRoadmap.ModelCategoryTheory, Part AccessibleLimits" and is the folder every pull request of the series carries, was read as a roadmap that contains this one; the citations are of earlier Parts and close no circle. The six "dropped binder" leads on the Lean declarations are also set aside: the elaborated types carry every binder the statements use.

## Source issues

- **Gap** in Nguyen at Lemma 3.15, p. 17: the source says the displayed pushout map is right anodyne for any right deformation retract; it should be assumed that the retract is in the left class; affects a stated result.
- **Gap** in Nguyen at Prop. 3.16, p. 17: the source says the map lifted against is left anodyne; it should be assumed that the pulled-back map is in the left class; affects a stated result.
- **Misprint** in Nguyen at Def. 2.7, p. 4: the source says, in the third condition, the end operation with index `j` applied to `j`; it should be the operation with index `i = 0, 1`; affects nothing.
- **Misprint** in Nguyen at Def. 2.11, p. 5: the source says the three axioms for the left class in terms of the right class; it should be the left class throughout, as the heading says; affects nothing.
- **Misprint** in Nguyen at Thm 2.20, p. 7: the source says the domains of `I` and `Λ` are cofibrant; it should be the domains of `S` and `Λ`; affects nothing.
- **Misprint** in Nguyen at Lemma 2.22, proof, p. 8: the source says the end conditions of the second homotopy in terms of the first; it should be in terms of the second, `k`; affects nothing.
- **Misprint** in Nguyen at Lemma 3.8, proof, p. 16: the source says a trivial cofibration with fibrant domain; it should be fibrant codomain, as Lemma 2.31 requires; affects nothing.

## For the human reviewers

- **Scope.** The source with the largest share of the locators (Nguyen, 26 of 46) is cited in its arXiv version 1 only, a preprint described there as part of a doctoral thesis; the README gives no journal reference. Cisinski and Olschok are refereed.
- **Licence.** The copy of Cisinski's book linked in the References (the author's page) states on its cover that it is free for personal use and not for use in derivative works. I found no passage of it reproduced in the roadmap.
- **Order.** Pull request #2269 carries folders named `ModelCategories` and `KanQuillen` in the same family; this pull request's description says the series is to supersede it. Which of the two merges is a decision outside this review.
