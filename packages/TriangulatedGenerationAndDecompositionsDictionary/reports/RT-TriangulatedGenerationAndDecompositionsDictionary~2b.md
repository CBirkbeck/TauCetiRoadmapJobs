<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36486#issuecomment-7787864179 -->
Red team round 2 pass b (claude) of 23f9912

Verdict: accepted

**Source independence:** 12 passages compared with 9 sources in this pass (listed under "Verified sound"), none shared beyond formulas and hypothesis lists; the closest is the 1.2 Remark against Neeman2017 Thm 2.1 (N03); largest share Kuznetsov2014, 11 of 82 locators; contents compared with Kuznetsov2014 (Sections 1–5: semiorthogonal decompositions, homological projective duality, categorical resolutions, examples of duality, small dimension): independent, only Layers 2 and 5 meet its Sections 1.1 and 3.

**Research link:** The notions are those in which Neeman (2021, 2024, 2026) states strong generation and approximability, Kuznetsov–Shinder (2025) the Fano threefold components, Krah (2024) the phantom on a rational surface, Dimitrov–Haiden–Katzarkov–Kontsevich (2014) categorical entropy, and Fargues–Scholze (2021) the decomposition along strata; rests on the README's sources, opened at the locators below.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2) survived verification in this second pass. One small correction and three
format notes follow; none blocks. The whole of
`packages/TriangulatedGenerationAndDecompositionsDictionary/README.md` (1351 lines) and
`Suggested.lean` (253 lines) was read. The package makes no supplier addition (`additions.json` is
`{"additions": []}`) and declares no gap. The pull request changes only the package folder.

Source independence: 12 passages compared with 9 sources in this pass (listed under "Verified sound"), none shared beyond formulas and hypothesis lists; the closest is the 1.2 Remark against Neeman2017 Thm 2.1 (N03); largest share Kuznetsov2014, 11 of 82 locators; contents compared with Kuznetsov2014 (Sections 1–5: semiorthogonal decompositions, homological projective duality, categorical resolutions, examples of duality, small dimension): independent, only Layers 2 and 5 meet its Sections 1.1 and 3.

Research link: The notions are those in which Neeman (2021, 2024, 2026) states strong generation and approximability, Kuznetsov–Shinder (2025) the Fano threefold components, Krah (2024) the phantom on a rational surface, Dimitrov–Haiden–Katzarkov–Kontsevich (2014) categorical entropy, and Fargues–Scholze (2021) the decomposition along strata; rests on the README's sources, opened at the locators below.

## Round 1 remarks, checked at this head

