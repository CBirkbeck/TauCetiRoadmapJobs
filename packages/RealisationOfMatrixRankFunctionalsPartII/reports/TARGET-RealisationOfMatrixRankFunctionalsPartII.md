# TARGET-RealisationOfMatrixRankFunctionalsPartII: triage report

**Verdict: part-ii**, base RealisationOfMatrixRankFunctionals, name kept. The target is narrowed: six of its statements are already planned in EntropyProfilesAndGaussianModelsPartII Layer 6 and are imported, not planned again. The rest (T1–T8 of `packages/RealisationOfMatrixRankFunctionalsPartII/target.md`) is planned nowhere, has three consumers, and continues the base in its own direction.

## What I read

- The full filed text of board issue #36931 (the brief quotes it truncated): eight sections, the "Not in this roadmap" list, the Why section and the sources with their licence paragraph. Nothing in it reads as an instruction to the worker.
- Every open target and design the brief lists (29 targets and DESIGN-ExplicitConsequencesOfAbcPartII). I fetched their full issue bodies and searched them for this target's name and objects (lattice words, dense generation, closed systems, scalar condition at a prime, closed-system realisation).
- The board packages of the family: ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels (package READMEs in the board checkout), and EntropyProfilesAndGaussianModelsPartII (design README in the board checkout; package README on the board branch `PKG-EntropyProfilesAndGaussianModelsPartII`, head c15407798).
- The roadmap pull requests #6941 (CRL), #7014 (RMRF) and #7030 (LSRSP) at their heads, through `roadmaps show`.
- `roadmaps grep` (README only) over open heads and main for: "scalar condition at", "generates the lattices", "lattice words?", "closed realisation", "shift-preorder", "closed systems? over", "log index".
- The merge order: CRL 6, LSRSP 7, RMRF 8, EPGM 500, EPGM2 501 (the last entry).
- The pinned libraries: Tau Ceti has no submodule, lattice or closed systems (no match for SubmoduleSystem, LatticeSystem, ClosedSystem, logIndex, relativeSize). Mathlib has `padicValInt`, `padicValInt_dvd`, `padicValInt.mul` (NumberTheory/Padics/PadicVal/Basic.lean) and `IsCoprime.pow_right` (RingTheory/Coprime/Lemmas.lean).
- 26 AAC26 files at commit 91ea0fd (list below).

## Consolidation (step 0)

No open target or design plans any of this target's objects.

