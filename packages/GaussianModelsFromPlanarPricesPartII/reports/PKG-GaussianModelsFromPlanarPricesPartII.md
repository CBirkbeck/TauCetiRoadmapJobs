# PKG-GaussianModelsFromPlanarPricesPartII

Package of the accepted design of GaussianModelsFromPlanarPricesPartII: `packages/GaussianModelsFromPlanarPricesPartII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.PR"`, as EntropyProfilesAndGaussianModels), `additions.json` (`{"additions": []}`) and `sources.toml` (unchanged). `design/plan.json` is unchanged; its `gaps` list is empty, so there is no addition and no `additions/` folder.

## Headline theorems

| headline | README | status | Lean name |
| --- | --- | --- | --- |
| Gaussian functionals: tail law of a step | 1.3(a) | stated, with the existence of the step (1.1) | `IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq` |
| Gaussian functionals: two-step (quadrant) law | 1.3(b) | stated | `IsEuclideanGaussianFunctional.rel_inf_eq_of_isRayStep` |
| Sandwich theorem for additive functionals | 3.2 | stated | `exists_addMonoidHom_of_sandwich` |
| Existence of a binary model | 11.3 | stated | `exists_isBinaryModel` |
| Realisation theorem | 8.2 | not statable at the pins | lacks weighted type-class values and uniform dyadic samples (below) |
| Prime functionals of a realisation; binary model of a certificate | 11.1, first part of 11.2 | not statable at the pins | datum is a realisation of a flat, as for 8.2 |
| Product-formula inequality | 10.3 | not statable at the pins | lacks the grouping of legs at one point (below) |

Definitions added only to make these statable, each with a real body: `HeightTag` (tags, with the preorder `(c, h) ≤ (c', h')` iff `c = c'` and `h ≤ h'`), `IsTwoSidedRealisation` (the conclusion of RealisationOfMatrixRankFunctionals 8.3 as a property), `IsEuclideanGaussianFunctional` (README 1.2), `gaussianTail`, `IsRayStep` (README 1.1 for rays at height 0), `IsSubadditiveDoubling` and `LeWithin` (README 3.1), `SatisfiesModelClauses` (README 5.2, over every commutative ring, as Layer 5 is) and `IsBinaryModel` (README 11.2, its case over ℚ with the prime-defect axioms).

## What the README could not support in Lean

- **Realisation theorem (8.2), 11.1 and the first part of 11.2.** A realisation of a flat (8.1) carries (link), whose left side is the weighted type-class value Ψ of GaussianModelsFromPlanarPrices 7.2 at the encoded tensor of 7.3. Ψ is a supremum over type classes of Kronecker powers. At the pin, `TauCeti.CoordTensor`'s Kronecker product has dimension `s.dim p * t.dim p` and reads an index by `Fin.divNat`/`Fin.modNat` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`, the `Mul` instance), so a letter of `T^⊗n` is one index, not a word. Neither library has a type-class decomposition of tensor powers (searched in the three Tau Ceti files that mention `CoordTensor`, and in Mathlib). The encoded tensor also needs the uniform dyadic samples of GaussianModelsFromPlanarPrices 9.1, which neither library has, and that roadmap's companion file does not define them. Writing both from scratch would be the long ad hoc encoding the brief rules out. A realisation without (link) would be a weakened stand-in, so nothing is stated in its place.
- **Product-formula inequality (10.3).** Spreading (10.1) evaluates flats at copies whose legs sit at `y_v + k_b`, and these points coincide for some `k`. Example: `y_1 = 0`, `y_2 = (1, 0)`, `k_a = 0`, `k_b = (−1, 0)` gives two legs at the origin. Evaluating a flat there needs the grouping of legs (SpectralPointsOfPlacedTensors 1.1). The companion file of GaussianModelsFromPlanarPrices gives a flat only on tensors with one leg per point (`GroupedValuation`) and records the same lack for its 5.1 and 9.5. Restricting spreading to injective placements would weaken a hypothesis and so strengthen the theorem, which could make it false; it was not done.
- Both reasons are in the module docstring and in the README Conventions bullet "Formal statements".

