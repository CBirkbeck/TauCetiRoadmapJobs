<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36486#issuecomment-7784284551 -->
Red team round 1 pass a (claude) of 32dd923

Verdict: accepted

**Source independence:** 30 passages compared with 23 sources, none shared (closest: 7.3(iii) against Neeman2026 Remark 0.2, a list of four operations with no run of more than three common words; 7.2 against Neeman2026 Def 0.25, a definition in formulas); largest share Kuznetsov2014, 11 of 82 locators; contents compared with Kuznetsov2014 (Sections 1–5: decompositions, homological projective duality, categorical resolutions, examples, small dimension): independent, only Layer 2 and Layer 5 meet its Sections 1.1 and 3.

**Research link:** The definitions are those in which Neeman (2021, 2024, 2026) states strong generation and approximability, Kuznetsov–Shinder (2025) the Fano threefold components, Krah (2024) the phantom on a rational surface, Dimitrov–Haiden–Katzarkov–Kontsevich (2014) categorical entropy, and Fargues–Scholze (2021) the decomposition of D(Bun_G); rests on the README's sources, each opened.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2) survived verification. Five small corrections and three format notes follow;
none blocks. The whole of `packages/TriangulatedGenerationAndDecompositionsDictionary/README.md`
(1335 lines) and `Suggested.lean` (247 lines) was read; the package makes no supplier addition
(`additions.json` is empty) and declares no gap.

## C01 — The docstring of `exists_tStructure_le_zero_eq_iff` cites a lemma that states something else

The docstring gives "AlonsoJeremiasSouto2003 Lemma 1.3" as the source of the equivalence "Coprod(A)
is the aisle of a t-structure exactly when every object has a triangle u → X → v with u ∈ Coprod(A)
and v right orthogonal to it". Lemma 1.3 of that paper says that an aisle contains every coproduct,
formed in T, of its objects (AlonsoJeremiasSouto2003 line 214); the equivalence is the paper's
definition of an aisle through conditions (t1)–(t3) of its Section 1 (lines 111–117, 210), with the
uniqueness of Neeman2024Acta Reminder 2.4. A reader who opens Lemma 1.3 does not find the statement.
The README's own list in 7.1 ("Section 1 (pre-aisles, Lemma 1.3, Cor 1.4)") is accurate. In the
docstring, "AlonsoJeremiasSouto2003 Section 1 (the definition of an aisle)" would be right.

## C02 — The generated-t-structure headline is true for every Σ-stable class, so it does not test `coprodClosure`

The statement of `exists_tStructure_le_zero_eq_iff` (README 7.1(iii)) uses of Coprod(A) only that it
is closed under isomorphisms and under Σ. For any such class U in a pretriangulated category, put
`le n` = {X : Σⁿ X ∈ U} and `ge n` = {X : Σ^(n−1) X ∈ U^⊥}; the fields of Mathlib's
`Triangulated.TStructure` (`le_shift`, `ge_shift`, `zero'`, `le_zero_le`, `ge_one_le`,
`exists_triangle_zero_one`) then hold exactly when the triangles exist, and conversely `ge 1` ⊆ U^⊥
by `zero'`. So the theorem would stay true with a wrong closure in place of `coprodClosure` (for
instance one that forgets extensions, provided it is still Σ-stable), and `[HasCoproducts C]` is not
used. Nothing stated is false. If the test is meant to bear on the definition, a sentence in the
docstring saying which properties of Coprod(A) are used would tell an implementer that 7.1(i)–(ii)
(closure under cones and summands, Coprod(A)^⊥ = A^⊥) are the facts that depend on the closure; the
D(R) Check of 7.1 is the one that separates the right closure from wrong ones.

## C03 — 1.1(v) takes its proof from 7.1(i), while 7.1 needs 1.1

