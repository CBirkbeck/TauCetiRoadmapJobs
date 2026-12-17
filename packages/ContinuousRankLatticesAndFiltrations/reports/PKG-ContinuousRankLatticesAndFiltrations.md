# Package report: PKG-ContinuousRankLatticesAndFiltrations

Files written:

- `packages/ContinuousRankLatticesAndFiltrations/README.md`
- `packages/ContinuousRankLatticesAndFiltrations/Suggested.lean`
- `packages/ContinuousRankLatticesAndFiltrations/metadata.toml`, with `topic = "math.RA"`. The roadmap is lattice theory first (arXiv math.RA covers lattices), and the topic is used by 11 folders on main.
- `packages/ContinuousRankLatticesAndFiltrations/additions.json`, which is `{"additions": []}`. The accepted plan has `gaps: []`, and the package found no missing supplier statement.
- `packages/ContinuousRankLatticesAndFiltrations/sources.toml`: only the AAC26 `version_note` changed. It now says which files were read and drops the filed-target wording ("named per final target in the brief", "status T2 and T3 (T5, T6, T7)"). The `cited_for` lists were already right. A scan of the README by section gives exactly those lists:
  - AAC26: 1.1–13.3 except 1.4;
  - Li21: 10.1;
  - Loc10: 1.1, 1.2.

Unchanged files: `design/plan.json`, `design/README.md`, `design/review.json`, and the earlier reports. No `needs-references.toml` was written.

The README is the accepted design in package form. It keeps:

- every layer (13);
- every target (47 `### k.n` sections);
- every **Checks.** block (47);
- every Example and the Dependencies section of each layer.

The numbering is unchanged, and the heading lists of the design and of the package are identical (`diff` of the `#` lines is empty). The edits:

- **Summary.** It is rewritten with two bullets, one per theory, and four headline bullets:
  - The headlines now state the survival-function theorem 4.1 for a general G and the superadditivity 8.2 for a supermodular degree. The design's Summary named only their consequences (the joint rank measure and the mixed-moment inequality).
  - The design's headline "rank–nullity holds for every matrix" is kept.
  - A "Four neighbours" paragraph names Tau Ceti, VonNeumannAlgebras, CopulasAndDependenceBounds and ContinuousRankLatticesAndFiltrationsPartII.
- **Conventions.**
  - The matrix-action bullet names `matrixAct` and says where `Matrix.mulVec` agrees with it.
  - The Routes bullet describes 11.5(a) as it now reads (C04).
  - The Sources bullet adds that no Lean name of the companion file is an AAC26 identifier.
  - A new bullet, "Formal statements", gives the Lean conventions. It says how the complete-lattice structure is taken, that D is indexed by all types with axioms for finite ones, that maps and relations are total with conditions on distinguished submodules, and that the other targets are not restated in Lean.
  - The table "Numbering used by ContinuousRankLatticesAndFiltrationsPartII" is gone (correction 1 below).
- **Lean names.** Each declaration of `Suggested.lean` is named at its section in a "Lean:" sentence, at 1.1 (two), 1.2(b), 1.3(c), 1.3(d), 3.1, 4.1, 4.2, 5.1(b), 5.3, 6.2, 6.4(a), 7.1, the Layer 8 introduction, 8.2, 8.3, 9.1, 9.3, 10.1, 10.2, 10.3 and 11.2.
- **10.1.** The completeness clause reads "has some B ∈ Sub(ι)". The bound must be distinguished, as everywhere else in the section and in the source, where B ranges over the distinguished subspaces (AAC26 MeasuredSubmoduleSystem line 27).
- **Locators.** C01 and C02 are applied at 9.2, 9.4, 12.1, 12.2 and 12.3. ComapAlgebraMap.lean is added at 4.1 and MemLpGtMeasure.lean at 4.3.
- **11.5(a).** The route now has three cases (C04).
- **12.5 Check.** It now reads "Rank distances are half-integers, so the family is closed" (C05).
- **Timeless wording.** Part II and the later siblings are named as the roadmaps the objects belong to (C03; see the note there).
- **Downstream consumers.** The section is rewritten:
  - the sections ContinuousRankLatticesAndFiltrationsPartII cites, by number;
  - LatticeSystemsWithRealScalingAndPlaces and RealisationOfMatrixRankFunctionals, with the sections the latter's target cites;
  - the existing roadmaps that could cite results.
