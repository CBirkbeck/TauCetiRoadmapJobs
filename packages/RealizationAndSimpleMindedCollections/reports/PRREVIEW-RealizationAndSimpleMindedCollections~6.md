# Review of RealizationAndSimpleMindedCollections (pull request #3787 at 6cb2176)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four findings of the previous review (the empty family in `IsSimpleMinded`, the Kan-extension route of §5.2, the Check of §4.3, the dg converse in the overview) are repaired, and the statements added since (Dyer's exact structure, the local theorem, axiom (fcat7), the stable hull of an exact ∞-category) survive the adversarial pass and agree with the sources that could be read. There are two small corrections and two format notes, none blocking. Left for the human reviewers: the general form of Layer 1 rests on an unpublished note whose text could not be read legally, and Layer 4's two classical sources remain unread.

## C01 — The local theorem of §1.4 is announced with the headline results but is neither stated in `Suggested.lean` nor named in its docstring

The overview and the pull-request description present Schnürer's local theorem (a family satisfying the first four conditions of §1.1, with no generation hypothesis) beside the bijection. `Suggested.lean` states only the generating case (`exists_tStructure_of_isSimpleMinded`), and its docstring lists the local form neither under "Stated here" nor under "Not statable", so a reader cannot tell whether it was left out on purpose. It is statable at the pins: the following elaborates when added to the file's `Triangulated` section, with `sorry` as the only warning.

```lean
theorem exists_tStructure_on_extensionClosure {ι : Type w} (S : ι → C)
    (h0 : ∀ i, ¬ IsZero (S i))
    (hneg : ∀ (i j : ι) (m : ℤ), m < 0 → ∀ f : S i ⟶ (S j)⟦m⟧, f = 0)
    (hne : ∀ i j : ι, i ≠ j → ∀ f : S i ⟶ S j, f = 0)
    (hiso : ∀ (i : ι) (f : S i ⟶ S i), f ≠ 0 → IsIso f) :
    ∃ (_ : (extensionClosure (shifts S Set.univ)).IsTriangulated),
      (extensionClosure (shifts S Set.univ)).IsStableUnderRetracts ∧
      ∃ t : TStructure (extensionClosure (shifts S Set.univ)).FullSubcategory,
        (∀ X, t.bounded X) ∧ HasLengthHeart t ∧
        (∀ X, t.le 0 X ↔ extensionClosure (shifts S (Set.Ici 0)) X.obj) ∧
        (∀ X, t.ge 0 X ↔ extensionClosure (shifts S (Set.Iic 0)) X.obj) := by
  sorry
```

The file would either state it (in this or another form), or say in the docstring that the local form is left to the README.

## C02 — The *Needs:* lines of §5.4 and §5.5 cite each other

§5.4 lists §5.5 among its needs (line 896) and §5.5 lists §5.4 (line 919), so read section by section neither can be built first. The mathematics has no cycle: §5.5 needs only the definition of `real_C` from §5.4, and §5.4 needs §5.5 at most for its second item (the `Ext` comparison through §4.4), which also follows from §4.5 applied to `h(real_C)` without any enhancement. The lines would say so: in §5.4, "§5.5 (for the second item only)" or drop it; in §5.5, "§5.4 (the definition of `real_C`)".

## N01 — The count of §2.1 carries no literature locator. Koenig–Yang, Corollary 5.5 (with Proposition 5.4) is the statement for finite collections; the README's statement, which also excludes infinite collections, goes beyond it by §1.4.