In 1.1(v) (line 172) closure of Coprod(𝒢[−∞, B]) under direct summands "comes from the swindle of
7.1(i)", and the `*Needs:*` line of 7.1 lists 1.1; the `*Needs:*` line of 1.1 does not mention 7.1.
Read by sections, Layer 1 and Layer 7 each wait for the other, although the mathematics has no
circle: the swindle of 7.1(i) uses only closure under countable coproducts, Σ and extensions. The
smallest change is to give the two sentences of the swindle in 1.1(v), for any class closed under
small coproducts, Σ and extensions, and to let 7.1(i) cite 1.1(v).

## C04 — Two `*Needs:*` lines omit sections their text uses

In 5.1 the third case in use and the Example take D = B_Y, "a component of D^b(coh Y)", which is a
component of a semiorthogonal decomposition (2.1) and the residual component of 3.2; the `*Needs:*`
line of 5.1 and the Layer 5 Dependencies list neither, while "How to read the build" says that
Layers 3–5 build on Layer 2. In 2.3 the first and third Checks use EnhancedDerivedSheaves §E1.3,
which the Layer 2 Dependencies list and the `*Needs:*` line of 2.3 does not. Adding "2.1, 3.2 (third
case and Example)" to 5.1 and "§E1.3 (Checks)" to 2.3 makes the lines agree with the text.

## C05 — Three roadmaps on main are listed as downstream consumers, one of them also as a supplier

The last bullet of "Downstream consumers" names VStackSheavesAndLisseCategories, RefinedTraceMethods
and AnalyticStacks. They are on main and cite nothing here, and VStackSheavesAndLisseCategories §VS4.3
is at the same time a supplier of the 2.3 Remark ("Exact supplier contracts"). The sentence itself
is accurate (they state decompositions that are instances of 2.1 and 2.3: for example
`TauCetiRoadmap/AnalyticStacks/README.md` line 560 and `TauCetiRoadmap/VStackSheavesAndLisseCategories/README.md`
lines 1040 and 1200), but under this heading it reads as a supply in the wrong direction. It would
sit correctly under "Narrower or neighbouring forms elsewhere".

## N01 — The Remark of 9.1 labels GanatraPardonShende2024 Thm 1.13 "sectorial descent"

Theorem 1.13 of that paper is the generation theorem (by cocores and linking disks;
GanatraPardonShende2024 line 475); "sectorial descent" is the paper's title. "Thm 1.13 (generation
by cocores and linking disks)" would not be misread.

## N02 — Wording of the sketch in 2.2(i)

The cone of the counit lies in A^⊥ by the long exact sequence of Hom(a′, −), not by the five lemma;
and the sentence opening with "Conversely" proves A = ^⊥(A^⊥), not the converse of the equivalence
(a triangle for every X gives the adjoint), which is left unsaid.

## N03 — A locator in the References that the text does not use

The entry of HanlonHicksLazarev2024 lists "Introduction (pp. 4–5)"; the text cites only Appendix C
(pp. 59–60, footnote 10).

## Tables of the pass

### Declarations of `Suggested.lean` (20), with the instances computed

All declarations stand in `namespace TauCetiRoadmap.TriangulatedGenerationAndDecompositionsDictionary`
under `variable {C} [Category C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ] [∀ n, (shiftFunctor C n).Additive] [Pretriangulated C]`.
The elaborated types of the declarations were compared with the README statements one by one. The
section binders absent from some of them are instance arguments those declarations do not use
(`IsSemiorthogonal` keeps `[Preadditive C]` only, `IsExceptional` keeps `[Preadditive C] [HasShift C ℤ]`).
Every theorem that composes extensions carries `[IsTriangulated C]` (the two that do not,
`isSemiorthogonalDecomposition_rightOrthogonal_iff` and `exists_tStructure_le_zero_eq_iff`, are true
without it), and `[EssentiallySmall.{w} C]`, the field and `IsHomFinite` stand where the README asks
for them. Nothing changed. No Lean was run in this pass.

