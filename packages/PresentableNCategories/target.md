Verdict: design
Name: PresentableNCategories
Base: none
Owner: none

## Scope

PresentableNCategories develops presentable (∞,n)-categories in the κ-compactly generated form. It owns the
∞-category `Pr^L_κ` of κ-compactly generated ∞-categories and κ-good functors, with its symmetric monoidal
structure and its Gabriel–Ulmer duality with small ∞-categories with κ-small colimits. It owns commutative algebras
and module categories in `Pr^L_κ`, and the tower `0Pr = Ani`, `1Pr = Pr^L_κ`, `(n+1)Pr = Mod_{nPr}(1Pr)` with its
fully faithful embeddings `CAlg(nPr) → CAlg((n+1)Pr)`. It owns the homotopy bicategories in which adjoint
1-morphisms of an object of `nPr` and the ambidexterity criterion are stated, the comparisons with Stefanich's and
Aoki's definitions, and a closing bridge to EnhancedDerivedSheaves.

It is general higher category theory on quasicategories (Mathlib `SSet.Quasicategory`) through the interface of
EnhancedDerivedSheaves (Conventions, Layer E0) and GeneralizedCohomology §2.11. No model of (∞,n)-categories is
introduced: `nPr` is a tower of ∞-categories, and the higher morphisms are recovered from the enrichment of each
`nPr` over itself (Gest Remark 1.16, p. 12; Remark 3.15, p. 28). It is the first Part of the planned family
PresentableHigherCategories. The board creates `TauCetiRoadmap/PresentableNCategories/`; moving it into the family
folder and writing the family index are a separate step.

### What it owns

(a) `Pr^L_κ`, its morphisms, the faithful forgetful functor to EnhancedDerivedSheaves' `PrL`, the restricted
anti-equivalence with `Pr^R_κ`, and change of κ. (b) Gabriel–Ulmer duality `C ↦ C^κ`, `Ind_κ` and its
symmetric monoidal form; the internal Hom of `Pr^L_κ`. (c) `Pr^L_κ ∈ CAlg(Pr^L_κ)`, and when `Pr^L_κ` is a
κ-compact object of itself. (d) Algebras and modules in a `C ∈ CAlg(Pr^L_κ)`: `CAlg(C)`, `Mod_A(C)`,
`Mod_C(Pr^L_κ)` and the enrichment of a C-module over C. (e) `A ↦ Mod_A(C)` and base change of module categories.
(f) The tower `nPr`, its embeddings and their colimit-preserving form, and the description through `nRex`. (g)
Dualizable objects (definition only), the general content of Gest Lemma 6.3, and dualizability of module
categories. (h) Homotopy bicategories of objects of `nPr`, `n ≥ 2`, and adjoint 1-morphisms in them. (i) The
ambidexterity criterion for objects of `nPr`, `n ≥ 3`. (j) Limits and colimits in `Pr^L_κ`, colimits as limits along
right adjoints. (k) Size comparisons with Stefanich's and Aoki's versions. (l) Bridges to EnhancedDerivedSheaves.
Each export is to be a labelled statement; StefanichRings and Gestalten will cite them by section.

### Generality (where the filed statement is corrected)

1. **κ.** The sources prove (a)–(f) for every regular cardinal κ, including `ℵ₀`, with idempotent completeness
   where `κ = ℵ₀` needs it: `Pr_κ ∈ CAlg(Pr_κ)` for every regular κ (Aok25 Proposition 2.3), the tower for every
   regular κ (Aok25 Definition 1.2), `A ↦ Mod_A(C)` for every regular κ (Aok25 Lemma 2.11). The filed "every
   uncountable regular κ" is a special case. The target is every regular κ. The design must say where each
   stronger hypothesis is used:
   - Uncountable κ is needed to drop idempotent completeness (HTT Remark 5.5.7.9; HA Remark 5.3.2.10).
   - Uncountable κ is needed for κ-small limits in `Pr^L_κ` and `PrL` to agree (Gest Proposition 3.3; Aok25
     Proposition 3.2 needs `λ ≥ max(ℵ₁, κ)`).
   - Uncountable κ is needed wherever a relative tensor product or a free commutative algebra must stay κ-compact,
     since both are countable colimits (Gest p. 26). This is used in (g3).
   - Uncountable κ is needed for Arakawa's form of the multiplicative duality (Ara26 Remark B.9) and for the stable
     bridge (Gest Theorem 4.19).
   - κ must not be a limit cardinal (a successor, which is then uncountable) for `Pr^L_κ` to be κ-compact in itself
     and for the `nRex` description (Gest Proposition 2.11, Corollary 2.12, Remark 3.16).

   The notes' κ = ℵ₁ is one instance. Their reading "countably presented/countable/ℵ₁-compact" as
   "κ-presented/κ-small/κ-compact" (the paragraph after Gest Theorem 7.1, p. 60) is a convention of this roadmap.
2. **Duality.** For κ = ℵ₀ the small side must be idempotent complete (Gest's Rex_κ includes retracts, footnote 9 to
   the proof of Theorem 2.9). The symmetric monoidal form holds for every regular κ if the small side is tensored in
   `Cat∞(K)`, K the κ-small simplicial sets together with `Idem` (HA Lemma 5.3.2.11). The filed "symmetric monoidal
   for uncountable κ" is Arakawa's variant with the tensor product of `Cat∞(κ)` (Ara26 Theorem B.8(2)).
3. **Change of κ.** At level one, change of κ *is* a non-full subcategory inclusion: `Pr^L_κ ⊆ Pr^L_λ` for κ ≤ λ.
   A κ-compactly generated category is λ-compactly generated, and κ-good functors are λ-good (Aok25 Definition 1.2).
   From level two on it is base change, `M ↦ nPr_λ ⊗_{nPr_κ} M` (Aok25 Example 4.5), not an inclusion. The filed
   trap ("changing κ is not an inclusion of subcategories") is true only from level two. The design gives both
   functors explicitly, and Aok25 Proposition 2.12 (for κ < λ, the only κ-compact object of `Pr_λ` is 0) as a Check.
4. **Symmetric monoidal structure.** `Pr^L_κ` symmetric monoidal is Gest Definition/Proposition 3.6 (p. 25) and HA
   Lemma 5.3.2.11. It is not Gest Theorem 2.9, which RationalAnalyticPrismatization §0.1 cites for it.
