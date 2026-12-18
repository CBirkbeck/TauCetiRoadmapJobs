<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38214#issuecomment-7834058233 -->
Review (claude) of 4a82202

Verdict: accepted

**Source independence:** 7 passages compared with 1 source (the definitions 1.1, 4.1, 5.1, the transport hypotheses of 2.1, and the statements 1.3(b), 4.4(b), 6.2, against seven files of AAC26), none shared: the source is Lean code without prose, no identifier of it is used, and what agrees is the list of conditions the mathematics forces; largest share AAC26, 20 of 20 locators; contents compared with AAC26's folders and import order: independent.

**Research link:** Layers 5 and 6 define and construct the arithmetic Gaussian geometry on which the Lean developments of Alpöge, Anonymous and Claude (2026, readable edition by Sutherland) rest their projects on abc, Roth, the subspace theorem and class groups, and on zeros of L-functions; from the README's source list and the AAC26 files read. No refereed text found.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for AAC26 (a GitHub repository, unrefereed), which carries base change, residue data and arithmetic Gaussian geometries. The field is mathematics (algebra and arithmetic). No cited author matches the design's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no statement was found false, unsupported or unowned, every supplier citation resolves to a section that states what is used, and every sampled locator was found in the source. There are five small corrections (two doubled folders in source paths, a `*Needs:*` line that omits Layer 3, restriction of scalars of finite-mass systems used beyond the generality in which 1.1(a) states it, five Checks that every candidate passes, and one present-tense sentence about a roadmap that is only planned) and two format notes; none blocks.

There are no findings.

## C01 — Three sections give the source files of project 14 with a folder written twice, so the paths lead nowhere

A reader who follows the Sources convention cannot open the files cited for the pairing bound. The Conventions define RPA as `P/RationalPointApproximation/StepIntegrals` and GRE as `P/GaloisReductionEstimates/PrimeDigitCones` (the Sources bullet, line 28), and 4.4 cites `RPA/PrimesSubCondition.lean` accordingly. But the source lines of 4.5 (line 448), 4.6 (line 473) and 5.3 (line 569) write `RPA/StepIntegrals/IntegralIdentityRes.lean`, `RPA/StepIntegrals/PrimesSubCondition.lean` and `GRE/PrimeDigitCones/DigitsCore.lean`. I fetched both spellings at the cited commit: `P/RationalPointApproximation/StepIntegrals/IntegralIdentityRes.lean` and `P/GaloisReductionEstimates/PrimeDigitCones/DigitsCore.lean` exist, and the paths with the folder repeated are not found. The same three strings are in the locators of 4.5, 4.6 and 5.3 in `design/plan.json`.

The smallest change: write `RPA/IntegralIdentityRes.lean`, `RPA/PrimesSubCondition.lean` and `GRE/DigitsCore.lean` in those three source lines and in the plan.

## C02 — The `*Needs:*` line of 4.1 does not list the image defect that its definition and its statement (d) use

An implementer reading 4.1's needs would not see that residue data cannot be stated before Layer 3. (N5) and 4.1(d) are written with `ldef_r(t, S)`, which the opening of Layer 3 defines, and the Check "t = 1 and t = 0 in (d)" uses 3.2(a) (`ldef_r(1, S) = 0`); the definition also takes a saturated realisation from ArithmeticGaussianGeometries 2.1. The needs line of 4.1 (line 337) lists neither, and the Dependencies paragraph of Layer 4 (line 481) repeats the omission, while `design/plan.json` lists `target:3.2` among the prerequisites of 4.1. The layer's opening sentence names both, so nothing is unowned; the line is only incomplete.

The smallest change: add "3.2 (the image defect; 3.2(a) in a Check)" and "ArithmeticGaussianGeometries 2.1" to the needs line of 4.1 and to the sentence on 4.1 in the Dependencies of Layer 4.

## C03 — Layers 3 to 5 read a system over ℚ (or over an A-algebra K) as a finite-mass system over ℤ (or A), but the roadmap states that restriction only for a field extension

Layer 3 takes "M a system over K of mass 1, read over A" for a commutative A-algebra K, and Layers 4 and 5 take M over ℚ read over ℤ; ArithmeticGaussianGeometries 2.1, which they then apply, asks for a finite-mass system over A. The Conventions (line 18) cite LatticeSystemsWithRealScalingAndPlaces 4.5 for this, and that section states restriction of scalars for submodule systems, lattice systems and closed systems, not for measured or finite-mass systems. The one place where this roadmap proves that a restricted system is again a finite-mass system with the same rel, rank and mass is 1.1(a), and it is stated for a field extension K′/K only. The fact is true along any map of commutative rings, by the route 1.1(a) already gives (the axioms (i)–(iv), completeness, strictness and finite mass quantify over matrices only through their action), so no result is in doubt; but the clause as used has no section that states it.

The smallest change: state 1.1(a) for a map of commutative rings R′ → R and a finite-mass system over R (the route is unchanged), and cite it in the opening of Layer 3 and of Layer 4.

## C04 — Five Checks hold for every candidate and so test nothing

A Check that cannot fail gives an implementer no way to catch a wrong definition. "Congruence with itself" in 1.3 (hypothesis and conclusion coincide), "The identity" in 1.4 (ψ = id, B′ = B), "K′ = K" in 4.3, "g = 1" in 5.2 and "Comparable steps" in 6.1 (which reads r_ℓ(U′) = r_ℓ(U′)) are tautologies: each would hold for any map put in place of the one defined.

