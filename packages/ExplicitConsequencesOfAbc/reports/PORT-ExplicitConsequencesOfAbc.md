# PORT-ExplicitConsequencesOfAbc

- **Branch:** `roadmap/explicit-consequences-of-abc`, created from `1938799`. That commit already holds the supplier addition, EllipticCurvePeriodsAndModularParametrizations §1.7, applied by the worker.
- **Head commit:** `7562b7cd21e0a546e62f038bb481d0ab98dfaf1c`, message `ExplicitConsequencesOfAbc: roadmap (README, Suggested.lean, metadata)`.
- **Files:** `TauCetiRoadmap/ExplicitConsequencesOfAbc/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder was edited by the port.

## Build

`lake build TauCetiRoadmap.ExplicitConsequencesOfAbc.Suggested`:

    Build completed successfully (12524 jobs).

There are 4 warnings, all `declaration uses 'sorry'`, at lines 122, 139, 162 and 174. These are the four headline theorems. There are no other warnings and no errors.

## Gate

    gate ExplicitConsequencesOfAbc: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

The first run, before the commit, failed only on `dirty=1`, because the new folder was untracked. The run after the commit is the line above.

## Dependency check

    depcheck: 40 roadmaps, 134 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

## Draft pull request body

Adds the roadmap **ExplicitConsequencesOfAbc**. It states abc-type inequalities with explicit constants as named predicates:
- Q(ε, K) over ℚ;
- S(d, ε, C) and N(d, ε, A) over number fields of a fixed degree d;
- P(C) for radicals of values of separable integer polynomials.

It then proves what each predicate gives for elliptic curves, with every constant computed. No statement asserts an abc inequality; each conditional theorem turns the constant in its hypothesis into an explicit constant in its conclusion:
- over number fields, the slope 6 + 1/(m+1) for δ(W), h(j) and δ(W) + h_∞(j) in terms of the tame conductor and the root discriminant;
- the slope 1/2 + 1/(m+1) for the Faltings height;
- over ℚ, the modified Szpiro inequality with the algorithmic conductor, and a bound for the Tamagawa product.

The unconditional inputs are:
- a local theory of Weierstrass equations over every discrete valuation ring whose fraction field has 6 ≠ 0, residue characteristics 2 and 3 included;
- the lower bound max(|c₄|³, |c₆|²)^(−1/6) for the covolume of the period lattice;
- over ℚ, the sandwich T(W) ∣ N(W) ∣ 1728·T(W) between the tame and the algorithmic conductor.

The roadmap makes explicit the qualitative implication "abc ⇒ modified Szpiro" that EllipticCurves Layer 8 states. It adds one section to EllipticCurvePeriodsAndModularParametrizations: §1.7, the covolume of the period lattice as an area integral, which the covolume bound uses.

## Dependencies that are still pull requests

- **TameSzpiro** (an open pull request that adds a new roadmap folder, by another author). §1.2 is cited in 9.1 and 9.2 for the exponent exactly 2 at additive primes p ≥ 5. It is not in `ORDER.txt`, and the dependency check reports no problem with it.
- **TruncatedCountingAndTheAbcConjecture** (open, new folder) is named in "Scope and ownership" only, as a neighbour (§§2.1, 2.3). It is not a supplier and not a dependency.

Every other supplier is on main: EllipticCurves, EllipticCurvePeriodsAndModularParametrizations (with the §1.7 addition at the base of this branch), ArakelovGeometryAndAbelianHeights, NeronModelsAndSemistableAbelianVarieties, AnalyticNumberTheoryPartI and DiophantineApproximationAndTranscendence.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the required form:
- It states the four headline theorems that can be stated at the pins: 6.2, 7.1, 9.2 and 10.1(a).
- It has the nine definitions they need: 1.1, 1.3, 2.2, 2.3, 4.1, 5.1 (three) and 8.1. Each has a real body, and each is used by a stated theorem.
- It has no padding, no sorry'd data and no `set_option`.
- Its docstring names the headline theorems that cannot be stated (7.2, 7.3, 10.1(b): there is no Faltings height at the pins).

The only change is the docstring of `tameDivisor_dvd_conductor_and_conductor_dvd_mul` (review remark C01, below).

**Imports.** Appending `#min_imports` reported the imports as minimal. It suggested only dropping `Mathlib.RingTheory.Radical.Basic`, which another import already provides, so the header was left as it is.