5. **Colimit preservation of the embeddings has a source.** It is the last sentence of Gest Theorem 3.11, proved in
   Aok25 Lemma 2.11 (the right adjoint `End(1)` preserves κ-filtered colimits), and Aok25 Remark 2.10 for the tower.
   Aok25 calls `Mod_{(−)}(C)` "a morphism in `CAlg(Pr_κ)`". The coproduct (tensor) structure of `CAlg(C)` does not
   preserve colimits in each variable: `A ⊗ (B ⊔ B′) = A⊗B⊗B′` while `(A⊗B) ⊔ (A⊗B′) = A⊗B⊗A⊗B′`, and `A ⊗ (initial)
   = A`. So the design states the embedding as a morphism of `Pr^L_κ` that preserves finite coproducts, and checks
   what the source intends.
6. **Internal Hom.** The internal Hom of `Pr^L_κ` is `Ind_κ Fun^{Rex_κ}(C^κ, D^κ)`. It agrees with `Fun^L(C, D)` only
   when C is κ-compact in `Pr^L_κ` (Gest Proposition 3.8, p. 26). So the 1-morphisms built from internal Homs in (h)
   are not all colimit-preserving functors.
7. **Two bicategories.** The filed (h) takes as 1-morphisms all objects of the internal Homs. The notes' adjunctions
   (Gest Definition 4.2 with Remark 4.3) are used with κ-good 1-morphisms, i.e. κ-compact objects of the internal
   Homs. Gest Proposition 4.1 (p. 30) treats `f_{n*}` as a morphism of `(n+1)Pr_A` only when it preserves
   ℵ₁-compact objects, and the proof of Proposition 6.2 (p. 48) needs the same. The design builds both: `h₂M` as
   filed, and its locally full sub-bicategory `h₂^κM`, which is closed under composition and contains the
   identities. It states the comparison of adjunctions. It exports (h) and (i) in both forms and says which one
   StefanichRings needs (the notes': `h₂^κ`).
8. **Gest Lemma 6.3, exact form.** It says that for a Stefanich ring A, `Mod_{A_n}(1Pr) → A_{n+1}` is fully faithful on
   dualizable objects and on ℵ₁-filtered colimits of them (p. 49). RationalAnalyticPrismatization §0.2 paraphrases it
   as "module categories of κ-presented algebras are κ-filtered colimits of dualizable objects", which is a
   different statement. This roadmap states (g2), the general content (no Stefanich ring), and (g3), the
   dualizability statement the paraphrase needs. The Stefanich-ring instance belongs to StefanichRings.
9. **No supply from AnalyticStacks.** AnalyticStacks §§7.2–7.3 are to cite this roadmap's (d)–(e), (h). Consuming
   anything from AnalyticStacks would make a cycle. AnalyticStacks §0.7 (the kernel bicategory built as a Mathlib
   bicategory) is compared with, not consumed. The filed context lists AnalyticStacks among the suppliers; that is
   corrected here.

### Coincidences with RationalAnalyticPrismatization (to be listed in Scope and ownership)

RationalAnalyticPrismatization consumes nothing here yet. Its Layer 0 is to be replaced or cited by a separate change
to it. Each coincidence below is identified by that roadmap's section and the Gest locator it cites. All of these
were checked against the notes (Gest, sha a993f882…).

| RationalAnalyticPrismatization | Gest | Here | Relation |
| --- | --- | --- | --- |
| §0.1, `Pr^L_κ` | Definition 2.7, p. 18 | (a) | more general: every regular κ, change of κ |
| §0.1, `C ↦ C^κ`, `Ind_κ` | proof of Theorem 2.9, p. 19 | (b) | more general: every regular κ (idempotent complete at ℵ₀), multiplicative form |
| §0.1, `Pr^L_κ` κ-presentable and symmetric monoidal | Theorem 2.9, p. 19; Definition/Proposition 3.6, p. 25 | (b), (c) | same; the symmetric monoidal part is Definition/Proposition 3.6, not Theorem 2.9 |
| §0.1, `A ↦ Mod_A(C)`, right adjoint `End(1)` | Theorem 3.11, p. 27 | (e) | same, with "a map in `Pr^L_κ`" stated |
| §0.1, `1Pr`, `(n+1)Pr`, `0Pr = Ani`, embeddings | paragraph after Example 3.12, p. 27 | (f) | more general: colimit preservation, the `nRex` description |
| §0.1, law citing Example 3.12 | Example 3.12, p. 27 | (e2) | same |
| §0.1 Checks: `D(k)`, `ℚ_p[x]`, size | Remark 2.8, p. 18 | Checks of (e), (a) | same |
| §0.4, ambidexterity criterion | Proposition 4.4, p. 31 | (i) | restricted: objects of `nPr`, `n ≥ 3`, not an arbitrary (∞,3)-category |
| §0.2 proof route, "Gest Lemma 6.3" | Lemma 6.3, p. 49 | (g2), (g3) | exact form corrected (item 8 above) |
| Conventions, "Gestalten" | paragraph after Theorem 7.1, p. 60 | conventions | more general: every regular κ; RationalAnalyticPrismatization keeps its own κ |

### Boundaries (belonging to the Parts named; not deferred work; no target rests on them)

- The underlying (∞,n)-category of a presentable n-category through iterated enrichment (Ste20 Theorem 1.1.2,
  Corollary 1.1.4), and the (∞,n+1)-category `nPr`: EnrichedCategoryTheory and ModelsOfHigherCategories, with
  TwoCategoryTheory. Aok25 Theorem D (Theorem 3.9) rests on Heine's enriched comparison (Aok25 Theorem 3.4) and is
  therefore not a target here.
- Limits, colimits and adjunctions in `nPr`, `n ≥ 2`, as (∞,n+1)-categorical statements, including the
  passage-to-adjoints property and the ambidexterity of limits and colimits along adjointable diagrams (Ste20
  Theorem 1.3.3, Proposition 5.5.10): TwoCategoryTheory and FibrationsLaxLimitsAndMates. This ambidexterity is a
  different statement from (i), and the README must label the two apart. Aok25 Theorem C rests on Ste20 Proposition
  5.5.10 (Aok25 Lemma 4.19), so it is named as a boundary, not a target.
- The ambidexterity criterion in an arbitrary (∞,3)-category: HigherCategories (ModelsOfHigherCategories,
  TwoCategoryTheory).
- The general theory of the tensor product of presentable ∞-categories (`C ⊗ D ≃ Fun^R(Cᵒᵖ, D)`, its internal Hom,
  idempotent algebras and smashing localizations of `Pr^L`, `Mod_{Sp}(Pr^L) ≃ Pr^L_st`):
  TensorProductsOfPresentableCategories.
- Dualizable and compactly assembled presentable ∞-categories in general, rigidity, colimits of dualizable
  categories (Gest Appendix to Lecture IV, Lemma 4.11): LinearAndDualizableCategories. Duality in monoidal
  ∞-categories beyond the definition, and Day convolution in general: MonoidalConstructions.
- Stefanich rings, `StRing`, n-affine and higher maps, and Gestalten: StefanichRings and Gestalten. The categories
  `nPr_A` of an E∞-ring (Gest Definition 1.17, Lecture IV) are Stefanich rings of affine schemes and belong there.
  Gest Proposition 4.1 and Corollaries 4.6–4.7 may appear here only as Checks.

None of these roadmaps exists on main, in an open pull request or on the board (searched 2026-12-11).

### Relation to open pull requests and board targets (not on main)

- #2270 (InfinityCategoryTheory family, HTT-based), Part PresentableInfinityCategories §5.3–§5.5, plans `Pr^L_κ`,
  `Pr^R_κ`, the equivalence `Cat∞(K) ≃ Pr^L_κ` and presentability of `Pr^L_κ` (HA Lemma 5.3.2.9). That plan has
  no tensor product: its Scope puts the tensor product of presentable ∞-categories outside that family.
- #5273 (Kerodon-based) lists AccessibleAndPresentable as a planned Part 7 and says it supersedes #2270.
- Neither is on main or in the merge order, and the operator's decision is that this roadmap is written on main's
  foundations. So (a), the additive part of (b), and the presentability in (c) are stated here on EnhancedDerivedSheaves'
  carriers. The README records the coincidence with #2270 §5.3.1 and §5.5.1, and keeps these statements in one
  section, so that ownership can move to the family by a citation if a Part of it lands first.
- TARGET-AdjointFunctorsAndLocalizations (#31090), export (a), compares the homotopy 2-category of ∞-categories
  (Mathlib `SSet.QCat.bicategory`) with adjunctions of ∞-categories. It shares only that carrier with (h). The bridge
  Check of (l4) compares with it once it is a roadmap. There is no overlap to merge.

### Binding design notes (the filed traps, as verified)

- Sizes. `PrL` is very large and not locally small (`Map_{PrL}(Ani, C) ≃ C`). `Pr^L_κ` is locally small
  (`Map(Ani, C) ≃ (C^κ)^≃`) (Gest Remark 2.8). Never mix the two in one statement. Keep EnhancedDerivedSheaves'
  universe bookkeeping (Conventions, "Universes and cardinals"; §E0.8; §E5:presentability.5). State
  universe-polymorphically where a source enlarges universes; Stefanich's enlargement is a pair of Lean universes.
- Choose the κ-tower as the definition. Stefanich's and Aoki's versions are compared by the theorems of (k) only.
- Underlying ∞-category versus 2-categorical structure. The mapping anima of the underlying ∞-category of an object
  of `(n+1)Pr`, `n ≥ 1`, are cores of the κ-compact parts of its internal Homs. Adjunctions "in M" are stated in
  `h₂M` or `h₂^κM` (h), never in the underlying ∞-category, which has only invertible 2-cells.
- Two ambidexterities: (i) versus the boundary statement above; label them apart.
- Indexing as in the notes: an object of `nPr` is a presentable (∞,n)-category; `nPr` is the unit of `(n+1)Pr`;
  `End_{(n+1)Pr}(1) ≃ nPr`.
- Where RationalAnalyticPrismatization's restatement and the notes differ, follow the notes. Items 4 and 8 above are
  the two differences found.

## Final targets

Labels follow the filed exports. The layer order is the design's to derive. The dependencies force (a), (b), (c),
(j) before (d), (e); these before (f), (g); (h) after (d4) and (f); (i) after (h); (k) after (f); (l) last.

**(a) `Pr^L_κ` and change of κ.** For a regular cardinal κ, `Pr^L_κ` is the subcategory of `PrL`
(EnhancedDerivedSheaves §E5:presentability.2) defined as follows. Its objects are the κ-compactly generated
∞-categories: presentable and κ-accessible in the sense of EnhancedDerivedSheaves §E0.8, equivalently generated
under small colimits by a set of κ-compact objects. Its morphisms are the κ-good functors: colimit-preserving and
κ-compact-preserving, equivalently with right adjoint preserving κ-filtered colimits (EnhancedDerivedSheaves
§E5:presentability.3). Locators: Gest Definition 2.7 (p. 18); HTT Definition 5.5.7.1 and Notation 5.5.7.7 (printed
pp. 501, 503); HA Notation 5.3.2.8 (p. 900).
- (a1) `Pr^L_κ` is locally small with `Map(Ani, C) ≃ (C^κ)^≃`. Its mapping anima are unions of components of those
  of `PrL`, so the forgetful functor is faithful and not full (Gest Remark 2.8). Check: `PrL` is not locally small.
  Check: `X ↦ X × A` on Ani, A an infinite set, is in `PrL` and not in `Pr^L_ℵ₀`.
- (a2) Passing to right adjoints restricts to `Pr^L_κ ≃ (Pr^R_κ)^op`, where `Pr^R_κ` has the κ-compactly
  generated ∞-categories and the limit-preserving functors that preserve κ-filtered colimits (HTT Proposition
  5.5.7.2, Definition 5.5.7.5, Notation 5.5.7.7; Gest Corollary 3.2, p. 21).
- (a3) Change of κ. For regular κ ≤ λ there is the inclusion `Pr^L_κ ⊆ Pr^L_λ` (symmetric monoidal once (b)
  holds). For n ≥ 1, `nPr_κ → nPr_λ` is the induced base change. These preserve μ-compact objects for κ ≤ λ ≤ μ
  (Aok25 Definition 1.2, Example 4.5, Remark 2.9). Check: for κ < λ the only κ-compact object of `Pr^L_λ` is 0
  (Aok25 Proposition 2.12).

**(b) Gabriel–Ulmer duality, multiplicative form, internal Hom.**
- (b1) For every regular κ, `C ↦ C^κ` is a fully faithful functor from `Pr^L_κ` to the ∞-category of
  ∞-categories with κ-small colimits and κ-small-colimit-preserving functors. Its essential image is the essentially
  small idempotent-complete ones, and `Ind_κ` (GeneralizedCohomology §2.11) is the inverse. For κ > ℵ₀,
  idempotent completeness is automatic. Locators: HTT Propositions 5.5.7.8, 5.5.7.10, Remark 5.5.7.9 (printed
  pp. 503–504); HA Lemma 5.3.2.9(1), Remark 5.3.2.10 (p. 900); Ara26 Corollary B.6; Gest proof of Theorem 2.9 with
  its footnote 9 (p. 19). Both directions are to be functors. Check at κ = ℵ₀: the finite spectra of even Euler
  characteristic and all finite spectra have the same `Ind` (the Check of GeneralizedCohomology §2.11), so
  idempotent completeness cannot be dropped.
- (b2) For every regular κ:
  - `Pr^L_κ` with Lurie's tensor product is a symmetric monoidal subcategory of `PrL`
    (EnhancedDerivedSheaves *presentableTensor*).
  - The κ-compact objects of `C ⊗ D` are generated under κ-small colimits by tensors of κ-compact objects.
  - ⊗ preserves small colimits in each variable.
  - `Ind_κ : Cat∞(K)^⊗ → (Pr^L_κ)^⊗` is a symmetric monoidal equivalence, K the κ-small simplicial sets with
    `Idem`.

  Locators: HA Lemma 5.3.2.11(1)–(4) (p. 901); Gest Definition/Proposition 3.6 (p. 25). For uncountable κ, `Ind_κ`
  is a symmetric monoidal equivalence from `Cat∞(κ)^⊗` with inverse `(−)^κ`, and it induces the equivalence of
  `CAlg(Pr^L_κ)` with essentially small symmetric monoidal ∞-categories with κ-small colimits preserved by ⊗
  separately (Ara26 Theorem B.8(2), Corollaries B.10–B.11; Remark B.9 says why ℵ₀ is excluded there).
- (b3) `Pr^L_κ` is closed. The internal Hom is `Ind_κ Fun^{Rex_κ}(C^κ, D^κ)`, and its comparison map to
  `Fun^L(C, D)` is an equivalence when C is κ-compact in `Pr^L_κ` (Gest Proposition 3.8, p. 26). Check: for C the
  coproduct in `Pr^L_κ` of a set I of copies of Ani with `|I| ≥ κ`, and D = Ani, the two Homs are the product in
  `Pr^L_κ` and the naive product, which differ (Gest Example 3.5 (1κ), p. 23).

**(c) `Pr^L_κ` inside itself.**
- (c1) For every regular κ, `Pr^L_κ` is κ-compactly generated, and with (b2) it is an object of `CAlg(Pr^L_κ)`
  (Aok25 Proposition 2.3; Gest Theorem 2.9 and Fact 1.14, pp. 12, 19; presentability HA Lemma 5.3.2.9(2)). Proof
  route as in the sources: the forgetful functor from `Rex_κ` to `Cat∞` is monadic (EnhancedDerivedSheaves
  *barrBeckLurie*; Aok25 Proposition 2.7) and preserves κ-filtered colimits (HTT Proposition 5.5.7.11; Aok25
  Lemma 2.5). At κ = ℵ₀, idempotent completion enters (Aok25 proof of Proposition 2.3).
- (c2) `Pr^L_κ` is a κ-compact object of itself if and only if κ is not a limit cardinal (Gest Proposition 2.11,
  p. 19). For successor κ, `Rex_κ^κ` is a κ-compact object of `Rex_κ` (Corollary 2.12, p. 20). Check: for an
  uncountable limit κ, `Pr^L_κ` is the κ-filtered (not κ-small) colimit of the `Pr^L_λ`, λ < κ (sketch of
  Proposition 2.11). The notes give only a sketch (see Risks).

**(j) Limits and colimits in `Pr^L_κ`.**
- (j1) `Pr^L_κ` has small limits, computed by the forgetful functor to `Cat∞` through (b1). For uncountable κ, the
  inclusion into `PrL` preserves and creates κ-small limits. Locators: Gest Proposition 3.3 (p. 21); Ste20 Lemma
  5.5.5; Aok25 Propositions 3.1–3.2, whose bounds are optimal (Remark 3.3).
- (j2) `Pr^L_κ` has small colimits and the inclusion into `PrL` preserves them. The colimit of a small diagram
  `K → Pr^L_κ` is the limit in large `Cat∞` of the diagram of right adjoints `Kᵒᵖ → Pr^R_κ`, which preserve
  κ-filtered colimits. Locators: HA Lemma 5.3.2.9(3); HTT Theorem 5.5.3.18, Proposition 5.5.7.6, Corollary
  5.5.3.4; Gest Theorem 3.4 (p. 23); EnhancedDerivedSheaves *presentable_limit_right*. This is the n = 1 case of
  the plan's limits and colimits in `nPr`.
- (j3) The coproduct in `Pr^L_κ` of a set-indexed family is the naive product. The product is
  `Ind_κ(∏ C_i^κ)`. They agree for `|I| < κ` (Gest Example 3.5 (1κ), (2κ), p. 23). Check: for `|I| ≥ κ` the
  terminal object of `∏_I Ani` is not κ-compact, so the product differs from the naive product. Check: a sequential
  colimit along fully faithful morphisms of `Pr^L_κ` is not the union in `Cat∞` (the third Check of
  RationalAnalyticPrismatization §0.2 is the motivating instance).

**(d) Algebras and modules in `C ∈ CAlg(Pr^L_κ)`.** Here C is κ-compactly generated symmetric monoidal with ⊗
κ-good in each variable and unit κ-compact (Gest p. 26).
- (d1) For `A ∈ Alg(C)`, `LMod_A(C)` is κ-compactly generated with κ-good free functor (Aok25 Lemma 2.1; HA Lemma
  5.3.2.12(3)–(4) for the large-κ form). For `A ∈ CAlg(C)`, `Mod_A(C) ∈ CAlg(Pr^L_κ)` and `C → Mod_A(C)` is
  symmetric monoidal and κ-good (Aok25 Lemma 2.2). This is EnhancedDerivedSheaves *moduleObjects*, which applies
  because C is presentably symmetric monoidal.
- (d2) `CAlg(C)` is κ-compactly generated: presentable by HA Corollary 3.2.3.5 (pp. 366–367), generated by free
  algebras on κ-compact objects, and the forgetful functor preserves κ-filtered colimits. In particular
  `CAlg(Pr^L_κ)` is presentable and κ-compactly generated; this is the plan's L2 item 1. The design states the κ for
  which each claim is proved.
- (d3) `Mod_C(Pr^L_κ)` with the relative tensor product `⊗_C` and unit C is an object of `CAlg(Pr^L_κ)` (Gest
  Definition 3.9, p. 27; (d1) for `Pr^L_κ` and A = C). `CAlg(Mod_A(C)) ≃ CAlg(C)_{A/}`, compatibly with module
  categories (Gest pp. 26, 29; the design locates the HA statement).
- (d4) For `D ∈ Mod_C(Pr^L_κ)` and `X, Y ∈ D`, there is an internal Hom `Hom_D(X, Y) ∈ C` with universal map
  `Hom_D(X, Y) ⊗ X → Y`. It exists by the adjoint functor theorem (EnhancedDerivedSheaves §E3.2). It comes with
  composition and unit maps, coherently associative, and is functorial for morphisms of `Mod_C(Pr^L_κ)` (Gest
  Remark 3.10, p. 27). Only the structure that (h) needs is built; enriched ∞-categories are a boundary.

**(e) Module categories of commutative algebras.**
- (e1) `A ↦ Mod_A(C)` is a fully faithful functor `CAlg(C) → CAlg(Mod_C(Pr^L_κ))` with right adjoint
  `D ↦ End_D(1)`. It is a morphism of `Pr^L_κ`: colimit-preserving and κ-good, equivalently `End_{(−)}(1)` preserves
  κ-filtered colimits. It preserves finite coproducts, `Mod_{A⊗B} ≃ Mod_A ⊗_C Mod_B`. It is natural in C along
  morphisms of `CAlg(Pr^L_κ)`, acting by base change. Locators: Gest Theorem 3.11 (p. 27); HA Corollary 4.8.5.21
  with its essential-image criterion (a)–(e), Theorem 4.8.5.11, Remark 4.8.5.12 (pp. 749–755); Aok25 Lemma 2.11.
  See Generality item 5 on "morphism in `CAlg(Pr_κ)`".
- (e2) For `B, B′ ∈ CAlg(C)_{A/}`, `Mod_B(C) ⊗_{Mod_A(C)} Mod_{B′}(C) ≃ Mod_{B⊗_A B′}(C)`, naturally (Gest
  Example 3.12, p. 27: the image of a pushout under (e1)). This is compared with EnhancedDerivedSheaves
  *categoricalModuleBaseChange*. Checks, taken over from RationalAnalyticPrismatization §0.1:
  - The endomorphisms of the unit of `Mod_{D(k)}(1Pr)` are `D(k)`; those of the unit of `1Pr` are Ani.
  - For B = B′ = `ℚ_p[x]` over `ℚ_p`, the relative tensor product of module categories is `D(ℚ_p[x, y])`, not the
    product.

**(f) The tower.**
- (f1) For every regular κ: `0Pr = Ani`, `1Pr = Pr^L_κ`, `(n+1)Pr = Mod_{nPr}(1Pr) ∈ CAlg(1Pr)`. The forgetful
  functors `(n+1)Pr → kPr` are right adjoint to the symmetric monoidal functors induced by `Ani → 1Pr`. `nPr` is the
  unit of `(n+1)Pr`, and `End_{(n+1)Pr}(1) ≃ nPr`. Locators: Gest Definition 1.15 (p. 12), the paragraph after
  Example 3.12 (p. 27), Remark 4.3 (p. 31); Aok25 Definition 1.2.
- (f2) The embeddings `C ↦ Mod_C(nPr)`, `CAlg(nPr) → CAlg((n+1)Pr)`, are fully faithful, with right adjoints
  `End(1)`, and are morphisms of `Pr^L_κ`. This is (e1) for C = nPr, including n = 0 with `CAlg(Ani)` the
  commutative monoids in anima (Gest p. 27, Definition 6.1 and its footnote, p. 47; Aok25 Remark 2.10).
- (f3) The form of "`Mod_{(−)}` commutes with colimits" that StefanichRings needs:
  - Every sequential diagram of morphisms of `Pr^L_κ` has a colimit in `Pr^L_κ`, which is the limit in `Cat∞` along
    the right adjoints ((j2)). In particular this holds for `CAlg(Ani) → CAlg(1Pr) → CAlg(2Pr) → ⋯`. The object
    `StRing` itself is StefanichRings'.
  - Each embedding sends colimits of algebras to colimits, and pushouts to relative tensor products ((e2)).
- (f4) For κ a successor cardinal: put `1Rex_κ^κ = Rex_κ^κ` and `(n+1)Rex_κ^κ = Mod_{nRex_κ^κ}(Rex_κ^κ)`. Then
  `(nPr)^κ ≃ nRex_κ^κ` and `nPr ≃ Ind_κ(nRex_κ^κ)`, and the embeddings restrict to κ-compact objects. There is no
  description of the κ-compact level as a limit along right adjoints, because `End(1)` does not preserve κ-compact
  objects. Locators: Gest Remark 3.16 (p. 28), with Corollary 2.12; Aok25 Remark 2.9. The displayed formula in
  Remark 3.16 is garbled (see Risks); this is the intended reading, to be checked.

**(g) Dualizable objects.**
- (g1) Definition only. In a symmetric monoidal ∞-category (EnhancedDerivedSheaves §E5:abstract.1), X is dualizable
  if a pairing `X^∨ ⊗ X → 1` extends to a duality datum in the homotopy category. Equivalently, the pairing exhibits
  exponentials. The anima of duality data is equivalent to the core of the dualizable objects. Symmetric monoidal
  functors preserve dualizable objects, and dualizability is detected in limits. Locators: HA Definition 4.6.1.7,
  Lemmas 4.6.1.6 and 4.6.1.10, Proposition 4.6.1.11, Remark 4.6.1.12 (pp. 617–620).
- (g2) General content of Gest Lemma 6.3. Let `F : C → D` be a symmetric monoidal morphism of `CAlg(Pr^L_κ)` whose
  right adjoint G has unit `1 → G(1)` an equivalence. Then F is fully faithful on dualizable objects of C, and on
  κ-filtered colimits in C of dualizable objects (Gest Lemma 6.3 and its proof, p. 49).
- (g3) For uncountable κ, `V ∈ CAlg(Pr^L_κ)` and `R ∈ CAlg(V)` κ-compact, `Mod_R(V)` is self-dual in
  `Mod_V(Pr^L_κ)`, with evaluation and coevaluation built from the multiplication and the diagonal. This is the
  general form of Gest Corollary 4.7 (p. 32), proved there for countably presented maps of E∞-rings. In
  `Mod_V(PrL)` every `Mod_R(V)` is dualizable (HA Remark 4.8.4.8, p. 737, in the presentable setting). For arbitrary
  R, `Mod_R(V)` is the κ-filtered colimit in `Mod_V(Pr^L_κ)` of the `Mod_{R_i}(V)` over κ-compact `R_i → R`, by
  (e1). Uncountability is used because κ-compact commutative algebras must be κ-compact objects of V. The design
  verifies the exact hypotheses.

**(h) Homotopy bicategories.** Let n ≥ 2 and M ∈ nPr. Then `Hom_M(X, Y) ∈ (n−1)Pr` is the internal Hom of the
`(n−1)Pr`-action ((d4)). `h₂M` is a Mathlib `CategoryTheory.Bicategory` with:
- objects the objects of M;
- 1-cells X → Y the objects of `Hom_M(X, Y)`;
- 2-cells `f ⇒ g` the path components of the mapping anima of `Hom_M(X, Y)` when n = 2, and the equivalence classes
  of objects of `Hom_{Hom_M(X,Y)}(f, g) ∈ (n−2)Pr` when n ≥ 3;
- composition, identities, associators and unitors from (d4).

A morphism of `nPr` induces a pseudofunctor. `h₂^κM` is the locally full sub-bicategory on the 1-cells that are
κ-compact objects of `Hom_M(X, Y)`; it is closed under composition and contains the identities (Generality item 7).
"F has a right (left) adjoint in M" means an adjunction in `h₂M`, respectively in `h₂^κM`
(`CategoryTheory.Bicategory.Adjunction`; Gest Definition 4.2 with Remark 4.3, pp. 30–31). The design states the
comparison: a κ-compact F has a right adjoint in `h₂^κM` iff it has one in `h₂M` whose 1-cell is κ-compact.

Checks:
- Level one, M = `Mod_V(1Pr)`, V ∈ CAlg(1Pr). A V-linear κ-good F has a right adjoint in `h₂^κM` exactly when its
  right adjoint is colimit-preserving, V-linear (the canonical lax structure is strict) and preserves κ-compact
  objects. This refines RationalAnalyticPrismatization §0.3 ("a colimit-preserving, V-linear right adjoint") by
  the κ-condition (Gest Proposition 4.1, p. 30; proof of Proposition 6.2, p. 48). When V is generated under
  colimits by dualizable objects, V-linearity of the right adjoint is automatic (Ste20 Proposition 5.5.3).
- For `h₂M`, the 1-cells are objects of the internal Hom of (b3)'s V-linear analogue. When the source is κ-compact
  they are V-linear colimit-preserving functors; the design determines the general case.
- `h₂^κ(1Pr)` is the locally full sub-bicategory of the homotopy bicategory of large quasicategories (Mathlib
  `SSet.QCat.bicategory`) on κ-compactly generated categories and κ-good functors. Adjunctions in it are the
  adjunctions of ∞-categories with both functors κ-good.
- AnalyticStacks §0.7 is the precedent for building a homotopy bicategory as a Mathlib bicategory (compare only).

**(i) Ambidexterity criterion.** Let n ≥ 3, M ∈ nPr, and F : X → Y a 1-cell of `h₂M` (respectively `h₂^κM`).
Suppose F has a right adjoint `F^R` with unit η and counit ε, such that η has a right adjoint in
`h₂(End_M(X))` and ε has a right adjoint in `h₂(End_M(Y))`, where `End_M(X) = Hom_M(X, X) ∈ (n−1)Pr`. Then `F^R` is
also left adjoint to F, with unit `ε^R` and counit `η^R`. The converse and dual forms hold, with a canonical
identification `F^L ≅ F^R` (Gest Proposition 4.4 (i) ⇔ (ii) and Remark 4.5, p. 31; the notes state it for an
arbitrary (∞,3)-category). The proof needs only that taking right adjoints in `h₂` is compatible with vertical
composition, and that whiskering, being induced by morphisms of `(n−1)Pr`, gives pseudofunctors. Checks:
- the identity 1-cell;
- the warning of Remark 4.5, that η and ε must have adjoints of the same type;
- the instance of Gest Corollary 4.6 for the fold map `A → A × A`, where the product is two-sided adjoint to the
  diagonal;
- at level two the criterion does not apply: for `k → k[x]`, `− ⊗ k[x]` has a right adjoint but no left adjoint
  (RationalAnalyticPrismatization §0.4, second Check).

**(k) Sizes.**
- (k1) Aoki's presentable n-categories are `nPr = colim_κ nPr_κ`, along the change-of-κ functors of (a3) (Aok25
  Definition 1.2, Remarks 2.8–2.9).
- (k2) Aok25 Theorem A, proved as Theorem 2.18. For any enlargement of the universe, `colim_κ nPr_κ` is equivalent to
  Stefanich's `nPr^L`, the iterated κ₀-compact module categories in `Ĉat^cocompl` (Ste20 Definition 1.1.1,
  Definition 5.2.2, Proposition 5.1.4 = Aok25 Proposition 2.15, Definition 2.17). So Stefanich's definition does not
  depend on the enlargement.
