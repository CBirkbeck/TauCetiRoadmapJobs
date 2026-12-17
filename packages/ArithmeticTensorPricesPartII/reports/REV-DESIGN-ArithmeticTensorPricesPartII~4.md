<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36596#issuecomment-7794972481 -->
Review (claude) of d2862e0

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources (OAI26lib docstrings beside the README's residue price, one-sided prices and recovery, the mean formula, slabs and panels, compression, the patch rule, wire laws and families, amplifiers, the multiplicity statement, profiles and devices; ATG Lemma 5.2 and its proof beside 5.1), none shared; ACT, OAI26 and FritzVS2 are cited by number only; largest share OAI26lib, 33 of 40 locators; contents compared with the folder tree of OAI26lib and the order of its assembly module: independent (the library assembles the diagonal, tropical, wire-geometry and robust folders and then the Schanuel and arithmetic ones; the README puts the arithmetic implications in Layers 1–4, which need nothing from Layers 5–8, and the order of Layers 5–9 is forced by the needs lines of 8.2, 8.3, 8.4 and 9.0).

**Research link:** Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum of tensors; Layers 6–9 state results announced in the unrefereed OpenAI manuscripts of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ATG Lemma 5.2; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and on those texts as read.

**For the human reviewers:** this review raises 7 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The space Ω of step 1 of the route of 4.3 is not compact as defined, and the price P₀ the step finds in it is not one of its points

   An implementer who follows step 1 of the route of 4.3 (line 381) as written is stuck at "the minimum of the loss, attained on Ω": the minimum is not attained, and the limit object P₀, which the statement of 4.3 needs, is not in the set the step defines. The step reads: "Let Ω be the space of these Gauss extensions for all such t, compact in the product topology by the bounds of 2.4", where "these" are the Gauss extensions of the samples of H at (i, t, v₀) for 0 < t ≤ 1. Every point of that set is a local price for an absolute value u with u(i(x)) = |x|_(v₀)^t for x ∈ K and some t in (0, 1]. The same step then concludes that some P₀ ∈ Ω has P₀ = H on tensors with algebraic-integer entries, and that "the absolute value of P₀ is trivial on A". An instance: A = ℚ̄, K = ℚ, v₀ = 2 (the hypothesis of 4.3 holds there by 9.2(c)). Every point of Ω as defined has u(2) = 2^(−t) < 1, while P₀ has u(2) = 1. So P₀ is not in Ω, Ω is not closed in the product space, and a subset of a Hausdorff space that is not closed is not compact. The argument of the step is right for the closure: the points with n_(v₀)·loss ≤ t·const, t → 0, accumulate at a zero of the loss, which is a limit point of the set and not a member.

   The library does it that way: its proof takes a compact container that holds the extensions for all 0 < t ≤ 1 and whose every point is a good price (OAI26lib, Beal/Gauss/MeanFormula.lean, the private theorem `cold`, lines 173–214: `exists_box … 1`, `isCompact_univ.exists_isMinOn`, then `(b v).good s` for the limit point). Step 2 of the same route already says "the closure" for Ω_(v,t).

   The smallest change, in step 1: "Let Ω be the closure, in the product topology, of the set of these Gauss extensions for all such t. It is compact by the bounds of 2.4, and each of its points is a local price on ℝ² over B, for an absolute value with value e^(−s) at X_(s,m), that satisfies the coefficient bound: these are closed conditions, and the absolute values converge as in step 4 of 2.4." On the instance above, P₀ is then a point of Ω with u(2) = lim 2^(−t) = 1, as the step needs. The entry for 4.3 in the plan file needs the same word if it repeats the sentence.

**Summary.** The design needs one more change. The finding, four small corrections and one format note of the previous round are all repaired, and the repaired passages agree with the library modules and supplier sections they cite. One finding is new, in a section this round sampled and the earlier rounds had read only at the level of its statement: step 1 of the route of 4.3 calls a set of prices compact that is not closed, and then finds in it a point that no member of the set can be (P2; the repair is the word "closure" and one clause). There are four small corrections and two format notes, none blocking.

## C01 — The word "disk" in the patch rule, the kits and the slabs of 8.1 is never defined

The repaired slab sentence (line 693), the assembly condition of a kit (line 692) and the pieces of the patch rule (line 691) all say that a map "is a connected disk" with given stubs "on the boundary in the order" given. A patch is defined as four darts at each vertex with an involution, which is not yet a map on a surface: nothing says that the ports 0, 1, 2, 3 are the cyclic order at the vertex, or what orientation "in the order of the terminals" refers to. The library fixes both by a definition of its own: darts carry vectors of a rational plane that sum to zero at each vertex, cancel across each edge and vanish on the stubs outside the boundary list, and the map is a disk with that boundary list when, for every such assignment, the sum over the vertices of the signed areas of the four vectors taken in port order equals the signed area of the polygon of the boundary vectors in list order (OAI26lib, Diagonal/Disk.lean, `Flow` and `Disk`, lines 57–65, with the explanation at lines 23–27). Inputs (b) and (c) are stated with locators only, so the reader has nothing else to go by.

Add one sentence to the patch bullet: the ports are read in cyclic order, and "disk with boundary stubs s₁, …, s_k in this order" means that area identity (or, if the two are known to agree, a planar embedding in an oriented disk with those stubs met in this order on the boundary circle; see the question below).

## C02 — The locator line of 5.1 says that no source states transitivity of ⪯₂, and ATG Lemma 5.2 states it

The line (405) reads "Locator: elementary; no source states it". ATG Lemma 5.2 (p. 12; ATG line 587) says that the relation of its Definition 5.1, which is ⪯₂, is a semiring preorder on rational tensors, so it states transitivity and compatibility with ⊗ and ⊕, and its proof sketches the same order of choices as step 1. ArithmeticTensorPrices 4.2 says so too ("its other clauses, which include transitivity, are not used"). A reader looking for the statement in the literature is sent away from the one manuscript that has it.

Write "Locator: ATG Lemma 5.2 (p. 12), an unrefereed manuscript, states that the relation is a semiring preorder; the route is written here in full and does not rest on it", and add 5.1 to the sections ATG is cited for in the source manifest. The route of 5.1 is in the roadmap's own words (compared with ATG lines 590–603: no shared wording).

## C03 — Step 1 of the route of 4.3 applies "the product formula at i" to a tensor that is not defined over K

The loss is taken at a tensor T over A with algebraic-integer entries, and the step says "the product formula at i with s = {v₀} gives a point where n_(v₀) times the loss is at most t times a constant". The product formula at i : K → A speaks of integral tensors over K only (ArithmeticTensorPrices 12.1). What is used is the product formula at the inclusion of a number field K′ ⊆ A that contains i(K) and the entries of T, with s one place w of K′ above v₀: its sample is a sample at (i, t, v₀), as in step 2 of 2.3, and n_w·loss ≤ t·arch(T). That is why 4.3 assumes the product formula at every embedding of a number field. Say so in the step; the argument is unaffected.

## C04 — Step 4 of the route of 5.1 fixes a nonzero entry of Y without saying what happens when Y = 0

"Fix a nonzero entry y = 2^a·m of Y" (line 414) needs Y ≠ 0. If Y = 0, then X ⪯₂ Y gives X = 0, by the flattening ranks of ArithmeticTensorPrices 4.2 (a nonzero X has flattening rank at least 1 across any cut, and 0 has rank 0), so every block with k ≥ 1 vanishes on both sides and the block k = 0 is the hypothesis X′ ⪯₂ Y′. One sentence before the case k < θn, and its mirror for Y′, closes the case.

## N01 — 8.3(b) asks UP_ℂ(T) ≤ w + h "for every tensor T of the format of Y", and the upper price is defined for nonzero tensors only

SpectralPointsOfPlacedTensors 6.1 takes all placed tensors nonzero. 7.2 writes "or Z = 0"; 8.3(b) would read the same way with "every nonzero tensor T", and with "a = 0 or UP_ℂ(σa) ≤ w − g" for the atoms (for a = 0 the polynomial is t^n times a constant, so nothing changes).

## N02 — The conic inequality of 9.0 is read "with log₂ 0 = −∞" and allows a = 0 or b = 0

At T = 0 the right side is then 0·(−∞). Say that the inequality is asked for nonzero T, or that 0·(−∞) = 0; the library avoids the case by using the real logarithm with value 0 at 0.

## Questions for the author

- Is the library's disk condition (the area identity of C01) equivalent, for a connected map, to a planar embedding in an oriented disk with the listed stubs in order on the boundary? I did not find the equivalence stated in the modules I read (Disk.lean says only that maps in an oriented disk satisfy the identity). If only that direction is known, the README's "disk" must be the identity, since input (b) concludes that the pieces are disks and input (c) assumes it of the slabs.
- The first Check of 7.1 reports full column rank of the grid system for R = 1, …, 6. I could recompute the counts of unknowns and equations but not the ranks, since the README does not write the equations out. Would one line giving the equation of a pair (cell, side) fit in step 1?

## Repairs of the previous round

| previous | state | repaired passage |
|---|---|---|
| F01 (slabs not required to be disks) | repaired | 8.1, Compression: "a patch without legs, with terminals 0, …, b − 1 marked at its vertices, at most one at each vertex, whose map is a connected disk in which every terminal lies at exactly one vertex, whose dart at port 0 is a stub, with these stubs on the boundary in the order of the terminals; each state of a vertex carries a bit". Clause by clause this is `Slab` with its field `panel` (OAI26lib, Diagonal/GrammarSpec.lean, lines 39–46) and `Panel` (Diagonal/Disk.lean, lines 79–84: `preconn`, `each`, `stub`, `disk_of`). The patch bullet now says "four darts at each vertex, at the ports 0, 1, 2, 3", which is `Port := Fin 4` (Diagonal/Map.lean, lines 28–37). What "disk" means is C01 |
| C01 (P > 0 in step 3 of 8.2) | repaired | "A block discount of (𝒱, δ, p, η) with p ≥ 1 has δ ≤ cost(𝒱) … so F_1 is nonempty, and a word of F_1 gives 0 ≤ Σ_l π_(f_l) ≤ (cost(𝒱) − δ)·\|H\| … so that P ≥ δ/2 > 0". This is `delta_le` (Tropical/Block.lean, lines 177–193), and it uses π_λ ≥ UP(z_λ) ≥ 0 from ArithmeticTensorPrices 7.1 and SpectralPointsOfPlacedTensors 6.1 |
| C02 (trajectories up to relabelling) | repaired | 5.2: "a nonempty set x(n) of placed tensors over ℂ with legs in S, up to relabelling of indices" |
| C03 (places of ι(K)(x)) | repaired | 2.4, step 4: "For x ∈ A and F ⊇ ι(K)(x) … the restriction of u_(F,v) to the number field ι(K)(x) extends \|·\|_v^t, so it is the t-th power of one of the finitely many places of ι(K)(x) above v" |
| C04 (size condition in the Check of 3.3) | repaired | "(recover) with q = 1 … a and the legs of T lie in a set S with V₁(S) ≤ w, and #X ≤ p^D. For D ≥ 1 the size condition holds for every large p; for D = 0 and #X ≥ 2 it fails for every q" |
| N01 (which H in the Check of 2.2) | repaired, differently | "the two-site rule (SpectralPointsOfPlacedTensors 6.4, (R10)) gives UP_ℂ(E_ab(4)) = 3·log₂ 4 = 6. Every geometric price H over ℂ has H(E_ab(4)) = 6 by the wire law". The Check no longer assumes a price over ℂ exists |

The repaired patterns were looked for in the rest of the text. A definition of 8.1 that leaves out a field of its module: none further (scales, nearness, the patch rule, compression and its property were set beside Scale.lean, Near.lean, PatchSpec.lean and GrammarSpec.lean again; rows below). A division by a quantity not shown positive: the Check of 7.2 now says ℓ > 0; none further. A route step that names the wrong object: C03 above is of that kind, in a section the earlier rounds did not read step by step.

## Supplier order

Output of the dependency check on the design:

    candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
    note: supplier ArithmeticTensorPrices of ArithmeticTensorPricesPartII is not in the merge order; it must be inserted before ArithmeticTensorPricesPartII
    depcheck: 39 roadmaps, 138 edges, 0 problem(s)

No UPWARD and no CYCLE line. Inside the roadmap no section needs a later one (the needs lines were read again: Layers 1–4 need nothing from 5–8; 5.4 needs 5.1–5.3; 8.2 needs 5.2–5.4, 6.1, 6.2, 8.1; 8.3 needs 7.2, 8.2; 8.4 needs 5.2, 6.1, 6.2, 8.3; 9.0 needs 2.2, 6.2, 8.4; 9.1–9.3 follow). There is no supplier gap and no supplier addition. The plan file has 9 layers, 29 targets, six suppliers and an empty list of gaps, and its entries for the slab, the patch, the trajectories and the two changed Checks carry the repaired wording.

ArithmeticTensorPrices is now an open roadmap pull request that adds a new folder; it and SpectralPointsOfPlacedTensors were read at their open heads, the other suppliers on main. Citations of the sections the repairs changed:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 (Check) | SpectralPointsOfPlacedTensors 6.4 (R10) | open head | yes | UP(T) = d(a, b)·log₂ rank(T) for legs at a and b |
| 2.2 | SpectralPointsOfPlacedTensors 6.1–6.3; ArithmeticTensorPrices 8.3–8.5, 9.2, 11.1, 12.1 | open heads | yes | 12.1: Σ n_v·(P_v − H) + t·arch ≥ 0 |
| 2.4 | ArithmeticTensorPrices 8.3–8.5, 9.1, 9.3(a), 12.1; AsymptoticSpectra 3.1 | open head; main | yes | 9.3(a): 0 ≤ F(T) ≤ W(S)·log₂ R_S(T) |
| 3.3 | ArithmeticTensorPrices 9.2, 12.1, 12.3 | open head | yes | 12.3 counts the places without a close sample |
| 5.2 | ArithmeticTensorPrices 3.1, 4.1, 4.2; SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1 | open heads | yes | 4.1: (cn)-closeness, heights Cn; 4.2 modular prices |
| 7.2 (Check) | ArithmeticTensorPrices 3.3 | open head | yes | rank Z ≥ (qN − ε₁·log_p e)/(q + b) |
| 8.1 | ArithmeticTensorPrices 3.1, 5.1–5.3; SpectralPointsOfPlacedTensors 9.1 | open heads | yes | 5.1 states the rule with the quantifiers 8.1 negates |
| 8.2 | ArithmeticTensorPrices 7.1–7.3 | open head | yes | 7.1: z_λ nonzero, π_λ ≥ UP(z_λ), F_k, (pk\|H\|)-closeness |
| 8.2 | SpectralPointsOfPlacedTensors 6.1 | open head | yes | UP is an infimum over p ≥ 0, on nonzero tensors |

Other suppliers, headings resolved again on main: CATZeroSpaces 1.1, 2.1, 6.2; AsymptoticSpectra 1.2, 3.1; SubspaceTheorem 0.1; GlobalNumberFields Layer 0 (a completed roadmap). All present as cited.

Library declarations opened at the pins: `exists_extension_of_le_sublinear` and `riesz_extension` (`Mathlib/Analysis/Convex/Cone/Extension.lean`); `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul`, `Polynomial.gaussNorm_isAbsoluteValue` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`, for a nonarchimedean absolute value and c > 0); `InnerProductSpace.ofNorm` (`Mathlib/Analysis/InnerProductSpace/OfNorm.lean`); `Ultrafilter` (`Mathlib/Order/Filter/Ultrafilter/Defs.lean`); `TauCeti.softMaximum`; `TauCeti.CoordTensor.restrictLE` and `TauCeti.CoordTensor.tensorRank` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`); `TauCeti.asymptoticSpectrum`; `TauCeti.IsCATZeroSpace`; `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`. All exist in the files named.