- **Supplier contracts.** The Mathlib names the Lean file uses were added, each with its file at the pin: `IsLUB`, `IsGLB`, `DirectedOn`, `Sublattice`, `Subtype.boundedOrder`, `MetricSpace`, `ContinuousWithinAt`, `Real.sqrt`, `MeasureTheory.IsFiniteMeasure`, `MeasureTheory.Measure.map`, `Matrix.mulVec` and `Submodule.comap_zero`.

## Headline theorems

All headlines are statable at the pins, and all are stated.

| headline (README Summary) | section | status | Lean name |
| --- | --- | --- | --- |
| A real-valued lattice is modular | 1.1 | stated | `IsRealValuedLattice.isModularLattice` |
| rd is a metric | 1.2(b) | stated (existence of a `MetricSpace` with dist = rd) | `IsRealValuedLattice.exists_metricSpace` |
| rd is complete | 1.3(c) | stated (instance binder + `hd`) | `IsRealValuedLattice.completeSpace` |
| every subset of a continuous rank lattice has a join | 1.3(d) | stated | `IsContinuousRankLattice.exists_isLUB` |
| meets distribute over directed joins, and dually | 1.3(d) | stated | `IsContinuousRankLattice.isLUB_inf_image`, `IsContinuousRankLattice.isGLB_sup_image` |
| bivariate survival functions are quadrant functions of exactly one finite measure | 4.1 | stated | `existsUnique_measure_Ici_prod_Ici` |
| the joint rank measure exists and is unique | 4.2 | stated | `existsUnique_isJointRankMeasure` |
| d² = ∫ (s − t)² dν | 5.1(b) | stated | `filtrationDist_sq_eq_integral` |
| d is a metric | 5.3 | stated | `exists_metricSpace_filtrationDist` |
| complete, finite-step filtrations dense | 6.2, 6.4(a) | stated together | `completeSpace_and_dense_finite_range` |
| sup-convolution is an L² filtration with image measures | 7.1 | stated | `isSquareIntegrableFiltration_supConv` |
| superadditivity of ID_deg | 8.2 | stated | `degreeIntegral_add_le` |
| M(z, x) + M(z, y) ≤ M(z, x ∗ y) | 8.3 | stated | `integral_mul_add_integral_mul_le` |
| Sub(ι) is a continuous rank lattice of total rank card(ι)·mass | 10.3 | stated | `IsFiniteMassSystem.isContinuousRankLattice` |
| rank–nullity | 10.2 | stated | `IsFiniteMassSystem.rel_map_bot_add_rel_inf_ker` |
| congruence preorders are kernels of surjective morphisms | 11.2 | stated | `exists_surjective_isSystemHom` |

The definitions behind them, all with real bodies:

- predicates: `IsRealValuedLattice`, `IsContinuousRankLattice`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `IsSubmoduleSystem`, `IsSystemHom`, `IsCongruencePreorder`, `IsMeasuredSystem`, `IsFiniteMassSystem`;
- functions: `rankDist`, `relRank`, `filtrationDist`, `supConv`, `degreeIntegral`, `matrixAct`;
- the type `SquareIntegrableFiltration`;
- the sublattice `distLattice`, with a `BoundedOrder` instance proved in full: ⊤ is the preimage of 0 under the zero matrix.

## What the README could not support, and corrections

The README supports every headline. Nothing was moved out and nothing was weakened. The corrections:

