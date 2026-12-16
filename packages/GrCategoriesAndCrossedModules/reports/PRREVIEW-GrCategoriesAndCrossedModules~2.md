# Review of GrCategoriesAndCrossedModules (pull request #6630 at dacf480)

**Verdict:** needs changes

**Summary.** Changes are needed. The mathematics of the layers checks out by computation (the action, the pentagon and tensorator equations, the crossed-module tensor), but the folder has no `Suggested.lean` although its headline theorems can be written at the pins, the comparison with Mathlib's group cohomology cannot be written in the universe generality the Conventions promise, Layer 0 and §1.1 plan again what the pinned Tau Ceti and CohomologyOfGroups §6.1 already have, and one Check of §1.1 is false. There are five findings, four small corrections and two format notes; nothing is left for a human to decide.

## R01 (P2) — The folder has no `Suggested.lean`, although the roadmap's headline theorems are statable at the pins.

The Lean file is the roadmap's acceptance test; without it nothing fixes what "the classification" or "the monoidal quotient groupoid" must mean formally, and a file is expected even when it can state nothing (its docstring then says why). Here two headlines can be written today. A probe file importing `Mathlib.CategoryTheory.Monoidal.Skeleton`, `Mathlib.CategoryTheory.Groupoid` and `TauCeti.Algebra.Group.CrossedModule.QuotientCategory` elaborated, with `sorry` the only warning, for:

```lean
class IsGrCategory (C : Type u) [Groupoid.{v} C] [MonoidalCategory C] : Prop where
  exists_inv (X : C) : ∃ Y : C, Nonempty (X ⊗ Y ≅ 𝟙_ C) ∧ Nonempty (Y ⊗ X ≅ 𝟙_ C)

theorem isEquivalence_of_bijective [IsGrCategory C] [IsGrCategory D] (F : C ⥤ D) [F.Monoidal]
    (h₀ : Function.Bijective (Skeleton.monoidHom F))
    (h₁ : Function.Bijective (fun a : 𝟙_ C ⟶ 𝟙_ C => F.map a)) : F.IsEquivalence := sorry

theorem exists_monoidal (M : TauCeti.CrossedModule T H) :
    ∃ _ : MonoidalCategory M.QuotientCategory,
      (∀ X Y, (objEquiv M).symm (X ⊗ Y) = (objEquiv M).symm X * (objEquiv M).symm Y) ∧
      ∀ {X X' Y Y'} (f : X ⟶ X') (g : Y ⟶ Y'),
        label (f ⊗ₘ g) = label f * M.act ((objEquiv M).symm X) (label g) := sorry
```

(the equivalence criterion of §1.2 in intrinsic form, and the tensor of §2.1). Add `TauCetiRoadmap/GrCategoriesAndCrossedModules/Suggested.lean` with the headlines that are statable (these two, or the author's preferred forms), and name in its module docstring those that are not, with the carrier each lacks (for Sính's classification: the cocycle model category of §1.1).

## R02 (P2) — The comparison of §1.1 with `groupCohomology` over `Rep ℤ G` cannot be written when G and A live in independent universes.

