# Review of UniversalAbelianTensorFactorizations (pull request #6766 at 55c9e68)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: `Suggested.lean` states none of the roadmap's headline theorems, although Freyd's universal property of the free abelian hull can be written against the pinned Mathlib today, and its docstring names no headline as not statable. The mathematics of the nine sections agrees with Terenzi's paper and with the pinned Mathlib wherever I checked it; I found no false statement. There are five small corrections (two hypotheses left implicit, source locators, a Mathlib duplication, a padding example) and five format notes, none blocking. Two points are left for the human reviewers: the main sources are arXiv preprints, and the files carry a tool-credit line.

## R01 (P2) — `Suggested.lean` states no headline theorem, although the universal property of the free abelian hull is statable at the pin

The Lean file is the roadmap's acceptance test, and at this head it tests nothing: its only content is an `example` that Mathlib's instance search closes, and its docstring ("These are suggested interface forms, not an exhaustive checklist") names no headline theorem and no missing carrier. An implementer who finishes all nine sections has no formal statement to prove.

The headlines of the README are (a) §0.2, the free abelian hull with its exact universal property; (b) §1.1, the universal faithful exact factorization; (c) §2.2, the monoidal and braided lift with biexact tensor. The category `Ab(D)` is a heavy construction and rightly stays a README target, but (a) does not need it as a definition: it can be stated existentially on native carriers. The following elaborates against the pinned Mathlib, with `sorry` as the only warning (imports `Mathlib.CategoryTheory.Abelian.Basic`, `Mathlib.CategoryTheory.Preadditive.Biproducts`, `Mathlib.CategoryTheory.Preadditive.AdditiveFunctor`):

```lean
theorem exists_free_abelian_hull (D : Type u) [SmallCategory D] [Preadditive D]
    [HasFiniteBiproducts D] :
    ∃ (A : Type u) (_ : SmallCategory A) (_ : Abelian A) (j : D ⥤ A)
      (_ : j.Additive) (_ : j.Full) (_ : j.Faithful),
      ∀ (C : Type u') [Category.{v'} C] [Abelian C] (F : D ⥤ C) [F.Additive],
        ∃ (G : A ⥤ C) (_ : PreservesFiniteLimits G) (_ : PreservesFiniteColimits G)
          (_ : j ⋙ G ≅ F),
          ∀ (G' : A ⥤ C) [PreservesFiniteLimits G'] [PreservesFiniteColimits G']
            (e : j ⋙ G' ≅ F), Nonempty (G ≅ G') := by
  sorry
```

The attempt showed two things the prose hides: the hull of a small `D` can be taken small in the same universe only through the presentation model of §0.1 (objects are arrows, not presheaves), and the target `C` may live in any universe. Headline (b) can be written the same way (an abelian `A`, an additive `π`, a faithful exact `I` with `π ⋙ I ≅ F`, initial among such factorizations); stating it with Mathlib's `ExactFunctor` and `AdditiveFunctor` categories as an equivalence would match the README's wording more closely. The smallest change: state (a), and (b) if you find a form you are sure of, each with `sorry`; and say in the module docstring which headlines are not stated and which carrier each lacks (for (c), presumably the monoidal structure on a category that exists only existentially).

## C01 — The Terenzi entry places the tensor lifting in Section 4 and identifies results by labels the paper does not print

In the References, "Section 4 for multi-exact and tensor lifting" is half right: Section 4 lifts multi-exact functors (Proposition 4.3) and their natural transformations (Proposition 4.6); the tensor structure is Section 6 (Proposition 6.4, with the associativity and commutativity constraints in Lemmas 6.8 and 6.10), stated there for external tensor products on fibered categories. The paper's introduction (p. 6) says it does not treat unit constraints, so the unit and unitors of §2.2 are this roadmap's own derivation from Propositions 3.4 and 4.6, and the entry should not suggest otherwise.

