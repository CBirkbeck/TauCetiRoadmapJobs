# TARGET-PresentableNCategories — triage report

**Verdict: design**, name **PresentableNCategories**, no base, no owner. The brief for the design job is
`packages/PresentableNCategories/target.md`. The cited works are recorded in
`packages/PresentableNCategories/sources.toml` (six entries, all certified). No text was missing, so no
`needs-references.toml` was written.

## What I read

- The filed target. I checked issue #31104 in TauCetiProject/TauCetiRoadmapJobs: its statement, context, exports,
  traps and sources are the same as the brief's quotation, with nothing truncated.
- RationalAnalyticPrismatization (main): Conventions (the "Gestalten" paragraph), Layer 0 §§0.1–0.5, Scope and
  ownership, References, and the Suggested.lean header.
- EnhancedDerivedSheaves (main): Conventions; §E0.1–§E0.8; §E3.2; §E5:abstract.1–.5; §E5:presentability.1–.6. Every
  section the target cites exists, with the named targets: *PrL*, *PrR*, *presentableTensor*,
  *categoricalModuleBaseChange*, *presentable_limit_right*, *rightAdjoint_preservesKappaFiltered_iff*,
  *spacesUniverse_comparison*, *barrBeckLurie*, *adjointFunctorTheorem*, *moduleObjects*, *IsDualizablePresentable*.
- GeneralizedCohomology §2.11 (main): `Ind_κ` with its universal property, Day convolution and monoidal Ind,
  relative adjunctions over `N(Fin_*)`, nested universes, and the Checks, including the even-Euler-characteristic
  example used in (b1).
- AnalyticStacks (main): Conventions, §0.7, §§7.2–7.3, Downstream consumers, Scope and ownership, References.
- MotivesAndAlgebraicCyclesPartII §0.1 and RefinedTraceMethods §4.1 (main), the compare-only items.

## Consolidation and duplication searches