The Conventions say "Object and Hom universes are independent", so the component group of §0.2 lies in the object universe and A = Aut(𝟙) in the morphism universe; §1.1 then compares cocycles with "native `groupCohomology` using coefficients `Rep ℤ G`". At the pin, `groupCohomology` is declared with `{k G : Type u}` and `A : Rep.{u} k G` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`), so with `k = ℤ` it forces both G and A into `Type 0`. A probe confirms it: `example (G : Type u) [Group G] (A : Rep.{v} ℤ G) : ModuleCat ℤ := groupCohomology A 3` fails with "`Rep.{v, 0, u} ℤ G` … expected `Rep.{0, 0, 0} ℤ ?G`"; the same line with `G : Type` and `Rep.{0}` elaborates. So the class `[α] ∈ H³(G,A)` of §§1.3 and 2.2 has no native carrier for a general Gr-category. State in §1.1 how the class is carried: for instance coefficients `ULift ℤ` with G and A lifted to a common universe, the lift named as part of the comparison, or the cohomology of the normalized cochain complex itself with the native comparison stated only where the universes agree.

## R03 (P2) — Layer 0 plans as new several objects the pinned Tau Ceti and Mathlib already have, and the supplier contracts do not list them.

A new roadmap cites what the library has; as written an implementer would build these a second time. At the pin: `TauCeti.scalar_comm` and the instance `TauCeti.commGroupAutTensorUnit : CommGroup (Aut (𝟙_ C))` in `TauCeti/CategoryTheory/Monoidal/Scalar.lean` are exactly "A=Aut(𝟙) … proving commutativity by the unit/interchange argument" of §0.2, and that file already writes the two scalar actions `(λ_ Y).inv ≫ a ▷ Y ≫ (λ_ Y).hom` and `(ρ_ Y).inv ≫ Y ◁ a ≫ (ρ_ Y).hom`; `CategoryTheory.MonoidalCategory.tensorRightEquivalenceOfIso` in `TauCeti/CategoryTheory/Monoidal/InvertibleObject.lean` is the right-hand tensoring equivalence of §0.1 from the same two isomorphisms `X⊗Y≅𝟙`, `Y⊗X≅𝟙`; `TauCeti/CategoryTheory/Monoidal/Core.lean` gives the monoidal structure on the groupoid of isomorphisms that §0.1's restriction needs; Mathlib's `Skeleton C` monoid, `Skeleton.monoidHom` and `Skeleton.mulEquiv` (`Mathlib/CategoryTheory/Monoidal/Skeleton.lean`) are the monoid of object classes and its functoriality in §0.2, and `TauCeti.PicardGroupoid.pi0` already turns it into a group in the symmetric case. The sentence in the Mathlib contract, "These foundations do not by themselves supply the invariant action…", is true of the action but hides the rest. List these declarations under the Tau Ceti and Mathlib contracts and reduce the corresponding sentences of §§0.1–0.2 to what is new: the left-hand tensoring equivalence, the group inverse on `Skeleton C` without a braiding, the bijectivity of L_X, the action and its laws.

## R04 (P2) — The normalized-cochain comparison that §1.1 says "is constructed here" is owned by CohomologyOfGroups §6.1 on main.

Two roadmaps would own one object. CohomologyOfGroups §6.1 ("Normalized cochains and the extension filtration") defines the normalized cochains `C̄ⁿ(G, M)` as those vanishing when some argument is 1 and proves that they form a subcomplex of the inhomogeneous cochains whose inclusion is a quasi-isomorphism, natural in M. That is the comparison §§1.1, 1.3 and 2.2 need to pass from a normalized 3-cocycle to a class in H³. CohomologyOfGroups is on main and earlier in the merge order. Replace "The normalized-cochain comparison is constructed here" in the needs line of §1.1 by a citation of CohomologyOfGroups §6.1, add it to the supplier contracts, and keep here only what is special to degree 3 (the displayed cocycle and coboundary formulas as the low-degree reading of that complex).

## R05 (P2) — The last Check of §1.1 is false: the interchange law holds with or without the G-action in the tensor formula.

The Check reads "Forgetting the G-action in the tensor formula changes the interchange law for a nontrivial action." With the stated tensor, `(a⊗b)∘(a′⊗b′) = (a+g·b)+(a′+g·b′) = (a+a′)+g·(b+b′) = (a∘a′)⊗(b∘b′)`. With the action forgotten, both sides are `a+a′+b+b′`. Interchange holds in both cases, so it cannot detect the wrong formula; an implementer who relies on this Check would accept the trivial-action tensor. What does separate the two: with the action forgotten, the invariant action of §0.2 computed in the model is trivial (from `id_g⊗a = a′⊗id_g` one gets a′ = a instead of a′ = g·a), and the pentagon becomes the cocycle equation for the trivial action, which a cocycle for a nontrivial action need not satisfy. Replace the sentence by one of these.

## C01 — §0.1 attributes to EGNO Definitions 2.11.1 and 2.11.4 a definition they do not give.

EGNO §2.11 opens with a rigid monoidal category and defines an invertible object as one whose evaluation and coevaluation are isomorphisms (Definition 2.11.1, p. 43), and a Gr-category as a rigid monoidal category with every object invertible and every morphism invertible (Definition 2.11.4, p. 44). The roadmap's definition (an object Y with isomorphisms X⊗Y≅𝟙 and Y⊗X≅𝟙, no rigidity) is wider and is the right one for a general library; the agreement of the two is the exact-pairing statement §0.1 already plans. Say so at the source line ("EGNO state these for rigid categories through evaluation and coevaluation; the comparison is the exact-pairing statement above").

## C02 — The second Check of §1.3 does not say what is computed.

"A skeletal model with nonzero associator class cannot also be strict with the same normalized skeletal presentation" can be read as the tautology that a nonzero α is not the identity. The statement that tests something is the one after Corollary 44 in Baez–Lauda: a Gr-category is equivalent to one that is both skeletal and strict only if its class in H³ vanishes; for G=A=ℤ/2 and α(g,h,k)=ghk no change of normalized b removes α, since every normalized coboundary vanishes at (1,1,1). Would the author state it in that form?

## C03 — §2.2 does not say what carries "group objects in groupoids".

At the pins `Cat` has a cartesian monoidal structure (`Mathlib/CategoryTheory/Monoidal/Cartesian/Cat.lean`), so Mathlib's group objects make sense there; the category of groupoids `Grpd` has none, in Mathlib or in Tau Ceti. The Brown–Spencer comparison therefore has no stated target. Name it: for example group objects in `Cat` whose underlying category is a groupoid, or a strict monoidal structure on a groupoid whose objects and arrows are groups.

## C04 — The last entry of the References points to a roadmap that exists nowhere and to a closed pull request.

`HomotopyTheoryOfCategories` is neither on main nor in an open pull request, so a reader following "HomotopyTheoryOfCategories Layer 12" finds nothing, and the entry narrates the history of a proposal ("closed without merging", "does not import its code") rather than citing a source. Nothing in the layers depends on it. Removing the entry, or moving the acknowledgement to the pull request's description (which already has it), would leave the README timeless.

## N01 — Wording and stray names.

The Summary's second paragraph has a broken sentence ("…strictification; The pinned Tau Ceti library…"). The Conventions define `rev`, which nothing in the README uses. "implemented", "already supplies", "already proved" and "not future targets" describe a state of work; the contract can simply name the declarations and files at the pin.

## N02 — A Check that would pin the direction of the action in §0.2.

In the model of §1.1 the action of the object g on a ∈ A computed as L_g⁻¹R_g is g·a: `id_g⊗(1,a) = (g, g·a)` and `(1,a′)⊗id_g = (g, a′)`. The reversed composite R_g⁻¹L_g gives g⁻¹·a. Stating this value as a Check of §0.2 would fix the convention that §§1.1 and 2.1 rely on.

## Questions for the author

- The locators "Theorem 43 and Corollary 44" are those of the arXiv text (math/0307200v3), where I read them. Does the version in Theory and Applications of Categories 12 number them the same way? I could not open the journal version; if it numbers by section, say which version the numbers refer to.
- Baez–Lauda Proposition 45 shows that every coherent 2-group is equivalent to a strict one, hence to the groupoid of a crossed module. Layer 2 goes only from crossed modules to Gr-categories. Is the converse deliberately outside the roadmap? If so, a clause in the scope paragraph would say it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 invertibility Checks | discrete monoid; f.d. vector spaces | units of the monoid; dim X·dim Y = 1 forces dim 1; zero object: 0 ≠ 1 | true | C01 (attribution) |
| 0.2 A abelian; one-object Check | one-object Gr-category; discrete G | Aut(𝟙) commutative (Eckmann–Hilton); A=0, classes G | true; in Tau Ceti already | R03 |
| 0.2 action L_X⁻¹R_X | model of 1.1, X=g | id_g⊗a=(g,g·a), a′⊗id_g=(g,a′) ⇒ a′=g·a; (XY)·a = X·(Y·a), a left action | consistent with 1.1, 2.1 | N02 |
| 1.1 pentagon ⇔ cocycle | objects g,h,k,l | α(g,h,kl)+α(gh,k,l) = g·α(h,k,l)+α(g,hk,l)+α(g,h,k); equals displayed equation | true | none |
| 1.1 triangle ⇔ normalization | zero unitors | triangle gives α(g,1,h)=0; outer normalizations follow from cocycle | true | none |
| 1.1 Check ℤ/2, α=ghk | all g,h,k,l ∈ 𝔽₂ | δα = hkl−(g+h)kl+g(h+k)l−gh(k+l)+ghk = 0; δb(1,1,1)=b(1,0)−b(0,1)=0 for normalized b; α(1,1,1)=1 | true | none |
| 1.1 Check on interchange | tensor with and without action | both: (a⊗b)∘(a′⊗b′) = (a∘a′)⊗(b∘b′) | Check false | R05 |
| 1.1 comparison with `groupCohomology` | G : Type u, A : Type v; G, A : Type | first fails to elaborate (Rep.{0,0,0} expected); second elaborates | not writable in stated generality | R02 |
| 1.2 tensorator equation | J=b, F(X)⊗F(Y)→F(X⊗Y) | φα(g,h,k)+b(gh,k)+b(g,h) = b(g,hk)+f(g)·b(h,k)+α′(fg,fh,fk) ⇒ δb=φα−f*α′ | true; agrees with Baez–Lauda p. 60 | none |
| 1.2 one φ for all objects | naturality of J at (1,g), (g,1) | F_g(a)=φ(a); F_g(g·a)=f(g)·φ(a) ⇒ equivariance | true | none |
| 1.3 classification | (ℤ/3,ℤ/3, trivial action) | H³=ℤ/3; inversion of G acts by +1, inversion of A by −1: 2 equivalence classes | README form (pairs of isomorphisms) right; EGNO's Out(G) form gives 3 | source issue |
| 1.3 Check ℤ/2 models | Aut(ℤ/2) trivial | classes 0 and ghk distinct in H³(ℤ/2,ℤ/2)=ℤ/2 | inequivalent | none |
| 2.1 tensor on quotient groupoid | (h,g)⊗(k,g′) | target ∂(h(g·k))gg′ = ∂(h)g∂(k)g′; Tau Ceti `label_comp`: label(f≫g)=label g·label f | matches pinned conventions | none |
| 2.1 action coker on ker | X=g, a=(h,1), h∈ker∂ | id_g⊗a=(g·h,g), a′⊗id_g=(a′,g) ⇒ a′=g·h | true | none |
| 2.1 Checks | ∂=id; H=1; G=1; id on S₃ trivial action | one class, Aut trivial; discrete G; Peiffer h′=hh′h⁻¹ ⇒ abelian; Peiffer fails | true | none |
| 2.2 reverse construction | arrows H⋊G of 2.1 | ker(source)={(h,1)}, target ∂h, (1,g)(h,1)(1,g)⁻¹=(g·h,1) | recovers the crossed module | C03 |
| headline: equivalence criterion, tensor of 2.1 | probe elaboration | both statements elaborate, `sorry` only | statable, absent | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | DiagrammaticCoherence §0.4 | yes, added by this pull request | yes: strict S(C) with a strong monoidal equivalence, no hypotheses; Hom(s,t)=Hom_C(E s,E t) keeps groupoids | supplier on main, section new |
| Scope, contracts | SchemeAndStackFoundations §1.24 | yes, on main | yes: defines the crossed module and its quotient category | related scope, not a need |
| Scope | FusionExtensionsAndBrauerPicard (Layer 0) | yes, on main | yes: bimodule categorical 2-groups, distinct carrier | boundary only |

- Downstream use: Sính's classification (Summary), 7 clauses: monoidal groupoid → Mathlib; tensor-invertibility → §0.1; G → §0.2 on Mathlib `Skeleton`; A → `TauCeti.commGroupAutTensorUnit`; action → §0.2; class in H³(G,A) → §§1.1, 1.3, no native carrier outside `Type 0` (R02), normalized comparison → CohomologyOfGroups §6.1 (R04); equivalence up to isomorphisms of (G,A) → §1.3.
- Downstream use: the quotient groupoid of a crossed module is a Gr-category with invariants coker ∂, ker ∂ and the induced action (Summary), 4 clauses: datum and groupoid → `TauCeti.CrossedModule`, `QuotientCategory`; tensor → §2.1 (statable, R01); classes and automorphisms → `isomorphismClassesEquiv`, `autMulEquiv`; action → §2.1.
- Source locators checked against the text: 7 (EGNO Definition 2.8.1/Theorem 2.8.5, Definition 2.11.1, Proposition 2.11.3, Definition 2.11.4, Theorem 2.11.5; Baez–Lauda Theorem 43, Corollary 44); EGNO line 2604–2650, BaezLauda2004 line 2600–2741.
- Library declarations opened at the pin: `TauCeti/Algebra/Group/CrossedModule/Basic.lean`, `QuotientCategory.lean` (all 14 names of the contract exist), `TauCeti/CategoryTheory/Monoidal/Scalar.lean`, `InvertibleObject.lean`, `Core.lean`, `PicardGroupoid.lean`; Mathlib `Monoidal/Skeleton.lean`, `GroupCohomology/Basic.lean`, `Monoidal/Cartesian/Cat.lean`.
- Cross-roadmap citations resolved: 3 (table above); one found nowhere (C04).
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failure, the missing Lean file, real (R01). No targeted build exists for this folder; the two probe files elaborated as reported.
- Changes outside the folder: `TauCetiRoadmap/DiagrammaticCoherence/README.md` only, the pull request's own.
- The pull request's text: title and description agree with the head (seven sections, no Lean declarations, sources not retrieved stated openly); no correction.

Overlap check: read FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, OcneanuRigidity, and also CohomologyOfGroups and SchemeAndStackFoundations §1.24; normalized cochains shared with CohomologyOfGroups §6.1, owner CohomologyOfGroups (R04); the linear pointed categories Vec_G^ω and their functor cochains stay with ConcreteFusionCategories §§0.1–0.2 and PivotalSpherical, a different carrier; crossed-module datum owned by the library and SchemeAndStackFoundations §1.24, as the README says.

Source independence: 9 passages compared with 2 sources (EGNO §§2.8, 2.11; Baez–Lauda §8.3), none shared; largest share EGNO, 6 of 10 locators; contents compared with EGNO Chapter 2: independent (§2.11 is one page; Layers 0–2 are not its sections). Brown–Spencer could not be read.

Research link: Layer 1 is Sính's 1975 classification of Gr-categories as stated in Baez–Lauda (2004), Theorem 43 and Corollary 44, and EGNO (2015), Theorem 2.11.5; Layer 2 is the Brown–Spencer (1976) correspondence. Rests on the README's sources and the two texts read.

## Not verifiable

- Brown–Spencer 1976 (§2.2): the publisher's page is paywalled and no open copy was found through the sources service; the reverse construction was checked by computation only.
- The journal version of Baez–Lauda (numbering of Theorem 43 and Corollary 44): only arXiv v3 was read.

## Source issues

- **Error** in EGNO at Theorem 2.11.5, p. 44: the source says classes of Gr-categories correspond to triples (G, A, ω) with ω an orbit in H³(G,A) under Out(G); it should be classes modulo compatible pairs of isomorphisms of G and of A (for G=A=ℤ/3 with trivial action, inversion on A identifies ω and −ω); affects nothing.
- **Misprint** in Baez–Lauda (arXiv:math/0307200v3) at reference [15]: the source says the Brown–Spencer title ends "the classifying space of a topological group"; it should be "the fundamental groupoid of a topological group"; affects nothing.

## For the human reviewers

- none
