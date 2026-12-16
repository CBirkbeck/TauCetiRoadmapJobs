<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36486#issuecomment-7784398810 -->
Red team round 1 pass b (claude) of 32dd923

Verdict: accepted

**Source independence:** 31 passages compared with 21 sources, none shared beyond formulas and hypothesis lists the mathematics forces; largest share Kuznetsov2014, 11 of 82 locators; contents compared with Kuznetsov2014 (its sections: 1 semiorthogonal decompositions, 2 homological projective duality, 3 categorical resolutions, 4 examples of duality): independent, the nine layers map onto no run of its sections, and the order Layer 1 → 2 → 3 → 4 is forced by the Needs lines of 2.1, 3.1 and 4.1.

**Research link:** Layers 2–5 state the notions of Kuznetsov–Shinder (2025), Krah (2024) and Gorchinskiy–Orlov (2013); Layers 1 and 7 those of Neeman's approximability papers (2021, 2024, 2026) and Rouquier (2008); 2.3 those of Fargues–Scholze (2021); Layer 8 Dimitrov–Haiden–Katzarkov–Kontsevich (2014). Rests on the sources read and the README's Remarks.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Four small corrections and one format note, none blocking. Every Lean
statement was checked for truth as typed on its degenerate instances (tables below); every
cross-roadmap citation was opened at the supplier's main or open head; about ninety source locators
were opened in the texts. I ran no Lean: each statement was read, with its binders, against the
README instead.

## C01 — The generated-t-structure headline holds for every Σ-stable isomorphism-closed class, so as an acceptance test it asks only for the unfolding of Mathlib's `Triangulated.TStructure`