The seven "source labels" (`thm_A(D)`, `prop:lift-multiex`, …) appear nowhere in the arXiv PDF, so a reader holding the paper cannot use them. The printed numbers are: Theorem 1.2 (free hull), Definition 1.8, Proposition 1.10 ("the universal-factorization proposition"), Lemma 1.13 (idempotence), Proposition 2.5, Proposition 3.4, Corollaries 3.8–3.9, Lemma 3.11, Propositions 4.3 and 4.6, Proposition 6.4, Lemma 6.8.

## C02 — The adjunction statement of §1.2 needs both functors on the abelian side to be exact

"For compatible adjunctions on both levels, lift the units and counits" (line 162) does not repeat that each of the two functors between the `C_i` is exact. Without it there is nothing to lift: take `D₁=D₂=C₁=C₂` the finitely generated abelian groups, `F=id`, and the adjunction `−⊗ℤ/2 ⊣ Hom(ℤ/2,−)` on both levels. Then `A(F)≃C`, and a lift with the prescribed realization would be isomorphic to `−⊗ℤ/2`, which is not exact. Terenzi's Corollary 3.8 assumes two exact morphisms of representations. Add "with both functors `C₁⇄C₂` exact".

## C03 — §2.2 and the Summary do not say that the tensor product of `D` is additive in each variable

§2.1 lifts a multi-additive `a`, and §2.2 applies it to the tensor product of `D`, described only as "additive monoidal" (line 193; the Summary says "If D is monoidal"). An additive category with a monoidal structure need not have a biadditive tensor (finite-dimensional vector spaces with `⊕` as the product: `X⊕−` does not preserve zero maps), and `F` is not assumed faithful, so biadditivity cannot be pulled back from `C`. State it; the library's name for the hypothesis is `CategoryTheory.MonoidalPreadditive`.

## C04 — The simple-unit statement and the reflection statements of §3.3 are already in Mathlib

The second paragraph of §3.3 asks for proofs that the pinned Mathlib has: `CategoryTheory.Functor.simple_of_simple_obj` (`Mathlib/CategoryTheory/Simple.lean`) gives a simple `X` from a simple `F.obj X` for a faithful functor preserving monomorphisms and zero morphisms and reflecting isomorphisms; `reflectsMonomorphisms_of_faithful` and its dual (`Mathlib/CategoryTheory/Functor/EpiMono.lean`) and the instance for balanced categories in `Mathlib/CategoryTheory/Functor/ReflectsIso/Balanced.lean` give the reflection of monomorphisms, epimorphisms and isomorphisms. What is left for this roadmap is the application to `I` and the isomorphism `I(𝟙) ≅ F(𝟙)`. Cite these under "From Mathlib" and word the paragraph as that application.

## C05 — The one declaration of `Suggested.lean` restates a Mathlib instance

`example : HasCokernels (RightFreyd V) := inferInstance` is the instance declared in `Mathlib/CategoryTheory/Preadditive/FreydCategory/RightFreyd.lean`; it asks an implementer for nothing and tests no definition of this roadmap. If it is kept to pin the supplier, a `#check` of the instance does that; the statement that `RightFreyd` is not thereby abelian is already in §0.1.

## N01 — TeX subscripts outside code

Lines 213, 217 and 231 use `_{…}` in running text (`⊕_{g∈G}D_g`, `F|_{D_g}`, `p_{F(D)}`, `id_{A(F)}`). Write them in Unicode or put each formula in a code span.

## N02 — Form of the files

The line "Prepared aided by Muse Spark and Codex." closes the README and stands in the Lean docstring; it is process text. The Lean namespace is `TauCeti.UniversalAbelianFactorizationPrototype`, inside the library's own root namespace; the house form is `TauCetiRoadmap.UniversalAbelianTensorFactorizations`, with a docstring titled "…: target signatures".

## N03 — No section carries a locator at its claim

