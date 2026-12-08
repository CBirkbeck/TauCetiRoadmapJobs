# Review of CylinderModelStructures (pull request #4662 at a2ea982)
Folder: `TauCetiRoadmap/ModelCategoryTheory/CylinderModelStructures/`
**Verdict:** needs changes

**Summary.** Changes are still needed: the folder is identical to the one the previous review read (`dd5cfeb`), so its three findings, all P2, stand unrepaired. Two are mathematical: §3.3.3 states for every right homotopical structure an argument that needs universal colimits and needs the generating maps `∂₁ : K ⟶ I K` to be right deformation retracts; and §1.3.4 (last clause) and §3.3.2 omit a cofibration hypothesis that the cited proofs use. The third is that the final-maps headline (§3.2.3) is statable at the pins and absent from `Suggested.lean`. Five small corrections and two format notes are carried as well, none blocking; three points remain for the human reviewers.

## R01 (P2) — §3.3.3 is stated for every right homotopical structure, but the argument it cites needs universal colimits and needs the generating maps `∂₁ : K ⟶ I K` to be right deformation retracts

An implementer of §3.3.3 (lines 324–327) is stuck at two steps, because the statement is taken from inside a proof written for simplicial sets (Nguyen, proof of Prop. 4.12, pp. 19–20) and restated under the standing data of the Conventions.

First, that proof takes the class of maps all of whose pullbacks along left fibrations are right anodyne and uses that it is stable under pushouts and transfinite composition "since this is true for right anodyne extensions". That inference needs pullback along a map to preserve these colimits (true in a presheaf category); a locally presentable `C` does not give it. Second, the proof observes that `{1} × K ⟶ Δ[1] × K` is a right deformation retract and then applies Prop. 3.16 (§3.3.2 here). For a general exact cylinder `∂₁ : K ⟶ I K` is not one. Take simplicial sets, the monomorphisms and the cylinder `J × −` of §1.1.4 with `J = ∂Δ[2]` and two distinct vertices as ends. A right deformation retraction of `∂₁ : ∗ ⟶ J` would be a map `h : J × J ⟶ J` restricting to the identity on `{0} × J` and to a constant on `{1} × J`; these two circles are freely homotopic in the realization of `J × J`, a torus, so the two restrictions have the same degree, and the degrees are 1 and 0.

The smallest change: add the two hypotheses to §3.3.3, namely that the generating maps `∂₁ : K ⟶ I K` are right deformation retracts, and that pullback along a left fibration preserves pushouts and transfinite composites of cofibrations (for instance `C` is a presheaf category). Both hold in the simplicial case the statement comes from.

## R02 (P2) — "A right deformation retract is a right anodyne extension" (§1.3.4) and §3.3.2 omit the cofibration hypothesis their cited proofs use

As stated (lines 146–148), §1.3.4 makes every right deformation retract a cofibration, since an anodyne class consists of cofibrations (§1.2.1), and the definition of §1.3.3 does not ask for that. The cited proof (Nguyen, Lemma 3.15, p. 17) exhibits `i` as a retract of `∂₁ ⊠ i`, and §1.2.1 puts `∂₁ ⊠ i` in the anodyne class only when `i` is a cofibration. Likewise the proof of Nguyen's Prop. 3.16, cited for §3.3.2 (lines 319–320), lifts against `∂₀ ⊠ j` for the pulled-back map `j` "since the left vertical map is left anodyne", which holds only when `j` is a cofibration.

How much the clause claims can be seen on the cylinder `I X = X ⊔ X`, with the two inclusions as ends and the fold map as `σ`. It is exact for every standing `(L, R)`: `∂I ⊠ j` is an isomorphism and `∂_ε ⊠ j` is `j ⊔ 𝟙` or `𝟙 ⊔ j`. For it, every split monomorphism `i` with retraction `r` is a right deformation retract, through `h = (𝟙, r ≫ i)`, because `I(i) ≫ h = (i, i ≫ r ≫ i) = (i, i) = σ ≫ i`. So §1.3.4 asserts in particular that every split monomorphism of `C` is in `L`. That is automatic in Cisinski's setting (monomorphisms of presheaves) and is nowhere in the standing data here; I found no instance where it fails (it holds for sets with the injections), so this is a missing hypothesis or a missing proof, not a refuted statement. §3.3.3 already adds "pullbacks of cofibrations along left fibrations are cofibrations" for the same reason.

The smallest change: in §1.3.4, "a right deformation retract that is a cofibration is a right anodyne extension"; in §3.3.2, add "when the pulled-back map is a cofibration". Part KanQuillen uses §3.3.2 for monomorphisms of simplicial sets, where both hold. If the hypothesis does follow from the standing data, a proof route saying why would do instead.

## R03 (P2) — The second headline theorem, the characterisation of final maps (§3.2.3), is statable at the pins, and `Suggested.lean` neither states it nor says why not

