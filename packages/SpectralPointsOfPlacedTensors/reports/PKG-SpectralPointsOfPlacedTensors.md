# Package report: PKG-SpectralPointsOfPlacedTensors

Files written:

- `packages/SpectralPointsOfPlacedTensors/README.md`
- `packages/SpectralPointsOfPlacedTensors/Suggested.lean`
- `packages/SpectralPointsOfPlacedTensors/metadata.toml`, with `topic = "math.CO"`, the topic of AsymptoticSpectra and BilinearComplexityAndBorderRank on main.
- `packages/SpectralPointsOfPlacedTensors/additions.json`, which is `{"additions": []}`. The accepted plan has no `gaps` entry, and the package found no missing supplier statement.

Unchanged files:

- `design/plan.json`.
- `sources.toml`. The README cites exactly its ten works (OAI26, OAI26lib, Str87, Str88, Str91, Fri21, CHNVZ25, CVZ23, CVZ19, SS07), with the same locators. `sources check` reports 0 problems.

No `needs-references.toml` was written.

The README is the accepted design written in package form. Every layer, target, Check and Example of the design is kept, except the duplicate 9.3(a) (see the duplication sweep). The list items went from 240 in the design to 245 in the package. Edits:

- **Summary.** The overview is rewritten. The headlines now carry the hypotheses of the Lean statements: at least two parties, a nonzero tensor in (R10), n ≥ 1 for the closed path, and nonempty S in the five laws. The four nearest roadmaps are named in the overview.
- **Conventions.** A new bullet, "Formal statements", gives the Lean conventions: tensors on finite sets of sites, `npowRec`, parties 0–3 of `Fin 4`, and the one headline not stated.
- **Lean names.** Each declaration of `Suggested.lean` is named at its section.
- **6.1.** A new bullet, "Grouped form", defines supplies and the upper price on grouped tensors and proves that the two readings agree.
- **8.1.** It now says how `firstIntrinsicVolume` computes V₁.
- **2.2 and 9.3.** These now cite Tau Ceti and Mathlib instead of restating.
- **Supplier contracts.** Six bullets were added: `Real.logb`, `convexHull`/`EuclideanSpace`/`stdOrthonormalBasis`, `measureSpaceOfInnerProductSpace`, `Matrix.kroneckerPi`, and the two Scope bullets. `TauCeti.AsymptoticSpectrum.map_zero` and `npowRec` joined existing bullets.

## Headline theorems

| headline (README) | status | Lean name |
| --- | --- | --- |
| Strict comparison in every Strassen preorder (2.1) | stated | `exists_le_unaryCast_mul_npowRec` |
| Border restriction over an extension field (3.3) | stated | `le_of_mem_zeroLocus_restrictions` |
| Every spectral point is at most the border rank (3.4) | stated | `le_borderRank` |
| Normalisation of prices (4.2) | stated | `IsPrice.normalisation` |
| (R10): upper price on two sites (6.4) | stated | `upperPrice_pair` |
| Half-perimeter width of a closed path (6.5) | stated | `isWidth_halfPerimeter` |
| Shared-bit price monotone (7.2(a)), intersecting submodular (7.3), triangle bound (7.4) | stated, as one theorem | `PriceSystem.sharedBitPrice_laws` |
| Copying inequality (7.2(b)) | not statable | needs the grouping of several legs at one site (1.1) |
| Five laws characterise W (8.3) | stated | `eq_firstIntrinsicVolume` |
| Four-point criterion (9.2) | stated | `hasCheapResolutions_iff` |

**Definitions.** These were added only to state the headlines, and all have real bodies:

- `IsNonzero`, `label`, `pad`;
- `IsPrice`, `PriceSystem`, `PriceSystem.sharedBitPrice`;
- `HasExactSupply`, `HasShortSupply`, `upperPrice`, `IsWidth`;
- `IsIntersectingSubmodular`, `firstIntrinsicVolume`, `HasCheapResolutions`.

There is no sorry'd data, no `set_option`, no `lemma`, and every declaration has explicit binders. The module docstring names the statement that is not statable.

**Not restated.** The consequence in 8.3, that a jointly convex shared-bit price on a convex set is W, is not restated. It is `PriceSystem.sharedBitPrice_laws` combined with `eq_firstIntrinsicVolume`, and the docstring says so.