**`#check @` pass.** I appended `#check @name` for all 13 declarations to the file and built it once, then restored the file and confirmed it with `git diff`. Each elaborated type matches its README statement:
- `AbcBoundOfDegree` and `szpiro_of_abcBoundOfDegree` share the universe of the fields;
- 6.2 keeps `0 ≤ C`, `finrank ℚ F = d` and `[W.IsElliptic]`;
- 9.2 keeps `IsGlobalMinimal ℤ E` and `W₀.baseChange ℚ = E`;
- 10.1(a) keeps `0 < ε`, `ε < 1/5` and `1 ≤ K`.

No binder was lost and no type changed.

## Supplier replacements and duplication removals

- **9.2: the exponent at good and multiplicative primes, and the lower bound 2 at additive ones.** These are Tau Ceti `WeierstrassCurve.IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff` and `…sq_dvd_absNorm_algorithmicConductor_iff`, read through `WeierstrassCurve.pow_dvd_absNorm_algorithmicConductor_iff` (TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Conductor.lean, lines 266, 283, 293). 9.2 now cites them as inputs, and its target is the upper bound f_p ≤ 2 + ord_p 1728. The *Needs:* line gained the three names. The Tau Ceti line of "Stated elsewhere and used here" records them.
- **5.1(b): "the algorithmic conductor divides the minimal discriminant ideal".** This is Tau Ceti `WeierstrassCurve.algorithmicConductor_dvd_minimalDiscriminantIdeal` (Conductor.lean line 167). It is now cited in the statement, not claimed.
- **10.3, against AnalyticNumberTheoryPartI §3.1.** §3.1 bounds d(n) ≤ max(1, (ε log 2)⁻¹)^B·n^ε for B ≥ e^(1/ε). 10.3 is kept as a variant, with one new Scope bullet saying how it differs. Neither constant dominates: at k = 1 they are 3.0028 against 4, at k = 2 about 4804.4 against 256 (computed).
- **Searched and not duplicated.** I searched by object in the pinned Mathlib and Tau Ceti, on main, and at the open heads (`roadmaps grep`):
  - Tau Ceti `AbcConjecture`, `AbcConjectureWithExponent` and `abcConjecture_iff_nat` are qualitative. `AbcBound` fixes the constant, as the README says.
  - `TauCeti.AbcConjecture.algorithmicModifiedSzpiroConjecture` is qualitative; 8.3 and 10.1 make it explicit.
  - There is no Faltings height of an elliptic curve at the pins.
  - There is no covolume lower bound; the only period-lattice covolume results are scaling and conjugation.
  - There is no archimedean part of the height, no element radical of a number field, and no n^ε divisor bound.
  - Mathlib's `WeierstrassCurve.Affine.Point.naiveHeight` is another object, as "Names" says.
  - The "tame conductor" hits in open pull requests (AutomorphicCongruences, SerreWeightAndLevelOptimisation and others) are the Galois-representation notion, which "Neighbouring vocabulary" already separates.
  - ErdosProgressionPowers consumes EllipticCurves Layer 8's conductor comparison and owns nothing here.
- **Removed planned names.** These are not duplications: the names exist nowhere (not on main, not open, not on the board).
  - "planned under the name EffectiveRothRidoutAndSubspaceTheorems" is deleted from the binary-forms bullet.
  - "planned under the name EffectiveAbcInequalities" is deleted in two places. The Scope bullet now reads "no statement here asserts Q, Q±, S, N or P".
  - The Downstream consumers bullets on future proofs are merged into one bullet saying what a proof of Q or of S/N feeds.
- **No restatement of a supplier was found** beyond the two above.

## Review remarks applied (REV-PKG, accepted, of 5fcb0dc)

The red-team repairs after the review had already applied C02 (in the addition) and part of C04. The rest is applied here:

- **C01** (9.2, "equivalent"): applied as in the first bullet above. A new Check gives the negative control: f₂ = 3 at a prime 2 ∤ Δ satisfies both divisibilities, since 2³ ∣ 1728, and so does f₃ = 2 at a multiplicative 3. The Lean docstring now says "Together with the exponents 0 and 1 …, which are `…dvd_absNorm…` and `…sq_dvd_absNorm…`, this is equivalent to …".
- **C03** (source lines):
  - 1.2's line is now "P5/MD/JInvHxdef.lean (b); P5/MD/HeightOneSpectrumLog.lean ((a) for m = 6)".
  - In 6.2, "the source's statement file" becomes "statement files", in the statement and the route.
  - 6.2's source line is now "ST/SzpiroConjecture.lean (the bound for δ(W) with the constant 72), ST/SzpiroConjectureSharp.lean (the three bounds with the constant 72, at C = C₂)".
  - I fetched AAC26 statements/SzpiroConjectureSharp.lean at 91ea0fd. It has `SzpiroFieldSharpWith`, `JInvariantHeightFieldSharpWith` and `GeneralisedSzpiroFieldSharpWith`, for logMinDisc, the height of j and logMinDisc plus the archimedean height of j, with `C d m = 7·2^2^((d+3)!^160·(36m+42)²) + 72`.
- **C04:** the binary-forms bullet now says "This roadmap neither uses nor restates it", and the nonexistent roadmap name is gone (above).
- **C02:** the addition's *Needs:* already cites `PeriodPair.weierstrassP_eq_weierstrassP_iff`. The sub-point "1.3 for the Check" is not applied: the unit is in the supplier's folder, which the port does not edit (see Unresolved).
- **N01:** 5.1's *Needs:* now lists "for (c), the divisor T of the Conventions (8.1)" and "for (b) EllipticCurves §4.4". The route of (b) says why 4.1(c) applies: the residue fields of 𝒪_F are finite, hence perfect. Layer 5's Dependencies gained EllipticCurves §4.4.
- **N02:** 6.4 is retitled "The bounds with the named constants, and computability". "as in the source" is deleted from the Conventions bullet on towers.

## Fixes from the upstream read

These are the fixes a mathematician would flag:
1. 9.2 claimed the two divisibilities were equivalent to all three cases, which is false at 2 and 3 (C01). It is restated, with a negative-control Check.
2. 9.2 and 5.1(b) stated as targets facts that the pinned Tau Ceti proves. They are now cited.
3. The source locators of 1.2 and 6.2 named files that do not hold all of what the sections state. They are corrected and verified at the source.
4. Two roadmap names cited as owners exist nowhere, so nothing backed the citations. They are removed, and the scope is stated definitely.
5. "Future …" in Downstream consumers was process wording. It is rewritten.
6. 10.3 overlapped a statement on main with no comparison. A kept-variant clause is added.

No other statement was found wrong, vacuous or unsourced. The README was already in the required order (Summary, How to read the build, Conventions, Layers 1–10 each ending with Examples and Dependencies, Worked examples, Downstream consumers, Scope and ownership, Exact supplier contracts, References), so no section was moved. The Summary is 509 words, about the limit for a long roadmap.

## Citations checked

- **Library names.** All 86 backticked Mathlib and Tau Ceti names in the README are declared in the pinned sources. I checked them with a script over the pinned Mathlib and Tau Ceti sources. Every contract file path exists.
- **Cross-roadmap sections** (main, or the open head where stated):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | DiophantineApproximationAndTranscendence §0.2 | yes, main | yes | absolute height |
| 4.1, 9.1, 9.2, 10.2 | EllipticCurves §4.1, §4.2, §4.4 | yes, main | yes | §4.4 has the Ogg exponent v(Δ) − m + 1 |
| 5.1, 8.3 | EllipticCurves Layers 4.5a, 4.5b | yes, main | yes | |
| 5.1 (b) (changed) | EllipticCurves §4.4 | yes, main | yes | algorithmic Ogg exponent, through 4.1(c) |
| 8.2, 8.3, 9.2 | EllipticCurves Layer 8 | yes, main | yes | minimal pair, the qualitative abc and modified Szpiro statements |
| 7.1, 10.1 | EllipticCurvePeriodsAndModularParametrizations §§1.1, 1.7, 2.6, 5.1, 5.2 | yes, main (§1.7 at the base commit) | yes | |
| 7.2 | ArakelovGeometryAndAbelianHeights §3.1 | yes, main | yes | |
| Scope | ArakelovGeometryAndAbelianHeights §5.9 | yes, main | yes | comparison only |
| 9.1 | NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g | yes, main | yes | |
| 9.1, 9.2 | TameSzpiro §1.2 | yes, open head | yes | exponent 2 at additive reduction when 2 and 3 are units, R not complete |
| Scope | TameSzpiro §§2.2, 3.1 | yes, open head | yes | comparison only |
| 10.3 | AnalyticNumberTheoryPartI §3.1c | yes, main | yes | used with ε = 1/k, D = 2k, B = 2^k |
| Scope (changed) | AnalyticNumberTheoryPartI §3.1 | yes, main | yes | kept-variant clause |
| Scope | TruncatedCountingAndTheAbcConjecture §§2.1, 2.3 | yes, open head | yes | neighbour, not used |
| 9.2 (changed) | Tau Ceti `IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff`, `…sq_dvd…`, `pow_dvd_absNorm_algorithmicConductor_iff` | yes, pin | yes | read at Conductor.lean lines 266–298 |