| declaration | README | instances tried and values | result |
|---|---|---|---|
| `IsSemiorthogonal` (def) | 2.1(a) | quiver 1 → 2, A 0 = ⟨P₂⟩, A 1 = ⟨P₁⟩: Hom(P₁, P₂) = (P₂)₁ = 0, true; reversed: Hom(P₂, P₁) = (P₁)₂ = k, false | agrees |
| `iteratedExtensionProduct` (def) | 2.1(b) | n = 0: zero objects; n = 1: (zero) ⋆ A 0 = iso-closure of A 0; n = 2: X with a → X → b, a ∈ A 1, b ∈ A 0, Mathlib's `extensionProduct P Q` having P on the sub | agrees, left bracketing |
| `IsSemiorthogonalDecomposition` (structure) | 2.1 | n = 0 holds iff every object is zero; n = 1 forces A 0 = ⊤; ![T, 0] and ![0, T] hold | agrees |
| `iteratedExtensionProduct_eq_top_iff` | 2.1(i) | n = 0: both sides say C = 0; n = 1: both say iso-closure of A 0 is ⊤; without semiorthogonality (A 0 = A 1 = D^b(k)) both sides true; general case by A_i ⋆ A_j ⊆ A_j ⋆ A_i for i < j | true |
| `bijective_toAddMonoid_map_K0` | 2.1(v) | quiver: ℤ[P₂] ⊕ ℤ[P₁] → K₀ = ℤ², (0,1), (1,1), determinant −1; n = 0: 0 → K₀(0) = 0 | true |
| `isSemiorthogonalDecomposition_rightOrthogonal_iff` | 2.2(ii) | A = 0 and A = ⊤: both sides true; A = Perf(ℤ) in D(ℤ): A^⊥ = 0, ⊕_ℕ ℤ has no triangle, and no right adjoint: both false; needs no octahedral axiom | true |
| `IsHomFinite` (def) | Conventions | D^b(mod k[ε]): Hom(k, Σᵐ k) = k for all m ≥ 0, false; D^b(coh) of smooth projective: true | agrees |
| `IsExceptional` (structure) | 3.1 | k in D^b(mod k[ε]): Ext¹ = k, false; k[ε]: ε is a nonzero non-invertible endomorphism, false; ℍ over ℝ: true; 0: false | agrees |
| `IsExceptionalCollection` (structure) | 3.1 | (P₂, P₁): Hom(P₁, Σᵐ P₂) = 0, true; (P₁, P₂): Hom(P₂, P₁) = k, false | agrees |
| `IsFull` (def) | 3.1 | n = 0: holds iff C = 0; (P₂, P₁): true; (P₂) alone: false | agrees |
| `residualComponent` (def) | 3.2 | (P₂): {M : M₂ acyclic} = tri⟨S₁⟩; (P₁): tri⟨P₂⟩; empty collection: ⊤ | agrees |
| `isSemiorthogonalDecomposition_residualComponent` | 3.1(iii), 3.2(i) | n = 0: ![⊤], true; (P₂): ⟨tri⟨S₁⟩, ⟨P₂⟩⟩, Hom(P₂, S₁) = 0, true; order: index 0 is Ku and Hom(E_i, Ku) = 0 | true |
| `isLeftAdjoint_and_isRightAdjoint_ι_triangEnvelope` | 3.1(iii) | (P₂): right adjoint ⊕ Σᵐ P₂^(dₘ); `NeZero n` excludes the empty envelope | true |
| `isFull_iff_forall_isZero` | 3.1(iii), 3.2(iii) | n = 0: both sides say C = 0; (P₂): both false; (P₂, P₁): both true | true |
| `exists_basis_K0_of_isFull` | 3.1(iv) | n = 0: K₀(0) = 0 with the empty basis; quiver: [P₂], [P₁]; no Hom-finiteness needed (tri⟨E⟩ is sums of shifts of E over the division ring End(E)) | true |
| `coprodClosure` (def) | 7.1 | J = PEmpty gives zero objects, J = PUnit gives closure under isomorphisms; A = {Σⁿ R, n ≥ 0}: D^(≤0) | agrees |
| `exists_tStructure_le_zero_eq_iff` | 7.1(iii) | A = {0}: t-structure (0, T), triangles 0 → X → X; D(R): standard truncations; see C02 | true |
| `ComplexityTower` (structure) | 8.1 | length 0 forces E₂ ⊕ E₂′ ≅ 0; one step: Σⁿ E₁ ≅ E₂ ⊕ E₂′ | agrees |
| `complexity` (def) | 8.1 | D^b(k): δ_t(k, Σᴺ k) = e^(Nt); δ_t(E₁, 0) = 0; δ_t(0, E₂) = ∞ for E₂ ≠ 0 | agrees |
| `exists_tendsto_log_complexity` | 8.1(iii) | C = 0: h = ⊥; shift of D^b(k): h = t; identity at t = 0: h = 0; zero functor: h = ⊥; stable category of k[ε], identity, t ≠ 0: δ = 0, h = ⊥; N = 0 term is 0 · log δ and irrelevant | true |