- (k3) Stefanich's Conjecture 5.5.1 (`nPr^L` has small limits) fails for n = 2. There is a diagram in 2Pr without a
  pullback (Aok25 Theorem B, Theorem 4.14 and Section 4). Contrast Check: each `nPr_κ` is κ-compactly generated by
  (c), (d), so it has all small limits (EnhancedDerivedSheaves §E3.2). The fixed-κ tower avoids the failure (Aok25
  Remark 1.14).

**(l) Bridges.**
- (l1) The inclusion `Pr^L_κ ⊆ PrL` is symmetric monoidal for EnhancedDerivedSheaves' tensor product. Every
  presentably symmetric monoidal C in EnhancedDerivedSheaves' sense lies in `CAlg(Pr^L_κ)` for some uncountable κ,
  with every `RMod_A(C)` κ-compactly generated and κ-good action (HA Lemma 5.3.2.12). So *moduleObjects* agrees with
  (d1) for such κ. `Mod_V(Pr^L_κ)` is compared with AnalyticStacks' `Pr^L_V = Mod_V(Pr^L)` (AnalyticStacks
  Conventions, §7.3).
- (l2) `Mod_C(Pr^L_κ) → Mod_C(PrL)` is symmetric monoidal for the relative tensor products, compatibly with
  *categoricalModuleBaseChange*.