## Corrections and changes against the design

- **C01 of the accepting review, applied.** The Conventions sentence on complete routes now begins "The routes of 1.1, 1.2, 2.1, 3.1, …". The routes of 1.1 and 1.2 name no step as the source's.
- **Opening overview tightened, 841 → 713 words.** The layer guide moved under `## How to read the build`, directly after the overview, as the brief allows. The five headline statements keep their full hypotheses, and those hypotheses are most of the remaining length. The overview has no Lean identifiers and no section locators.
- **New Conventions bullet "Formal statements".** It names the stated sections and their declarations, the restated supplier definitions, and why 8.2, 11.1, 11.2 (first part) and 10.3 are not stated.
- **"Lean:" sentences added** at 1.1, 1.2, 1.3, 3.1, 3.2, 5.2, 11.2 and 11.3.
- **Supplier contracts.** "From Mathlib" gained the library pieces the Lean statements use (`InnerProductSpace`/`inner`, `Real.rpow`, `Matrix.fromBlocks`, `CompleteLattice`/`OrderIso`, `ProbabilityTheory.uniformOn`, `Real.negMulLog`). "From Tau Ceti" now names `TauCeti.labelEntropy` (`InformationTheory/LabelEntropy.lean`), which the restated entropies use.
- Every target, Check and worked example of the design is kept; no statement of the design was changed.

## Notions moved down from later roadmaps

None.

- The model clauses (5.2) and binary models (11.2) are stated here, as the design placed them. Their second statement, in EntropyProfilesAndGaussianModelsPartII 3.1 (merge order 504, after this roadmap at 503), stays recorded in Scope ("Placed here, with a second statement elsewhere").
- Citing that section still produces the CYCLE the design rounds documented. The other roadmap's Scope bullet at its head (#7129) still reads "…neither this roadmap nor its suppliers construct, and which is planned for GaussianModelsFromPlanarPricesPartII" (its README line 1223). This was checked this run with `roadmaps show`.
- The Lean file formalises some notions from the prose of EntropyProfilesAndGaussianModels and ContinuousRankLatticesAndFiltrations: the binary alphabet, transport and the renaming group, nonnegative filtrations, column functionals and the column/prime-defect axioms, `colRankMap`, `generatedFamily` and `stepSet`. Their owners are those earlier roadmaps.
- The bodies are the same as in EntropyProfilesAndGaussianModelsPartII's companion file, so the consumers (ArithmeticGaussianGeometriesPartII and others) can identify a binary model with that roadmap's seed model on `Alphabet.binary`, clause by clause. The Lean docstring says so; the README does not name that roadmap there.

## Duplication sweep

The sweep was by object, over main, the open roadmap pull requests at their heads (`roadmaps grep`) and the pinned libraries.

- **Subadditive doubling functionals, comparison relations, the sandwich theorem.**
  - No roadmap has them.
  - In Mathlib, `exists_extension_of_le_sublinear` (`Analysis/Convex/Cone/Extension.lean`) is the Hahn–Banach input. The route cites it; it is not the theorem.
  - In Tau Ceti, `GrothendieckAddGroup` occurs only in K₀ and projection-monoid files, with no sandwich theorem.
- **Euclidean Gaussian functionals, Gaussian charts, steps of rays, limit functionals, enlargements, smoothed values.**
  - No roadmap states them.
  - "Gaussian chart" occurs only in RealisationOfMatrixRankFunctionals, where it leaves them to this roadmap.
  - The "limit functional" hits (FreeProbability, NoncommutativeIntegration, ArithmeticDynamics, EntropyProfilesAndGaussianModelsPartII 10.2 "Ultralimit functionals") are other objects.