Padding probe: no declaration follows from one tactic or one library lemma, restates a definition,
or mirrors a Check; the eight definitions are each used by a stated theorem. Headline theorems of
the README Summary (four groups, nine theorems): all nine are stated; the module docstring says so.

### README targets (bold or lettered items), with the instances computed

| target | instances and values | result |
|---|---|---|
| 1.1(i)–(v) | `triangEnvelopeIter` at the pin is the retract closure of the n-fold right-nested extension product of the retract closure of the (inductive) binary-product closure of the shift closure: equals smd(coprod_(n+1)) for nonempty 𝒢; empty class gives ∅ against zero objects; D^b(mod k[ε]): k[ε] ∈ ⟨k⟩₂ ∖ ⟨k⟩₁ | sound |
| 1.2 and its Checks | D^b(mod k): 0; D^b(mod k[ε]): upper bound by εX ⊂ X, lower bound by the complexes X_n with cohomology k in two degrees n − 1 apart; {0} in T ≠ 0: ∞; T = 0: 0, as Rouquier2008 Def 3.1 (minimal d ≥ 0) | sound |
| 2.1(i)–(v) and Checks | n = 0, 1, 2; quiver; D(k × k); non-uniqueness of towers without (a) | sound |
| 2.2(i)–(iv) and Checks | A = 0, T; Perf(ℤ) ⊂ D(ℤ); m = 2 composition: Hom(A₂, c) = 0 from Hom(A₂, a₁) = 0 = Hom(A₂, b) | sound |
| 2.3 and Checks | I with a largest element: limit is C_(i₀); ∏_ℕ D(k) against its finitely supported part; path algebra control: S₁ ∈ ker r_U, S₁ ∉ {N ⊗ P₁} | sound |
| 3.1(i)–(vi), 3.2(i)–(iii) and Checks | as in the table above; ℙⁿ: H^m(O(d)) = 0 for −n ≤ d ≤ −1 | sound |
| 4.1(i)–(ii) and Checks | zero subcategory excluded; tri⟨E⟩ has K₀ = ℤ; Krah's surface: 1 + 11 + 1 = 13 | sound |
| 5.1(i)–(ii) and Checks | D̃ = 0 forces D₀ = 0; identity resolution | sound |
| 6.1(i)–(iii) and Checks | A ⊕ ΣA: Hom(ΣA, ΣA) = A at n = 1; P₂ ⊕ ΣP₁: all four blocks vanish for n > 0, Hom(P₂, P₁) = k at n = −1; k[ε]; k × k | sound |
| 7.1(i)–(iv), 7.2(i)–(ii), 7.3(i)–(iii) and Checks | D(R) with A = 1: ΣR ∈ D^(≤0), Hom(Σ^(−1)R, F) = H¹(F) = 0; H = ⊕_(i ≤ 0) Hⁱ on Perf(k): H(Σʲ k) = k for j ≥ 0 | sound |
| 8.1(i)–(iii) and Checks | both negative controls recomputed (0 · ∞ on the right, 1 or ∞ on the left) | sound |
| 9.1(i)–(iii) and Checks | {k ⊕ Σk}: Euler characteristic 0 on its triangulated hull, k a summand | sound |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1, 2.3 | MotivicHomotopyAndCobordismDictionary §6.5(ii) | yes, at the open head | yes | homotopy category pretriangulated with the octahedral axiom |
| 7.1 (last Check) | MotivicHomotopyAndCobordismDictionary §6.5(iv)–(v) | yes | yes | `le 0` is the connective part, `ge 1` = C_(≤−1) = {E : [Σⁿg, E] = 0, n ≥ 0} |
| 2.2, 7.1 | TensorTriangularGeometryDictionary §5.2 (and (ii)) | yes, at the open head | yes | thick S with right adjoint; triangle s → x → l; D(ℤ) control |
| 7.1 (third Check) | TensorTriangularGeometryDictionary §5.3(ii) | yes | yes | Σ^(±1)-closed set of compacts |
| 7.2 | TensorTriangularGeometryDictionary §5.1 | yes | yes | compact generation, read in abelian groups |
| Scope | TensorTriangularGeometryDictionary §1.4 | yes | yes | localizing ⊗-ideals |
| 3.2 Examples | MinimalModelProgramDictionary §§7.2, 7.4 | yes, at the open head | yes | KS25's del Pezzo class, prime Fano threefolds, Mukai bundles |
| 5.1 Remark | MinimalModelProgramDictionary §1.1 | yes | yes | crepant morphisms |
| 4.1, 5.1, 9.1 | DGAInfinity §5.4 | yes, main | yes | triangulated homotopy category of twisted objects |
| 9.1 | DGAInfinity §§5.2, 5.5 | yes | yes | twisted objects; Perf and Karoubi envelopes |
| 9.1 Remark | DGAInfinity §3.5 | yes | yes | Lyubashenko's replacement over a field |
| 4.1 | DGAInfinity §8.1 | yes | yes | the section's text defines the Hochschild chain complex and HH_• (its title names cochains only) |
| 5.1 | DGAInfinity §9.1 | yes | yes | smoothness |
| 2.3 | EnhancedDerivedSheaves §§E0.4, E0.5, E0.7, E5:presentability.2 | yes, main | yes | stability; Cat∞; coCartesian sections; limits in PrL |
| 2.3 Checks, 4.1 | EnhancedDerivedSheaves §E1.3 | yes | yes | enhanced derived category, K-injective model |
| 3.1 (last Check) | SchemeAndStackFoundations §2.6 | yes, main | yes | H^q(ℙⁿ_A, O(d)) |
| 3.1, 3.2, 4.1, 5.1 | SchemeAndStackFoundations §2.18 | yes | yes | `DCoh`, perfect complexes, `derivedPullback`, `derivedTensor`, `projectionFormula` |
| 5.1 Remark | SchemeAndStackFoundations §§2.19, 2.20 | yes | yes | upper shriek, relative dualising complexes |
| 3.1 | StratifiedAlgebras §S7.4 | yes, main | yes | division endomorphism rings; fullness as generation of D^b |
| 6.1 | TiltingTheory §T2.1 | yes, main (kept under the same id in its open revision) | yes | finite projective dimension, finite add(T)-coresolution of A |
| 2.3 Remark | VStackSheavesAndLisseCategories §VS4.3 | yes, main | yes | HN semiorthogonal decomposition |