Round 1 raised no finding; its small corrections and format notes were all applied. Each was
checked against the text at this head.

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a C01, pass b C02 (docstrings citing a passage that states something else) | repaired | `exists_tStructure_le_zero_eq_iff` now reads "for the notions: Neeman2024Acta Reminders 2.1 and 2.4, AlonsoJeremiasSouto2003 Section 1, conditions (t1)–(t3)"; `iteratedExtensionProduct_eq_top_iff` reads "for the notions: KuznetsovLunts2015 Def 2.1 for the tower form, Kuznetsov2014 Section 1.1 and BondalOrlov1995 Def 2.4 for the generation form"; `isSemiorthogonalDecomposition_rightOrthogonal_iff` cites GorchinskiyOrlov2013 Remark 1.2 and Kuznetsov2014 eq. (1) "for admissible `A`"; `exists_basis_K0_of_isFull` cites "after Def 1.5"; README 2.2(ii) reads "(for admissible A, Kuznetsov2014 Section 1.1, eq. (1)–(3))" |
| pass a C02, pass b C01 (the t-structure headline uses of Coprod(A) only Σ-stability) | repaired | README 7.1(iii): "The criterion uses of Coprod(A) only that it is closed under isomorphisms and under Σ: it is the aisle criterion for any such class, read at Coprod(A)"; the same sentence stands in the Summary, the module docstring and the theorem's docstring. Recomputed: with `le n` = {X : ΣⁿX ∈ U}, `ge n` = {X : Σ^(n−1)X ∈ U^⊥}, the fields `le_shift`, `ge_shift`, `zero'`, `le_zero_le`, `ge_one_le` of `Triangulated.TStructure` hold for Σ-stable isomorphism-closed U, and `exists_triangle_zero_one` is the right side |
| pass a C03, pass b C04 (1.1(v) proved from 7.1(i)) | repaired | 1.1(v) now carries the swindle ("valid for any class 𝒮 closed under countable coproducts, Σ and extensions … W = ∐_ℕ (X ⊕ Y) … X is the cone of the split inclusion W → X ⊕ W"), and 7.1(i) reads "by the swindle of 1.1(v)". Recomputed: X ⊕ W ≅ ∐_ℕ X ⊕ ∐_ℕ Y ≅ W; cone(a → b) ∈ {b} ⋆ {Σa} |
| pass a C04, pass b C03 (Needs lines omitting sections used) | repaired | 5.1: "*Needs:* 2.1, 3.2 (the component B_Y of the third case and the Example); … MinimalModelProgramDictionary §1.1 (Remark) and §7.2 (Example)"; 2.3: "2.1, 2.2 (Checks); EnhancedDerivedSheaves §§E0.4, E0.5, E0.7, E5:presentability.2, and §E1.3 (Checks); … VStackSheavesAndLisseCategories §VS4.3 (Remark)". One omission of the same kind remains in 4.1 (N02) |
| pass a C05 (three roadmaps on main listed as consumers) | repaired | the sentence now stands under "Narrower or neighbouring forms elsewhere" |
| pass a N01 (label of GanatraPardonShende2024 Thm 1.13) | repaired | 9.1 Remark: "Thm 1.13 (generation by cocores and linking disks)" |
| pass a N02 (sketch of 2.2(i)) | repaired | "so b ∈ A^⊥ by the long exact sequence of Hom(a′, −). Given the triangles, the same sequence shows that Hom(a′, a) → Hom(a′, X) is bijective … so b = 0 and X ≅ a" |
| pass a N03 (unused locator) | repaired | the HanlonHicksLazarev2024 entry keeps "Appendix C (pp. 59–60, footnote 10)" only |
| pass b N01 (4.1 Check repeating 4.1(ii)) | repaired | the Check is gone; 4.1(ii) carries the reason ("every object of D^b(coh(Spec k)) is a sum of shifts of O, p₂*O = O, and A is thick") |

No repair introduced an error: the new text of 1.1(v), 2.2(i), 4.1(ii) and 7.1(iii) was recomputed
(rows above and in the tables below), and the Lean statements are unchanged apart from docstrings.

## C01 — The 7.2 Remark states Neeman's theorem on D_qc,Z(X) without its hypotheses on X and Z

The Remark of 7.2 says "D_qc,Z(X) is weakly approximable and not approximable in general
(Neeman2024Acta Thm 3.2(iv), Remark 8.1)", right after a sentence about "X quasi-compact and
separated". A reader takes Z to be arbitrary and X separated. Theorem 3.2 of that paper is for X
quasi-compact and quasi-separated and Z ⊆ X closed with quasi-compact complement (Neeman2024Acta
lines 386–387, repeated at line 1650), and the paper stresses that dropping separatedness is the
point. Adding "for X quasi-compact and quasi-separated and Z ⊆ X closed with quasi-compact
complement" makes the sentence the theorem cited. Nothing stated as a target depends on it.

## N01 — A Check of 6.1 needs a nonzero ring

"A ⊕ ΣA is not presilting: Hom(ΣA, Σ¹A) = A ≠ 0" (second Check of 6.1) is said "for a ring A" of
the Check before it; for the zero ring K^b(proj A) = 0 and the object is presilting. "For a nonzero
ring A" covers it.

## N02 — The Needs line of 4.1 does not list 3.2

The Remark of 4.1 ("the residual component of the collection of the 3.1 Remark") and the Layer 4
Example ("whose residual component is a phantom") use the residual component of 3.2; the Needs line
of 4.1 lists 2.1, 2.2 and 3.1. The Layer 4 Dependencies already say "Layers 2–3". "3.2 (Remark and
Example)" on the Needs line would match the practice the other sections now follow.

## N03 — The 1.2 Remark follows the statement of Neeman2017 Thm 2.1 clause by clause

The Remark ("Let X be quasi-compact and separated, covered by open affines Spec(R_i) with each R_i
of finite global dimension. Then there are a perfect complex G and an integer n with …") has the
same three clauses in the same order as the theorem (Neeman2017 lines 1138–1140) and shares a run
of eight words with it ("Spec(R_i) with each R_i of finite global dimension"). I read it as a list
of hypotheses that leaves little freedom, so it is not raised as copying; a freer wording would
remove the question, for instance "If a quasi-compact separated scheme has an affine open cover by
spectra of rings of finite global dimension, then D_qc(X) is Coprod_n(G[−∞, ∞]) for some perfect G
and some n (Neeman2017 Thm 2.1)".

## Dependency check

Output of the dependency check for this README against the merge order:

    depcheck: 36 roadmaps, 134 edges, 0 problem(s)

No UPWARD or CYCLE line. The suppliers named are on main (DGAInfinity, EnhancedDerivedSheaves,
SchemeAndStackFoundations, VStackSheavesAndLisseCategories, and StratifiedAlgebras and TiltingTheory
in the RepresentationTheory family) or earlier in the merge order as new roadmaps
(TensorTriangularGeometryDictionary, MotivicHomotopyAndCobordismDictionary,
MinimalModelProgramDictionary). WrappedFukayaCategoriesDictionary is named only as a consumer.

## Supplier citations

Every roadmap citation of the README was opened again: on main, or at the open head for the three
new roadmaps.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | MotivicHomotopyAndCobordismDictionary §6.5(ii) | yes, open head | yes | hC of a stable quasicategory is `Pretriangulated` and `IsTriangulated` |
| 2.2 | TensorTriangularGeometryDictionary §5.2 | yes, open head | yes | Bousfield subcategory = thick with right adjoint to the inclusion; (ii) has the triangle form; the D(ℤ) negative control is there |
| 2.3 | EnhancedDerivedSheaves §E0.4 | yes, main | yes | stability of quasicategories |
| 2.3 | EnhancedDerivedSheaves §E0.5 | yes, main | yes | Cat∞ |
| 2.3 | EnhancedDerivedSheaves §E0.7 | yes, main | yes | "Limits as coCartesian sections" |
| 2.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes, main | yes | "Limits in PrL", underlying ∞-category the limit in Cat∞ |
| 2.3 (Checks) | EnhancedDerivedSheaves §E1.3 | yes, main | yes | the enhanced derived category |
| 2.3 | MotivicHomotopyAndCobordismDictionary §6.5(ii) | yes, open head | yes | as for 2.1 |
| 2.3 (Remark) | VStackSheavesAndLisseCategories §VS4.3 | yes, main | yes | the HN semiorthogonal decomposition |
| 3.1 (comparison) | StratifiedAlgebras §S7.4 | yes, main | yes | division endomorphism rings, Ext^p(E_i, E_j) = 0 for i > j: same order as 3.1; fullness = generation of D^b as a triangulated category |
| 3.1 (last Check) | SchemeAndStackFoundations §2.6 | yes, main | yes | H^q(ℙⁿ_A, O(d)) for every q and d |
| 3.1, 3.2, 4.1, 5.1 | SchemeAndStackFoundations §2.18 | yes, main | yes | D_QCoh, D^b_Coh, perfect complexes, `projectionFormula` |
| 3.2 (Examples) | MinimalModelProgramDictionary §§7.2, 7.4 | yes, open head | yes | del Pezzo and prime Fano threefolds (nodal ones included), rank-two Mukai bundles for even genus |
| 4.1 | DGAInfinity §5.4 | yes, main | yes | the pretriangulated envelope and its triangulated H⁰ |
| 4.1 | DGAInfinity §8.1 | yes, main | yes | the section's title names cochains, but its text states "the Hochschild chain complex and Hochschild homology HH_* of DG and A∞ algebras and categories" |
| 4.1 | EnhancedDerivedSheaves §E1.3 | yes, main | yes | K-injective model |
| 5.1 | DGAInfinity §§5.4, 9.1 | yes, main | yes | smoothness of small DG categories in §9.1 |
| 5.1 (Remark) | SchemeAndStackFoundations §§2.19, 2.20 | yes, main | yes | upper shriek, relative dualising complexes |
| 5.1 (Remark) | MinimalModelProgramDictionary §1.1 | yes, open head | yes | crepant: K_Y = f^*K_X for Δ = 0 |
| 5.1 (Example) | MinimalModelProgramDictionary §7.2 | yes, open head | yes | nodal del Pezzo threefolds |
| 6.1 (comparison) | TiltingTheory §T2.1 | yes, main | yes | finite projective dimension, Ext^q(T, T) = 0 for q > 0, finite coresolution of A by add T |
| 7.1 | TensorTriangularGeometryDictionary §5.2(ii), §5.3(ii) | yes, open head | yes | §5.3(ii): triangle with s ∈ Loc⟨R⟩, l ∈ R^⊥ for a Σ^(±1)-closed set of compacts |
| 7.1 (last Check) | MotivicHomotopyAndCobordismDictionary §6.5(iv)–(v) | yes, open head | yes | C′ is `le 0`; C⟨G⟩ and its orthogonal [Σⁿg, E] = 0, n ≥ 0 |
| 7.2 | TensorTriangularGeometryDictionary §5.1 | yes, open head | yes | compact generation by a set G, read in abelian groups |
| 9.1 | DGAInfinity §§5.2, 5.4, 5.5 | yes, main | yes | twisted objects for DG and strictly unital A∞ categories; Karoubi envelopes |
| 9.1 (Remark) | DGAInfinity §3.5 | yes, main | yes | Lyubashenko's replacement theorem; over a field his unitality is cohomological unitality |

The open revision of TiltingTheory (it adds a section on tilting objects of a triangulated category
and says it owns them, and leaves silting outside its scope) was read this round. It keeps the id
T2.1 with its subject, and README 6.1 already says that tilting objects are not owned here, so the
two agree; the README rightly cites TiltingTheory as it is on main.

## Declarations of `Suggested.lean` (20) and the instances computed

Context for all: `namespace TauCetiRoadmap.TriangulatedGenerationAndDecompositionsDictionary`,
`variable {C} [Category C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ] [∀ n, (shiftFunctor C n).Additive] [Pretriangulated C]`.
The elaborated types were compared with the README statements one by one. The binders that some
declarations drop are instance arguments their types do not mention (`IsSemiorthogonal` keeps
`[Preadditive C]` only); every hypothesis a statement needs (`[IsTriangulated C]`,
`[EssentiallySmall.{w} C]`, the field, `IsHomFinite`, `[NeZero n]`, `[HasCoproducts C]`, `hA`) is a
binder of its own signature. I ran no Lean.

| declaration | README | instances tried and values on each side | result |
|---|---|---|---|
| `IsSemiorthogonal` | 2.1(a) | quiver 1 → 2, A 0 = ⟨P₂⟩, A 1 = ⟨P₁⟩: asks Hom(P₁, P₂) = (P₂)₁ = 0, true; swapped: Hom(P₂, P₁) = (P₁)₂ = k, false | direction of the README |
| `iteratedExtensionProduct` | 2.1(b) | pinned `extensionProduct P Q` has P on the first vertex; n = 0: zero objects; n = 1: isomorphism closure of A 0; n = 2: a → X → b with a ∈ A 1, b ∈ A 0 | A_n ⋆ ⋯ ⋆ A₁ |
| `IsSemiorthogonalDecomposition` | 2.1 | n = 0 iff C = 0; n = 1 iff A 0 = ⊤; ![⊤, 0] and ![0, ⊤] hold | agrees |
| `iteratedExtensionProduct_eq_top_iff` | 2.1(i) | n = 0: both sides say C = 0 (take P = zero objects); n = 1: both say the isomorphism closure of A 0 is ⊤; n = 2 with a_i → X → a_j, i < j: connecting map in Hom(A_j, A_i) = 0, split, so A_i ⋆ A_j ⊆ A_j ⋆ A_i and the product is extension-closed | true |
| `bijective_toAddMonoid_map_K0` | 2.1(v) | n = 0: 0 → K₀(0); quiver: [P₂] ↦ (0, 1), [P₁] ↦ (1, 1), determinant −1; ⟨0, T⟩: 0 ⊕ K₀(T) → K₀(T) the identity | true |
| `isSemiorthogonalDecomposition_rightOrthogonal_iff` | 2.2(ii) | A = 0: ⟨⊤, 0⟩, adjoint X ↦ 0; A = ⊤: ⟨0, ⊤⟩; Perf(ℤ) ⊂ D(ℤ): A^⊥ = 0, ⊕_ℕ ℤ has no triangle and the inclusion no right adjoint, both sides false; A^⊥ is shift-stable because A is | true, no octahedron needed |
| `IsHomFinite` | Conventions | D^b(mod k[ε]): Hom(k, Σᵐk) = k for all m ≥ 0, infinite set, false; D^b(k): true | agrees |
| `IsExceptional` | 3.1 | 0: fails `not_isZero`; k[ε]: ε nonzero and not invertible; k over k[ε]: Hom(k, Σk) = k; ℍ over ℝ: holds | division-ring form |
| `IsExceptionalCollection` | 3.1 | (P₂, P₁): asks Hom(P₁, ΣᵐP₂) = 0, true; (P₁, P₂): Hom(P₂, P₁) = k, false | direction of the README |
| `IsFull` | 3.1 | n = 0 iff C = 0; (P₂) alone: P = tri⟨P₂⟩ ≠ ⊤, false; (P₂, P₁): true | agrees |
| `residualComponent` | 3.2 | n = 0: ⊤; (P₂): {M : M₂ acyclic} = tri⟨S₁⟩; (P₁): tri⟨P₂⟩ | agrees with the Checks |
| `isSemiorthogonalDecomposition_residualComponent` | 3.1(iii), 3.2(i) | n = 0: ![⊤]; (P₂): ⟨tri⟨S₁⟩, ⟨P₂⟩⟩ with Hom(P₂, S₁) = 0; index 0 is Ku and Hom(⟨E_i⟩, Ku) = 0; the adjoint needs only Hom(E, X⟦−m⟧) finite over k, hence over End(E), and zero for almost all m: no k-linearity of the shift is used | true |
| `isLeftAdjoint_and_isRightAdjoint_ι_triangEnvelope` | 3.1(iii) | (P₂): right adjoint X ↦ ⊕ ΣᵐP₂^(dₘ); n = 0 is excluded and must be: the pinned `triangEnvelope` of the empty class is empty | true |
| `isFull_iff_forall_isZero` | 3.1(iii), 3.2(iii) | n = 0: both say C = 0; (P₂): both false (S₁ ≠ 0 in Ku); (P₂, P₁): both true | true |
| `exists_basis_K0_of_isFull` | 3.1(iv) | n = 0: empty basis of K₀(0); quiver: (0, 1), (1, 1); without Hom-finiteness: a map between finite sums of shifts of E is a block matrix over End(E), equivalent to diag(1, …, 1, 0, …, 0), so tri⟨E⟩ is sums of shifts and its K₀ is ℤ by the Euler characteristic | true |
| `coprodClosure` | 7.1 | J = PEmpty gives 0, J = PUnit gives closure under isomorphisms; A = {ΣⁿR, n ≥ 0}: D^(≤0) | agrees |
| `exists_tStructure_le_zero_eq_iff` | 7.1(iii) | A = {0}: aisle 0, triangles 0 → X → X; D(R): standard truncations; without `hA`, A = {k} in D(k): right side true, left false | true, hypothesis needed |
| `ComplexityTower` | 8.1 | length 0 forces E₂ ⊕ E₂′ ≅ 0; one step gives ΣⁿE₁ ≅ E₂ ⊕ E₂′ | agrees with DimitrovHaidenKatzarkovKontsevich2014 Def 2.1 |
| `complexity` | 8.1 | D^b(k): δ_t(k, Σᴺk) = e^(Nt); δ_t(E₁, 0) = 0; δ_t(0, E₂) = ∞ for E₂ ≠ 0 | agrees |
| `exists_tendsto_log_complexity` | 8.1(iii) | C = 0: δ = 0, log = ⊥, h = ⊥; Σ on D^b(k): h = t; identity, t = 0: h = 0; zero functor: ⊥; stable category of k[ε], t ≠ 0: δ_t(k, k) = 0, h = ⊥; a_N = log δ_t(G, FᴺG) ∈ [−∞, ∞) is subadditive, and once −∞ stays −∞; change of generator multiplies by finite constants, and if one is 0 both sequences are −∞ | true |

Headline theorems of the README Summary: nine, in four groups (tower form against generation, K₀
additivity, ⟨A^⊥, A⟩ against a right adjoint; the residual decomposition, admissibility of the
hull, fullness as Ku = 0, the K₀ basis; the aisle criterion; existence of entropy). All nine are
stated, none through a stand-in, and the module docstring says so. Padding probe: none follows by
one tactic or one library lemma (the pinned libraries have no semiorthogonal decomposition,
exceptional object, aisle criterion or complexity); the eight definitions are each used by a stated
theorem. No `lemma`, no `set_option`, no sorry'd data, no `#check`.

