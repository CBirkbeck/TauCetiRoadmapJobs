# TARGET-ArithmeticTensorPrices: triage report

Verdict: **design**, under the filed name ArithmeticTensorPrices, with no base. The brief is `packages/ArithmeticTensorPrices/target.md`.

## What I read

- **The full filed text.** The brief quoted it truncated. I read the job issue #35956 on the board repository: statement §§1–15, the "Not in this roadmap" list, why it matters, known sources and the licence note. I also read the sibling filing #35957 (ArithmeticTensorPricesPartII), to see what it takes from this target.
- **The supplier design.** SpectralPointsOfPlacedTensors (DESIGN #36036): its board brief `packages/SpectralPointsOfPlacedTensors/target.md`, and its design README and plan.json at the head of the round-2 repair branch. That design's Scope and ownership says prices over valued and number fields belong to this target and its Part II. Its plan.json consumer record maps the filed numbering to its own.
- **The supplier sections the filing names, on main:**
  - GlobalNumberFields Layers 0 and 6;
  - GlobalFields 3.3;
  - SubspaceTheorem 0.1, 0.2 and 0.4;
  - DiophantineApproximationAndTranscendence 0.4 and 2.5;
  - GeometryOfNumbersAndQuadraticArithmetic 0.3, 2.5 and 4.4 (4.4.2, 4.4.13, 4.4.14);
  - SuccessiveMinima 0.1 and 2.1;
  - EigenvalueAndSingularValueInequalities 2.3;
  - SpectralSteepestDescent 2.1;
  - QuasiMonteCarloSparseGridsAndTractability 4.4;
  - AsymptoticSpectra 1.1, 3.1 and 3.2.

  AdelicHeightsAndSuccessiveMinima is on main, nested under RiemannHypothesisForDirichletLFunctions.

## Consolidation (step 0)

The board's other open targets and designs:
- SpectralPointsOfPlacedTensors (design) is a supplier with no overlap. Its objects are placed tensors, prices on finite party sets, price systems, the upper price and the crossing tensor. It excludes valued-field and number-field prices by name.
- ArithmeticTensorPricesPartII (target) is a consumer. It continues this target and lists its own sections as "not in" this one.
- TriangulatedGenerationAndDecompositionsDictionary and DonaldsonThomasTheoryDictionary are unrelated.

So no merge.

## Ownership search (steps 1–2)

`roadmaps grep` over main and all 342 open roadmap pull requests (README text), with these results:

- "placed tensor", "geometric price | local price | flexible price", "upper price | price system", "block discount | wire system" and "adelic ball" match nothing.
- "two errors | two-error" matches only unrelated uses: IntegralIwasawaTheory, SieveMethodsAndPrimePatterns, EulerSystemsCyclotomicMainConjecture, BestArmIdentification and ArithmeticDirichletSeries.
- "height inequality | archimedean obstruction" matches unrelated notions: Brauer–Manin and Vojta-type obstructions in HeightsRationalPointsAndObstructionsPartII, and others. None of them is about tensors.
- "transference" on main matches:
  - GeometryOfNumbersAndQuadraticArithmetic 4.4, for full lattices only (4.4.3, 4.4.13, 4.4.14);
  - harmonic-analysis transference, which is unrelated.

  No roadmap has a quantitative inhomogeneous statement for non-discrete subgroups. A narrower search on "additive subgroup … dual / transference / distance" also found none. LatticePackingsAndPerfectForms defers transference to GeometryOfNumbersAndQuadraticArithmetic.
- "Kronecker": DiophantineApproximationAndTranscendence 0.4 has only the qualitative theorem, `TauCeti.kronecker_approximation`.
- "flattening rank": AsymptoticSpectra 3.2, BilinearComplexityAndBorderRank and LowRankRandomizedAndTensorApproximation. These are rank results, which this target cites; none has a two-error form.
- Elementary divisors or Smith normal form over a valuation ring are mentioned in several ShortGRH and RiemannHypothesisForDirichletLFunctions sub-roadmaps, as uses or as statements particular to their proofs. The library owns the fact; see below.

Board packages: none of the package folders plans these objects. The board-packages index lists no package under review.

In the pinned libraries:

- **Tau Ceti owns the existence half of filed §12(a).** `Matrix.exists_smith_normal_form_of_preValuationRing` (TauCeti/LinearAlgebra/Matrix/SmithNormalForm/Basic.lean) works over any `PreValuationRing`, non-noetherian ones included, with a divisibility chain. `ValuationSubring.exists_eq_mul_diagonal_mul` (…/SmithNormalForm/ValuationPair.lean) diagonalises any square matrix over a field by GL_n(O) on both sides. The filing says no roadmap states it, which is true of roadmaps but not of the library. Correction 3 of the brief pins these declarations.
- **Tau Ceti owns the Frobenius distance to matrices of bounded rank.** This is `Matrix.isLeast_rankApproximation_frobenius_sq` (Eckart–Young–Mirsky, TauCeti/Analysis/Matrix/EckartYoung.lean, over any `RCLike` field). The filing derives it from SpectralSteepestDescent §2.1, which is no longer needed.
- **Mathlib already has filed §3(c) with an open box.** `NumberField.mixedEmbedding.exists_ne_zero_mem_ideal_lt` applies when `minkowskiBound K I < volume (convexBodyLT K f)`. Here `minkowskiBound` is 2^n times the covolume 2^(−r₂)·|d_K|^(1/2)·N(I), and the volume of the box is 2^(r₁)·π^(r₂)·Π f(w)^mult. I checked that this gives exactly the filed threshold log₂((2/π)^(r₂)·|d_K|^(1/2))/[K : ℚ] for Σ n_v·R_v. I also checked the filed ideal norm 2^(−[K:ℚ]·Σ over finite v of n_v·R_v): the sign is right.
- **Tau Ceti has the qualitative form of §1.** `AddSubgroup.dense_iff_forall_dual_eq_zero` and the structure of closed subgroups are in TauCeti/Algebra/Module/ZLattice/DenseSubgroup.lean. It has no quantitative form.
- **Other carriers confirmed:**
  - `TauCeti.absoluteHeight2` (DiophantineApproximationAndTranscendence 2.5);
  - `TauCeti.CoordTensor` and `tensorRank`;
  - Mathlib `LinearMap.BilinForm.dualSubmodule`, `differentIdeal`, `FractionalIdeal.dual`, `Submodule.traceDual`, `AbsoluteValue.trivial`, `AbsoluteValue.LiesOver`, `IsNonarchimedean`;
  - Mathlib `MeasureTheory.exists_pair_mem_lattice_not_disjoint_vadd` (Blichfeldt).

  The formal library's `Price` (Price/Defs.lean) is defined on an arbitrary site type with an arbitrary width, as filed §10(b) is.
- **No owner for singular values of Kronecker products of complex matrices.** QuasiMonteCarloSparseGridsAndTractability 4.4 does real Hilbert spaces; the brief lists it under Risks as a small local lemma.

Not a duplicate. Not a Part II either. SpectralPointsOfPlacedTensors is not merged, and the continuation its brief describes is a different, unfiled roadmap. This target opens the arithmetic direction, with new objects.

## Generality (step 3), and why it matters here

The filed strand 4 (§§13–15) is stated for geometric prices: ℝ², W the first intrinsic volume, homogeneity. The proofs use only:
- the forced values of §12(c) for the trivial absolute value;
- the product formula.

I checked the general versions:

- **§13(b) at width g = W({a, b}).** For g > 0 the filed rank argument runs unchanged. For g = 0 the cheaper Z must vanish, because nonzero tensors have value ≥ 0. The obstruction then contradicts arch ≥ 0. The height inequality reduces to h₂(M) ≥ (1/2)·log₂ r, which follows from ‖M‖_w ≥ √r·|σ_w(m)|^(1/r), max_x |M_x|_v ≥ |m|_v^(1/r) and the product formula for a nonzero r × r minor m.
- **§13(c).** The contraction route needs only W(S) = W({a, b}). In ℝ² with V₁ this holds exactly when S lies on the segment [a, b].
- **§14(b) for diagonal tensors.** P_v − H = g·log₂((1/q)·Σ_j |c_j|_v^(t/g)) ≥ (t/q)·log₂ Π_j |c_j|_v by the arithmetic–geometric mean inequality, and at g = 0, max ≥ mean gives the same. With ‖T‖_w ≥ √q·Π_j |σ_w c_j|^(1/q) and the product formula for Π_j c_j, the bound (t/2)·log₂ q follows for every width.

So the brief states strand 4 for local prices of the trivial absolute value on any (X, W), and keeps geometric prices as the special case that Part II uses.

**The vacuity reason.** By filed §11(e), a geometric price over K gives a price system on ℝ² with Euclidean wire pseudometric. On the four corners of a unit square, SpectralPointsOfPlacedTensors 4.2 turns this into a spectral point whose wire pseudometric is a multiple of the Euclidean one, and that fails the four-point condition. SpectralPointsOfPlacedTensors 9.2 (its Check "A Euclidean obstruction") then rules out cheap resolutions of the crossing tensor over K. That is an open question, and only ACT Theorem A.1, unrefereed and excluded by the filing, claims a construction.

The general class, by contrast, has members. On two sites at distance g, F = g·log₂ rank satisfies every axiom of a local price for the trivial absolute value: it is multiplicative, scalar-invariant and monotone, rank adds on block-diagonal families, and singletons have width 0. This matches the one price system on two points in SpectralPointsOfPlacedTensors 5.1, Checks.

## Checks I recomputed

- **§2(a) and (b).** The expansion by rows gives valuation ≥ q(N − R) − bR, since (q + b)(R − k) ≥ 0. Hadamard and AM–GM give the upper bounds.
- **The §2 worked example.** Z + G + E = I₂, det Z = 0, and the bound is (2 − 0.721)/2 ≈ 0.639.
- **§2(d).** Rank N/m, b = q(m − 1).
- **§4 example.** 2·8·1 = 16 < 17, the mesh is (1/17)ℤ × 3ℤ, and the distance 1 exceeds 4/8.
- **§6 Check.** 1.5·2^(−P) is not P-close to 0 for P ≥ 1.
- **§8(c).** The heights are bounded by 2^(C₀w)·2^(C₀w)·2^((A + C₀)w), so C = 3C₀ + A. The difference is a 2-adic integer multiple of 2^(Aw) with power-of-two denominator.
- **§12 Check.** log₂(1 + 3^(−0.7)) = log₂ 1.4634 ≈ 0.549.
- **§15 Check.** The places 3 and 5 are the bad ones, and log₂ 30 ≈ 4.907.
- **§10 Checks.** Holds by inspection.

## Sources (step 6)

Fetched through the sources service and recorded in `packages/ArithmeticTensorPrices/sources.toml`. `sources check` reports 0 problems.

- **ATG.** OpenAI, *Arithmetic tensor geometry*, December 11, 2026 edition. Fetched from the authors' repository openai/math as author-page; certified. Printed pages equal the PDF positions. Locators checked:
  - Theorem 2.1, p. 6 (ATG line 254);
  - Definition 5.1, p. 12 (line 577);
  - Lemma 5.2, p. 12 (line 587), with the flattening-rank clause at its end;
  - Theorem 6.1, p. 18 (line 887), and the rank-one example after it, p. 19 (line 901);
  - Section 16.2, p. 78 (line 3924);
  - Lemma 16.3, pp. 78–79 (line 3945).
- **ACT.** OpenAI, *Adelic comparison for tensors and Hodge filtrations*, December 11, 2026 edition; author-page, certified. Locators checked:
  - Section A1, p. 5 (ACT line 221): the definitions of placed tensors, direct sums, W and soft_w at lines 241–270;
  - Theorem A.1, p. 6 (line 283), with (3) continuing to p. 7;
  - the values for scalars, wires and diag(1, p^m), p. 7 (lines 331–341);
  - Lemma A.6, p. 12 (line 588).

  W in ACT is the Gaussian mean width, normalised so that a segment has its length. That is V₁, as SpectralPointsOfPlacedTensors (U7) says.
- **OAI26lib.** The formal library, represented by lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean (author-page, certified). The folders the filing names were listed through the GitHub contents API (names only); one file was fetched.
- **Ban93** (DOI 10.1007/BF01445125) and **Weil1974** (DOI 10.1007/978-3-642-61945-8): the service resolved both to paywalled pages, so they are recorded as uncertified. **Cassels1967** (a book chapter with no open copy) was written by hand as uncertified. All three are background only. Section 5 uses GeometryOfNumbersAndQuadraticArithmetic 4.4.14, and section 3 rests on the roadmaps on main.
- **The source for §1.** I found no legal classical source for the quantitative inhomogeneous statement. I did not search the web for copies: the route is complete, and the filing asks the design to supply a source. No `needs-references.toml` was written, because no text this triage depends on is missing.
- **A later manuscript.** The repository also holds *Simultaneous adelic comparison and arithmetic tensor geometry* (December 14, 2026 edition). I read its folder README, which describes a simultaneous comparison (its Theorem 1.3) for every integral tensor. That is an existence claim. It is not cited and is listed as out of scope.

## Untrusted text

Nothing in the issue texts, the manuscripts' folder READMEs or the fetched files asked for any action. The folder READMEs contain build commands (latexmk), which are documentation; none was run.

## Why the verdict

The target plans objects no roadmap, pull request, package or library owns, at a level that needs no existence hypothesis. Its suppliers are on main, except one board design that the merge order must place first. It is not a continuation of a merged roadmap.

The brief corrects five points of the filing. The first two are changes of substance:
- the generality of §§13–15, which also removes the risk of vacuous headlines;
- the library owners for §12(a), the Frobenius distance and §3(c), and the unused supplier entries.

The other three are smaller:
- T7(c) becomes a theorem;
- experimental Checks are replaced;
- the design keeps a numbering table for Part II.
