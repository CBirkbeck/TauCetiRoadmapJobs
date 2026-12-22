Verdict: design
Name: RepresentationTheoryOfGroupsAndAlgebrasDictionary
Base: none
Owner: none

## Scope

This is a dictionary roadmap, as filed (board issue #41466; the whole filed text is
`packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/filed.md`). It states definitions in
the generality that research papers need, each with a few checks: computed values, degenerate
cases, agreement with a familiar notion, non-examples. It states nothing else.

Some definitions need an existence or independence theorem before they make sense. These are
cited targets with a locator and are not planned:

- the splitting theorem of Derksen–Weyman–Zelevinsky, and the well-definedness of mutation up to
  right-equivalence;
- Lusztig's existence of Jordan decompositions, and Späth's equivariant form;
- the independence of the tempered part of D(Bun_G) from the point x;
- Main Theorem 1.4.5 of AGKRRV (LS^restr is an étale stack);
- the existence of spectral actions;
- the adjunction Eis_! ⊣ CT_*.

The organisation has five layers, each named by its mathematics. Within a layer the order is the
order of construction. Each layer has a few prerequisite sections that the "No gaps" rule of the
filed text forces (see "Notions the filed Needs lines place where they are not" below).

- **Layer 1: Lusztig's organisation of the characters of finite reductive groups.**
  - Schur elements and generic degrees.
  - The a-invariant and a-truncated induction.
  - Families and dual families.
  - The dual finite reductive group, rational Lusztig series and unipotent characters.
  - Jordan decomposition of characters.
  - Parabolic induction of sheaves on adjoint quotients.
  - Associated cocharacters, the cocharacter filtration and Springer isomorphisms in good
    characteristic.
  - Generalised Gelfand–Graev characters.
- **Layer 2: inductive conditions for the McKay and Alperin–McKay conjectures.**
  - Character triples with the relations ≥, ≥_c and ≥_b.
  - ℓ′-degree characters.
  - The inductive McKay condition.
  - The inductive Alperin–McKay condition.
- **Layer 3: rational Cherednik algebras.**
  - Roots and coroots of the reflections of a complex reflection group.
  - The algebras H_{t,c}, with the ℏ-family and the exchanged convention.
- **Layer 4: quivers with potential.**
  - The completed path algebra with its adic topology.
  - The trace space and cyclic equivalence.
  - Cyclic derivatives.
  - Jacobian algebras.
  - Right-equivalence.
  - Trivial and reduced quivers with potential, and the reduced part.
  - Mutation.
  - Nondegeneracy.
  - Rigidity.
  - Corank.
- **Layer 5: the categories of the global geometric Langlands correspondence.**
  - D-modules and ind-constructible sheaves on prestacks.
  - Convolution.
  - The spherical Hecke category.
  - Constant term and Eisenstein functors.
  - Cuspidality.
  - Singular support and the global nilpotent cone.
  - Shv_Nilp(Bun_G).
  - LS^restr.
  - Spectral actions.
  - The Whittaker coefficient functor.
  - IndCoh with singular support.
  - The tempered part.

The five layers are nearly independent. Two layers use another:

- Layer 2 uses Layer 1 only in its examples (groups of Lie type).
- Layer 5 uses Layer 1's Langlands-dual conventions only through ReductiveGroupsPartII RG2.5.

So the design can be written and reviewed layer by layer.

**Owned elsewhere, cited and not restated.**

- **Deligne–Lusztig induction, geometric conjugacy and the geometric Lusztig series
  E(G^F, κ).** DeligneLusztigTheory §1.8. This roadmap is on main; the filed "pr 3027" is
  stale: #3027 is an open revision of it.
- **Gelfand–Graev representations.**
  - ReductiveGroups Layer 7i (§§7i.1–7i.3).
  - RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §2.1.
  - DeligneLusztigTheory §1.11.
  - Tau Ceti `TauCeti.gelfandGraev` for GL_n.
- **Finite reductive groups, Levi and parabolic subgroups, Harish-Chandra functors.**
  ReductiveGroups Layers 7a–7e, 9E.
- **Nilpotent orbits over ℂ, sl₂-triples, the grading by the cocharacter of a triple, component
  groups, the Springer resolution.** NilpotentOrbits §§0.4, 2.1–2.2, Layer 6.
- **The equal-parameter Hecke algebra of a finite Weyl group over ℤ[v, v⁻¹].**
  - Its normalised quadratic relation is (T_s − v)(T_s + v⁻¹) = 0.
  - Owner: SpringerResolutionAndCharacteristicCycles §11.3.
  - Hecke algebras of Coxeter systems: KazhdanLusztigCombinatorics.
  - Type A: TypeAHeckeAlgebras, with `TauCeti.TypeAHeckeAlgebra.canonicalTrace`.
- **Blocks, defect groups, block induction b^G and Brauer's first main theorem.**
  RepresentationTheory/ModularCharactersAndBlocks §7.1.
- **Automorphisms acting on characters.** ModularCharactersAndBlocksPartII §1.1.
- **Heights and height-zero characters.** ModularCharactersAndBlocksPartII §6.3.
- **The Brauer correspondent.** ModularCharactersAndBlocksPartII §6.4.
- **The Alperin–McKay predicate.** ModularCharactersAndBlocksPartII §9.2.
- **Projective representations, factor sets and the Clifford obstruction of a character triple.**
  - RepresentationTheory/InductionRestriction §§7.2, 7.5.
  - Tau Ceti `TauCeti.IsProjectiveInertiaExtension`, `TauCeti.cliffordObstruction`.
- **Quasisimple groups.** FiniteGroupInvariants §1.5.
- **Skew-group algebras.** McKaySkewGroup §§3.1–3.2, with Mathlib `SkewMonoidAlgebra`.
- **Pseudoreflection groups and real reflection groups.** ReflectionInvariantTheory Layers 2–3
  (Conventions item 4: reflecting hyperplanes, ℓ_H).
- **Path algebras.**
  - RepresentationTheory/QuiverRepresentations §0.1.
  - Tau Ceti `TauCeti.pathAlgebra`, in the later-factor-first convention.