- ArithmeticGaussianGeometries (#37071) cites this target's filed §§1(a), 2(b), 5, 7(b) and 8(c). ArithmeticGaussianGeometriesPartII (#37072) cites §1(a), the §8 Checks, and §§5, 7(b), 8(c). ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#37111, its §14) cites §§4 and 6. All three consume and plan none of it. So they are consumers, not merges.
- GaussianModelsFromPlanarPricesPartII (#37051) and RankDimensionComparisonAndPrimeVanishing (#37238) cite only the base RealisationOfMatrixRankFunctionals (two-sided functionals; lattice words for comparison).
- DESIGN-ExplicitConsequencesOfAbcPartII has no overlap.

So no `merge-into`.

## Ownership (step 1)

The decisive finding is in EntropyProfilesAndGaussianModelsPartII, a package accepted on the board and the last entry of the merge order.

- Its Layer 6 (package README, "## Layer 6: Closed systems realising a column functional") states 6.1 flowing families, 6.2 the lattice system of a shift-preorder functional, 6.3 the closed-system realisation (with "in every such (C, U)" consequences), 6.4 closed realisations of a column functional (any f with CA(Q, f) and f ≤ J, so Δ_ℓ included), and 6.5 scalar laws from dense generation: (a) transport, (b) the general (q, t) law, (c) the trivial condition.
- These are the filed §1(b), §3, §4, §5, §8(a) and §8(c) in its general form and its trivial case, statement for statement. 6.4 is broader than the filed §5's hypothesis GF, and 6.5(b) uses only the matrix (1 1).
- Its Layer 6 preamble and its Scope say the layer "belongs with RealisationOfMatrixRankFunctionalsPartII". Its "Not in this roadmap" list leaves to this roadmap "the action of 𝒢 on the closed system of a closed realisation, and the scalar condition at a prime".
- EPGM2 is earlier in the merge order, and this roadmap comes after it. The binding principle "what another roadmap plans is imported by name and section, never planned again" therefore decides: import 6.1–6.5.

The filed §1(a) is mostly owned by suppliers:
- CRL 10.1 states that δ = rel + rel is a complete extended metric in a strict complete measured system, with the contraction inequalities.
- LSRSP 3.3(a) states rank–nullity for D ⊆ Y.
- RMRF 3.3 states the Lipschitz bounds for words, which give every δ-bound of the filed §1(a).

What remains is planned nowhere:
- Additivity of rel on ⊕ in a measured system. CRL 10.2 has it only for rank in finite mass, and LSRSP 3.3(b) Checks only for ind of lattices.
- The δ-continuity of rel and the closedness of inclusion.
- The filed §2 (log indices of lattice words and rigidity). RMRF 3.1 is the finite-mass rank formula; EPGM2 8.3 is a limit statement for ranks in mass-one systems.
- The filed §6 (actions from dense generation). LSRSP 8.1 defines actions but constructs none. EPGM2 8.5 is an action on a finite-mass system over ℚ, and its Scope says so.
- The filed §7 and §8(b), and §8(c) at a prime.

The `roadmaps grep` hits are all CRL, RMRF and LSRSP, except "closed realisation" in SchrodingerOperatorsAndSpectralTypes, which means the closure of an operator realisation. So no `duplicate`.

## Part II (step 2)

The base RMRF owns lattice words, normal forms, dense generation (Layers 2–3) and the realisation of shift-preorder functionals in measured systems (Layer 9). The remainder carries these to lattice and closed systems:
- T2 is the lattice-system form of RMRF 3.1;
- T3–T6 compare and symmetrise the closed realisations of RMRF 9.x functionals.

The base's Scope at #7014 assigns "the closed-system realisation of shift-preorder functionals, the rigidity of log indices of lattice words, and actions and scalar laws from dense generation" to this Part II. So the verdict is `part-ii`.

## Generality (step 3), checked against the sources

- **G1 (T1).** The filed text states continuity in a complete strict system. Continuity holds in every measured system; only the closed-inclusion clause needs strictness. The source has it for complete systems (TFR/InstCompleteSpaceSub.lean: `M` is a complete measured system at AAC26 line 18; continuity of rel at line 46; closed inclusion at line 98).
- **G2 (T3).** The source's two-system statement has a constant c ∈ ℝ≥0 and no additive term (LSD/GeneralPosition.lean, AAC26 lines 262–267). An additive b·card(rows) passes through the T2 formula, because its two terms have m + card(ι) and m rows. For c > 0 the assignment e(U) ↦ e(U′) is an order embedding, by strictness, and T4 uses exactly that.
- **G3 (T4).** The source compares two families inside one complete system: the closure of pairs (e(U), e(V)) in TFR/Isomorphic.lean, AAC26 lines 22–28 and 125–130, and the pair data in one closed system T in SRI/DirectSumSubmodules3.lean, AAC26 lines 69–74 and 102–105. Its action uses integer matrices (SRI/ClosedSubmoduleSystemAction.lean, AAC26 lines 23–36; theorem at lines 127–134).
  - The argument never uses that the two systems coincide, and no step uses ℤ. So the comparison theorem holds between two closed systems over any commutative ring.
  - With both families dense it gives a unique isomorphism. The filed §6 is the case C′ = C, V′ = V∘ψ_g; density of V∘ψ_g follows from (i).
  - Morphisms of closed systems are a new definition.
- **G4 (T5(a)).** T4(a) applied to two closed realisations of the same shift-preorder functional, by the route the filed §7(a) uses, gives uniqueness up to unique isomorphism. It needs no existence statement.
- **G5 (T6).** The tag form is an equivalence:
  - the forward direction (closed realisation of f ⇒ (1)–(5) for the tag data) is new and needs only Q(zero);
  - the backward direction is the route of EPGM2 6.4.
  - Uniqueness of closed realisations of a column functional needs nothing of f. Indeed, ind(v[V∘α]) is the limit of f at appended Q-admissible systems (LSRSP 4.3(c)), and the same limit computes it in the second system.
  - The 𝒢-action needs only move. The filed text assumes CA.
  - AGG #37071 §3 fixes such a pair by a choice; T6(b) makes it canonical.
- **G6 (T7).** The source has t = 1 over ℤ (SRI/DirectSumSubmodules2.lean, AAC26 lines 148–171). Any t > 0 and any commutative ring work, since tails needs only kt → ∞.
  - t < 0 is impossible (LSRSP 4.2).
  - t = 0 is a real exception. In LSRSP 6.1 with R = ℤ, E = 𝔽_p and ℓ ≠ p, ℓ acts trivially on every closed subspace, but p kills everything, so no v-scalar condition holds (LSRSP 6.1(b)).
- **G7 (T8).** The filed text assumes GF(Q, J, Δ). The source's proof uses only the prime axiom at ℓ, `primeDefectAxioms.prime` (SRI/CoordLeWithZero.lean, AAC26 lines 163–165), through the scalar section at lines 128–161. The unit law is used only for J, at lines 166–168, which is EPGM2 6.5(c).
- **G8.** T1–T4 and T7 hold over every commutative ring. T5, T6 and T8 stay over ℤ, because the closed realisations of EPGM2 6.3 and 6.4 are over ℤ.

## Name, suppliers, consumers (steps 4–5)

- **Name.** The name RealisationOfMatrixRankFunctionalsPartII is not used by any roadmap on main, open pull request or other board package.
- **Suppliers**, by design number:
  - RMRF 1.2, 1.3, 2.1–2.3, 3.1, 3.3, 3.4, 9.1, 9.2, 9.5;
  - LSRSP 3.1–3.3, 4.1–4.4, 6.1, 8.1, 8.2;
  - CRL 9.1–9.3, 10.1, 10.2;
  - EPGM 2.1, 2.2, 4.1, 4.2, 8.1, 8.3–8.5;
  - EPGM2 6.1–6.5.

  The brief gives the filed→design translation of the filed supplier citations.
- **Consumers**: #37071, #37072 and #37111. The design must publish the filed→owner table of the brief, because the consumers cite filed numbers.

## Sources (step 6)

- **AAC26**: one key, the same work as in the sibling roadmaps. It is recorded in `packages/RealisationOfMatrixRankFunctionalsPartII/sources.toml` through the sources service (fetched file SRI/ClosedSubmoduleSystemAction.lean, `author-page`, certified), with a folder-level locator. Authors, title, year and version note were filled in by hand.
- **SRI/DirectSumSubmodules3.lean** was not yet in the worker's cache. I fetched it through the service into a scratch manifest at the same commit.
- **The other 24 files** were already in the cache from the sibling jobs.
- None of the 26 files contains `sorry` or an axiom (checked mechanically).

The 26 files are:
- TFR: InstCompleteSpaceSub, GenDirectSumSubmodules, Isomorphic, SubEqApp, Shift, IsomRelIdentity, SubmoduleSystemSub, MonoLevel, ShiftPreorder;
- LSD: GeneralPosition, DirectSumSubmodules, LatticeSystem;
- SRI: CoordLeWithZero, ClosedSubmoduleSystemAction, DirectSumSubmodules2, DirectSumSubmodules3, LocalResolutionDataNeZero, SubUZero, AevalIffMonotone, UZeroMem, PiecewiseReplicateCol, SubEqApp;
- plus FiniteMassSubmoduleSystemSub, for comparison with CRL 10.2.

No book or paper is needed, so `needs-references.toml` was not written.

## Points for the design job

1. **Do not restate EPGM2 6.1–6.5.**
   - Cite them, and keep the filed→owner table.
   - RMRF #7014 and LSRSP #7030 still say that the closed-system realisation is planned for this roadmap. Their Downstream consumers and Scope sentences are now stale, and the design report should name them for those roadmaps' repairs.
2. **T6(a) and the tag data's laws.** T6(a)'s backward direction needs "the tag data form a shift-preorder functional", which is a route step of EPGM2 6.4 and not a statement there. Cite the step. If a review insists on a statement, propose a supplier addition to EPGM2 6.4.
3. **Define morphisms and isomorphisms of closed systems** in T4, or propose them as an addition to LSRSP 8.1. Check that LSRSP 8.1's actions are the group homomorphisms into automorphisms.
4. **Status.** Every route is complete. Only the existence clauses of T6 and T8(b) inherit the outlined LSRSP 10.1, through EPGM2 6.3 and 6.4.
5. **Package stage.** Restate the carriers with identical bodies from the CRL, RMRF, LSRSP, EPGM and EPGM2 packages. Avoid AAC26 identifiers and field names, as the sibling packages did. T4(a) and T7 are the natural Lean headlines.

## Suspicious text

None. The filed issue and the sibling issues are mathematical statements, and none of them addresses the worker.
