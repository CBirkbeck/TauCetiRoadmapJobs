# PORT-SpectralPointsOfPlacedTensors

- Branch: `roadmap/spectral-points-of-placed-tensors`, created from `5dcdba3`.
- Head commit: `0f8f2e474`, "SpectralPointsOfPlacedTensors: roadmap (README, Suggested.lean, metadata)".
- Folder: `TauCetiRoadmap/SpectralPointsOfPlacedTensors/` (`README.md`, `Suggested.lean`, `metadata.toml`). Nothing
  outside the folder changed.

## Build

`lake build TauCetiRoadmap.SpectralPointsOfPlacedTensors.Suggested`:

    Build completed successfully (7026 jobs).

9 warnings, all `declaration uses 'sorry'`, at lines 97, 114, 128, 159, 240, 247, 268, 296 and 338 of
`TauCetiRoadmap/SpectralPointsOfPlacedTensors/Suggested.lean`. There are no other warnings and no errors.

## Gate

    gate SpectralPointsOfPlacedTensors: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

## Dependency check

    depcheck: 36 roadmaps, 130 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. The roadmap is line 492 of the merge order.

## Draft pull request body

This PR adds the roadmap **SpectralPointsOfPlacedTensors**. It places the legs of tensors at the
sites of a pseudometric space and develops the part of the geometry of Strassen's asymptotic
spectrum that holds for every spectral point over every field. The tensor results are:

- strict comparison in every Strassen preorder, the power form aⁿ ≤ k·bⁿ of the duality theorem;
- border restriction over an arbitrary field extension, which gives the bound of every spectral
  point by border rank and Strassen's combinatorial degeneration of ⟨h, h, h⟩;
- the normalisation lemma, which identifies prices (monotone, ⊗-additive functions with a sum
  constant) with multiples of log₂ of spectral points.

On top of these it builds:

- price systems on pseudometric spaces;
- the upper price of a placed tensor, with its ten rules: the price is exact on two sites, and half
  the length of a closed path is a width of its points;
- the shared-bit laws: monotonicity, intersecting submodularity, the copying inequality and the
  triangle bound;
- a five-law characterisation of the first intrinsic volume of finite point sets in a convex set;
- the four-point criterion. The crossing tensor has cheap resolutions exactly when the wire
  pseudometric of every spectral point on four parties satisfies Gromov's four-point condition.

The roadmap extends AsymptoticSpectra and BilinearComplexityAndBorderRank toward geometry. It uses
IntegralGeometryOfConvexBodies and MeanWidthAndCauchyFormulas for intrinsic volumes. It is the base
on which the arithmetic price roadmaps ArithmeticTensorPrices and ArithmeticTensorPricesPartII
build.

## Roadmaps this one depends on that are still pull requests

None. The four suppliers are on main: AsymptoticSpectra, BilinearComplexityAndBorderRank,
IntegralGeometryOfConvexBodies and MeanWidthAndCauchyFormulas.

"Scope and ownership" also names three open-PR roadmaps, as non-owners of the four-point condition:
InjectiveMetricSpacesAndTightSpans, L1MetricsAndTheCutCone and HyperbolicGroups. They are not
suppliers. No `*Needs:*` line or contract cites them, and the dependency check finds no edge to them.

"Downstream consumers" names ArithmeticTensorPrices and ArithmeticTensorPricesPartII. They are board
packages later in the merge order (ArithmeticTensorPrices is line 493).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the form the brief asks for:

- every headline that is statable at the pins is stated;
- each definition it uses has a real body;
- it has no padding, no sorry'd data and no `set_option`.

The accepted review found the same. The only Lean change is the import header. `#min_imports`
reported "Imports are minimal, but can be normalized" and struck out
`Mathlib.Analysis.InnerProductSpace.PiL2`, which the other imports already provide. I removed that
line, and the file builds with the six remaining imports:

- `Mathlib.Analysis.SpecialFunctions.Log.Base`
- `Mathlib.RingTheory.Nullstellensatz`
- `TauCeti.Algebra.Order.AsymptoticSpectrum.Spectrum`
- `TauCeti.Algebra.Order.AsymptoticSpectrum.StrassenPreorder`
- `TauCeti.Geometry.Euclidean.IntegralGeometry.IntrinsicVolume`
- `TauCeti.LinearAlgebra.CoordTensor.BorderRank`

The copying inequality 7.2(b) is the one headline the file does not state. The module docstring
gives the reason: it needs the grouping of several legs at one site (README 1.1). I kept this
decision of the accepted review; see "Unresolved".

## Signature check

I appended `#check @name` for all 22 declarations, plus the fields `PriceSystem.price_pad` and
`PriceSystem.price_wire`, to the end of the module. I built it once with the command above,
compared each elaborated type with its README statement, and then removed the lines.

- All 22 types agree with the README, hypotheses and generality included.
- No section binder is lost. The one lead in the job's notes, `[Field K]` absent from `pad`, is
  harmless: the body of `pad` uses no field structure, and every declaration that uses `pad` carries
  `[Field K]` itself.
- Nothing changed as a result.

## Supplier replacements and duplication removals

None were needed, and nothing was removed.

**Suppliers.** Every supplier declaration the README names exists:

- Mathlib (pinned): every name under "From Mathlib", in the file given. `Metric.gromovProduct_add_gromovProduct₁₂` is in
  `Topology/MetricSpace/GromovProduct.lean`, line 76. `measureSpaceOfInnerProductSpace` is in
  `MeasureTheory/Measure/Haar/OfBasis.lean`, line 310. `linearIndependent_algebraMap_comp_iff` is in
  `LinearAlgebra/LinearIndependent/BaseChange.lean`, line 48, for a faithful algebra over a domain, as
  the contract says.
- Tau Ceti (pinned): every name under "From Tau Ceti". `TauCeti.AsymptoticSpectrum.map_zero` is at
  `Algebra/Order/AsymptoticSpectrum/Spectrum.lean`, line 70; `TauCeti.intrinsicVolume` at
  `Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`, line 109; and
  `StrongDual.exists_unique_vectorMeasure_regular` at `MeasureTheory/Integral/RieszMarkovKakutani/Dual.lean`, line 203.
- Roadmaps on main: every name under the four "From TauCetiRoadmap…" headings, in the section cited,
  in the supplier's README or `Suggested.lean`. Examples: `flatRank` and `mmTensor` (AsymptoticSpectra
  3.2 and 3.3); `IsBorderDecomp`, `flatRank_le_borderRank` and `wTensor` (BilinearComplexityAndBorderRank
  2.1–2.3); `intrinsicVolume_linearIsometry` and `surfaceArea_eq` (IntegralGeometryOfConvexBodies 1.3
  and 1.4); `realSupportFunction_spec` and `meanWidth_spec` (MeanWidthAndCauchyFormulas §1.1 and §3.1).
- `roadmaps resolve` on the ported README reports no citation and no Lean name that is found nowhere.

**Library duplication.** I grepped the pinned Tau Ceti by object:

- `Algebra/Order/AsymptoticSpectrum/` has the asymptotic preorder, cancellation, the one-step
  extension and the elementary values of spectral points. It has no duality theorem, no strict
  comparison and no degeneration bound.
- There is no price, placed tensor, upper price, intersecting submodularity or first intrinsic
  volume of finite sets.
- `GroupTheory/LambdaTree/ZeroHyperbolic.lean` and `Analysis/Convex/FourPoint.lean` are not Gromov's
  four-point condition on a real pseudometric: the first is 0-hyperbolicity of Λ-trees, the second
  the Monge four-point inequality.