A reader of the headline list (README summary, "Generated t-structures", and 7.1(iii);
`exists_tStructure_le_zero_eq_iff` in `Suggested.lean`) expects a theorem about classes generated
under coproducts. The statement is the following general fact: for a class U closed under
isomorphisms and under Σ, there is a t-structure with `le 0 = U` exactly when every X has a
distinguished triangle u → X → v → Σu with u ∈ U and v ∈ U^⊥. I checked both directions against the
fields of `CategoryTheory.Triangulated.TStructure`
(`Mathlib/CategoryTheory/Triangulated/TStructure/Basic.lean`). Forwards, the triangle is the field
`exists_triangle_zero_one` and v ∈ `ge 1` ⊆ (`le 0`)^⊥ is the field `zero'`. Backwards, put
`le n` = Σ^(−n)U and `ge n` = Σ^(−n+1)U^⊥; `le_shift`, `ge_shift`, `zero'`, `le_zero_le`
(from ΣU ⊆ U), `ge_one_le` (U^⊥ is closed under Σ^(−1) because U is closed under Σ) and the triangle
field are then read off. Nothing uses that U = Coprod(A) beyond ΣU ⊆ U and closure under
isomorphisms (the README's own sentence in 7.1, lines 768–770, gives both), and nothing uses
`[HasCoproducts.{v} C]` except to make `coprodClosure` the intended class. The hypothesis `hA` is
needed: in D(k) with A = {k}, Coprod(A) is the class of sums of copies of k, every X has the triangle
H⁰(X) → X → rest with the third term in the orthogonal, and no t-structure has this aisle since it is
not closed under Σ. So the statement is true and non-vacuous, but it tests the definition of a
t-structure, not anything about generation. Would the author either keep 7.1(iii) in the README
only and remove the declaration from `Suggested.lean` (the module docstring then lists three
headline groups, and the summary's fourth bullet says the fact is definitional), or keep it and say
in its docstring and in 7.1(iii) that it is the aisle criterion for an arbitrary Σ-stable class,
applied to Coprod(A)? The existence theorem (the 7.1 Remark, AlonsoJeremiasSouto2003 Thm A.1) is
correctly left out of the roadmap.

## C02 — Two docstrings cite, as the source of an equivalence, passages that state only one of its sides or something else

A reader who opens the citation to see the theorem finds none there. The docstring of
`exists_tStructure_le_zero_eq_iff` cites AlonsoJeremiasSouto2003 Lemma 1.3 and Neeman2024Acta
Reminder 2.4. Lemma 1.3 says that a coproduct, formed in T, of objects of an aisle lies in the
aisle (AlonsoJeremiasSouto2003 line 214); Reminder 2.4 names the question of when Coprod(A) is an
aisle and quotes the compact case (Neeman2024Acta line 251). Neither states the triangle criterion.
The nearest statement in that source is the Keller–Vossieck criterion quoted as Theorem 1.2 in its
Section 1 (an aisle is a suspended subcategory whose inclusion has a right adjoint, line 191).
Likewise the docstring of `iteratedExtensionProduct_eq_top_iff` cites Kuznetsov2014 Section 1.1 and
BondalOrlov1995 Def 2.4, which define a decomposition by generation and do not compare it with
towers (the tower form is KuznetsovLunts2015 Def 2.1, as README 2.1 says correctly). The README
itself is careful here (it gives the locators for the notions and no source for the two
equivalences). Smallest change: in the two docstrings write the locators as those of the notions
("for the notions: …"), or for the t-structure statement cite Section 1, Theorem 1.2 of
AlonsoJeremiasSouto2003 as the neighbouring criterion.

## C03 — Three Needs lines omit sections that their statements, Checks or Examples use

An implementer who reads the build order from the Needs lines is told that Layer 5 rests on no
earlier layer, while "How to read the build" (line 69) says Layers 3–5 build on Layer 2. In 5.1 the
third case in use (line 659) and the Layer 5 Example (lines 689–691) take D = B_Y, the component of
D^b(coh Y) defined by 3.2 through the collection (O_Y, O_Y(H)) of the Layer 3 Examples, and a
1-nodal del Pezzo threefold of degree 1, which is MinimalModelProgramDictionary §7.2; the Needs line
of 5.1 (lines 669–670) and the Layer 5 Dependencies (line 695) list neither 2.1/3.2 nor §7.2, and
the supplier contract (line 1231) assigns §§7.2, 7.4 to "the Layer 3 Examples" only. In 2.3 the
first and third Checks use the stable ∞-category D(k) of EnhancedDerivedSheaves §E1.3 (lines 424,
442), which the Layer 2 Dependencies and the supplier contract list (lines 462, 1249) but the Needs
line of 2.3 (lines 418–419) does not. Smallest change: add "2.1, 3.2 (the component B_Y);
MinimalModelProgramDictionary §7.2 (Example)" to the Needs of 5.1 and to the Layer 5 Dependencies,
"(the Layer 3 and Layer 5 Examples)" to line 1231, and "§E1.3 (Checks)" to the Needs of 2.3. No
cycle arises: all three are earlier sections or suppliers already cited.

## C04 — 1.1(v) rests on 7.1(i), and 7.1 lists 1.1 among its Needs

Read by sections, 1.1 and 7.1 depend on each other: 1.1(v) (lines 182–184) takes closure of
Coprod(𝒢[−∞, B]) under direct summands "from the swindle of 7.1(i)", the Needs line of 1.1 does not
list 7.1, and 7.1 needs 1.1 (line 799). Mathematically there is no circle: 1.1(v) is the instance
A = 𝒢[−∞, B] of 7.1(i) (this A satisfies ΣA ⊆ A), and the swindle of 7.1(i) uses from Layer 1 only
the definition of Coprod. But someone building Layer 1 first cannot close 1.1(v). Smallest change:
state the three-line swindle in 1.1(v), for any class closed under countable coproducts and cones
(W = ∐_ℕ (X ⊕ Y), X ⊕ W ≅ W, X the cone of the split inclusion W → X ⊕ W), and let 7.1(i) cite
1.1(v) for summands; or list "7.1(i) (for (v) only)" in the Needs of 1.1 and say there that 7.1(i)
uses only the definitions of 1.1.

## N01 — The third Check of 4.1 repeats 4.1(ii)

"(ii) read at Y = Spec k" (line 619) is the proof of 4.1(ii), not a test of the definition of ⊠ or
of universality; it could be dropped or folded into (ii).

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | MotivicHomotopyAndCobordismDictionary §6.5(ii) | yes, open head | yes | homotopy category of a stable quasicategory is `Pretriangulated` and `IsTriangulated` |
| 2.2 | TensorTriangularGeometryDictionary §5.2 | yes, open head | yes | Bousfield subcategory = thick with right adjoint to the inclusion; (ii) has the triangle form; the D(ℤ) negative control is there |
| 2.3 | EnhancedDerivedSheaves §E0.4 | yes, main | yes | stability |
| 2.3 | EnhancedDerivedSheaves §E0.5 | yes, main | yes | Cat∞ |
| 2.3 | EnhancedDerivedSheaves §E0.7 | yes, main | yes | limits as coCartesian sections |
| 2.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes, main | yes | PrL and its limits |
| 2.3 | MotivicHomotopyAndCobordismDictionary §6.5(ii) | yes, open head | yes | as for 2.1 |
| 2.3 (Checks) | EnhancedDerivedSheaves §E1.3 | yes, main | yes | not in the Needs line of 2.3 (C03) |
| 2.3 (Remark) | VStackSheavesAndLisseCategories §VS4.3 | yes, main | yes | HN semiorthogonal decomposition on Bun_G |
| 3.1 | StratifiedAlgebras §S7.4 | yes, main (under RepresentationTheory) | yes | exceptionality by division endomorphism rings, fullness as triangulated generation of D^b |
| 3.1 | SchemeAndStackFoundations §2.6 | yes, main | yes | H^q(ℙⁿ, O(d)) for all q, d |
| 3.1, 3.2 | SchemeAndStackFoundations §2.18 | yes, main | yes | D^b_Coh, perfect complexes |
| 3.2 | MinimalModelProgramDictionary §7.2 | yes, open head | yes | del Pezzo and prime Fano threefolds, nodal included |
| 3.2 | MinimalModelProgramDictionary §7.4 | yes, open head | yes | rank-two Mukai bundles in even genus; (ii) there is half of the exceptional pair (O_X, U^∨) |
| 4.1 | DGAInfinity §5.4 | yes, main | yes | pretriangulated envelope |
| 4.1 | DGAInfinity §8.1 | yes, main | yes | Hochschild homology HH_* of DG and A∞ categories is among the constructions of §8.1 |
| 4.1 | EnhancedDerivedSheaves §E1.3 | yes, main | yes | K-injective model |
| 4.1 | SchemeAndStackFoundations §2.18 | yes, main | yes | derived pullback and tensor product |
| 5.1 | DGAInfinity §§5.4, 9.1 | yes, main | yes | smoothness of small DG categories |
| 5.1 | SchemeAndStackFoundations §§2.18, 2.19, 2.20 | yes, main | yes | projection formula, upper shriek, relative dualising complexes |
| 5.1 (Remark) | MinimalModelProgramDictionary §1.1 | yes, open head | yes | crepant morphisms |
| 6.1 | TiltingTheory §T2.1 | yes, main (under RepresentationTheory) | yes | finite projective dimension, Ext vanishing, finite coresolution of A by add T |
| 7.1 | TensorTriangularGeometryDictionary §§5.2, 5.3 | yes, open head | yes | §5.3(ii): triangle with s ∈ Loc⟨R⟩, l ∈ R^⊥ for a Σ^(±1)-closed set of compacts |
| 7.1 | MotivicHomotopyAndCobordismDictionary §6.5(iv)–(v) | yes, open head | yes | C⟨G⟩ and its orthogonal [Σⁿg, E] = 0, n ≥ 0 |
| 7.2 | TensorTriangularGeometryDictionary §5.1 | yes, open head | yes | compact generation by a set |
| 9.1 | DGAInfinity §§5.2, 5.4, 5.5, 3.5 | yes, main | yes | twisted objects (DG, and A∞ with strict identities), triangulated hull, Karoubi envelope, unit strictification over a field |

Direction check, output of the dependency check for this README against the merge order:
`depcheck: 37 roadmaps, 145 edges, 0 problem(s)` (no UPWARD, no CYCLE line). The three suppliers
that are open pull requests (TensorTriangularGeometryDictionary, MotivicHomotopyAndCobordismDictionary,
MinimalModelProgramDictionary) each add a new roadmap folder and stand earlier in the merge order.

## Declarations of Suggested.lean (21) and the instances computed

Context for all: `C` with `Category`, `Preadditive`, `HasZeroObject`, `HasShift C ℤ`, additive
shifts, `Pretriangulated`. Every hypothesis a statement needs is a binder of its own signature and
not only a section variable; in particular `[IsTriangulated C]` is written on the seven theorems
that need it, and
`isSemiorthogonalDecomposition_rightOrthogonal_iff` and `exists_tStructure_le_zero_eq_iff` do not
have it and do not need it (below).

| declaration | README | instances tried and values | result |
|---|---|---|---|
| `IsSemiorthogonal` (def) | 2.1(a) | quiver 1 → 2, A = (⟨P₂⟩, ⟨P₁⟩): i = 0 < j = 1 asks Hom(P₁, P₂) = (P₂)₁ = 0, true; reversed asks Hom(P₂, P₁) = k = 0, false | direction as README |
| `iteratedExtensionProduct` (def) | 2.1(b) | n = 0: zero objects; n = 1: isomorphism closure of A 0; n = 2: X with a → X → b, a ∈ A 1, b ∈ A 0, which for ![A^⊥, A] is a ∈ A, b ∈ A^⊥ | equals A_n ⋆ ⋯ ⋆ A₁ |
| `IsSemiorthogonalDecomposition` (structure) | 2.1 | n = 0 holds iff C = 0; ⟨0, T⟩ and ⟨T, 0⟩ hold | as README |
| `iteratedExtensionProduct_eq_top_iff` | 2.1(i) | n = 0: left side "all objects zero", right side with P = zero objects gives C = 0, equal; n = 1: iso-closure of A 0 is ⊤ iff the least triangulated iso-closed class over A 0 is ⊤; without `hA` (A₁ = A₂ = D^b(k)) both sides still true, so no instance separates; components not assumed iso-closed: ⋆ is invariant under isomorphism of the outer terms, so still true | true |
| `bijective_toAddMonoid_map_K0` | 2.1(v) | n = 0: C = 0, both groups 0; quiver: ℤ[P₂] ⊕ ℤ[P₁] → K₀ = ℤ² by (0,1), (1,1), determinant −1 | true |
| `isSemiorthogonalDecomposition_rightOrthogonal_iff` | 2.2(ii) | A = 0: ⟨T, 0⟩ and the inclusion of 0 is a left adjoint; A = ⊤: ⟨0, T⟩; Perf(ℤ) ⊂ D(ℤ): A^⊥ = 0, ⊕_ℕ ℤ has no triangle, and no right adjoint, both sides false; proof uses long exact sequences only, no octahedron | true as typed (pretriangulated) |
| `IsHomFinite` (def) | Conventions | D^b(mod k[ε]): Hom(k, Σᵐk) = k for all m ≥ 0, infinite set, fails; D^b(k): holds | as README |
| `IsExceptional` (structure) | 3.1 | k in D^b(mod k[ε]): Hom(k, Σk) = k, fails third field; k[ε]: ε is a nonzero non-invertible endomorphism, fails second; 0: fails first; ℍ over ℝ: holds | division-ring form |
| `IsExceptionalCollection` (structure) | 3.1 | (P₂, P₁): j = 0 < i = 1 asks Hom(P₁, ΣᵐP₂) = 0, true; (P₁, P₂) asks Hom(P₂, P₁) = 0, false | direction as README |
| `IsFull` (def) | 3.1 | n = 0: holds iff C = 0; triangulated hull versus thick hull: for an exceptional collection they agree (the hull is closed under summands, by induction on n using finite-dimensionality over End(E_n) of Hom(ΣᵐE_n, X) for X a summand of an object of the hull) | consistent with 3.1(iii) |
| `residualComponent` (def) | 3.2 | n = 0: ⊤; (P₂): complexes with zero value at vertex 2 = tri⟨S₁⟩; (P₁): tri⟨P₂⟩ | as README Checks |
| `isSemiorthogonalDecomposition_residualComponent` | 3.1(iii), 3.2(i) | n = 0: ⟨⊤⟩, holds; quiver, (P₂): ⟨tri⟨S₁⟩, ⟨P₂⟩⟩, Hom(P₂, S₁) = 0; shifts need not be k-linear: finite k-dimension of Hom(E, Σ^(−m)X) already makes it a finite free module over the division ring End(E) | true |
| `isLeftAdjoint_and_isRightAdjoint_ι_triangEnvelope` | 3.1(iii) | n = 0 excluded by `[NeZero n]`, and must be: Mathlib's envelope of the empty class is empty and the inclusion of the empty category into C ∋ 0 has no adjoint | true, hypothesis needed |
| `isFull_iff_forall_isZero` | 3.1(iii), 3.2(iii) | n = 0: both sides say C = 0; quiver (P₂): not full, Ku ∋ S₁ ≠ 0 | true |
| `exists_basis_K0_of_isFull` | 3.1(iv) | n = 0: C = 0, empty basis of 0; no Hom-finiteness: T = ⟨tri⟨E₁⟩, …, tri⟨E_n⟩⟩ by 2.1(i), each K₀(tri⟨E_i⟩) = ℤ by the Euler characteristic over End(E_i), which is finite on sums of shifts of E_i | true without finiteness |
| `coprodClosure` (def) | 7.1 | contains 0 (empty coproduct), closed under isomorphisms (one-term coproducts); A = {Σⁿ R, n ≥ 0}: D^(≤0) | intended class |
| `exists_tStructure_le_zero_eq_iff` | 7.1(iii) | A = {0}: aisle 0, triangles 0 → X → X; D(R), A = {ΣⁿR}: standard; without `hA`, D(k), A = {k}: right side true, left side false | true; see C01 |
| `ComplexityTower` (structure) | 8.1 | length 0 exists iff E₂ ≅ 0; one step with shift n builds Σⁿ E₁ | as README |
| `complexity` (def) | 8.1 | δ_t(k, Σ^N k) = e^(Nt) in D^b(k); δ_t(0, E₂) = ∞ for E₂ ≠ 0 (empty infimum); δ_t(E₁, 0) = 0 | as README |
| `exists_tendsto_log_complexity` | 8.1(iii) | C = 0: G = 0, δ = 0, log = ⊥, limit ⊥ ≠ ⊤; F = 0: ⊥; F = Σ on D^b(k): t; F = id: 0 at t = 0; stable category of k[ε] with Σk ≅ k: δ_t(k, k) = 0 for t ≠ 0, constant sequence ⊥; no split generator: vacuous in G, any h; subadditivity with values in [−∞, ∞) (once −∞, always −∞) gives the limit | true |

Headline theorems (README summary): tower form versus generation; K₀ additivity; right admissibility
as ⟨A^⊥, A⟩; the residual decomposition, admissibility of the hull and the fullness criterion; the
K₀ basis of a full exceptional collection; the generated-t-structure criterion; existence of
categorical entropy. All are stated in `Suggested.lean`; none is forced through a stand-in; no
sorry'd data, no `set_option`, no `lemma`, 247 lines. Padding probe: only
`exists_tStructure_le_zero_eq_iff` is close to a restatement of a library definition (C01); the
others each need an argument (commutation of ⋆ under semiorthogonality, the adjoint built from
bases over a division ring, Fekete).

## README targets and Checks recomputed

| statement | instances and values | result |
|---|---|---|
| Conventions, extension-product order | Hom(S₁, P₁) = 0 (the square forces the map at vertex 1 to vanish), so S₁ → P₁ → P₂ would give P₂ ≅ P₁ ⊕ ΣS₁ | witness correct |
| Conventions, orthogonals | A = {ΣⁿR}: unshifted orthogonal {H^(−n) = 0, n ≥ 0} = D^(≥1); all shifts: 0 | correct |
| Conventions, decomposition order (HamannHansenScholze2026) | Eisenstein part generated by images of Eis_(P!), cuspidal part = common kernel of CT_(P∗), CT_(P∗) right adjoint of Eis_(P!) (source lines 91, 238–239); Hom(Eis x, c) = Hom(x, CT c) = 0 | ⟨D_cusp, D_Eis⟩ correct |
| 1.1(i) | Mathlib `triangEnvelopeIter P n` = retract closure of the (n+1)-fold ⋆ of the retract closure of binary products of shifts; empty P gives the empty class at every stage | ⟨𝒢⟩_(n+1), nonempty needed |
| 1.1 Checks | k[ε] ∈ ⟨k⟩₂ ∖ ⟨k⟩₁; ⟨k⟩^[0,0] = {kⁿ} since Hom(k, Σk) = 0; ⟨∅⟩₁ = {0} | correct |
| 1.2 Check, dual numbers | X_n = (k[ε] → ⋯ → k[ε]), cohomology k in two degrees n − 1 apart, perfect, so indecomposable; infinitely many up to shift; εX and X/εX are sums of shifts of k | Rouquier dimension 1 |
| 2.1(iii) | n = 2: A₁ = A₂^⊥, A₂ = ^⊥A₁ with Hom(A₂, A₁) = 0 | consistent with Conventions |
| 2.2(i) | X ∈ ^⊥(A^⊥): X → b zero, Σ^(−1)b a summand of a, identity of Σ^(−1)b factors through a, Hom(a, Σ^(−1)b) = 0 | A = ^⊥(A^⊥) |
| 2.2(iii)–(iv) | m = 2: a₂ → X → b, a₁ → b → c; Hom(A₂, c) = 0 from Hom(A₂, b) = 0 and Hom(A₂, Σa₁) = 0 | correct |
| 2.3 second Check | s₂ before s₁: ⟨ker r_U, l(C_U)⟩ with right adjoint l r_U; s₁ before s₂: ⟨l(C_U), ^⊥l(C_U)⟩ | correct; matches FarguesScholze2021 Props VII.7.2–VII.7.3 |
| 2.3 negative control | Hom(P₁, P₂) = 0; cone of M₁ ⊗ P₁ → M has value 0 at vertex 1, so lies in {N ⊗ P₂}; S₁ ∈ ker r_U, S₁ ∉ {N ⊗ P₁} | correct |
| 3.1(vi) | length n + 1 would give ℤ^(n+1) as a summand of a group of rank n | correct |
| 3.1 Check ℙⁿ | H^m(O(d)) = 0 for all m when −n ≤ d ≤ −1 | correct |
| 4.1(i) | K₀(T) = K₀(A) ⊕ K₀(B) | correct |
| Conventions, phantoms | Hodge numbers 1 + 11 + 1 = 13 = number of exceptional objects | correct |
| 5.1 Remark | p^!O_Y = ω_Ỹ ⊗ p*ω_Y^(−1) for Y Gorenstein; crepant in the sense of 5.1 iff this is trivial | correct |
| 6.1 Checks | P₂ ⊕ ΣP₁: Hom(ΣP₁, ΣP₂) = Hom(P₁, P₂) = 0 and Hom(P₂, Σ^(−1)ΣP₁) = k | silting, not tilting |
| 7.1(i)–(ii), uniqueness | Y ∈ (le 0)^⊥: its truncation triangle has X → Y zero, ΣX a summand of Z ∈ ge 1 with ΣX ∈ le 0, so X = 0 | ge 1 = Coprod(A)^⊥ |
| 7.1(i), Tau Ceti swindle | `isStableUnderRetracts_of_isClosedUnderCoproducts_nat` assumes `IsTriangulatedClosed₁` (first vertex from the other two) | README's remark correct |
| 7.2(ii), Check | D(R): ΣR ∈ D^(≤0), Hom(Σ^(−1)R, F) = H¹(F) = 0, free P → F onto H⁰ | A = 1 correct |
| 7.3 third Check | H = ⊕_(i ≤ 0) Hⁱ: H(Σʲk) = k iff j ≥ 0; on the opposite category the shift is Σ^(−1), so nonzero for all i ≤ 0 | correct |
| 8.1(ii) negative controls | D^b(k): δ(k, k) = 1, δ(k, 0) = 0, δ(0, k) = ∞; stable category of k[ε]: Σk ≅ k, δ_t(k, k) = 0 for t ≠ 0 | finiteness hypotheses needed, as stated |
| 9.1 Check | Euler characteristic 0 on everything built from k ⊕ Σk by shifts and cones; χ(k) = 1 | correct |

## Verified sound

- Declarations read: 21 of 21 (9 theorems, 12 definitions and structures), each against its README
  statement and its elaborated signature; all true as typed on the instances above; README
  generality equals the Lean generality, or the Lean is slightly wider and still true (components
  not assumed isomorphism-closed in `iteratedExtensionProduct_eq_top_iff`; no octahedral axiom in the
  two statements that do not need it).
- README targets read: all of Layers 1–9 (15 numbered sections, every "Prove" item, every Check,
  Remark and Example), the Conventions, the scope and the supplier contracts; Checks tested: every
  Check was read against its section, and the 23 rows of the table above record those recomputed.
- Pinned declarations opened: all Mathlib and Tau Ceti names of the supplier contracts exist at the
  pins in the files named; definitions quoted from the pin for `triangEnvelopeIter`,
  `triangEnvelope` (its `IsTriangulated` instance needs `P.Nonempty` and `IsTriangulated C`),
  `extensionProduct` (Y → X → Z with P Y, Q Z), `rightOrthogonal` (no shifts),
  `TStructure` (`le_shift` lowers the index), `localizingClosure` (coproducts over `Type v`),
  `isStableUnderRetracts_of_isClosedUnderCoproducts_nat`, `isLeast_isoClosure_oneSided`.
- Sibling citations checked: 26 rows above, all found and all stating what is used.
- Duplication by object: searched the roadmaps on main, the open heads supplied and the board's
  packages for semiorthogonal decompositions, exceptional collections, silting, Rouquier dimension,
  admissible subcategories, phantoms, categorical entropy, approximability, categorical resolutions,
  split generation and generation time. No second owner: TiltingTheory on main excludes silting from
  its scope; RealizationAndSimpleMindedCollections lists silting objects among what no roadmap
  states; MinimalModelProgramDictionary names semiorthogonal decompositions only as a consumer's
  subject. No pinned Mathlib or Tau Ceti declaration proves any of the nine theorems.
- Source locators opened, about 90 in 23 sources, all supporting the README's use:
  DimitrovHaidenKatzarkovKontsevich2014 Def 2.1, Prop 2.2, Lemma 2.3, Def 2.4, Lemma 2.5;
  Rouquier2008 Section 3.1.1, Def 3.1; Orlov2009 Defs 1–2; BondalVandenBergh2003 Section 2.2,
  eq. (2.1), Lemmas 2.2.1–2.2.2, Def 2.2.3, Prop 2.2.4 and the text before it;
  HanlonHicksLazarev2024 pp. 4–5, Appendix C pp. 59–60 with footnote 10; Neeman2026 Def 0.1,
  Remarks 0.2–0.3, Reminder 0.12, Lemma 0.13, Def 0.14, Observation 0.15, Example 0.17, Def 0.25
  (printed pp. 10–11), Facts 0.26–0.27; Neeman2017 Reminder 0.1, the notation before Thm 0.16,
  Reminder 1.1, Def 1.3, Thm 2.1; Neeman2024Acta Def 1.1, Reminders 2.1, 2.4, 2.6, Lemmas 2.2, 2.5,
  Remark 2.3, Thm 3.2(iv), Remark 8.1; AlonsoJeremiasSouto2003 Section 1, Lemma 1.3, Cor 1.4,
  Prop 3.2, Thm A.1; BondalOrlov1995 Defs 2.1–2.4 (same order convention as the README);
  Kuznetsov2014 Section 1.1 with eq. (1)–(5), Thm 1.1, Defs 3.1, 3.5, 3.6, p. 12; Kuznetsov2008
  Def 2.2, Lemma 2.3, Defs 3.1, 3.2, 3.4, Remark 3.3; KuznetsovLunts2015 Defs 1.1, 1.3, 2.1;
  GorchinskiyOrlov2013 Defs 1.1, 1.3–1.5, 1.8–1.9, Remark 1.2, Prop 1.6 and ⊠ before it, Thms 1.12,
  1.14; Krah2024 Thm 1.1, Cor 5.2, Section 1 (pp. 1–2), Section 2 (pp. 2–3);
  KuznetsovShinder2025 eq. (1)–(2), Def 1.2, Lemma 3.1 with eq. (22), Remark 3.2;
  FarguesScholze2021 Thm I.5.1(i), Thm V.0.1(i), Prop VII.3.1, Props VII.7.2–VII.7.4;
  HamannHansenScholze2026 Thm 1.3.2; AiharaIyama2012 Def 2.1, Example 2.2, Prop 2.4, Example 2.5;
  AcharHardesty2024 Sections 1.2, 1.4; GanatraPardonShende2024 Thm 1.13, Cor 1.18 and the paragraph
  before it, Example 1.21, footnote 7, Section A.3; Kartal2025 Cor 1.11, Def 2.4; Vishik2024 p. 1.
- Policy: the pull request changes only the package folder; `additions.json` is empty and the
  README has no gap and no "must provide" line; no pull-request number, process word, machine path or
  extraction line number in the README or the Lean file; every target carries a locator or is
  derived in place.

## Not verifiable

- Elaboration: I ran no Lean in this pass, so that the file elaborates at the pins is taken from
  the package's own build, not re-checked here.
- Ownership against open pull requests whose files were not supplied was not checked. In particular
  the open revision of TiltingTheory (its title speaks of extending from tilting objects to complexes
  and modules) could not be read; README 6.1 and the scope say tilting objects of a triangulated
  category "belong with TiltingTheory", and TiltingTheory on main does not define them, so whether
  that revision states them, and whether 6.1's recalled definition then duplicates it, is open.
- Not opened in the sources: Neeman2024Acta Remark 8.2; GanatraPardonShende2024 Section 2.2 beyond
  footnote 7 and the statement of Lemma A.4; Vishik2024 pp. 2, 18, 23; the sentence of
  GorchinskiyOrlov2013 Section 1 on additivity of Hochschild homology was located (source line 128)
  but its references to Keller and Kuznetsov were not followed.
- The claims about published results recorded as Remarks (Beilinson, Krah, Gorchinskiy–Orlov,
  Neeman, Aihara–Iyama Example 2.5(a)) were checked as citations only, not as mathematics.

## Source issues

- **Gap** in DimitrovHaidenKatzarkovKontsevich2014 at Proposition 2.2(a), printed page 5: the source says the product inequality for complexities holds for any three objects; it should assume both factors finite, since E₁ = E₃ = k, E₂ = 0 in D^b(k) gives 1 against 0 · ∞; affects a stated result.

Source independence: 31 passages compared with 21 sources, none shared beyond formulas and hypothesis lists the mathematics forces; largest share Kuznetsov2014, 11 of 82 locators; contents compared with Kuznetsov2014 (its sections: 1 semiorthogonal decompositions, 2 homological projective duality, 3 categorical resolutions, 4 examples of duality): independent, the nine layers map onto no run of its sections, and the order Layer 1 → 2 → 3 → 4 is forced by the Needs lines of 2.1, 3.1 and 4.1.

Research link: Layers 2–5 state the notions of Kuznetsov–Shinder (2025), Krah (2024) and Gorchinskiy–Orlov (2013); Layers 1 and 7 those of Neeman's approximability papers (2021, 2024, 2026) and Rouquier (2008); 2.3 those of Fargues–Scholze (2021); Layer 8 Dimitrov–Haiden–Katzarkov–Kontsevich (2014). Rests on the sources read and the README's Remarks.

## For the human reviewers

- Scope: by its own summary (README lines 10–12) the roadmap proves no theorem of the cited papers; its nine Lean theorems are the standard elementary facts about the definitions. Whether a dictionary of this kind is wanted is yours to decide.
- Not tested: the open TiltingTheory revision was not among the files supplied, so the boundary between its tilting objects and README 6.1 was not compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "32dd923d2551608c06d5f1fe6383c82fce3fb4e1", "job": "RT-TriangulatedGenerationAndDecompositionsDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