## README statements recomputed

| statement | instances and values | result |
|---|---|---|
| Conventions, extension products | Hom(S₁, P₁) = 0 (the square forces the map at vertex 1 to vanish), so S₁ → P₁ → P₂ would split P₂ ≅ P₁ ⊕ ΣS₁ | witness correct |
| Conventions, levels | pinned `triangEnvelopeIter P n` = retract closure of `extensionProductIter n` of the retract closure of binary products of shifts; `triangEnvelopeIter_add` with n = n′ + 1 gives level (n′ + 1) + (m + 1) | index shift by one, as stated |
| 1.1(i), retract lemma | a′ ⊕ a″ → X ⊕ a″ ⊕ b″ → b′ ⊕ b″ shows smd(smd P ⋆ smd Q) = smd(P ⋆ Q) with no hypothesis | correct |
| 1.1(iii) | m = 0: smd(0 ⋆ ⟨𝒢⟩_n) = ⟨𝒢⟩_n; 𝒢 = ∅: all levels are the zero objects | holds at the boundary |
| 1.2, dual numbers | X_n: cohomology k in degrees 0 and n − 1, perfect, so a summand cannot be a shift of k; εX and X/εX are sums of shifts of k | Rouquier dimension 1 |
| 1.2, T = 0 | least k with ⟨G⟩_(k+1) = T is 0; Rouquier2008 Def 3.1 takes the minimal d ≥ 0 | same value |
| 2.1(iii) | n = 2: A₁ = A₂^⊥, A₂ = ^⊥A₁ with Hom(A₂, A₁) = 0 | consistent with the order convention |
| 2.2(iii), (iv) | a₂ → X → b, a₁ → b → c: Hom(A₂, c) = 0 from Hom(A₂, b) = 0 and Hom(A₂, Σa₁) = 0; for (iv), B₁ ⊆ B₂^⊥ and B₁ left admissible in B₂^⊥ | correct |
| 2.3, Checks | ⟨ker r_U, l(C_U)⟩ with right adjoint l r_U; negative control: cone of M₁ ⊗ P₁ → M vanishes at vertex 1, and S₁ ∈ ker r_U is not of the form N ⊗ P₁ | correct |
| 3.1, maximal | Krah2024 defines "of maximal length" by non-extendability by one object F at the end (line 98), as the README does | attribution correct |
| 3.1, ℙⁿ | H^m(O(d)) = 0 for all m when −n ≤ d ≤ −1 | correct |
| 3.2 Examples | KuznetsovShinder2025 eq. (1) is for g ∈ {4, 6, 7, 8, 9, 10, 12}, general for g = 4; the README keeps the even genera, where the Mukai bundle of Def 1.2 has rank 2; for d = 1, Y is singular and B_Y not proper (lines 741–742) | consistent |
| 4.1, definitions | Krah2024 lines 106–108 (nonzero admissible, K₀ finite or zero); GorchinskiyOrlov2013 Defs 1.8–1.9 (with HH_• = 0) | the two conventions are as stated |
| 5.1 Remark | Lp* ≅ p^! on perfect complexes iff p^!O_Y ≅ O; for Y Gorenstein p^!O_Y = ω_Ỹ ⊗ p*ω_Y⁻¹ | crepancy of p |
| Conventions, crepancy | Kuznetsov2014: weakly crepant = π* both adjoints of π_* (line 460), strongly crepant = trivial relative Serre functor (line 468) | correct |
| 6.1 Checks | P₂ ⊕ ΣP₁: Hom(ΣP₁, ΣP₂) = Hom(P₁, P₂) = 0, all higher Ext vanish, Hom(P₂, Σ⁻¹ΣP₁) = k | silting, not tilting |
| 6.1 Remark and Example | AiharaIyama2012 Example 2.5(a); Krah2024 lines 58–64: the collection (O, O(E₁), …, O(E₁₀), O(H), O(2H)) is full and strong, and P is presilting and no summand of a silting object | as cited |
| 7.1 last Check | Coprod ⊆ C⟨G⟩ since C⟨G⟩ is closed under coproducts and extensions; C⟨G⟩ ⊆ Coprod since Coprod is closed under coproducts and cones (7.1(i)), hence under small colimits | correct |
| 7.2 Check | ΣR ∈ D^(≤0); Hom(Σ⁻¹R, F) = H¹(F) = 0; free P → F onto H⁰ has cone in D^(≤−1) | A = 1 |
| 7.3 third Check | H(Σʲk) ≠ 0 iff j ≥ 0; on the opposite category the shift is Σ⁻¹, so nonzero for all i ≤ 0 | matches Neeman2026 Remark 0.3 |
| 8.1(ii) and Checks | concatenation: replace cones E₂ by E₂ ⊕ E₂′, final object gains ⊕ E₂′⟦m_j⟧, sums multiply; D^b(k): 1 against 0 · ∞; stable category of k[ε]: ∞ against ∞ · 0 | finiteness of both factors needed, as stated |
| 9.1(i)–(ii) | H⁰(tw C_𝒢) → H⁰(tw C) is fully faithful and triangulated, so the pinned `isLeast_isoClosure_oneSided` for C_𝒢 gives the hull of 𝒢 in H⁰(tw C); smd of the hull is the union of the levels | correct |