- (l3) Stable case. Let `Pr^L_{κ,st}` be the stable objects of `Pr^L_κ` with EnhancedDerivedSheaves' stable tensor
  product, unit Sp; it is defined without `Mod_{Sp}(Pr^L)`, which is a boundary. Dualizable in `Pr^L_{κ,st}` implies
  *IsDualizablePresentable* (EnhancedDerivedSheaves §E5:presentability.4). The converse holds exactly for the
  κ-compact objects of `(Pr^L_st)^dual`, for uncountable κ (Gest Theorem 4.19, p. 38, attributed to Efimov and
  Ramzi). Check: for a set I with `|I| ≥ κ`, `∏_I Sp` is compactly generated, hence dualizable in `Pr^L_st`. It is
  the κ-filtered colimit in `Pr^L_{κ,st}` of the `∏_J Sp`, J ⊆ I κ-small, along extension by zero, and is not a
  retract of any of them. So it is not κ-compact, hence not dualizable in `Pr^L_{κ,st}`.
- (l4) `h₂^κ(1Pr)` is compared with `SSet.QCat.bicategory`, and with TARGET-AdjointFunctorsAndLocalizations' export
  (a) once that is a roadmap.

**Suggested.lean.** Expected: none of these headline statements is statable at the pins. Tau Ceti's quasicategory
library has:
- `SSet.HasCardinalFilteredColimits`, `SSet.HasColimitsOfSize`, `SSet.IsLocallySmall`;
- `SSet.catInfty`, `SSet.spaces`;
- `SSet.SymmetricMonoidal`, `SSet.InfinityOperad`.

