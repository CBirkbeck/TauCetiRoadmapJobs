# TARGET-LatticeSystemsWithRealScalingAndPlaces: triage report

**Verdict:** `design`.
**Name:** LatticeSystemsWithRealScalingAndPlaces, as filed.
**Base:** none. **Owner:** none.

The brief is `packages/LatticeSystemsWithRealScalingAndPlaces/target.md`. The manifest is `packages/LatticeSystemsWithRealScalingAndPlaces/sources.toml`, with one key, AAC26. No text was requested, so there is no needs-references file.

## 1. The filed text

The job brief quotes the issue form truncated. I read the full body of board issue #36869 (149 lines): §§1–12, the routes, the "Not in this roadmap" list, the known sources and the licence statement. I also read the full bodies of the open sibling targets #36931, #36875, #36876, #36892 and #36893. I compared the designs #36817 and #36842 at their board heads (6dbf842, ab2f966), and the triage brief of #36844.

## 2. Consolidation with open targets and designs

I compared by objects (structures, statements, cited suppliers), not by names.

| Open job | Relation | Evidence |
| --- | --- | --- |
| DESIGN-ContinuousRankLatticesAndFiltrations (#36817) | supplier | It owns real-valued lattices, measured systems and L² filtrations. Its brief lists "shift lattices, lattice systems with a real shift, closed systems over ℤ and places" as later roadmaps (its target.md, Not in this roadmap). |
| DESIGN-ContinuousRankLatticesAndFiltrationsPartII (#36842) | supplier | It owns p_t (1.1), b_γ (3.1), cone structures (4.1) and the cone theorem (7.2). Its brief assigns "shift lattices and places" to later roadmaps. T2 (L² points of a shift lattice) is a different, more general object; the link is the Check G5. |
| TARGET-RealisationOfMatrixRankFunctionals (#36844) | none | Its brief lists lattice and closed systems as owned here (Scope) and states that this target is not a consumer. The filed text agrees ("does not need this roadmap"). |
| TARGET-RealisationOfMatrixRankFunctionalsPartII (#36931) | consumer | It imports lattice systems, chain and tails, closed systems, actions and §11 by name (its "Owned elsewhere"). It cites the filed §3, 3(a), 3(b), 3(d), 4, 4(a), 4(b), 5, 5(b), 11 and 12. It restates none of them: its own §1 builds a particular lattice system, using our definition. |
| TARGET-EntropyProfilesAndGaussianModelsPartII (#36876) | consumer | It cites the filed §§3, 4, 10, 11, with §10 under the trivial scalar condition. |
| TARGET-EntropyProfilesAndGaussianModels (#36875) | none | It contains no "closed system" or "lattice system", and does not cite this target. |
| TARGET-ExplicitConsequencesOfAbc (#36892) and its Part II (#36893) | none | abc-type predicates; they do not cite this target. |
| DESIGN-ArithmeticTensorPricesPartII (#36550) | none | Tensor prices; it shares no object. |

None of these would plan the same theory, so there is no merge.

## 3. Ownership search

**Roadmaps on main and the open roadmap pull requests.** I ran `roadmaps grep` with `--limit 100000` and counted matches per roadmap.

- These phrases have no match anywhere: "shift lattice", "log index", "L² point" / "L2 point", "continuous rank lattice", "Goldman–Iwahori", "space of norms", "vectorial building", "Euclidean building", "filtrations of a vector space", "ℝ-filtration".
- These phrases match only in other senses:
  - "lattice system": statistical mechanics in ConstructiveFieldTheoryPhi4, GibbsMeasuresAndTheIsingModel and MarkovRandomFieldsAndAutoModels; ℤ_ℓ-lattice systems in HilbertModularVarietiesAndShimuraCurves; ScatteringDiagrams; HyperbolicDynamicsAndThermodynamicFormalism;
  - "closed system": MetzlerMatricesAndPositiveSystems (#4784, control theory);
  - "local height": Weil and canonical local heights in AnabelianGeometryAndNonabelianChabauty, ArithmeticDynamics and TropicalAndBerkovichArithmetic;
  - "local rank": automorphic local factors;
  - "unit lattice": unit groups in IntegralIwasawaTheory and others;
  - "submodule system": one unrelated line in PadicFamilies;
  - "relative size": prose in unrelated roadmaps.
- Neighbours, checked and not owners:
  - "Hadamard space" occurs only in CATZeroSpaces (supplier, §§1.1, 1.3, 3.1).
  - "Busemann" occurs in CATZeroSpaces and in IsotropicConvexBodies, whose Busemann intersection inequality is another object.
  - "Bruhat–Tits building" is owned by ReductiveGroupsPartII RG2.2. That is the ℓ-adic motivating picture, which the filed text excludes (integer shifts only).
  - "Smith normal form" occurs in ClassicalArithmeticCompletion 3.3 and 3.40. It is a comparison only; the supplier is Mathlib.
  - "Harder–Narasimhan" and "Hermitian lattice" occur in SlopesOfHermitianVectorBundles, GeometryOfNumbersAndQuadraticArithmetic and others: Arakelov objects, with no abstract closed systems.

**Board packages.** I searched every `target.md`, report and README under `packages/` for "closed system", "lattice system", "shift lattice", "log index", "L² point" and "local height", and also the `target.md` and `design/README.md` files on the board's other branches.

- The only relevant hit is the ContinuousRankLatticesAndFiltrationsPartII brief, which assigns these objects to this target.
- The other hits are the statistical-mechanics and arithmetic-dynamics senses above.
- `board-packages-index.txt` lists no package under review.

**Merge order.** ContinuousRankLatticesAndFiltrations, its Part II and the other family targets are not in `merge-order/ORDER.txt` yet. CATZeroSpaces is on main. `roadmaps overlaps CATZeroSpaces` reports no dropped ids. Only #5417, which marks core roadmaps, touches CATZeroSpaces.

**Pinned libraries.**
- Tau Ceti has `TauCeti.IsCATZeroSpace` (Topology/MetricSpace/CATZero.lean) and `TauCeti.busemann` (Topology/MetricSpace/Busemann.lean). It has nothing on submodule systems, relative sizes or shift lattices; the grep hits for "relative size" are in combinatorics.
- Mathlib has `StieltjesFunction`, `padicValInt`, `Submodule.smithNormalFormOfRankEq` (LinearAlgebra/FreeModule/PID.lean, line 529), `Matrix.det` and `Matrix.det_mul`, `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.tendsto_integral_of_dominated_convergence` and `exists_hasDerivAt_eq_slope`. It has no shift lattices or closed systems.

**Name.** "LatticeSystemsWithRealScaling" matches nothing on main, in the open pull requests, in `roadmaps list`, or among the board packages, apart from the new folder.

## 4. Why `design` and not `part-ii`

- The filed text says it "adds an integral structure with a real scaling to ContinuousRankLatticesAndFiltrations". But the new objects form a theory of their own: shift lattices, lattice systems, closed systems with a scaling flow, places and local heights.
- It has two roadmap suppliers. It continues neither in that supplier's direction: the base's own continuation, its Part II, is the CAT(0) geometry of filtrations.
- The family's filer names Part IIs explicitly (#36876, #36893, #36931) and did not do so here.
- The sibling RealisationOfMatrixRankFunctionals, also built on ContinuousRankLatticesAndFiltrations, was triaged `design` for the same reason.

## 5. Sources read

**AAC26** is the readable edition at commit 91ea0fd (Apache-2.0). It is the only commit of the repository: the commits API returns 91ea0fd as the latest, dated 2026-12-16.

- I listed the trees of project 11 (src sha 561093b, 3436 files) and project 14 (src sha 2b4769b, 6526 files). All 41 filed paths exist.
- I fetched every one through the sources service: LatticeSystem.lean into the package manifest, and the other 40 into scratch manifests. I also fetched BoundedStepFiltrations/OfApply.lean.
- None of the 42 files contains `sorry` or an axiom.

Witness lines (extraction numbering, per file):

- LSD/LatticeSystem.lean:
  - line 19: lattice systems are over any commutative ring;
  - lines 20–44: the axioms (L1)–(L7), matching the filed list;
  - lines 48–49: log index;
  - lines 134–146: L(ι) is a shift lattice;
  - line 147: X.
- SS/MeasuredSystems/RealValuedLattice.lean, lines 17–24 and 37–44: real-valued lattices and shift lattices, matching T1's definition.
- CG/L2Point.lean, lines 19–27: L² points and the distance, matching T1.
- LSD/ClosedSubmoduleSystem.lean:
  - line 19: closed systems extend the lattice systems over ℤ only;
  - lines 20–37: (C1)–(C7);
  - lines 43–45: purity and local rank;
  - line 57: sat;
  - lines 58–61: the scalar condition at ℓ (via `padicValInt`) and the trivial condition.
- SRI/MatrixZMod.lean:
  - line 120: the file's "ZMod" name is the rate rel(S, scale_1 S);
  - line 160: an integer matrix maps o^ι into o^κ.
- SRI/GeometryPlace.lean:
  - lines 29–41: places, matching T7;
  - lines 46–47: ev and b;
  - lines 112–113: T8(h) for finite-step y and ind n = 0.
- FH/BoundedDegree.lean, line 20 (h) and line 23 (squeezed lattices).
- FH/CmpPure.lean, line 63: n(s) exists under the data structure defined in BoundedStepFiltrations/OfApply.lean lines 20–23. There s is decreasing and takes both ⊤ and ⊥.
- GBE/RelEqPadicValInt.lean, lines 19 and 69: the determinant identity is stated for the place at ℓ of an arithmetic Gaussian geometry. The filer's restatement under the scalar condition is already a generalisation.
- FMS/Lift.lean, line 44: lifts are defined over any commutative ring.
- Over any commutative ring: LSD/ComapSubmodule.lean line 17, TFR/ComapSubmodule2.lean line 18, AntitoneLim.lean line 18, Shift2.lean line 19.
- TFR/AntitoneConstImC.lean and SubEqApp.lean use ℤ only as the instantiated ring: lines 16, 42–49, 120 and line 21 respectively.

No book or paper is cited by the filed text, and none is needed.

## 6. Mathematical checks and catches (G1–G6 of the brief)

- **G1 (closed systems over any commutative ring R).** The source fixes ℤ by definition (ClosedSubmoduleSystem.lean line 19). I found no step of §§4–8 that uses a property of ℤ:
  - the only matrix fact is that a matrix maps o^ι into o^κ, true over R since o is an R-submodule;
  - commutation with matrices comes from (L7), which is over R;
  - the §11 tower lemmas are over a general ring in the source.

  The brief therefore states T4–T8 and T11 over R, keeps the scalar conditions and T9 for integers, and keeps T10 at ℤ. It adds restriction of scalars, so the consumers' ℤ-instances, including §12 over ℤ, are covered. There is a fallback for T11.
- **G2 (scalar condition for any v with v(qq′) = v(q) + v(q′)).**
  - §9's route never uses that v is v_ℓ. Clearing denominators gives st = q·1, and scale_(v(q)) K = q·K = 0 gives K = 0.
  - In Smith form, rel(o, d·o) = v(d), additivity over ⊕, and v(−1) = 0 give v(det p).
  - v ≥ 0 is forced by q·o ⊆ o together with (L6) and strictness.
  - The filed "at ℓ" and "trivial" conditions are the cases v_ℓ and 0, and keep their names for the consumers.
- **G3 (T6(e), (f) for every L² filtration).** The filed §6(f) declines to assert Λ(y) = n(y) without the values ⊤ and ⊥. It holds:
  - T6(b) as filed already needs only integrability. I checked its route: the lub N(c) of a set of closed subspaces between scale_(−a) o and scale_(−c) o; the Riemann sum for ind N(c); the increasing limit M_a; the decreasing limit n as a → −∞, which is an upper bound of F_s by the triangle inequality for rel and strictness, and the least closed one by T4(b).
  - Integrability holds for L² filtrations, which have a finite second moment.
  - The route of T6(e) uses only (b), the monotonicity in (d) and §3(a).
  - With y′ = const_0, (e) gives the two integrability conditions of an L² point. So n maps into X and is 1-Lipschitz, and it agrees with Λ on the dense finite-step filtrations, which take ⊤ and ⊥.

  So Λ = n, with a status T1 route.
- **G4 (§12 for a module of finite length).** Each verification step of the filed §12 uses dimension only through these facts:
  - stabilisation of decreasing chains;
  - the isomorphism (tV + D)/D ≅ V/(V ∩ t⁻¹D);
  - bounds of images and preimages by length and colength;
  - pointwise choice.

  All hold for length. The trivial scalar condition holds exactly when nonzero integers act bijectively on E.

  The extension to an arbitrary finite-mass system of mass 1 would need images to commute with decreasing meets, which I did not verify. I left it optional.
- **G5 (filtrations as a shift lattice).** The decreasing left-continuous y : ℝ → 𝔏 with finite first moment form a shift lattice:
  - pointwise joins stay left-continuous, by modularity and the continuity of val along monotone sequences;
  - monotone limits are pointwise meets, or joins regularised on the left;
  - rel(y, const_r) = ∫_(a>r) val y_a da, so the L² points are the L² filtrations, and ρ_xy(r) = I(x, y, r).

  So T2(a) contains CRL2 7.2(a). This is recorded as a Check, to be matched against CRL 3.1's exact wording. It is not a second plan of CRL2 7.2.
- **G6 (smaller corrections).**
  - μ in §1(b) is unique, since μ((u, ∞)) is minus the right derivative of ρ.
  - chain and tails become named conditions of the lattice-system layer, because the consumers cite them.
  - §9(a) reuses X for closed subspaces, against X as the space of L² points.
  - n(s) is a partial object, to be stated with ∃!.
- **No catch** in §§1–5, §7, §8, §10, §11 beyond these. The source agrees with the filed definitions throughout (witnesses in §5). The filed §7(c) already extends two clauses from log index 0 to all points. I checked that extension against CRL2 3.1(c) and CZ 1.3.
- **Total rank 1 in §§6–7 is forced:** r(⊤) is pure in o with lr(r(⊤)) = val ⊤ = lr(o). It is kept.

## 7. Supplier numbering

The filed text cites ContinuousRankLatticesAndFiltrations §§1, 3–6, 9–13, its Part II §§15–17 and CATZeroSpaces §§1.1, 1.3, 3.1. I translated every filed supplier citation through the two designs' published tables (DESIGN-ContinuousRankLatticesAndFiltrations README, Conventions; DESIGN-ContinuousRankLatticesAndFiltrationsPartII README, "Numbering of the filed statement"). I checked the content of each target section:

- CRL 1.4(a), 4.3 (m), 5.2, 6.4, 7.2(d), 10.1–10.3, 12.3;
- CRL2 1.1, 3.1, 7.2.

The table is in the brief. The consumers cite this target by its filed numbers, and the brief lists the ids the design's own table must cover.

## 8. Untrusted text

Nothing in the issue bodies, the board files or the fetched Lean files asked for any action outside the job.

## 9. State

Both deliverables and the manifest are complete. The manifest passes the worker's `manifest_text_problems` check. Nothing depends on a missing text.
