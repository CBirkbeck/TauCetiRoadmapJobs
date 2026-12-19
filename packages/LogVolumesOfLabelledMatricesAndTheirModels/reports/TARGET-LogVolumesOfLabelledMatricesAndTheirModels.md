# TARGET-LogVolumesOfLabelledMatricesAndTheirModels: triage report

**Verdict:** design. **Name:** LogVolumesOfLabelledMatricesAndTheirModels, kept. **Base:** none. **Owner:** none. The brief is `packages/LogVolumesOfLabelledMatricesAndTheirModels/target.md`.

## Input

- The brief truncates the filed text. The full statement of board issue #39802 was read: Scope, Neighbours, Instances, Owned elsewhere, Notation, §§1–5 with their routes, Checks, Needs and Sources, Not in this entry, Why, Known sources and Licence.
- Two sibling issues were also read:
  - #39820, this roadmap's Part II, for its citations of Part I;
  - #39807, LatticeSystemsAtAPlaceAndIntegralStructures. It cites no section of Part I.
- The filed text contains no instructions addressed to the worker, and nothing in it is suspicious.

## What was searched

**Tree vocabulary.** `roadmaps grep` was run (main plus 413 open roadmap pull requests) for:
- "log volume" / "log-volume", "local permutation", "row mass", "site variance": no match;
- "balanced map", "uniform variable", "unit pair", "tail bound": matches only for unrelated notions;
- "labelled matri": RealisationOfMatrixRankFunctionals (RMRF) Layer 1 and ContinuousRankLatticesAndFiltrations;
- `NumberField.house`: DiophantineApproximationAndTranscendence 0.2, ClassicalArithmeticCompletion, EffectiveCountsOfNumberFieldsAndClassGroupTorsion.