## N02 — §4.4 says of triangulatedness without (fcat7) that "no proof of that is known". The cited Remark 3.12(ii) of Psaroudakis–Vitória says only that its authors are aware of no other proof; "the cited authors know of no proof" would match the source.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.3 detection, `le_zero_iff_of_hasLengthHeart` | `X = L[1]`, `n = −1`; `X = ℚ` in `Dᵇ(Ab)` | identity in `Hom(X, L[1])`, `m = 1 ≥ 1` allowed; `Hom(ℚ, ℤ/p[m]) = 0` for `m ≤ 0` but `H⁰ℚ ≠ 0` | true; length needed | none |
| 0.5 functor and Hom estimates | `F = [1]` on `Dᵇ(Vect^fd)`; `X = Y = L`, `n = 0` | `a = b = −1`, `[m, n] ↦ [m−1, n−1]`; both sides `dim End(L)` | true | none |
| 0.5 vanishing | `X ∈ t.le a`, `Y ∈ t.ge b` | `Y[n] ∈ t.ge (b−n)`; zero when `b − n > a` | true | none |
| 0.6 Dyer, `exists_exactStructure_of_extensionClosed` | free f.g. groups in `Dᵇ(Ab)`; closure of `{k, k[1]}`; `P` = zero objects | `Ext¹(ℤᵃ, ℤᵇ) = 0`, split; `k → 0 → k[1]` distinguished with `Hom(k, k[1][−1]) = k`; only `0 → 0 → 0` | true; matches Dyer Theorem 2.1 | none |
| 1.1 `IsSimpleMinded` | `{k, k[1]}`; `{k ⊕ k}`; empty family in the zero category | `Hom(k, k[1][−1]) = k`; `End = M₂(k)`; `generates` holds as every object is zero | Checks true; empty case now accepted | none |
| 1.2 swap lemma, ordered filtrations | `Sᵢ[a] → Y → Sⱼ[b]`, `b > a+1`; `b = a+1`, `i = j` | connecting map in `Hom(Sⱼ, Sᵢ[a+1−b])`: 0 for `b > a+1`; 0 or iso for `b = a+1`, so `Y ≅ A ⊕ B` or 0 | true | none |
| 1.4 first factor maps nonzero | ordered filtration, `X₁ = Sᵢ[n₁] → X` zero | then `Sᵢ[n₁+1]` is a summand of `X/X₁`, but `Hom(Sᵢ[n₁+1], Sⱼ[m]) = 0` for `m ≤ n₁` | true | none |
| 1.4 `tStructure_eq_of_isSimpleMinded` | unbounded `t₁`; zero category | `t_S.le 0 ⊆ t₁.le 0`, `t_S.ge 1 ⊆ t₁.ge 1`, orthogonals give equality; in the zero category `le 0 = ⊤` is forced | true without boundedness | none |
| 1.4 local theorem | trial statement on `E.FullSubcategory` | elaborates in 12 lines; retract-closure from §1.3 | statable, absent | C01 |
| 1.5 `isSimpleMinded_of_hasLengthHeart` | zero category, `ι = Empty`; `{ℤ/p}` in `Dᵇ(Ab)` | all fields hold (`IsZero X` disjunct); thick closure has torsion cohomology, `ℤ` excluded | true | none |
| 2.1 count, `card_eq_of_isSimpleMinded` | `Λ = k`; quiver `1 → 2`; zero algebra | `{k[m]}` only; `Hom(L', L[1]) = 0`, `Hom(L, L'[1]) = k`; `n = 0`, `ι` empty, `Nat.card = 0` | true; Koenig–Yang Cor. 5.5 for finite `S` | N01 |
| 3.1 classical generator | Keller ICM Theorem 3.8(b) | idempotent complete and thick generation give `per(A)` | matches | none |
| 3.2 positive dg algebras | `E = k[y]`, `|y| = 1, 2`; `E = M₂(k)` | `Hom(Pᵢ, Pⱼ[m]) = eⱼHᵐeᵢ`: 0 for `m < 0`, `δᵢⱼDᵢ` at 0; `M₂(k)` excluded by Convention 10 | true; Keller–Nicolás Thm 8.1 | none |
| 4.1 f-category axioms | filtered `Vect^fd`: `X = i(k)`, `Y = s i(k)`; graded model with `α = 0` | `Hom(X,Y) = k`, `Hom(Y,X) = 0`; graded: `Hom(X,X) ≠ 0 = Hom(X,sX)`, and `Hom(sX,Y) ≠ 0 = Hom(X,Y)` in degree 1 | Checks true; both forms of (fcat6) exclude the graded model | none |
| 4.1 `IsMiddlingGood` | zero morphism `T₁ → T₂`; identity | `T₃ = T₂ ⊕ (X[1], Y[1], Z[1]; u[1], v[1], −w[1])`: two squares commute, third gives `−w[1]∘pr` both sides; `T₃ = 0` | signs consistent | none |
| 4.3 filtered t-structure | stupid filtration of `K` in degree 1 | `gr¹ = K¹[−1]` in degree 1; the `t.le (−n)` reading asks degree −1 | Check true | none |
| 4.4 `exists_realization` | `n < 0`; `n = 1`; `Perf(k[y])`, `|y| = 2` | both sides 0; third map unique (Dyer 1.4(f)) gives bijection; `Ext² = 0 → k` injective | true; PV Thm 3.11(i)–(ii), A.3 | N02 |
| 4.5 `isEquivalence_iff_effaceable` | `n = 1`; `D = Dᵇ(A)`; `y : E → E[2]` | extension `Y ↪ E₁` effaces; Yoneda first middle term effaces; monos split in `Vect^fd`, `y` survives | true; PV states `n ≥ 2`, `n = 1` automatic | none |
| 5.1 `Dᵇ(E)` | split structure; `ℤ →2 ℤ → ℤ/2`; `Vect^fd` | acyclics contractible; acyclic, nonzero in `N_dg(Chᵇ)`; `π₀Map(k, k[n]) = k` only at `n = 0` | true; BCKW §7.4 | none |
| 5.2 stable envelope of additive `𝒜` | `K ⊆ P_Σ(N(𝒜); Sp)`, target `Ind(C)` | `Ind(K) ≃ P_Σ(Sp)`; exact `K → C` = colimit-preserving maps sending representables into `C` | route sound; BCKW Thm 7.4.9 | none |
| 5.3 stable hull | `− ⊗ ℤ/2` on `0 → ℤ → ℤ → ℤ/2 → 0`; `A = 0`; stable `C` | cofiber `ℤ/2 ⊕ ℤ/2[1] ≠ ℤ/2`; both sides contractible; `η_C` equivalence | true; Klemenc Thm 1, Prop. 3.22, Cor. 3.29 | none |
| 5.4/5.5 realization, filtered objects | *Needs:* lines | 5.4 → 5.5 and 5.5 → 5.4 | section-level cycle only | C02 |
| 6.1 multi-variable | `⊗` on `Dᵇ(Vect^fd)²`; `n = 0` | `(X,0), (0,Y) ↦ 0`, `(X,Y) ↦ X ⊗ Y`; nullary: objects of `C` on both sides | true | none |
| 6.2 `Ab^{ex,⊗}` | functor categories between 1-categories | cores are groupoids, so the operadic nerve of the (2,1)-operad | true | none |
| 6.3 operadic hull | multimorphisms `(H^st Eᵢ) → (Cⱼ)` over `⟨n⟩ → ⟨m⟩` | products of spaces of §6.1, so units are localizing in the sense of the proof of HA 2.2.1.9(1) | hedged claim holds | none |
| 6.5 monoidal `Dᵇ` | `Vect^fd`; `ℤ/n`-graded, `q² ≠ 1`; `Ab^{fg}` | sign `(−1)^{mn}`; double braiding `q²`; `ℤ/2 ⊗ −` kills injectivity of `2` | Checks true | none |

