# TARGET-LatticeSystemsAtAPlaceAndIntegralStructures: triage report

**Verdict: design.** The name is kept as filed, LatticeSystemsAtAPlaceAndIntegralStructures, with no base and no owner. The brief is `packages/LatticeSystemsAtAPlaceAndIntegralStructures/target.md`.

The target is board issue #39807 (filed §§1–4). The brief quotes the issue with "[... truncated]", so the full text was read from the issue itself. Its source is lsernau/abc-lean, src/New/Foundations/Place.

## What was searched

- **The full filed text**, including the parts the brief truncates: the Check of §2 and §§3–4, "Not in this entry", "Why it matters", "Known sources" and "Licence class". The open target #39820 was also read in full.
- **Vocabulary**, with `roadmaps grep` over main and every open roadmap PR:
  - "lattice system at a place", "lattice systems at a place", "module of rays", "depth shift" and "LatticeSystemsAtAPlace": no match anywhere;
  - "limit ray": only CStarAlgebras (a line of a Hilbert space);
  - "number of conditions": only OneStepMethodsForODEs (order conditions);
  - "truncated index": only the divisibility indices of EulerSystemsAndKolyvaginSystems and HeegnerPointEulerSystems;
  - "base lattice": construction-A and cusp lattices;
  - "log volume": only Completed/EffectiveBounds;
  - "integral structure" and "lattice chain": lattices of single vector spaces (Bruhat–Tits, Breuil–Kisin, cone complexes and similar);
  - "slope inequality" and "adelic model": Arakelov and height roadmaps, a different object.

  The filed negatives are confirmed.