## Ownership

Ownership was checked against main, against the board packages whose READMEs are present in this checkout, and against the open pull requests through `roadmaps grep`/`show`/`overlaps` (index of 348 pull requests).
- The closest neighbours are TameSzpiro, TruncatedCountingAndTheAbcConjecture, EllipticCurves, EllipticCurvePeriodsAndModularParametrizations and ArakelovGeometryAndAbelianHeights. Each owns other objects, and "Scope and ownership" compares them with this roadmap. Nothing is owned twice.
- No declaration of `Suggested.lean` has the fully qualified name of a declaration in a readable roadmap.
- The overlap report lists no other pull request changing this roadmap, no dropped cited id, and no second adder of §1.7.
- The board packages EllipticPeriods, FaltingsFinitenessAndIsogenyTheorems and ExplicitConsequencesOfAbcPartII have no README in this checkout (it lives on their own heads), so they were not compared.

## Adversarial pass (values computed in this job)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1, `archimedeanHeight` | 1 + i in ℚ(i); 3/2 in ℚ | (1/2)·2·log √2 = 0.3466 = (log 2)/2, against 0.1733 without the multiplicity; log 2 + log 1.5 = 1.0986 = log 3 | holds | none |
| 1.2 | ℚ(√2), m = 6; ℚ(i), m = 2 | 2·0.6931 + log 9 = 3.5835 = 2 log 6; 2 log 2 = d log 2 | holds | source line (C03) |
| 1.3, `logRadical` | 1/9; −1 over ℚ(i) and ℚ; x = 0 | rad(1·8·9) = 6; (log 2)/2 ≤ log 2 = rad_ℚ(−1); at 0 the support is infinite and the finsum is 0, a value no statement uses | holds | none |
| 2.1 | T₂(3), T₃(0); d = 0, 1 | 256, 4; at d = 0, M₂ = M₁²; at d = 1, M₁ = M₂ = 24^160·4; M₁ ≥ 16 gives M₁² ≤ 2^M₁ | holds | none |
| 2.2 | 1 + 1 = 2; 12 + (−3) = 9; Q(0, K) at n = 2 | K ≥ 2^(−ε); 12 ≤ 3K·6^(1+ε); b = 80, c/rad = 81/30 = 2.7 ≥ 8/3 | holds | none |
| 2.3(c), (e) | d = 2, ε = 4; d = 1 | (1+ε)/d = 2.5 > 2, outside the particular case; at d = 1, D_ℚ = 0 and S = N; x = a/c gives Q | holds | none |
| 3.1 | X² + 1 at 2; X² at 2^k; X(X − 1) at 1/9 | N_f = log 5; X² excluded (not separable); log 6 | holds | none |
| 3.2 | q₁, q₂, q₄, q₆ at (1, 1); D_pol(0, H, n) | 3, 108, 4, 4; n + 1 | holds | none |
| 3.3 descent | f = X³ − 2 | g⁺ = X(X + 2), g⁺∘p = X³(X³ − 2) = 3X²·G with G = X(X³ − 2)/3, deg G = 4 = 3·1 + 1; b = (1, −1), E = −2, deg E = 0 = 1 + 1 − 2 | holds | none |
| 4.1 | 11a1 at 2, 11; y² = x³ − x at 2 | at 2: m = 0, α = 4 (496 = 2⁴·31), β = 3 (20008 = 2³·41·61), o = 6, s = 1; at 11: m = 5, f = 1; y² = x³ − x: m = 6, α = 4, β = ∞, f = 2; 27·1728 = 6⁶ | holds | none |
| 4.2, 4.5 | 11a1 at 2 | 3α = 12, 2β = 6, m + o = 6; v(x) = 6, v(x − 1) = 0; (i) 6 ≤ 0 + 6, (ii) 12 ≤ 6 + 6 | holds, with equality | none |
| 4.3 | y² = x³ − 625x at 5 | t = 1 > s = 0; the scaled discriminant has valuation 0 < 12 | negative control fails as it must | none |
| 4.4 | 11a1 at 2, 3, 11; [1, −1, 1, 0, 0] at 2; cases f = 2 and f = 0 | 7 ≤ 11, 1 ≤ 4, 1 ≤ 1. From b₂ = −3, b₄ = 1, b₆ = 1, b₈ = −1: c₄ = −15, c₆ = −297, Δ = −53, and γ + b = 1 > α + β + f = 0. f = 2 forces α ≥ 8s + 4, β ≥ 12s + 6, so t ≥ 2s + 1. f = 0 with s ≥ 1 forces γ > 24s − 6 ≥ 18s > 6s | holds; 4s is needed | none |
| 4.6 | y² = x³ + 5⁵ at 5; y² = x³ + 1 at 2, 3 | m = 10 = 5·2; 4, 3 ≤ 22; 432 = 2⁴3³ and 64 = 2⁶ divide 6¹² | holds | none |
| 5.1 | 11a1; y² = x³ − x | j = −122023936/161051, n(W) = log 122023936 = 18.62; δ = 6 log 2, φ = log 4 | holds | (b) cites Tau Ceti; needs (N01) |
| 5.2 | 11a1; y² = x³ + 5⁵ | log 5117046 + 6 log 2 = 19.607 ≤ 25.675; 22.16 ≤ 55.51 | holds | none |
| 5.3 | 11a1 | δ + log 1728 = 19.444 = h_fin(x) + γ̄ = 15.285 + 4.159 (equality); H = 19.444 ≥ n = 18.62 | holds | none |
| 6.1 | constants; 11a1, ε = 1/100, B′ = 0 | (log 2)/2 + 4 log 6 = 7.5136 < 8; (12 log 6 + log 1728)/6 = 4.826 ≤ 8 − log 2 = 7.307; 2.948 ≤ 10.50 | holds | none |
| 6.2, `szpiro_of_abcBoundOfDegree` | general m; 11a1, m = 0 | 6(1+ε)/(1−5ε) = (36m+42)/(6m+6) = 6 + 1/(m+1); 6/(1−5ε) = (36m+41)/(6m+6) ≤ 6.83; 18.62 ≤ 72.79 + 7C | holds | wording and locators (C03) |
| 6.3, 6.4 | D_F = 0; A₅(1, 40) | 56 ≤ 56(1 + D_F); 2500·2·42 = 210000 | holds | heading (N02) |
| 7.1, `covolume_periodLattice_ge` | y² = x³ − x; 11a1 | substitution: linear coefficient −c₄/12, constant −c₆/216 (by hand); on the disc 4 + 1/12 + 1/216 = 4.088 ≤ 5, 2π/5 = 1.2566 ≥ 1; covolume 2.62206² = 6.87519 ≥ 48^(−1/2) = 0.1443; 11a1: Ω⁺ = 1.269209, Ω⁻ = 2.917633, covolume Ω⁺Ω⁻/2 = 1.851544 ≥ 0.036835 | holds | none |
| supplier §1.7 | y² = x³ − x | 2∫_ℂ abs(4z³ − 4z)⁻¹ dλ = π∫₀^∞ dr/agm(1 + r², abs(1 − r²)) = 6.87520 against ϖ² = 6.87519 | holds | none (not edited) |
| 7.2 | 11a1; j = 1728 | h_Fal = −(1/2)·log 1.851544 = −0.30801, so 12·h_Fal = −3.696 ≤ 18.62 + log 1729 = 26.08; max(1728, 0) ≤ 1729·1728 | holds | none |
| 7.3 | general m | (1+ε)/(2(1−5ε)) = (m+3)/(2(m+1)); 1/(2(1−5ε)) = (3m+8)/(6m+6) ≤ 4/3; 12 + 0.6213 ≤ 13 | holds | none |
| 8.1, `tameDivisor` | T(496, −1728·11⁵); T(48, 64); k = 0 | 4·3·11 = 132; 4; 1 (junk, used by no statement) | holds | none |
| 8.2 | (496, 20008); (80, 704) | g = 64, g·rad = 327490944, abs(x)·abs(y)·T = 1309963776 = 4 times that; 450560 ∤ 225280 for the non-minimal pair | holds; negative control fails | none |
| 8.3 | y² = x³ − x; ε = 1/(36m + 41) | u = 2, 4096·27 = 110592 = 48³ = 1728·64; exponents ≤ 7 and 6 + 1/(m+1) | holds | none |
| 9.1 | y² = x³ − 2x over ℤ₂; y² = x³ + 5⁵ over ℤ₅ | Δ = −16·4·(−8) = 2⁹, III: 3 ≤ 9 ≤ 3 + 6; II*: 10 ≤ 10 ≤ 10; ord₂ 12 in place of ord₂ 1728 gives 9 > 5 | holds | none |
| 9.2, Lean statement | 11a1; 32a; y² = x³ − 2x; f₂ = 3 at 2 ∤ Δ | 11 ∣ 11 ∣ 19008; 4 ∣ 32 ∣ 6912; f₂ = 8, 256 ∣ 6912 = 2⁸·27; the divisibilities hold although the case f₂ = 0 fails | the old wording "equivalent" was false; corrected | restated (C01), new Check |
| 10.1, `modifiedSzpiro_of_abcBound` | ε = 1/(n+6); n = 0 | 6(n+7)/(n+1) = 6 + 36/(n+1); K_(n+5) = T₃(12n + 150); B¹² = 6¹²·K₅^36·(36N)^42; B¹² = 6¹²·(K(36N)^(1+ε))^(6/(1−5ε)) matches the Lean | holds | none |
| 10.2 | 11a1; 32a | c₁₁ = 5 ≤ 5, tam 5 ≤ d(11⁵) = 6; 2 ≤ d(64) = 7 | holds | none |
| 10.3 | k = 1, 2; a > k | §3.1c with D = 2k, B = 2^k; 2k·2^(a/k) ≥ 2a ≥ a + 1; against §3.1: 3.0028 vs 4, 4804.4 vs 256 | holds | Scope clause |
| 10.4 | k = 12; k = 1, semistable | 24^4096·B; 4·B(ε, K, rad Δ)¹² | holds | none |
| `tameExponent`, `tameConductor` | y² = x³ − x at 2; 11a1 at 11 and at 3 | 2; 1; 0 | holds | none |

**Context.** Every needed hypothesis is in each declaration's own signature, as the `#check @` pass shows. The file has no section `variable`s.

## Unresolved

- **C02 sub-point, not applied.** The *Needs:* line of EllipticCurvePeriodsAndModularParametrizations §1.7 lists 1.3, which only its last Check uses; the review suggested "1.3 for the Check". The unit is in the supplier's folder, which this port does not edit (it was applied at the base commit by the worker). Not blocking.
- **Questions for the human reviewers, left as they were.**
  - The only source is AAC26, an unrefereed, machine-written repository ("possibly out of scope").
  - Licence: the shape of `AbcBoundOfDegree` and the fifteen constants of 3.2 follow AAC26 (Apache-2.0).
  - 9.1 at p = 2, 3 rests on Saito's theorem through NeronModelsAndSemistableAbelianVarieties §5.3e.
- **TameSzpiro is still an open pull request.** This roadmap merges after it.
- **No suspicious text** was found in any file, review or page read.


Pull request: #7171 (roadmap/explicit-consequences-of-abc at 7562b7c)
