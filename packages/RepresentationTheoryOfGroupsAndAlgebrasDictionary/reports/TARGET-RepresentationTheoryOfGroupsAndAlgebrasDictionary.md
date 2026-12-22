# Triage report: TARGET-RepresentationTheoryOfGroupsAndAlgebrasDictionary

**Verdict: design.** The roadmap is a new dictionary, RepresentationTheoryOfGroupsAndAlgebrasDictionary.

- It does not merge into any open target or design.
- Neither library and no roadmap (on main, in an open pull request or on the board) owns any of
  its 28 filed definitions.
- It extends no single base roadmap in one direction. Its five layers draw on about thirty
  suppliers, so it is not a Part II.

## What was searched

**Consolidation.** Every open target and design on the board was checked by mathematical object.
Each was read from its `target.md`, or its filed statement where no file exists. The packages
with any hit for the filed notions were then read in full:

- LanglandsParametersAndPacketsDictionary. Its "tempered" is a property of L-parameters, not the
  tempered part of a spherical module category.
- ModularCharactersAndBlocksPartII. It leaves the inductive conditions to later roadmaps; see
  below.
- DonaldsonThomasTheoryDictionary (#6898). Its §4.2 states the uncompleted Jacobi algebra
  kQ/(∂_aW) inline for representation stacks; there is no completed Jacobian algebra, mutation,
  reduction or rigidity.
- UnipotentCharacterSheavesAndModularPackets (#6721) and UnipotentCharacterSheavesOverFiniteFields
  (#6792). These cover unipotent groups (Boyarchenko–Drinfeld), and their scope sections leave
  reductive character sheaves out.

The board's remaining open items are PressureLaws, NoPatch, the elliptic-curve collection, and
the other dictionaries: SeveralComplexVariables, MathematicalQuantumTheory, ToricLogarithmic,
RicciFlat, NonpositiveCurvature, GeometricCalculusOfVariations, FluidMechanics and Symplectic. None
of them plans these objects.

**Ownership.** `roadmaps grep` was run over main and all open heads, for:

- generic degree, Schur element, a-function / a-invariant, families, two-sided cells;
- unipotent character, rational Lusztig series, Jordan decomposition;
- (G*, F*), Gelfand–Graev and generalised Gelfand–Graev, Kawanaka, associated cocharacter,
  Springer isomorphism;
- inductive (Alperin–)McKay, character triple, ≥_c / ≥_b;
- Cherednik;
- quivers with potential, Jacobian algebra, cyclic derivative, complete path algebra, cyclic
  equivalence / trace space, right-equivalence;
- (spherical) Hecke category, restricted local systems, spectral action, Whittaker coefficient /
  Bun_N, singular support, global nilpotent cone, D-modules on stacks, tempered / anti-tempered,
  cuspidal D-modules, constant-term / Eisenstein functors;
- IndCoh, quasi-smooth, Lurie tensor product, affine Grassmannian, Bun_G.

Only the hits listed under "Owned elsewhere" in `target.md` are real. All the others are unrelated
uses of the words: "generic degree" of a map, "Jordan decomposition" of elements, "Schur element"
of PSH algebras, and so on.

**Libraries.** The pinned Tau Ceti and Mathlib were grepped for:

- Cherednik algebras, Jacobian algebras, right-equivalence, Schur elements, generic degrees;
- Lusztig, character triples, McKay;
- mutation, Gelfand–Graev, skew-group algebras;
- Hecke algebras of Coxeter systems.

The hits:

- **Cyclic derivatives and quotients on kQ.** `TauCeti.pathAlgebra`, `TauCeti.cyclicQuotient`,
  `TauCeti.commutatorSubmodule`, `TauCeti.PathAlgebra.cyclicDerivative`,
  `TauCeti.PathAlgebra.cyclicDerivativeCyclicQuotient`. Tau Ceti has no completed path algebra.
- **Cluster mutation.** `TauCeti.IceQuiver.mutation` and `TauCeti.matrixMutation`.
- **Gelfand–Graev.** `TauCeti.gelfandGraev`, for GL_n only.
- **Type A Hecke algebras.** `TauCeti.TypeAHeckeAlgebra.canonicalTrace`. There is no
  Iwahori–Hecke algebra of a general Coxeter system.
- **Projective representations and Clifford theory.** `TauCeti.IsProjectiveInertiaExtension` and
  `TauCeti.cliffordObstruction`.
- **Mathlib.** `SkewMonoidAlgebra`, `CoxeterSystem` and `IsLinearTopology`.

Each name was checked by grep in the pinned sources. `roadmaps resolve` on `target.md` found no
unresolved cross-roadmap citations or roadmap Lean names; it does not check library names.

## What was found about the filed suppliers

Each filed Needs locator was read on main or at its open head. The design should follow the
corrections in `target.md`.

**Correct as filed:**

- DeligneLusztigTheory §1.8. It is on main; "pr 3027" is an open revision.
- RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups. Its scope leaves out Jordan
  decomposition and unipotent characters beyond type A.
- ReductiveGroups Layer 7i.
- SpringerResolutionAndCharacteristicCycles:
  - §2.1;
  - §11.3, the equal-parameter Hecke algebra over ℤ[v, v⁻¹] with (T_s − v)(T_s + v⁻¹) = 0;
  - Layer 8.
- ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2.
- InductionRestriction §7.5.
- FiniteGroupInvariants §1.5.
- ZigzagPreprojective §6.1.
- ClusterAlgebras §1.1.
- MixedHodgeModulesAndIrregularHodgeTheory §2.3.
- FormalConnectionsOpers §§3.1, 3A.5.
- GlobalShtukasAndFunctionFieldLanglands §§0.1, 1.1, 1.4, 1.7.
- GeometricSatakeAndFusion §§2.1–2.4.
- AutomorphicGaloisRepresentationsPartII AG2.6.12–2.6.13.
- ReductiveGroupsPartII RG2.5.1.
- VirtualFundamentalClass §0.2.
- RepresentationTheory/ModularCharactersAndBlocks §7.1 (block induction).

**Not as filed:**

- RepresentationTheory/QuiverRepresentations has no "complete path algebra unit after §0.1".
- NoncommutativeAndEquivariantIwasawa has no "adic topology unit after §0.5". Its §0.5 is a lemma
  on complete filtrations.
- McKaySkewGroup has no Cherednik algebra, of rank one or any other.
- GlobalShtukasAndFunctionFieldLanglands §1.5 is fusion smallness. The 𝔾_m convolution check is
  in §1.7.
- EtaleCohomologyFoundations §F.2.3 is local acyclicity. Singular support of étale sheaves is
  planned nowhere.
- "DerivedAlgebraicStacks (proposed)" names nothing.
- NilpotentOrbits works over ℂ only.
- QuasicoherentSheavesOnPrestacks (#2450) leaves IndCoh out.
- LanglandsParameterStacks §§1.16–1.17 define singular support only on classical syntomic
  charts.

**Outside the merge order.** InfinityCategoryTheory (#2270) and RightEquivalenceOfFormalPowerSeries
(#4675) are open pull requests, but neither is in `merge-order/ORDER.txt`. So neither is a
supplier:

- EnhancedDerivedSheaves E3.2 and E5:presentability.1–4 on main replace #2270.
- #4675 is only a conditional comparison.

These findings make up the fourteen prerequisite sections that `target.md` lists. The filed "No
gaps" rule forces them.

## Checks verified

Each filed check was verified by hand. The non-obvious ones:

- **Generic degrees.**
  - D_sgn = t^N, from the dual basis q^{−ℓ(w)}T_{w⁻¹}.
  - For S₃ the generic degrees are 1, t + t², t³.
  - D_E(1) = dim E, from the group algebra at t = 1.
- **B₂ families and duals.** ρ ⊗ sgn ≅ ρ, and ε′ ⊗ sgn = ε″.
- **A₅ counts.**
  - Irr_{2′}: degrees 1, 3, 3, 5 against 1, 1, 1, 3.
  - Irr_{5′}: 1, 3, 3, 4 against Irr(D₁₀).
  - In the principal 2-block, the degree-4 character has defect zero.
- **Cherednik relations.**
  - [y, x] = t − 2c·s for ℤ/2.
  - [y₁, x₁] = t − c·s and [y₁, x₂] = c·s for S₂.
  - The rescaling isomorphism y ↦ λy.
- **QP calculations.**
  - ∂_x(x²y) = xy + yx.
  - P(Q, x^{n+1}) = k[[x]]/(xⁿ). This needs char k ∤ n + 1.
  - x² ∼ x² + x³ via x(1 + x)^{1/2}. This needs char ≠ 2.
  - Mutation of linear A₃ and back, reduced by the change of variables c′ = c + a*b*.
  - Degeneracy of the oriented 3-cycle with W = 0.
  - Rigidity of abc.
  - The coranks of x² + y³, x²y and xy + yx, in characteristic ≠ 2 and in characteristic 2.
- **GGGRs.**
  - e = 0 gives the regular character.
  - For regular e: λ is even and U(λ, −1) = U(λ, −2) = U.
  - The degree formula holds.
- **Whittaker.** For PGL₂, Bun_N^Ω = H¹(X, Ω)/H⁰(X, Ω) ≅ 𝔸¹ × B𝔾_a^g, of dimension 1 − g.

Four filed checks need hypotheses they omit:

- 4.4 check 2 needs char k ∤ n + 1;
- 4.5 check 1 and 4.6 check 2 need char k ≠ 2;
- mutation needs no loop at k (DWZ08 condition (5.1) at i = k);
- 1.10 check 2 must induce the constant sheaf with P = B.

`target.md` names each. One filed generality goes beyond the sources read: the reduced part with
loops in characteristic p ≠ 2. It is listed as a Risk with the design's three options.

## Generality

The general forms stated beside the filed ones:

- **Generic degree and a-invariant:** a finite Coxeter group with a weight function (Lus03 §20).
- **Families:** finite Coxeter groups with equal parameters.
- **Parabolic induction:** three sheaf theories.
- **Inductive AM:** the iAM-bijection condition for any finite group (Ruh22 Definition 1.8). The
  filed strong form stays.
- **Cherednik algebras:** all complex reflection groups. Their normalisation is a Risk.
- **Cyclic derivative and quivers with potential:** loops allowed.
- **Corank:** dim A_red for any quiver with potential.
- **Reduced part:** the reduced arrow span DWZ08 (4.4) for every quiver with potential.

## Sources and witnesses

`packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/sources.toml` records 22 sources, all
open-repository and certified: the ten census papers and twelve background works. `sources check`
reports 0 problems.

The fetches were made through the sources service into scratch manifests and then merged. The
title line of each extraction was checked against the intended work, and all match.

Witnesses for the key locators:

- **DWZ08.**
  - Definition 2.2: DWZ08 line 285.
  - Definitions 3.1, 3.2, 3.4: lines 374–408.
  - Definition 4.1, whose (4.1) excludes loops: lines 528–534.
  - Definitions 4.2–4.3: lines 535–557.
  - Reduced quivers with potential and Theorem 4.6: lines 581–592.
  - Definition 4.13: line 837.
  - §5 with (5.1)–(5.9): lines 879–920.
  - Definition 5.5: line 1081.
  - Definition 6.10 and (8.1): lines 1370, 1493.
  - Definition 7.2: line 1421.
- **BDT20.**
  - Families and duals: lines 121–135 and 201–206.
  - Associated cocharacters: lines 580–586.
  - Definition 6.6 with (6.4): lines 1026–1037.
- **Cabanes–Späth.** CS26 Definitions 2.5 and 2.7: CS26 lines 473–503.
- **Ruhstorfer.**
  - Definitions 1.1, 1.2, 1.6: Ruh22 lines 108–158.
  - Definition 9.1: Ruh25 lines 1325–1336.
- **EG02.** (1.15): EG02 lines 331–341. §4: lines 1607–1621.
- **BAL24.** §2.3: BAL24 lines 323–338.
- **BW25.**
  - Conventions: BW25 lines 442–444.
  - Definition 4.3 and Remark 4.4: lines 873–888.
  - Theorem 4.5: lines 889–893.
- **Lus03.**
  - Proposition 19.2: Lus03 line 3847.
  - Proposition 20.6: line 3973.
  - Corollary 20.7: line 4002.
  - Proposition 20.14: line 4080.
  - Lemma 20.18: line 4147.
- **Lus14.** The locators of Lusztig 1984 §§4.1–4.2: Lus14 lines 14, 31 and 965.
- **Gec17.**
  - §3.3: Gec17 lines 380–390.
  - Unipotent characters: lines 522–524.
- **Spa25.** §2.6: Spa25 lines 429–450. Theorem B: lines 140–148.
- **FR25.**
  - §§2.2.1–2.2.4: FR25 lines 572–605.
  - §2.6: lines 774–791.
  - §§5.1–5.2.1: lines 1114–1159.
- **LNY24.** LNY24 lines 216–240 and 429–433.
- **AGKRRV.** §1.4.2: AGKRRV line 1275.

**Read but not recorded.** Geck–Malle's arXiv chapter (arXiv:1608.01156) does not contain the
duality of (G, F) and (G*, F*), so it is not in the manifest.

**Named in prose for the design, not requested.** Lusztig 1984, Geck–Malle 2020, Digne–Michel,
Navarro 2018, Kawanaka and Geck–Pfeiffer are paywalled books or papers. The open sources state
what the design needs with locators.

**No `needs-references.toml` request.** No text the triage needs is missing, and the job need not
be parked.

## Untrusted text

Nothing in the filed text, the roadmaps read or the fetched papers asked for any action outside
this job. No suspicious passage was found.
