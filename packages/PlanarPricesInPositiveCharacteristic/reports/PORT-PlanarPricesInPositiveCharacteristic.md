# Port of PlanarPricesInPositiveCharacteristic

- Branch: `roadmap/planar-prices-in-positive-characteristic`, head `6c0fe817` ("PlanarPricesInPositiveCharacteristic: roadmap (README, Suggested.lean, metadata)"). It sits on top of `f8e56dc6`, the worker's commit that adds the supplier section ArithmeticTensorPrices §9.4. This port changes nothing outside `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/`.
- Build: `lake build TauCetiRoadmap.PlanarPricesInPositiveCharacteristic.Suggested` ends with `Build completed successfully (7002 jobs).` There are 6 warnings, and every one is `declaration uses 'sorry'` (lines 309, 322, 336, 345, 353 and 362, one for each theorem). There are no other warnings or errors.
- Gate: `gate PlanarPricesInPositiveCharacteristic: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`. It adds one note: "section check: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)".

## Draft pull request body

Adds the roadmap PlanarPricesInPositiveCharacteristic. ArithmeticTensorPricesPartII constructs a dual-test price on the plane whose wire pseudometric is the Euclidean distance, over every field of characteristic 0. Its route goes through number fields and does not reach positive characteristic. This roadmap proves the missing case.

- **No exact resolution modulo m.** It reads the diagonal argument of ArithmeticTensorPricesPartII modulo an integer m, and states the local certificates on port maps and the polygon calculus that the argument rests on in both readings. From this it proves that for every m ≥ 2 the crossing tensor has no exact resolution modulo m. In particular the crossing has no cheap resolutions over any 𝔽_p.
- **Planar dual-test prices in characteristic p.** It turns that obstruction into a non-tree dual-test price on four sites over 𝔽_p. It spreads that price over ℝ² and carries it to every field of characteristic p.
- **Over every field.** It passes from planar dual-test prices to price systems, local and geometric prices, and Euclidean spectral points on finite planar sets. The steps are joint convexity in the placement, the shared-bit price V₁ on convex subsets of real inner product spaces, and homogeneity of minimal prices.
- **The planar forms.** For each prime p it proves that five planar statements in characteristic p are equivalent, and that they hold.

## Roadmaps this one depends on that are still pull requests

- ArithmeticTensorPricesPartII. Cited sections: §§1.1, 2.3, 6.1, 6.2, 8.1, 8.4, 9.0, 9.2 and 9.3.
- SpectralPointsOfPlacedTensors. Cited sections: §§1.1–1.4, 4.1–4.4, 5.1, 5.2, 7.2–7.4, 8.1, 8.3 and 9.1–9.3.

Suppliers on main: ArithmeticTensorPrices (§§5.1, 8.1–8.5, 9.2, 9.3, and §9.4, the supplier addition already applied in `f8e56dc6`) and AsymptoticSpectra (§§3.1 and 3.2).

The overlaps report lists no open pull request that changes this roadmap and no cited id that an open pull request drops. So no citation here depends on the numbering of an open revision.

## What moved from the Lean file to the README

Nothing moved. The package's `Suggested.lean` already met the Lean form:

- it has six headline theorems: 3.3, 5.2, and 6.4(b), (c), (d) and (f);
- the docstring names every statement that cannot be written at the pins (the dual-test statements 4.3, 5.4, 6.1 and 6.4(a)) and the carrier each one lacks;
- there is no padding and no sorry'd data.

I made one change inside the file, and it changes no statement. `HasExactResolutionMod` is this roadmap's own definition (README 3.1), but it sat under the section comment "Carriers of the suppliers". I moved it to just below `/-! ## Layer 3: … -/`, ahead of `not_hasExactResolutionMod`.

`#min_imports` on the final file prints "Imports are minimal". The header is unchanged: `Mathlib.Analysis.SpecialFunctions.Log.Base` plus the three `TauCeti.*` modules for `CoordTensor`, `asymptoticSpectrum` and `intrinsicVolume`.

**Signatures.** I put `#check @name` for all 24 declarations into one scratch copy and elaborated it once with `lake env lean`; it exited 0. Each elaborated type matches its README statement:

- `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume` keeps `Convex ℝ C`, the field and `S.Nonempty`.
- `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` keeps `2 ≤ S.card`.
- `not_hasExactResolutionMod` keeps `2 ≤ m`.

The two leads in the signatures list are `pad` and `moveSites`, which lack `[Field K]` (and `moveSites` also lacks `[DecidableEq X]`). Their bodies only copy dimensions and coordinates, so they need neither; every use applies them at a field. Nothing changed.

## Supplier replacements and duplication removals

- **ArithmeticTensorPrices §9.4** (review C01, applied). The supplier addition is now on this branch, so the Needs lines cite it directly:
  - §1.4: "ArithmeticTensorPrices §8.4 and ArithmeticTensorPrices Layer 9 (its section on price systems as local prices)" → "ArithmeticTensorPrices §§8.4 and 9.4";
  - §5.1: "ArithmeticTensorPrices Layer 9 (its section …)" → "ArithmeticTensorPrices §9.4".

  The Layer 1 and Layer 5 Dependencies paragraphs already named §9.4.
- **Mathlib and Tau Ceti supplier names**, checked at the pins:
  - Mathlib: `Submodule.exists_dual_map_eq_bot_of_notMem` (`Mathlib/LinearAlgebra/Dual/Lemmas.lean:351`, quotient `Projective`), `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed` (`Mathlib/Topology/Compactness/Compact.lean:314`, `[Nonempty ι]`), `zorn_ge₀` (`Mathlib/Order/Zorn.lean:112`, the `to_dual` of `zorn_le₀`), `ZMod.castHom` (`Mathlib/Data/ZMod/Basic.lean:330`), `AlgebraicClosure` (`…/AlgebraicClosure.lean:127`), `NumberField` (`…/NumberField/Basic.lean:47`) and `AbsoluteValue.trivial` (`Mathlib/Algebra/Order/AbsoluteValue/Basic.lean:304`);
  - Tau Ceti: `TauCeti.CoordTensor` and `restrictLE` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99,251`), `TauCeti.asymptoticSpectrum` (`TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean:32`) and `TauCeti.intrinsicVolume` (`TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109`).

  All exist with the hypotheses the README states.
- **Restated supplier carriers.** The restated definitions are `IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem`, `PriceSystem.sharedBitPrice`, `firstIntrinsicVolume`, `HasCheapResolutions`, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`, `moveSites` and `IsGeometricPrice`. I compared their bodies with the Lean files of SpectralPointsOfPlacedTensors (head 811058e) and ArithmeticTensorPricesPartII (head 571f6d5):
  - they are verbatim apart from `label`, which takes `[Zero R] [One R]` instead of a field so that it also builds the crossing over ℤ;
  - all of them live in this roadmap's namespace, so no fully qualified name repeats one of another roadmap.
- **Duplication sweep, by object**, over main, the open roadmap pull requests (`roadmaps grep`), the sibling heads of #6991, #6836 and #7258, and the board packages GaussianModelsFromPlanarPrices, RankTestsAndBlockApproximation and DivisorClassesOnSurfacesOverFiniteFields. Nothing was removed.
  - "exact resolution modulo" and "residue reading" occur nowhere else.
  - The patch rule occurs only in ArithmeticTensorPricesPartII §8.1, in the dyadic reading, which is cited.
  - Dual-test prices are ArithmeticTensorPricesPartII §8.4 (cited), price systems SpectralPointsOfPlacedTensors §5.1 (cited), and local and geometric prices ArithmeticTensorPrices §§8.4–8.5 (cited).
  - The five-law characterisation of V₁ is SpectralPointsOfPlacedTensors §8.3. Its consequence for price systems assumes joint convexity; 5.2 removes that hypothesis through 5.1, so 5.2 is not a restatement.
  - The Scope of SpectralPointsOfPlacedTensors lists "convexity of prices along segments" and "the equivalences relating four-point defects and crossings to price systems on Euclidean spaces" as owned by no roadmap. 5.1 and Layer 6 own them here.
  - ArithmeticTensorPricesPartII's Lean file has `exists_priceSystem_sharedBitPrice_eq` and `not_hasCheapResolutions` with `[CharZero A]`. This roadmap's 6.4(c) and 6.4(f) are the every-field forms. Scope and ownership already records them as kept variants that cite ArithmeticTensorPricesPartII §§8.4(d) and 9.3 for characteristic 0.
  - GaussianModelsFromPlanarPricesPartII owns nothing stated here.
  - The RankTestsAndBlockApproximation package says it neither states nor uses planar price systems in prime characteristic, which agrees with the Downstream consumers entry.
