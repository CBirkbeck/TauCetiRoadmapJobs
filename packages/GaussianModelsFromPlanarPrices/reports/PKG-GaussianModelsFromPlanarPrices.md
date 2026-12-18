# PKG-GaussianModelsFromPlanarPrices

The accepted design (packages/GaussianModelsFromPlanarPrices/design/, review REV-DESIGN~3, accepted with 0 findings) is written out as `packages/GaussianModelsFromPlanarPrices/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.CO"`, as SpectralPointsOfPlacedTensors), `additions.json` and `additions/price-systems-are-local-prices.md`. `sources.toml` is unchanged: no new source is cited, and AAC26 already lists the 36 sections it locates. `design/plan.json` is untouched.

Every layer, target, Check and worked example of the design stays, under the same section numbers (9 layers, 36 sections).

## Headline theorems

| Headline | README | Lean | State |
| --- | --- | --- | --- |
| The shared bit of a flat: on a real inner product space E, a label Δ(q) held by a finite set S has value W(S)·log q for every E-flat over every field | 4.3 | `GroupedValuation.value_label_eq_firstIntrinsicVolume_mul_log` | stated |
| Extension below a convex combination of pull-backs | 5.1 | none | not statable at the pins (below) |
| The CN inequality for the pair distance of every tensor valuation over every field | 5.3 | `GroupedValuation.pairDist_sq_le` | stated |
| A geometric price over ℚ with the height inequality gives a flat F with ({F}, F) a Liouville flat certificate, with the clause at C = 1 | 6.4 | `exists_isFlatCertificate_of_isGeometricPrice` | stated |
| A Liouville flat certificate exists | 6.5 | `exists_isFlatCertificate` | stated |
| The Gaussian pair limit | 9.5 | none | not statable at the pins (below) |

Not statable, and what each lacks:

- **5.1.** The majorant Σ_ω w_ω·val_ω evaluates val along the maps id ⊔ σ_ω : P ⊔ Z → P. These maps send distinct points to one point, so a tensor with one leg at each point of a finite subset of P ⊔ Z becomes one with several legs at a point.
- **9.5.** The legs of P_j(ξ) sit at (w_j·ξ_r/ρ_r^(1/2), 0). Two of them coincide when two of the numbers ξ_r/ρ_r^(1/2) do, and the value Φ_F of 7.4 counts type classes leg by leg.

Both need the grouping of legs of SpectralPointsOfPlacedTensors 1.1, an encoding of products of index sets through `finPiFinEquiv`. Neither Mathlib nor Tau Ceti has it at the pins. This follows SpectralPointsOfPlacedTensors (its 7.2(b)) and ArithmeticTensorPricesPartII (its 1.1, 1.2(b), 3.3 and 8.4(d)), which leave statements that place several legs at one site out of their Lean files for the same reason. Nothing is stated in their place.

Considered and not taken as headlines:

- 2.2, the dictionary. Its leg form needs grouping, and the grouped form is the definition `GroupedValuation` itself.
- 3.2, compactness of the space of flats. It is a routine Tychonoff argument.

Both stay in the README as targets.

## Lean carriers

A tensor valuation is given by its grouped form `GroupedValuation K P`: its values in nats on the tensors with one leg at each point of a finite set S ⊆ P. SpectralPointsOfPlacedTensors, ArithmeticTensorPrices and ArithmeticTensorPricesPartII handle placed tensors the same way. Its fields are the axioms of README 2.1 at the labelled tensors placed by an inclusion, in the README's order:

1. zero at zero tensors;
2. zero on sets of at most one point;
3. monotone;
4. additive under ⊗;
5. invariant under padding, which is (group) for an injective map of sites;
6. the sum law, with the label of the whole set as constant.

By (group) these values determine the leg-form valuation. By the argument of 2.2(b)–(c), every such family is the restriction of a leg-form valuation.

Derived notions:

- `GroupedValuation.sharedBit` and `GroupedValuation.pairDist` are the shared bit and the pair distance.
- `GroupedValuation.IsFlat` requires pair distance = `dist`.
- `GroupedValuation.IsHomogeneous` is positive homogeneity at t > 0, through `moveSites` along `LinearEquiv.smulOfNeZero`. At t = 0 homogeneity is (const) in leg form, and in grouped form it would need grouping.
- `GroupedValuation.HasPrimeApproximations` is the definition of 6.1.
- `IsFlatCertificate` is the definition of 6.2. Its closedness uses `TopologicalSpace.induced` by the values.