## Verified sound

- Declarations read: 20 of 20 (9 theorems, 11 definitions and structures), each against its README
  statement and its elaborated type; all true as typed on the instances above.
- README targets read: all 15 numbered sections of Layers 1–9 with every "Prove" item, Check, Remark
  and Example, the Conventions, the scope and the contracts; 24 rows above were recomputed.
- Pinned declarations opened this round: `triangEnvelopeIter`, `triangEnvelopeIter_add`,
  `triangEnvelope` (triangulated for nonempty P under `IsTriangulated C`),
  `IsStrongTriangulatedGenerator`, `IsClassicalTriangulatedGenerator`, `extensionProduct`,
  `retractClosure_extensionProduct_retractClosure_retractClosure`, `rightOrthogonal` (no shifts),
  `IsClosedUnderColimitsOfShape`, `singleton`, `Triangulated.TStructure` (all fields),
  `TauCeti.TriangulatedK0`, `.of`, `.of_distTriang`, `.of_shift_one`, `.map`,
  `TauCeti.additiveClosure`, `localizingClosure`,
  `isStableUnderRetracts_of_isClosedUnderCoproducts_nat` (it assumes `IsTriangulatedClosed₁`, as
  7.1(i) says), `TauCeti.DGTwistedObject.isLeast_isoClosure_oneSided`.