## What the README could not support, and corrections

**The copying inequality 7.2(b) is not stated.** The inequality is about a placed tensor with several legs at one site and a copied leg. Putting several legs at one site is the grouping of 1.1, which encodes a product of index sets as one `Fin` type through `finPiFinEquiv`. Neither Mathlib nor Tau Ceti has it, and building it is a layer of API, not a definition fit for an acceptance file. The consequence of 7.2(b) that is used later, intersecting submodularity (7.3), is stated.

**The upper price is defined on grouped tensors.** The design defined supplies for placed tensors (T, x). The Lean definitions take a tensor on a finite set of sites, that is, T_x. The README's new "Grouped form" bullet in 6.1 sets UP(T, x) = UP(T_x) and proves that the two readings agree:

- grouping is a linear bijection of coordinates (1.3);
- the grouped tensor of a wire system is ≈ the product of its labels;
- (T^⊗n)_x and (T_x)^⊗n differ by an index permutation at each site;
- padding changes neither the supplies nor UP.

All rules (R1)–(R10) are unaffected.

**W is defined directly.** The supplier name `intrinsicVolume` (IntegralGeometryOfConvexBodies 1.2) is a roadmap name and is not at the pins. `firstIntrinsicVolume` therefore defines V₁ itself:

- it works in the linear span V of S, through `stdOrthonormalBasis`;
- it takes the coefficient of r^(d−1) in the Steiner polynomial r ↦ vol_d(conv S + r·B), found by Lagrange interpolation at r = 0, …, d;
- it divides that coefficient by κ_(d−1).

Its value is 0 when d = 0. This matches the Steiner definition of the supplier, and 8.1 now says so. The guard `1 ≤ d` is needed: without it, S = {0} would get the value 1 (coefficient of r⁰ of the constant 1, over κ₀ = 1).

**Names at the pins.** The following AsymptoticSpectra and BilinearComplexityAndBorderRank names are not at the pins: the duality theorem, `isStrassenPreorder_restrictLE`, `flatRank`, `mmTensor`, `wTensor`, and compactness of the spectrum. None of them is needed by a statement:

- 2.1 is stated for an abstract Tau Ceti Strassen preorder;
- the spectral points of restriction are written directly as `TauCeti.asymptoticSpectrum CoordTensor.restrictLE`;
- the border rank is Tau Ceti's `TauCeti.CoordTensor.borderRank`.

**Hypotheses kept to match the README, though weaker would do.** Each of these was checked:

- *`2 ≤ Fintype.card ι` in 3.4 and 4.2.* It is needed with no party at all. Over ℚ with no parties, the inclusion ℚ → ℝ is a spectral point and the scalar 1/2 has border rank 0 as a junk value. Likewise H = log₂ abs(c) is a price that vanishes on ⟨2⟩ = 1 but not on 2. With one party the conclusions hold: there the spectrum is empty, because ⟨2⟩ ≈ ⟨1⟩ against additivity, and every price vanishes on nonzero tensors.
- *`2 ≤ Fintype.card ι` in 3.3.* It is not needed for truth. With no party the Zariski closure of the single point S is S itself, and with one party the spectrum is empty.
- *`IsNonzero T` in `upperPrice_pair`.* It is not needed for truth: for the zero tensor both sides are 0, through the junk values tensorRank 0 = 0 and `Real.logb 2 0 = 0`.

All three hypotheses were kept so that the Lean generality equals the README's. The README defines spectral points on at least two parties and places only nonzero tensors in Layer 6.

## Review notes applied