The Lean file is the roadmap's acceptance test and it tests only the existence theorem; its docstring (lines 8–10) says the file "is not exhaustive" and names no headline as not statable. The final-maps theorem needs no carrier beyond those the file has. I elaborated the following again at this head, inside the namespace `FunctorialCylinder` of a scratch copy; `sorry` is the only warning.

```lean
def HomotopicOver {A X W : C} (x : X ⟶ A) (w : W ⟶ A) (f g : X ⟶ W) : Prop :=
  ∃ h : cyl.I.obj X ⟶ W, cyl.d₀.app X ≫ h = f ∧ cyl.d₁.app X ≫ h = g ∧ h ≫ w = cyl.σ.app X ≫ x
-- IsFinal An f: for all y : Y ⟶ A and w : W ⟶ A in An.rlp, composition with f is surjective
-- and injective on maps over A modulo Relation.EqvGen (HomotopicOver _ w)   (nine lines)
theorem isFinal_iff … (hexact : IsExact.{w} cyl L) (hAn : IsRightAnodyneClass.{w} cyl L An)
    {X Y : C} (f : X ⟶ Y) :
    cyl.IsFinal An f ↔ ∃ (Z : C) (i : X ⟶ Z) (p : Z ⟶ Y), An i ∧ R p ∧ i ≫ p = f := by sorry
```

(the elided hypotheses are those of `exists_modelCategory`). The smallest change: state it, or name it in the module docstring with the reason it is left out. The same relation would let the existence theorem state the weak equivalences as the README's first headline does; at present it only asserts that anodyne extensions are among them.

## C01 — The class `R` and the hypothesis `hR` of `exists_modelCategory` occur nowhere in its conclusion

The theorem (line 78 of `Suggested.lean`) takes `R` with `hR : R = I₀.rlp` and concludes nothing about `R`. Either drop both, or add the clause they are there for: the trivial fibrations of the model structure are `R`.

## C02 — §2.2.4 lists Part AccessibleLimits §7.1.2 among its needs, but that statement is about functors between locally presentable categories and `C'` is an arbitrary model category

Part ModelCategories §2.1.1 defines a left Quillen functor as one preserving cofibrations and trivial cofibrations, with no adjoint, so §2.2.4 (line 253) needs no adjoint functor theorem, and §7.1.2 would not supply one for a `C'` that is not locally presentable. Drop the item, or say that `F` has a right adjoint when `C'` is locally presentable.

## C03 — The supplier contracts list Part WeakFactorizationSystems §1.2.1 (the two-variable calculus), which no target uses

No `*Needs:*` line names it (the four that cite that Part name §1.1.1, §1.1.3 and §2.1.2). Cite it at the target that uses it, or remove it from the contracts (line 381).

## C04 — The reference entry for Olschok says "Cited by locator only", and no locator is given

The comparison in "Scope and ownership" (line 353) names no theorem. Give the theorem number meant (the previous round identified Theorem 3.16 of arXiv:0901.1627; I did not reopen the paper this round) and drop the phrase.

## C05 — "Downstream consumers" does not list §1.1.3, §2.1.3 and §2.1.4, which Part KanQuillen cites

Part KanQuillen's supplier contract for this roadmap, at the head of its pull request, names §1.1.3, §2.1.3 and §2.1.4, and its §2.3 lists §2.1.3 among its needs. Add them to the list (line 343).

## N01 — §2.2.2 and §3.1.2 carry no locator. If no source states them, say that they are proved here from the items in their `*Needs:*` lines.

## N02 — The Lean structure `FunctorialCylinder` omits the condition that `X ⊔ X ⟶ I X` is a cofibration, which the README's functorial cylinder includes (the theorem supplies it as `hcyl`). A clause in the docstring saying so would keep the two notions apart; the README names none of the six Lean declarations, so a reader cannot match them either.

## Previous findings

- R01 — not repaired: "if the right anodyne class is generated … by maps `∂₁ : K ⟶ I K`, and pullbacks of cofibrations along left fibrations are cofibrations, then every left fibration is proper" (§3.3.3, unchanged).
- R02 — not repaired: "a right deformation retract is a right anodyne extension" (§1.3.4) and "the pullback of a right deformation retract along a left fibration is a right deformation retract" (§3.3.2), both unchanged.
- R03 — not repaired: `Suggested.lean` still states only `exists_modelCategory`; its docstring still says "this file is not the roadmap and is not exhaustive" and names no headline as not statable.

The previous small corrections C01–C05 and format notes N01, N02 are unchanged at this head and are written again above (C05 now also names §1.1.3).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.3.4, last clause | cylinder `X ⊔ X`; sets with injections; proof of Nguyen 3.15 | split mono `i`: `h = (𝟙, r ≫ i)`, `I(i) ≫ h = (i, i) = σ ≫ i`; proof: retract of `∂₁ ⊠ i`, in `An` only if `i ∈ L` | hypothesis missing | R02 |
| 3.3.2 | proof of Nguyen 3.16 | lift against `∂₀ ⊠ j`; left anodyne only if pulled-back `j ∈ L` | hypothesis missing | R02 |
| 3.3.3 | `J = ∂Δ[2]`; proof of Nguyen 4.12 | `h : J × J ⟶ J` would have degrees 1 and 0 on homotopic circles; saturation of the pullback class uses universal colimits | unsupported | R01 |
| Headline 2 (final maps, §3.2.3) | scratch statement, two definitions | elaborates, `sorry` the only warning | statable, absent | R03 |
| Headline 1, Lean `exists_modelCategory` | elaborated; `first \| simp \| infer_instance \| aesop` | not closed (goal left open after `subst`); `R`, `hR` absent from the conclusion | sound, not padding | C01 |