- `TauCeti.AsymptoticSpectrum.nonneg` exists, but it assumes 0 ≤ a. The route of 2.1 proves
  nonnegativity without that assumption, so it is not a restatement.

**Duplication against roadmaps.** I ran `roadmaps grep` over main and the heads of all open roadmap
pull requests, searching by object: placed tensor, price system, upper price, intersecting
submodular, combinatorial degeneration, border restriction or degeneration at spectral points,
strict comparison or Positivstellensatz, triangle support functions, first intrinsic volume, the
four-point condition, tripod, and Gromov product. The only overlap of subject is the four-point
condition:

- ContinuumRandomTrees 1.3 (main) owns it for real trees.
- HyperbolicGroups §1.1 (open PR) owns it with a constant δ on pseudometric spaces.

This roadmap defines no four-point predicate and uses only an inequality between three numbers.
"Scope and ownership" already said so and named the other users; I added HyperbolicGroups to that
sentence. The "strict comparison" hits (ExactPenalties, SchemeKTheoryOperations and others) are
unrelated uses of the words. AsymptoticSpectra's scope lists border rank, degeneration and the
asymptotic subrank as not treated. BilinearComplexityAndBorderRank's flattening bound (2.2) is cited
in 3.4 as the special case and is not restated.

**Ownership against open PRs.** I checked it, by object, at the heads of all open roadmap pull
requests through `roadmaps grep`. No declaration of `Suggested.lean` shares the fully qualified name
of a declaration in another roadmap.

## Review remarks applied

The accepted review (REV-PKG) made three small corrections:

- **C01** (W through `TauCeti.intrinsicVolume`): already applied by the red-team repair FIX-RT~1.
- **C02** (the 8.3 Check without (i) lives on a non-convex set): already applied by FIX-RT~1.
- **C03** (7.2(b) should allow T to have other legs): it was **not** in the package, so I applied it
  here.
  - 7.2(b) now says that T has, among its legs, one marked leg of dimension q at each site of I, and
    that T may have further legs anywhere, including at I and at z.
  - Route step 2 says that h is the common index of the marked legs.
  - The second Check of 7.2 says that the marked legs of E_iz′(q) ⊗ Δ_I(q) are those of the label.
  - The route of 7.3 says that the legs of Δ_A(q) at I are marked and those at A ∖ I are further legs.
  - Both uses of (b) need this wide reading, and the route proves it.

## Fixes from the upstream read

1. **Overview** (the opening, as the brief asks):
   - I removed the inventory of Tau Ceti and Mathlib carriers.
   - Each neighbour now has a clause saying what it supplies.
   - "Price", "wire pseudometric", "shared-bit price", "price system" and "upper price" are defined
     in one sentence each.
   - "Width" no longer appears undefined: the upper-price headline is stated as the bound it means.
   - "Cheap exact resolutions" (a mix of two terms, 9.1 and 9.2) is now "cheap resolutions", with a
     parenthesis saying what it means.
   - The normalisation headline now has its hypothesis of at least two parties.
   - The guide says "below". Every claim in the overview is one the layers make.
   - Length: about 540 words of prose (the old overview had the same token count with less content).
2. **1.5 multiplexing**: I added "Let J be nonempty". With no party, restriction is equality and
   Δ_∅(m) is the scalar 1, so U₁ + U₂ ≤ T fails for U₁ = U₂ = T = 1 (2 ≠ 1). The Conventions define
   Δ_S only for nonempty S, so this was implicit; it is now stated.
3. **1.6 and 4.5, degenerate Checks**: "T^(C→u) = T" and "T^(B→u) = T" are now "≈ T". Grouping along
   the identity is ≈ T, not equal, under the fixed encodings (1.1, Functoriality).
4. **Downstream consumers**:
   - "Planned roadmaps" (process wording) is now a plain statement.
   - "AsymptoticSpectra could cite 2.1 here …" suggested that roadmaps on main cite a later one, which
     would be an upward edge. It now says which of their subjects this roadmap extends and that they
     do not depend on it.
   - "Exact supplier contracts" is now pointed to as "below".