## Duplication and ownership

By object, in the roadmaps on main and the open roadmap pull requests: no other text states a Kirszbraun-type extension, trajectory functionals, modular functionals, one-sided prices or dual-test prices as targets (dual-test prices are named in ArithmeticTensorPrices only as left to this roadmap; the tensor-free metric theorem is named in SpectralPointsOfPlacedTensors only as owned by no roadmap; Busemann convexity in CAT(0) spaces is CATZeroSpaces 2.1 and is cited, not restated). ArithmeticTensorPrices says that transitivity of ⪯₂ "is not stated here", so 5.1 has one owner.

Overlap check: read ArithmeticTensorPrices, SpectralPointsOfPlacedTensors, AsymptoticSpectra and CATZeroSpaces (BilinearComplexityAndBorderRank, EuclideanSteinerRatio and GroupTheoreticMatrixMultiplication by search only); nothing shared: the wire laws and the tensor-free metric theorem, which SpectralPointsOfPlacedTensors lists as owned by no roadmap, and transitivity, duality, residue prices, field change and dual-test prices, which ArithmeticTensorPrices leaves to this roadmap, are owned here.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 residue price | diag(1, 3) at 3 with a = 1, 1/2, 1/4; diag(1, 4); j(T) = 0 | log₂(4/3) = 0.4150, log₂(10/9) = 0.1520, log₂(82/81) = 0.0177; rate 1; f(a)/a ≤ f(0)(1/a − 1/b) + f(b)/b → −∞ | holds; `exists_residue` (Price/Tangent.lean, lines 312–318) has the hypotheses on ι and j as stated | none |
| 1.2 Check, cut price | a = (−1, 0), b = (1, 0), c = (2, 0) | a + c = (1, 0), b + c = (3, 0), both outside {p₁ < 0}: value 0 against g | translation invariance fails without the norm hypothesis | none |
| 2.2 product formula | T = 30 at one point; E_ab(4), ‖a − b‖ = 3; where the upper price enters | −log₂ 30 + log₂ 30 = 0 ≥ 0; rank 4, 3·2 = 6; `relay_le` (Envelope/Relay.lean, lines 61–74) applies the hypothesis to integer kernels only | holds; `thermalize` (Envelope/Close.lean, line 48) | none |
| 2.3 | ℚ ⊂ ℚ(i) above 5, 3, 2; one surjection O_K → k | 1/2 + 1/2, 1, 1; kernel a nonzero prime 𝔭, u(ι r) < 1 iff r ∈ 𝔭 | weights add to n_v; hypothesis of 1.3 met | none |
| 2.4(a), step 4 | K = ℚ(√2), x = √3, v above 23 | ι(K)(x) = ℚ(√2, √3), finitely many places above v; u^(1/t) is an absolute value since u is nonarchimedean | repaired step right | none |
| 2.4(b) | A = ℚ(s) with s transcendental; T over ℚ | finitely generated subfields embed in ℂ; 0 ≤ H(σ_F T) ≤ V₁(S)·log₂ R_S(T) once F holds a rank decomposition; σ_F fixes ℚ | limit exists and agrees with H on tensors over ℚ | none |
| 3.2 one-sided prices | the set "T = 0 or b ≥ 0"; the set "T = 0 or b ≥ 1"; a geometric price | six axioms hold (wire budget ‖a − b‖·ln q ≥ 0, sums b + V₁·ln m ≥ 0); scalar 1 not affordable at 0; H((x + y)/2) ≤ (H(x) + H(y))/2 | agrees with `UpperPrice`, `HasMid` (ABC/Cost/UpperDefs.lean, lines 37–69); the scalar 1 at budget 0 is the empty product of the library's `tpi` | none |
| 3.3 residue recovery | q = 1, a = b; D = 0, #X = 2; D = 1, #X = 4 | red(T) ⊗ ⟨1⟩ = red(T); 2q² ≤ 1 for no q; 4 ≤ p for p ≥ 5 | agrees with `Recovers`, `Recovery` (lines 76–98) | none |
| 3.1 | ζ = 1, h = 16; one point, all Y_v = 0 | e² = 7.389, so #X ≤ 7; 0 = Σ n_v·ln\|T_x\|_v ≤ −8 impossible | agrees with `Menu` (ABC/HeightPrice/Spec.lean, lines 28–37) | none |
| 4.3 statement | one point, T over K | Σ_(v∈V) n_v·t·(−ln max\|T_x\|_v) ≤ (t/[K:ℚ])·Σ_σ ln Σ_x\|σ(T_x)\| | the product formula; agrees with `Core`, `exists_core` (Beal/Gauss/Core.lean, lines 38–55; ConstantTensors.lean, lines 18–23) | none |
| 4.3 route, step 1 | A = ℚ̄, K = ℚ, v₀ = 2 | every point of Ω has u(2) = 2^(−t) < 1; P₀ has u(2) = 1 | Ω as defined is not closed; P₀ lies in its closure only | R01 |
| 4.3 route, step 1 | T over A with an entry outside i(K) | the product formula at i has no instance at T | needs a number field containing the entries | C03 |
| 5.1 transitivity | sizes in step 2 | denominators of A_i ≤ 2^(\|J\|Cn); 2^(εn/2)·d_Y^n·2^(\|J\|Cn)·2^(−c′n) ≤ 2^((ε/2 − c − 2)n) ≤ 2^(−(c+1)n) for ε ≤ 2; 2^(εn/2)·2^(εn/2) terms; heights (C + C′ + log₂ d_Y)n; ((c + 1)n − 1) ≥ cn | holds | none |
| 5.1, step 4 | k < θn: z·u·m^k − z; Y = 0 | lies in z·2^N·ℤ ⊆ 2^(N − kb)·ℤ = 2^(cn)·ℤ; no nonzero entry to fix, X = 0 | holds; the case Y = 0 is not written | C04 |
| 5.2 Checks | cut A = {1, 2} on four parties; I₂ against ⟨1⟩ | d(1, 3) = 1, d(1, 2) = 0; ranks 2 and 1 | hold | none |
| 5.3 Checks | unit square; cut A = {1, 2} | 2.828 > 2; sums 2, 0, 2 | hold | none |
| 5.4 Check, sum constant | d(a, b) = 1, d(a, c) = 2, d(b, c) = 2 | 3, 3, 4 | holds | none |
| 6.2 | hypotheses against `Family`, `Constraint`, `MetricResults` (WireGeometry/Defs.lean, lines 75–119); E in `extend` (WireGeometry/Kirsz.lean, lines 29–31, 162–165); ℝ¹ Check | closed, pull-back, positive multiples, insertion, laws; strict violation in `NonTree`; any finite-dimensional real inner product space; 1 ≤ 1·2, 1/2 + 1/2 ≥ 1 | agree | none |
| 6.1 crossing inequality | ℓ¹ and Euclid on the unit square, t = 1, u = 2, δ = 0 | 6 against 3 + √5 = 5.236; 4.243 against 5.236 | the formula is that of `WireLaws` (Defs.lean, lines 59–71) | none |
| 7.1 grid routing | R = 1, …, 6; line lengths | unknowns 3, 11, 23, 39, 59, 83; equations 3, 12, 27, 48, 75, 108; R² + R² + R(R+1)/2 + R(R−1)/2 = 3R² | counts right; statement is `Amplifier`, `IsRoute`, `Confusable` (Robust/AmplifierSpec.lean, lines 65–117); ranks not recomputed | question |
| 7.2 Checks | Y = ⟨1⟩; identity, u = v = 1, q = 2, ℓ = 1, n = 2 and 1 | every element of 2^(vn)·ℤ is 0 or ≥ 2; (8 − 0.3607)/4 = 1.910 against 1; (2 − 0.7213)/2 = 0.639 against 1 | hold | none |
| 8.1 failure of the rule | quantifiers; nearness | negation of "∀ A, D ∃ C ∀ large w"; \|1 − 2z\| ≥ 1 > 1/2 | statement right; `noCrossing` (Price/TensorHeight.lean, lines 41–48) leaves no hypothesis open | none |
| 8.1 slab | one vertex with ports 0 and 1 paired; two components; one vertex with four stubs | port-0 dart not a stub; not connected; a slab | the repaired sentence excludes the first two, as `Panel` does | none |
| 8.1 scales, compression | `Scale` (Diagonal/Scale.lean, lines 39–54), `Near`, `err` (Diagonal/Near.lean, lines 23–26), `Compression`, `HasCompression` (GrammarSpec.lean, lines 83–123) | T^f < 2^T = B(1); \|u − u′ − 2z\| ≤ ε; err(m) = 2^(−m); bounds B(1), 1, D, 2^(B(t+100)), 2^(B(1)), N·B(z), j ≤ 0 | agree | none |
| 8.1 patch rule | `Piece`, `Bounds`, `CanExpand`, `PatchRule` (Diagonal/PatchSpec.lean, lines 35–82) | 3s vertices, 2^(2w) pieces, −Lw ≤ e ≤ (H + M)w, widths 1000(K + 1)w and 1000w, L, H > 2M | agree; "disk" is `Map.Disk`, undefined in the README | C01 |
| 8.2 step 3 | p = 1, \|H\| = 1; p = 0; cost 2, δ = 3 | \|1 − 2g\| ≥ 1 > 1/2 for g ∈ ℤ[i]; 1 = 2⁰·1 + 0; 0 ≤ (2 − 3)·1 fails | δ ≤ cost needs p ≥ 1, which the route has | none |
| 8.3(b) | θ = 1.5·10⁻⁶, g = d = 1; a = 0 | 3·10⁻⁶ + 400·0.00122474 = 0.48990 ≤ 0.5; polynomial t^n·const | agrees with `exists_sep`, `Atom` (Dual/Spec.lean, lines 41–44, 77–91); the upper price of 0 is not defined | N01 |
| 8.4(d) Check | rectangle 3 by 4 | 10, 8, 6; V₁ = 7; 8n + 7n/8 = 8.875n ≤ 9n; 22·18 = 396 < 400 | holds | none |
| 9.0 definitions | `Profile` (Flat/Profile.lean, lines 37–50), `Good`, `Tight` (lines 470–473), `Conic` (PeriodRelations/Score/Sectors.lean, lines 217–221), `Outline`, `Device`, `Good`, `Square`, `Amplification` (Schanuel/Cube/Basic.lean, lines 27–108), `Height`, `DyadicNormBound` (Schanuel/ThermalPrice/Height.lean, lines 26–42) | the four clauses of a good device, with the same bounds J(β + H − 1), J(β + 1), Σe_i ≤ NJ, C·J·w_p(f(B)); x integral above 2 iff d·x integral for an odd d (the norm of the denominator ideal) | agree; the README's profiles need only binary products, so ρ(1) = 1 is derived in step 2 from tightness, correctly | none |
| 9.0(a), step 2 | conic inequality with b = 0, at a and at 1/a; T = 0 with a = 0 | F(ax) ≤ a·F(x) and F(x) ≤ (1/a)·F(ax); 0·(−∞) | homogeneity follows; the case T = 0 is a junk value | N02 |
| 9.0(a) | overhead of a tight profile on three corners of the unit square | (1 + 1 + √2)/2 = 1.7071 | the identity overhead = V₁ for tight profiles is `Profile.Tight.overhead` (Flat/Upgrade.lean), stated for every tight profile | none |
| 9.1 | K = ℚ, T = x at one point; the hypothesis i ∈ K | log₂\|N(x)\| ≤ Σ a_σ and ≥ −b·[K:ℚ], so Σ(a_σ + b) ≥ 0; `of_estimates` discards the hypothesis (Schanuel/TensorHeight/Existence.lean, lines 23–27) | holds for every number field in ℂ | none |
| 9.2(a), step 2 | a_τ = −α, b = 0, δ = γ; E″ = σ(T)^⊗n, k = 0 | Σ(a_τ + b) = −α·[K:ℚ] < 0; H(0) = −∞; 2⁰ ≤ 2⁰ | the failure of the obstruction "for every n ≥ 0" (ArithmeticTensorPrices 11.1) gives both conditions of 9.1 | none |
| 9.3 | unit square | V₁ = 2, d_Φ = d/2, √2 = 1.414 > 1 | follows from 9.1, 2.4(b) and ArithmeticTensorPrices 9.3(b)–(d) | none |