- **Objects, not names.** The search looked for any axiomatic theory of lattices with a log volume and an integer flow, sequences of lattices modulo π^n that stand for subspaces, and an index of a matrix on a subspace relative to an integral structure. The candidates were:
  - LatticeSystemsWithRealScalingAndPlaces (LSRSP; open roadmap PR; merge order 8), read in full: Layers 3–4, 9, 10 and 12;
  - DimensionModulesAndDefinableSubspaces (DM; merge order 11), at its package README on board branch wip/PKG-DimensionModulesAndDefinableSubspaces, 3185dd464;
  - its Part II (wip/PKG-…PartII, a39425513);
  - ContinuousRankLatticesAndFiltrationsPartIII (CRLF3; open PR #7443);
  - LogVolumesOfLabelledMatricesAndTheirModels (board design and package, wip branch 079f5828e);
  - RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices §4.0b and ReductiveGroupsPartII RG2.2.4, both on main.
- **Libraries.**
  - Mathlib: `Submodule.IsFullLattice`, `Filter.Tendsto.cesaro`, `Filter.tendsto_atTop_diagonal`, `tendsto_pi_nhds` and `Real.iSup_of_not_bddAbove`.
  - Tau Ceti: TauCeti/Algebra/Module/Lattice (`Submodule.lengthIndex` and its rules, full-lattice descent across the DVR completion, `Submodule.latticeElementaryDivisors`).
  - Neither library has an axiomatic lattice system, rays of lattices or an index relative to an integral structure.
- **The board.** All open targets and designs listed in the brief were read, and the board's package branches were listed (`git branch -a`). The board-packages index is empty. The open roadmap PR list was checked by name.

## What was found

### Why not a duplicate

- **LSRSP lattice systems are different objects.**
  - They are measured submodule systems with an ambient module, a real flow shift_s (s ∈ ℝ), and a sublattice L(ι) of lattices with ind = rel(·, o^ι) − rel(o^ι, ·). LSRSP §3.1, Checks, says that the ℓ-adic lattices of ℚ_ℓ^ι are *not* a lattice system there, because their flow is integral.
  - Those ℓ-adic lattices are the motivating instance here. A lattice system at a place has only an integer flow π^s by exact maps, no ambient module, and no ⊥ or ⊤.
  - The relation goes one way, and is recorded as the bridge Check T5(e). An LSRSP lattice system, restricted to integer times with val = ind, is a lattice system at a place: (L1) by LSRSP §3.2(b) and DM 4.1(e), (L3) by LSRSP (L5) and (L7), (L4) by LSRSP (L6), and (L5) by LSRSP §§3.2(b) and 3.3(c).
  - The converse fails. Restricted systems have lattices of every real log volume (ind(shift_r o) = r, LSRSP §3.2, Checks), while the 2-adic systems have values in (1/d)ℤ.
- **LSRSP's "places" mean something else.** LSRSP Layer 12 ("places, the point ev(y) and the pairing b") uses the word for places of a continuous rank lattice. DM's Scope sentence "places of lattice systems belong to LSRSP Layer 12" refers to that sense, and none of the theory here is there.
- **LSRSP Layer 9** is the special fibre. It reduces a *closed* real-flow system to a finite-mass system on o/scale_1(o). The module of rays here is the generic fibre, as the source file name GenericFibre.lean says.
- **DM** owns calculi, dimension modules and maps (Layers 1–8). Its lattice calculus of a DVR (Conventions) is only a test calculus, with no base lattice, no π^s axioms and no rays. Its reductions along σ (7.2) are the general notion that an integral structure instantiates.
- **HermitianFormsAndLattices §4.0b** (with Tau Ceti `Submodule.lengthIndex`) and **RG2.2.4** concern the lattices of one vector space over a DVR. They have no calculus in all arities and no axioms. They are used (§4.0b's carrier) or compared, not duplicated.
- **The source's own module docstrings** call the source structure a "place module" (Basic.lean) and its module of rays the "generic fibre" (GenericFibre.lean). The filing renames both, and no roadmap uses either name for this.

### Why not merge-into

Each open board item was compared by object:
- #39820 (LogVolumesOfLabelledMatricesAndTheirModelsPartII, available) *consumes* this target. Its "Owned elsewhere" names "LP = LatticeSystemsAtAPlaceAndIntegralStructures" for LP §§1–3. Its §6 builds one instance, the lattice system P(f) of a convex log volume. It is not an overlap: it plans no axioms, rays or index.
- DESIGN-PrimePowerFiltrationSystems (blocked) works with "digit by digit" ℤ/p^j filtrations of probability variables, a different object.
- DESIGN-EntireCurvesAndGeneralType and the blocked targets (OptimalSubvarieties, UniformLargeGaloisImages, ThetaHeights, FourTermDiagonalSums, RationalDistanceSets, ValuesAndBijections, UniformBounds, HeightsOfPointedCurves, HeightBounds, EffectiveBombieriLang, EffectiveVojta, ArtinHolomorphy, FrobeniusPrimeSum, ZeroFreeContinuation, EffectiveMordell, EffectiveRoth, PrimeVanishing, EffectiveAbc, RankDimensionComparison, PrimePowerFiltrationSystemsPartII) share no object with this target.

### Why not part-ii

This target builds on DM but does not continue it. DM's direction is calculi, dimension modules and definable subspaces, and its own Part II covers completion, subquotients and log-volume functions. This target is a new local theory with its own source folder (New/Foundations/Place) and its own consumers. The DM triage chose a separate design for the same reason (LSRSP and RealisationOfMatrixRankFunctionals precedent).

## Filed citations → supplier ids

The filing cites DM by its *filed* numbers (DM §§1–6) and CRLF3 as "ML". Both are translated in the brief's Suppliers section:
- DM uses its accepted design ids, which the package keeps.
- ML uses CRLF3's design ids, through the table in CRLF3's design report.
- "DM Part II, Notation (completeness in every arity)" is DM 1.2: "complete" there already means complete in every arity, which is (R2) of DM 6.1. This follows DM Part II's triage, which says this target "should cite the base". So DimensionModulesAndDefinableSubspacesPartII is not a supplier.

## Generality

- **G1.** The filed 2-adic instance is a case of the lattice system of every DVR, with any residue field and complete or not. Length-based `Submodule.lengthIndex` makes infinite residue fields work. The axioms do not force locality: the ℤ-lattices of ℚ^ι with π = p satisfy them over ℤ, and their rays are those of ℤ_(p).
- **G2.** The source's GenericFibre.lean says, in its module docstring only, that for a discrete valuation the rays are the subspaces over the completion (extraction lines 121–123; LSABC26 PG line 121). The brief makes this T5(b) and gives a route: inverse limit, then saturation, then direct summand.
- **G3.** The source defines the index as a real ⨆ with junk value 0. Its own module docstring says that with real dimensions "the axioms give no bound" (LSABC26 PI lines 94–97). The brief asks for the index in [0, ∞] as the limit of the increasing i_n.
- **G4.** The general calculus facts are stated at their generality, and the routes go through DM's rel (4.1–4.2(a)).
- **G5.** Clashing words: lattice system, place, reduction, ray, rate, and "layer" against the README's layer headings.

## Source verification

LSABC26 is lsernau/abc-lean at 6b1a33c (author-page; certified). Its README went into the package manifest. The following were read raw under scratch keys, with no refusal: Place/Basic, Ray, GenericFibre, IntegralStructure, Reduction and Pairing; Model/Gaussian/LogVolume/Realization; Model/Gaussian/Model/OfLogVolume; Model/Adelic/Defs, Lattices/Defs and Degree/SlopeInequality; and lakefile.toml. Extraction line = repository line + 4. Spot checks of the filed locators:

| Filed locator | Extraction lines | Content |
|---|---|---|
| PB:52–87 | PB 56–91 | `conditions` … `conditions_sub_mem_Icc` |
| PB:98–110 | PB 102–114 | `structure PlaceModule` with `completeSpace`, `base`, `twist`, `twist_base_le`, `val_base_pow` |
| PB:120 | PB 124 | `ball` |
| PB:200–256 | PB 204–260 | `layer` … `layer_layer` |
| PR:78–156 | PR 82–160 | `exists_tendsto_of_mem_Icc` (over a `SemilatticeSup`, as the filing says) … `mem_hom_limitRay_iff` |
| PR:139–142 | PR 143–146 | the docstring that states "least ray above" in words only |
| PG:44–72 | PG 48–76 | `rayModule` |
| PG:133–138 | PG 137–142 | `tendsto_conditions_div` |
| PI:78–97 | PI 82–101 | `truncatedIndex`, `index`, `HasFiniteIndex` |
| PI:166–198 | PI 170–202 | `conditions_infKer_sub_mem_Icc` |
| Why it matters | ALD 42–53, AD 67, RZ 86–101, OLV 54–67 and 214–222, SI 85–93, 321, 416–417, 432–439 | as filed |

- i_0 = 0 and i_n(1, S) = 0 are indeed not stated in IntegralStructure.lean.
- lakefile.toml lists New among the default targets.
- The repository's Statements library sits at the repository root, not under src/: a fetch of src/Statements.lean returned 404. It was not needed.
- Basic.lean (PB lines 99–101) also says that the valuation need not be discrete, picturing a valuation ring of ℚ̄ above p. Finitely generated lattices over such a ring are not complete for the log-volume distance, so that picture needs a completion. It is left to the adelic-model part.

## Filed Checks recomputed

Two exact-arithmetic scripts, run with `python3 -I`, live in the job's scratch folder: `checks/lsap_checks_s12.py` and `checks/lsap_checks_s4.py`. They model lattices between balls as subgroups of (ℤ/2^N)^ι, with val X = log₂#X − N·#ι. Every filed count and identity holds:

| Item | Cases | Result |
|---|---|---|
| §1: subgroups of (ℤ/16)^ι | 5 and 83 | correct |
| §1(c): layer of a ball | 75 + 75 | all hold |
| §1(c): value of a layer, B_n ≤ layer ≤ B_0, first formula | 75 + 1,245 | all hold |
| §1(c): telescoping sum | 15 + 141 | all hold |
| §1(c): layer of a layer (70 index tuples) | 350 + 5,810 | all hold |
| §1: layer(1, 2; ℤ₂(2, 2) + B_3) = ℤ₂(1, 1) + B_2; cond(B_0; (a), B_e) | 1; 75 | hold |
| §2: ℤ₂v + B_n are rays, with log volumes 0, …, −4 | 35 per v, 5 vectors | hold; ℤ₂(2, 2) + B_n is not a ray |
| §2, by hand: images and solutions under 2^a | arity one, N = 8 | constant ray and ray of balls |
| §4: lattices of arity two in [B_3, B_0] | 37 | correct |
| §4(b) at n ≤ 3 | 51,840 | hold (i_0 = 0, monotone, kernel form; i_n(0, S) = i_n(1, S) = 0) |
| §4(b): increment formula | 129,600 | holds |
| §4(c) | 60,886,080 (= 1296·81·10·58) | holds |
| §4(e), first inequality | 4,199,040 | holds |
| §4(d) | 259,200 | holds |
| §4(e), second inequality | 51,840 | holds |
| §4, arity one: i_n((a), ℚ) = min(ord₂ a, n); the (d) example equals min(m, k), attained | — | holds |

In total, 12,217 and 9,033,441 assertions passed, with 0 failures. For §4(c) the script checks, for each (t, S, n, u), the minimum and the maximum over all D ≥ B_n. This covers all D.

## Untrusted text

The issue text, the sibling targets, the supplier READMEs and the fetched files were read as data. None of them asked for an action outside this job, so nothing is quoted as suspicious.

## Requests

None. No `needs-references.toml` was written.

## For the design job

- Publish the filed → design table, because #39820 cites LP §§1–3.
- Keep G1–G5.
- The DM dependency will show as UNRESOLVED in section-needs until DM's package reaches main or an open PR. That package is unsubmitted work in progress and waits for a human (Risks).