Pinned declarations opened: Mathlib `ObjectProperty.extensionProduct`, `extensionProductIter`,
`retractClosure_extensionProduct_retractClosure_retractClosure`, `ObjectProperty.IsTriangulated`,
`triangEnvelopeIter`, `triangEnvelopeIter_add`, `triangEnvelope`, `IsStrongTriangulatedGenerator`,
`IsClassicalTriangulatedGenerator`, `binaryProductsClosure`, `rightOrthogonal`,
`Triangulated.TStructure`; Tau Ceti `TauCeti.additiveClosure`, `ObjectProperty.localizingClosure`,
`isStableUnderRetracts_of_isClosedUnderCoproducts_nat` (it asks `IsTriangulatedClosed₁`, as the
README says), `TauCeti.TriangulatedK0`, `.of`, `.of_distTriang`, `.of_shift_one`, `.map`,
`TauCeti.DGTwistedObject.oneSided`, `.isLeast_isoClosure_oneSided`, `.isTriangulated`,
`SSet.IsStable`.

Dependency check, as printed: `depcheck: 37 roadmaps, 145 edges, 0 problem(s)`. No UPWARD or CYCLE
line. The three suppliers that are open pull requests (MotivicHomotopyAndCobordismDictionary,
TensorTriangularGeometryDictionary, MinimalModelProgramDictionary) are earlier in the merge order.