1. **The table of filed numbers is gone.** The design's Conventions had a table "Numbering used by ContinuousRankLatticesAndFiltrationsPartII", from Part II's filed §§1–14 to the sections here. Part II's design now cites this roadmap by its own numbers: its supplier contract lists 1.3(b), (c), 1.4(b), 3.1–3.4, 4.2–4.4, 5.1, 5.3, 6.2, 6.4, 7.1, 7.2, 8.1, 8.3, 10.3, 12.1 and 11.4. The other two consumers name design numbers too: the LatticeSystemsWithRealScalingAndPlaces target ("CRL k.n") and the RealisationOfMatrixRankFunctionals target (9.2, 9.4(a), 10.1, 11.5(a), 11.6, 12.3). The table's title would be false in the package, and the numbers it translated are not used by any consumer, so it was dropped. The design copy keeps it. Downstream consumers now lists Part II's citations by section, and N01 is moot.
2. **Summary headlines.** The design's Summary gave the joint rank measure and the mixed-moment inequality, and its rank–nullity clause. The package Summary also states 4.1 for a general G and 8.2 for a supermodular degree. Those are statements of the design's targets, now headlines because the Lean file states them. Rank–nullity stays a headline and is stated in Lean.
3. **C03 wording.** The review asked for "planned for ContinuousRankLatticesAndFiltrationsPartII" and "will cite". The brief forbids "planned" and future wording, so the text says that the objects lie outside this roadmap and "belong to ContinuousRankLatticesAndFiltrationsPartII, which continues it". The first two later-sibling items are attributed to LatticeSystemsWithRealScalingAndPlaces and RealisationOfMatrixRankFunctionals, whose targets claim them. Part II is now a board package with a design under review, and the two siblings are filed targets on the board.
4. **C01 and `design/plan.json`.** The review says the `locator.where` entries of targets 9.4 and 12.2 in `design/plan.json` carry the same clauses as the README did. The brief keeps `design/plan.json` as accepted, so it was not edited. The README is corrected, and the plan's two clauses ("the normal form (a) … are this roadmap's", "the relative size and the finite-mass statement are this roadmap's") are out of date.
5. **10.2, generality.** Rank–nullity is stated, as in the README, for finite-mass systems. The route of 10.2 uses only axioms (ii)–(iv), so it holds in every measured system. The Lean statement follows the README.

## Review notes applied

- **REV-DESIGN~2 C01** (9.4, 12.2): applied.
  - 9.4 now reads "SS/MeasuredSystems/SystemsOfSubmodules.lean for the inductively generated family, SS/MeasuredSystems/SizeBound.lean for the normal form (a); the description (b) of the least system is this roadmap's". I confirmed the normal form at AAC26 SizeBound line 21.
  - 12.2 now cites FiniteMassSubmoduleSystemLaxHom.lean for the finite-mass product with the summed relative size (AAC26 FiniteMassSubmoduleSystemLaxHom lines 172–177).
- **C02** (9.2, 12.1, 12.3, plus 4.1, 4.3): applied.
  - 9.2: SystemsOfSubmodules.lean for products, powers and column images (lines 57–67); SizeBound.lean dropped.
  - 12.1: FiniteMassSubmoduleSystemSub.lean (lines 99–119) and ComapSubmodule2.lean (lines 36–52).
  - 12.3: FiniteMassSubmoduleSystemLaxHom.lean (lines 34–62) over ProductSubmodules.lean, and IccSub.lean for κ = 1.
  - 4.1: ComapAlgebraMap.lean (line 97) for the coupling.
  - 4.3: MemLpGtMeasure.lean (lines 46–69) for (a) and (b).
- **C03**: applied in timeless form (correction 3).
- **C04** (11.5(a)): applied. Let t be the intersection of the countable family. The route now splits three cases:
  - t ∉ 𝒰: intersect with the complement of t;
  - t ∈ 𝒰 and 𝒰 not closed under countable intersections: take a family with empty intersection;
  - the diagonal choice of 11.4 then finishes both, and only this step is outlined;
  - t ∈ 𝒰 and 𝒰 closed under countable intersections: the coordinatewise bounds from completeness of the M_i work, as in the first case of 11.4.

  The Routes bullet of the Conventions says the last case is complete.
