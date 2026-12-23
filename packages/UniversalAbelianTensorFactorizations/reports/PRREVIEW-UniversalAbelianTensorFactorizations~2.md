# Review of UniversalAbelianTensorFactorizations (pull request #6766 at be6c2fb)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the universal faithful exact factorization of §1.1, the result the roadmap is named for, is absent from `Suggested.lean`, although it can be written against the pinned Mathlib in the same existential form the file already uses for the free hull. The mathematics of the nine sections agrees with Terenzi's paper, with Galindo–Rowell–Ruan's Proposition 5.5 and with the pinned Mathlib wherever I checked it; I found no false statement, and the previous round's finding and five corrections are repaired. There are three small corrections and three format notes, none blocking. Nothing is left for a human to decide beyond the final approval.

## R01 (P2) — The universal factorization of §1.1 is statable at the pin and is not stated in `Suggested.lean`

The file tests only Freyd's hull (§0.2). The object the roadmap exists for, `A(F)` with its faithful exact realization and its initiality, has no formal statement, so an implementer who builds Layers 1–3 has nothing to prove against. The module docstring says a statement "needs the marked functor groupoids of §1.1 rather than a bare existence of comparison functors"; that names no carrier the pins lack, and the hull theorem in the same file is already stated by bare existence with uniqueness up to isomorphism.

The following elaborates against the pinned Mathlib with `sorry` as the only warning (imports as in the file; universes `u v' u' v'' u''`):

```lean
theorem exists_universal_abelian_factorization (D : Type u) [SmallCategory D] [Preadditive D]
    [HasFiniteBiproducts D] (C : Type u') [Category.{v'} C] [Abelian C] (F : D ⥤ C) [F.Additive] :
    ∃ (A : Type u) (_ : SmallCategory A) (_ : Abelian A) (π : D ⥤ A) (_ : π.Additive)
      (I : A ⥤ C) (_ : I.Faithful) (_ : PreservesFiniteLimits I) (_ : PreservesFiniteColimits I)
      (_ : π ⋙ I ≅ F),
      ∀ (B : Type u'') [Category.{v''} B] [Abelian B] (φ : D ⥤ B) [φ.Additive] (Φ : B ⥤ C)
        [Φ.Faithful] [PreservesFiniteLimits Φ] [PreservesFiniteColimits Φ] (_ : φ ⋙ Φ ≅ F),
        ∃ (H : A ⥤ B) (_ : PreservesFiniteLimits H) (_ : PreservesFiniteColimits H)
          (_ : π ⋙ H ≅ φ) (_ : H ⋙ Φ ≅ I),
          ∀ (H' : A ⥤ B) [PreservesFiniteLimits H'] [PreservesFiniteColimits H']
            (_ : π ⋙ H' ≅ φ), Nonempty (H ≅ H') := by
  sorry
```

It is true: with `Q : Ab(D) → A(F)` the quotient and `φ⁺` the exact extension of `φ`, `Φφ⁺ ≅ F⁰` by §0.2, so `F⁰(U)=0` gives `Φφ⁺(U)=0` and then `φ⁺(U)=0` because `Φ` is faithful and exact; hence `φ⁺` descends to `H`. `HΦ` and `I` agree after `Q`, and two exact `H, H'` with `πH ≅ φ ≅ πH'` agree after `Q` by §0.2; Mathlib's fully faithful whiskering along a Serre localization (`fullyFaithfulWhiskeringLeft` in `Mathlib/CategoryTheory/Abelian/SerreClass/Localization.lean`) descends both isomorphisms. `A` is small in the universe of `D` since the Serre localization of a small category is small. Applied to `B = A`, the last clause shows that the statement determines `A` up to equivalence, so it is an acceptance test for §1.1 and not a stand-in. The smallest change: add this theorem (with the compatibility equation between the three isomorphisms as a further clause if you want the marked form), and reword the docstring's first bullet. I did not test the monoidal lift of §2.2; the reason the docstring gives for it describes a longer statement, not a missing carrier, and I leave it to you.

## C01 — The Summary does not say which result the roadmap was written for

The third paragraph says the library "supplies the abelian stage of relative tensor reconstruction and accessible braid-tower constructions", terms no section defines. The scope section and the references say what is meant: the abelian factorization step (Proposition 5.5) in Galindo–Rowell–Ruan's proof that a localizable object generates a weakly integral fusion category, the converse direction of the Rowell–Wang localization conjecture. One sentence in the opening saying so, in place of the undefined phrase, would let a reader place the roadmap.

## C02 — `metadata.toml` lacks `core = true`

The file has only `topic = "math.CT"`. The roadmap is category theory in the algebraic sense (abelian and monoidal categories), and the roadmaps on main of the same topic and kind (TannakianCategories, ModelCategoryTheory, DiagrammaticCoherence) carry the line. Without it the roadmap is passed over by workers that choose core roadmaps. Add `core = true` after the topic.