Ownership: searched the roadmaps on main and the open heads by object (semiorthogonal decomposition,
exceptional collection, Rouquier dimension, generation time, strong generator, silting, phantom,
categorical resolution, categorical entropy, approximable, admissible subcategory, split
generation). No other roadmap defines them; the pinned Mathlib and Tau Ceti state none of the
twelve theorems. Tilting objects of a triangulated category are stated by the open revision of
TiltingTheory (its §T0.0a), which agrees with 6.1's statement that this roadmap does not own them.

## Verified sound

- Declarations read: 20 of 20 (8 definitions, 12 theorems). Truth checked on the instances of the
  table; no `set_option`, no `lemma`, no sorry'd data, no placeholder.
- README targets read: all of Layers 1–9 (15 sections, 53 lettered items), Conventions (13), Worked
  examples, Scope, contracts.
- Checks recomputed: all 53 Check bullets, none false, none vacuous.
- Locators verified against the texts: 109, in all 23 sources. Among them
  Kuznetsov2014 Section 1.1 with eq. (1)–(5), Thm 1.1, Defs 3.1, 3.5, 3.6, p. 12; Kuznetsov2008
  Def 2.2, Lemma 2.3, Defs 3.1, 3.2, 3.4, Remark 3.3; BondalOrlov1995 Defs 2.1–2.4;
  GorchinskiyOrlov2013 Defs 1.1, 1.3–1.5, 1.8, 1.9, Remark 1.2, Prop 1.6, Thms 1.12, 1.14; Krah2024
  Thm 1.1, Cor 5.2, pp. 1–3; KuznetsovShinder2025 eq. (1)–(2), (22), Def 1.2, Lemma 3.1, Remark 3.2;
  DimitrovHaidenKatzarkovKontsevich2014 Def 2.1–Lemma 2.5; Neeman2026 Def 0.1, Remarks 0.2–0.3,
  Reminder 0.12, Lemma 0.13, Def 0.14, Obs 0.15, Example 0.17, Def 0.25 (printed pp. 10–11), Facts
  0.26–0.27; Neeman2024Acta Def 1.1, Reminders 2.1, 2.4, 2.6, Lemmas 2.2, 2.5, Remark 2.3,
  Thm 3.2(iv), Remark 8.1; Neeman2017 Reminder 0.1, Thm 0.16, Thm 2.1; AlonsoJeremiasSouto2003
  Section 1, Lemma 1.3, Cor 1.4, Prop 3.2, Thm A.1; AiharaIyama2012 Def 2.1, Example 2.2(a),
  Prop 2.4, Example 2.5(a); AcharHardesty2024 Sections 1.2, 1.4; Rouquier2008 Section 3.1.1,
  Def 3.1; Orlov2009 Defs 1–2; BondalVandenBergh2003 Section 2.2, Lemmas 2.2.1–2.2.2, Def 2.2.3,
  Prop 2.2.4; HanlonHicksLazarev2024 Appendix C, printed pp. 59–60, footnote 10;
  HamannHansenScholze2026 Thm 1.3.2; FarguesScholze2021 Thm I.5.1(i), Thm V.0.1(i),
  Prop VII.3.1(iii), Props VII.7.2–VII.7.4; GanatraPardonShende2024 Thm 1.13, the paragraph before
  Cor 1.18, Example 1.21, Section 2.2 with footnote 7, Lemma A.4; Kartal2025 Cor 1.11, Def 2.4;
  KuznetsovLunts2015 Defs 1.1, 1.3, 2.1; Neeman2017 Reminder 1.1, Def 1.3; Vishik2024 pp. 1, 18, 23.