The nine sections cite nothing; a reader must guess from the reference list. The numbers of C01 belong at §0.2 (Theorem 1.2), §1.1 (Definition 1.8, Proposition 1.10, Lemma 1.13), §1.2 (Propositions 2.5, 3.4, Corollaries 3.8–3.9, Lemma 3.11) and §2.1 (Propositions 4.3, 4.6). Layer 3 is Proposition 5.5 of Galindo–Rowell–Ruan (§5.3, pp. 22–23), stated there for one ℤ-graded category. The Posur entry lacks an identifier (arXiv:1712.03492). Terenzi attributes the factorization itself to Barbieri-Viale and Prest (his [BVP18, §1.4]); a credit would be fair.

## N04 — The scope section uses a consumer's vocabulary without defining it

"Rectangular categories", "transparent projectors", "localization necessity", "compact reconstruction" and "Godfard semisimplicity" (lines 276–280) are terms of one paper and of other roadmaps. Name the roadmaps meant, or say in a clause what each term is.

## N05 — §2.2 does not say that `π` and `I` are braided

The braiding is lifted and the hexagons proved, but the statement that `π` and `I` are braided monoidal functors, which the consumer's statement (Galindo–Rowell–Ruan, Proposition 5.5) uses, is left implicit. One clause would fix it.

## Questions for the author

- For `C` the finite-dimensional vector spaces over a field, `A(F)` and the diagram category of MotivesAndAlgebraicCycles §5.2 satisfy the same universal property. The scope section says a comparison "can use both constructions" but no section states it. Is the comparison meant to be a target of this roadmap, of that one, or of neither? I could not tell from either text.
- §3.1 asks for a "comparison under group homomorphisms and opposites". Which statement is meant for a homomorphism `G→H` that is not injective (the pushed-forward family is a grading by `H`, with `Ab` and `A(F)` of each fibre a finite-support sum)? The sentence gives no conclusion to check.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 right homotopy = relation on presentations | Mathlib `RightHomotopy`: `f.right − g.right = hom ≫ v.hom`, `hom : u.right ⟶ v.left` | induced map of cokernels of Yoneda maps is zero iff `f.right` factors through `v.hom`: same condition | agrees | none |
| 0.1 `RightFreyd` not abelian | `R(D)` abelian iff `D` has weak kernels; Mathlib declares `HasCokernels` only | instance at pin needs `HasBinaryBiproducts`; no `Abelian` instance | true | none |
| 0.2 `Ab(D)=L(R(D))`, abelian (Terenzi Thm 1.2) | unfold: `L(R(D)) = R(R(D)ᵒᵖ)ᵒᵖ`; `R(D)` has cokernels ⇒ `R(D)ᵒᵖ` has kernels | weak-kernel criterion applies to `R(R(D)ᵒᵖ)`; `D=0` gives `Ab=0` | matches source | none |
| 0.2 Check, `Ab(C)≠C` | `C` semisimple (fd vector spaces); `C` = fg abelian groups | semisimple: every additive functor exact, `Ab(C)≃C`; `Hom(ℤ/2,−)` not exact, so `Ab(C)≄C` | "need not" correct; Terenzi Rem. 1.4 | none |
| 1.1 `I` faithful exact, universal (Def 1.8, Prop 1.10) | `F=0`; `D=0`; `F=id_C` | `F=0`: `S_F` = all, `A(F)=0`, `I:0→C` faithful exact; `F=id`: `A(F)≃C` (Lemma 1.13) | true | none |
| 1.1 `π` faithful when `F` is | `Iπ≅F` | faithful composite forces faithful first factor | true | none |
| 1.2 exact lift for `(a,b,κ)` (Prop 2.5, 3.4) | `b` exact, not faithful | `F₁⁰U=0 ⇒ F₂⁰Ab(a)U ≅ bF₁⁰U = 0`: kernel preserved; lift need not be faithful, as the text says | true | none |
| 1.2 adjunctions (Cor 3.8) | `−⊗ℤ/2 ⊣ Hom(ℤ/2,−)` on fg abelian groups, `F=id` | lift would be `−⊗ℤ/2`, not exact | needs both functors exact | C02 |
| 2.1 multi-exact lift (Prop 4.3, 4.6) | `n=1` recovers 1.2; `a` not multi-additive | source assumes `a` multi-additive, `b` multi-exact, `κ` iso: same as README | matches | none |
| 2.2 monoidal lift | `D` = vector spaces with `⊕` as product; `C=0` | `X⊕−` not additive; additive strong monoidal `F` then forces `𝟙_C=0`, `A(F)=0` | statement survives; hypothesis unstated | C03 |
| 2.2 braiding and inverse | non-symmetric braiding | two transformations lifted by Prop 4.6; hexagons hold after faithful `I` | true | N05 |
| 3.1 `Ab(⊕D_g)≃⊕Ab(D_g)`, `S_F` componentwise | `G` trivial; `G=ℤ` | both sides represent families of additive functors `D_g→C`; `F⁰(⊕U_g)=⊕F_g⁰(U_g)` zero iff each is | true (GRR Prop 5.5 proof) | none |
| 3.2 idempotent lift | `e=0,p=0`; `e=id,p=id` | lift is `0`, resp. `id`; `I(ē)=p_I` and `I` faithful give `ē²=ē` | true | none |
| 3.3 generation; simple unit | `I(𝟙)` simple; `I(𝟙)=0` | subobject `U⊂𝟙`: `I(U)` is `0` or all, so `U=0` or `𝟙/U=0`; zero unit excluded by "nonzero" | true; in Mathlib | C04 |
| Headline (a) in Lean | scratch statement, pinned Mathlib | elaborates; `sorry` only warning | statable, absent | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership; Relation to MotivesAndAlgebraicCycles | MotivesAndAlgebraicCycles §5.2 | yes, on main ("5.2 The universal abelian category") | yes: diagram category over finite-dimensional vector spaces via finite comodules | not a prerequisite; no `*Needs:*` line cites another roadmap |