Restated supplier definitions, with bodies identical to the sources. A script compared the code with docstrings removed; the only differences are where the binders sit (section variables against inline) and the local notation `ℝ²`.

- From SpectralPointsOfPlacedTensors (its file at the head of its pull request): `IsNonzero`, `label`, `pad`, `firstIntrinsicVolume`.
- From ArithmeticTensorPrices on main: `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`, `archNorm`, `arch`, `HeightInequality`.
- From ArithmeticTensorPricesPartII (head): `moveSites`, `IsGeometricPrice`.

Names. No declaration of the file has the fully qualified name of a declaration in another roadmap: the namespace is `TauCetiRoadmap.GaussianModelsFromPlanarPrices`. The AAC26 identifiers are avoided: `TensorValuation`, `Flat`, the field `val`, `IsPositivelyHomogeneous`, `Flat.HasSAdicApproximations`, `LiouvilleFlatCertificate`, `LabelledTensor`, `Vleft` and `EuclideanPlane` are not used. None of the 25 declaration names occurs as a whole word in any of the 454 cached AAC26 files at commit 91ea0fd (132 of them from the folders the README cites).

## Corrections and changes against the design

Review REV-DESIGN~3 notes, applied:

- **C01** (7.2(e): the limit does not follow from a_(nm) ≥ m·a_n). The route of (e) now gives the block splitting: a_(N·n₀) ≤ n₀·a_N + w·n₀·Σ_v card X_v·log(N + 1), by (sub) and (sum). With a_(N·n₀) ≥ N·a_(n₀) this gives a_N/N → Ψ along all N.
- **C02** (Check "Copying for free" of 2.3). The Check now derives the claim from the triangle bound, the diameter and tree bounds on pairs, intersecting submodularity at I and {a, b, z} (whose intersection {a, b} is nonempty), and monotonicity.
- **N01** (e_1 against e_r). The limit constants of 9.5 and of the fourth headline are now ρ_r. This changes the statement, the route and both Checks of 9.5.
- **N02** ("an earlier numbering"). Applied differently: the table "Numbering used by the consumers" is moved here, below, as the EntropyProfilesAndGaussianModels package did. The numbers it maps are those of the board's target filings, which no reader of the repository can find. The README's Downstream consumers cite this roadmap's own sections. The word "planned" is removed from the consumer list and from Scope and ownership.

The licence question for the human reviewers (clauses in the order of the source's structure fields; the source's letters in 5.3) is addressed:

- 2.1 lists (zero), (const), (mono), (mul), (group), (sum).
- 7.1 lists (mono), (deg), (sub), (pow), (eq), (sum).
- 6.2 lists F ∈ 𝒦 first, then homogeneity, closedness, minimality and the clause. The references "(i)–(iv)" and "(v)" in 6.2–6.4 still name the same four clauses and the clause.
- 5.3 uses x, y, o, t, z, as 5.2 does, and so does the second headline of the overview.

Other changes:

- The overview has no Lean identifiers and no locators. Its second headline now states the CN inequality with its hypothesis written out, and the fourth uses ρ_r.
- A new bullet in the Conventions, "Formal statements", gives the grouped form, the restated definitions, the stated sections, and why 5.1 and 9.5 are not stated. Sections 2.1, 3.1, 4.3, 5.3, 6.1, 6.2, 6.4 and 6.5 each carry a "Lean:" sentence, and 5.1 and 9.5 say that they are not stated.
- In the supplier contracts, the full text of the §9.4 unit, which the design carried under ArithmeticTensorPrices, is moved to `additions/price-systems-are-local-prices.md`. The contract keeps the statement that is used. The contracts From Mathlib and From Tau Ceti now list the declarations the Lean file uses: `convexHull`, `stdOrthonormalBasis`, `LinearEquiv.smulOfNeZero`, `IsIntegral`, `Filter.Frequently`, `AbsoluteValue.trivial`, `NumberField.InfinitePlace`, `IsDedekindDomain.HeightOneSpectrum`, `TauCeti.CoordTensor.restrictLE`, `Matrix.kroneckerPi` (Tau Ceti, `TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean`), `TauCeti.intrinsicVolume` and `TauCeti.GlobalNumberFields.normAbs`. ArithmeticTensorPrices 8.2–8.3 and the Lean forms of ArithmeticTensorPricesPartII are listed as the sources of the restated definitions, and Scope and ownership lists §9.4.