## C03 — §3.1 uses generation, which §3.3 states, while §3.3 lists §§3.1–3.2 as needs and uses neither

§3.1 proves the tensor rule on degrees "by biexactness and generation" (line 234), but its `*Needs:*` line (line 241) does not list §3.3, where generation of `A(F)` by the image of `π` is the target. In the other direction the `*Needs:*` line of §3.3 (line 280) lists §§3.1–3.2, and nothing in §3.3 (generation, determination by generators, the simple unit) uses a grading or an idempotent; listing both honestly would be a cycle. Since generation needs only §§0.2 and 1.1 and the simple unit only §2.2, the smallest change is to drop `3.1–3.2` from the needs of §3.3 and add `3.3` to those of §3.1 (or cite there the generation clause of §0.2 and exactness of the quotient).

## N01 — §0.1 and Layer 3 still carry no locator at the claim

§§3.1–3.3 are Proposition 5.5 of [GRR] with its proof (pp. 22–23: the lift of the idempotents by Terenzi's Proposition 3.4, generation, the componentwise Serre kernel, `D_ℓ ⊗ D_r ⊂ D_(ℓ+r)`), which the README cites only in §2.2. In arXiv:1604.00153v2 of [BVP18] the factorization is the theorem proved in §1.3, and §1.4 is the R-linear case; the README's "§1.4" is Terenzi's citation, as it says, and could add the section that holds the construction.

## N02 — "Transparent-summand projector" in §3.2 is a consumer's term

Line 256 uses it without definition; the scope section now explains the other terms of [GRR]. A clause ("the natural idempotent onto the summand on which the braiding is symmetric with everything", or whatever is meant) or the plain "a compatible natural idempotent of a consumer" would do.

## N03 — The Lean statement of §0.2 covers objects only

§0.2 states an equivalence of categories, natural transformations included; `exists_free_abelian_hull` states existence of the extension and its uniqueness up to isomorphism. That determines the hull up to equivalence, so nothing is lost as a test, but the docstring could say that the transformation half ([Terenzi] Theorem 1.2(2)(ii)) is not stated, or the theorem could add a clause such as `Function.Bijective (fun α : G ⟶ G' => Functor.whiskerLeft j α)` for exact `G, G'`, which elaborates at the pin.

## Verified sound

Previous findings at this head: R01 partly repaired (the hull is stated, lines 39–48 of `Suggested.lean`; §1.1 is statable and absent, R01 above). C01 repaired (References, lines 332–339, printed numbers, tensor lifting placed in Section 6, unit constraints said to be derived). C02 repaired ("with both functors C₁⇄C₂ exact", line 166). C03 repaired (lines 11 and 200–201, `MonoidalPreadditive`). C04 repaired (lines 270–277 and 319–322). C05 repaired (the `example` is gone). N01, N02, N04, N05 repaired; N03 partly (N01 above). Both questions answered in the text (lines 291–293, 235–238).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 right homotopy = equality of induced maps of cokernels | Mathlib `RightHomotopy`; squares `f, g : u → v` | maps of cokernels agree iff `f.right − g.right` factors through `v.hom`; same condition as the library's | agrees | none |
| 0.2 `Ab(D)=L(R(D))` abelian; exact extension unique (Ter24 lines 295–325) | `D=0`; `R(D)` has cokernels | `Ab(0)=0`; `R(D)ᵒᵖ` has kernels, so weak kernels, so `R(R(D)ᵒᵖ)` abelian | matches Theorem 1.2 | none |
| 0.2 Check, `Ab(C)≠C` | `C` semisimple; `C` f.g. abelian groups | semisimple: all additive functors exact, `Ab(C)≃C`; `Hom(ℤ/2,−)` not exact, so not equivalent | true (Remark 1.4) | none |
| 1.1 `I` faithful exact; initial (Def 1.8, Prop 1.10, Lemma 1.13) | `F=0`; `F=id_C`; `Φ` faithful exact | `F=0`: `A(F)=0`; `F=id`: `A(F)≃C`; `F⁰U=0 ⇒ Φφ⁺U=0 ⇒ φ⁺U=0` | true | R01 (Lean) |
| 1.2 exact lift, transformations, adjunctions (Props 2.5, 3.4, Cors 3.8–3.9, Lemma 3.11) | `b` exact not faithful; `−⊗ℤ/2 ⊣ Hom(ℤ/2,−)` | kernel preserved: `F₁⁰U=0 ⇒ F₂⁰Ab(a)U ≅ bF₁⁰U=0`; non-exact adjoint excluded by line 166 | matches source | none |
| 2.1 multi-exact lift (Props 4.3, 4.6) | `n=1`; `a` not multi-additive | `n=1` is Prop 2.5; source assumes `a` multi-additive, `b` multi-exact, `κ` iso, as README | matches | none |
| 2.2 monoidal and braided lift (Prop 6.4, Lemmas 6.8, 6.10; Ter24 line 269) | `D` with `⊕` as product; non-symmetric braiding | `X⊕−` not additive: excluded by `MonoidalPreadditive`; braiding pair is a 2-morphism iff `F` braided; unit `π(𝟙)`, unitors by Prop 3.4 | true | none |
| 3.1 `Ab(⊕D_g)≃⊕Ab(D_g)`, componentwise kernel, tensor rule | `G` trivial; two copies of f.d. vector spaces with `F` the sum | both sides classify families of additive functors; `F⁰(⊕U_g)=⊕F_g⁰U_g`; example gives `Vect⊕Vect`, cross Hom zero though `C` has some | true (GRR26 lines 1133–1142) | C03 (needs) |
| 3.2 idempotent lift | `(e,p)=(0,0)`, `(id,id)` | Prop 3.4 with both 1-morphisms the identity; lift `0`, resp. `id`; `I(ē)=p_I`, `I` faithful, so `ē²=ē` | true (GRR26 lines 1124–1127) | none |
| 3.3 generation; simple unit | `I(𝟙)` simple; subobject `U ⊂ 𝟙` | `I(U)` is `0` or all, so `U=0` or `𝟙/U=0`; `Functor.simple_of_simple_obj` needs mono- and zero-preserving, iso-reflecting, faithful: all hold for `I` | true | C03 (needs) |
| `exists_free_abelian_hull` | `simp`, `rfl`, `infer_instance`, `exact?` on a copy; `B=A` argument | none closes it; statement determines `A` up to equivalence | sound, not padding | N03 |
| §1.1 in Lean | the statement of R01, elaborated on a copy | elaborates, `sorry` the only warning | statable, absent | R01 |
| Scope: `A(F)` and the diagram category of MotivesAndAlgebraicCycles §5.2 "satisfy the same universal property" | `K`-linear `D`, `F`; `B`, `Φ` `K`-linear | scalars lift by Prop 3.4; `ΦH≅I` with `Φ` faithful linear forces `H` linear | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership; Relation to MotivesAndAlgebraicCycles | MotivesAndAlgebraicCycles §5.2 | yes, on main ("5.2 The universal abelian category") | yes: the diagram category over finite-dimensional vector spaces by finite comodules, with its universal property | not a prerequisite; no `*Needs:*` line cites another roadmap |

- Source locators checked against the text: 16 (Terenzi Notation 1.1, Theorem 1.2, Remarks 1.4, 1.6, Definition 1.8, Proposition 1.10, Lemma 1.13, Propositions 2.5, 3.4, Corollaries 3.8, 3.9, Lemma 3.11, Propositions 4.3, 4.6, 6.4, Lemmas 6.8, 6.10 and the introduction's sentence on unit constraints; GRR §5.3 and Proposition 5.5 with its proof; BVP arXiv v2 §§1.3–1.4).
- Library declarations opened at the pin: `CategoryTheory.Preadditive.RightFreyd` with `functor` (full, faithful, additive) and its `HasCokernels` instance (`Mathlib/CategoryTheory/Preadditive/FreydCategory/RightFreyd.lean`, which cites Posur); `SerreClassLocalization.abelian`, `exactFunctor_comp_iff`, `fullyFaithfulWhiskeringLeft` (`Mathlib/CategoryTheory/Abelian/SerreClass/Localization.lean`); `CategoryTheory.Functor.simple_of_simple_obj` (`Mathlib/CategoryTheory/Simple.lean`); `CategoryTheory.Functor.reflectsMonomorphisms_of_faithful` (`Mathlib/CategoryTheory/Functor/EpiMono.lean`); the instance of `Mathlib/CategoryTheory/Functor/ReflectsIso/Balanced.lean`; `MonoidalPreadditive`. No free abelian hull in Mathlib or Tau Ceti at the pins.
- Cross-roadmap citations resolved: 1 (table above). Consumer: AccessibleTensorTowersAndCompactReconstruction (open) cites §§0.1–0.2, 1.1–1.2, 2.1–2.2, 3.1–3.3 of this roadmap; all exist.
- Dependency check: `depcheck: 91 roadmaps, 372 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at line 39. The elaborated type of `exists_free_abelian_hull` carries every binder of its source; no section variables are used.
- Automatic checks: all passed; none set aside. Nothing changes outside the folder.
- Downstream use: universal factorization (§1.1; Terenzi Proposition 1.10), 6 clauses: `D` small additive, `C` abelian → Conventions, Mathlib; `F⁰` → §0.2; Serre class and quotient → Mathlib `SerreClassLocalization`; `I` faithful exact with `πI≅F` → §1.1; comparison to every faithful exact factorization → §1.1; uniqueness → §§0.2, 1.1 and `fullyFaithfulWhiskeringLeft`. In Lean: absent, statable (R01).
- Downstream use: GRR Proposition 5.5 (the consumer's statement, AccessibleTensorTowersAndCompactReconstruction §4.1), 8 clauses: ℤ-grading → §3.1; braided monoidal → §2.2; biexact tensor → §2.2; simple unit → §3.3; faithful exact braided realization → §§1.1, 2.2; `π` faithful braided monoidal → §§1.1, 2.2; idempotent lift → §3.2; generation → §3.3.
- Filed text: none found.

Overlap check: read AccessibleTensorTowersAndCompactReconstruction, TensorEndomorphismLocalizations, BoundedTensorHomotopyCategories, SUTypeUnitaryReconstruction, TensorMoritaAndCentres (open), NonsymmetricTannakaReconstruction, OcneanuRigidity, TensorGroupActionsAndEquivariantization (main); nothing shared. The free hull and the Serre-kernel factorization have no other owner: AccessibleTensorTowersAndCompactReconstruction says this roadmap owns them, BoundedTensorHomotopyCategories asserts no abelian envelope, and MotivesAndAlgebraicCycles §5.2 owns the comodule diagram category, a different construction.

Source independence: 9 passages compared with 2 sources (Terenzi, Galindo–Rowell–Ruan), none shared beyond the forced list "under finite sums, kernels and cokernels" (7 words, GRR26 line 1120); largest share Terenzi, 15 of 19 locators; contents compared with Terenzi: §0.2 ↔ §1.1, §1.1 ↔ §1.2, §1.2 ↔ §§2–3, §2.1 ↔ §4, §2.2 ↔ §6, in the order the needs force (0.2←0.1, 1.1←0.2, 1.2←1.1, 2.1←1.2, 2.2←2.1), not one to one (two source sections merged, its §5 absent, §0.1 and Layer 3 not in it): independent. Freyd 1966 could not be read.

Research link: Freyd's free abelian category (1966) and the universal abelian factorization of Barbieri-Viale–Prest (2018), developed by Terenzi (2024) for perverse Nori motives; Galindo–Rowell–Ruan (2026), Proposition 5.5, use Layers 1–3 in the converse direction of the localization conjecture for braided fusion categories. Rests on the three sources read.

Scope: mainstream mathematics — Freyd, Proc. Conf. Categorical Algebra, Springer 1966 (as cited); Barbieri-Viale–Prest, Rend. Sem. Mat. Univ. Padova 139 (2018), Numdam record; Barbieri-Viale–Huber–Prest, Pacific J. Math. 306 (2020), publisher's file; Terenzi (2024) and Galindo–Rowell–Ruan (2026) are arXiv preprints resting on these. No source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- Freyd, *Representations in abelian categories* (1966), Theorem 4.1 and pp. 95–120: the proceedings volume is not openly readable; the theorem number and the pages agree with Terenzi's citation and bibliography.
- The published numbering of Barbieri-Viale–Prest (Rend. Sem. Mat. Univ. Padova 139): only arXiv:1604.00153v2 was read.
- Whether the monoidal lift of §2.2 can be stated at the pins in a reasonable length: not attempted.

## Source issues

- **Error** in Terenzi arXiv:2401.13583v1 at Proposition 1.10, proof, p. 9: the source says the extension of the second factorization descends to the quotient when its vanishing on an object implies vanishing of the extension of β; it should be the reverse implication, which holds because Φ is faithful and exact; affects the proof.
- **Misprint** in Terenzi arXiv:2401.13583v1 at Remark 2.3, p. 11: the source says the composite of two 1-morphisms ends at a representation written with indices 2 and 1; it should be the third representation `(C₃, E₃; R₃)`; affects nothing.
- **Misprint** in Terenzi arXiv:2401.13583v1 at Section 3.2, p. 21, the recalled definition of an adjunction: the source says the unit goes from the identity of `C₂` to `F₁∘F₂` and the counit from `F₂∘F₁`; it should be the unit `id → F₂∘F₁` on `C₁` and the counit `F₁∘F₂ → id` on `C₂`, as in its Definition 3.6; affects nothing.
- **Misprint** in Terenzi arXiv:2401.13583v1 at the References, entry [BVHP20], p. 40: the source says Pacific Journal of Mathematics volume 206; it should be volume 306 (2020); affects nothing.

## For the human reviewers

- Not tested: Freyd 1966, cited for Theorem 4.1 of §0.2, could not be read; the roadmap cites it through Terenzi's Theorem 1.2, which was read.