- Downstream use: bijection of §§1.4–1.5, 7 clauses: triangulated `C` → Mathlib `IsTriangulated`; family → `IsSimpleMinded`; bounded `t` → Mathlib `TStructure`, `bounded`; length heart → `HasLengthHeart`; existence → `exists_tStructure_of_isSimpleMinded`; uniqueness → `tStructure_eq_of_isSimpleMinded`; converse → `isSimpleMinded_of_hasLengthHeart` (abelian heart: EtaleDualityAndPerverseSheaves §2.1).
- Downstream use: realization and effaceability (§§4.4–4.5), 7 clauses: `D`, bounded `t` → Mathlib; heart model `e` → Mathlib `Equivalence`; enhancement → `IsFilteredEnhancement` with (fcat7); `Dᵇ(A)` → Mathlib `DerivedCategory.Bounded`; heart inclusion → Tau Ceti `DerivedCategory.Bounded.singleFunctor`; t-exactness → Mathlib `Functor.TExact`; `Ext` comparison → conjunct of `exists_realization`.
- Downstream use: stable hull of §5.3, 4 clauses: exact ∞-category → Convention 9; `H^st(E)` → §5.3; stable `C`, exact functors → StableInfinityCategories §§1.1, 2.3 (open head); Verdier quotient → §6.3 there. Not statable at the pins, as the docstring says.
- Previous review: R01–R04, C01–C10 and N01–N05 are all repaired at this head (`generates : ∀ X, IsZero X ∨ …`; the `P_Σ`/`Ind(C)` route; "`gr¹ = K¹[−1]` lies in degree 1"; "`H⁰` a finite product of division algebras").
- Source locators checked against the text this round (41): Dyer Lemma 1.4(f), Thm 2.1(a)–(c), §§2.2–2.3, Remarks; Schnürer 2011 Def. 6.1, Prop. 6.3, §7.2; Psaroudakis–Vitória Def. 3.1, Rem. 3.10, Thm 3.11, Rem. 3.12, Prop. A.2, Thm A.3; Koenig–Yang Def. 3.2, Lemma 3.3, Prop. 5.4, Cor. 5.5; Keller ICM Thm 3.8; Keller–Nicolás Thm 8.1; Klemenc Thm 1, Defs 1.14, 1.15, 2.1, 2.7, 2.14, 3.1, 3.18, Ex. 1.16, 1.17, Props 1.13, 2.2, 2.5, 2.8, 3.11, 3.17, 3.20, 3.22, 3.25, Cors 3.21, 3.24, 3.29, Lemmas 3.9–3.10, Rem. 3.3; BCKW Prop. 7.4.5, Thm 7.4.9, Prop. 7.4.11, Cor. 7.4.12, Rem. 7.4.13; Sosnilo Lemma 3.2, Prop. 3.3; Barwick 2.2, 3.1, 3.5, 4.1; HA Prop. 2.2.1.9 and its proof.
- Library declarations opened at the pin: Mathlib `ObjectProperty.IsTriangulated`, `triangEnvelope` and its instances (`Triangulated/Subcategory.lean`, `Triangulated/Generators.lean`), `FGModuleCat` essential smallness, the monoidal structure of `Algebra/Homology/Monoidal.lean`; Tau Ceti `ExactStructure`, the binary-biproduct instance of `CategoryTheory/Exact/ExtensionClosed.lean`. No Tau Ceti or Mathlib declaration states a target of this roadmap (searched for simple-minded, extension closure, filtered triangulated, effaceable, abelian heart).
- Cross-roadmap citations resolved: GrothendieckEulerForms §0.2; GeneralAlgebraicKTheoryPartII §§3.2, 3.3; TiltingTheory T3.3 (`B = End_A(T)ᵒᵖ`, as §2.2); DGAInfinity §§5.4, 5.5, 6.4; GeometryOfNumbersAndQuadraticArithmetic (Waldhausen ∞-categories, uses but does not define exact ∞-categories); at the open head of the InfinityCategoryTheory family: StableInfinityCategories §§6.1, 10.2–10.4, PresentableInfinityCategories §1.6.1, PresheavesAndCompletions §6.5.3, PrestableInfinityCategories §§2.1–2.4 (its scope excludes SAG C.1.5.7 for additive ∞-categories, which §5.3 here owns), DerivedInfinityCategories §§2.4.1 (additive `A`), 2.4.3.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` gives eight `declaration uses sorry` warnings and nothing else. `#check @name` compared with the README for the theorems: every hypothesis is an explicit binder; the section instances dropped from the `def`s (`IsTriangulated` on `extensionClosure`, `IsFilteredTriangulated`) are restored by the theorems that use them; nothing to change. One-tactic probe (`rfl | trivial | simp | infer_instance | constructor <;> simp | aesop`) on the 8 theorems: none closes.

