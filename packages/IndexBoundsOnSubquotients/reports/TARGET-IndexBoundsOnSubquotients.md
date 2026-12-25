# Report: TARGET-IndexBoundsOnSubquotients (board issue #45354)

**Verdict: `design`, name IndexBoundsOnSubquotients, base none.** This is Part I of a new
three-part roadmap. It is not a duplicate, not a Part II of any roadmap, and nothing merges.
`target.md` binds the design to C1–C9, G1–G3 and the addition A1.

## What I read

- **The filing.** I read the whole of `filed.md` (§§1–15 and the form's other fields) and the
  issue text of #45354, which is the same text.
- **The sibling filings, from their board issues:**
  - #45355 (Part II) cites Part I §§2 (with (d)), 4(a), 5(b)–(d), 10(a), (c), (d), 11(a), (b), (d),
    (f), 13 (the factors half and coin) and 14(a).
  - #45356 (Part III) says "Nothing is taken from Part I directly" and builds on Part II.
  - Neither filing names `Pas/Mahler/{Band, Newton, Truncate}.lean`.
- **The formal library.** I read the eleven restated files and the three unrestated
  `Pas/Mahler/{Band, Newton, Truncate}.lean` at commit 25d68c0, each through the sources service
  into a scratch manifest. The package manifest keeps the one key OAI26lib, keyed by
  `Mahler/Compression.lean`.
- **M2** (OAI26TSF) from p. 492 to p. 503, which covers §19.

## Searches and findings

**Board (open targets and designs).**
- I searched every `packages/*/filed.md` and `target.md` for the library paths: `RankCircuits/Pas`,
  `Pas/Mahler`, `Pas/Axis`, `Mahler/Core`, `Axis/Port` and `Cabin.lean`.
  - The only hits outside this folder are in RestrictionSpacesOfStationsPartIV (filed and target).
    They name `RR/Dock/Cabin.lean`, a different file whose "cabins" are lattice options and power
    lattices (that target's T16).
- I searched the same files for objects: "Cartesian factor", "twist defect", "port defect",
  "Pascal matri", "interpolation matri", "IndexBoundsOnSubquotients", "Mahler coefficient",
  "IsMahler", "Newton expansion", "Gregory", "lcm(1, …", "lcmUpto", "forward difference",
  "fwdDiff", "block-diagonal" and "Kronecker product".
  - Only unrelated uses were found: SamplingFromExpandingNets (block-diagonalising a convolution),
    RankGapsOnThickCrossesPartII (a Kronecker product word), RestrictionToSynchronizedIntervalsPartIII
    (a block-diagonal map), and RankTestsAndBlockApproximation, RealisationOfMatrixRankFunctionals
    and SpectralPointsOfPlacedTensors (ranks of Kronecker and block sums, block-diagonal
    additivity, Kronecker products of tensors).
  - None has finite differences on ℤ, binomial matrices, get/put factors or inflation along a
    factor.
- The two sibling folders `IndexBoundsOnSubquotientsPartII` and `…PartIII` exist and are empty.
  `board-packages-index.txt` lists no package under review.

**Main and open roadmap pull requests** (`roadmaps grep`, `-i`, `--limit 100000`, no `-E`).

| Pattern | Result |
| --- | --- |
| `IndexBoundsOnSubquotients`, `twist defect`, `Cartesian factor`, `port defect`, `difference order`, `Newton interpolation` or `Newton series` (one alternation) | no match anywhere |
| `Pascal matrix` | NonintersectingPathsAndLGV 2.1 (total nonnegativity), TotalNonnegativity… (symmetric Pascal), ZagierConjecture… (a Gale-dual example): other statements |
| `lcmUpto` | EffectiveCounts…PartII/III and ExplicitMultiplicativeFunctions use `Nat.lcmUpto`: no binomial divisibility statement |
| `fwdDiff` | ClassicalArithmeticCompletion 3.38, SymbolicMethodAndCombinatorialClasses 1.2/2.3, FiniteOperatorCalculus (#4385, umbral calculus on polynomials), EulerAndNorlund, HankelForms, Hypergeometric…, PositiveOperators…, SpecialFunctions…, Stirling…, SymmetricHyperbolicSystems (`TauCeti.fwdDiff_iter_smul`), ExponentialSums…PartII: none states the calculus for f : ℤ → A |
| `lens(es)?` | only lens spaces (GeometricTopology) |
| `interpolation matri` | DiophantineApproximation…, ParametricApproximation…, ScatteredDataKernelInterpolation: other matrices |
| `shift matri` | cyclic and clock/shift matrices (ColemanPowerSeries, TemperleyLieb…, GaugeQuilt…) |
| `Mahler` followed by coefficient, expansion or series (one alternation) | p-adic Mahler expansions on ℤ_p (PadicFunctionalAnalysis, PadicMeasures…, ArithmeticDynamics, LocallyAnalytic…, DirichletPadicLFunctions) |
| `binomial inversion` | SymbolicMethodAndCombinatorialClasses 1.2 (on main and in #6810, #8013, #8371); AssociationSchemes (subsets) |
| `periodic` within 40 characters of torsion or killed by (one alternation) | unrelated (preperiodic points, ProbabilisticAndMetricNumberTheory) |
| inflate or inflation, followed by of or along (one alternation) | inflation in group cohomology only |

- `roadmaps show NilmanifoldsAndNilsequences` resolves to open pull request #3270. It is not in
  `merge-order/ORDER.txt`, so it can be no supplier (C4).
- ClassicalArithmeticCompletion and SymbolicMethodAndCombinatorialClasses are on main. I read
  ClassicalArithmeticCompletion 3.38 (the Gregory–Newton expansion of a polynomial over a field of
  characteristic 0) and SymbolicMethodAndCombinatorialClasses 1.2 (binomial inversion for
  sequences in an additive commutative group) and 2.3 (polynomial sequences on ℕ over a field of
  characteristic 0). Layer 3 of ClassicalArithmeticCompletion ends at 3.67 on main, and the README
  uses lettered ids (11 of them, such as 1.18a).
- PolynomialInterpolationAndBestApproximation (main) is real approximation theory, and
  FiniteOperatorCalculus (#4385) is umbral calculus. Neither owns anything here.

**Framework suppliers of §14** (board designs).
- HyperfiniteLengthCategories' filing has §4(c) (internal types, αˢ), §5 (transfer, ★), §6(a) (→ᵢ,
  ×ᵢ), §6(c) (internal finiteness, |A|ₕ, [n]) and §7(d) (index data), all as this filing cites them.
  Its design numbers them §§2.4, 2.5, 3.6 and 3.7.
- HyperfiniteLengthCategoriesPartII §14(f) is internal bijections and permutations.
- RestrictionToSynchronizedIntervalsPartII §1(b) is HMatrix(I, J, R) = ★Matrix; its brief maps
  Layer 1 to §§1–5, so this is §1.1(b).
- None of the three is in the merge order or has a README on main.

**Mathlib at the pin.** Every declaration the filing names exists:
- `fwdDiff` and its lemmas in `Algebra/Group/ForwardDiff.lean`, including
  `fwdDiff_iter_eq_sum_shift`, `shift_eq_sum_fwdDiff_iter` and `fwdDiff_iter_comp_add`;
- `Ring.choose_neg` (`RingTheory/Binomial.lean`);
- `Nat.lcmUpto`, `Nat.lcmUpto_pos` and `Nat.factorization_lcmUpto` (`NumberTheory/Chebyshev.lean`,
  namespace `Nat`);
- `Chebyshev.choose_dvd_lcmUpto` (same file, namespace `Chebyshev`);
- `Nat.Prime.dvd_choose_self` (`Data/Nat/Choose/Dvd.lean`);
- `Fintype.equivOfCardEq`, `Matrix.ext_of_mulVec_single` and `Nat.factorization_choose_le_log`.

What is absent:
- No declaration whose name contains "pascal".
- No predicate for difference order on functions ℤ → A.
- No Newton expansion at negative integers: the Newton formulas are at y + n•h with n ∈ ℕ.
- No lens or get/put structure (searched `structure Lens`, `get_put`, `put_get`).
- In no file that uses `fwdDiff` does periodicity appear.

Found for the brief: `Nat.Prime.dvd_choose_pow` (`Data/Nat/Multiplicity.lean`, for G3),
`Matrix.blockDiagonalRingHom` (any `NonAssocSemiring`), `Matrix.submatrix_mul_equiv` and
`Matrix.mul_kronecker_mul` (commutative semiring only).

**Tau Ceti at the pin.**
- `TauCeti.fwdDiff_iter_smul` (`Algebra/Group/ForwardDiff.lean`) is the discrete Leibniz rule for a
  ring acting on a module, with no commutativity.
- `TauCeti/NumberTheory/LcmUpto.lean` has `lcmUpto_zero`, `dvd_lcmUpto_iff`,
  `lcmUpto_add_dvd_mul_choose` and `lcmUpto_le_four_pow`.
- The p-adic Mahler bases (`NumberTheory/Padics/MahlerBasis/*`) are on ℤ_p.
- `Data/Int/PascalRecurrence.lean` holds uniqueness for a recurrence on ℤ³.
- There is no lens, no Pascal matrix and no periodic-difference statement (same searches).
- `Matrix.kroneckerPi` exists (cited by RankTestsAndBlockApproximation). It is not needed here.

## The addition A1, clause by clause

The filed §1 asks ClassicalArithmeticCompletion for a section after 3.38. Checked against the
above:
- **P_m·D_m = D_m·P_m = 1** is SymbolicMethodAndCombinatorialClasses 1.2 applied to the unit
  sequences a = δ_j (which gives D·P = 1 column by column) and b = δ_j (which gives P·D = 1). Both
  matrices are lower triangular, so truncation to size m commutes with the products. **Cited, not
  added.**
- **Products in a ring and scalar products in (a′)** follow from `TauCeti.fwdDiff_iter_smul` with
  N = m + n − 1: every term has i ≥ m or j ≥ n. **Cited.**
- **The general biadditive π** reduces to that rule. Use the ring End_ℤ(B × C) acting on B × C,
  F(x)(b, c) = (0, π(f(x), b)) and G(x) = (g(x), 0); then F is an additive image of f and
  π(f, g) is the C-component of F·G. It is not stated anywhere, so it is **added**, with this
  route offered.
- **The finite formulas of (b)** are Mathlib's two Newton formulas. **Cited.**
- **The rest of (a) and (b), the rest of (c), and (d)** are stated nowhere. **Added.**
- **G3** (period p^k) goes with (d).

## Checks of the filing against the library (OAI26lib, commit 25d68c0)

- **File lines.** The extraction of each `.lean` file has a 4-line header, so file line L is
  extraction line L + 4. I checked every filed `file:line` locator; all match. Examples:
  - `Mahler/Compression.lean`: `twistDefect` at file line 10 (OAI26lib line 14),
    `Compression.span` at 45 (line 49), `defect_low` at 67 (line 71), `defect_high` at 123
    (line 127), `twistDefect_compression` at 140, inside the filed 137–156 (line 144).
  - `Mahler/Core.lean`: `IsMahler` at 15, `bi` at 124, `mul` at 154, `cast` at 162, `eq_zero` at
    106, `ext` at 118, `isMahler_periodic` at 231.
  - `Mahler/Matrix.lean`: `binM` at 14, `shiftM` at 30, `shiftM_add` at 138, `isMahler_shiftM` at
    153.
  - `Mahler/Twin.lean`: `graphM_factor` at 73.
  - `Mahler/Bounds.lean`: `denom` at 14, `choose_dvd_denom` at 36, `abs_interpM_le` at 115.
  - `Axis/Port.lean`: `Port` at 8, `Orth` at 25, `exists_port` at 230.
  - `Axis/Matrix.lean`: `vary` at 22, `infHom` at 108, `Orth.intertwine` at 145.
  - `Axis/Interpolate.lean`: `Orth.interpolate` at 47.
  - `Axis/Compress.lean`: `half` at 29, `portDefect` at 46, `portDefect_compression` at 69.
  - `Pas/Axis.lean`: `HP` at 11, and the unnamed example at 56.
  - `Pas/Cabin.lean`: `Cabin` at 9, `wing` at 34, `hcard_Cabin` at 106.
- **Statements.**
  - `twistDefect_compression` is ∃ B, ∀ t, ∃ A, ∀ {R : Type u} [Ring R] {L M}, with three
    hypotheses: degree below m + 1 for L and for M, and M x * L x = 1. Its conclusion is
    `denom (2*m) • twistDefect (2*m) L M t = icast R A * twistDefect m L M m * icast R B`. This is
    the filed §9 exactly.
  - `portDefect_compression` has ∃ A B after x and t, with `[Fintype S] [DecidableEq S]`. This is
    the filed §13(b); its proof takes B = `x.infM (Cᵀ*B)`, which does not depend on t, so G1 is
    its route unchanged.
  - The other sections agree clause by clause. One exception: §6's vanishing at t = 0 has no
    declaration, as the filing says.
- **No `sorry` or axiom** in any of the eleven files. The one hit, in the unrestated `Newton.lean`,
  is the English word "admit" in a docstring.
- **Choice.** The one choice of a datum in a definition is `Air.wing` (`Cabin.lean` file line 35,
  `Classical.choice (Port.exists_port …)`), which gives G2. `vary` opens `Classical` only to decide
  the fibre test. The other hits (`choose … using` in `span`, `Classical.ofNonempty` in `surject`,
  `Classical.choice` in `card_dvd`) are inside proofs.

## Checks of §15 against M2 (OAI26TSF)

Printed pages equal page positions: running heads "493", "494", "495", "496" and "500" were read
at OAI26TSF lines 24644, 24685, 24738, 24789 and 25000.
- **(a)** Definition 19.2 "Binomial interpolation matrices" (OAI26TSF line 24690, p. 494) uses a
  unit θ with conjugates of absolute value at most e. Its matrices G_σ(i, j) = (σ⁻¹θ)^i·C(i, j)
  come in blocks G_0, …, G_r of J rows. G_0 is inverted by removing the row factors and applying
  the inverse Pascal matrix. This agrees.
- **(b)** Lemma 19.6 "Local coefficients and inertia" (line 24994, p. 499). This agrees.
- **(c)** No occurrence of lcm, compression, denominator, twist, Cartesian, inflation or Kronecker
  in §19 (lines 24636–25146, pp. 492–503). This agrees.
- **(d)** (19.8) (line 24811, p. 496) is binomial inversion with the factors (1 + η_σ)^i. This
  agrees.
- **(e)** Definition 19.3 (line 24707), (19.1)–(19.4) and Theorem 19.4 "Simultaneous index bound"
  (line 24726) are on p. 494. Definition 19.5 (line 24744), (19.5), §19.3, (19.6) and (19.7) are on
  p. 495. This agrees.

The filing's `build/main.tex l.41542–42172` is not used as a locator (C2).

## Mathematical checks

**By hand.** I checked these filed checks:
- §1: f(x) = x mod 2 in ℤ/2 has Δ²f = 0 and Δf ≠ 0.
- §2: S_2(t) has rows (1 − t, t) and (−t, 1 + t), and S_2(1)² = S_2(2) = ((−1, 2), (−2, 3)).
- §4: C(−1, 2) = 1 divides 6, and C(−2, 2) = 3 divides 12.
- §5: m = 1, s = 0, x = −1.
- §7: the m = 1 example, with S₀, Ω, T and S, gives 2·1.

I also checked these routes:
- §§5(a)–(d) (the chain C(n, j)e^(−js) ≤ (1 + e^(−s))^n, n ≤ 2m·e^s, and m ≤ e^m);
- §4(b) (n = −x + j − 1);
- §8(a)–(d), with the degree counts (m + 1) + m − 1 = 2m and the vanishing of g at the second
  half;
- §12's count (d + 1) + (m − d) − 1 = m;
- §13's bookkeeping (C·V_half(D)·Cᵀ is D(false) = T_m(L, M; m) on the first half);
- §14(b)'s cardinality.

**By computation.** Both scripts are my own, in the job's scratch `bin/`, and read no source.
- `check_compression.py` builds Low_m, g, High_m, S₀, Ω, T, S and Scat_t from their definitions.
  It verifies the span lemma Low·S + High·T = den(2m)·1 with T integral, T_(2m)(t)·Low = 0, and
  den(2m)·T_(2m)(t) = Scat_t·T_m(m)·T.
  - Over ℚ[ε]/(ε²) with L = 1 + ε(2x + 3) and M = 1 − ε(2x + 3), for m = 0, …, 4 and
    t ∈ {−3, 0, 2, 7}, as the filing claims, it passes.
  - Over 3 × 3 rational matrices with L(x) = 1 + N₁ + xN₂ (N₁N₂ ≠ N₂N₁, L(0)L(1) ≠ L(1)L(0)) and
    M = L⁻¹ of degree below 3, for m = 2, 3 and the same t, the identity also holds.
- `check_periodic.py` checks G3 on 30 random p^k-periodic functions into ℤ/p^e for each of
  p ∈ {2, 3, 5}, k ∈ {1, 2}, e ∈ {1, 2, 3} (with p^(ke) ≤ 200) at x ∈ [−5, 5].
  - Negative control: the indicator of 4ℤ in ℤ/4 has Δ⁴f(0) = 2 and Δ⁸f = 0.

## Why this verdict

- **Not a duplicate.** No roadmap, open pull request, board filing or library declaration states
  the compression of twist defects (§9), its inflation along a factor (§13), Cartesian factors and
  block-diagonal families along them (§§10–12), or the calculus for functions ℤ → A of degree below
  m with its matrix forms (§§1–5). The neighbours (ClassicalArithmeticCompletion 3.38,
  SymbolicMethodAndCombinatorialClasses 1.2 and 2.3, Tau Ceti's Leibniz rule) are cited.
- **Not a Part II.** It continues no existing roadmap. It opens a three-part roadmap whose other
  parts are their own targets.
- **No merge.** Parts II and III are other statements that build on this part. Every other open
  target and design is about other objects.

## Generality

- **G1.** §13 holds with B independent of the shift, the form of §9 carried along x.
- **G2.** The wing is stated for every internal factor of [n·n] onto [m]. This is more general than
  the library, and it is required because the gate refuses choice in definitions.
- **G3.** Periodic torsion holds with any prime-power period.
- Everything else is already at full generality: any ring, noncommutative, with one-sided M·L = 1;
  any abelian group; any finite index type.

## Not done, and why

- No `needs-references.toml`: every source was read legally (author-page, certified).
- No Lean was run. A TARGET job writes no Lean.

## Suspicious text

None. No passage in the filing, the sibling issues or the fetched files asked for an action.