- Sibling citations checked: 26 rows, all found, all stating what is used.
- Ownership by object: the roadmaps on main, the completed ones and the 38 open heads supplied were
  searched for semiorthogonal decompositions, exceptional collections, Rouquier dimension,
  categorical entropy, silting, approximability, phantoms, split generation, admissible
  subcategories, categorical resolutions, strong generators, generation time and Kuznetsov
  components. No second owner: MinimalModelProgramDictionary names decompositions and Kuznetsov
  components as a consumer's subject; TiltingTheory (main and its open revision) and
  RealizationAndSimpleMindedCollections leave silting outside their scope;
  WrappedFukayaCategoriesDictionary cites generation as a fact and does not define it;
  LogCalabiYauPairs and NoncommutativeFlatness use the words in passing.
- Source locators opened this round (the rest were opened in round 1 and their text is unchanged):
  KuznetsovShinder2025 eq. (1)–(2), Section 3, Lemma 3.1 with eq. (22), Remark 3.2; Krah2024
  Section 1 (pp. 1–2), Section 2 (pp. 2–3); GorchinskiyOrlov2013 Defs 1.8–1.9; AiharaIyama2012
  Example 2.5; Neeman2026 Def 0.1, Remarks 0.2–0.3; Neeman2017 Thm 2.1; Neeman2024Acta Thm 3.2,
  Remark 8.1; Rouquier2008 Def 3.1; Kuznetsov2014 Defs 3.5–3.6 and its table of contents;
  DimitrovHaidenKatzarkovKontsevich2014 Def 2.1.