- **Ownership against open work.** Checked against the open pull requests whose heads the brief gives, and against the board packages listed above. No other owner was found for Layers 1–6.

## Fixes made as an upstream reviewer

1. C01 of the accepted review, as above.
2. §3.1, the "Lean:" sentence. The Lean definition takes every natural m, while the README defines exact resolutions for m ≥ 1. I added: "at m = 0, outside the definition here, `ZMod 0` is ℤ and the condition asks for an equality over ℤ". README and Lean now state the same generality; the theorem 3.3 is unchanged (m ≥ 2).
3. Scope and ownership, the paragraph on 2.2 and 2.3. "in the library …" and "theorems of the library" became "in OAI26lib …" and "theorems of OAI26lib". In a Tau Ceti README "the library" otherwise reads as Tau Ceti or Mathlib, and this paragraph is far from the Conventions entry that defines the term.
4. Lean: `HasExactResolutionMod` moved under the Layer 3 section comment, as above.

The README was already in the target shape: `**Summary.**` overview, Conventions, Layers 1–6 each ending with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section moved.

`metadata.toml` is unchanged: `topic = "math.NT"`, `core = true`. That is right for a roadmap whose objects are tensors, asymptotic spectra and metric geometry, and it matches ArithmeticTensorPrices on main.

## Checks of the direction and the needs