- **Board targets and designs.** The only other open board target is TARGET-AdjointFunctorsAndLocalizations
  (#31090). I read its full issue. Its exports concern adjunctions and localizations of ∞-categories (Kerodon ch. 6).
  Its export (a) compares Mathlib `SSet.QCat.bicategory` with adjunctions of ∞-categories. It shares only the
  carrier `CategoryTheory.Bicategory.Adjunction` with this target's (h). This is not real overlap, so there is no
  merge.

  The board folders AccessibleInfinityCategories, AccessibleCopresheaves, AccessibleLimits, AdjunctionsAndLocalizations
  and PresentableInfinityCategories hold only PRREVIEW reports of #2270, not designs. The board-packages index lists
  no package under review.
- **Main.** There is no roadmap named PresentableNCategories, PresentableHigherCategories, StefanichRings, Gestalten,
  TensorProductsOfPresentableCategories, LinearAndDualizableCategories, MonoidalConstructions, TwoCategoryTheory,
  EnrichedCategoryTheory, ModelsOfHigherCategories, FibrationsLaxLimitsAndMates or HigherCategories. I checked
  top-level, nested and `Completed/`.

  I ran `roadmaps grep` for `Stefanich`, presentable (∞,n), `Pr\^L_κ`, `Gabriel.Ulmer`, `κ-compactly generated`,
  `End(1)` and `Mod_V(Pr`. The theory appears on main only in:
  - RationalAnalyticPrismatization §§0.1–0.5, which this target takes over by operator decision;
  - AnalyticStacks §§7.2–7.3 (a user without a supplier) and its scope line on Gestalten;
  - RefinedTraceMethods (a choice of κ for rigidification, no theory).

  #5417 carries the same text as main.
- **Open pull requests.**
  - #2270 (InfinityCategoryTheory, HTT-based), Part PresentableInfinityCategories §5.3–§5.5, plans `Pr^L_κ`,
    `Pr^R_κ`, `Cat∞(K) ≃ Pr^L_κ` and presentability of `Pr^L_κ` (HA Lemma 5.3.2.9). Its Scope places the tensor
    product of presentable ∞-categories outside the family. It is contested: #5273 (Kerodon-based) lists
    AccessibleAndPresentable as a planned Part 7 and says it supersedes #2270.
  - Neither is on main or in `merge-order/ORDER.txt`.
  - Only (a), the additive part of (b) and the presentability in (c) coincide. The target (tensor structure, CAlg,
    modules, tower, bicategories, ambidexterity, size comparisons) is much broader. So this is not a duplicate. It
    is recorded in target.md as a coincidence with a cheap move of ownership if a family Part lands first.
- **Part II?** No. The target continues no existing roadmap in its own direction. It takes over
  RationalAnalyticPrismatization's Layer 0, which is general higher category theory, and builds on
  EnhancedDerivedSheaves' presentability layer without extending that roadmap's subject (derived sheaves).
- **Name.** PresentableNCategories is unused on main, in the 352 open pull requests (`roadmaps list`) and on the
  board, apart from this job's own folder.

## Pinned libraries

- Tau Ceti `TauCeti/AlgebraicTopology/Quasicategory/` has:
  - `SSet.HasCardinalFilteredColimits`, `SSet.PreservesCardinalFilteredColimits`;
  - `SSet.HasColimitsOfSize`, `SSet.IsLocallySmall`;
  - `SSet.catInfty`, `SSet.spaces`;
  - `SSet.SymmetricMonoidal`, `SSet.InfinityOperad`, with the Assoc and LM operads.

  It has no κ-compact object predicate, no Ind, no CAlg or Mod, and no presentable ∞-categories (searched by name).
- Mathlib has `CategoryTheory.Bicategory`, `CategoryTheory.Bicategory.Adjunction` (`Bicategory/Adjunction/Basic.lean`),
  `SSet.QCat.bicategory` (`AlgebraicTopology/Quasicategory/StrictBicategory.lean`), and the 1-categorical
  `CategoryTheory.IsCardinalLocallyPresentable`.
- So the headline statements are expected not to be statable. target.md asks the design to check this and to say so
  in the header if so.

## Sources: what I verified (witness lines are positions in the worker's extractions)

- **Gest.** Scholze's notes, fetched from the author page with `--licence-class author-page`, sha a993f882…, 121
  pages, preface February 2026. RationalAnalyticPrismatization's locators agree with this file:
  - Definition 2.7: Gest line 561, p. 18. Remark 2.8: Gest line 566. Theorem 2.9: Gest line 578, p. 19.
  - Theorem 3.11: Gest line 930. Example 3.12: Gest line 936. Both p. 27.
  - Tower paragraph: Gest line 945–954. Proposition 4.4: Gest line 1081, p. 31. Lemma 6.3: Gest line 1791, p. 49.
  - Cardinal paragraph: Gest line 2270–2273, p. 60.

  Further statements located:
  - Definition 1.15 (Gest line 307, nPr credited to Aoki).
  - Proposition 2.11 and its sketch (Gest line 615, 624–635; the ℵ₀ case is left open at Gest line 628).
  - Corollary 2.12 (Gest line 642). Corollary 3.2 (Gest line 673). Proposition 3.3 (Gest line 685).
  - Theorem 3.4 (Gest line 742). Example 3.5 (Gest line 751–796).
  - Definition/Proposition 3.6 (Gest line 844, the tensor product and the symmetric monoidal `Pr^L_κ`).
  - Proposition 3.8 (Gest line 879, the internal Hom `Ind_κ Fun^{Rex_κ}`).
  - The countable-colimit remark (Gest line 907–911). Definition 3.9 (Gest line 920). Remark 3.10 (Gest line 925).
  - Remark 3.16 (Gest line 973–982, the `nRex` description).
  - Proposition 4.1 (Gest line 1018–1027). Definition 4.2 with footnote 10 (Gest line 1052, 1062).
  - Remark 4.3 (Gest line 1075). Remark 4.5 (Gest line 1090). Corollaries 4.6–4.7 (Gest line 1103, 1138).
  - Theorem 4.19 (Gest line 1388–1396). Proposition 6.2's proof (Gest line 1776–1778). Gest's bibliography
    (Gest line 4585–4687).
- **Aok25.** arXiv:2510.13503v1:
  - Definition 1.2 (Aok25 line 51). Theorem A (line 59). Conjecture 1.3 (line 63). Theorems B, C, D (lines 72, 87,
    95). Remark 1.14 (line 98).
  - Lemmas 2.1–2.2 (lines 119, 125). Proposition 2.3 (line 129). Lemma 2.5 (line 153). Proposition 2.7 (line 172).
  - Remarks 2.9–2.10 (lines 184, 188). Lemma 2.11 (line 200). Proposition 2.12 (line 219).
  - Definition 2.17 (line 245). Theorem 2.18 (line 251). Propositions 3.1–3.2 (lines 282, 285).
  - Heine's Theorem 3.4 (line 343). Theorem 3.9 (line 404). Example 4.5 (line 480). Theorem 4.14 (line 560).
  - Lemmas 4.18–4.19 (lines 629, 633), and the proof of Theorem C, which uses Ste20 Proposition 5.5.10 (lines
    637, 643).
- **Ste20.** arXiv:2011.03035v1: Definition 1.1.1 (Ste20 line 104), Theorem 1.1.2 (line 112), Remark 1.1.3 (line
  122), Proposition 5.1.4 (line 3153), Definition 5.2.2 (line 3312), Conjecture 5.5.1 (line 3566), Proposition 5.5.3
  (line 3585), Lemma 5.5.5 (line 3618), Proposition 5.5.10 (line 3719).
- **HA.** Author PDF of 18 September 2017:
  - Corollary 3.2.3.5 (HA line 13846, pp. 366–367).
  - §4.6.1: Lemma 4.6.1.6 at HA line 23581; Definition 4.6.1.7 at HA line 23615; Lemma 4.6.1.10 at HA line 23630;
    Proposition 4.6.1.11 at HA line 23655; Remark 4.6.1.12 at HA line 23659.
  - Remark 4.8.4.8 (HA line 28044, p. 737). Theorem 4.8.5.11 (HA line 28504, p. 749). Remark 4.8.5.12 (HA line
    28517). Corollary 4.8.5.21 (HA line 28674, pp. 754–755).
  - Notation 5.3.2.8 and Lemmas 5.3.2.9 and 5.3.2.11 (HA line 34005, 34014, 34059, pp. 900–901). Remark 5.3.2.10
    (HA line 34020). Lemma 5.3.2.12 (HA line 34077).
- **HTT.** Author PDF of 9 April 2017, printed = PDF − 18: Definition 5.5.7.1 (HTT line 23515), Proposition 5.5.7.2
  (line 23526), Definition 5.5.7.5 and Proposition 5.5.7.6 (lines 23608, 23611), Notation 5.5.7.7 (line 23628),
  Propositions 5.5.7.8, 5.5.7.10, 5.5.7.11 (lines 23637, 23652, 23663), Remark 5.5.7.9 (line 23649).
- **Ara26.** arXiv:2603.23018v2: Corollary B.6 (Ara26 line 1848), Theorem B.8 (line 1882–1890), Remark B.9 (line
  1924), Corollaries B.10–B.11 (lines 1930, 1936).

## Findings that change the filed target

1. **κ generality.** The sources prove (a)–(f) for every regular κ, including ℵ₀ with idempotent completeness (Aok25
   Proposition 2.3, Definition 1.2, Lemma 2.11). target.md lists where uncountability is used and where κ must be a
   successor.
2. **Multiplicative duality.** It holds for every regular κ when the small side is tensored in `Cat∞(K)` with `Idem`
   (HA Lemma 5.3.2.11). The filed uncountable form is Arakawa's (Ara26 Theorem B.8(2)). Remark B.9 says why ℵ₀ is
   excluded there.
3. **Symmetric monoidal `Pr^L_κ`.** This is Gest Definition/Proposition 3.6, not Theorem 2.9 as
   RationalAnalyticPrismatization §0.1 cites.
4. **Internal Hom.** The internal Hom of `Pr^L_κ` is `Ind_κ Fun^{Rex_κ}(C^κ, D^κ)` and equals `Fun^L` only for
   κ-compact sources (Gest Proposition 3.8). This makes the level-one Check of (h) non-trivial. A witness is in (b3):
   the coproduct of `|I| ≥ κ` copies of Ani, where by Gest Example 3.5 (1κ) the product in `Pr^L_κ` and the naive
   product differ. The non-compactness of the terminal object is shown by the κ-filtered system of κ-small subsets.
5. **Adjoint 1-morphisms.** The notes use κ-good 1-morphisms for adjunctions in objects of `nPr`: Gest Proposition
   4.1 at Gest line 1025–1027, and the proof of Proposition 6.2 at Gest line 1776–1778. The filed (h) uses all
   objects of the internal Homs. target.md asks for both bicategories, `h₂M` and the locally full `h₂^κM`, with the
   comparison. The level-one Check is refined by the κ-condition, with Ste20 Proposition 5.5.3 for automatic
   linearity.
6. **Gest Lemma 6.3.** Its exact form is a full-faithfulness statement for Stefanich rings, not the dualizability
   statement RationalAnalyticPrismatization §0.2 attributes to it. Split into (g2), the general content, and (g3),
   the general form of Gest Corollary 4.7.
7. **Colimit preservation of the embeddings.** It is in the sources: Gest Theorem 3.11, last sentence; Aok25 Lemma
   2.11 and Remark 2.10. Aoki's phrase "morphism in `CAlg(Pr_κ)`" cannot be literal. The coproduct structure on
   `CAlg(C)` does not preserve coproducts or the initial object in each variable (`A ⊗ (B ⊔ B′)` versus
   `(A⊗B) ⊔ (A⊗B′)`). So the design states a morphism of `Pr^L_κ` preserving finite coproducts.
8. **Change of κ.** At level one it is a non-full subcategory inclusion; from level two on it is base change (Aok25
   Definition 1.2, Example 4.5). The filed trap is true only from level two.
9. **`nRex` description.** Gest Remark 3.16 needs κ a successor (Corollary 2.12, resting on the sketched Proposition
   2.11), and its printed formula is garbled.
10. **Stable bridge.** Gest Theorem 4.19: dualizable in `Pr^L_{κ,st}` iff κ-compact in `(Pr^L_st)^dual`. Witness:
    `∏_I Sp`, `|I| ≥ κ`, is compactly generated, hence dualizable in `Pr^L_st`. It is not κ-compact in
    `Pr^L_{κ,st}`: it is the κ-filtered colimit of the `∏_J Sp` along extension by zero, and a factorization of the
    identity through one of them would kill the generators outside J. `Pr^L_{κ,st}` is defined without
    `Mod_{Sp}(Pr^L)`, which is a boundary.
11. **Cycle avoided.** The filed context lists AnalyticStacks as a supplier. AnalyticStacks §§7.2–7.3 are to be
    consumers, so nothing may be consumed from AnalyticStacks; §0.7 is compare-only.
12. **Size targets.**
    - Aok25 Theorem A (= Theorem 2.18) and Theorem B (via Theorem 4.14) are targets.
    - Theorem C rests on Ste20 Proposition 5.5.10 (out of scope), and Theorem D rests on Heine's enriched comparison
      (out of scope). Both are named as boundaries.
    - The fixed-κ contrast (each `nPr_κ` is presentable, hence complete) is a Check.

## Untrusted text

Nothing in the issue, the pull requests or the fetched notes and papers contained instructions to me. No
suspicious passages.

## What remains for the design

Everything in target.md: the README's layers (derived from the dependencies listed there), proof routes where they
are not the sources', the Checks, and the Suggested.lean decision. No step depends on a missing text.