- **Gaussian tail.** Tau Ceti has no Gaussian survival function: `Probability/Distributions/Gaussian/{Cdf,Quantile,CoordinateTails,OwensT,Norm}.lean` hold theorems only, and Mathlib has no tail function. So `gaussianTail` is a simple definition here.
- **Binary model.** The one shared object is EntropyProfilesAndGaussianModelsPartII 3.1, settled as above. The "binary model" hit in ExactPenalties is unrelated.
- **Name clash avoided.** LatticeSystemsWithRealScalingAndPlaces declares its own `IsRealisation`, a different object. The predicate here is named `IsTwoSidedRealisation`. The source's `structure Tag` (AAC26) is avoided by `HeightTag`.
- No proposed name is an AAC26 identifier: all ten own names were searched in the 481 cached AAC26 files.

**Removals: none.** No definition or theorem of the design exists elsewhere, apart from the settled second statement of binary models.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `gaussianTail` (Conventions, Normal laws) | σ = 0 with b = −1, 0, 1; σ = 1 with b = 0, 1 | {z : b ≤ 0·z} is ℝ for b ≤ 0 (value 1) and empty for b = 1 (value 0); P(Z ≥ 0) = 0.5, P(Z ≥ 1) = 0.1587 | agrees with tail(0, b) of the README | none |
| `HeightTag` order | E = ℝ: (0, 0) against (1, 0); (ξ, 0) against (ξ, 1) | incomparable, labels differ; (ξ, 0) ≤ (ξ, 1). The product order on ℝ × ℝ would give (0, 0) ≤ (1, 0) and force U(0, 0) ⊆ U(1, 0) | the plausible wrong model is excluded | none |
| `IsEuclideanGaussianFunctional`, pair value and shift laws | ξ = ζ; heights (0, 1) and (1, 0); ‖ξ − ζ‖ = 1 | 1; e ≈ 2.718 and e^(−1) ≈ 0.368 (1.2 Checks); e^(1/2) ≈ 1.6487, against e ≈ 2.718 for the kernel without 1/2 | holds; normalisation witness agrees | none |
| log-convexity fields | θ = 0, θ = 1; one value 0 | right side x^1·x′^0 = x, since `Real.rpow 0 0 = 1`; at θ = 1 it is x′; if x′ = 0 and 0 < θ ≤ 1 the right side is 0 | endpoints exact | none |
| `IsEuclideanGaussianFunctional` over the zero ring | R = 0 | (1 : Matrix Unit Unit R) = 0, so (zero) gives N = 0, against pair value 1 | no such functional exists; statements true and empty there. The README claims existence only over fields (4.2) | none |
| `IsRayStep` with 1.3(a) | ξ = 0, b = 1 and b = −1 | b = 1: sizes e^(−y) → 0, GLB K(0, 0), rel 0 = tail(0, 1); b = −1: members increase, GLB Y_0, rel 1 = tail(0, −1) | holds (1.3, first Check) | none |
| 1.3(a) against 1.1(c) | ‖ξ‖ = 1, b = 1 | 0.1587 ≤ inf over y of exp(−y + y²/2) = e^(−1/2) ≈ 0.6065 | consistent | none |
| 1.3(b), Lean form | η = ξ, ‖ξ‖ = 1 with p = 1 and with p = −1; orthonormal at a = b = 0; η = −ξ | (p, q, r) = (1, 1, 0) or (−1, −1, 0): both P(Z ≥ max(a, b)) = rel(St_max(a,b)) by (a); 1/4; 0 | the sign freedom in p, r is harmless: the law of (pZ₁, qZ₁ + rZ₂) depends only on p², pq, q² + r² | none |
| 1.3(b) at ξ = 0 | p = 0, any q, r with q² + r² = ‖η‖² | [a ≤ 0]·tail(‖η‖, b); the meet is St_b(η) for a ≤ 0 and B for a > 0 | holds | none |
| `IsTwoSidedRealisation` | μ = Unit, p = q = (1) | rel(U(c)^1, K(d)^1) = N(((d)), ((c)), (1)), the one-coordinate form 1.1 uses | same formula as the conclusion of RealisationOfMatrixRankFunctionals 8.3 at its head | none |
| `IsSubadditiveDoubling`, 3.1(a) | a = 0; ℕ with q(n) = n; q(n) = min(n, 1); max on ℕ² | q(0) = 2q(0) gives 0; linear; q(2) = 1 ≠ 2, excluded; q(1, 1) = 1 < 2 = q(1, 0) + q(0, 1), doubling but not additive | separates the README's Checks | none |
| `LeWithin` | (1, 1) against 0 on ℕ² with max; c = 0 and a = b | max(1 + u₁, 1 + u₂) = max(u₁, u₂) + 1, so c = 1 works and c = 0.5 fails at u = 0 (1 > 0.5); reflexive at c = 0 | least c = 1 (3.1 Checks) | none |
| 3.2, Lean form | L empty; ℕ, q(n) = n, B generated by (1, 2) | Σ w = 0, (H2) gives (d, 0) ∈ B, and the conclusion t ≤ 0 follows from (H1); without (H1), 2 ≤ Δ(1) = 1 is impossible, and (H1) fails, 2 > 1 | holds; (H1) needed | none |
| 3.2, ℕ² instance | q = max, B = {((a₁, a₂), (a₁ + a₂)/2)} | B forces Δ(1, 0), Δ(0, 1) ≥ 1/2; (1, 1) ≤_(q, 1) 0 forces Δ(1, 1) ≤ 1; so Δ = (a₁ + a₂)/2 | unique solution, satisfies both conclusions | none |
| `SatisfiesModelClauses` against README 5.2 | clause by clause; the ring | stated over every commutative ring R, as Layer 5 is, and used over ℚ by `IsBinaryModel`; mass one: rel(W, 0) = 1; (move): integer ρ × κ matrices as Fin m × Fin n; (normal) on nonnegative filtrations; (add) for disjoint I, I′; (prod): generated families, ContinuousRankLatticesAndFiltrations 13.3 read at its head | agree | none |
| `IsBinaryModel`, `exists_isBinaryModel` | W = 0; Θ = const_0 on every path | rel Unit ⊤ ⊥ = 0 ≠ 1, so mass one fails; const_0 has rank 1 at level 0 on F(π_({0})), where the chain law asks 1/2 (5.2 Checks) | not witnessed trivially; nonvacuous | none |
| Conventions, Routes (C01) | 1.1, 1.2 | 1.1 completes through ContinuousRankLatticesAndFiltrations 12.3, 10.3, 1.3; 1.2 through RealisationOfMatrixRankFunctionals 7.2, 7.6; neither names a step as the source's | sentence now exact | applied |
| "Formal statements": Kronecker letters merged | `Mul` instance of `TauCeti.CoordTensor` at the pin | dimension s.dim·t.dim, index read by divNat/modNat | claim true | none |
| "Formal statements": no grouping, type classes or dyadic samples | the three Tau Ceti files mentioning `CoordTensor`; Mathlib | no type-class decomposition, leg grouping or dyadic samples found | claim holds | none |
| Supplier contract lines (library names) | all 39 backticked library names of the README | each elaborates at the pin in a scratch `#check @` file, 0 errors. `inner` and `InnerProductSpace` are in `Analysis/InnerProductSpace/Defs.lean`, `CompleteLattice` in `Order/CompleteLattice/Defs.lean` | two file names corrected before submission | fixed |
| `exists_isBinaryModel` universe | W, L : Type | the README states no universe; a witness in `Type` is the strongest form of existence | agree | none |