## Verified sound

- Sampled targets, each opened at its locator: 1.3, 2.2, 2.4, 3.2, 3.3, 4.3, 5.1, 5.2, 6.2, 7.1, 8.1, 8.3, 9.0, 9.1, 9.3. 15 of 15 statements agree with the modules they cite. The divergences are in routes and commentary: R01 and C03 (4.3), C02 and C04 (5.1), C01 (8.1).
- Passages the repairs changed, read against the library and the suppliers: the slab and patch sentences of 8.1, step 3 of 8.2, the trajectory paragraph of 5.2, step 4 of 2.4, the second Check of 3.3, the second Check of 2.2 and the second Check of 7.2. 7 of 7 correct.
- Sections the earlier round had not recomputed (2.3, 3.1, 3.2, 4.2, 4.3, 8.4, 9.0): statements and Checks recomputed now (rows above; for 4.2 the monomial Check, P(X^d·U) = P(U) − d·w in nats). The routes of 4.2, of 8.4(b)–(d) and of steps 3–8 of 9.0 were read at the level of the theorems they name.
- Other locators: ATG Theorem 8.1 (p. 27; ATG line 1312), ATG Lemma 5.2 (p. 12; ATG line 587), FritzVS2 Theorem 2.4 (p. 10; FritzVS2 line 385, numbered there as 2.4, Theorem (I.7.15)), read at their places; ACT and OAI26 locators as verified in the previous round. No locator is flagged unverified by the author.
- The Summary's five bullets were set beside 1.1–1.2, 2.1–2.4, 5.1–5.3, 6.1–6.2, 8.1, 8.4 and 9.1–9.3: each is a statement the layers make, with the same hypotheses.
- Neither design file has a machine path, a gap, a pull-request number, TeX delimiters or a line number of a source.
- Downstream use: 9.2(b), one geometric price over a number field with all predicates, 8 clauses: number field → Mathlib; geometric price → ArithmeticTensorPrices 8.5; obstruction at natural rates → Conventions with ArithmeticTensorPrices 11.1, from 9.2(a); height inequality → ArithmeticTensorPrices 11.1, from 2.1; bounds by UP_K and UP_ℂ → SpectralPointsOfPlacedTensors 6.1, from the API of 2.2; product formula at the identity → ArithmeticTensorPrices 12.1, from 2.2; placewise choice → 3.1; residue recovery → 3.3. Existence → 9.1 → 9.0 → 8.4 → 8.3 → 8.2 → 8.1.
- Downstream use: 8.1, failure of the two-error crossing rule, 4 clauses: X_w → SpectralPointsOfPlacedTensors 9.1; (Aw)-closeness → ArithmeticTensorPrices 3.1; terms of height C and load → ArithmeticTensorPrices 5.1; the proof → inputs (a)–(e), stated with locators, whose notion of a disk is C01.
- Downstream use: 9.3(b), a Euclidean price system over every field of characteristic 0, 4 clauses: price system → SpectralPointsOfPlacedTensors 5.1; wire pseudometric and shared-bit price → SpectralPointsOfPlacedTensors 4.1, 8.1; passage from a geometric price → ArithmeticTensorPrices 9.3(b)–(c); change of field → 2.4(b).
- This is a design: there is no Lean file, and this lane does not elaborate; the one-tactic probe and the `#check` comparison do not apply.