5. **Scope and ownership**:
   - "A continuation of this roadmap would state them" is now "An extension stating them is a Part II
     of this roadmap", which is definite.
   - "The two planned roadmaps" now names ArithmeticTensorPrices and ArithmeticTensorPricesPartII.
   - HyperbolicGroups §1.1 is added to the users of the four-point condition. Its head was read: §1.1
     defines `Metric.IsHyperbolicWith X δ` on pseudometric spaces, with the distance form.
6. **`npowRec`**: it is Lean core (`Init/Data/Zero.lean`), not Mathlib. I corrected the "From Mathlib"
   contract line and the Conventions ("Formal statements").

`metadata.toml` is `topic = "math.CO"`, the same as AsymptoticSpectra, BilinearComplexityAndBorderRank
and MatroidOptimization on main. No `facades` key is set, since no Tau Ceti module realises the
roadmap yet.

## Adversarial pass (computed)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 grouping, sum non-example | padding σ of {1,2} into {1,2,3}, T = U = ⟨1⟩ | σ_*(T⊕U) = E_12(2), flattening rank across {3}: 1; σ_*T ⊕ σ_*U = ⟨2⟩ on 3 parties: 2 | as stated; the ≤ direction holds by the covector (1, 1) at the empty fibre | none |
| 1.2 labels | E_12(2) ⊗ E_23(2) across {1}, {2}, {3}; S = {a}; S = ∅ | 2, 2·2 = 4, 2; all-ones vector; dims 1, coeff 1 | as stated | none |
| 1.4(c) ordinary sums | e₀⊗e₀ + e₁⊗e₁; T₂ = −T₁ | ⟨2⟩ ≤ ⟨1⟩ ⊕ ⟨1⟩ ≈ ⟨2⟩; 0 ≤ anything | true | none |
| 1.5 multiplexing | J = ∅, m = 2, U₁ = U₂ = T = 1 | 2 vs T ⊗ Δ_∅(2) = 1, restriction = equality | false without J ≠ ∅ | "J nonempty" added |
| 1.6 slice restriction | E_bc(q), B = {b}, C = {c}; C = ∅; scalar 2 over ℤ | E_bc ≤ E_bu ⊗ E_uc by equating at u; T^(C→u) ≈ T, the other a vector; 2 is not a multiple of 4 | true over a field | "= T" → "≈ T" |
| 2.1 strict comparison | a = ⟨2⟩, b = ⟨3⟩ in ℕ; n = 0; c ≤ 0 | η = 1, r = 3, ℓ = 3: (ℓ+1)·2 = 8 ≤ 9 = ℓ·3; a⁰ = 1 ≤ k needs k ≥ 1; c ≤ 0 gives φ(c)² ≤ φ(0) = 0 | holds; k ≥ 1 stated | none |
| 2.1, empty spectrum | 1 ≲ 0 | 1 ≤ 2^f(1)·0 ≈ 0 contradicts `unaryCast_le_iff` | spectrum nonempty | none |
| 3.1(b) span lemma | a(t) = (1, t), u = (1, 0) over ℚ | e₀₀: 3 − 3 + 1 = 1; e₀₁: 3 − 6 + 3 = 0; e₁₁: 3 − 12 + 9 = 0 | true | none |
| 3.1(d) curve lemma | 𝔽₂, c(z) = (z, 1) | A = {(1,1)} closed; c(0) = (0,1) ∉ A | needs K infinite, as stated | none |
| 3.2 Check, W | ε⁻¹((e₀+εe₁)^⊗3 − e₀^⊗3) at ε = 0 | e₁₀₀ + e₀₁₀ + e₀₀₁; exchanging the third index gives (1,0,1), (0,1,1), (0,0,0) = supports of `wTensor` | true | none |
| 3.3 profile count | S = ⟨2⟩, T of format (2,2,2), n = 1 | C(1+3, 1)³ = 4³ = 64 | true | none |
| 3.4 no party | scalar 1/2 over ℚ; Tau Ceti `+` with no party adds scalars | φ = inclusion ℚ → ℝ additive and multiplicative, φ(1/2) = 1/2 > 0 = borderRank (sInf ∅) | the two-party hypothesis is needed and present | none |
| 3.5 weights and maxima | (i−q)² + 2(i−q)j + j² + 2jk + k² + 2k(i−q); h = 2, 3, 4, 5 | = (i+j+k−q)²; maxima 3, 7, 12, 19 = ⌈3h²/4⌉; h = 3 row 1,3,6,7,6,3,1; |Φ_(h−1)| = C(h+1, 2) | true | none |
| 4.1 non-examples | T = Σ e_i e₀ e_i, U = Σ e₀ e_j e_j, N = 2, char 0 and 2; square midlines | ranks (N,1), (1,N), sum (N,N); √2, √2 and 3 ≠ 2√2 | no sum constant, as stated | none |
| 4.2 normalisation | δ = 0; T = U = ⟨1⟩; bounds | 0 ≤ H ≤ H(⟨R(T)⟩) = 0; Σ C(n,k) = 2ⁿ; (F(T)+F(U))ⁿ/(n+1) ≤ F(T⊕U)ⁿ ≤ 2^(c(log₂(n+1)+1)/δ)(F(T)+F(U))ⁿ | holds | none |
| 4.3 tree bound | cut price, path crossing the cut once | δ(J) = 1 = path length 1 | equality case as stated | none |
| 4.4 sums | ⟨m⟩ = Σ eᵢ⊗eᵢ on two parties | log₂ m = log₂ Σ 2⁰ | bound attained | none |
| 5.1 `PriceSystem` | distance 0; value 7 at zero tensors; single point padded | zero system; excluded by the zero-tensor field; padded vector ≈ ⟨1⟩, price 0 = 0 | consistent | none |
| 5.2 finite models | single point S in the model | c·log₂ F(vector) = c·log₂ 1 = 0, matching the zero field | consistent | none |
| 6.1/6.4 `upperPrice_pair` | a = b; d = 0; integration over ρ | {a, a} one site: rank 1, log 0, dist 0, both 0; D·log₂ R_k ≤ cost because a wire crosses A_ρ on an interval of length ≤ d(s, t); n·D·log₂ rank ≤ rD + P | equality | none |
| 6.3 (R6) n ≥ 1 | E_ab(2), d = 1, p = 0 | 2ⁿ ≤ 2^(εn)·2^(εn) fails for ε < 1/2 | n ≥ 1 needed and stated | none |
| 6.3 (R8) Kraft | m = 2, ℓ = (1, 1) | multinomial·2^(−n) ≤ (1/2 + 1/2)ⁿ = 1; bound max + w | true | none |
| 6.5 `isWidth_halfPerimeter` | n = 2, q = 3, α = (1,0,2), β = (0,1,0); n = 1; all fᵢ equal | letters 1 = 0 + 1, 2 = 2 + 0, closing 0 = 0 accepted, E = 1 = Σ(βᵢ − β₀)²; L/2 = d(a, b); L = 0 and UP of a one-point label 0 | true; alphabet (q−1)(n+1) < (n+2)q | none |
| 6.5 telescoping | tᵢ = αᵢ + (i+1)βᵢ, t_(i+1) = tᵢ + β_(i+1) | Σβᵢ = α_n + (n+1)β_n − α₀; with β_n = β₀, Σ(βᵢ − β₀)² = E | true | none |
| 7.2(b) copying | exponents at max (g = q−1, h = 0, v₁ = q−1, vⱼ = 0); cut model I ⊆ A, z ∉ A; T = Δ_A(q) | sum 2r(q−1) = L − 1; 2·log₂ q = log₂ q + 1·log₂ q; T has legs at A ∖ I | true in the wide reading only | statement widened (C03) |
| 7.3 / 7.4 `sharedBitPrice_laws` | a = b = c; a = b ≠ c; cut A = {a}; ⟨h,h,h⟩ route | 0 ≤ 0; 2d(a,c) ≤ 0 + 2d(a,c); 2·1 ≤ 1 + 0 + 1; δ·log₂(h(h+1)/2) ≤ perimeter·log₂ h, divided by log₂ h → 2δ ≤ perimeter | holds | none |
| 8.1 `firstIntrinsicVolume` | {0, e} in d = 1 and d = 2; square; tetrahedron; cube | c₁·½ = 2·½ = 1; π·(1/π) = 1; 2; 6(π − arccos ⅓)/(2π) = 1.8245; 12·¼ = 3 | true | none |
| 8.2 density | D = 1; cos³θ; b(t) = E\|g+t\| | max and −min span ℝ²; (3cos θ + cos 3θ)/4 is not linear; b(0) = √(2/π) ≠ 0, b″ = 2φ, even derivatives of φ at 0 nonzero | true | none |
| 8.3 `eq_firstIntrinsicVolume` | diameter on the rhombus; star tree on {a,b,c,p}; tetrahedron; C a point | √3 + 1 > 2; 1 + 1/√3 ≈ 1.577 > 3/2, (iii) on {a,b,p}: 1.0774 = 1.0774; 3/2 + 3/2 − 1 = 2 > 1.8245; 0 = W({p}) | hypotheses needed as the Checks say | none |
| 9.1 binor identity | all 16 coordinates | (0000), (1111): 1 = 1 + 0; (0101), (1010): 1 = 0 + 1; (0110), (1001): 0 = 1 − 1; ten with x₁ = x₂ or x₃ = x₄: 0 = 0 + 0 | true over ℤ | none |
| 9.2 `hasCheapResolutions_iff` | cuts A = {1,3}, {1,2}, {1}; square; Lean indices | (0, ·, ·), (2, 0, 2), (1, 1, 1); 2√2 > 2; {0,2}, {1,3} ↔ d(1,3), d(2,4) | criterion consistent | none |
| 9.3 three sites | cut {a}; ⟨n,n,n⟩ | d = (1, 1, 0), s = 1, θ = (1, 0, 0); n^(2Σθ) = n² = flattening rank | true | none |