**Binder check.** Every declaration of `Suggested.lean` carries its binders in its own signature; there is no `variable`. All 61 declarations went into one scratch file as `#check @name`, elaborated once, and each type was compared with its README statement. Nothing changed: in particular the inner product and norm binders of `IsEuclideanGaussianFunctional` and of both 1.3 theorems are present, and `IsRayStep` needs only `[AddCommGroup E] [Module ℝ E]`.

## Elaboration

- **Command.** `lake env lean` on the absolute path of `Suggested.lean`, from the content checkout: 1.4 s, 4 messages, all `declaration uses 'sorry'`. They are at the four theorems: lines 622, 640, 673 and 740 of the 749-line file. No other message.
- **Header.** `module`, then eight `public import`s:
  - `Mathlib.Analysis.InnerProductSpace.Basic`, `Mathlib.Analysis.SpecialFunctions.Log.NegMulLog`, `Mathlib.Analysis.SpecialFunctions.Pow.Real`, `Mathlib.Data.Matrix.Block`, `Mathlib.Order.CompletePartialOrder`, `Mathlib.Probability.Distributions.Gaussian.Real` and `Mathlib.Probability.UniformOn`;
  - `TauCeti.InformationTheory.LabelEntropy`.
- **Why this header.** The `#check @` output of all 61 declarations is identical under this header and under `public import Mathlib`, apart from line numbers. `#min_imports` suggested only `Mathlib.Order.CompletePartialOrder` and `Mathlib.Probability.Distributions.Gaussian.Real`. I did not trust that list (see "Notes for later rounds") and used the explicit one.
- **Object files.** The olean of `TauCeti.InformationTheory.LabelEntropy` is present in the pinned Tau Ceti build. 43.998 × 10⁹ B were free on the state disk at the end of the run, above the 20 × 10⁹ B line of the worker's targeted build.
- **Form.** No `set_option`, no sorry'd data, no `lemma`, and no import of another roadmap or package.