- Wording compared (12 passages, 9 sources): 7.3 definitions and 7.3(iii) with Neeman2026 Def 0.1
  and Remark 0.2; 1.2 Remark with Neeman2017 Thm 2.1; 7.2 Remark with Neeman2024Acta Thm 3.2 and
  Remark 8.1; 3.1 (maximal) and 4.1 (quasi-phantom) with Krah2024 Section 2; 4.1 with
  GorchinskiyOrlov2013 Defs 1.8–1.9; 6.1 Remark with AiharaIyama2012 Example 2.5(a); 1.2 with
  Rouquier2008 Def 3.1; 8.1 with DimitrovHaidenKatzarkovKontsevich2014 Def 2.1; the Layer 3 and
  Layer 5 Examples with KuznetsovShinder2025 Section 3 and Remark 3.2; the crepancy convention with
  Kuznetsov2014 Def 3.5. No shared run beyond formulas, standard terms and the hypothesis list of
  N03.
- Policy: no pull-request number, process word, machine path or extraction line number in the
  README or the Lean file; `sources.toml` has 23 entries, all certified from an open repository.

## Not verifiable

- Elaboration: no Lean was run in this pass; that the file elaborates at the pins rests on the
  recorded signatures.
- Ownership against open pull requests other than the 38 whose files were supplied and the
  TiltingTheory revision was not checked.