- Sibling and supplier citations checked: 21 rows above, all found and stating what is used.
- Policy: no pull-request number, process word, machine path, gap or "must provide" in either file.

Source independence: 30 passages compared with 23 sources, none shared (closest: 7.3(iii) against Neeman2026 Remark 0.2, a list of four operations with no run of more than three common words; 7.2 against Neeman2026 Def 0.25, a definition in formulas); largest share Kuznetsov2014, 11 of 82 locators; contents compared with Kuznetsov2014 (Sections 1–5: decompositions, homological projective duality, categorical resolutions, examples, small dimension): independent, only Layer 2 and Layer 5 meet its Sections 1.1 and 3.

Research link: The definitions are those in which Neeman (2021, 2024, 2026) states strong generation and approximability, Kuznetsov–Shinder (2025) the Fano threefold components, Krah (2024) the phantom on a rational surface, Dimitrov–Haiden–Katzarkov–Kontsevich (2014) categorical entropy, and Fargues–Scholze (2021) the decomposition of D(Bun_G); rests on the README's sources, each opened.

## Not verifiable

- Vishik2024, p. 2 of the range "pp. 1–2": localizing subcategories were found on pp. 1, 18 and 23
  of the arXiv version; nothing on p. 2 was matched. The Scope sentence does not depend on it.
- The journal volumes and years given in the References for HamannHansenScholze2026 and Neeman2026
  (and the other published versions): only the arXiv versions named there were read.
- WrappedFukayaCategoriesDictionary, named as a downstream consumer: its head was not available to
  this pass, so the sentence about its use of 9.1 was not checked. It is later in the merge order
  and is not a supplier.
- Elaboration: no Lean was run (the pass is read-only); the comparison used types elaborated
  before the pass.
- Ownership against open pull requests was checked only for those whose heads were available and
  through the search of open heads; nothing further.

## Source issues

- **Gap** in DimitrovHaidenKatzarkovKontsevich2014 at Proposition 2.2(a), printed p. 5: the source says the triangle inequality for complexity holds for all three objects, with values in [0, ∞] and no convention for 0 · ∞; it should be stated for finite factors, or with 0 · ∞ = ∞ (E₂ = 0 gives 1 ≤ 0 · ∞); affects nothing.
- **Misprint** in Kuznetsov2008 at Lemma 2.3, printed p. 4: the source says the first component is left "amissible"; it should be left admissible; affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary of definitions with elementary facts; its README says it proves no theorem of the papers. All 23 sources are published or arXiv research articles (`README.md`, References).
- Licence: none observed; every source was read from the arXiv version named in the References.
- Not tested: nothing; the text and the contents of the source with the largest share (Kuznetsov2014) were read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "32dd923d2551608c06d5f1fe6383c82fce3fb4e1", "job": "RT-TriangulatedGenerationAndDecompositionsDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