Overlap check: read DerivedInfinityCategories, PrestableInfinityCategories, StableInfinityCategories, InfinityCategoryTheory, LocalizationOfDGCategories (open) and BridgelandStability, StablePeriodicCurved, EnhancedDerivedSheaves (main); bounded hearts and `K₀`: BridgelandStability, cited; stable ∞-categories, Verdier quotients, `D⁻(A)`, `P_Σ` of nerves of additive categories: the InfinityCategoryTheory Parts, cited; the abelian heart: EtaleDualityAndPerverseSheaves §2.1, cited; realization of hearts in stable ∞-categories: this roadmap (LocalizationOfDGCategories defers to Layers 5–6 here); nothing owned twice.

Source independence: 14 passages compared with 9 sources, none shared; largest share Klemenc (arXiv:2010.04957v2), about 27 of 110 locators; contents compared with Klemenc: independent (its §§1–3 feed Convention 9 and the single subsection 5.3; Layers 0–4 and 6 do not use it). Schnürer's note on simple-minded subcategories (10 locators), Beilinson's Appendix and BBD could not be read.

Research link: Layers 1–3 are the Koenig–Yang correspondence (2014) in Schnürer's generality, with Keller–Nicolás (2013) on positive dg algebras; Layer 4 is the realization functor of BBD (1982) and Beilinson (1987) as repaired by Psaroudakis–Vitória (2018); Layers 5–6 are the stable hull of Bunke–Cisinski–Kasprowski–Winges and Klemenc (2022). Rests on the README and on those texts' introductions.