- Not reopened this round: FarguesScholze2021 and HamannHansenScholze2026 (checked in round 1, text
  unchanged), GanatraPardonShende2024 Section 2.2 and Lemma A.4, Vishik2024, Kartal2025.
- The published theorems recorded as Remarks (Beilinson, Krah, Gorchinskiy–Orlov, Neeman,
  Aihara–Iyama) were checked as citations, not as mathematics.

## Source issues

- **Gap** in DimitrovHaidenKatzarkovKontsevich2014 at Proposition 2.2(a), printed page 5: the source says the product inequality for complexities holds for any three objects; it should assume both factors finite, since E₁ = E₃ = k, E₂ = 0 in D^b(k) gives 1 against 0 · ∞; affects a stated result.

## For the human reviewers

- Scope: by its own Summary (README lines 10–12) the roadmap proves no theorem of the cited papers; its nine Lean theorems are standard elementary facts about the definitions. Whether a dictionary of this kind is wanted is yours to decide.
- Licence: the 1.2 Remark restates Neeman2017 Thm 2.1 in the theorem's own order, sharing eight consecutive words (N03); I judged it a forced list of hypotheses.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "23f9912b6543f68fbe5a614598630e1f6c84b890", "job": "RT-TriangulatedGenerationAndDecompositionsDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