It has no κ-compact objects, no `Ind_κ`, no CAlg or Mod and no `PrL`. Mathlib has `CategoryTheory.Bicategory`,
`CategoryTheory.Bicategory.Adjunction`, `SSet.QCat.bicategory` and the 1-categorical
`CategoryTheory.IsCardinalLocallyPresentable`, which is not the theorem. The design checks the pins. If nothing is
statable, it says so in the header, as RationalAnalyticPrismatization's does.

## Suppliers

On main (no supplier is later in the merge order):
- **EnhancedDerivedSheaves:**
  - §E0.2–§E0.5: equivalences, functor ∞-categories, limits and colimits, `Cat∞`, Spaces, local smallness.
  - §E0.8: κ-filtered colimits, *IsKappaCompact*, *IsKappaAccessible*, *IsPresentable*, presheaves and accessible
    localizations.
  - §E3.2: representability, *adjointFunctorTheorem*, accessible localization.
  - §E5:abstract.1–.2: symmetric monoidal ∞-categories, ∞-operads, *operadicAlgebras*, *leftModuleObjects*,
    *moduleObjects*.
  - §E5:abstract.5: *barrBeckLurie*.
  - §E5:presentability.1: compact objects, Ind comparisons.
  - §E5:presentability.2: *PrL*, *PrR*, `PrL ≃ PrRᵒᵖ`, *presentable_limit*, *presentable_limit_right*,
    *presentableTensor*, *categoricalModuleBaseChange*.
  - §E5:presentability.3: *rightAdjoint_preservesKappaFiltered_iff*.
  - §E5:presentability.5: *spacesUniverse_comparison*.