Source independence: 12 passages compared with 2 sources (OAI26lib docstrings beside the README's residue price, one-sided prices and recovery, the mean formula, slabs and panels, compression, the patch rule, wire laws and families, amplifiers, the multiplicity statement, profiles and devices; ATG Lemma 5.2 and its proof beside 5.1), none shared; ACT, OAI26 and FritzVS2 are cited by number only; largest share OAI26lib, 33 of 40 locators; contents compared with the folder tree of OAI26lib and the order of its assembly module: independent (the library assembles the diagonal, tropical, wire-geometry and robust folders and then the Schanuel and arithmetic ones; the README puts the arithmetic implications in Layers 1–4, which need nothing from Layers 5–8, and the order of Layers 5–9 is forced by the needs lines of 8.2, 8.3, 8.4 and 9.0).

Research link: Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum of tensors; Layers 6–9 state results announced in the unrefereed OpenAI manuscripts of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ATG Lemma 5.2; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and on those texts as read.

## Not verifiable

- The proofs of the inputs (a)–(e) of 8.1 (the modules HostSimulate, PatchFinish, GrammarStep, PhaseBOutput, the Disk and Separator modules): not read. The inputs are checked as statements, against the modules that state them, and the assembly was read.
- The proof of `Profile.Tight.overhead` and of the theorems behind steps 3–8 of 9.0, 8.4(b)–(d), 4.2 and steps 2 and 4 of 4.3: the statements were read, the proofs were not.
- The ranks in the first Check of 7.1: the system is not written out in the README.
- Printed page numbers of ACT and OAI26 were taken from the previous round's reading together with the manifest's notes.

## Source issues

- none

## For the human reviewers

- Scope: every result rests on OAI26lib (machine-written, unrefereed Lean) and on OpenAI manuscripts of November and December 2026 (ATG, ACT, OAI26); FritzVS2 is a lead for 5.2 only. No refereed source states a headline.
- Scope: 8.1 rests on five library theorems with constants such as `10^5000`, whose proofs lie in modules of Transcendence/Tensor/Diagonal that no review has read.
- Licence: the manifest records OAI26lib as Apache-2.0 on the authors' repository; the definitions of 5.2, 8.1, 8.4 and 9.0 follow its structures field by field.
- Not tested: OAI26lib has the largest share of the locators; wording and arrangement were compared with the modules read, not with the proving modules of 8.1.
- Supplier status: ArithmeticTensorPrices is an open roadmap pull request outside the merge order; this Part II cannot be ported before it is placed there.
- Ownership: ArithmeticTensorPrices (Scope) says tree decompositions and point counts of adelic balls are "treated in ArithmeticTensorPricesPartII"; this README declines both and lists them as owned by no roadmap. That sentence of the base will need to follow.
- Ownership: SpectralPointsOfPlacedTensors says an extension stating the wire laws and the tensor-free metric theorem "is a Part II of this roadmap"; this README owns them in Layer 6.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d2862e098d80ffbe8cf70fe6e3450dc248324a93", "job": "REV-DESIGN-ArithmeticTensorPricesPartII~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