- **REV~4 C01** (closing sentence of 5.1): applied. The sentence now reads "Formally a price system is a function on pairs of a finite set S and a tensor on the subtype of S, vanishing at zero tensors, vanishing identically when S has at most one point, and satisfying the two conditions." The Lean structure `PriceSystem` has the matching field, which states that the price is zero when S has at most one point.
- **REV~4 C02** (8.2 step 2): applied. The step now reads "Both maxima are support functions of triangles, the second a degenerate one".
- **REV~4 N01** (`target:4.2` missing from the plan record of 5.1): not applicable. `design/plan.json` stays as accepted. The README's *Needs* line of 5.1 already lists 4.1–4.4.
- **REV~4 human-review note** (compare 8.3 with OAI26lib's `DiagonalPriceLawsOn`): compared, and nothing was taken from it. That structure (OAI26lib, file EuclideanPrice.lean, lines 28–34) has five fields on a real normed space, with `Monotone δ` and intersecting submodularity required globally. `eq_firstIntrinsicVolume` instead:
  - assumes monotonicity and intersecting submodularity only on finite subsets of C;
  - writes joint convexity as one inequality over a nonempty finite set of pairs in C × C;
  - works in a real inner product space, which W needs.

  Its hypotheses are therefore weaker on δ outside C, and its wording is independent.

## Notions moved down from later roadmaps

None. Every supplier is on main: AsymptoticSpectra, BilinearComplexityAndBorderRank, IntegralGeometryOfConvexBodies and MeanWidthAndCauchyFormulas. This roadmap is line 491 of the merge order. No consumer cites 9.3: the only planned consumer, ArithmeticTensorPrices, cites 1.1–1.4, 4.1, 4.2, 5.1, 6.1, 6.2, 6.4, 8.1, 9.1 and 9.2, and their numbering is unchanged.

## Duplication sweep and ownership

Removals:

- **9.3(a), the tripod decomposition of a three-point pseudometric.** This is Mathlib's: `Metric.gromovProduct` with base point first, `Metric.gromovProduct_nonneg`, and `Metric.gromovProduct_add_gromovProduct₁₂` (d(x, y) = g_x + g_y). It is deleted as a statement, and 9.3 now cites it in a paragraph. The remaining statement about spectral points on three parties is the target 9.3. The Scope section lists the deferral.
- **2.2: "F(0) = 0 and F is constant on ≈-classes".** These are Tau Ceti's `TauCeti.AsymptoticSpectrum.map_zero` and `TauCeti.AsymptoticSpectrum.map_eq_of_antisymmRel`. The hypothesis 0 ⊕ 0 ≈ 0 of `map_zero` holds because both sides are the zero tensor. Both are now cited, not restated, and added to *Needs* and to the supplier contracts.

Searches with no second owner:

- *Roadmaps.* I searched main and the open roadmap pull requests at their heads with `roadmaps grep` for these terms: price system, placed tensor, upper price, intersecting submodular, border restriction, combinatorial degeneration, crossing tensor, first intrinsic volume, strict comparison, Positivstellensatz, asymptotic subrank, spectral point, binor, four-point and Zariski. The first eight have no match. The hits for the last seven are unrelated uses, such as the four-point condition of ContinuumRandomTrees 1.3 or Zariski topologies elsewhere.
- *Vocabulary overlaps.* The overlaps report finds no open pull request that changes this roadmap and no id cited here that a pull request drops. The closest in vocabulary are BilinearComplexityAndBorderRank, GroupTheoreticMatrixMultiplication, AsymptoticSpectra and LowRankRandomizedAndTensorApproximation. None owns these notions. BilinearComplexityAndBorderRank's `flatRank_le_borderRank` is the special case of `le_borderRank` for flattening ranks.
- *Pinned libraries.* I searched Mathlib and Tau Ceti for prices, placed tensors, intersecting submodularity and Steiner coefficients and found nothing. `TauCeti.IsSubmodular` is the all-pairs notion, which 7.1 compares with.

## Adversarial pass

| statement | instances tried | computed values | verdict |
| --- | --- | --- | --- |
| `IsNonzero` | zero tensor (all dims 0); ⟨1⟩ | no coordinates, so false; coordinate 1 ≠ 0, so true | right |
| `label` | {0, 1} on `Fin 2`, q = 2; {0}, q = 3; ∅ | dims (2, 2), identity matrix, rank 2; dims (3, 1), all ones, rank 1; all dims 1, coordinate 1, ≈ ⟨1⟩ | right |
| `pad` | {a} ⊆ {a, b}, T = (1, 2) at a | dims a ↦ 2, b ↦ 1, coordinates (1, 2) | right |
| `exists_le_unaryCast_mul_npowRec` | ℕ with ≤, a = 2, b = 3; n = 0; a = b | k = 1, 2ⁿ ≤ 3ⁿ; npowRec 0 = 1 ≤ k·1 needs k ≥ 1, which is included; a = b fails the strict hypothesis; the spectrum is nonempty (2.1 Check), so the statement is not vacuous | true |
| `le_of_mem_zeroLocus_restrictions` | E = K, T a restriction of S; E = `RatFunc ℚ`, S = ⟨2⟩, T = W; S = ⟨1⟩, T = ⟨2⟩ on two parties | T is in the set, so F T ≤ F S by monotonicity; F(W) ≤ 2 = flattening rank of W; restrictions of ⟨1⟩ are matrices of rank at most 1, cut out by det = 0, and det of the identity is 1, so the identity is not in the closure, consistent with F(⟨2⟩) = 2 > 1 | true |
| `le_borderRank` | ⟨r⟩; W; no parties | F = r = border rank; F(W) ≤ 2 = border rank; ℚ → ℝ at 1/2 against junk border rank 0 is false, hence `hι` | true |
| `IsPrice` | log₂ rank on two parties; average of two flattening ranks on three parties | monotone, ⊗-additive, rank(A + B) ≤ 2·max gives constant 1; T, U with ranks (N, 1), (1, N) give (log₂ N)/2 each against log₂ N for T + U, an unbounded gap, so no sum constant | right |
| `IsPrice.normalisation` | H = c·log₂ rank, c > 0; H = 0; no parties | H(⟨2⟩) = c, F = rank; first case; log₂ abs(c) over ℚ has H(1) = 0 and H(2) = 1, false without `hι` | true |
| `PriceSystem` | two points at distance ℓ, price ℓ·log₂ rank on the pair and 0 on at most one point | pad of a nonzero vector at a to {a, b} has rank 1, so 0 = 0; wire: ℓ·log₂ 2 = ℓ; zero tensors 0 | right |
| `PriceSystem.sharedBitPrice` | same system | δ{a, b} = ℓ, δ{a} = 0, δ∅ = 0 | right |
| `PriceSystem.sharedBitPrice_laws` | same system; cut model on {a, b, c}, A = {a} | monotone 0 ≤ 0 ≤ ℓ; A = {a}, B = {a, b}: ℓ + 0 ≤ 0 + ℓ; (a, a, b): 2ℓ ≤ 0 + ℓ + ℓ; cut model: 2·1 ≤ 1 + 0 + 1 | true |
| `HasExactSupply` | E_ab(q) on {a, b}; rank-one T | one wire (a, b, q), cost d(a, b)·log₂ q, T ≤ itself; empty list, product 1 = ⟨1⟩ | right |
| `HasShortSupply` | m = 1, f = T | 1 ≤ 2⁰, so an exact supply is a short supply with 0 bits | right |
| `upperPrice` | any T | the set lies in [0, ∞) and is nonempty by the format bound (R9), so `sInf` is not the junk value of ∅ | right |
| `IsWidth` | pair at distance 1 | width 1 by (R10) and 6.5 with n = 1 | right |
| `upperPrice_pair` | E_ab(2); rank-one T; d(a, b) = 0; a = b; zero T | d·log₂ 2 = d; 0; 0; {a} = {a, b}, rank 1, so 0 = 0; both sides 0 by junk values (hypothesis kept) | true |
| `isWidth_halfPerimeter` | n = 1; n = 2 | (d(a, b) + d(b, a))/2 = d(a, b), agreeing with (R10); half the perimeter of the triangle; the sum over `Fin n` covers edges i → i + 1 for i < n, and the closing edge is n → 0 | true |
| `IsIntersectingSubmodular` | subtree length in a metric tree; card | holds, and fails all-pairs submodularity on two leaves; modular | right |
| `firstIntrinsicVolume` | {0}; {0, e}; {p}, p ≠ 0; {0, e₁, e₂}; {e₁, e₂, e₃} in ℝ³ | d = 0, so 0; vol₁ = 1 + 2r, coefficient 1, κ₀ = 1, W = 1; vol₁ = 2r, W = 0; vol₂ = 1/2 + (2 + √2)r + πr², W = (2 + √2)/2, half the perimeter; span ℝ³, r² coefficient (π/2)·3√2, over κ₂ = π gives 3√2/2, half the perimeter | right |
| `eq_firstIntrinsicVolume` | δ = W; diameter; star tree; S = ∅ | W meets every hypothesis (8.3 Check); diameter breaks `hsub`, since √3 + 1 > 2; star breaks `hconv`; δ∅ = −1 meets every hypothesis while W(∅) = 0, hence `hS` | true |
| `HasCheapResolutions` | D = 1; formats | the exact resolution has 2^w terms ≤ 2^(w/1); X₁^⊗w has dimension 2^w at every party, the format of X_w | right |
| `hasCheapResolutions_iff` | cut models A = {0, 2}, {0, 1}, {0} (0-based) | 0 ≤ max; 1 + 1 ≤ max(0 + 0, 1 + 1); 1 + 0 ≤ max(1 + 0, 0 + 1); inequality direction d(0, 2) + d(1, 3) ≤ max(d(0, 1) + d(2, 3), d(1, 2) + d(3, 0)) matches 9.2 shifted by one | true |

**Routes checked by hand.** Besides these instances, the following routes of the stated headlines were rechecked:

- the (R10) cut integration, ∫ over ρ ∈ (0, D) of log₂ R_k, at most the cost;
- the 6.5 telescoping, where E becomes Σ(β_i − β₀)² on accepted configurations;
- both directions of 9.2;
- the profile count of 3.3, C(n + 3, n)³ = 64 at n = 1 for S = ⟨2⟩ and format (2, 2, 2).

## Elaboration

`lake env lean packages/SpectralPointsOfPlacedTensors/Suggested.lean`, run from the content directory, exits 0 in 3.2 s. It prints exactly 9 warnings, each "declaration uses `sorry`", at lines 97, 114, 128, 159, 240, 247, 268, 303 and 345, and no other message. Those are the nine theorems, in the order of the headline table above.

**Object files.** The three imported Tau Ceti modules have `.olean` files newer than their sources:

- `TauCeti.Algebra.Order.AsymptoticSpectrum.Spectrum`;
- `TauCeti.Algebra.Order.AsymptoticSpectrum.StrassenPreorder`;
- `TauCeti.LinearAlgebra.CoordTensor.BorderRank`.

The Tau Ceti checkout is clean at the manifest pin `f98bd9c3c2`, and Mathlib is at its pin `9a422c5b43`. Spectrum and BorderRank had no object files in the first run. They were built once then, with `lake build` of those two modules, and nothing else has been built since.

**Choosing the imports.** The import header was chosen with `#min_imports` plus `Mathlib.Analysis.InnerProductSpace.PiL2`. The full elaborated types, printed with `pp.explicit`, of `firstIntrinsicVolume`, `HasExactSupply` and three theorems are identical under that header and under a broader one.

**The disk refusal.** An earlier submission of this package was refused with "not elaborated — only 17 GB free on the state directory's disk; the targeted build that a `TauCeti.*` import needs wants 20 GB". The worker checks free space before its targeted build. That build runs whenever the file imports a `TauCeti.*` module, and the threshold is 20 × 10⁹ bytes. The refusal came from the environment, not from the file. Dropping the Tau Ceti imports would need stand-ins for the Strassen preorder, the asymptotic spectrum and border rank, which the rules forbid.

When this run started, `df -B1` showed 20 245 053 440 bytes free. At the last check it showed 20 167 184 384. Both are above the threshold, but the margin is under 0.2 GB and shrinks as other jobs write. If the disk falls below 20 × 10⁹ again before the worker's check, the same refusal will recur, and only a human freeing disk can clear it.

**Re-verification in this run.** This run checked again:

- *Main and pins.* The content repository's main is at `1508465`, the commit the citation and overlap reports were computed from. The pins are unchanged.
- *Ownership.* `roadmaps grep -i`, on main and at the heads of the open roadmap pull requests, finds no match for price system, upper price, intersecting submodular, placed tensor, first intrinsic volume, border restriction, shared-bit or crossing tensor. "Strict comparison" matches only ExactPenalties 1.1 (penalized objectives, unrelated) and an unrelated sentence of ClassicalArithmeticCompletion. "Half the perimeter" matches only IntegralGeometryOfConvexBodies' Checks of V₁ of the square and the disc, which this roadmap's 8.1 cites as the definition of V₁. AsymptoticSpectra on main owns the duality theorem (its 1.2), which 2.1 cites, and no strict comparison.
- *Citation leads.* `roadmaps resolve` lists two names found nowhere in the pinned libraries, `PriceSystem.sharedBitPrice` (README 5.1) and `PriceSystem.sharedBitPrice_laws` (README 7.3). Both are this roadmap's own declarations, at lines 199 and 268 of `Suggested.lean`.
- *Library leads.* Loogle's hits for `le_of_mem_zeroLocus_restrictions` are Mathlib's Nullstellensatz lemmas (`MvPolynomial.zeroLocus_vanishingIdeal_le`, `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` and the Galois connection). For `exists_le_unaryCast_mul_npowRec` they are the `npowRec` unfolding lemmas, and for `isWidth_halfPerimeter` lemmas about `Fin.last` and paths. None states a target. Every other declaration has no hit, and LeanSearch timed out on all of them.
- *Signature lead.* The signatures report flags `pad` as having lost `[Field K]`. This is right and harmless. `TauCeti.CoordTensor F ι` is a plain structure (`dim : ι → ℕ`, `coeff : (∀ p, Fin (dim p)) → F`), and padding uses no operation on coefficients, so `pad` is defined for every coefficient type. Every statement that uses it (the field `PriceSystem.price_pad`, `HasExactSupply`) carries `[Field K]` itself.
- *Docstring.* One docstring changed, with no change to any statement or line number. The docstring of `exists_le_unaryCast_mul_npowRec` cited only Fritz 2021, Corollary 2.18, "in its catalytic form" for a statement in power form. It now cites OpenAI 2026, Lemma 2.2, for the power form, as the README's 2.1 does, with Fritz's corollary as the catalytic form and Strassen 1988 for the duality. The README was not changed.
- *Checks run again.* `sources check` reports 0 problems. The worker's additions check (`package_problems`) reports 0 problems for `{"additions": []}` against a plan with no gaps. The dependency check and the scratch gate were run again on the final files (below).

## The `#check @` scratch file

A scratch copy of `Suggested.lean` with `#check @` for all 22 declarations and the two fields `PriceSystem.price_pad` and `PriceSystem.price_wire` was compared with the README statements, one by one. The comparison found:

- no binder lost;
- no instance captured by the wrong carrier;
- no implicit argument made unrecoverable.

Examples of what was confirmed:

- `IsWidth` takes K explicitly;
- `firstIntrinsicVolume` is `{E} → [NormedAddCommGroup E] → [InnerProductSpace ℝ E] → Finset E → ℝ`;
- `eq_firstIntrinsicVolume` quantifies δ explicitly after `Convex ℝ C`;
- `hasCheapResolutions_iff` takes K explicitly.

No change was needed.

**Library names in the README.** All 55 Mathlib and Tau Ceti names in the README were checked:

- 53 by `#check @` in a scratch file importing Mathlib and four Tau Ceti modules. 51 elaborate. `TauCeti.IsStrassenPreorder` and `TauCeti.isStrassenPreorder_le` failed only because the scratch file did not import their module, StrassenPreorder.lean, which `Suggested.lean` imports and uses; both were then confirmed in the pinned source.
- `TauCeti.asympLE` and `StrongDual.exists_unique_vectorMeasure_regular` were confirmed in the pinned source. Their modules have no object files, and none were built, to save disk.

## Checks

**Depcheck**, as given in the brief:

```
depcheck: 37 roadmaps, 141 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Full gate** on a scratch copy of the three files (README.md, Suggested.lean, metadata.toml):

```
gate SpectralPointsOfPlacedTensors: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

The only failure is `git`, because the scratch copy is not a repository.

**Other checks:**

- `roadmaps resolve`, run here on the final README, finds no cross-roadmap citation and no Lean name that is missing everywhere. Here it does not check library names, which were checked as above. The worker's run, which does check them, listed only the two declarations of `Suggested.lean` named in the Elaboration section.
- A text scan of the README found no TeX delimiters, no machine paths, no pull request numbers and no process words. The design's "The design fixes" in the Conventions now reads "This roadmap fixes".
- Every table row in this report has the same number of cells, with abs() written for absolute values.

**Disk.** At the last check, `df -B1` showed 20 167 184 384 bytes free on the state directory's disk, just above the worker's 20 × 10⁹ threshold (see the Elaboration section).
