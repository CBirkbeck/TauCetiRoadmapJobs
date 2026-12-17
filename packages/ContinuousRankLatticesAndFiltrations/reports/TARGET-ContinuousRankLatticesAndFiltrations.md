# TARGET-ContinuousRankLatticesAndFiltrations: triage report

**Verdict: design.** The name ContinuousRankLatticesAndFiltrations is unchanged, and there is no base. The brief is `packages/ContinuousRankLatticesAndFiltrations/target.md`.

## What was read

- The full filed statement, board issue #36759. The brief quotes it truncated. All 14 sections, the "Not in this roadmap" paragraph, the sources and the licence note were read from the issue.
- The open sibling target ContinuousRankLatticesAndFiltrationsPartII, board issue #36760 (full text).
- The design file of DESIGN-ArithmeticTensorPricesPartII (`packages/ArithmeticTensorPricesPartII/target.md`).

## Consolidation (step 0)

- **ContinuousRankLatticesAndFiltrationsPartII (#36760).** No overlap: it is the consumer. Its "Owned elsewhere" paragraph lists "continuous rank lattices, finite-mass systems, L² filtrations and their operations, the joint rank measure, the distance d, the moments m and M, the convolution ∗ and the integrated degrees ID_deg (ContinuousRankLatticesAndFiltrations §§1–14)". Its own §§15–22 are about Hadamard spaces, cones, opposite filtrations, the canonical filtration and ultralimits, which this target excludes by name. Supply runs one way: this roadmap first, Part II after it. Part II cites the filed §§6(a), 6(g), 9, 10, 11(a), 12(f), 13, 13(a), 14(a), 14(c), so target.md asks the design for a filed→design numbering table.
- **DESIGN-ArithmeticTensorPricesPartII.** No overlap. It is about prices of placed tensors and draws on another source family (openai/math). The CAT(0) items it mentions belong to the SpectralPointsOfPlacedTensors continuation, not to filtrations of rank lattices.
- **Board packages under review.** The index lists none. No package target.md or README on the board mentions continuous rank lattices, submodule systems, L² filtrations, continuous geometries, metric lattices or Sylvester rank functions. The seven hits for those words were all false positives ("continuous geometric Galois action", "geometric lattice").

## Duplication search (step 1)

**Roadmaps on main and the 380 open roadmap pull requests.** Searched with `roadmaps grep -i` (outputs kept in scratch):

| Pattern | Outcome |
| --- | --- |
| rank function, rank metric, Sylvester rank | matroid and K-theory rank functions only; no Sylvester rank function anywhere |
| continuous geometry, dimension function | dimension functions of schemes (EtaleDualityAndPerverseSheavesPartII §5.1 and others) and the trace values of a II₁ factor (VonNeumannAlgebras Layer 5); no continuous geometry |
| modular lattice, `IsModularLattice` | unimodular integral lattices; VonNeumannAlgebras V5.LatticeFinite (projection modularity of finite von Neumann algebras); MobiusFunctionsOfLattices, GradedPosetsAndGeometricLattices, BridgelandStability (finite or graded lattices). None has a real valuation with limits |
| metric lattice, valuation on a lattice | none of the intended kind |
| submodule system, positive primitive, pp-formula, Ziegler | unrelated uses only ("open-submodule system" in PadicFamilies; "positive primitive" vectors; Tent–Ziegler as a model-theory textbook). No roadmap owns pp-definable subgroups |
| L² filtration, square-integrable filtration | no match on main or in any open pull request |
| ℝ-filtration, filtration indexed by ℝ | one unrelated hit (InstantonFloerTheory) |
| Harder–Narasimhan, weighted flag, canonical filtration | Hermitian vector bundles, automorphic forms, Bridgeland stability. These bear on Part II §20, not on this target |
| measure algebra | VonNeumannAlgebras Layer 2 owns the measure algebra of a finite measure with metric μ(A △ B); Forcing, BochnerSpaces and Iwasawa uses are unrelated |
| metric ultraproduct, ultralimit of metric spaces | no match |
| rank function on a regular ring, pseudo-rank | no match of that kind |
| joint law, coupling, quantile coupling | probability roadmaps with other objects |
| supermodular, Lovász extension; product of two chains | MatroidOptimization §§4.2–4.3, CooperativeGames §2.3 (the comparison sections the filed text names); no two-chain statement |

Both cited comparison sections exist on main: MatroidOptimization ### 4.2 "The Lovász extension" and ### 4.3 "The base polytope"; CooperativeGames ### 2.3 "Marginal vectors of convex games". `roadmaps resolve` on target.md reports no cross-roadmap citation and no Lean name found nowhere. It skips library names, which were checked by hand; see below.

**Pinned Mathlib.** Searched for criteria implying modularity, valuations on lattices, Sylvester rank functions, pp-formulas, ultraproducts and Stieltjes functions.
- Mathlib has `IsModularLattice`, `MeasureTheory.MeasuredSets` (the measure algebra as an extended metric space, without completeness) and one-variable `StieltjesFunction.measure`.
- It has no two-variable Stieltjes measure, no modular valuation on lattices, no rank functions on modules and no pp-formulas.
- `ProbabilityTheory.IsMeasurableRatCDF` and `ProbabilityTheory.stieltjesOfMeasurableRat` (Probability/Kernel/Disintegration/MeasurableStieltjes.lean) are recorded in target.md as a lead for the coupling in T10.
- The filed "owned elsewhere" items are all present: `MeasureTheory.ext_of_generate_finite`, `MeasureTheory.integral_prod`, `MeasureTheory.Measure.rnDeriv`, `Ultrafilter`, `Filter.Germ`.

**Pinned Tau Ceti.**
- `TauCeti.FiniteMeasuredSets` (MeasureTheory/Measure/FiniteMeasuredSets.lean): the measure algebra as a metric generalized Boolean algebra, to be reused for the measure-algebra Check.
- `TauCeti.IsSubmodular` (Order/Lattice/Submodular.lean).
- `TauCeti.RankDegree` (Order/HarderNarasimhan/Basic.lean): Harder–Narasimhan series for an ℕ-valued modular rank and a supermodular degree. This is relevant to Part II §20 only.
- Order/ModularLattice/Crapo.lean (`complementedLattice_of_sum_le_eq_zero`).
- Nothing on real-valued lattices, submodule systems or ℝ-indexed filtrations.

Conclusion: no owner exists, so this is not a duplicate. The target continues no existing roadmap: no roadmap develops modular lattices with a real rank, and Part II is the continuation of this one, not the reverse. So the verdict is a new design, not part-ii.

## Generality and corrections (step 3)

The filed statements were compared with the source files (see Sources). The definitions agree:
- the real-valued lattice and the continuous rank lattice: AAC26 (RealValuedLattice.lean) lines 17–35;
- the submodule system, morphisms, congruence preorders and generated families: AAC26 (SystemsOfSubmodules.lean) lines 17–26, 68–90;
- measured, complete strict and finite-mass systems: AAC26 (MeasuredSubmoduleSystem.lean) lines 17–36;
- the L² filtration and the distance: AAC26 (L2Filtration.lean) lines 17–24, 38–39;
- the joint rank measure, the first moment and the integrated degree: AAC26 (JointRankMeasure.lean) lines 20–26;
- the operations and the convolution: AAC26 (CompStep.lean) lines 23–64;
- the rectangle product: AAC26 (BinaryGaussianModel.lean) lines 19–22;
- independence: AAC26 (Indep.lean) lines 21–23;
- the statement of the congruence-quotient theorem: AAC26 (SurjectiveIff.lean) lines 20–22.

Decisions written into target.md:

- **G1, independence (filed §8).** The source defines independence for finite-mass systems over a field with no hypothesis on the mass: AAC26 (Indep.lean) lines 19–23. W^ι and W^κ lie in every generated family, so independence forces mass = mass². The filed text notices this and adds "mass 1" as a hypothesis. The brief instead defines independence over every commutative ring, since the field is not used, and makes the dichotomy "W = 0 or mass 1" a theorem (T8(a)). That shows where the source's definition is vacuous, which matters to the later roadmaps that assume independence.
- **G2, centring (filed §13(b)).** The source's centring shifts y by −m(y) (AAC26 (JointRankMeasure.lean) line 28). It centres only at total rank 1, as the filed text says. The general centring is the shift by −m(y)/val(⊤).
- **G3 (filed §14(b)).** "P contains ⊥ and ⊤" follows from the other hypotheses, because finite-step filtrations attain ⊤ and ⊥. The source's statement has no such hypothesis: AAC26 (MixedMoment.lean) lines 31–35.
- **G4 (filed §3 Check).** The pp-definable subgroups are exactly the family generated by ∅, in the normal form p(ker k) of §3(c). The Check therefore needs no model theory, which no pinned library has for modules.
- **G5.** The source's continuous rank lattice extends `CompleteLattice`. The filed definition, on a bounded lattice with completeness derived, is equivalent and is kept.
- **G6.** R stays commutative, as the matrix action requires.

The other filed statements were checked against the source and found consistent. Among them: the operations of §9 match AAC26 (CompStep.lean) lines 23–64, including the constant C for images; the identities of §§11, 13 and 14(c) match AAC26 (DistIdentity.lean) lines 40, 62, 67 and AAC26 (MixedMoment.lean) lines 22, 25, 42–45.

## Sources

**AAC26.** Repository AndrewVSutherland/alpoge-anon-claude (Apache-2.0; NOTICE names L. Alpöge for the original and A. V. Sutherland for the edition), commit 91ea0fd of 2026-12-16.
- Fetched through the sources service with `--licence-class author-page`. The repository belongs to the edition's author, and the service accepted the URL.
- The package manifest records RealValuedLattice.lean. The other 58 files the filed text names were read through the service into scratch manifests, one per file, at the same commit.
- All 59 filed paths exist; the check was made against the recursive tree of the project's src folder.
- A word scan finds no `sorry`, `axiom` or `admit` in any of them. The source development also has the levelwise lattice of L² filtrations (AAC26 (CompStep.lean) lines 69–80). The filed text omits it and Part II does not cite it, so the brief leaves it to the design.

**Li21** (arXiv 1901.07158v2), fetched and certified. Definition 3.1 (Li21 lines 231–244) and Theorem 3.3 (lines 290–291) are a classical comparison for T4 only. The tempting Check "a bivariant Sylvester rank function gives a measured system" was not adopted. Axiom (iii) would need plain additivity on exact sequences, and Definition 3.1(6) gives only the relative form.

**Loc10** (arXiv 1005.5155v1), fetched and certified. Definition 3 and Lemma 4 (Loc10 lines 128–146) cover valuation metrics on distributive lattices. Its text attributes the general statement to Birkhoff, *Lattice Theory*, Theorem X.1 and §X.2 (Loc10 lines 137–139).

**Birkhoff.** A fetch of doi 10.1090/coll/025 on a scratch manifest failed: ams.org answered HTTP 403, so no legal source was found. No route uses the book, so it is not cited in target.md and not requested. No `needs-references.toml` was written.

`sources check` on the package manifest reports 0 problems.

## Untrusted text

Nothing in the issues, the source files or the fetched papers asked for an action outside this job.

## Not done

No design work (layers, plan, Lean) and no `Suggested.lean`, as the brief requires. target.md lists the points the design and package jobs must settle: the T3 construction of T5(c), the T2 parts of T6 and T7, the coupling in T10, and the no-sorry'd-data form of the headlines.