- **GeneralizedCohomology §2.11:** space-valued presheaves and `Ind_κ` with its universal property and the
  compact-representable comparison; monoidal Ind and Day convolution on presheaves; relative adjunctions over
  `N(Fin_*)` (the right adjoint of a symmetric monoidal functor is lax symmetric monoidal); nested universes.
- **Mathlib:** `CategoryTheory.Bicategory`, `CategoryTheory.Bicategory.Adjunction`, `SSet.QCat.bicategory`.
- **Tau Ceti:** used through EnhancedDerivedSheaves; its quasicategory library, as listed for Suggested.lean.

Compare, do not consume:
- EnhancedDerivedSheaves §E5:presentability.4 (the stable bridge (l3));
- AnalyticStacks §0.7 (precedent for (h); Generality item 9);
- MotivesAndAlgebraicCyclesPartII §0.1 (compactly assembled categories without stability);
- RefinedTraceMethods §4.1 (relative dualizable categories);
- #2270 PresentableInfinityCategories §5.3–§5.5 (open pull request).

Nothing is consumed from RationalAnalyticPrismatization.

## Consumers

- **StefanichRings and Gestalten** (planned Parts of the family): `StRing` as the colimit of (f3), Proposition
  6.2's full faithfulness via (g2)–(g3), n-prim, n-suave and the higher maps via (h)–(i).