```
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against be383f16f886 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Adversarial mathematics pass

The values were computed in a scratch script (`python3 -I`) and by hand. These rows cover the headline statements, the definitions they use, and the Checks whose numbers a reader could recompute. Earlier review rounds recorded the other Checks; I recomputed the ones listed here.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: tree-like, the witness | unit square 1, 2, 3, 4 in cyclic order | d(1,3)+d(2,4) = 2√2 ≈ 2.828; the other two sums are 2 and 2 | non-tree at the crossing pairing | none |
| Conventions: units | E_ab(4), sites at distance 3 | 3·log₂ 4 = 6 | agrees | none |
| 1.1, the hypothesis on K | over ℚ, c = 1, Q = {(1,5)}, t = (1,0); over 𝔽₃, f = (1,1) | integral f with abs ≤ 2 and f₁ + 5f₂ = 0: only (0,0). Over 𝔽₃: (1,1)·(1,5) = 6 ≡ 0 and (1,1)·t = 1 | a dual test is weaker than a span over ℚ and equal to it over 𝔽₃ | none |
| 1.4 and ArithmeticTensorPrices §9.4, soft maxima | two sites at distance 1; zero member; the Lean `softMax` | soft₁(0,0) = 1; soft₁(1,−∞) = 1; with value 0 at zero, soft₁(1,0) = 1.585; soft₂(2,0) = 3.170 | the value −∞ at zero is needed | none |
| `softMax` and `IsLocalPrice` at one site | S = {a}, W = 0 | soft₀ is the maximum; a nonzero vector costs 0 and a zero vector −∞ | consistent with `width_singleton` | none |
| `IsGeometricPrice`, `width_singleton` with W = `firstIntrinsicVolume` | {0} and {a} with a ≠ 0 in ℝ² | {0}: span of dimension 0 and j = 1 > 0, so V₁ = 0. {a}: span of dimension 1; Steiner interpolation at 0 and 1 is 0, 2, so 2ε, whose ε⁰ coefficient is 0, so V₁ = 0 | the predicate is satisfiable at points; no vacuity from W | none |
| `firstIntrinsicVolume` on ∅ (used in `exists_priceSystem_sharedBitPrice_eq` for every S) | S = ∅ | span ⊥, finrank 0, so the value is 0; δ(∅) = price at card 0 = 0 | 0 = 0 | none |
| 3.1, binor resolution (clause D = 1) | X₁ against Y₂ + ε₁₂ε₃₄ on all 16 coordinates, over ℤ, 𝔽₂, 𝔽₃ and ℤ/6 | 0 mismatches in each; ε is the wire 1–2 restricted by J = [[0,1],[−1,0]] at party 2 | 2^w terms with entries 0, ±1 | none |
| 3.1 / `HasExactResolutionMod` at m = 1 and m = 0 | the empty family | ZMod 1 is trivial, so n = 0 works. At m = 0 the condition is exact over ℤ | 3.3 needs m ≥ 2 (`hm`); m = 0 is now documented in the README | README §3.1 clause added |
| 3.1(b), the floor | w = 7, D = 2; all D ≤ 29, 2D ≤ w < 400 | 2^⌊7/2⌋ = 8, 2^3.5 = 11.31, 2^(7/4) = 3.364 ≤ 8; no violation of w/(2D) ≤ ⌊w/D⌋ | holds | none |
| 3.2, count and depth | K = 1, w = 1000, D = 3; all k ≤ w < 300, D ≤ 11; w = 17 | J = 17, k = 58, 9 + 166 = 175 ≤ 333; no violation of ⌊k/2D⌋ + ⌊w/2D⌋ ≤ ⌊w/D⌋; depth 278529, energy 139264 < 278529 | holds | none |
| 2.3(e), energy drop | N = 5, sites 0 < 1 < 2 < 3, k = 3, u = v = 1 | potentials 6, 6 / 4, 4, 4, 6; differences 4 = 2(c−b)(N−d+a) and 2 = 2(b−a)(d−c); 36 → 18 | drop 18 ≥ 3 | none |
| 2.3(c), thinness budget | N = 4, k = ⌊w/17⌋, w = 17, 100, 1000 | 1104 ≤ 1105, 6480 ≤ 6500, 64928 ≤ 65000 | holds | none |
| 2.2(e),(g), constants | a = 0, 1; mesoscopic T ≥ 1 | K = 1 and 9·1025^32768; 2·10^900+1 ≤ 10^902; 10^902+2 ≤ 10^905; 11·4096·10^905 + 10^902 + 3 ≤ 10^950 | holds | none |
| 2.5, final step | m = 1, 2, 3, 6 | min over z of abs(1 − mz): 0, 1, 1, 1, against 1/4 + 1/4 = 1/2 | contradiction exactly for m ≥ 2 | none |
| 4.2, bound D | o = (0,0), S = {o, (1,0)}, x = (2,0), y = (0,3) | r(y) = o (3 < √10 ≈ 3.162); ‖r(x)−r(y)‖ = 1 ≤ 2 + √13 + 3 ≈ 8.606 | holds | none |
| 5.1, joint convexity | wire with ends (0,0),(2,0) and (0,0),(0,2), t = 1/2 | fraction: ‖(2,0)−(1,1)‖ = √2 = ½·2√2; √2 ≈ 1.414 ≤ 2 | holds | none |
| 5.2 / `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume` | C = ∅; {c}; segment; square; triangle; tetrahedron | vacuous (no nonempty S); 0 = 0; length; 2; 3/2; 6(π − arccos ⅓)/2π = 1.8245 | normalisation agrees | none |
| 5.2, wrong model | triangle of side 1 with its centre, star tree | leg 1/√3 − ½ = 0.0774 > 0; star length 1 + 1/√3 = 1.5774 ≠ 1.5 | excluded by joint convexity | none |
| 5.3, homogeneity | triangle (0,0), (1,0), (0,1), a = ½ | (2 + √2)/2 = 1.7071 → 0.8536 | ratio ½ | none |
| 6.1, the scale in (P′)_p | two points; unit square with a = 2 | F(E(2)) = 2, so a = ℓ; side F = √2 = 1.414; diagonal F = 2^(√2/2) = 1.633 ≤ 2 | a ≥ diam S | none |
| 6.4(d) / `exists_spectralPoint_…` | S = {x, y} | V₁ = ‖x − y‖, F = matrix rank, ℓ·log₂ 2 = ℓ | consistent; `2 ≤ S.card` gives V₁ > 0 | none |
| 6.2(d) | half the Euclidean square | √2 ≈ 1.414 > 1 = ½ + ½ | non-tree | none |
| 6.4, consequences | criterion of SpectralPointsOfPlacedTensors §9.2 | (e) and (f) both hold, so both sides of the criterion fail over every field | consistent | none |
| `HasCheapResolutions`, direction of `restrictLE` | Tau Ceti definition (Basic.lean:251) | `s.restrictLE t`: s = (⊗A)·t, so the terms are restrictions of Y₁^u Y₂^v | correct direction | none |
| `asymptoticSpectrum` on `CoordTensor K S` | Tau Ceti `Add` (Basic.lean:132) and `Mul` (Basic.lean:142) | `+` is the direct sum (block placement) and `*` the Kronecker product, so members are spectral points | the carrier is the intended one | none |
| Route of 1.3, step 2, zero scale | δ(S₀) = 0 | SpectralPointsOfPlacedTensors §4.4 states "and zero otherwise" | covered by a cited section | none |

No statement was found false, vacuous or narrower than its source.

## Citation check of the cited supplier sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4, 5.1 | ArithmeticTensorPrices §9.4 | this branch (`f8e56dc6`); not on main at 8c9484b | yes | a price system with −∞ at zero tensors is a local price for the trivial absolute value at δ |
| 1.1–1.3, 4.1–4.3, 5.3, 6.1, 6.4 | ArithmeticTensorPricesPartII §8.4 | #6991 at 571f6d5 | yes | short elements outside number fields, (a) laws, (b) separation, (c) compactness, insertion and change of field, (d) characteristic 0 |
| 5.1 | ArithmeticTensorPricesPartII §1.1 | #6991 | yes | nonarchimedean v, width W, fractions on legs of dimension ≥ 2 |
| 3.3 and 6.3 (second routes) | ArithmeticTensorPricesPartII §§2.3(b), 9.2(b) | #6991 | yes | O_ℚ = ℤ → 𝔽_p; product formula at the identity |
| 6.2, 6.4 | ArithmeticTensorPricesPartII §9.3(a)–(c) | #6991 | yes | characteristic-0 counterparts |
| 5.2 | SpectralPointsOfPlacedTensors §8.3 | #6836 at 811058e | yes | convex C in any real inner product space; consequence for price systems given (i) |
| 1.3 | SpectralPointsOfPlacedTensors §4.4 | #6836 | yes | sum bound on subsets; zero scale gives zero |
| 3.1, 3.2 | ArithmeticTensorPrices §5.1 | main | yes | four-table contraction, load u + v |
| 6.1, 6.3 | AsymptoticSpectra §§3.1, 3.2 | main | yes | restriction spectrum; flattening ranks |

## Unresolved, and notes for the worker

- `roadmaps resolve` lists one lead: "94: ArithmeticTensorPrices §9.4: ArithmeticTensorPrices has no 9.4 (checked main, #5447, #7134)". That is the supplier addition in `f8e56dc6` on this branch. The resolver checked main at 8c9484b, which is newer than this checkout's base be383f1. ArithmeticTensorPrices there still ends Layer 9 at §9.3, so the id 9.4 has not been taken meanwhile.
- The accepted review's two questions for human reviewers remain open, and this port does not act on them. First, whether the maintainers' decision 1 covers the arbitrary-convex-subset form of 5.2. Second, the licence class of the OpenAI preprints, beyond the Apache-2.0 `lean/LICENSE` of the library.
- Downstream consumers names GaussianModelsFromPlanarPrices, RankTestsAndBlockApproximation and DivisorClassesOnSurfacesOverFiniteFields. These are board packages, not yet roadmaps on main or open pull requests. They appear only as consumers, in no Needs line and in no supplier contract.
- No untrusted text read during the port (package, reviews, supplier READMEs) contained instructions; nothing suspicious to quote.


Pull request: #7654 (roadmap/planar-prices-in-positive-characteristic at 6c0fe81)