## Unresolved

- **The copying inequality 7.2(b) is not stated in `Suggested.lean`.** The module docstring says it
  needs the grouping of several legs at one site (README 1.1), which neither library has. The accepted
  review kept this. A red-team pass asked whether a grouped form could be stated: a tensor on sites
  with labelling maps `Fin (T.dim i) → Fin q` at the sites of I. The red-team repair answered that the
  form is equivalent up to ≈, and that whether this encoding is ad hoc is the author's decision. I
  agree with that analysis and add one point: when z is itself a site of T, the grouped form also
  needs the index at z split through `finProdFinEquiv`. With that, the statement becomes a long
  encoding of exactly the kind the brief rules out, so I kept the review's decision. Its consequence
  7.3 is stated.
- **For the human reviewers**, carried over from the package review:
  - 26 of the 45 source locators go to the unrefereed preprint OAI26.
  - 6.1–6.5, 9.1–9.2 and the convex-set form of 8.3 cite no published source; their routes are the
    README's own.
  - The licence notes on OAI26 and OAI26lib are unchanged.
- **Main has moved.** The citation resolver reports main at `36b51a2`; this branch was cut from
  `5dcdba3`. The overlap report for this roadmap lists no other pull request that changes it and no
  dropped id.
- **No suspicious instructions** were found in any text read.


Pull request: #6836 (roadmap/spectral-points-of-placed-tensors at 0f8f2e4)