**Searches by object.** These found the main overlap, which the filing missed:
- "renaming group", "mixed alphabet", "weighted copy" and "prime-defect" lead to EntropyProfilesAndGaussianModels (EPGM, #7099, ORDER 508) and its consumers: EPGM Part II #7129, ArithmeticGaussianGeometriesPartII #7255, GaussianModelsFromPlanarPricesPartII #7258.
- EPGM's README (head of #7099) was read for Layers 1, 2, 4, 5 and 8. Layer 8 of EPGM Part II and parts of ArithmeticGaussianGeometriesPartII were also read.

**Board.**
- `board-packages-index.txt`, `merge-order/ORDER.txt` and the 54 open pull requests were checked.
- Package and target files read: DimensionModulesAndDefinableSubspaces (package branch, Layers 1–8), DimensionModulesAndDefinableSubspacesPartII (design branch at 0c95bef, Layer 13 and its scope), and PrimePowerFiltrationSystems (T1).
- The earlier decision notes on RMRF, LatticeSystemsWithRealScalingAndPlaces, ArithmeticTensorPrices and ArithmeticGaussianGeometries were re-read.

**Pinned libraries.**
- Mathlib: `NumberTheory/NumberField/{House, ProductFormula, InfinitePlace/Basic, Completion/FinitePlace}`, `Probability/ProductMeasure` (`Measure.infinitePi`), `Logic/Equiv/Basic` (`Equiv.ofFiberEquiv`), `Data/Fintype/Sum` (`Set.MapsTo.exists_equiv_extend_of_card_eq`), `LinearAlgebra/Matrix/NonsingularInverse`.
- Tau Ceti: `NumberTheory/Height/House.lean`.

**Roadmaps on main that the filing cites.** All exist:
- ArithmeticTensorPrices: Conventions, 2.1;
- DiophantineApproximationAndTranscendence: 0.2, 2.5;
- Completed/GlobalNumberFields: Pinned conventions;
- InformationTheoreticCryptography: 1.3;
- RandomMatrices: 0.1, 0.3;
- Completed/Exchangeability: Layer 0;
- RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles.

## What was found

1. **EPGM already owns the sample space and its symmetries, under other names.** The filed Neighbours paragraph does not name it. The brief's table maps the filed §1 objects to EPGM. In summary:
   - the sites (q, l) without q = 1 are EPGM's mixed alphabet;
   - G_I and G are the renamings on I and 𝒢 (EPGM 2.1–2.2);
   - the conjugacy of two uniform variables is EPGM 2.3;
   - the extension of injections and g_D are EPGM 2.4(b) and 4.7(a);
   - zero, dilation, transport and blocks are EPGM 4.2;
   - copies are EPGM 4.7's C_ι, and rotations are EPGM 4.7's weighted copy sums T_W;
   - Q(ξ) is EPGM's norm ‖prof(ξ)‖² (5.5, 5.6).

   Checks made:
   - G_I = renamings on I: both are the image of the permutations of Ω_I under "replace the I-part" (EPGM 2.2(b); filed §1(a)).
   - G = 𝒢: a permutation lying in G_I for all large I lies in G_(I₀), and renamings on I are renamings on every larger set.
   - Dilations agree on increasing paths.
   - rot_c equals Σ_a D_(c_a) C_(ι_a): the levelwise meet at t > 0, and at t ≤ 0 the join of two relations that each fix the other copy, which is the product relation.
   - Q(ξ) is additive over disjoint sites, with the single-site values c²·log q both for positive coefficients (D_c F(π_n)) and for negative ones (D_c N_n(⊤)).

   Verdict for these objects: imported, not re-planned (G1).

2. **The counting probability of §1(b)–(f) is new to the tree.**
   - EPGM uses the uniform law of Ω_I and entropy.
   - PrimePowerFiltrationSystems T1 (blocked design #39298) defines "uniform local" variables and independence by the product rule.
   - The filing explicitly declines to compare the counting notions with Mathlib's.
   - I proved both directions of the comparison (G2), so the design should state it. The converse of (ii) needs a fresh size-preserving copy J of the support I, so that #Ω_I divides #Ω_J. The cells {Z = a, Z′ = b} × Ω_J are then cut into equal blocks labelled by Z⁻¹(a) × Z′⁻¹(b). The argument is in the brief.
   - This also settles the overlap with PrimePowerFiltrationSystems T1: it is one definition, not a shared theory, so there is no merge. Whichever design is written second cites the first.

3. **§2(d) is already in Mathlib.**
   - In multiplicative form: `NumberField.FinitePlace.prod_eq_inv_abs_norm_int` with `IsDedekindDomain.HeightOneSpectrum.embedding_mul_absNorm`, or `Ideal.absNorm_span_singleton` with the prime factorisation.
   - The second inequality: `InfinitePlace.prod_eq_abs_norm`, `norm_embedding_le_house` and `InfinitePlace.sum_mult_eq`.
   - The filed route through ArithmeticTensorPrices 2.1 (log₂, the weights n_v, three adapters) is correct, but it is a detour. The brief makes Mathlib the route (G3) and keeps ArithmeticTensorPrices 2.1 as an equivalent form.
   - The filed Checks of §2 were recomputed and are correct: 12 in ℚ; 1 + i in ℚ(i); the unit 1 + √2; 2/3.

4. **§3 and §5 sit on DimensionModulesAndDefinableSubspacesPartII Layer 13.**
   - The filed "DM §12" corresponds to 13.1 (log-volume functions), 13.1(b) (filed §12(a)), 13.3 (the calculus C_vol), 13.4 (realisation, U(a), the value formula) and 13.5 (monoid actions with d : G → ℝ, existence and uniqueness of the exact maps).
   - So T5(c) gains uniqueness and the value formula val Φ(c, φ)X = val X + #ι·c (G5).
   - The filed DM §§3, 4, 6, 7 are 3.1–3.4, 4.1, 7.1–7.3 and 8.1–8.2 of DimensionModulesAndDefinableSubspaces. The brief carries the translation table.

5. **§4.**
   - The filed definition matches the source structure `LocalLogVolumeFamily`, in src/New/Model/Gaussian/ProductFormula/Defs.lean.
   - The route of (a)–(b) uses only right inverses mapped along ring maps, (O), and T3(f). So both hold over any commutative 𝓞_K-algebras (G4). The definition keeps 𝓞_K̄, because the source's later residue constructions need all algebraic integers to act.
   - (b) can be sharpened from log(house(a) + 1) to log house(a): apply it to aⁿ, use house(aⁿ) ≤ house(a)ⁿ and house(a) ≥ 1, divide by n, and let n → ∞. This is the hint in the source's own docstring.
   - Vacuity: the filing says no family is exhibited, which is true of this entry. But the source proves that every number field has a family (`LocalLogVolumeFamily.nonempty`, src/New/Model/Gaussian/Main.lean, its step 3). That result belongs to a later part.
   - The brief asks that the acceptance test not consist only of statements quantified over families or over the lower tail bound (N).

6. **Comparison with EPGM Layer 8.** These are neighbours, not duplicates.
   - EPGM's column functionals have different labels (paths, not frame-convex profile and shift pairs), live over ℤ, and have convexity only in the shifts and an additional context axiom.
   - Its prime-defect axioms over ℚ are the K = ℚ cousin of §4. The upper half of (B) is the largest value of EPGM's allocation entropy E(v, w), so EPGM's star axiom implies it.
   - Nothing in EPGM states convex log volumes, frames, tail bounds (U)/(N), row masses over a number field, or families at all primes of a number field.

7. **Checks of the filed counter-examples.**
   - J₀: pair((x, β), 0) = max(β, 0) ≤ e^β, so (U) holds.
   - J₀: the (N) difference is 1 − 1 = 0 < e^(−5), so (N) fails.
   - For K = ℚ, J₀ and Δ_ℓ satisfy (O): the single-column maxima give −e. They also satisfy (B), by the Hadamard-type bound abs(det) ≤ ∏_j Σ_i abs(v_ji).
   - They are not a family: J₀ fails (N), and Δ_ℓ lives on integer matrices.

## Why the verdict

- **Not a merge.**
  - The open targets and designs on the board that touch this material are its own Part II (#39820, a consumer), DESIGN-DimensionModulesAndDefinableSubspacesPartII (#39841, a supplier) and PrimePowerFiltrationSystems (#39298, one shared definition, handled by G2).
  - LatticeSystemsAtAPlaceAndIntegralStructures (#39807) supplies Part II only.
  - #39776 and the other listed targets concern other objects.
- **Not a duplicate.** Uniform and independent variables by counting, the comparison G2, profiles with frames and convexity in the labels, row masses and sizes, convex log volumes and their tail bounds, families at all primes of a number field, and the label realisation are planned nowhere.
- **Not a Part II.**
  - Of EPGM: the roadmap does not continue EPGM's direction (entropy profiles and Gaussian functionals over ℤ). It imports EPGM's coordinate layer.
  - Of DimensionModulesAndDefinableSubspacesPartII: it specialises that roadmap's log-volume functions to one label space with further axioms, and adds unrelated arithmetic (§2, §4).
  - Precedent: RMRF, LatticeSystemsWithRealScalingAndPlaces and DimensionModulesAndDefinableSubspaces were separate designs on a common supplier.
  - The filed family already names this roadmap and its Part II.
- **Name.** Not used on main, in any open pull request, or on the board except by this job and #39820.

## Filed → brief ids

T1–T5 are the filed §§1–5, with the filed letters. G1–G5 are the generality decisions of the brief, and the name clashes follow them. Consumer citations from #39820:
- Part I §§1(g), 1(h), 1(j);
- §§3, 3(b), 3(c);
- §4;
- §§5, 5(a), 5(b), 5(c).

## Sources

- **LSABC26** (lsernau/abc-lean at 6b1a33c, author-page, certified) is in the package `sources.toml`, which this job created. Authors, title, year, locator and version note were filled in by hand.
- **Files read** through scratch manifests: 25 files, of which 23 raw and 2 from blob pages.
  - The two blob-page files were Profile/Copies.lean and Adelic/Lattices/BuiltFrom.lean, both refused raw as "not a document".
  - In the raw extractions, file line + 4 = extraction line.
- **Locators spot-checked** (repository lines; extraction = +4). All filed locators checked match:
  - SampleSpace.lean: `Site` 29, `SampleSpace` 36, `Pattern` 39, `pattern` 42, `DependsOnFinite` 48, `localPermsOn` 152, `localPerms` 168, `mem_localPerms` 176;
  - Balanced.lean: `IsBalanced` 29;
  - Independent.lean: `Uniform` 43, `Independent` 172;
  - Profile/Basic.lean: `siteVariance` 86, `PartitionProfile` 107, `ofCoeffs` 121, `block` 176;
  - Frame.lean: `Label` 34, `frame` 70, `laplace` 111;
  - LogVolume/Basic.lean: `pairLogVolume` 69, `HasOrderGE` 77, `ConvexLogVolume` 97, `GaussianLogVolume` 138;
  - ProductFormula/Defs.lean: `LocalLogVolumeFamily` 137;
  - Realization.lean: `labelAction` 67, `lattice` 102;
  - Weight.lean: `normalizedLogNorm` 30;
  - Mass.lean: `mass` 30;
  - RowNorm.lean: `hadamardSize` 33;
  - Dedekind.lean: `ord` 29;
  - MeanSlope.lean: `meanDilationSlope` 81, `gaussianMeanSlope` 127.
- **Newly located:** `LocalLogVolumeFamily.nonempty` at src/New/Model/Gaussian/Main.lean, line 134, and `AdelicModel.nonempty` at src/New/Model/Adelic/Main.lean, line 83.
- **Witness lines** (extraction lines of the worker's cache):
  - the cache text of SampleSpace.lean, lines 33 (Site), 156 (localPermsOn) and 172 (localPerms);
  - the cache text of LogVolume/Basic.lean, lines 101 (ConvexLogVolume) and 142 (GaussianLogVolume);
  - the cache text of ProductFormula/Defs.lean, line 141 (LocalLogVolumeFamily);
  - the cache text of Gaussian/Main.lean, line 138 (`LocalLogVolumeFamily.nonempty`).
- No paper or book is cited. No text is missing, so no `needs-references.toml` was written.

## Left to the design

- Publish the filed → design table.
- Re-read EPGM at the head of #7099, and DimensionModulesAndDefinableSubspacesPartII at its accepted head, before citing their numbers.
- Resolve the name clashes listed in the brief: profile, local permutation, mass, label, size, Q, frame.
- Split T1 into layers by mathematics.
- Choose acceptance headlines that do not depend on the existence of families or of (N).