- Source locators checked against the text: 14 (Terenzi Notation 1.1, Thm 1.2, Rem 1.4, Def 1.8, Prop 1.10, Lemma 1.13, Props 2.5, 3.4, Cors 3.8, 3.9, Props 4.3, 4.6, Section 6 headings; GRR §5.3 with Prop 5.5).
- Library declarations opened at the pin: `CategoryTheory.Preadditive.RightFreyd` and its `HasCokernels` instance (`Mathlib/CategoryTheory/Preadditive/FreydCategory/RightFreyd.lean`), `CategoryTheory.Arrow.RightHomotopy` (`…/FreydCategory/Homotopy.lean`), `CategoryTheory.ObjectProperty.SerreClassLocalization.abelian`, `exactFunctor_comp_iff`, `fullyFaithfulWhiskeringLeft` (`Mathlib/CategoryTheory/Abelian/SerreClass/Localization.lean`), `Functor.simple_of_simple_obj`, `reflectsMonomorphisms_of_faithful`, `MonoidalPreadditive`, `ExactFunctor`, `AdditiveFunctor`. No Tau Ceti declaration on the free hull at the pin.
- Cross-roadmap citations resolved: 1 (above). Consumer found: AccessibleTensorTowersAndCompactReconstruction (open) cites §§0.1–0.2, 1.1–1.2, 2.1 of this roadmap; all exist.
- Dependency check: `depcheck: 38 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. Local `*Needs:*` edges: 21, acyclic.
- Elaboration of `Suggested.lean`: no error, no warning. No named declaration, so no signature comparison was possible; the one-tactic probe is the file itself (`inferInstance`).
- Automatic checks: TeX subscripts on three lines, real (N01); nothing else failed.
- Downstream use: universal factorization (Terenzi Prop 1.10; README §1.1), 5 clauses: `D` additive, `C` abelian → Conventions; `F⁰` → §0.2; Serre class and quotient → Mathlib `SerreClassLocalization`; `I` faithful exact → §1.1; comparison to any faithful exact factorization → §1.1.
- Downstream use: GRR Prop 5.5 (the consumer's statement), 8 clauses: ℤ-grading → §3.1; braided monoidal → §2.2; biexact tensor → §2.2; simple unit → §3.3 (Mathlib, C04); faithful exact braided realization → §1.1, §2.2 (braided clause implicit, N05); `π` faithful braided monoidal → §1.1, §2.2; idempotent lift → §3.2; generation → §3.3. In Lean: none stated (R01).

Overlap check: read TensorEndomorphismLocalizations, AccessibleTensorTowersAndCompactReconstruction, GeometricBraidedFunctorsAndSemisimplicity, SUTypeUnitaryReconstruction, BoundedTensorHomotopyCategories (open), NonsymmetricTannakaReconstruction, TensorGroupActionsAndEquivariantization, OcneanuRigidity (main); nothing shared. The free abelian hull and the Serre-kernel factorization have no other owner; AccessibleTensorTowersAndCompactReconstruction consumes them and says so; MotivesAndAlgebraicCycles §5.2 owns the comodule diagram category, a different construction.

Source independence: 11 passages compared with 2 sources (Terenzi, Galindo–Rowell–Ruan) and the Mathlib module docstrings, none shared beyond a forced six-word list ("under finite sums, kernels and cokernels"); largest share Terenzi, 5 of 7 numbered locators; contents compared with Terenzi: Layers 0–2 meet its §§1.1, 1.2, 2–3, 4, 6 in the order the `*Needs:*` lines force (0.2←0.1, 1.1←0.2, 1.2←1.1, 2.1←1.2, 2.2←2.1), with different scope (§0.1 and Layer 3 are not in it, its §5 is not here): independent. Freyd 1966 could not be read.

Research link: Freyd's free abelian category (1966) and the universal abelian factorization of Barbieri-Viale–Prest (2018) as developed by Terenzi (2024) for Nori motives; Galindo–Rowell–Ruan (2026), Proposition 5.5, use exactly Layers 1–3 in proving the localization conjecture for braided fusion categories. Rests on the two sources read.

## Not verifiable

- Freyd, *Representations in abelian categories* (1966), Theorem 4.1 and pp. 95–120: the proceedings volume is not openly readable; the theorem number agrees with Terenzi's citation of it in the proof of his Theorem 1.2.
- Posur, *A constructive approach to Freyd categories*: read only as far as its title and abstract (arXiv:1712.03492v1) and the Mathlib docstring that cites it; the README gives no locator into it.
- The seven TeX labels of the Terenzi entry: the arXiv source was not opened; the PDF does not print them.

## Source issues

- **Misprint** in Terenzi arXiv:2401.13583v1 at Remark 2.3, p. 11: the source says the composite of two 1-morphisms goes from the first representation to one written with indices 2 and 1; it should be the third representation `(C₃, E₃; R₃)`; affects nothing.
- **Misprint** in Terenzi arXiv:2401.13583v1 at Section 3.2, p. 21, the recalled definition of an adjunction: the source says the unit goes from the identity of `C₂` to `F₁∘F₂` and the counit from `F₂∘F₁`; it should be the unit `id → F₂∘F₁` on `C₁` and the counit `F₁∘F₂ → id` on `C₂`, as in its Definition 3.6; affects nothing.

## For the human reviewers

- Scope: the two sources carrying most locators are arXiv preprints (Terenzi 2401.13583v1, 2024; Galindo–Rowell–Ruan 2611.27972v2, November 2026); the refereed base is Freyd 1966 and the Barbieri-Viale–Prest papers Terenzi cites.
- The README (line 321) and the docstring of `Suggested.lean` state "Prepared aided by Muse Spark and Codex"; the description says no Lean was run locally.
- Not tested: Freyd 1966 could not be read; its Theorem 4.1 is cited through Terenzi.