- **RationalAnalyticPrismatization:** §0.1 replaced by (a)–(f); §0.2's route cites (g2)–(g3); §0.3's adjoints and
  the level-one Check cite (h); §0.4's ambidexterity criterion cites (i). This is a separate change to that roadmap;
  it is later in the merge order (`merge-order/ORDER.txt`, position 417).
- **AnalyticStacks §§7.2–7.3:**
  - `Pr_{D,S} = Mod_{D(S)}(Pr^L_κ)`, `CAlg(Pr_{D,S})` and `1Aff_V` via `A ↦ Mod_A(V)` cite (d), (e).
  - The `Pr^L`-enrichment by internal Homs and "adjoint in `Pr_X`" cite (d4), (h).

  For AnalyticStacks to cite this roadmap, this roadmap must come before it in the merge order (AnalyticStacks is
  at position 363 of `merge-order/ORDER.txt`). That is why nothing here is consumed from AnalyticStacks.
- Later Parts of the family: TensorProductsOfPresentableCategories, LinearAndDualizableCategories and
  TwoCategoryTheory start from (a)–(c), (g1), (h).

## Sources

All read legally and recorded in `packages/PresentableNCategories/sources.toml`. All are certified.

- **Gest:** P. Scholze, *Geometry and Higher Category Theory*, lecture notes on joint work with G. Stefanich,
  author page (people.mpim-bonn.mpg.de/scholze/Gestalten.pdf), preface February 2026, 121 pages, no arXiv version.
  Printed pages equal PDF pages. Used:
  - Definitions 1.15, 2.7; Remark 2.8; Theorem 2.9; Proposition 2.11; Corollary 2.12;
  - Corollary 3.2; Proposition 3.3; Theorem 3.4; Example 3.5; Definition/Proposition 3.6; Proposition 3.8;
  - Definition 3.9; Remark 3.10; Theorem 3.11; Example 3.12; Remark 3.16;
  - Proposition 4.1; Definition 4.2; Remark 4.3; Proposition 4.4; Remark 4.5; Corollaries 4.6–4.7;
  - Theorem 4.19; Lemma 6.3; the unnumbered paragraphs on p. 27 (the tower) and p. 60 (change of cardinal).

  RationalAnalyticPrismatization's numbering agrees with this file.