- **C05** (12.5): applied verbatim.
- **N01**: moot, because the table is gone (correction 1).

## Notions moved down from later roadmaps

None. The only roadmap supplier is VonNeumannAlgebras, which is on main at merge-order line 5, before this roadmap. Its Layer 2, V4.Normality, Layer 5 and V5.LatticeFinite are on main with the content cited (table below). No later roadmap defines anything this one uses. Part II and the two later siblings consume this roadmap and supply nothing to it.

## Duplication sweep and ownership

No removals. The sweep was by object, on main and the open roadmap pull requests (`roadmaps grep -i --readme-only`):

- "Sylvester rank", "2-increasing", "L² filtration", "joint rank measure", "sup-convolution": no match.
- "submodule system": only PadicFamilies (open-submodule systems, a different notion).
- "continuous rank": only a Galois "continuous rank-two".
- "survival function": only univariate survival functions (AgeingClasses, PointProcessLikelihood, GaussianTailsAndOrthantProbabilities).
- "bivariate distribution function": only GaussianTailsAndOrthantProbabilities, for the Gaussian case.
- "von Neumann regular ring": CommRingFactorizationSystems and NoncommutativeFlatness, without rank functions.
- CopulasAndDependenceBounds says in its scope that it leaves aside the characterisation of copulas as grounded d-increasing functions, which is the function level of 4.1.
- Pinned libraries:
  - Mathlib has no bivariate Stieltjes measure and no Sylvester rank function.
  - Tau Ceti's `TauCeti.RankDegree` uses ℕ-valued ranks, and the README cites it as a source of examples.
  - Tau Ceti `Order/ModularLattice/Basic.lean` is about Krull dimension.
  - Tau Ceti `Algebra/Algebra/Sylvester.lean` is the Sylvester matrix equation.

`roadmaps overlaps` on the package README, computed from main d805c5e and the heads of 391 open roadmap pull requests, reports "None" in every section: no pull request changes this roadmap, no cited id is dropped, and no close vocabulary on main or open.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4(c) | VonNeumannAlgebras Layer 2: complete projection lattice, Vigier's theorem with sup = strong limit, Kaplansky's parallelogram law | on main, README Layer 2 | yes | — |
| 1.4(c) | VonNeumannAlgebras V4.Normality: normal functionals, tracial predicate | on main | yes | — |
| 1.4(c) | VonNeumannAlgebras Layer 5: faithful normal tracial state of a II₁ factor, trace values filling [0, 1] | on main; its Suggested.lean declares exists_faithful_tracialState | yes | named in prose, not backticked |
| Scope | VonNeumannAlgebras V5.LatticeFinite: P(M) modular iff M finite | on main | yes | comparison only; 1.4(c) derives modularity from 1.1 |
| 1.2, 1.4(b), Checks of 3–7 | Tau Ceti `TauCeti.FiniteMeasuredSets` and its quotient lemmas | at the pin, FiniteMeasuredSets.lean | yes | — |
| Conventions, 8.2 | Tau Ceti `TauCeti.IsSubmodular` | at the pin | yes | — |
| 1.1 Checks | Tau Ceti `TauCeti.RankDegree` | at the pin | yes | — |
| Scope, consumers | CopulasAndDependenceBounds, MatroidOptimization 4.2–4.3, CooperativeGames 2.3 | on main | — | comparisons; nothing is taken |
| 3.3, 4.4, Scope, consumers | ContinuousRankLatticesAndFiltrationsPartII | board package, design under review | — | a consumer; nothing is taken |

Depcheck: no UPWARD and no CYCLE line (output below).

## Adversarial pass

ℓ₁, ℓ₂, ℓ₃ are three distinct lines in K², ranked by dim/2 (each line has val 1/2, total rank 1). 1_S is the one-step filtration: ⊤ for a ≤ 0, S on (0, 1], ⊥ after. const_c is ⊤ for a ≤ c and ⊥ after.