One Check for 1.3(a) that says something, and that I verified: the congruence conclusion also holds for the map A ↦ (K′ ⊗_K A)² into the system N₂ of the Checks of 1.4, which is not a base change, because rank(Σ_i t_i·(K′ ⊗ U_(α_i))²) = dim_(K′)(Σ_i t_i·(K′ ⊗ U_(α_i))) is the value in the field system of K′; so (a) rests on (B1)–(B4) and not on (B5), as its route shows. For the others the author would either drop them or replace them by an instance with a computed value (for 5.2, the constants Check already does this work).

## C05 — The scope says that GaussianModelsFromPlanarPricesPartII "constructs" a binary seed model, although that roadmap is only planned

A reader takes the sentence under "Not in this roadmap" (line 664) as a pointer to an existing statement. GaussianModelsFromPlanarPricesPartII is not on main, is not an open roadmap pull request and is not in the merge order; on the board it has a target description and no design in the branch I read. The Downstream consumers and the Boundaries already say "is planned to" of every other roadmap of that kind.

The smallest change: "which GaussianModelsFromPlanarPricesPartII is planned to construct from a certificate".

## N01 — `ENNReal.tsum_eq_iSup_sum` is deprecated at the pin

At the pinned Mathlib the declaration in `Mathlib/Topology/Algebra/InfiniteSum/ENNReal.lean` carries a deprecation (since 2026-10-20) in favour of the root `tsum_eq_iSup_sum` of `Mathlib/Topology/Algebra/InfiniteSum/Order.lean`. The Values bullet of the Conventions and the Mathlib contract would name the root declaration.

## N02 — The Check "Field systems" of 1.1 verifies (B5) on lines only

It shows that a line K′·v is t·B(A). One more clause would close it: a sum of two such images is again one, t·B(A) + t₁·B(A₁) = [t | t₁]·B(A ⊕ A₁), as in the route of 1.4, and every subspace of K′^ι is a finite sum of lines.

## Verified sound

**Principles.** No route-specific shortcut (base change is for every algebraic extension with no separability, residue data over every field, Layer 3 over every commutative ring); the base roadmap is imported by section and nothing of it is restated; all seven suppliers are earlier in the merge order; no `set_option`, no algorithm, no copied passage, no machine path, no pull-request number in the three files. The design has no Lean file, so the Lean form, the one-tactic probe and the elaboration do not apply at this stage: elaboration is not available in this lane, and nothing was elaborated.

**The two statements planned for other roadmaps.** Layer 3 (belonging with ArithmeticGaussianGeometries Layer 2) and 4.5 (belonging with LatticeSystemsWithRealScalingAndPlaces Layer 13) are stated here in a layer and a section of their own, each with the sentence saying where it belongs. That is the right place: neither natural owner is on main (one is a board package, the other an open pull request). I checked that neither owner already states them: ArithmeticGaussianGeometries has no image defect in Layers 1–6, RealisationOfMatrixRankFunctionalsPartII 7.1 is about one prime acting by a scaling, and Layer 13 of LatticeSystemsWithRealScalingAndPlaces has no bound at the lattice of a filtration with integer jumps. Both use nothing of this roadmap, as the scope says (the needs lines of 3.1, 3.2 and 4.5 cite suppliers only). The README carries no gap token and no "must provide" line.

**Dependency check.** Output of the direction check on the README:

```
candidate: ArithmeticGaussianGeometriesPartII is not in the merge order yet; checked as if placed after ArithmeticGaussianGeometries (the intake inserts it when its design is accepted)
depcheck: 42 roadmaps, 142 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Within the roadmap the needs lines give 1.1 → 1.2, 1.3 → 1.4, 1.5; 2.1 → 2.2; 3.1 → 3.2; 4.1 → 4.2 → 4.3, 4.4, 4.5 → 4.6; 5.1 → 5.2, 5.3; 6.1 → 6.2, with no backward edge.

**Sources: the sample.** One source, AAC26, cited in all 20 sections. I read at the cited commit the cached file FMS/BaseChange.lean and fetched 25 further files; all exist except under the two doubled paths of C01. For the fifteen sampled targets:

- 1.2, 1.5: FMS/Length.lean and FMS/ComapSubmodule.lean exist (the measured system on the extended module); the README says rightly that the explicit system, its independence of the basis and the towers are its own.
- 1.3, 1.4: FMS/BaseChange.lean has the structure with the six fields matching (B1)–(B5) (AAC26 lines 20–33), existence under algebraicity (line 34), congruence (lines 78–96), the unique extension of morphisms (line 97) and of actions (line 126). P14 GGG/AppRange.lean states rank invariance under t ↦ t^P from F_P to its algebraic closure (lines 19–21 of its text), through the adjoined finite field, as 1.3 says. Uniqueness 1.4(c) and every automorphism are the README's own, as it says.
- 2.1: SRI/CardIdentity2.lean has the transport structure over two fields with the fields rank, top, act, pair (lines 46–50 of its text) and the box-sum step at preserved distance (lines 23–31).
- 3.1, 5.3(a), (b): MDD/RedBound.lean and LSD/SubHI.lean exist; they were opened for existence and not read line by line (see Not verifiable).
- 4.1: SRI/NumberFieldFinrankCondition.lean defines the structure over any field K with exactly (N1)–(N5), the bound of (N5) being the relative size of the realisation of tS over t applied to the realisation of S (lines 20–31).
- 4.2, 4.3: SRI/IntCastSurjectiveAct.lean, SRI/DepSubalgebraEndDegreeDepData.lean, SRI/SurjectiveEqCone.lean exist; SRI/AppEqRel.lean extends residue data along a base change with the extended action (lines 48–52); P14 GGG/PrimesEqRed.lean builds the geometry with the two extra properties (line 74).
- 4.4, 5.3(c): P14 ISS/ResRed.lean states the rank identity for an integer matrix (line 210 of its text), and ISS/SupIdem.lean applies it at [1 1] to get the join form (lines 25–30) and from it the meet condition (line 32); P14 RPA/PrimesSubCondition.lean defines the meet form exactly as 4.4(b) (lines 15–18).
- 4.5, 4.6, 5.3(d): P14 RPA/IntegralIdentityRes.lean has the purity identity scale_(−t)(U) ∩ o = U (line 24), the local height bound at a lattice above o (lines 63, 113, 129) and the pairing bound from the meet condition (lines 202, 249, 279); P14 GRE/DigitsCore.lean defines the pairing-bound condition (line 28).
- 5.1, 5.2: SRI/ArithmeticGaussianGeometry.lean has the structure with 21 fields matching (A1)–(A21) (lines 30–67), the derived notions (lines 71–80), the equivariance of the pairing (line 101) and the fixed-filtration statement (line 86); SRI/SurjectiveIffValuation.lean builds the place of a saturated realisation at mass 1 (line 27).
- 6.1, 6.2: SRI/SurjectiveIffValuation.lean has existence from a power-invariant model and from a binary model (lines 40, 68); P14 GGG/ExistsArithmeticGeometryWithFrobeniusAndStepJoins.lean composes the chain binary → mixed alphabet → represented → power-invariant → geometry (lines 17–23); GGE/Diophantine/BinaryGaussianModel.lean and P14 GGE14/Analytic/BinaryGaussianModel.lean exist.

The author flagged no locator as unverified. The manifest records the one work under one key with the folder-level locator; nothing was added to it.

**Library names at the pin.** Opened in the pinned Mathlib: `Algebra.leftMulMatrix` (an algebra homomorphism) and `Algebra.leftMulMatrix_eq_repr_mul` in `Mathlib/LinearAlgebra/Matrix/ToLin.lean`, whose entry (i, j) is the i-th coordinate of x·b_j, which is the column convention of the witness λ_b(i) = [[0, −1], [1, 0]]; `IntermediateField.map` and `IntermediateField.equivMap` in `Mathlib/FieldTheory/IntermediateField/Basic.lean`; `IntermediateField.finiteDimensional_adjoin` in `Mathlib/FieldTheory/IntermediateField/Adjoin/Basic.lean`; `Algebra.IsAlgebraic` in `Mathlib/RingTheory/Algebraic/Defs.lean`; `Module.Basis.map` in `Mathlib/LinearAlgebra/Basis/Defs.lean`; `Submodule.baseChange` in `Mathlib/LinearAlgebra/TensorProduct/Tower.lean`; `Submodule.baseChangeOrderEmbedding` in `Mathlib/RingTheory/Flat/FaithfullyFlat/Basic.lean` (it needs faithful flatness, as 1.5 says); `Module.Flat`; `AlgebraicClosure`; `FiniteField.frobeniusAlgEquivOfAlgebraic` in `Mathlib/FieldTheory/Finite/Basic.lean`, whose underlying map is x ↦ x^q with q the cardinality of the base field, so c ↦ c^P over F_P; `padicValInt`; `Real.log_nat_eq_sum_factorization` (log n as the sum of t·log p over the factorisation); `Nat.factorization_def`; `Real.negMulLog`; `Nat.Primes`; `ENNReal.tsum_eq_iSup_sum` (present, deprecated: N01). The pinned Tau Ceti has no submodule systems, closed systems, Gaussian geometries or rank functions of this kind (the only hits for "rank function" are matroid ranks and ranks of projective modules), so nothing of the library is restated.

**Supplier citations.** Every citation of a needs line was resolved: the five roadmaps that are open pull requests at their heads, ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII in their accepted designs on the board. Abbreviations: CRL = ContinuousRankLatticesAndFiltrations, CRL-II its Part II, LS = LatticeSystemsWithRealScalingAndPlaces, RM-II = RealisationOfMatrixRankFunctionalsPartII, EP = EntropyProfilesAndGaussianModels, EP-II its Part II, AGG = ArithmeticGaussianGeometries.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CRL 9.2 | yes | yes | ⊕, products, powers, column images |
| 1.1 | CRL 9.3 | yes | yes | morphisms = bounded-lattice maps commuting with images and preimages; actions |
| 1.1 | CRL 10.1 | yes | yes | axioms (i)–(iv), completeness, strictness, finite mass; field system in its Checks |
| 1.1 | CRL 10.2 | yes | yes | rank–nullity, modularity, strict monotonicity, rel = rank − rank of meet |
| 1.1 | CRL 12.1 | yes | yes | rank-preserving morphisms preserve rel, are injective, commute with joins and meets, preserve mass |
| 1.1 | LS 4.5 | yes | yes | restriction of scalars of submodule, lattice and closed systems (see C03 for finite-mass systems) |
| 1.2 | CRL 9.2 | yes | yes | ⊕, products, powers, column images |
| 1.2 | CRL 10.1 | yes | yes | axioms (i)–(iv), completeness, strictness, finite mass; field system in its Checks |
| 1.2 | CRL 10.2 | yes | yes | rank–nullity, modularity, strict monotonicity, rel = rank − rank of meet |
| 1.3 | CRL 9.2 | yes | yes | ⊕, products, powers, column images |
| 1.4 | AGG 1.1 | yes | yes | (b) uniqueness on a dense set, (d) join form |
| 1.4 | CRL 9.3 | yes | yes | morphisms = bounded-lattice maps commuting with images and preimages; actions |
| 1.4 | CRL 10.2 | yes | yes | rank–nullity, modularity, strict monotonicity, rel = rank − rank of meet |
| 1.4 | CRL 10.3 | yes | yes | each Sub(ι) a continuous rank lattice |
| 1.4 | CRL 12.1 | yes | yes | rank-preserving morphisms preserve rel, are injective, commute with joins and meets, preserve mass |
| 1.5 | CRL 10.1 | yes | yes | axioms (i)–(iv), completeness, strictness, finite mass; field system in its Checks |
| 1.5 | CRL 11.6 | yes | yes | completion of every measured system, rel-preserving with dense image |
| 2.1 | EP-II 5.1 | yes | yes | Gaussian geometry over a commutative ring; its eight axioms are pairwise or the hypotheses of 2.1 |
| 2.1 | EP 4.6 | yes | yes | block-copy data and pow_c |
| 2.1 | CRL 4.2 | yes | yes | ν determined by val(x_a ⊓ y_b) |
| 2.1 | CRL 5.1 | yes | yes | d² and M from ν; d² = M(x,x)+M(y,y)−2M(x,y) |
| 2.1 | CRL-II 8.2 | yes | yes | monotone val-preserving f with f(⊤) = ⊤: f∘x is L², (a) 1-Lipschitz and pairing increases, (b) ∗ preserved at preserved distance |
| 2.2 | EP-II 5.1 | yes | yes | Gaussian geometry over a commutative ring; its eight axioms are pairwise or the hypotheses of 2.1 |
| 2.2 | CRL 9.4 | yes | yes | generated families |
| 3.1 | AGG 2.1 | yes | yes | (R1)–(R4); (a) r(tS) = sat(t·r(S)); (d) at mass 1 |
| 3.1 | LS 13.3 | yes | yes | (c): st = 1 makes tS pure |
| 3.2 | AGG 2.1 | yes | yes | (R1)–(R4); (a) r(tS) = sat(t·r(S)); (d) at mass 1 |
| 3.2 | LS 4.2 | yes | yes | purity, lr, rate, sat, v-scalar condition; v ≥ 0 |
| 3.2 | LS 5.2 | yes | yes | (b): rel(S, scale_t S) = t·rate(S) |
| 3.2 | LS 5.4 | yes | yes | (a): lr(sat S) = rate(S) |
| 3.2 | LS 7.2 | yes | yes | rel(o^ι, pY) = v(det p) + rel(o^ι, Y), Y closed in o^ι |
| 3.2 | LS 8.1 | yes | yes | actions preserve rel, commute with images, scale, closed bounds |
| 3.2 | RM-II 1.1 | yes | yes | rel(A ⊕ C, B ⊕ C′) = rel(A, B) + rel(C, C′) in [0, ∞] |
| 3.2 | CRL 10.1 | yes | yes | axioms (i)–(iv), completeness, strictness, finite mass; field system in its Checks |
| 4.1 | EP-II 5.1 | yes | yes | Gaussian geometry over a commutative ring; its eight axioms are pairwise or the hypotheses of 2.1 |
| 4.1 | EP-II 5.2 | yes | yes | action of 𝒢 on L² filtrations |
| 4.1 | CRL 1.3 | yes | yes | (b): directed joins exist and val is their supremum |
| 4.1 | CRL 3.2 | yes | yes | const_c, one-step and finite-step filtrations, shifts |
| 4.1 | CRL 3.3 | yes | yes | reparametrisations as joins; shifts, dilations, truncations, discretisations are instances |
| 4.1 | CRL 10.2 | yes | yes | rank–nullity, modularity, strict monotonicity, rel = rank − rank of meet |
| 4.1 | CRL-II 8.2 | yes | yes | monotone val-preserving f with f(⊤) = ⊤: f∘x is L², (a) 1-Lipschitz and pairing increases, (b) ∗ preserved at preserved distance |
| 4.2 | AGG 2.1 | yes | yes | (R1)–(R4); (a) r(tS) = sat(t·r(S)); (d) at mass 1 |
| 4.2 | LS 8.1 | yes | yes | actions preserve rel, commute with images, scale, closed bounds |
| 4.2 | LS 9.1 | yes | yes | reduction M of mass 1 with e |
| 4.2 | LS 9.2 | yes | yes | ρ: rank ρ(S) = lr(S), commutes with +, images, ⊕; rel(ρS, ρS′) = rel(S, S′ + scale_1 o) |
| 4.2 | LS 9.3 | yes | yes | (a): M over F_P under the scalar condition at P; (b) and its Check for the trivial condition |
| 4.2 | LS 9.4 | yes | yes | induced action b_g(ρS) = ρ(a_g S), over F_P |
| 4.2 | CRL 10.1 | yes | yes | axioms (i)–(iv), completeness, strictness, finite mass; field system in its Checks |
| 4.2 | CRL 10.2 | yes | yes | rank–nullity, modularity, strict monotonicity, rel = rank − rank of meet |
| 4.4 | AGG 2.1 | yes | yes | (R1)–(R4); (a) r(tS) = sat(t·r(S)); (d) at mass 1 |
| 4.4 | LS 4.2 | yes | yes | purity, lr, rate, sat, v-scalar condition; v ≥ 0 |
| 4.4 | CRL 10.1 | yes | yes | axioms (i)–(iv), completeness, strictness, finite mass; field system in its Checks |
| 4.4 | CRL 10.2 | yes | yes | rank–nullity, modularity, strict monotonicity, rel = rank − rank of meet |
| 4.4 | CRL 12.3 | yes | yes | sub-quotient A/B with rank rel(·, B) |
| 4.5 | LS 4.2 | yes | yes | purity, lr, rate, sat, v-scalar condition; v ≥ 0 |
| 4.5 | LS 4.3 | yes | yes | (c): closed S with rel(o, S) < ∞ is a lattice |
| 4.5 | LS 4.4 | yes | yes | scale is a flow of automorphisms preserving rel |
| 4.5 | LS 5.3 | yes | yes | (b): for pure S, rel(S, scale_t o) = rel(S, scale_t S) = t·lr(S) |
| 4.5 | LS 11.1 | yes | yes | realisations; r(⊤) = o, r(⊥) = 0 |
| 4.5 | LS 11.2 | yes | yes | n(s) the least closed upper bound; ind n(y) = m(y) |
| 4.5 | LS 11.3 | yes | yes | (b): n(s(·−c)) = scale_(−c) n(s) |
| 4.5 | LS 13.1 | yes | yes | (a), (b): h(S, n) = φ·lr(S) − rel(scale_(−φ) S, n) for n ⊆ scale_(−φ) o |
| 4.5 | LS 13.2 | yes | yes | (a), (b): h(S, o) = 0, h(S, scale_(−ϑ) n) = h(S, n) + ϑ·lr(S) |
| 4.5 | CRL 3.2 | yes | yes | const_c, one-step and finite-step filtrations, shifts |
| 4.5 | CRL 10.1 | yes | yes | axioms (i)–(iv), completeness, strictness, finite mass; field system in its Checks |
| 4.6 | LS 11.1 | yes | yes | realisations; r(⊤) = o, r(⊥) = 0 |
| 4.6 | LS 12.2 | yes | yes | places; (a) every closed system with a realisation is a place with B = X; (b) ev(y) = scale_(m(y)) Λ(y), ind ev = 0 |
| 4.6 | LS 12.3 | yes | yes | (c), (d) and the Check b_y(ev y) = ‖y°‖² |
| 4.6 | LS 13.2 | yes | yes | (a), (b): h(S, o) = 0, h(S, scale_(−ϑ) n) = h(S, n) + ϑ·lr(S) |
| 4.6 | LS 13.5 | yes | yes | b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y, ind n = 0 |
| 4.6 | CRL 5.1 | yes | yes | d² and M from ν; d² = M(x,x)+M(y,y)−2M(x,y) |
| 4.6 | CRL 6.4 | yes | yes | (a): finite-step filtrations dense |
| 4.6 | CRL 8.1 | yes | yes | (b): M(1_S, x) = ∫(val(S ⊓ x_a) − [a ≤ 0]·val(S)) da, M(1_⊤, x) = m(x) |
| 4.6 | CRL-II 4.1 | yes | yes | (d): ⟨z, ·⟩ is ‖z‖-Lipschitz |
| 4.6 | CRL-II 7.2 | yes | yes | (b): ⟨x, y⟩ = M(x, y) on the cone of L² filtrations |
| 5.1 | EP-II 5.1 | yes | yes | Gaussian geometry over a commutative ring; its eight axioms are pairwise or the hypotheses of 2.1 |
| 5.1 | EP-II 5.2 | yes | yes | action of 𝒢 on L² filtrations |
| 5.1 | EP 7.1 | yes | yes | closed classes, independence |
| 5.1 | EP 8.2 | yes | yes | row allocations of (v, sh) and E(v, w) |
| 5.1 | AGG 2.1 | yes | yes | (R1)–(R4); (a) r(tS) = sat(t·r(S)); (d) at mass 1 |
| 5.1 | LS 4.2 | yes | yes | purity, lr, rate, sat, v-scalar condition; v ≥ 0 |
| 5.1 | LS 8.1 | yes | yes | actions preserve rel, commute with images, scale, closed bounds |
| 5.1 | LS 8.2 | yes | yes | Γ acts on X by isometries fixing o |
| 5.1 | LS 11.4 | yes | yes | (c): Λ = n, 1-Lipschitz |
| 5.1 | LS 12.2 | yes | yes | places; (a) every closed system with a realisation is a place with B = X; (b) ev(y) = scale_(m(y)) Λ(y), ind ev = 0 |
| 5.1 | LS 12.3 | yes | yes | (c), (d) and the Check b_y(ev y) = ‖y°‖² |
| 5.1 | CRL 9.4 | yes | yes | generated families |
| 5.1 | CRL 10.3 | yes | yes | each Sub(ι) a continuous rank lattice |
| 5.2 | LS 8.1 | yes | yes | actions preserve rel, commute with images, scale, closed bounds |
| 5.2 | LS 8.2 | yes | yes | Γ acts on X by isometries fixing o |
| 5.2 | LS 12.2 | yes | yes | places; (a) every closed system with a realisation is a place with B = X; (b) ev(y) = scale_(m(y)) Λ(y), ind ev = 0 |
| 5.2 | LS 12.4 | yes | yes | equivariance of ev and b under (g, σ) |
| 5.2 | EP-II 5.2 | yes | yes | action of 𝒢 on L² filtrations |
| 5.2 | EP-II 5.5 | yes | yes | hypotheses (prod) and density of the step family in Sub(1) |
| 6.1 | AGG 2.1 | yes | yes | (R1)–(R4); (a) r(tS) = sat(t·r(S)); (d) at mass 1 |
| 6.1 | AGG 4.1 | yes | yes | (a), (c) |
| 6.1 | AGG 4.5 | yes | yes | the identity at every φ ≥ 0; φ = 1 is (H4) |
| 6.1 | AGG 5.1 | yes | yes | local data; (b) equivariance, (c) scalar condition at ℓ for Δ_ℓ |
| 6.1 | AGG 5.3 | yes | yes | r(U + U′) = r(U) + r(U′) for two step subspaces |
| 6.1 | AGG 6.3 | yes | yes | (b) with a maximising allocation; (c) and the one-row Check |
| 6.1 | EP-II 8.5 | yes | yes | action of 𝒢 on a step-generated system |
| 6.1 | EP-II 9.1 | yes | yes | represented models: generation up to closure, (prod) |
| 6.1 | EP-II 11.4 | yes | yes | power-invariant models; every represented model yields one |
| 6.1 | EP-II 11.5 | yes | yes | power-invariant models are Gaussian geometries over ℚ with the action of 8.5 |
| 6.1 | LS 11.1 | yes | yes | realisations; r(⊤) = o, r(⊥) = 0 |
| 6.1 | LS 12.2 | yes | yes | places; (a) every closed system with a realisation is a place with B = X; (b) ev(y) = scale_(m(y)) Λ(y), ind ev = 0 |
| 6.1 | RM-II 3.1 | yes | yes | (d): actions of LS 8.1 = homomorphisms to Aut |
| 6.2 | EP-II 4.3 | yes | yes | binary seed model gives a seed model on every countable alphabet, the mixed one with this bin |
| 6.2 | EP-II 9.5 | yes | yes | seed model on the mixed alphabet gives a represented model |
| 6.2 | EP-II 11.4 | yes | yes | power-invariant models; every represented model yields one |

The citations made only in Checks or routes were resolved as well: the field system (CRL 10.1, Checks), the completion of a complete strict system (CRL 11.6, Checks), the finite-length realisation (AGG 2.1, Checks), the one-row instance of the prime defect bound (AGG 6.3, Checks), the step at zero (AGG 5.1, Checks; EP-II 5.3), rel(o, ℓ·o) = 1 (LS 7.2, Checks), the reduction under the trivial condition (LS 9.3(b) and Checks), b_y(ev y) = ‖y°‖² (LS 12.3, Checks), and the finite-length system (LS 6.1).

**Adversarial pass.** Values recomputed by me; "L" is ℚ(i).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Convention λ_b | E = L, b = (1, i) | i·1 = i gives column (0, 1); i·i = −1 gives column (−1, 0); Mathlib's entry (i, j) is the i-th coordinate of x·b_j | λ_b(i) = [[0, −1], [1, 0]] | none |
| 1.1 (B4) | K′ = K, b = (c) | λ_b(t) = t, card n = 1: rank(t·B(A)) = rank(tA), which is (B2) with (B3) | holds | none |
| 1.2 Check, field read over a subfield | J = [[0, −1], [1, 0]] | J(1, −i) = (i, 1) = i·(1, −i); J(1, i) = (−i, 1) = −i·(1, i); rank (dim X₊ + dim X₋)/2, mass 1 | holds | none |
| 1.2 Check "(B4) is a condition" | weights α, 1 − α; t = (1, i), A = L·(1, −i) | first factor u + i·(−iu) = 2u, second u + (−i)(−iu) = 0, so t·B(A) = L × 0 of rank α; left 2α; right dim_L of the image as an L-line = 1 | (B4) iff α = 1/2; (B1)–(B3), (B5) hold for all α | none |
| 1.2(c) towers | [E : E₀] = d, [E₀ : K] = n₀ | rank_M((E ⊗ Y)_b)/(d·n₀) = d·rank_M(Y_(b₀))/(d·n₀) = rank_(M_(E₀))(Y) | holds | none |
| 1.2 inseparable | K = F_2(s), E = K(√s) | √s·1 = √s gives (0, 1); √s·√s = s gives (s, 0) | λ_b(√s) = [[0, s], [1, 0]] | none |
| 1.3(b) Galois | L example, σ conjugation, t = (1, i) | σ(t) = (1, −i): first factor u − u = 0, second u + i·(−iu) = 2u, so σ(t)·B(A) = 0 × L; ranks 1/2 and 1/2 | ranks equal, subspaces differ | none |
| 1.3(b) route | basis σ∘b of σ(E) | σ(c)·σ(b_m) = σ(c·b_m) has the coordinates of c·b_m, so λ_(σ∘b)(σ(t)) = λ_b(t); both sides of (B4) equal rank(λ_b(t)·X^n) | holds, no separability | none |
| 1.3(a) on a non-base-change | the map into N₂ of 1.4 | rank(Σ t_i·(K′ ⊗ U_i)²) = dim(Σ t_i·(K′ ⊗ U_i)), the field-system value | (a) uses (B4), not (B5) | offered in C04 |
| 1.4 Check N₂ | one coordinate | images t·B(A) are 0 or K′², ranks 0, 1; the line K′·(1, 0) has rank 1/2 at distance 1/2 from both | (B1)–(B4) hold, (B5) fails | none |
| 1.4(a) relation R | sums | t·B(A) + t₁·B(A₁) = [t ∣ t₁]·B(A ⊕ A₁) and ψ(A ⊕ A₁) = ψ(A) ⊕ ψ(A₁); ranks of the two members equal through (B4) for B and B′ | hypotheses of AGG 1.1(d) met | none |
| 1.5 Check finite fields | field system of F_P, K′ = F̄_P | a subspace of F̄_P^ι is spanned by finitely many vectors over some F_(P^k); N₀ = all subspaces | completion trivial | none |
| 2.1 transport | the eight axioms of EP-II 5.1 | chain, normal, dist lift read val((F x)_a ∩ (F x′)_b) only: given by (pair); add, lift through CRL-II 8.2(b) at preserved distance; scale by 8.2(a); equivariance and power are hypotheses; mass rank(f W) = 1 | every axiom has a provider | none |
| 2.1 lift at ϱ = 0 | ϱ = 0 | 0·y = const_0 and const_0 ∗ F x = F x | separate case, as written | none |
| 3.1 Check | A = ℤ, K = ℚ, t = (ℓ) | r(ℓS) = r(S); ℓ·r(S) = scale_1(r S); rel(r S, scale_1 r S) = rel(r S, scale_1 o) = lr = rank(S) by purity | left inverse over ℚ is not enough | none |
| 3.2(e) against (f) | p = q·1_κ, tS = W^κ | (e): v(q)·rank(tS) = κ·v(q); (f): v(det p) = v(q^κ) = κ·v(q) | agree | none |
| 3.2(f) Check | diag(2, 3); [[1, 1], [1, −1]] | v_2(6) = 1; det = −2: v_2 = 1, v_3 = 0 | holds | none |
| 3.2(b) against (e) | s = q·1, t = q′·1 | (v(q) + v(q′))·rank S against v(q)·rank(q′S) + v(q′)·rank S with q′S = S | equality | none |
| 4.1(a) | N of mass 1 | rank(red W^ι) = rank(W^ι) = card ι = rank of the top of N | red(W^ι) = W^ι | none |
| 4.1(d) | general; t = 1; t = 0; K², D = ℓ₁, X = ℓ₂, ker t = ℓ₁ | rd(tD, tX) ≤ rank t(D + X) − rank t(D ∩ X) and rd(D ∩ k, X ∩ k) ≤ rank((D + X) ∩ k) − rank(D ∩ X ∩ k), sum rd(D, X); second example 1 + 1 = 2 = rd(ℓ₁, ℓ₂) | holds; each of the two defect terms equals rel(red(tS), t̄·red S) ≤ δ | none |
| 4.2 (N5) | — | rel(ρ r(tS), ρ(t·r S)) = rel_T(r(tS), t·r(S) + scale_1 o) ≤ rel_T(r(tS), t·r(S)) | holds (rel decreases in its second argument) | none |
| 4.2 (pair) | U ⊆ U′ | lr(rU) + lr(rU′) − lr(rU′) = rank U = rank(U ∩ U′) | holds | none |
| 4.4(a) "≥" | u = [t ∣ P] | card κ − rank(t̄·red S) ≤ rel(o^κ, t·r(S) + scale_1 o^κ) = card κ − rel(t·r S, scale_1 o^κ) | holds | none |
| 4.4(a) "≤" | Y = (S ⊕ W^κ) ∩ ker[t ∣ −P] | p₁Y = S since P is invertible over ℚ; p₁·r(Y) = r(S) ∩ t⁻¹(P·o^κ); ldef = rel(r S, t⁻¹ scale_1 o^κ) = rel(t·r S, scale_1 o^κ) | holds | none |
| 4.4(a) | t = 1; 0; P·1; q·1 prime to P | rank S = lr; 0 = 0; 0 = rel(scale_1 r S, scale_1 o) = rel(r S, o) = 0; rank S = lr(r S) | holds | none |
| 4.4 characteristic | P̄ ≠ 0, t = P·1 | left rank(S), right 0 | fails unless rank ≡ 0: the hypothesis is needed | none |
| 4.5(a) | route recomputed; all Y_k = o; all Y_k = 0; K², S = r(ℓ), Y_1 = r(ℓ′) | h = Σ_j rel(S ∩ scale_j G, scale_1 S); m·lr S = m·lr S; 0 = 0; ℓ′ = ℓ: 1/2 − 0 against 1/2; ℓ′ ≠ ℓ: 1/2 − 1/2 against 0 | holds, with equality in the examples | none |
| 4.5(b) | k₀ ≥ 0 and k₀ < 0; const_1 | Σ_(k>k₀) T_k + k₀·lr(S) in both cases; const_1: k₀ = 1, n = scale_(−1) o, h = lr S, the term at k = 1 | holds | none |
| 4.6 | layer-cake; y = z | Σ_k (rank(V ∩ w_k) − rank(V)·1_(k≤0)) = M(1_V, w) for integer jumps; subtracting m(z)·rank(V) centres w; ∫ over β gives M(red∘y, w) as M(1_⊤, w) = 0; y = z: both ends ‖z°‖² | holds | none |
| 5.1 (A14) Check | ρ one point, v = (q), rank U = u | left Σ_ℓ log ℓ·v_ℓ(q)·(1 − u) = (1 − u)·log abs(q); right η(u) + (1 − u)·log abs(q) + η(1 − u) | holds; agrees with AGG 6.3, Checks | none |
| 5.1 (A5) | q = ℓ; q = −1 | rel(o, scale_1 o) = 1; v_ℓ(−1) = 0 | holds | none |
| 5.2(b) | hypotheses of EP-II 5.5 | (prod) for disjoint supports is (A1); density of the step family in Sub(1) is (A2) at one coordinate | applies | none |
| 5.3(a) gdef | q = 12, rank(tS) = 1 | 2·log 2 + log 3 = log 12 ≈ 2.485 | holds | none |
| 6.1(a) | (H1)–(H4) | AGG 5.1(c); 5.1(b); 5.3; 4.5 at φ = 1 with r((F x)_b) = A_b(x) | each stated by the base | none |
| 6.1(b) | (A1)–(A21) | EP-II 9.1 (prod, generation), LS 12.2(a), AGG 5.1(c), 2.1, 5.1(b), 6.3(b) with its maximiser, and (a) | each has a provider | none |
| 6.2 | the chain | EP-II 4.3 (countable alphabet, the mixed one with this bin), 9.5, 11.4, then 6.1 | compositions | none |

**Duplication and ownership.** Searched by object over main and the open roadmaps (arithmetic Gaussian geometries, residue data, image defects, base change of finite-mass or measured systems): the only other mentions are ContinuousRankLatticesAndFiltrations, whose scope lists base change of finite-mass systems along algebraic extensions as outside it, and LatticeSystemsWithRealScalingAndPlaces, whose scope leaves saturated realisations and arithmetic Gaussian geometries to later roadmaps; ArithmeticGaussianGeometries assigns base change, residue geometries and arithmetic Gaussian geometries to this roadmap by name. The split-image statement 3.1(b) cites LS 13.3(c) and does not restate it. No open pull request changes this roadmap, drops an id it cites, or defines an id only in a revision.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations (no roadmap on main and none by results is listed as close); nothing shared.

**Completeness.** Every one of the 20 targets has its hypotheses in the statement, a locator and a needs line; every layer ends with its dependencies. The layers are the roadmap's own: residue data are defined before arithmetic Gaussian geometries and independently of them, whereas the source defines the geometry first with the residue fields inline and the residue structure after it; the order 1 → 2 → 4 → 5 → 6 is forced by the needs lines (2.2 needs 1.1–1.4, 4.2 needs 2.1, 4.3 needs 1.5 and 2.2, 5.1 needs 4.1, 6.1 needs 4.2, 4.3, 5.1), and Layer 3 is free of the others before 4.1. Of the 51 Checks I evaluated those in the table and found none false; five test nothing (C04).

**Headline theorems.** From the Summary: base change (existence 1.5, uniqueness 1.4(c), extension of morphisms and actions 1.4(a), (b), Galois invariance 1.3(b)); residue geometries (4.2, 4.3(b), 4.4(a), 4.6); existence (6.1(b)–(d), 6.2). Each is a statement the layers make with the same hypotheses.

Downstream use: the definition of an arithmetic Gaussian geometry (5.1; named by all six planned consumers), 9 clauses: Gaussian geometry over ℚ → EP-II 5.1; (A1) → EP 7.1 with CRL 9.4; (A2) → CRL 9.4 and the rank distance of CRL 10.3; place with B = X → LS 12.2, 12.3; scalar condition at ℓ → LS 4.2, Mathlib `padicValInt`; saturated realisation equal to the place's on Sub_M(1) → AGG 2.1 (with C03 for "read over ℤ"); equivariant action → LS 8.1; prime defect bound → EP 8.2 for the allocation and E, Conventions for the sum over primes; residue data over F̄_P → 4.1 with the image defect of Layer 3, Mathlib `AlgebraicClosure`, `ZMod`.

Downstream use: every power-invariant model, and every binary seed model, gives an arithmetic Gaussian geometry with exact two-step joins and Galois-invariant residue ranks (6.1, 6.2; the plan's consumers), 5 clauses: power-invariant model and its geometry → EP-II 11.4, 11.5; local data at each prime → AGG 5.1; the place → LS 12.2(a); residue data over F̄_P → 4.2, 4.3(b) with 1.5; the chain from a binary seed model → EP-II 4.3, 9.5, 11.4.

Downstream use: base change along an algebraic extension exists, is unique and has Galois-invariant ranks (1.5, 1.4(c), 1.3(b); used by the planned consumer on Frobenius prime sums through 1.1, 1.2), 4 clauses: finite-mass system and rank-preserving morphism → CRL 10.1, 12.1; the matrices λ_b → Mathlib `Algebra.leftMulMatrix`; completion → CRL 11.6; extension of isometries → AGG 1.1(d).

Source independence: 7 passages compared with 1 source (the definitions 1.1, 4.1, 5.1, the transport hypotheses of 2.1, and the statements 1.3(b), 4.4(b), 6.2, against seven files of AAC26), none shared: the source is Lean code without prose, no identifier of it is used, and what agrees is the list of conditions the mathematics forces; largest share AAC26, 20 of 20 locators; contents compared with AAC26's folders and import order: independent.

Research link: Layers 5 and 6 define and construct the arithmetic Gaussian geometry on which the Lean developments of Alpöge, Anonymous and Claude (2026, readable edition by Sutherland) rest their projects on abc, Roth, the subspace theorem and class groups, and on zeros of L-functions; from the README's source list and the AAC26 files read. No refereed text found.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for AAC26 (a GitHub repository, unrefereed), which carries base change, residue data and arithmetic Gaussian geometries. The field is mathematics (algebra and arithmetic). No cited author matches the design's author.

## Not verifiable

- MDD/RedBound.lean and LSD/SubHI.lean (cited for 3.1, 3.2, 4.1(b)–(e), 5.3(a), (b)) and FH/Matrix.lean, FH/AppIdentity.lean (cited in 1.4 for the join form of the extension lemma) were fetched and exist, but I did not match their declarations to the statements one by one: the statements of Layer 3 and 4.1 were checked by recomputing their routes from the supplier sections instead.
- The package-stage text of ArithmeticGaussianGeometries lives on another branch of the board and was not read; its citations were resolved against its accepted design, whose section numbers 1.1, 2.1, 4.1, 4.5, 5.1, 5.3 and 6.3 are the ones cited. If that package renumbers, the citations follow.
- GaussianModelsFromPlanarPricesPartII and the six planned consumers have no text I could read; ownership against them was checked only through the README's own boundary sentences.
- No Lean file exists at the design stage; nothing was elaborated.

Automatic checks set aside as false positives: the one citation reported as found nowhere, "ArithmeticGaussianGeometries Layer 2" (line 294), is a citation of the base roadmap, which is a board package later than every open supplier in the merge order and earlier than this roadmap; its Layer 2 "Saturated realisations" exists in its accepted design.

## Source issues

- none

## For the human reviewers

- Licence: AAC26 is an Apache-2.0 GitHub repository of machine-written Lean, unrefereed. The conditions (A1)–(A21) of 5.1 follow, one for one and in the same order, the 21 fields of its structure (SRI/ArithmeticGaussianGeometry.lean); likewise (B1)–(B5) and (N1)–(N5). No identifier is reused.
- Scope: these statements are the roadmap's own and are in neither Lean development: uniqueness of base change (1.4(c)), basis independence and towers (1.2), rank invariance under every automorphism (1.3(b), 4.3(c), 6.1(d); the source has Frobenius only), Layer 3 and 4.5 beyond the arithmetic case.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4a82202415185ccc808a71ab60b30668d7cdcc04", "job": "REV-DESIGN-ArithmeticGaussianGeometriesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