- **The cyclic quotient of an algebra and the cyclic derivative on kQ.**
  - Tau Ceti `TauCeti.cyclicQuotient`, `TauCeti.commutatorSubmodule`,
    `TauCeti.PathAlgebra.cyclicDerivative`, `TauCeti.PathAlgebra.cyclicDerivativeCyclicQuotient`.
  - ZigzagPreprojective §6.1 uses them for Γ₃(Q, W).
- **Quiver and exchange-matrix mutation.**
  - ClusterAlgebras §1.1.
  - Tau Ceti `TauCeti.IceQuiver.mutation`, `TauCeti.matrixMutation`.
- **The uncompleted Jacobi algebra kQ/(∂_aW) and Tr(W) on representation spaces.**
  DonaldsonThomasTheoryDictionary §4.2 (open pull request #6898). That section states them
  inline and does not define the completed Jacobian algebra.
- **D-modules on smooth varieties, the characteristic variety and strongly equivariant
  D-modules.** SpringerResolutionAndCharacteristicCycles §§8.1–8.6, 9.8.
- **Additive convolution on 𝔸¹.** MixedHodgeModulesAndIrregularHodgeTheory §2.3.
- **Formal loop groups and the loop Grassmannian over ℂ.** FormalConnectionsOpers §§3.1, 3A.5.
- **Bun_G of a curve over a finite field, the Beilinson–Drinfeld Grassmannian, ℓ-adic sheaves on
  stacks of finite type and the classical (perverse) Satake category.**
  GlobalShtukasAndFunctionFieldLanglands §§0.1, 1.1, 1.4, 1.7.
- **Prestacks and quasi-coherent sheaves on them, quotients.** QuasicoherentSheavesOnPrestacks
  §§2.1–2.5 and Layer 7 (open pull request #2450).
- **Presentable stable categories, Lurie's tensor product, Verdier quotients, dualizable
  categories, localizations.** EnhancedDerivedSheaves E3.2 and E5:presentability.1–4.
- **Singular support of coherent complexes on classical lci parameter stacks.**
  LanglandsParameterStacks §§1.16–1.17. This is the narrower form of 5.11.
- **The Langlands dual group.** ReductiveGroupsPartII RG2.5.1.

**Notions the filed Needs lines place where they are not.** The "No gaps" rule of the filed text
makes each of these a section of this roadmap, placed before its first use.

1. **The completed path algebra k⟨⟨Q⟩⟩ with its adic topology** (4.1).
   - RepresentationTheory/QuiverRepresentations has only the path algebra. No "complete path
     algebra unit after §0.1" exists on main or in an open head.
   - NoncommutativeAndEquivariantIwasawa §0.5 is a lemma on complete filtrations with noetherian
     graded ring. It has no "adic topology unit" for a noncommutative algebra.
   - Mathlib's `Ideal.adicTopology` is commutative.
   - AnabelianGeometryAndNonabelianChabauty's "Completed path algebra" is the completed enveloping
     algebra of a unipotent Lie algebra, a different object.
2. **The trace space Tr(U) = U/{U, U} of a topological algebra, cyclic equivalence and potentials**
   (4.2). Tau Ceti has the discrete cyclic quotient only.
3. **Schur elements of a split symmetric algebra and the symmetrizing trace τ(T_w) = δ_{w,1}**
   (1.1). SpringerResolutionAndCharacteristicCycles §11.3 has the algebra, not the trace or Schur
   elements.
4. **a-truncated induction** (1.4).
5. **The dual finite reductive group (G*, F*)** (1.7).
   - RG2.5.1 has the dual group over ℤ with its Galois action, but not the dual Frobenius F*.
   - It also lacks the bijection between G^F-classes of pairs (T, θ) and G*^{F*}-classes of
     pairs (T*, s).
6. **Rational Lusztig series E(G^F, [s]) and unipotent characters** (1.8).
   - This includes the unipotent characters of a possibly disconnected reductive group.
   - DeligneLusztigTheory §1.8 indexes series by geometric classes κ only.
   - RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups ("Scope and ownership") leaves
     Jordan decomposition and unipotent characters beyond type A out.
7. **Associated cocharacters, the filtration U(λ, i), Springer isomorphisms and Kawanaka data
   in good characteristic** (1.11). NilpotentOrbits works over ℂ.
8. **Character triples with ≥, ≥_c and ≥_b** (2.1–2.2). No roadmap has them.
9. **Roots and coroots of a complex reflection with the normalisation of the Cherednik relation**
   (3.1). ReflectionInvariantTheory has the hyperplanes and the forms ℓ_H only.
10. **D-modules on prestacks locally almost of finite type, and ind-constructible sheaves on
    algebraic stacks** (5.1).
    - The ℓ-adic case on stacks of finite type is GlobalShtukasAndFunctionFieldLanglands §1.4.
    - D-modules on Bun_G and on ind-schemes such as Gr_G have no supplier.
11. **Beilinson's singular support of étale sheaves, its extension to stacks, and the global
    nilpotent cone Nilp ⊂ T*Bun_G** (5.6). EtaleCohomologyFoundations §F.2.3 is local
    acyclicity. No roadmap plans singular support of étale sheaves.
12. **The geometric constant term CT_* and Eisenstein functors Eis_!** (5.4).
13. **IndCoh on quasi-smooth derived stacks, and singular support of coherent complexes in
    Arinkin–Gaitsgory's sense** (5.11).
    - QuasicoherentSheavesOnPrestacks ("Not part of this roadmap") leaves ind-coherent sheaves
      out.
    - LanglandsParameterStacks §§1.16–1.17 cover classical syntomic charts only.
    - The tempered part needs the derived self-intersection pt ×_{𝔤^∨} pt, which is not
      classical.
14. **Derived stacks.** The filed "DerivedAlgebraicStacks (proposed)" names no roadmap; there is
    none on main, in an open pull request or on the board. Prestacks on animated rings are
    QuasicoherentSheavesOnPrestacks §2.1 (the AnRing context), and 5.8 uses them.

**Stale filed locators** (each checked; the design uses the corrected one):

- GlobalShtukasAndFunctionFieldLanglands §1.5 is fusion smallness. The 𝔾_m check δ_m ⋆ δ_n =
  δ_{m+n} is a Check of §1.7.
- "the rank-one case of Cherednik algebras in McKaySkewGroup": McKaySkewGroup has no Cherednik
  algebra.
  - Its §5.1 has deformed preprojective algebras, which are related to rank-one symplectic
    reflection algebras by a Morita equivalence (Crawley-Boevey–Holland). That relation is a
    theorem, at most a Remark here.
  - Layer 3 owns H_{t,c} in every rank, rank one included.
- InfinityCategoryTheory (#2270) and RightEquivalenceOfFormalPowerSeries (#4675) are open pull
  requests outside the board's merge order. See Suppliers.

**Boundaries.** As filed, the following are cited or left out:

- existence of Jordan decompositions and the classification of unipotent characters;
- the reduction theorems for the McKay and Alperin–McKay conjectures;
- the PBW theorem for Cherednik algebras;
- the splitting theorem and the well-definedness of mutation;
- the Satake equivalences and the geometric Langlands equivalence;
- Deligne–Lusztig induction (DeligneLusztigTheory) and blocks (ModularCharactersAndBlocks);
- Ginzburg DG algebras (ZigzagPreprojective);
- the local, ℓ-adic-over-𝔽_q and Fargues–Fontaine settings (GeometricRepresentationCategories,
  GlobalShtukasAndFunctionFieldLanglands, GeometricSatakeAndFusion,
  AutomorphicGaloisRepresentationsPartII AG2.6).

## Final targets

Section numbers are proposals for the design. Every section has its own *Needs* line and its
checks.

Every filed check was verified during triage, and each is true and non-empty, so none is dropped.
Where a filed check needs a hypothesis it omits, the hypothesis is named below.

Where the filed wording is a special case, the general form is a final target beside it, and the
filed form stays a final target as filed.

### Layer 1 (Lus03 §§19–20; Lusztig 1984 §§4.1–4.2 via Lus14; BDT20 §§1.2–1.3, 3–4, 6; Gec17 §§3–5; Spa25 §§2.4–2.6, 3.3; LNY24)

- **1.1 Symmetrizing traces and Schur elements** (new; Lus03 §§19.1–19.2).
  - For a split semisimple algebra with a symmetrizing trace, the Schur element of a simple
    module is defined through dual bases.
  - For the generic Iwahori–Hecke algebra the trace is τ(T_w) = δ_{w,1}.
  - The algebra is SpringerResolutionAndCharacteristicCycles §11.3's, with v² = t.
  - τ is the same in the normalised and unnormalised bases, so the Schur elements do not depend
    on that choice.
  - Checks:
    - the trivial and sign Schur elements, P_W(t) and P_W(t⁻¹);
    - at t = 1 the group algebra, where s_E = |W|/dim E.
- **1.2 Generic degree D_E.**
  - **Filed form:** a finite Weyl group with equal parameters, D_E = P_W(t)/s_{E_t}(t).
  - **General form (beside it):** a finite Coxeter group with a weight function L, where
    D_E = P_{W,L}/s_E lies in ℚ(v) (Lus03 §20 works in this setting).
  - Filed checks 1–3, all verified at triage:
    - D_1 = 1 and D_sgn = t^N;
    - D_E(1) = dim E;
    - S₃ gives 1, t + t², t³.
  - Remark, cited and not a check: for principal-series unipotent characters, D_E is the degree
    polynomial D_ρ of Gec17 §3.3.
- **1.3 a-invariant a(E).**
  - It is the order of vanishing at t = 0 of D_E.
  - It equals Lus03's a_E of Proposition 20.6 and Corollary 20.7. Their comparison is a check if
    short, else a Remark.
  - General form for (W, L) as in 1.2.
  - Filed checks 1–3, with a(sgn) = N as Lus03 Lemma 20.18 (a) (a_sgn = L(w_0)).
- **1.4 a-truncated induction** (new).
  - For a standard parabolic W_J and E′ ∈ Irr(W_J), it is the sum of the constituents E of
    Ind(E′) with a(E) = a(E′). Lusztig 1984 §4.1 is the original source.
  - Lus03 Proposition 20.14 gives a(E) ≥ a(E′) for every constituent. This is a cited Remark.
  - Check: on the trivial representation of W_J it picks out the trivial representation of W.
- **1.5 Lusztig families.**
  - **Filed form:** the recursive linking definition for a finite Weyl group, with the
    F-stable families of (W, σ) used by BDT20 §1.2.
  - **General form (beside it):** finite Coxeter groups with equal parameters, by the same
    recursion with 1.3.
  - Filed checks 1–3. Check 2 (B₂: {1}, {sgn} and the three-element family) was verified.
- **1.6 Dual family 𝔉* = 𝔉 ⊗ sgn** (BDT20 §1.3).
  - Filed checks 1–4.
  - In Check 4, ρ ⊗ sgn ≅ ρ for the unique two-dimensional irreducible representation of the
    dihedral group of order 8, and ε′ ⊗ sgn = ε″.
- **1.7 The dual finite reductive group (G*, F*)** (new).
  - The dual root datum comes from ReductiveGroupsPartII RG2.5.1; F* acts on it by the transpose
    of F.
  - It comes with the bijection between G^F-classes of (T, θ) and G*^{F*}-classes of (T*, s).
    That bijection is cited from the standard texts (Spa25 (2.6) recalls it).
  - Checks:
    - GL_n is self-dual;
    - SL_n ↔ PGL_n;
    - for a torus, T*^{F*} ≅ Irr(T^F), after fixing an embedding of the roots of unity of k^×
      into ℂ^× (as DeligneLusztigTheory's Conventions fix ι).
- **1.8 Rational Lusztig series E(G^F, [s]) and unipotent characters** (new; Spa25 §2.6; Gec17
  §4, opening paragraph).
  - Unipotent characters are E(G^F, [1]), the constituents of the R_w^1.
  - For a possibly disconnected reductive group they are the irreducible characters over
    unipotent characters of the identity component.
  - The partition Irr(G^F) = ⊔ E(G^F, [s]) is cited.
  - Check: the union over the rational classes in one geometric class κ is DeligneLusztigTheory
    §1.8's E(G^F, κ).
- **1.9 Jordan decomposition of characters**, as filed.
  - A bijection J_s with the multiplicity and degree conditions, onto unipotent characters of the
    possibly disconnected C_{G*}(s)^{F*}.
  - Existence (Lusztig; Gec17 Theorem 5.10 for connected centre) is cited.
  - The Out(G^F)-equivariance of a given J_s is a separate predicate (Spa25 Theorem B, §3.3).
  - Filed checks 1–2.
- **1.10 Parabolic induction of sheaves on adjoint quotients.**
  - **Filed form:** Ind = p_! q^* along L/L ← P/P → G/G, with p_! = p_* since p is proper.
  - **General form (beside it):** in each of three sheaf theories, each with its own supplier:
    - ℓ-adic sheaves on stacks over k̄, GlobalShtukasAndFunctionFieldLanglands §1.4;
    - Betti sheaves on complex stacks, as in LNY24 §1.6.3 (see Risks);
    - D-modules, through strongly equivariant D-modules, SpringerResolutionAndCharacteristicCycles
      §9.8.
  - Filed check 2 must say "applied to the constant sheaf on T/T, with P = B". Its value 2 is the
    number of Borel subgroups containing a regular semisimple element of GL₂, up to the sign of
    the shift convention.
  - Filed checks 1 and 3: the identity for P = G, and transitivity by proper base change.
- **1.11 Associated cocharacters, U(λ, i), Springer isomorphisms and Kawanaka data** (new).
  - Sources: BDT20 §§3.1, 3.4 (Lemma 3.6), §4.1, Definition 4.2, Definition 6.1, Lemma 6.5.
  - The setting is good characteristic.
  - Checks:
    - e = 0 has the trivial cocharacter;
    - a regular e has an even associated cocharacter, and U(λ, −2) = U(λ, −1) is the unipotent
      radical of a Borel subgroup;
    - over ℂ, λ is NilpotentOrbits §2.1's cocharacter of an sl₂-triple.
- **1.12 Generalised Gelfand–Graev character Γ_e** (BDT20 §6.2, (6.4), Definition 6.6;
  negative-weight convention), as filed.
  - Filed checks 1–4.
  - Check 3 identifies Γ_e for regular e with ReductiveGroups Layer 7i (§7i.1), and for GL_n with
    `TauCeti.gelfandGraev`.

### Layer 2 (CS26 §2.B; Ruh22 §1; Ruh25 §9.1)

- **2.1 Character triples, associated projective representations, ≥ and ≥_c** (new).
  - Sources: Ruh22 Definitions 1.1–1.2; CS26 Definition 2.5 and Lemma 2.6.
  - It is built on InductionRestriction §§7.2, 7.5.
  - Checks:
    - ≥_c is reflexive;
    - when χ extends to A, Lemma 2.6 (a) gives a sufficient condition for ≥_c;
    - restriction to an intermediate group J, Lemma 2.6 (c).
- **2.2 The block relation ≥_b** (new; Ruh22 Definition 1.6). Uses:
  - block induction from RepresentationTheory/ModularCharactersAndBlocks §7.1;
  - Brauer correspondents from ModularCharactersAndBlocksPartII §6.4.
  - Check: ≥_b implies ≥_c, by definition.
- **2.3 ℓ′-degree characters Irr_{ℓ′}(X)** (new, short).
  - Checks:
    - for an ℓ-group X, Irr_{ℓ′}(X) is the set of linear characters;
    - for an ℓ′-group, Irr_{ℓ′}(X) is all of Irr(X);
    - in a block of maximal defect, ModularCharactersAndBlocksPartII §6.3's height-zero
      characters are exactly its characters of ℓ′-degree, by the definition of height.
- **2.4 Inductive McKay condition** (CS26 Definition 2.7), as filed, for any finite group X.
  - Filed checks 1–4.
  - The A₅ counts (2: degrees 1, 3, 3, 5 against 1, 1, 1, 3; 5: four characters each) were
    verified.
- **2.5 Inductive Alperin–McKay condition.**
  - **Filed form:** the strong form for a block with non-central defect group (Ruh25
    Definition 9.1; Ruh22 Definition 1.9).
  - **General form (beside it):** the iAM-bijection condition of Ruh22 Definition 1.8, for any
    finite group. The strong form implies it (Ruh25 Remark 9.2, citing Navarro–Späth Lemma
    3.12).
  - Filed checks 1–4.
  - In Check 2, the principal 2-block of A₅ omits the degree-4 character, which has defect zero.

### Layer 3 (EG02 §§1, 4, (1.15); BAL24 §2.3)

- **3.1 Roots and coroots of a reflection** (new).
  - For a real reflection: α_s with s(α_s) = −α_s and α_s^∨ = 2(α_s, −)/(α_s, α_s) (EG02 §4).
  - For a complex reflection of order > 2, the design fixes the normalisation from EG02 §1, the
    symplectic-reflection form of (1.1) restricted to 𝔥 ⊕ 𝔥* (see Risks).
  - Check: for W = ℤ/2 on ℂ, ⟨α_s, α_s^∨⟩ = 2.
- **3.2 Rational Cherednik algebra H_{t,c}.**
  - **Filed form:** W generated by reflections on 𝔥, with ⟨α_s, α_s^∨⟩ = 2.
  - **General form (beside it):** every finite complex reflection group (EG02 §1, the paragraph
    before (1.15)).
  - Also included:
    - the ℏ-family over ℂ[ℏ];
    - the version with 𝔥 and 𝔥* exchanged, BAL24 §2.3.
  - Filed checks 1–4 were verified:
    - [y, x] = t − 2c·s for ℤ/2;
    - [y₁, x₁] = t − c·s and [y₁, x₂] = c·s for S₂;
    - the rescaling y ↦ λy gives H_{λt,λc} ≅ H_{t,c}.
  - H_{0,0} is Mathlib's `SkewMonoidAlgebra` over the polynomial ring, via McKaySkewGroup §3.1.

### Layer 4 (DWZ08 §§2–8; BW25 §§2–4; CG24 §§2–3)

- **4.1 Completed path algebra k⟨⟨Q⟩⟩** (new; DWZ08 Definition 2.2; BW25 §2.1, Definition
  2.5).
  - It carries the 𝔪-adic topology, the closure of ideals and the order of an element.
  - Checks:
    - one loop gives k[[x]] (DWZ08 Example 2.3);
    - an acyclic quiver gives kQ;
    - the inclusion of `TauCeti.pathAlgebra`.
- **4.2 Trace space, cyclic equivalence, potentials** (new; DWZ08 Definitions 3.1–3.2, 3.4,
  Proposition 3.5; BW25 Notation 2.6, Definition 2.7).
  - Check: on kQ, the closure of commutators restricts to Tau Ceti's `commutatorSubmodule` (a
    comparison check).
- **4.3 Cyclic derivative.**
  - **General form:** any finite quiver, loops allowed, as in DWZ08 Definition 3.1 (3.1). DWZ08
    §2 allows loops in quivers and excludes them only for quivers with potential (Definition
    4.1, (4.1)).
  - On kQ it is `TauCeti.PathAlgebra.cyclicDerivative`. The convention of the composition order
    must match Tau Ceti's later-factor-first one.
  - Filed checks 1–3, verified.
- **4.4 Jacobian algebra P(Q, W)** (DWZ08 Definition 3.1; BW25 Definition 3.1).
  - Filed checks 1–3, verified. Check 2 needs char k ∤ n + 1, not only characteristic 0.
  - Comparison check: P(Q, W) is the completion of DonaldsonThomasTheoryDictionary §4.2's
    kQ/(∂_aW) when W is a finite sum.
- **4.5 Right-equivalence** (DWZ08 Definition 4.2; direct sums from the paragraph after it).
  - Filed checks 1–2. Check 1 needs char k ≠ 2 for (1 + x)^{1/2}.
- **4.6 Trivial quiver with potential** (DWZ08 Definition 4.3, Proposition 4.4).
  - Filed checks 1–3. The loop x with W = x² is trivial only when char k ≠ 2.
- **4.7 Reduced quiver with potential** (DWZ08, paragraph before Theorem 4.6, (4.4)).
  - Filed checks 1–3. Check 3 needs that φ acts on degree two through φ^{(1)}.
- **4.8 Reduced part.**
  - **Filed form (DWZ setting):** no loops, any field; it is defined through the splitting
    theorem DWZ08 Theorem 4.6 (cited) and Definition 4.13.
  - **With loops:** k of characteristic 0 (BW25 Theorem 4.5, for the d-loop quiver over ℂ; BW25
    §1.8 allows any algebraically closed field of characteristic 0).
  - The filed "char k ≠ 2 with loops" goes beyond every source read (see Risks).
  - General form (beside it): the reduced arrow span A_red = A/∂S^{(2)} of DWZ08 (4.4). It is
    defined for every quiver with potential and needs no splitting theorem.
  - Filed checks 1–3, verified.
- **4.9 Mutation μ_k** (DWZ08 §5: (5.1)–(5.9), Theorem 5.2 and Corollary 5.4 cited, Definition
  5.5).
  - The hypothesis on k is (5.1). Taken at i = k, it also excludes loops at k, which the filed
    wording omits.
  - Filed checks 1–3, verified: linear A₃ ↔ the 3-cycle with its potential, and sinks/sources.
  - Check 1 agrees with ClusterAlgebras §1.1's matrix mutation, and with
    `TauCeti.IceQuiver.mutation`.
- **4.10 Nondegenerate** (DWZ08 Definition 7.2).
  - Filed checks 1–3. Check 3 is invariance under right-equivalence, from Theorem 5.2.
- **4.11 Rigid** (DWZ08 Definitions 6.7, 6.10, restated as (8.1); Examples 8.4–8.5).
  - Filed checks 1–2.
  - Further check: a rigid reduced quiver with potential is 2-acyclic (Proposition 8.1, a
    one-line argument).
- **4.12 Corank.**
  - **Filed form:** the d-loop quiver (BW25 Definition 4.3, Remark 4.4).
  - **General form (beside it):** dim A_red for any quiver with potential, by 4.8.
  - Filed checks 1–3, verified, including char 2 for xy + yx.
  - The comparison in check 3 with the commutative Hessian corank cites
    RightEquivalenceOfFormalPowerSeries Conventions if that roadmap is merged by design time.
    Otherwise the Hessian is computed in the check itself (see Suppliers).

### Layer 5 (FR25; AGKRRV; AG15; Ber21; DG16; Bei16; GLC1; RY24)

- **5.1 D-modules on prestacks locally almost of finite type, and ind-constructible sheaves**
  (new).
  - Sources: FR25 §§2.2.1, 2.2.3; RY24 §1.3.
  - The functors are !-pullback and de Rham pushforward along ind-representable maps.
  - Checks:
    - on a smooth variety, agreement with SpringerResolutionAndCharacteristicCycles Layer 8;
    - the ℓ-adic analogue is GlobalShtukasAndFunctionFieldLanglands §1.4.
- **5.2 Convolution of D-modules** on group ind-schemes, with the action of K-equivariant objects
  on categories with a strong action (RY24 §1.3), as filed.
  - Filed checks 1–3, with check 3's locator corrected to GlobalShtukasAndFunctionFieldLanglands
    §1.7.
- **5.3 Spherical Hecke category H^sph_x** (AG15 §12.2; FR25 §2.6.1).
  - **General form:** in each sheaf theory, as filed.
  - It is compared with GlobalShtukasAndFunctionFieldLanglands §1.7 (perverse, ℓ-adic) and
    GeometricSatakeAndFusion §2.4 (B_dR).
  - Filed checks 1–3.
- **5.4 Geometric constant term CT_* and Eisenstein Eis_!** (new; DG16 §0.2, §§1.1–1.2; AG15
  §13.1).
  - Check: for a torus, both are the identity.
- **5.5 Cuspidal objects D_cusp(Bun_G)** (FR25 Remark 1.2.7.1; DG16).
  - Filed checks 1–3. Check 2 cites the adjunction.
- **5.6 Singular support and the global nilpotent cone** (new).
  - Singular support is the characteristic variety (SpringerResolutionAndCharacteristicCycles
    §8.5) or Beilinson's SS (Bei16 §§1.2–1.3, existence cited). It extends to stacks
    smooth-locally (FR25 §2.2.4; AGKRRV §H.1.2).
  - The nilpotent cone Nilp follows AG15 §11.1 and FR25 §2.5.
  - Checks:
    - for D-modules the zero section is the lisse locus;
    - for 𝔾_m, Nilp is the zero section.
- **5.7 Shv_Nilp(Y)**, with Shv_Nilp(Bun_G) (AGKRRV §14.1; FR25 §2.2.4).
  - The variants are the everywhere-irregular subcone and the tempered and anti-tempered parts.
  - Filed checks 1–3.
- **5.8 LS^restr_H** (AGKRRV §§1.2–1.4, §1.4.2; relation to LS^dR in §4.1). It is built on
  prestacks on animated rings from QuasicoherentSheavesOnPrestacks §2.1.
  - Filed checks 1–3.
- **5.9 Spectral action datum** (AGKRRV §§8, 9.8; GLC1 §1.2; AG15 §12.7).
  - Existence is cited.
  - Filed checks 1–3.
  - Comparison with the Fargues–Scholze spectral action of AutomorphicGaloisRepresentationsPartII
    AG2.6.13 is a Remark, not a check.
- **5.10 Whittaker coefficient functor coeff and coeff^enh**, as filed.
  - Sources: FR25 §§5.1–5.2, §2.7.1 (exp in degree −1), §1.2.4; GLC1 §§1.3–1.4.
  - Filed checks 1–2, verified. Check 2: Bun_N^Ω = H¹(X, Ω)/H⁰(X, Ω), of dimension 1 − g.
- **5.11 IndCoh on quasi-smooth derived stacks and singular support of coherent complexes** (new;
  AG15 §§2, 4.1, 8; Ber21 §2.3).
  - Check: LanglandsParameterStacks §§1.16–1.17 is the classical lci case.
- **5.12 Tempered part** (Ber21 §§1.3–1.4, 2.6 (shearing); FR25 §2.6; AG15 §12.8), as filed.
  - The independence of x is cited.
  - Filed checks 1–3.

**Suggested.lean.** It states, against the pinned Mathlib and Tau Ceti, the definitions whose
carriers exist, and their short checks. Probably expressible:

- **Layer 4, nearly all of it.**
  - k⟨⟨Q⟩⟩ can be built as functions on Tau Ceti's total paths with the convolution product, each
    path having finitely many factorisations.
  - Cyclic derivative, trace space, Jacobian algebra, right-equivalence, trivial, reduced and
    corank.
  - Mutation of the quiver part, against `TauCeti.IceQuiver.mutation`.
- **Layer 2.** Character triples, ≥_c, Irr_{ℓ′} and the inductive McKay condition. They use
  Mathlib characters and Tau Ceti's projective inertia extensions. ≥_b needs a block carrier.
- **Layer 3.** H_{t,c} as a quotient of Mathlib's `SkewMonoidAlgebra` over `TensorAlgebra`.
- **Layer 1.** Schur elements of a split symmetric algebra, and the dual family.
  - Generic degrees and families for type A only, through `TauCeti.TypeAHeckeAlgebra`. Tau Ceti
    has no Iwahori–Hecke algebra of a general Coxeter system.

Layer 5, and Layer 1's sections on sheaves on stacks, Lusztig series, Jordan decomposition and
GGGRs, are README targets only (see Risks).

## Suppliers

Each is on main unless marked. This roadmap goes after QuasicoherentSheavesOnPrestacks (#2450,
position 236 of the merge order) and DonaldsonThomasTheoryDictionary (#6898, position 405).

- **Finite reductive groups and characters.**
  - DeligneLusztigTheory §§1.8, 1.11 (Conventions for signs and pairings).
  - RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §§2.1, 4.8 (Scope and
    ownership).
  - ReductiveGroups Layers 4, 7a–7e, 7i, 9E.
  - ReductiveGroupsPartII RG2.5.1.
  - NilpotentOrbits §§0.4, 2.1–2.2, Layer 6.
  - SpringerResolutionAndCharacteristicCycles §§2.1, 8.1–8.6, 9.8, 11.3.
  - KazhdanLusztigCombinatorics.
  - TypeAHeckeAlgebras §§1.1–1.2.
  - RepresentationTheory/RootSystems.
  - ReflectionInvariantTheory Layers 2–4.
- **Finite groups and blocks.**
  - RepresentationTheory/CharacterTheory.
  - RepresentationTheory/InductionRestriction §§7.2, 7.5.
  - RepresentationTheory/ModularCharactersAndBlocks §7.1.
  - ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2.
  - FiniteGroupInvariants §1.5.
- **Algebras and quivers.**
  - McKaySkewGroup §§3.1–3.2.
  - RepresentationTheory/QuiverRepresentations §0.1.
  - ZigzagPreprojective §6.1.
  - ClusterAlgebras §1.1.
  - DonaldsonThomasTheoryDictionary §4.2 (open pull request #6898), for a comparison only.
- **Sheaves, stacks and categories.**
  - EtaleCohomologyFoundations §F.2.3.
  - EtaleDualityAndPerverseSheaves.
  - GlobalShtukasAndFunctionFieldLanglands §§0.1, 1.1, 1.4, 1.7.
  - FormalConnectionsOpers §§3.1, 3A.5.
  - GeometricSatakeAndFusion §§2.1–2.4 (comparison).
  - MixedHodgeModulesAndIrregularHodgeTheory §2.3.
  - AutomorphicGaloisRepresentationsPartII AG2.6.12–2.6.13 (comparison).
  - LanglandsParameterStacks §§1.16–1.17.
  - GeometricRepresentationCategories §1.1 (actions on categories).
  - VirtualFundamentalClass §0.2.
  - SchemeAndStackFoundations §§1.17, 1.21.
  - EnhancedDerivedSheaves E3.2, E5:presentability.1–4.
  - QuasicoherentSheavesOnPrestacks §§2.1–2.5, Layer 7 (open pull request #2450).
- **Not suppliers.**
  - The InfinityCategoryTheory family (#2270) and RightEquivalenceOfFormalPowerSeries (#4675) are
    open pull requests that the board's merge order does not contain.
  - The design takes localizations and presentable categories from EnhancedDerivedSheaves E3.2
    and E5:presentability, which QuasicoherentSheavesOnPrestacks also uses.
  - It cites #4675 only in a comparison check of 4.12, and only if #4675 has merged by then.
  - PresentableNCategories (position 504) and AdjointFunctorsAndLocalizations (position 506) are
    not needed.
- **Pinned libraries.**
  - Tau Ceti:
    - `TauCeti.pathAlgebra`, `TauCeti.cyclicQuotient`, `TauCeti.commutatorSubmodule`;
    - `TauCeti.PathAlgebra.cyclicDerivative`, `TauCeti.PathAlgebra.cyclicDerivativeCyclicQuotient`;
    - `TauCeti.IceQuiver.mutation`, `TauCeti.matrixMutation`;
    - `TauCeti.gelfandGraev`;
    - `TauCeti.TypeAHeckeAlgebra.canonicalTrace`;
    - `TauCeti.IsProjectiveInertiaExtension`, `TauCeti.cliffordObstruction`;
    - `TauCeti.irreducibleCharacters`.
  - Mathlib:
    - `CoxeterSystem` and its length;
    - `SkewMonoidAlgebra`, `TensorAlgebra`, `FreeAlgebra`;
    - `MvPowerSeries`, `PowerSeries`;
    - `Quiver`;
    - `IsLinearTopology`;
    - characters of finite groups;
    - `SSet.Quasicategory` (through EnhancedDerivedSheaves).

## Consumers

- **A later roadmap on the McKay and Alperin–McKay reduction theorems.**
  ModularCharactersAndBlocksPartII leaves the inductive conditions and every reduction theorem to
  such a roadmap, in its "Downstream consumers" and "Scope and ownership". That roadmap consumes
  Layer 2.
- **DeligneLusztigTheory and RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups.** A
  Part II on Jordan decomposition and the classification of unipotent characters consumes
  1.7–1.9. Lusztig's character sheaves consume 1.10 and 1.12.
- **DonaldsonThomasTheoryDictionary** (§§4.2, 7.1, 8.2: Jacobi algebras, CoHA and BPS sheaves of
  quivers with potential) and **ZigzagPreprojective** (the completed Γ₃(Q, W)) consume 4.1–4.4.
- **ClusterAlgebras** (categorification of quiver mutation) consumes 4.9–4.11.
- **SymplecticContactAndFloerTopologyDictionary** (design on the board), for Legendrian fillings
  and cluster seeds as in CG24, consumes Layer 4.
- **MacdonaldParkingFunctions.** Its "rational-Cherednik" paragraph says a rational-Cherednik
  construction would have to be owned separately; it consumes 3.2.
- **GeometricRepresentationCategories, GeometricSatakeAndFusion,
  GlobalShtukasAndFunctionFieldLanglandsPartII, AutomorphicGaloisRepresentationsPartII and
  ExcursionOperatorsAndSpectralActionPartII.** The global de Rham and Betti analogues of their
  Hecke categories and spectral actions are 5.3 and 5.9.
- **Later roadmaps on the census papers.** Their main theorems lie outside this dictionary:
  - unitriangularity (BDT20);
  - the commuting stack (LNY24);
  - the McKay conjecture (CS26, Spa25);
  - Alperin–McKay for p = 2 (Ruh25);
  - Procesi bundles (BAL24);
  - noncommutative normal forms (BW25);
  - Lagrangian fillings (CG24);
  - Whittaker non-vanishing (FR25);
  - critical-level localization (RY24).

## Sources

All are recorded in `packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/sources.toml`.
Each is open-repository and certified, read as the arXiv version named in its version note. The
design checks the published numbering where it cites a published version.

- **The census papers (ten).**
  - **CG24** Casals–Gao, Invent. Math. 237 (2024), arXiv:2308.00043v3: §§1–3.
  - **FR25** Færgeman–Raskin, J. Amer. Math. Soc. 38 (2025), arXiv:2207.02955v1: §§1.2, 2.2,
    2.5–2.7, 5.1–5.2.
  - **BDT20** Brunat–Dudas–Taylor, Ann. of Math. 192 (2020), arXiv:1910.08830v3: §§1.2–1.3,
    3.1, 3.4, 4.1, Definitions 4.2, 6.1, 6.6, §6.2.
  - **LNY24** Li–Nadler–Yun, Ann. of Math. 200 (2024), arXiv:2301.02618v3: §§1.3.2–1.3.3,
    1.6.3, 2.7.8.
  - **Spa25** Späth, Invent. Math. 242 (2025), arXiv:2304.07373v2: §§2.4, 2.6, Theorem B, §3.3.
  - **CS26** Cabanes–Späth, Ann. of Math. 203 (2026), arXiv:2410.20392v2: §2.B, Definitions
    2.5, 2.7, Lemma 2.6.
  - **Ruh25** Ruhstorfer, Ann. of Math. 201 (2025), arXiv:2204.06373v1: Definition 9.1, Remark
    9.2. The arXiv v1 title is shorter than the published one.
  - **BAL24** Boixeda Alvarez–Losev, Duke Math. J. 173 (2024), arXiv:2104.09543v1: §2.3.
  - **BW25** Brown–Wemyss, Forum Math. Pi 13 (2025), arXiv:2111.05900v4: §§1.8, 2.1, 3, 4.1.
  - **RY24** Raskin–Yang, Ann. of Math. 200 (2024), arXiv:2203.13885v1: §1.3.
- **Background, open.**
  - **DWZ08** Derksen–Weyman–Zelevinsky, arXiv:0704.0649v4: Definitions 2.2–8.1 as listed under
    Layer 4.
  - **EG02** Etingof–Ginzburg, arXiv:math/0011114v6: §1, (1.15), §4.
  - **Ruh22** Ruhstorfer, Adv. Math. 394 (2022), arXiv:2010.04499v2: Definitions 1.1, 1.2, 1.6,
    1.8, 1.9.
  - **Lus03** Lusztig, *Hecke algebras with unequal parameters*, arXiv:math/0208154v2:
    §§19.1–19.2, Proposition 20.6, Corollary 20.7, Proposition 20.14, Lemma 20.18.
  - **Lus14** Lusztig, *Families and Springer's correspondence*, arXiv:1201.5593v3: the
    introduction. It is the open witness that families are Lusztig 1984 §4.2, and a_E is §4.1.
  - **Gec17** Geck, *A first guide to the character theory of finite groups of Lie type*,
    arXiv:1705.05083v4: §§3.3–3.4, §4, Theorem 5.10.
  - **AGKRRV** Arinkin–Gaitsgory–Kazhdan–Raskin–Rozenblyum–Varshavsky, arXiv:2010.01906v2:
    §§1.2–1.4, 4.1, 8, 9.8, 14.1.
  - **AG15** Arinkin–Gaitsgory, Selecta Math. 21 (2015), arXiv:1201.6343v4: §§2, 4.1, 8, 10,
    11.1, 12.2, 12.7–12.8, 13.1.
  - **Ber21** Beraldo, Invent. Math. 225 (2021), arXiv:1904.10903v4: §§1.3–1.4, 2.3, 2.5–2.6, 3.
  - **DG16** Drinfeld–Gaitsgory, *Geometric constant term functor(s)*, arXiv:1311.2071v4: §§0.2,
    0.6, 1.1–1.2.
  - **Bei16** Beilinson, *Constructible sheaves are holonomic*, arXiv:1505.06768v8: §§1.2–1.3.
  - **GLC1** Gaitsgory–Raskin, arXiv:2405.03599v3: §§1.1–1.5, 3.1, 5.2.
- **Not requested; for the design.**
  - Lusztig, *Characters of reductive groups over a finite field* (Ann. of Math. Studies 107,
    1984): §4.1 (a_E, b_E) and §4.2 (families). It was not read. Its locators are witnessed by
    Lus14's introduction, and BDT20 §1.2 cites §4 for families. The design cites it uncertified,
    by these locators, or cites BDT20 and Lus14 alone.
  - Geck–Malle, *The character theory of finite groups of Lie type* (CUP 2020): Definition 2.6.1
    and Theorem 2.6.2, as cited by Spa25 §2.6.
  - Digne–Michel, *Representations of finite groups of Lie type*: Definition 13.10, duality, as
    cited by Ruh25.
  - Navarro, *Character theory and the McKay conjecture* (CUP 2018): Definition 10.14, as cited
    by CS26 Definition 2.5.
  - Kawanaka's papers on GGGRs.
  - Geck–Pfeiffer, *Characters of finite Coxeter groups and Iwahori–Hecke algebras*.
  - All are paywalled books or articles. The open sources above state what the design needs with
    locators, so no `needs-references.toml` request is made.
  - The arXiv chapter of Geck–Malle (arXiv:1608.01156) was read and is not cited: it does not
    contain the duality of (G, F) and (G*, F*).

## Risks

- **Layer 5 sits far above the library.**
  - D-modules on prestacks need Gaitsgory–Rozenblyum's theory (crystals, IndCoh of the de Rham
    prestack). Neither library nor any roadmap has it.
  - IndCoh and singular support on quasi-smooth derived stacks are likewise missing.
    QuasicoherentSheavesOnPrestacks excludes IndCoh.
  - Beilinson's singular support is missing.
  - Strong loop-group actions are missing too; GeometricRepresentationCategories has 1-categorical
    actions.
  - Every Layer 5 definition will be a README target only. The design must state each on the
    carriers named in "Notions…" items 10–14, and keep each check checkable on finite-dimensional
    or torus cases.
  - Splitting Layer 5 into its own dictionary is a fallback if the README grows too long.
- **Betti sheaves on complex stacks (1.10, LNY24 §1.6.3) have no supplier.** Neither do sheaves in
  the analytic topology on complex algebraic stacks. The design states 1.10 in the ℓ-adic and
  D-module theories, which have suppliers, and the Betti case as a variant.
- **Positive-characteristic nilpotent orbits (1.11) have no supplier.** NilpotentOrbits is over ℂ.
  Associated cocharacters, Springer isomorphisms and the good-characteristic hypotheses of
  Kawanaka data (BDT20 Definitions 4.2, 6.1) must be stated here, with Premet's and Kawanaka's
  theorems cited.
- **The Cherednik normalisation for non-real reflections (3.1).** EG02 states the explicit
  relation (1.15) for Weyl groups and §4 for real reflection groups, where ⟨α_s, α_s^∨⟩ = 2. For
  complex reflections of order > 2, the design must derive the normalisation from EG02 §1's
  symplectic-reflection relation, or read a further open source (for example Etingof–Ma's
  lecture notes, arXiv:1001.0432). The filed "⟨α_s, α_s^∨⟩ = 2" is not meaningful there as
  stated.
- **The reduced part with loops (4.8).** The filed wording allows loops whenever char k ≠ 2. The
  sources read give the splitting theorem without loops over any field (DWZ08 Theorem 4.6), and
  with loops over algebraically closed fields of characteristic 0 (BW25 Theorem 4.5, §1.8). The
  design either:
  - restricts the loop case to characteristic 0;
  - or finds a legal source for characteristic p ≠ 2;
  - or keeps "char ≠ 2" only for the reduced arrow span (DWZ08 (4.4)), which needs no theorem.
- **Missing hypotheses in filed checks** (named in Final targets):
  - 4.4 check 2 needs char k ∤ n + 1;
  - 4.5 check 1 and 4.6 check 2 need char k ≠ 2;
  - 4.9 needs no loop at k;
  - 1.10 check 2 needs "of the constant sheaf, P = B".
  A design that copies the filed checks verbatim would state false checks.
- **Open suppliers.**
  - DonaldsonThomasTheoryDictionary #6898 could renumber §4.2, and QuasicoherentSheavesOnPrestacks
    #2450 could renumber §§2.1–2.5, before they merge. The design cites them by section and checks
    the head it reads.
  - #4675 and #2270 lie outside the merge order and are not suppliers.
- **No Iwahori–Hecke algebra of a general Coxeter system in Tau Ceti.** Generic degrees, the
  a-invariant and families are README targets beyond type A, unless the design builds the Hecke
  algebra in Suggested.lean from Mathlib's `CoxeterSystem`.
- **Version numbering.** Ruh25 was read as arXiv v1, whose title differs from the Annals title.
  FR25, BAL24 and RY24 were read as arXiv v1. The design checks definition numbers against the
  published versions, or cites the arXiv versions read.
- **Scope breadth.** Five areas share one dictionary. They interact only through notation, so the
  design can be reviewed layer by layer.