| statement | instances tried | values computed | verdict |
| --- | --- | --- | --- |
| `IsRealValuedLattice.isModularLattice` | pentagon N₅ = {0 < a < c < 1, b}; [0, 1]; subspaces of K² | on N₅ modularity of val forces val(a) = val(1) + val(0) − val(b) = val(c), against strictness, so N₅ carries no such val; chains and subspace lattices are modular | true |
| `IsRealValuedLattice.exists_metricSpace` | ℓ₁, ℓ₂, ⊤; two-element chain with val ≡ 0 | rd(ℓ₁, ℓ₂) = 1 − 0 = 1 = rd(ℓ₁, ⊤) + rd(⊤, ℓ₂) = 1/2 + 1/2; with val constant, rd = 0 on distinct points, excluded by `strictMono` | true; strictness needed |
| `IsRealValuedLattice.completeSpace` | ℚ ∩ [0, 1]; [0, 1] | in ℚ, u_n ↑ 1/√2 has no upper bound b with val(b) = 1/√2, so `upper_limit` fails and the space is not complete; [0, 1] complete | true; limit field needed |
| `IsContinuousRankLattice.exists_isLUB` | s = ∅; s = {q < 1/√2} in [0, 1] | LUB ∅ = ⊥; LUB = 1/√2 | true |
| `IsContinuousRankLattice.isLUB_inf_image` | D = {ℓ₁, ℓ₂} (not directed), b = ℓ₃; D = ∅ | ℓ₃ ⊓ ⊤ = ℓ₃, but ℓ₃ ⊓ ℓ₁ = ℓ₃ ⊓ ℓ₂ = 0, so the image has LUB 0 ≠ ℓ₃; for D = ∅, s = ⊥ and b ⊓ ⊥ = ⊥ = LUB ∅ | true; directedness needed |
| `IsContinuousRankLattice.isGLB_sup_image` | D = {ℓ₁, ℓ₂} (not codirected), b = ℓ₃ | ℓ₃ ⊔ 0 = ℓ₃, but ℓ₃ ⊔ ℓ₁ = ℓ₃ ⊔ ℓ₂ = ⊤ | true; codirectedness needed |
| `existsUnique_measure_Ici_prod_Ici` | G = 1_(a ≤ 0, b ≤ 0); G = 1_(b ≤ 0); G ≡ 0 | first: rectangle sum 1 − 0 − 0 + 0 = 1 for a ≤ 0 < a′, b ≤ 0 < b′, ν = δ_(0,0); second: every hypothesis except `htail₁` holds (rectangle sums 0), but ν(Ici a ×ˢ Ici 0) = 1 for all a has no finite solution; third: ν = 0 | true; `htail₁` needed |
| `existsUnique_isJointRankMeasure` | x = y = 1_ℓ₁; x = 1_ℓ₁, y = 1_ℓ₂ | (δ_(0,0) + δ_(1,1))/2, checked at (1, 1): val(ℓ₁) = 1/2, at (0, 0): 1; second: (δ_(1,0) + δ_(0,1))/2, checked at (1, 1): val(ℓ₁ ⊓ ℓ₂) = 0, at (1, 0) and (0, 1): 1/2 | true |
| `filtrationDist_sq_eq_integral` | x = 1_ℓ₁, y = 1_ℓ₂; x = const_0, y = const_1; x = y | first: ∫ rel(x_a, y_(a−r)) da = (1 − r)/2 on [0, 1], so d² = 2∫₀¹ (1 − r) dr = 1 = ∫ (s − t)² dν; second: d² = 2·V·(1/2) = V = val(⊤), and ν = V·δ_(0,1) gives V; third: rel(x_a, x_(a−r)) = 0 since x is decreasing, d = 0 | true |
| `exists_metricSpace_filtrationDist` | x = const_0 and x′ equal except x′_0 = ⊥; val(x_a) = 1/a for a ≥ 1 | x′ violates `eq_iInf_lt` at 0 (⨅ over b < 0 is ⊤), which is what keeps d(x, x′) = 0 from identifying distinct points; a·val(x_a) = 1 is not integrable on Ioi 0, so the heavy tail is excluded | true; left-continuity and integrability needed |
| `completeSpace_and_dense_finite_range` | const_(−1/n) → const_0; X uniform on [0, 1] in the measure algebra | d = val(⊤)^(1/2)/n; discretising at mesh 1/n gives d² = n·∫₀^(1/n) s² ds = 1/(3n²) | true |
| `isSquareIntegrableFiltration_supConv` | x = 1_ℓ₁, y = 1_ℓ₂ | (x ∗ y)_c = ⊤ for c ≤ 1 (ℓ₁ ⊔ ℓ₂ appears for 0 < c′ < 1) and ⊥ for c > 1, so x ∗ y = const_1; the image of (δ_(1,0) + δ_(0,1))/2 under s + t is δ_1, matching val; ν_(x, x∗y) = (δ_(1,1) + δ_(0,1))/2, checked at (1, 1): val(ℓ₁) = 1/2 | true |
| `degreeIntegral_add_le` | deg = val; deg = −val², x = 1_ℓ₁, y = 1_ℓ₂, P = {⊥, ℓ₁, ℓ₂, ⊤}; deg = val + 1 | deg = val gives the first moments, equality m(x) + m(y) = m(x ∗ y); −val²: −1/4 − 1/4 = −1/2 > −1 = ID(const_1), and −1/4 − 1/4 > −1 + 0 shows it is not supermodular; val + 1 is supermodular but ∫₀^∞ deg(⊥) da = ∞, so `hbot` is needed; x ∗ y takes values ⊤, ⊥ ∈ P | true; supermodularity and deg(⊥) = 0 needed |
| `integral_mul_add_integral_mul_le` | z = 1_ℓ₃, x = 1_ℓ₁, y = 1_ℓ₂; z = x | M(z, x) = M(z, y) = 0 and M(z, const_1) = 1/2, so 0 + 0 ≤ 1/2; for z = x: 1/2 + 0 ≤ 1/2, equality | true |
| `IsFiniteMassSystem.isContinuousRankLattice` | field system over K; ι = ∅; rel ≡ 0; subgroups of ℤ with rel = rank | dim K^ι = card ι · 1; K^∅ = 0 of rank 0; rel ≡ 0 and rank on subgroups both break `strict` (rel(ℤ, 2ℤ) = 0 with ℤ ⊄ 2ℤ), and their val is not strictly monotone | true; strictness needed |
| `IsFiniteMassSystem.rel_map_bot_add_rel_inf_ker` | K = 𝔽₂ and K = ℚ, A = K·(1, 1), t = (1 1) | over ℚ: tA = K, A ∩ ker t = 0, 1 + 0 = 1; over 𝔽₂: tA = 0, A ∩ ker t = A, 0 + 1 = 1 | true |
| `exists_surjective_isSystemHom` | r ≡ True; r = inclusion; kernel preorder of a surjective φ | W′ = 0 and φ ≡ 0, with φA ≤ φB always; φ injective on distinguished subspaces; N ≅ the target | true |
| `matrixAct` | t ∈ Matrix (Fin 2) (Fin 3) ℚ, W = ℚ | `matrixAct t x = t.mulVec x`, proved by `ext k; simp [matrixAct, Matrix.mulVec, dotProduct]` in the scratch file | right |
| `distLattice` `BoundedOrder` | zero matrix ι × ι | comap 0 ⊥ = ⊤ (`Submodule.comap_zero`), so ⊤ ∈ D ι; proof complete in the file | right |
| `supConv` | left limit at c | the outer ⨅ over c′ < c makes the value left-continuous by construction, which `eq_iInf_lt` requires | right |
| `degreeIntegral` | const_0; const_c with c > 0, deg = val | 0; c·val(⊤), the first moment of const_c | right |