## Dependency check

```
depcheck: 42 roadmaps, 141 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The README names EntropyProfilesAndGaussianModelsPartII only in the opening overview, under `## Downstream consumers`, and in Scope prose with no supply word, as in the accepted design.

## Other checks

- **Full gate.** Run on a scratch copy `<scratch>/gatewt/TauCetiRoadmap/GaussianModelsFromPlanarPricesPartII/`: every count is 0, including readme-ids-missing, latex, statement-hygiene, imports, layer-ids and depcheck. The exception is `git=1` ("not a git repository"), which comes from the scratch copy.
- **Worker's checks, run locally.**
  - `board.file_problems` on README.md, Suggested.lean, metadata.toml, sources.toml and additions.json, with the deliverables allowed: `[]` for each.
  - `gates.manifest_text_problems` on sources.toml: `[]`.
  - `additions.package_problems(pkg, name, plan, content/TauCetiRoadmap)`: `[]`.
- **`roadmaps resolve` on the README.** Cross-roadmap citations found nowhere: none. Lean names found nowhere: none; library names are not checked on this host, which is why the scratch `#check @` file above checked them.
- **Overlaps.** `scratch/overlaps.md` lists no open pull request that changes this roadmap, drops an id it cites, or defines one only in a revision.
- **Ownership.** Checked against all open roadmap pull requests through `roadmaps grep`, which covers the 44 listed in `open-pull-requests.md` and the rest of the 414 heads; the supplier heads were read with `roadmaps show`.
- **Supplier Lean bodies.** The restated definitions were taken from the heads of RealisationOfMatrixRankFunctionals (#7014), ContinuousRankLatticesAndFiltrations (#6941), EntropyProfilesAndGaussianModels (#7099) and EntropyProfilesAndGaussianModelsPartII (#7129). The shared bodies were compared block by block, and every shared definition is identical across these files.
- **Sources.** `sources.toml` is unchanged: no new source is cited, and every locator is the design's AAC26 locator. No `needs-references.toml` was written.
- **Untrusted text.** Nothing suspicious was met in the issue, pull-request, roadmap or source text read.

## Notes for later rounds

- A citation of EntropyProfilesAndGaussianModelsPartII 3.1 from 5.2 or 11.2 becomes possible once that roadmap's Scope bullet drops "nor its suppliers", or declares this roadmap as its consumer.
- `#min_imports` proposes too short a header for this file. Keep the explicit eight-module header and compare `#check @` output after any change.