- **Aok25:** K. Aoki, *Higher presentable categories and limits*, arXiv:2510.13503v1 (open repository). Used:
  - Definition 1.2; Conjecture 1.3; Theorems A–D; Remark 1.14;
  - Lemmas 2.1–2.2, 2.5, 2.11; Propositions 2.3, 2.7, 2.12, 2.15; Remarks 2.8–2.10; Definition 2.17; Theorem 2.18;
  - Propositions 3.1–3.2; Theorem 4.14; Lemmas 4.18–4.19.
- **Ste20:** G. Stefanich, *Presentable (∞,n)-categories*, arXiv:2011.03035v1 (open repository). Used: Definition
  1.1.1, Theorem 1.1.2 (boundary), Remark 1.1.3, Proposition 5.1.4, Definition 5.2.2, Conjecture 5.5.1, Proposition
  5.5.3, Lemma 5.5.5.
- **HA:** J. Lurie, *Higher Algebra*, author version of 18 September 2017 (author page); printed page = PDF page.
  Used: Corollary 3.2.3.5; §4.6.1 (Definition 4.6.1.7, Lemmas 4.6.1.6, 4.6.1.10, Proposition 4.6.1.11, Remark
  4.6.1.12); Proposition 4.8.1.15; Remark 4.8.4.8; Theorem 4.8.5.11; Remark 4.8.5.12; Corollary 4.8.5.21; Notation
  5.3.2.8; Lemmas 5.3.2.9, 5.3.2.11, 5.3.2.12; Remark 5.3.2.10.
- **HTT:** J. Lurie, *Higher Topos Theory*, author version of 9 April 2017 (author page); printed pages run 18
  behind PDF pages. Used: Corollary 5.5.3.4; Proposition 5.5.3.13; Theorem 5.5.3.18; Definitions 5.5.7.1, 5.5.7.5;
  Propositions 5.5.7.2, 5.5.7.6, 5.5.7.8, 5.5.7.10, 5.5.7.11; Notation 5.5.7.7; Remark 5.5.7.9.
- **Ara26:** K. Arakawa, *On the equivalence of two approaches to multiplicative homotopy theories*,
  arXiv:2603.23018v2 (open repository). Used: Appendix B (Corollary B.6, Theorem B.8, Remark B.9, Corollaries
  B.10–B.11).

No text was missing, so no references request was made. Gest's sources that the design may want are open:
- Ramzi, *Dualizable presentable ∞-categories*, arXiv:2410.21537, for Gest Theorem 4.19 and Lemma 4.11;
- Efimov, arXiv:2405.12169;
- Campion's Zulip message [Cam22] is not a citable source: Theorem 2.9 is cited through Aok25 Proposition 2.3.

## Risks

- **Foundations far above the pins.** The pins have quasicategorical colimit predicates, symmetric monoidal
  ∞-categories and ∞-operads. Every carrier this roadmap stands on (κ-compact objects, `PrL`, the tensor product,
  CAlg and Mod, Barr–Beck–Lurie, `Ind_κ`) is a planned target of EnhancedDerivedSheaves or GeneralizedCohomology
  §2.11, not a library declaration. Suggested.lean is expected to state nothing.
- **Sketched results.** Gest Proposition 2.11 (when `Pr^L_κ` is κ-compact in itself) is given only as a sketch, and the
  notes leave the case κ = ℵ₀ to a separate argument they do not write out. Corollary 2.12 and the `nRex` description (f4) rest
  on it. The design must supply a proof route for successor κ (the sketch's presentation of `Rex_κ` by initial
  objects, pushouts and λ-fold coproducts) or restrict (f4) accordingly.
- **Garbled formula.** Gest Remark 3.16 prints `(nPr^L_κ)^κ = Ind_κ(nRex^κ_κ)`. The intended statement must be fixed
  by the design ((f4) records the reading `(nPr)^κ ≃ nRex_κ^κ`).
- **Loose source claims.** Aok25 Lemma 2.11 and Remark 2.10 call `Mod_{(−)}(C)` a morphism in `CAlg(Pr_κ)`; see
  Generality item 5. Gest calls `StRing` "symmetric monoidal κ-presentable" (Definition 3.13) for the same reason;
  that is StefanichRings' to settle.
- **Two notions of adjoint 1-morphism.** If the design builds only the filed `h₂M`, the exports will not match the
  notes' usage (κ-good 1-morphisms), and StefanichRings would have to restate them. Building both (Generality item 7)
  is required.
- **Size and universes.** `h₂M` for M ∈ nPr is a large bicategory, and `SSet.QCat.bicategory` must be taken in a
  larger universe for the (l4) comparison. (k2) needs a universe enlargement (two Lean universes). Mixing `PrL` and
  `Pr^L_κ` in one statement is the main failure mode to guard against.
- **Aoki Theorem B.** Its counterexample (Aok25 Section 4: dominant morphisms, `Dom_κ`, Proposition 4.16, Lemma
  4.17) is a substantial construction in presentable stable categories. It uses EnhancedDerivedSheaves' stable
  theory but no new foundations. It is the largest single target.
- **Versioned lecture notes.** Gest has no arXiv version and may be revised. Locators are tied to the recorded file
  (sha256 in the manifest); a revision could renumber Lemma 6.3, Proposition 4.4 and the remarks cited.
- **Ownership drift.** If an InfinityCategoryTheory Part (#2270 PresentableInfinityCategories §5.3–§5.5, or #5273's
  planned AccessibleAndPresentable) merges first, (a), the additive part of (b) and the presentability in (c) must
  move to it and be cited by section. The design should keep them in one section to make that move cheap.