## Elaboration

`lake env lean` on `packages/ContinuousRankLatticesAndFiltrations/Suggested.lean`, run from the content directory, exits 0. It prints exactly 17 warnings, each "declaration uses `sorry`", at lines 86, 91, 96, 102, 108, 115, 145, 164, 179, 187, 197, 213, 232, 244, 368, 381 and 394. There is no other message. Each warning has the form, path made repo-relative:

```
packages/ContinuousRankLatticesAndFiltrations/Suggested.lean:86:8: warning: declaration uses `sorry`
```

**Imports.** The header has six Mathlib modules:

- `MeasureTheory.Integral.Bochner.Basic`
- `MeasureTheory.Integral.IntegrableOn`
- `MeasureTheory.Measure.Haar.OfBasis`
- `Order.CompletePartialOrder`
- `Order.ModularLattice`
- `Order.Sublattice`

They were chosen with `#min_imports` on a draft that imported all of Mathlib. Its suggestion `Std.Internal.Order.Automation` was left out, because Std is another package, and the file elaborates without it. No Tau Ceti module is imported: the Lean statements use no Tau Ceti declaration.

## The `#check @` scratch file

A scratch copy of the final `Suggested.lean` had `#check @` appended for all 34 named declarations. It elaborates with no error. I compared each signature with its README statement and found:

- no lost binder;
- no instance captured by the wrong carrier;
- every implicit argument recoverable.

Examples of what was confirmed:

- The completeness statements carry the hypothesis `hd` tying `dist` to `rankDist` or `filtrationDist`. Only the existence theorems produce a metric.
- `existsUnique_isJointRankMeasure` needs `IsContinuousRankLattice` and both filtration predicates, and quantifies the measure on ℝ × ℝ.
- `degreeIntegral_add_le` takes `P : Sublattice L`, deg supermodular on P, deg ⊥ = 0, and finite range plus values in P for x and y. It concludes both that x ∗ y takes values in P and the inequality.
- `IsFiniteMassSystem.isContinuousRankLattice` ranks `distLattice hM.toIsSubmoduleSystem ι` by `(rel ι A ⊥).toReal` with the proved `BoundedOrder`.
- `exists_surjective_isSystemHom` puts W′ in `Type (max u v)`. AAC26 SurjectiveIff line 20 puts N in the universe of W with R : Type; the statement here allows any R.
- `IsSubmoduleSystem` and its siblings ask `[Fintype ι]` only where a matrix acts (the sum over ι) and `[Finite ι]` elsewhere.

No change was needed.

**Source independence of the Lean names.** AAC26's identifiers for these objects are not reused. Its names are `IsL2Filtration`, `l2Dist`, `convolution`, `integratedDegree`, a structure `SubmoduleSystem` with fields `bot_mem`, `inf_mem`, …, and `rel_eq_zero_of_le`, `rel_inf`, `rel_add`, `rel_map`. The file uses `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv`, `degreeIntegral`, a predicate `IsSubmoduleSystem` with fields `zero_mem`, `inf_closed`, `sup_closed`, `image_mem`, `preimage_mem`, and `rel_of_le`, `rel_inf_right`, `rel_chain`, `rel_image_sup`. The letters val and rel are the source's and the README says so.

## Checks

**Depcheck**, as given in the brief:

```
depcheck: 39 roadmaps, 137 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Full gate** on a scratch copy of the three files (README.md, Suggested.lean, metadata.toml):

```
gate ContinuousRankLatticesAndFiltrations: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

The only failure is `git`, because the scratch copy is not a repository.

**Other checks:**

- `sources check` on `packages/ContinuousRankLatticesAndFiltrations/sources.toml`: "0 problem(s)". Every string field is under 1000 characters (longest 748).
- Pins: the content checkout's lake manifest has Mathlib 9a422c5 and TauCeti f98bd9c, the baseline of `design/plan.json`. Every Mathlib and Tau Ceti name in the supplier contracts was found in the pinned sources, in the file given.
- A pattern search of the README for process wording ("planned", "will", "so far", "removed", "filed", pull-request numbers, job ids, `line N`, local paths) finds nothing.
