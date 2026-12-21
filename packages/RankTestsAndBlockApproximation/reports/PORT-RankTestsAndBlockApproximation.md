# PORT-RankTestsAndBlockApproximation: port report

- **Branch:** `roadmap/rank-tests-and-block-approximation`, from `8c9484b` (main).
- **Head commit:** `15312935` "RankTestsAndBlockApproximation: roadmap (README, Suggested.lean, metadata)".
- **Folder:** `TauCetiRoadmap/RankTestsAndBlockApproximation/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.RankTestsAndBlockApproximation.Suggested`, run on the committed file:

```text
Build completed successfully (5368 jobs).
```

9 warnings, all `declaration uses 'sorry'`: one for each of the nine theorems (`Approx.stable`, `AtDepth.propagate`, `recipeExclusion_of_hasEuclideanPriceSystem`, `RecipeExclusion.of_algebra`, `recipeExclusion_of_charZero`, `not_forall_readsWith`, `not_isTester`, `not_works_of_isAlgClosed`, `exists_forall_not_works`). There are no other warnings.

## Gate

```text
gate RankTestsAndBlockApproximation: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
```

Dependency check (`gate --depcheck … --movable`):

```text
depcheck: 65 roadmaps, 232 edges, 0 problem(s)
```

Section check (`gate --sections … --base origin/main`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the ported README finds no cross-roadmap citation and no Lean name that is missing everywhere. The worker's three leads (`Tuple.ofMatrices`, `Tuple.withOps`, `Vault.Corrects`) are declarations of this roadmap's `Suggested.lean`, so they now resolve.

## Draft pull request body

Adds RankTestsAndBlockApproximation, a roadmap on approximating tuples of matrices by blocks and on the rank tests such approximation rules out. A tuple is a finite-dimensional space with one endomorphism per letter. Over a repertoire of small templates, a tuple is approximable with error e if it can be built from the templates by direct sums, by passing from copies to the tuple, by agreeing off a subspace of codimension at most e·dim, and by degenerating extensions to the sum of their ends. The roadmap proves a normal form: after replication, an approximable tuple sits at finite depth in a tower of punctured lines that ends at tuples near direct sums of templates. It then shows that approximable letters cannot drive rank tests. Under a price system on the Euclidean plane (SpectralPointsOfPlacedTensors), products of stages in approximable letters are cheap to carry along a thin strip, but the shear of a finite abelian group is not. This gives the *recipe exclusion*, a statement about matrices alone. It holds over every infinite field with such a price system, and so over every field of characteristic 0 (ArithmeticTensorPricesPartII §9.3(b)), and it descends along field extensions. From it the roadmap derives three exclusions. No family of approximable letters lets rank read every coordinate of a message. No program that reads each cell of an integer array once, with light letters, separates zero-sum arrays from charged ones by rank fraction; the route encodes messages on the book of an affine plane over a finite field. And, after compressing a detector into a tester through one-dimensional simple quotients, no working detector exists, with n uniform in the detector's size. The work behind the rank-test step of the formal route to the Tate conjecture for divisors in OpenAI's December 2026 release is restated in the roadmap's own terms, with explicit routes. The release's library assumes a planar price in prime characteristic; here the recipe exclusion is a named hypothesis, and the characteristic-0 forms are unconditional.

## Roadmaps this one depends on that are still pull requests

- SpectralPointsOfPlacedTensors (§§1.3, 1.4, 3.1, 4.1, 4.3, 4.4, 4.5, 5.1), read at the current head `ccb2323`.
- ArithmeticTensorPricesPartII (§9.3(b)), read at the current head `571f6d5`.

Both are earlier than this roadmap in the merge order (lines 515 and 517; this roadmap is at 519). The section check reads both at those heads with no finding. None of the cited ids is defined only by an open revision.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form. It states the headline theorems 3.3, 3.5, 6.2(a)–(c), 6.3, 7.3, 8.7(a) and 8.7(b), each with `sorry`, plus only the definitions they need. These are real-bodied definitions on native carriers, together with a verbatim restatement of SpectralPointsOfPlacedTensors' `IsNonzero`, `label`, `pad`, `IsPrice` and `PriceSystem`, which I compared character for character with that roadmap's Lean file at `ccb2323`: identical. The file has no padding, no sorry'd data, no `set_option`, no `example` and no `lemma`. It is copied unchanged.

- **Imports.** Appending `#min_imports` reports "Imports are minimal, but can be normalized": the header's nine modules already suffice, and it only suggests dropping lines implied by others (`Pow.Real`, `Kronecker`, `PiTensorProduct.Basic`, `Kronecker.Pi`). The header is kept. Every module exists at the pins, and none belongs to another roadmap or package.
- **Binder check.** I put `#check @name` for all 59 declarations into one temporary copy of the file and elaborated it once with the build command. The file was then restored byte for byte, and the restore was checked with `diff`. I compared each elaborated theorem type with its README statement. Every needed binder is present:
  - `[Infinite k]` (6.2(a)), `[Algebra k K]` (6.2(b)) and `[CharZero k]` (6.2(c));
  - `[Nonempty S]` and `0 ≤ e` (6.3), and `[Fintype Λ]` with `0 ≤ α` (7.3);
  - `[IsAlgClosed k]`, `[FiniteDimensional k C]` and `[Nonempty M]` (8.7(a));
  - in 8.7(b), `n` is chosen after `q, c, d, K₀, n₀, δ` and before `C, D, sign`, the vault, `M`, `Λ`, `G` and `L`, as the README says.

  Nothing changed.

## Supplier replacements and duplication removals

None was needed.

- **Library declarations.** Every Mathlib and Tau Ceti declaration that the README names was found at the pins. Tau Ceti:
  - `Matrix.rank_map`, `Matrix.rank_add_le`, `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`, `Matrix.exists_eq_mul_fin_rank` and `Matrix.rank_le_iff_exists_mul_mul_eq` (`TauCeti/LinearAlgebra/Matrix/Rank.lean:339, 712, 723, 876, 919`);
  - `Matrix.kroneckerPi`, `Matrix.kroneckerPi_mul` and `Matrix.kroneckerPi_one` (`Kronecker/Pi.lean:87, 101, 129`);
  - `TauCeti.QuiverRep` (`Representation/Basic.lean:49`); `TauCeti.QuiverRep.arrowExtension`, `TauCeti.QuiverRep.arrowExtensionComplex_shortExact` and `TauCeti.QuiverRep.arrowExtensionSection` (`ArrowExtension/Basic.lean:44, 137, 308`); `TauCeti.QuiverRep.exists_arrowExtension_iso_fixing_ends` (`ArrowExtension/Classification.lean:191`).

  Mathlib: `Matrix.rank_add_rank_le_card_of_mul_eq_zero` (`LinearAlgebra/Matrix/Rank.lean:638`), `Module.finrank_baseChange` (`Dimension/Constructions.lean:374`), `Module.Flat.lTensor_preserves_injective_linearMap` (`RingTheory/Flat/Basic.lean:132`), `Basis.piTensorProduct` (`PiTensorProduct/Basis.lean:36`), `one_add_mul_le_pow` (`Algebra/Order/Ring/Pow.lean:99`, with `−2 ≤ a`), `GaloisField.card` (`FieldTheory/Finite/GaloisField.lean:116`, a `Nat.card` statement for n ≠ 0), `IsSimpleModule.finrank_eq_one_of_isMulCommutative` (`RepresentationTheory/AlgebraRepresentation/Basic.lean:50`), and the others listed under "From Mathlib".
- **Ranks of Kronecker products of a finite family (1.5).** Neither pin states the rank of `Matrix.kroneckerPi` or of `Matrix.blockDiagonal` of a family; I searched `rank.*kronecker`, `kronecker.*rank` and `rank_blockDiagonal` over both pins. Tau Ceti's `Tensor/Tucker.lean` uses `kroneckerPi` but states no rank formula.
- **Duplication sweep by object.** I ran `roadmaps grep` over main and the 406 open roadmap pull requests for:
  - the Kronecker or block rank of a family;
  - "approximable over", tuples of matrices, arrow extensions together with the scaling isomorphism, punctured lines, the shear;
  - rank fractions, reading each cell once, and one-dimensional simple quotients.

  It found no second owner:
  - "Tuples of matrices" occurs only in other senses (DeformationAndDerivedPatchingAlgebra, the invariant theory of SchurWeyl).
  - The arrow-extension hits are QuiverRepresentations §4.1 at its revision #7141, which uses the pinned arrow extensions for Ext¹ and states no degeneration.
  - "Shear" occurs only in IncompressibleFlows and in categorical senses.
  - `finrank_eq_one_of_isMulCommutative` occurs in CompactGroupsPartII for group representations, not for the observation lemma of 8.4.

  The open pull requests listed in the brief were covered by the same search, through their heads. The closest open roadmaps in the overlap file were read for ownership: PlanarPricesInPositiveCharacteristic (#7654), ArithmeticTensorPricesPartII and SpectralPointsOfPlacedTensors. PlanarPricesInPositiveCharacteristic owns dual-test prices and planar prices in prime characteristic, and its consumers paragraph already describes this roadmap as keeping the planar hypothesis. No object is owned twice.
- **Names.** No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap: the restated price-system definitions live in `TauCetiRoadmap.RankTestsAndBlockApproximation`.

## Changes made in the port, and fixes from the reviewer's read

The README is the accepted package README with three edits. It was already in the required order: overview, How to read the build, Conventions, Layers 1–8, Downstream consumers, Scope and ownership, Exact supplier contracts, References.

1. **Opening overview, neighbours paragraph.** It now names, one clause each:
   - SpectralPointsOfPlacedTensors (price systems and costs) and ArithmeticTensorPricesPartII (the characteristic-0 Euclidean price system), the two roadmap suppliers;
   - Tau Ceti's arrow extensions of quiver representations, which the line degenerations of 3.1 are built from, with Kronecker products of finite families and rank lemmas;
   - PlanarPricesInPositiveCharacteristic, the subject of Euclidean price systems in prime characteristic, which is not used here;
   - RankTestsAndBlockApproximationPartII, which would build on Layer 1.

   Each fact is one the package already states: Scope, Downstream consumers and the supplier contracts.
2. **1.1, Modules bullet.** It carries the filed citation of QuiverRepresentations §1.1. For Λ finite, tuples are the representations there, through its equivalence of representations with modules over the path algebra, which for the one-vertex quiver with a loop per letter is the free algebra on Λ. This is prose, not a need: 1.1 defines tuples directly.
3. **Scope, "Planar price systems in prime characteristic".** The bullet now gives that roadmap's section ids, as they are at its head: §4.3 (the planar dual-test price in each prime characteristic, the library's assumed input) and §6.4(c) (a price system on ℝ² with Euclidean wires over every field). The depcheck shows no edge for it.

Read as an upstream reviewer, I found nothing a mathematician would flag as wrong, vacuous or unsourced. I recomputed the routes and Checks listed in the adversarial table below. No other text changed.

## Unresolved

- **5.4 (no cheap shear) is not in the Lean file.** This follows the accepted package. The module docstring says why: costs place registers at sites, and stating an excess needs an encoding of four registers at four sites as a coordinate tensor on a four-point `Finset` of the plane. Its consequence, the recipe exclusion under a price system (6.2(a)), is stated. A reviewer who counts 5.4 as a headline might ask for it. It is statable only through such an ad hoc encoding, which the Lean form discourages.
- **Unconditional exclusions in prime characteristic.** PlanarPricesInPositiveCharacteristic §6.4(c), with 6.2(a) and 6.2(b) here, would make the recipe exclusion hold over every field. That roadmap is later in the merge order (line 520) and is still a pull request, so it is not cited as a supplier. In prime characteristic the exclusions keep the recipe exclusion as a hypothesis. When that roadmap reaches main, a revision of 6.2(c) can cite it.
- **Filed statements not carried as filed.** The rows marked NOT CARRIED below concern the planar input over dual-test prices in prime characteristic, the closure consequence of the QuiverRepresentations addition, the StronglyRegularGraphsAndDesigns addition and the DivisorClassesOnSurfacesOverFiniteFields section citations. The accepted design does not have them, so the port does not restore them, and the review that follows raises them.

## Adversarial pass (record of the instances recomputed in the port)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2 nearness, Check on Jordan blocks | m = 3: J₃ against J₂ ⊕ J₁ on the span of e₁, e₃ | Both send e₁ ↦ e₂ and e₃ ↦ 0; at e₂ the two operators give e₃ and 0. Inequality: 3 ≤ 2 + 3·(1/3) = 3. J₃e₁ = e₂ is outside the span, so the span is not invariant | holds | none |
| 1.3 error sign | Each of the five rules with dim > 0 | Template: e = 0. Product: a factor of positive dimension gives e ≥ 0. Copies: dim t^I > 0. Nearness: e ≥ 0 and δ ≥ 0 give e′ ≥ 0. Extension: dim u = dim t + dim v > 0 | e ≥ 0 holds | none |
| 1.5 Kronecker and block ranks | All-ones 2×2 ⊗ 1₂; empty family; diag(1,0), diag(−1,0) | rank 2 = 1·2. Empty Kronecker product [1] has rank 1; empty block sum has rank 0. Block sum rank 2 = 1 + 1, ordinary sum rank 0 | holds | none |
| 3.4 packing, rounding | s = 3, templates of dimension 1, 2 with N = 5, 4 (d = 13 > 9); s = 2, one template of dimension 2, N = 7 (d = 14) | r = 4, multiplicities 2, 2, dim t = 6 ≤ 9, r·dim t = 24 ≤ 26, 4·2 ≥ 5, 4. And r = 7, dim t = 4 ≤ 6, r·dim t = 28 ≤ 28 | holds | none |
| 3.5 lines over 𝔽₂ | Π = "rank L ≤ 1", L = 1₂, D = 1₂ | rank(L + D) = 0 at the only x ≠ 0, rank L = 2 | the line hypothesis is substantive over finite fields, as the Check says | none |
| 4.3(b) sum bound | Two sites at distance 1, A = diag(1,0), B = diag(0,1) | cost A = cost B = 0 and cost(A + B) = log₂ 2 = 1 ≤ 0 + 1 | the constant δ(g) is needed | none |
| 5.2(i) | Star at (r,a) on the four corners, (a − b)² ≤ 1 | 1 + 3 + √10 ≈ 7.162 < 10 | holds | none |
| 5.2(ii)–(iv) | bits A = bits B = 1000, (a − b)² = 1, rank M ≤ τ·2²⁰⁰⁰ = 1 | (ii) uses √(1+y²) ≤ 1 + y²/2, since (1 + y²/2)² − (1 + y²) = y⁴/4 ≥ 0. (iii) (a − b)²·bits A ≤ 1000/1000 = 1. (iv) bits[1] = 0 = −2000 + 2000, and the excess is at most −2000 + 1000 = −1000 | holds | none |
| 5.2(vi), (vii) | M = 0 against M ≠ 0; R ⊗ 1_B at one zone | M = 0: both excesses ≤ 0 ≤ b₀. M ≠ 0: 3·bits X is added on both sides. Cost of R ⊗ 1_B from zone(l) to zone(l) is 0 + 0 | holds; the iff needs b₀ ≥ 0, which is stated | none |
| 5.3(a) | G = ℤ/3 at (0,1); G = ℤ/2 at (0,1); integer matrices | ℤ/3: (0,1) ↦ (0,1) ↦ (2,1) ↦ (2,0) = (−1,0), not the swap (1,0). ℤ/2: (1,0), the swap. [[1,0],[1,1]]·[[1,−1],[0,1]] = [[1,−1],[1,0]], times [[1,0],[1,1]] gives [[0,−1],[1,0]] | holds | none |
| 5.3(c), 5.4 | Strip (3,6,0,d₀) with a = (6,d₀), b = (6,0), u = (3,d₀), v = (3,0); bits G = 1000 | cost(bk⁻; Z(6) → Z(3)) = cost(sh; pair((6,0),(6,d₀)) → pair((3,0),(3,d₀))) ≤ 25 + 6·bits G. Negated swap from Z(9) to Z(0): 2√(81 + d₀²)·bits G = 2000√82 ≈ 18110.8 ≥ 18100 > 18075. (9 + y/20)² ≤ 81 + y iff y ≤ 40 | holds | none |
| 6.1(b) | Telescoping with F·R = 1 | recipe_M − (F⊗1)·recipe_N·(R⊗1) = [recipe_M·(F⊗1) − (F⊗1)·recipe_N]·(R⊗1) + recipe_M·(1 − FR ⊗ 1), and the last term is 0 | holds | none |
| 6.1(d) constants | Packed letters | 1 (from 5.2(iii)) + 3 (from 5.2(vii), bits(r·b) ≤ 1 + bits A) + 10 (from 5.2(v)) = 14 ≤ 15; ℓ·p·#B ≤ ℓ·δ·#A·#B ≤ τ·#A·#B | holds | none |
| 6.2 one-stage Check | I = {i₀}, J = G, M = 1_S ⊗ diagonal projections, T = translations | Stage entry at ((s,x,y),(s,x′,y′)) is [x = x′][y = y′ + x], the matrix of 1_S ⊗ sh. With R = 1 the rank is 0, so the exclusion forbids approximability | holds; the statement is not vacuous (bits G ≥ 1000·log₂3 ≈ 1585 is needed for some w ≥ 1) | none |
| 6.3 route | Product rule; budget | (1⊗B)(1⊗B′) − AA′(R′R⊗1) = E(1⊗B′) + AE′(R⊗1). Gathered rank ≤ #G·#I(b + #J·e)·#S·#G ≤ τ·#S·#G² | holds | none |
| 7.1 sum | β(p₁) = 0; injectivity | Sum = val(x(p)) − Σ_(u≠p₁) β(u)·2^(e₂(u)) = val(x(p)) − val(j). Two point cells with the same point have u = u′, and then two lines through p with different slopes meet only at p | holds | none |
| 7.3 route 0 | R = ∅, n = 2 | α ≥ 1 − n⁻¹⁰ forces n⁴·2ⁿ·α^(n²) ≥ 16·4·(1 − 2⁻⁸) = 255/4 > τ | R ≠ ∅ is forced by largeness | none |
| 7.3 conditions to 6.3 | I = F², J = {0,1}ⁿ | #I = n⁴, bits G = n·n⁴ = n⁵, #cells = 3·#R·n⁴, workspace #W^(n²) ≤ (n^D)^(n²). The five conditions of `IsLarge` are exactly those that 6.3 needs | holds | none |
| 8.6(b) moves of products | q + 1 = 2, r₀ = 1, ε = 1/4 | (1/2 + ε)² − 1/4 = ε + ε² = 5/16 ≤ 4ε = 1. The general bound (1 + ε)^m − 1 ≤ ε(2^m − 1) holds for ε ≤ 1, and for larger ε the product is at most r₀^m ≤ ε·(2r₀)^m | holds | none |
| 8.7(a) kernel arithmetic | b/δ ≤ n¹⁰, δ·#I^(q+1) ≤ h | n⁻²⁰·b·#I^(q+1) = n⁻²⁰·(b/δ)·δ·#I^(q+1) ≤ n⁻¹⁰·h; charged: 1 − δ·#I^(q+1)/h ≤ 1 − δ/b, from h ≤ b·#I^(q+1) | holds | none |
| Lean context | `#check @` on all nine theorems | Binders listed under "What moved from the Lean to the README" | all present | none |

## Ownership against open work

The brief lists 67 open roadmap pull requests with their checkouts. I searched them, and all 406 open roadmap pull requests, through `roadmaps grep` at their heads. The supplier sections were read at their heads: SpectralPointsOfPlacedTensors at `ccb2323` and ArithmeticTensorPricesPartII at `571f6d5`. The other roadmaps read were PlanarPricesInPositiveCharacteristic at #7654's head, QuiverRepresentations on main (and its revision #7141 for arrow extensions), and AsymptoticSpectra, ElementarySubgroupsOfChevalleyGroups and StronglyRegularGraphsAndDesigns on main.

This roadmap owns tuples, their approximation, programs, line closure, costs of matrices, strips, the recipe exclusion, testers and detectors. No other roadmap owns any of them.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Preamble: scope, four nested forms, layers 1–4 | Overview and the eight layers | reworded: the accepted design organises the material in eight layers; the four forms are 6.2 (first), 6.3 (second), 7.3 (third), 8.7(b) (fourth) |
| Preamble: statuses T1/T2, "proved in the collection's Lean development" | Conventions, "Sources and routes"; a Locator line at each section | same: each route is written out (the T2 outlines included); each Locator names the OAI26lib declarations that prove the library's form |
| Preamble: owned elsewhere | Layer 4 Needs (SpectralPointsOfPlacedTensors §§1.3, 1.4, 3.1, 4.1, 4.3–4.5, 5.1); 6.2 Needs (ArithmeticTensorPricesPartII §9.3(b)); prose in 1.1 (QuiverRepresentations §1.1), 1.5 (AsymptoticSpectra §3.2), 5.3 Check (ElementarySubgroupsOfChevalleyGroups §0.3), Scope (QuiverRepresentations §4.1, StronglyRegularGraphsAndDesigns Layer 5, ArithmeticTensorPricesPartII §8.4, PlanarPricesInPositiveCharacteristic §§4.3, 6.4(c)) | cited, as the rows below say; PlanarPricesInPositiveCharacteristic §3 as a supplier is NOT CARRIED (absent from the accepted design; see §4) |
| Preamble: notation and conventions | Conventions; rank facts in 1.5 and the supplier contracts | reworded ("catalogue" is "repertoire") |
| §1(a) tuples, products, catalogue | 1.1 | reworded; the filed citation of QuiverRepresentations §1.1 is carried in 1.1 |
| §1(b) δ-near | 1.2 | same |
| §1(c) approximable with error e | 1.3 | same |
| §1(d) light letters | 1.7 | same |
| §1 Facts and Check | 1.2, 1.3 (Prove lists and Checks) | same |
| §2(a) gates, programs, run | 2.1 (Expansion bullet) | same |
| §2(b) family catalogue and propagation | 2.1 (Size), 2.2 | same; the outline is written out as a route |
| §2(c) parallel products and twists | 2.3 | same |
| §2 Needs: addition to AsymptoticSpectra §3.2 | 1.5, a section of this roadmap; AsymptoticSpectra §3.2 named in its prose and in Scope | moved (the accepted design makes it its own section, with no supplier additions) |
| §3(a) depth and stability | 3.2 | same |
| §3(b) approximable ⇒ stable | 3.3 | same |
| §3(c) packed letters | 3.4 (the filed F′ is named T) | same |
| §3(d) propagation | 3.5 | same |
| §3 Needs: addition to QuiverRepresentations §4.1 | 3.1, a section of this roadmap: E_(x·c) ≅ E_c, E_0 = U × V, the line for tuples | moved. The Zariski-closure consequence (U ⊕ V a degeneration of E_c over an infinite field, false over a finite field) is NOT CARRIED: absent from the accepted design, and filed §3(b) does not use it |
| §4(a) the planar input (dual-test price on ℝ² in prime characteristic) | none; Scope names PlanarPricesInPositiveCharacteristic §4.3 for it | NOT CARRIED: absent from the accepted design, which takes a price system on ℝ² (Euc(k), 4.1) and the recipe exclusion (6.2) as hypotheses and does not use the characteristic |
| §4(b) cost of a matrix | 4.2, under a price system | NOT CARRIED for dual-test prices (absent from the accepted design); its counterpart for price systems is 4.2 |
| §4(c) closure | 4.4, under a price system | NOT CARRIED for dual-test prices (absent from the accepted design); counterpart 4.4 |
| §4(d) calculus | 4.3, under a price system, with δ(g) in place of the width w_p(g) | NOT CARRIED for dual-test prices (absent from the accepted design); counterpart 4.3 |
| §5(a) strips and excess | 5.1, with a price system | NOT CARRIED for dual-test prices (absent from the accepted design); counterpart 5.1 |
| §5(b)(i)–(vii) excess bounds | 5.2(i)–(vii) | NOT CARRIED for dual-test prices (absent from the accepted design); counterpart 5.2, which adds that (vi) is an equality for M ≠ 0 |
| §5(c) sh·bk·sh is the swap in exponent 2 | 5.3(b) (exponent 2), within 5.3(a) for every finite abelian group | same, as the exponent-2 case of 5.3 |
| §5(d) no cheap shear, given the planar input | 5.4, for every price system on ℝ² over any field and every finite abelian G | NOT CARRIED as filed: absent from the accepted design; counterpart 5.4 |
| §6 stage and recipe | 6.1 | same |
| §6(a) excess of a recipe ≤ 15 | 6.1(d), for strips of price systems | NOT CARRIED for dual-test prices (absent from the accepted design); counterpart 6.1(d) |
| §6(b) first form | 6.2: the recipe exclusion and 6.2(a) (k infinite with Euc(k), any finite abelian G) | NOT CARRIED as filed ("given the planar input, k infinite of prime characteristic, g + g = 0"): absent from the accepted design; counterpart 6.2(a) |
| §7(a) reads with errors (b, e) | 6.3 (definition) | same |
| §7(b) second form | 6.3, under the recipe exclusion over k, J any finite abelian group | NOT CARRIED as filed (hypothesis "given the planar input, k infinite of prime characteristic"): absent from the accepted design; counterpart 6.3 |
| §8 the book and its injections | 7.1 | same (the filed n > 1 is n ≥ 2) |
| §8 Needs: addition to StronglyRegularGraphsAndDesigns Layer 5 | none; 7.1 proves the two-line fact it needs, and Scope names that layer | NOT CARRIED: absent from the accepted design |
| §9(a) testers | 7.2 | same |
| §9(b) cap, largeness, large n exist | 7.2 | same |
| §9(c) third form | 7.3, under the recipe exclusion over k; "n prime, or a field of order n² given" is carried as the hypothesis that a field with n² elements exists, in particular when n is prime | NOT CARRIED as filed (hypothesis "given the planar input, k infinite of prime characteristic"): absent from the accepted design; counterpart 7.3 |
| §9(d) comparison with the manuscript's Theorem 2.7 | Scope, "Comparison with the manuscript" | moved |
| §10(a)–(d) slots, detector tests, vaults, gaps, words, working detectors | 8.1, 8.2 | same |
| §11(a) compression and exclusion | 8.7(a) (k algebraically closed with the recipe exclusion); route steps (1)–(7) in 8.4–8.6 | NOT CARRIED as filed (hypothesis "given the planar input, prime characteristic"): absent from the accepted design; counterpart 8.7(a) |
| §11(b) fourth form | 8.7(b), for every field k whose algebraic closure has the recipe exclusion, through the base change 8.3 | NOT CARRIED as filed (algebraically closed k of prime characteristic, given the planar input): absent from the accepted design; counterpart 8.7(b) |
| §12 relation with DivisorClassesOnSurfacesOverFiniteFields §6 | Downstream consumers; Scope, "Comparison with the manuscript" | moved. Its section citations (DivisorClassesOnSurfacesOverFiniteFields §§4, 6, 8, 9, 11, numbered as in that filing) are NOT CARRIED: absent from the accepted design. That roadmap is a board target, on neither main nor an open pull request |
| "Why it matters": RankTestsAndBlockApproximationPartII builds on §1 | Downstream consumers (1.1–1.3); the overview | same |

No row is `corrected:`: no report under the package's `reports/` has a `corrected:` row.

## Beyond the filed text

- 1.6, base change of approximability along field extensions, and in 1.7 the base change of lightness to k(X) and to k̄.
- Layer 4: costs under SpectralPointsOfPlacedTensors' price systems in place of dual-test prices, with Euc(k) (4.1) and the tree and diameter bounds there.
- 5.3 for every finite abelian group (bk⁻ and the negated swap).
- 6.2: the recipe exclusion as a named proposition, its descent along field extensions (6.2(b)) and its characteristic-0 form from ArithmeticTensorPricesPartII §9.3(b) (6.2(c)).
- 6.3 for every finite abelian J.
- 8.3, base change of detectors; 8.7(b) over every field whose algebraic closure has the recipe exclusion; 8.7(c).
- 1.5 and 3.1 as own sections (the filed additions to AsymptoticSpectra and QuiverRepresentations).
- The Checks of every section; the comparison with the manuscript's block approximation (Definition 2.11) in Scope.
- Added in this port, all from texts I opened:
  - the neighbours paragraph of the overview;
  - the QuiverRepresentations §1.1 sentence in 1.1, checked against that roadmap's §1.1 on main;
  - the PlanarPricesInPositiveCharacteristic §§4.3 and 6.4(c) pointers in Scope, checked against that roadmap at #7654's head.

## Doubts about the filed text

- **Renumbering in the filed §4(a).** The filed "PlanarPricesInPositiveCharacteristic §3" uses that roadmap's filing numbering. At its head, the planar dual-test price in characteristic p is §4.3, and its §3 is the exact resolutions of the crossing. Scope cites §4.3. This is a renumbering, not a doubt about the mathematics.
- **The Lean development behind the filed statuses.** I did not reopen it (OAI26lib, openai/math at 25d68c0) in this port. The accepted review opened 15 sampled locators there and found that they bear out the library's forms, including the prime-characteristic and planar-input hypotheses of `shear_hard`, `impossible`, `no_letters`, the tester theorems and the class `Coding.Theorem`. The statuses stay as the package carries them.
- I found no filed statement false. I recomputed the filed §5(b)(i) width bound (1 + 3 + √10 ≈ 7.16 ≤ 8), §5(c) in exponent 2 ((x,y) ↦ (x, x+y) ↦ (y, x+y) ↦ (y, x)), §5(d)'s margin (18·bits G + 100 > 75 + 18·bits G) and §8's sum, as in the table above.

## Untrusted text

No instruction addressed to the worker was found in the package, the filed text, the reviews or the roadmaps read.


Pull request: #7661 (roadmap/rank-tests-and-block-approximation at 1531293)
