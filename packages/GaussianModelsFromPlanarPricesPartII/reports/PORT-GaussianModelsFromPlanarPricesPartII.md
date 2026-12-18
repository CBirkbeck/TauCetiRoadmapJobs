# PORT-GaussianModelsFromPlanarPricesPartII

Branch `roadmap/gaussian-models-from-planar-prices-part-ii`, from main at 50e96f1. Head commit `7e633d154875995f4d4882c7450ba9234d6a2ebb`, with the message `GaussianModelsFromPlanarPricesPartII: roadmap (README, Suggested.lean, metadata)`. The commit adds only `TauCetiRoadmap/GaussianModelsFromPlanarPricesPartII/{README.md,Suggested.lean,metadata.toml}`: 3 files, 1684 insertions.

The source is the board package as it stands after the accepted review (REV-PKG~4, of 9435b88) and the two red-team rounds with their fix reports (FIX-RT~1, FIX-RT~2).

## Build

`lake build TauCetiRoadmap.GaussianModelsFromPlanarPricesPartII.Suggested`:

    Build completed successfully (6682 jobs).

There are 4 warnings, each `declaration uses 'sorry'`, at lines 619, 638, 672 and 739. There are no errors and no other warnings.

## Gate

    gate GaussianModelsFromPlanarPricesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

## Dependency check

    depcheck: 43 roadmaps, 150 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

## Draft pull request body

This roadmap continues GaussianModelsFromPlanarPrices, which ends with the Gaussian pair limit of planar product families, and builds from a flat a binary Gaussian model: a mass-one system over ℚ with a map from partition paths of the binary alphabet to its L² filtrations and a family of prime functionals. On nonnegative filtrations the map must be renaming invariant and satisfy the Gaussian chain law, additivity on disjoint coordinates, independence on disjoint coordinates and the prime-defect axioms. Such a model is the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII, and no other roadmap constructs one. The construction has two strands.

- **The first strand** is a tag functional on paths. It is the limit, along the hyperfilter on ℕ, of the exponential values of a flat on contractions of the planar families that encode the paths. The roadmap proves the tail and two-step laws of realisations of Euclidean Gaussian functionals: steps of rays have relative size P(‖ξ‖Z ≥ b), and meets of two steps the bivariate normal quadrant probability. These laws read L² filtrations off any realisation. Enlargements on disjoint coordinates then give independence, and a layer-cake identity links integrated column ranks to weighted type-class values of the flat. The outcome is the realisation theorem: every positively homogeneous flat over ℚ has a realisation.
- **The second strand** is ℓ-adically smoothed values of the flat, which measure how cheaply a tensor splits into pieces divisible by powers of ℓ. For the flat of a Liouville flat certificate they satisfy a product-formula inequality: Σ_(ℓ ∈ S) log ℓ·(F(T; y) − smoothed_ℓ(T)) ≤ h + j under a spreading hypothesis. A sandwich theorem for subadditive doubling functionals on commutative monoids, a Hahn–Banach separation on a Grothendieck group, turns these values into prime functionals.

Together the two strands make every Liouville flat certificate give a binary model, so a binary model exists. The companion Lean file states the tail and two-step laws, the sandwich theorem and the existence of a binary model. The realisation theorem and the product-formula inequality need weighted type-class values, uniform dyadic samples and grouped legs, which neither library has. The Alpöge–Anonymous–Claude Lean development is used for locators and outlined route steps only.

## Roadmaps this one depends on that are still pull requests

Roadmaps cited on needs lines and in Dependencies paragraphs:

- RealisationOfMatrixRankFunctionals (open).
- ContinuousRankLatticesAndFiltrations (open).
- ContinuousRankLatticesAndFiltrationsPartII (open).
- EntropyProfilesAndGaussianModels (open, in a pull request that also touches EntropyAndSourceCoding).
- GaussianModelsFromPlanarPrices. This one is not yet a pull request. It exists only as an accepted design on the board (`packages/GaussianModelsFromPlanarPrices/design/README.md`), with no package. The merge order lists it immediately before this roadmap. Every "GaussianModelsFromPlanarPrices §…" citation rests on the design's numbering, which I checked heading by heading (1.1–9.5 all present).

Other roadmaps named:

- SpectralPointsOfPlacedTensors (open) is named in prose only: the Conventions "Formal statements" bullet and the Lean docstring give the reason 10.3 is not statable. No needs line cites it.
- GaussianTailsAndOrthantProbabilities §2.4 is on main and is used by a Check only.
- EntropyProfilesAndGaussianModelsPartII and ArithmeticGaussianGeometriesPartII are open and later in the merge order. They are named only as consumers, in the overview and in Downstream consumers.

No cited id is dropped by an open pull request, and no open pull request changes this roadmap (the overlaps listing, confirmed).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the form:

- It states four headline theorems: `IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq`, `IsEuclideanGaussianFunctional.rel_inf_eq_of_isRayStep`, `exists_addMonoidHom_of_sandwich` and `exists_isBinaryModel`.
- Its other declarations are only the definitions these statements need: its own, and restated supplier definitions with the same bodies.
- It has no padding, no sorry'd data and no `set_option`.

The one Lean edit is the section comment `/-! ## Layer 5: The model clauses -/`, now `/-! ## Layer 5: Reading filtrations off a realisation -/`, so that it carries the README's layer title.

**Restated supplier definitions.** I compared them mechanically, declaration by declaration with comments and whitespace removed, against the companion files at the current heads:

- ContinuousRankLatticesAndFiltrations 6bd1b31;
- RealisationOfMatrixRankFunctionals dda98bc;
- EntropyProfilesAndGaussianModels e54258b;
- EntropyProfilesAndGaussianModelsPartII 7cc4237;
- ContinuousRankLatticesAndFiltrationsPartII 17e47b7.

There were 87 comparisons and all have identical bodies. No declaration here has the fully qualified name of a declaration in another roadmap: every one lives in `TauCetiRoadmap.GaussianModelsFromPlanarPricesPartII`.

**Signatures.** I put `#check @name` for all 60 declarations in one block at the end of the file, elaborated it once with the module build, and removed the block again (the file was restored byte for byte). The 60 elaborated types are identical to the recorded elaborated signatures. No binder was lost, and none can be, because the file has no `variable`. I compared the four theorem statements and `SatisfiesModelClauses` / `IsBinaryModel` with README 1.3, 3.2, 5.2, 11.2 and 11.3. The generality agrees: a commutative ring R and a real inner product space E for 1.3, every commutative ring for the model clauses, ℚ for binary models.

**Imports.** `#min_imports` (appended during the same probe) reports "Imports are minimal, but can be normalized". The normalised header would keep only:

- `Mathlib.Order.CompletePartialOrder`;
- `Mathlib.Probability.Distributions.Gaussian.Real`;
- `TauCeti.InformationTheory.LabelEntropy`.

I kept the package's eight imports. Each is a module the file uses (inner product spaces, `Real.negMulLog`, `Real.rpow`, `Matrix.fromBlocks`, `uniformOn`). The list names no roadmap module, no other package and no duplicate.

## Supplier replacements and duplication removals

None was needed; nothing was removed from either file.

**Library declarations.** Every declaration the README calls a supplier exists at the pin. I grepped each, including the four the first grep missed:

- `MeasureTheory.Measure.ext_of_complexMGF_eq` (Probability/Moments/ComplexMGF.lean:320);
- `Algebra.GrothendieckAddGroup`, the `to_additive` form of `Algebra.GrothendieckGroup` (GroupTheory/MonoidLocalization/GrothendieckGroup.lean);
- `Nat.hyperfilter_le_atTop` (Order/Filter/Ultrafilter/Basic.lean:108);
- `padicValRat.mul` (NumberTheory/Padics/PadicVal/Basic.lean:230).

**Tau Ceti.** `TauCeti.softMaximum` is `log(Σ exp(β·x_i))/β`, so at β = 1/G it is the quantity G·log Σ exp(x_j/G) of 9.1, as the contracts say. `TauCeti.sup'_le_softMaximum` and `TauCeti.labelEntropy` exist. Tau Ceti's `Analysis/Convex/Cone/Extension.lean` has Hahn–Banach extension and splitting lemmas but no sandwich theorem, so the README's "neither Mathlib nor Tau Ceti has it" holds.