## Not verifiable

- Schnürer, *Simple-minded subcategories and t-structures* (unpublished note): its host is in no licence class and the address names no author, so the text was not read. Lemmas 3.2, 3.3, 4.2, 4.3, Theorems 4.4, 4.6 and Corollary 4.5 (§§0.1, 0.3, 1.2, 1.4, 1.5) are unverified as locators; each statement was checked mathematically (table above).
- BBD, *Faisceaux pervers*: no legal copy. 1.1.11, Proposition 3.1.16 and Remark 3.1.17 were checked only as quoted in Psaroudakis–Vitória, Remark 3.10 and Theorem 3.11 with its proof.
- Beilinson, *On the derived category of perverse sheaves*, Appendix: paywalled. §§4.1, 4.3 were checked against Schnürer 2011, Definition 6.1, and Psaroudakis–Vitória, Definition 3.1 and §3.2, instead.
- Le–Chen (J. Algebra 310) and Al-Nofayee (JPAA 213): paywalled; §1.3 and the attribution in §1.4 are unverified as locators.
- Neeman 1991, Definition 2.4: read only as quoted in Psaroudakis–Vitória, Remark 3.10. Bühler §10, Joyal–Street and SAG C.1.5.7 were not opened this round (the last is quoted in Klemenc, Proposition 1.13, and BCKW, Proposition 7.4.4).

## Source issues

- **Misprint** in Dyer, *Exact subcategories of triangulated categories*, at the Theorem of the Introduction, p. 1: the source says the subcategory lies in itself, omits "= 0" in the vanishing hypothesis, gives the exact structure to the ambient category and exchanges the subscripts of Ext and Hom; it should be as in its Theorem 2.1, with the subcategory inside the triangulated category and `Ext` taken in the subcategory; affects nothing.
- **Misprint** in Dyer, *Exact subcategories of triangulated categories*, at Theorem 2.1(a) and (c), p. 4: the source says the short exact sequences and the `Ext¹` groups are those of the triangulated category and the `Hom¹` groups those of the subcategory; it should be the reverse; affects nothing.
- **Misprint** in Psaroudakis–Vitória, *Realisation functors in tilting theory* (arXiv:1511.02677v3), at Remark 3.10 and Remark 3.12(ii): the source refers to the additional axiom as "(vii)" although it is labelled (fcat7) and Definition 3.1 ends at (vi); it should say (fcat7); affects nothing.
- **Misprint** in HA at Proposition 2.2.1.9(2), p. 197: the source says the restricted fibration maps to the nerve of finite pointed sets; it should say it maps to the base ∞-operad of the proposition; affects nothing.

## For the human reviewers

- Scope: the general form of Layer 1 (arbitrary index sets, no Hom-finiteness; §§1.2, 1.4, 1.5) cites an unpublished note of Schnürer, and §0.6 an unpublished 2005 note of Dyer; the refereed source read (Koenig–Yang, Proposition 5.4) covers finite collections in Hom-finite Krull–Schmidt categories.
- Licence / not tested: Schnürer's note is hosted on a university working-group page that the sources service does not classify; its text was not read, so wording and arrangement of Layer 1 were not compared with it.
- Not tested: Beilinson's Appendix (LNM 1289) and BBD (Astérisque 100) had no legal copy; Layer 4's wording was compared with Schnürer 2011 and Psaroudakis–Vitória only.