## What the README could not support

Nothing is weakened. The only differences between README and Lean are the two headlines that are not statable (above). Positive homogeneity is stated in Lean for t > 0; at t = 0 it holds by (const), and the README says so in 3.1.

## Notions moved down from later roadmaps

None. Every supplier precedes this roadmap in the merge order (ORDER.txt line 502, right after EntropyProfilesAndGaussianModels) or is on main.

## Supplier additions

- `price-systems-are-local-prices` adds ArithmeticTensorPrices §9.4 *Price systems as local prices*, at the end of its Layer 9 ("Laws of local prices"), after 9.3. The unit is `additions/price-systems-are-local-prices.md`; it has no `.lean` file, because the laws of Layer 9 are not in the ArithmeticTensorPrices Lean file (its Conventions, "Formal statements"). Main's README has no token `9.4`, and neither does any open pull request (`roadmaps grep` found no match). No board package adds a unit to ArithmeticTensorPrices. The two open revisions of ArithmeticTensorPrices (#5447, #7134) change only Scope and ownership and a Tau Ceti file path, not Layer 9.
- The unit states the converse of 9.3(b): a price system with the value −∞ at zero tensors is a local price for the trivial absolute value at its shared-bit price, and with 9.3(b) the two notions correspond. It gives the route in full: block-family sums are ≈ direct sums of the grouped members, and H = δ(S)·log₂ Φ_S. It has three Checks; the negative control shows that the −∞ convention is needed.
- `cn-inequality-wire-metric-classes` is a section of this roadmap: 5.2, record with `supplier` = GaussianModelsFromPlanarPrices. Its supplier, ArithmeticTensorPricesPartII, is still a pull request. 5.2 carries the sentence saying that it belongs with ArithmeticTensorPricesPartII 6.2.
- The README cites `ArithmeticTensorPrices §9.4` in 4.1, 4.2, their Dependencies, the contracts and Scope and ownership. It names no gap and no "must provide".

The worker's own check, `tauceti_roadmap_worker.additions.package_problems` run on the package against content main, reports `0` problems.

## Duplication sweep and ownership

No definition or theorem was removed: nothing the package states is stated elsewhere. The evidence:

- `roadmaps grep -i --readme-only` over main and all 378 open roadmap pull requests finds no match for "tensor valuation", "Liouville flat", "leg valuation", "planar tensor famil", "uniform dyadic sample", "weighted type-class", "price systems as local prices" or "local price … price system".
- "pair contraction" matches only unrelated uses (RelativisticQuantumFieldTheory, SchurWeyl).
- "CN inequality" matches only roadmaps about CAT(0) spaces: CATZeroSpaces (main, and its revision in an open pull request), which is cited for the form; HigherTeichmullerTheoryDictionary; ContinuousRankLatticesAndFiltrationsPartII 1.1–1.2; and the route of ArithmeticTensorPricesPartII 6.2. ContinuousRankLatticesAndFiltrationsPartII 1.1(a) is the inequality at the point at fraction t of a CAT(0) space, and 1.2 is a dense criterion for Hadamard spaces. Neither is about a class of pseudometrics that is not assumed CAT(0), such as the pair distances of 5.2–5.3, so nothing is duplicated.
- "insertion of a party" matches the Scope sections of SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII, at the heads of their pull requests. Both list insertion of a party on a segment and the curvature of price spaces as owned by no roadmap. This roadmap owns them as 5.1 and 5.3, as the accepted design decided.

In the pinned libraries, Mathlib and Tau Ceti have no tensor valuations, price systems, flats or certificates. The objects the README uses are cited where they are:

- Tau Ceti: `TauCeti.CoordTensor`, `TauCeti.intrinsicVolume`, `TauCeti.GlobalNumberFields.normAbs`, `Matrix.kroneckerPi`.
- Mathlib: `isCompact_univ_pi`, `InnerProductSpace.ofNorm`, `Finset.sum_pow_eq_sum_piAntidiag`, `TopologicalSpace.induced`.

The roadmap-level names `log_measure_empiricalMeasure_eq`, `surfaceArea_eq`, `isCATZeroSpace_tfae` and `euclideanHausdorffMeasure_frontier_eq` are not in Tau Ceti at the pin. They are cited as sections of the roadmaps on main that state them: LargeDeviations 6.1, IntegralGeometryOfConvexBodies 1.4, CATZeroSpaces 1.1 and MeanWidthAndCauchyFormulas 4.3.

The overlaps report lists no open pull request that changes this roadmap, no dropped id and no second copy. The closest roadmaps (ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices, EntropyProfilesAndGaussianModelsPartII) were read; their objects are cited, not restated. Ownership against the open pull requests was checked with the search over their heads.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, "Formal statements" | SpectralPointsOfPlacedTensors 1.1 | yes (head) | yes | grouping along maps of party types through `finPiFinEquiv`; its Lean file states that neither library has it |
| 2.3 (Check C02) | SpectralPointsOfPlacedTensors 7.1–7.4 (through 2.3(c)) | yes (head) | yes | intersecting submodularity 7.3, monotonicity 7.2(a), triangle bound 7.4 |
| 4.1 | ArithmeticTensorPrices §9.4 | the addition of this package | yes | unit in `additions/`; applies at the end of Layer 9 on main (check: 0 problems) |
| 4.1 | ArithmeticTensorPricesPartII 1.1 | yes (head) | yes | any nonarchimedean absolute value, any width function, T nonzero; identities at the legs of dimension ≥ 2 (weaker than ours) |
| 4.2 | ArithmeticTensorPricesPartII 1.2(a) | yes (head) | yes | real normed space, W({a, b}) = ‖a − b‖ |
| 4.3 | SpectralPointsOfPlacedTensors 8.1, 8.3 | yes (head) | yes | 8.3: convex C in a real inner product space, five laws, δ = W on nonempty finite S ⊆ C |
| 5.2 | ArithmeticTensorPricesPartII 6.1, 6.2 | yes (head) | the hypotheses yes; the CN inequality is in step 2 of the route of 6.2, not in its statement | so 5.2 is stated here, with the sentence saying where it belongs |
| 5.2 | CATZeroSpaces 1.1 | yes (main) | the form | `isCATZeroSpace_tfae`, README line 75 there |
| 5.3 | ArithmeticTensorPricesPartII 6.1 | yes (head) | yes | both laws for every price on at least two parties over any field |
| 6.4 | ArithmeticTensorPrices 8.5, 11.1 | yes (main) | yes | geometric price; the height inequality with bound c, the bound 0 used |
| 6.5 | ArithmeticTensorPricesPartII 9.2(b) | yes (head) | yes | one geometric price over every number field with the height inequality |
| 9.1, 8.5(c) | LargeDeviations 6.1 | yes (main) | yes | probability of a type class between exp(−(n+1)H − #α·log(n + 2)) and exp(−(n+1)H), H the divergence; at μ = the type, H = 0 |
| 9.2, 9.3 | EntropyProfilesAndGaussianModels 1.1, 1.2, 3.1, 4.1–4.3 | yes (head of its pull request) | yes | the six sections stand there under these numbers |
| §9.4 *Needs:* | ArithmeticTensorPrices 8.1–8.4, 9.3 | yes (main) | yes | soft maxima, block families, flexible and local prices, the direction 9.3(b) |
| §9.4 *Needs:* | SpectralPointsOfPlacedTensors Conventions, 1.3, 4.1–4.4, 5.1 | yes (head) | yes | spectral points additive under ⊕; products group to ⊗ up to ≈; ≈-invariance; scale 0 vanishes; one-site tensors 0; H = δ(S)·log₂ Φ_S; price systems and extensionality |

## Adversarial pass

The rows cover the statements written or changed here: the Lean declarations, the README passages edited, and the addition. For the unchanged sections I rely on the computed rows of the three design reviews.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `GroupedValuation` (2.1, grouped) | ℓ·log rank on two points at distance ℓ; log₂ rank; 7 at zero tensors | sum law: rank(f + g) ≤ 2·max, constant ℓ·log 2 = value of the label; pair distance ℓ, resp. 1/ln 2 ≈ 1.443; the third violates the zero field | determines the object; the unit convention is pinned | none |
| (const) field | one site, nonzero vector T; scalar c ≠ 0 | T ≤ ⟨1⟩ and ⟨1⟩ ≤ T, value(⟨1⟩) = 2·value(⟨1⟩) = 0 | implied by the other fields; kept as in 2.1 | none |
| `pairDist` at a = a | {a, a} = {a} | value 0 by the card ≤ 1 field; proved in a scratch `example` | 0 | none |
| `IsFlat` | flat of a geometric price; cut valuation across {p₁ < 0} | pair distance ‖a − b‖; cut gives 1 at (−1, 0), (1, 0) where dist = 2 | separates | inner-product binder added to the signature (it had dropped out of the elaborated type) |
| `IsHomogeneous` | wire E_ab(q), t = 2; zero tensor | 2‖a − b‖·log q both sides; moveSites of a zero tensor is zero, 0 = t·0 | consistent | none |
| `HasPrimeApproximations` (6.1) | T = 1 on ∅, P = {2}, b₂ = ⌈cm/ln 2⌉, Y = 1; P = ∅, c > 0, nonzero integral T | first: all conditions hold with (s, B, c) = (0, 0, c); second: M^m·e^(cm) ≤ 1 fails for m ≥ 1 | matches both Checks of 6.1 | primality sentence added to 6.1 |
| `IsFlatCertificate` (6.2) | ({F}, F), F a homogeneous flat; 𝒦 = ∅ | {F} closed: the induced topology of the injective `value` into a Hausdorff product is Hausdorff; minimality trivial; ∅ fails `mem` | as the first Check of 6.2 | fields reordered with the README |
| 4.3 Lean | equilateral triangle, q = 2; S = {0}; S = ∅; q = 1; regular tetrahedron in ℝ³ | (3/2)·log 2 ≈ 1.0397; W({0}) = 0 and W(∅) = 0 (scratch `example`s, by `simp`), value 0 on card ≤ 1; label at q = 1 is ⟨1⟩, value 0 = W·log 1; δ ≈ 1.8245 | holds; nonemptiness hypothesis dropped, so the Lean matches the README's every family | `hS` removed |
| 4.3 non-example | star tree on triangle + centre | 1 + 1/√3 ≈ 1.5774 > 3/2 | excluded by joint convexity | none |
| 5.3 Lean | Euclidean x = (0, 0), y = (2, 0), o = (1, 0), t = 1/2, z = (0, 1); t = 0; cut pseudometric on {a, b, c} across {a}, x = a, y = b, o = c, t = 1, z = a, b | 2 = 0.5 + 2.5 − 1; d(x, z)² ≤ d(x, z)²; z = a: 1 ≤ 0 + 1 − 0, z = b: 0 ≤ 0 + 0 − 0 | holds; ℓ¹ square (left 4, right 0) is no pair distance | letters x, y, o, t |
| 6.4 Lean | wire I₂ at distance 1, s < log 2; scalar 1 on ∅ with s < 0; card S = 1, η = 1/4 | I₂ ≡ y_p mod p forces rank 2, value m·log 2 > s·m, and b_p = 0 gives e^(Nm) ≤ 1; scalar: Y = 0 forces b = 0 and e^(Nm) ≤ 1, Y ≠ 0 has value ≥ 0 > s·m; N ≤ 1/2 against N ≥ 1 | consistent | none |
| 6.4, the existential F | S with card ≤ 1; zero T; sum law; homogeneity | H = 0 on nonzero tensors there (ArithmeticTensorPrices 9.1), so value 0 agrees with the field; unbotD ⊥ = 0; H(f + g) ≤ max + W(S) and value(label) = ln 2·W(S); map_dilate | the asserted F satisfies every field | none |
| 6.5 Lean | — | ArithmeticTensorPricesPartII 9.2(b) at ℚ, then 6.4 | holds | none |
| 2.3 Check C02 | a = (0, 0), b = (2, 0), z = (1, 0), I = {a, b, (0, 1)} | δ(I) = (2 + √5 + 1)/2 ≈ 2.6180 = δ(I ∪ {z}) | true | rewritten (C02) |
| 7.2(e) route C01 | one leg, T = (1, 1), wt = (0, 1), val = 0, w = 0 | a_n = n; a_(N·n₀) = N·n₀ ≤ n₀·N + 0; a_N/N = 1 = Ψ | holds | rewritten (C01) |
| 9.5 Checks (ρ_r) | j = 8, ρ₀ = 0.9, ξ = 0.7, ζ = −0.3; q = 1, ξ − ζ = 1, ρ₀ = log 2 | w = 0.088388, a = 0.065219, b = −0.027951, W = 1.318101 (half perimeter) = 1.318101 (integral of 3.4, 2·10⁵ nodes), remainder 0.498920 = ((1 + Δ²)^(1/2) − 1)/2·log n₀; e_1 = 1.6149, 1.6397, 1.6481, 1.6487 at j = 4, 6, 10, 14 against e^(1/2) = 1.6487 | Checks right | renamed (N01) |
| 9.1 Check | I = {0}, j = 10 | log C(1024, 512) = 706.091, 1024·log 2 = 709.783, 2·log 1025 = 13.865 | within the bound | none |
| §9.4 addition | two points at distance g, family e₀ ⊗ e₀, e₁ ⊗ e₁; family T, 0 with value 0 at zero instead of −∞; one point; a site of S without legs | g = soft_g(0, 0) = g·log₂ 2; g·log₂ 3 ≈ 1.585·g > g; 0 = max; at most one nonzero member, and the direct sum with zero blocks ≈ that member | holds; the −∞ convention is needed | new |
| §9.4, the identification with 9.3(b) | local price F at W → price system → local price; price system → local price → price system | both return the start: F at width W on nonzero tensors and −∞ at 0; extensionality of price systems | holds | none |

## Elaboration

Command (from the content checkout): `lake env lean <absolute path of packages/GaussianModelsFromPlanarPrices/Suggested.lean>`. Output, verbatim with the path shortened:

```
packages/GaussianModelsFromPlanarPrices/Suggested.lean:302:8: warning: declaration uses `sorry`
packages/GaussianModelsFromPlanarPrices/Suggested.lean:319:8: warning: declaration uses `sorry`
packages/GaussianModelsFromPlanarPrices/Suggested.lean:385:8: warning: declaration uses `sorry`
packages/GaussianModelsFromPlanarPrices/Suggested.lean:401:8: warning: declaration uses `sorry`
```

Exactly 4 `sorry` warnings, one for each stated headline, and no other message. The file has 407 lines. It has no `set_option`, no sorry'd data and no `example`.

Header:

- `module`;
- `public import` of `Mathlib.Analysis.SpecialFunctions.Log.Base`, `TauCeti.Geometry.Euclidean.IntegralGeometry.IntrinsicVolume`, `TauCeti.LinearAlgebra.CoordTensor.Basic` and `TauCeti.NumberTheory.NumberField.Global.Places.Basic`.

`#min_imports` on a scratch copy struck out one module, `Mathlib.NumberTheory.NumberField.Basic`, and it was removed. It also warned that the local notation's meta declarations are only approximated. The file still elaborates with the new header.

`#check @` was run on every declaration in a scratch copy, and each elaborated type was compared with its README statement. One binder had gone: `GroupedValuation.IsFlat` and `GroupedValuation.IsHomogeneous` came out without `[InnerProductSpace ℝ E]`, which the README's "real inner product space E" requires. The binder is now in both signatures, and `#check` shows it. All other types carry their hypotheses: field, inner product space, `1 ≤ q`, `0 ≤ t ≤ 1`, primality, integrality and the height inequality.

The worker's signature listing flags three definitions as having lost a section binder:

- `pad` has no `[Field K]`;
- `moveSites` has no `[Field K]` and no `[DecidableEq X]`;
- `archNorm` has no `[NumberField K]`.

No change was made, for three reasons:

- None of these bodies uses the missing binder. `TauCeti.CoordTensor F ι` puts no structure on `F` (its fields are `dim` and `coeff`), `Finset.map` needs no decidable equality, and `NumberField.InfinitePlace K` needs only `[Field K]`.
- The elaborated types are those of the supplier definitions they restate: `pad` in SpectralPointsOfPlacedTensors and `archNorm` in ArithmeticTensorPrices on main have the same types.
- Every theorem and predicate that uses them carries the hypotheses itself. `HeightInequality` and `arch` have `[NumberField K]`, and the headlines are over a field or over `ℚ`.

Object files and disk:

- The three imported Tau Ceti modules have object files newer than their sources in the pinned checkout (built 2026-12-09, 2026-12-15 and 2026-12-16). The Tau Ceti checkout is clean at f98bd9c, the `lake-manifest.json` pin, and Mathlib is at 9a422c5. So the direct elaboration above starts no build; it took 1.3 s.
- The package has no `additions/*.lean` file to elaborate: the §9.4 unit has no declarations, because the laws of ArithmeticTensorPrices Layer 9 are not in that roadmap's Lean file.

**Disk-space refusal.** Five times the worker's check refused this package: after the first run, after its repair, after the second full run, after that run's repair and after the third full run. Each time the message was the same: "Suggested.lean: not elaborated — only 19 GB free on the state directory's disk; the targeted build that a `TauCeti.*` import needs wants 20 GB".

- The refusal comes from the environment, not from the file. The package lane runs its targeted build whenever `Suggested.lean` imports a `TauCeti.*` module, and it checks free space before it looks for object files. The threshold is `MIN_FREE_GB_BUILD = 20` (decimal 20×10⁹ B, in the worker's `lanes/lake.py`).
- Dropping the Tau Ceti imports would need stand-ins for the coordinate tensors, the intrinsic volumes and the places, which the rules forbid. So the deliverables are not changed for it.
- Free space on the state disk, measured with `df -B1`: 19 341 611 008 B at the start of the second full run, 19 302 694 912 B at the end of its repair, and in the third full run 18 969 452 544 B at the start, 18 965 028 864 B after elaboration and 19 247 882 240 B after the gate, and in the repair run after it 19 248 861 184 B at the start and 19 241 877 504 B after elaboration. That is between 0.75×10⁹ and 1.04×10⁹ B short of the threshold. The job directories hold far less than the gap, and the build products under the content `.lake` are read-only to this job.
- **A human must free at least about 1.1 GB (more, to leave a margin) on the state disk** before the worker's check can accept this package. Until then the refusal recurs, whatever the deliverables say.

Re-verification in the third full run, which received the full package brief with the earlier deliverables back in place (byte-identical to the copies the worker kept of them):

- Content main is still 1089c02. ArithmeticTensorPrices on main last changed at df213dd, so Layer 9 still ends at 9.3 and has no unit numbered 9.4. No other board package adds a unit to ArithmeticTensorPrices, and the overlaps report lists no other adder of the id.
- The heads of SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII and EntropyProfilesAndGaussianModels were fetched again. Their README and `Suggested.lean` are byte-identical to the copies the citations were checked against, so every row of the supplier-citation table stands.
- The merge order still lists this roadmap at line 502, right after EntropyProfilesAndGaussianModels.
- The three imported Tau Ceti modules have object files newer than their sources (built 2026-12-09, 2026-12-15 and 2026-12-16). The Tau Ceti checkout is clean at f98bd9c, the `lake-manifest.json` pin, and Mathlib is at 9a422c5.
- `lake env lean` on `Suggested.lean` ran in 1.3 s with no build. It printed the four lines quoted above: exactly 4 `sorry` warnings, no other message, exit code 0.
- The library leads list no candidate for any declaration: the Loogle hits are generic inner-product, absolute-value and logarithm lemmas, and LeanSearch timed out. The signature listing flags the same three definitions as before (`pad`, `moveSites`, `archNorm`), answered above.
- The dependency check, the full gate on a scratch copy, the worker's additions check (`package_problems`: 0), the worker's file checks on all seven deliverables (0 problems each, manifest 0) and `roadmaps resolve` gave the results quoted in this report.

**Repair (disk space, fifth refusal).** The repair brief names only the disk refusal, so this report is the only file changed. The README, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and the §9.4 unit are as the third full run left them: `sources.toml` as committed on the board, the others byte-identical to the copies the worker kept. The repair run checked the following again:

- The three imported Tau Ceti modules still have object files newer than their sources.
- The Tau Ceti checkout is at f98bd9c and Mathlib at 9a422c5, the `lake-manifest.json` pins. Content main is still 1089c02.
- `lake env lean` on `Suggested.lean` ran in 1.3 s with no build. It printed the same four lines quoted above: exactly 4 `sorry` warnings, no other message, exit code 0.
- The dependency check printed again `depcheck: 42 roadmaps, 139 edges, 0 problem(s)`.

## Dependency check

```
depcheck: 42 roadmaps, 139 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Other checks

- Full gate on a scratch copy (`gate <scratch>/gatewt GaussianModelsFromPlanarPrices`): `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`. The only failure is `git=1` ("not a git repository"), an artefact of the scratch copy.
- `roadmaps resolve` on the README lists one item: `ArithmeticTensorPrices §9.4: ArithmeticTensorPrices has no 9.4 (checked main, #5447, #7134)`. That is this package's addition, and it is applied at the port. Lean names: the worker's own run of the resolver lists five names as occurring nowhere in the pinned libraries, `GroupedValuation.HasPrimeApproximations`, `GroupedValuation.pairDist`, `GroupedValuation.pairDist_sq_le`, `GroupedValuation.sharedBit` and `GroupedValuation.value_label_eq_firstIntrinsicVolume_mul_log`. Each is a declaration of this roadmap's `Suggested.lean`, not a library name, so nothing is wrong. Run on this host, the resolver checks no Lean names at all ("no pinned Lake packages on this host").
- Every declaration of `Suggested.lean` is named in the README. Every backticked own name in the README is declared there (gate readme-ids-missing = 0).
- Sources: nothing new was fetched, no text is missing, and `needs-references.toml` was not written.
- No suspicious passage: no fetched text or other roadmap's file contained an instruction.

## Numbering used by the consumers

The board filings of the consumers cite this roadmap by the numbers of its target filing, §1–§12. The consumers are GaussianModelsFromPlanarPricesPartII, ArithmeticGaussianGeometriesPartII and RankDimensionComparisonAndPrimeVanishingPartIII. This table sends each filed number to its section of the README; their designs should cite the sections.

| Filed number | Section |
| --- | --- |
| §1; §1(a) | Conventions ("Labelled tensors", "Operations"), 1.1 |
| §1(b) | 1.2 |
| §2 | 2.1 |
| §2(a) | 2.2 |
| §2(b) | 2.3, with the API of 2.1 |
| §2(c) | 2.1 (pull-backs) |
| §3; §3(a) | 3.1 |
| §3(b) | 3.5 |
| §3(c) | 3.2 |
| §3(d) | 3.3 |
| §3(e) | 3.4 |
| §4(a) | 4.1 |
| §4(b) | 4.2 |
| §4(c) | 5.1 |
| §4(d) | 5.3, with 5.2 |
| §5 | 4.3 |
| §6: S-adic approximations / certificates / existence | 6.1 / 6.2 / 6.5 |
| §7(a), §7(b) | 6.3(a), 6.3(b) |
| §8 | 6.4 |
| §9; §9(a) | 7.1 |
| §9: type classes and Ψ_φ; §9(b), §9(c) | 7.2 |
| §9(d) | 7.3 |
| §9: placed weighted tensors | 7.4 |
| §10: local restriction; §10(a) | 8.1 |
| §10: planar tensor families | 8.2 |
| §10: contractions | 8.3 |
| §10(b), §10(c) | 8.4(a), 8.4(b) |
| §10(d) | 8.5(a) |
| §10(e) | 8.5(c) |
| §10(f) | 8.5(b) |
| §10(g), §10(h) | 8.6(a), 8.6(b) |
| §11; §11(b) | 9.1 |
| §11: jump sets, cost, family of a path; §11(a) | 9.2 |
| §11: product families; §11(c) | 9.3 |
| §12(a) | 9.4 |
| §12(b) | 9.5 |