The rows for the untouched statements stand as in the previous review, of `dd5cfeb`.

- Change since `dd5cfeb`: 0 lines in the folder; the branch was moved onto a new head of the stack, whose Part AccessibleLimits changed. Against its base the pull request still changes only this folder and three lines of the family index.
- Source locators checked against the text this round: 3 (Nguyen, arXiv v1: Lemma 3.15 and Prop. 3.16, printed p. 17, `Nguyen line 595`–`642`; Prop. 4.12, pp. 19–20, `Nguyen line 708`–`733`).
- Cross-roadmap citations resolved at this head of the stack: Part AccessibleLimits §7.1.2 (still present with the cited statement after that Part's revision); Part WeakFactorizationSystems §1.1.1, §1.1.3, §1.2.1, §2.1.2; Part ModelCategories §2.1.1, §2.3.2, §3.3.2, §4.1.1, §4.2.3. Part KanQuillen's citations of this roadmap all name targets that exist here.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning; the elaborated types of the six declarations carry every binder their statements use.
- Dependency check: no UPWARD line. Its output: `CYCLE through open pull requests: CylinderModelStructures (#4662) cites ModelCategories; EnrichedLocalization (#2269) cites ModelCategoryTheory`; `CYCLE through open pull requests: CylinderModelStructures (#4662) cites WeakFactorizationSystems; WeakFactorizationSystems (#4659) cites ModelCategoryTheory`; `depcheck: 47 roadmaps, 199 edges, 2 problem(s)`. Both set aside (below).
- The pull request's text: title and prose still agree with the head (a new roadmap; one other file touched, the family index; the three suppliers named are the three cited).

Overlap check: read KanQuillen, BousfieldLocalization, ModelCategories, SimplicialCategories, GeneralizedCohomology, StableHomotopyKTheory; nothing shared. KanQuillen consumes this roadmap and owns the simplicial instance; ModelCategories owns Smith's theorem and uniqueness, cited here. (As in the previous review; the folder and the overlap lists are unchanged.)

Source independence: changed passages only: none changed, so no new passage to compare; as the previous review has it, 12 passages compared with 2 sources (Nguyen, Cisinski), none shared beyond what the mathematics forces; largest share Nguyen, 26 of 46 locators; contents compared with Nguyen §§2–4: independent.

Research link: The headline is the existence theorem of Nguyen (2019, Thm 2.17), a directed form of Cisinski's (2019, Thm 2.4.19) and Olschok's (2011, Thm 3.16); Nguyen uses it for the covariant, contravariant and (co)Cartesian model structures. Rests on the README's sources; Part KanQuillen consumes it.

## Not verifiable

- Whether the clause of §1.3.4 can fail under the standing data: I found no weak factorization system with all objects cofibrant and a split monomorphism outside the left class, and no proof that there is none.
- Nguyen's Lemma 4.3 is proved there by reference to Cisinski and Lurie; not reopened this round.
- The five misprints in Nguyen listed in the previous report were not reopened this round; they stand as recorded there.

Automatic checks set aside as false positives: the two cycle lines of the dependency check. Each arises because the family name `ModelCategoryTheory`, which appears in the supplier-contract headings and is the folder every pull request of the series carries, is read as a roadmap containing this one; the citations are of earlier Parts of a linear stack and close no circle. The six "dropped binder" leads on the Lean declarations are also set aside: the elaborated types carry every binder the statements use.

## Source issues

- **Gap** in Nguyen at Lemma 3.15, p. 17: the source says the pushout map of which a right deformation retract is a retract is right anodyne; it should be assumed that the retract is in the left class; affects a stated result.
- **Gap** in Nguyen at Prop. 3.16, p. 17: the source says the map lifted against is left anodyne; it should be assumed that the pulled-back map is in the left class; affects a stated result.

## For the human reviewers

- **Scope.** The source with the largest share of the locators (Nguyen, 26 of 46) is cited in its arXiv version 1 only, a preprint; the README gives no journal reference. Cisinski and Olschok are refereed.
- **Licence.** The copy of Cisinski's book linked in the References (the author's page) is stated there to be free for personal use and not for derivative works. No passage of it was found reproduced in the roadmap.
- **Order.** Pull request #2269 carries folders named `ModelCategories` and `KanQuillen` in the same family; this pull request's description says the series is to supersede it. Which of the two merges is a decision outside this review.