**Duplication sweep by object.** I searched main and all 416 open heads with `roadmaps grep`, and read the 45 listed checkouts where relevant. The objects searched were: subadditive doubling, the sandwich theorem, Grothendieck group with Hahn–Banach, smoothed and regularised values, Euclidean Gaussian functionals, Gaussian charts, binary models, limit functionals, the product-formula inequality, exponential transforms, enlargements, Liouville flats, Fekete's lemma and Gaussian tails.

- *Binary models and the model clauses.* These are the one shared object. EntropyProfilesAndGaussianModelsPartII 3.1 states seed models on every countable alphabet, with binary models as the binary case, and its Scope says this roadmap "is planned to use the definition of a binary model (3.1), and to construct one". That roadmap is later in the merge order (504 against 503), so this roadmap is the owner. The Scope here already records the second statement. The citation in the other direction is that roadmap's matter. The accepted review put this to the human reviewers.
- *RealisationOfMatrixRankFunctionals* lists Euclidean tag functionals, Gaussian charts and the reading off of filtrations as not its own (its README line 1160), which agrees with Layers 1 and 5 here.
- *ArithmeticTensorPricesPartII* uses `exists_extension_of_le_sublinear` for the existence of a mean, a different statement from 3.2.
- *GaussianTailsAndOrthantProbabilities* (main) owns orthant probabilities. Here tail(σ, b) is notation (`gaussianTail`, the mass of a half-line under Mathlib's `gaussianReal`), and Sheppard's formula is cited from it (§2.4).
- The other matches are homonyms ("smoothed value" in the Iwasawa roadmaps, "ham sandwich theorem", "limit functional" in free probability and noncommutative integration).

**Ownership against open work.** This was checked against the open pull requests whose checkouts the brief gives, and against all open heads through `roadmaps grep`. The owners cited are as above, and no further owner was found.

## Review remarks (REV-PKG~4) and how they stand

- **C01 — applied.** The route detail of 6.3 now ends: "Positive homogeneity enters through the rescaling: in step 2, and in the source's proofs of the kill and mass bounds, the dominations and the layer cakes of step 3." 8.2's sentence "Positive homogeneity is used only in 6.3 and 7.3" stays, as the review says.
- **C02 — applied.** The first half (6.2 on 6.3's needs line and in Layer 6's Dependencies) was already applied by FIX-RT~2. The second half is applied here:
  - 7.3's needs line now reads "4.3; GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1 and 9.2; EntropyProfilesAndGaussianModels §8.1; Mathlib `Filter.hyperfilter`".
  - Layer 7's Dependencies now say "7.3 uses 4.3, GaussianModelsFromPlanarPrices §§…, and EntropyProfilesAndGaussianModels §8.1".
  - EntropyProfilesAndGaussianModels §8.1 at its head defines column systems and the unit-column condition, which is what 7.3's statement uses.
- **N01 — already applied** by FIX-RT~2. ArithmeticGaussianGeometriesPartII is no longer called planned. At its head, its 6.2(c) takes a binary seed model, and its Scope names this roadmap as the constructor.
- **N02 — no change needed.** FIX-RT~2 put RealisationOfMatrixRankFunctionals §7.6 on 1.1's own needs line, because 1.1's statement uses tags, which 7.6 defines. So 7.6 is not a Check-only use.

## Upstream-reviewer fixes

- **The opening overview was rewritten to the required shape.** The package had five headline bullets and 719 tokens. It now has four headlines: Gaussian functionals, the sandwich theorem, the product-formula inequality, and realisations and binary models, the old "Realisation" and "Binary models" bullets merged into one. It is about 530 words of prose (716 `wc` tokens, against a median of 636 for the overviews on main).
  - The first paragraph now also defines the model clauses, so that the realisation headline can name them.
  - The neighbours paragraph names the four suppliers and the consumer EntropyProfilesAndGaussianModelsPartII, one clause each.
  - Every hypothesis is the one the layers state: 1.3(a), (b) over a commutative ring; 3.2 with (H1), (H2); 10.3 with the spreading and slice hypotheses and W(y) ≤ G; 8.2, 11.2 and 11.3. No claim was added.
  - The ray step is now defined in the headline as "the greatest lower bound, over y ≥ 0, of the sum of the base subspace and the subspace realising the column tag (y·ξ, −y·b)", which is 1.1 at c = 0 and r₀ = 0. The old wording, "the meet … of the realising subspaces … together with the base subspace", could be read as a meet with the base subspace.
  - `## How to read the build` is kept as it stands.
- **The Layer 5 section comment in `Suggested.lean`** now carries the README's layer title (above).
- **Checked and kept:**
  - The two downstream consumers called "a planned roadmap" (RankDimensionComparisonAndPrimeVanishingPartIII and FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry) exist nowhere: not on main, in an open pull request, on the board or in the merge order. ArithmeticGaussianGeometriesPartII and the base design name them the same way, and main uses the same wording (AxKochenErshov, SymmetricGroupBlocks). The gate's residue check passes.
  - The pointers in Downstream consumers, Scope and the contracts say "above" where they point back.

## Cross-roadmap citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 | EntropyProfilesAndGaussianModels §8.1 | yes (head e54258b) | yes | column systems s = (v, x, β), the unit-column condition |
| 7.3 | GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1, 9.2 | yes (accepted design) | yes | unchanged; leg valuations, Ψ, placed weighted tensors, contractions, scaling law 8.6(b), samples, family of a path |
| 6.3 (route detail only) | none new | — | — | wording of where positive homogeneity enters |
| overview | GaussianModelsFromPlanarPrices, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations and Part II, EntropyProfilesAndGaussianModels, EntropyProfilesAndGaussianModelsPartII | yes | yes | prose, no ids |

**Other citations.** Every other section id cited from a supplier exists at the current heads. I listed the headings of each:

- RealisationOfMatrixRankFunctionals: 1.1, 1.3, 2.3, 3.1, 4.1, 4.2, 7.1, 7.2, 7.4, 7.6, 8.2, 8.3. I read 7.1–8.3 in full: 7.6 has tags, the shift law and N′(b, a, m) = N(−a, −b, mᵀ); 8.2 has the one-coordinate Check; 8.3 has realisation by a complete strict measured system.
- ContinuousRankLatticesAndFiltrations: 1.3, 3.1, 3.2, 4.1, 4.2, 7.1, 7.2, 9.1, 9.2, 9.4, 10.1–10.3, 12.3, 13.3.
- ContinuousRankLatticesAndFiltrationsPartII: 4.2, 7.2.
- EntropyProfilesAndGaussianModels: 1.1–1.3, 2.1, 3.1, 4.1–4.4, 5.1, 5.3–5.6, 7.1, 8.1–8.4, 9.1–9.3, 9.6, 10.1–10.3. I read 9.3 and 10.3: G(0, 0) = 0 gives the second Check of 7.2.
- SpectralPointsOfPlacedTensors: 1.1.
- GaussianTailsAndOrthantProbabilities §2.4 (main).
- GaussianModelsFromPlanarPrices design: 1.1–9.5. I read 9.1: I = {0}, j = 1 gives 2 samples, the second Check of 7.3.

`roadmaps resolve` on the ported README lists only "GaussianModelsFromPlanarPrices §§3.5", for the board-only reason above. All Lean names resolve.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Overview, Gaussian functionals (= 1.3(a), (b)) | ξ = 0; η = ξ, ‖ξ‖ = 1, a = b = 0; η = −ξ; orthonormal ξ, η | X = 0: P(0 ≥ a, Y ≥ b) = [a ≤ 0]·tail(‖η‖, b), the value of St_a(0) ∈ {A, B}; 1/2; 0; 1/4 | holds, agrees with 1.3's Checks | wording of the step (see above) |
| Overview, sandwich (= 3.2) | L = ∅; M = ℕ², q = max, B = {((a₁, a₂), (a₁ + a₂)/2)} | Σ w = 0, hypothesis (d, 0) ∈ B, conclusion t ≤ 0 on B = (H1); Δ(1, 0), Δ(0, 1) ≥ 1/2 and Δ(1, 1) ≤ 1 force Δ = (a₁ + a₂)/2 | holds | none |
| Overview, product formula (= 10.3) | T = (12), S = {2, 3}, j = 0, h = log 12 | 2·log 2 + log 3 = 2.48491 = log 12 = 2.48491 | holds, sharp | none |
| Overview, realisations and binary models (= 8.2, 11.2, 11.3) | const_0 as the map | passes (move), (add); step at level 0 of F(π_({0})) has rank 1 against tail(‖x‖, 0) = 1/2 | the clauses are not trivially met | none |
| 1.2(a) | heights (0, 1), (1, 0) | e = 2.71828, e^(−1) = 0.36788 | holds | none |
| 1.3, Checks | ‖ξ‖ = 1, b = 1; (c) at β = β′ = 0 | tail(1, 1) = 0.15866 < e^(−1/2) = 0.60653; 0.5 + 1.64872·0.84134 = 1.88714 | holds | none |
| 1.3 (Lean) | zero ring | (1 : Matrix Unit Unit R) = 0, `apply_zero` makes the pair value 0 ≠ exp(…) ≥ 1, so hN is impossible | vacuous there, as 1.2 says | none |
| 2.1 | f = 2·[β < −1] | V(a) = 2e^(−a); 2L·(−1/L) = −2 = ∫(2·[β < −1] − 2·[β < 0]) = −2 | holds | none |
| 3.1(a) | q = max on ℕ², a = (1, 0), n = 3 | q(3, 0) = 3 = 3·q(1, 0) | holds | none |
| 4.4, Check | F(π_({0})), ‖x‖² = log 2 | exp(log 2/2) = 1.41421 | holds | none |
| 5.1, Check | x = F(π_({0})) at levels 0 and 0.83255 | 1/2; P(Z ≥ 1) = 0.15866 | holds | none |
| 6.3, Check, and C01 | ‖x‖ = 1, b = 0, Ξ = 4 | exp(8)/4 = 745.24, floor 745 | holds | C01 applied |
| 7.1, 7.2, Checks | Id(zero, (β)); T(x, x, 0) | ∫ a·e^(aβ′)·[β′ ≤ β] = e^(aβ) = r(s; a); L·log e^(β/L) = β; ∫(tail(‖x‖, β) − [β < 0]) = E(‖x‖Z) = 0 = ϑ + G(0, ϑ) at ϑ = 0 | holds | none |
| 7.3, needs line | the statement's "column system with the unit-column condition" | defined in EntropyProfilesAndGaussianModels §8.1 at its head | the citation was missing | C02 applied |
| 7.3, Check | I = {0}, j = 1 | 2 samples (base 9.1, Check), correction L·log 2 = 0.69315·L | holds | none |
| 9.2(c), Checks | T = (12), ℓ = 2, c = 2, 3, 1/2, −4 | −3, −2, −1, −4 against −2 − 1, −2 − 0, −2 + 1, −2 − 2 | holds | none |
| 9.3 | two points at distance 1, G = 1 and G = 1/2 | δ·log 2 = 0.69315 ≤ G·log 2 = 0.69315; at G = 1/2, reg ≤ 0.34657 < 0.69315 = val, so the hypothesis fails | holds | none |
| 10.1, Check | one-leg tensor with q letters, W(k) > 0 | c·W(k) ≤ W(k)·log q iff c ≤ log q | holds | none |
| 10.3, S empty | T integral nonzero | some slice has ℓ¹ norm ≥ 1, so h ≥ 0 and 0 ≤ h + j | holds | none |
| 11.2, Check | ((1 1), (zero, zero), (0, 0)) and ((ℓ 1), (zero, zero), (1, 0)) | icr = 0 and 1; both have the unit column (1) | Δ_ℓ = icr fails (prime) | none |
| Lean context | all 60 declarations | no `variable`; every hypothesis is a binder of its declaration; the elaborated types are unchanged | holds | none |

## Unresolved

- **GaussianModelsFromPlanarPrices has no package and no pull request.** Its accepted design is the only text, and every citation of it rests on that design's numbering. This roadmap cannot merge before it. The worker should name it in the merge-order paragraph.
- **The binary-model definition has a second statement** in EntropyProfilesAndGaussianModelsPartII 3.1. That roadmap is open and later in the merge order. Under the merge order this roadmap owns the definition, and it is the other roadmap's text that should cite 11.2. This was left to the human reviewers by the accepted review, and is not changed here.
- **`#min_imports` would normalise the header to three modules.** I kept the eight modules the file uses; this is not a gate finding.
- No suspicious instructions were found in any text I read.


Pull request: #7258 (roadmap/gaussian-models-from-planar-prices-part-ii at 7e633d1)
