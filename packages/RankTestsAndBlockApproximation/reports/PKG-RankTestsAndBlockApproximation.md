# PKG-RankTestsAndBlockApproximation

Package of the accepted design (8 layers, 36 sections, 0 plan gaps), written out as:

- `packages/RankTestsAndBlockApproximation/README.md`: 8 layers, the 36 sections of the plan, ids unchanged;
- `packages/RankTestsAndBlockApproximation/Suggested.lean`: 66 declarations (60 named, 6 anonymous instances), 10 theorems with `sorry`;
- `packages/RankTestsAndBlockApproximation/metadata.toml`: `topic = "math.RA"`, `core = true`;
- `packages/RankTestsAndBlockApproximation/sources.toml`: 2 sources, both certified, unchanged;
- `packages/RankTestsAndBlockApproximation/additions.json`: `{"additions": []}`.

`design/plan.json` is unchanged. The design review (REV-DESIGN~2) accepted the design with 0 blocking findings, one C and one N; both are applied (items 1 and 2 below).

## This run

The earlier attempt was refused only on 14 `UNRESOLVED` lines of the section check. Every line was a citation of SpectralPointsOfPlacedTensors or ArithmeticTensorPricesPartII, neither of which is on content main. The section check now reads citations of roadmaps not on main against the head of the open pull request that adds each. Against main a47988c it gives 0 findings, and the full gate passes (outputs below). I kept the deliverables and re-verified them. Two small corrections were made:

- **`pad` in `Suggested.lean`.** The signature check flagged that `[Field K]` was dropped from `pad`. The binder is not needed, since `TauCeti.CoordTensor F ι` is a structure with no hypothesis on `F` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`, `structure CoordTensor (F : Type*) (ι : Type*)`), and padding only reindexes coordinates. The section `variable` line of `Sites` now omits it, and the docstring says that padding uses no structure on the coefficients. The elaborated type is unchanged. The body is still identical to SpectralPointsOfPlacedTensors' `pad` at the head of its pull request (diff below).
- **Summary.**
  - The recipe-exclusion bullet said "a repertoire of size w ≥ 1". 6.2 says "size at most w" with w ≥ 1 (an empty repertoire is allowed), so the bullet now reads "of size at most w, where w ≥ 1, 3w ≤ |G|^(1/1000) and ℓδ ≤ 2^(−2000)".
  - The testers bullet wrote K for the lightness exponent. It now writes K₀, as 1.7 and 7.3 do.
  - The overview is 545 words, as `wc` counts them, symbols included.

## Headline theorems

| headline | section | status |
|---|---|---|
| Normal form, first half: every tuple approximable over a repertoire with error e is stable, i.e. some product of finitely many copies (at least one) lies at finite depth | 3.3 | stated: `Approx.stable` |
| Normal form, second half (propagation): for s ≥ 1 and size C ≤ s, a property of letters that holds for letters packed at (s, δ) and passes from punctured lines to their centres holds for every L whose tuple is at some depth over C with error δ | 3.5 | stated: `AtDepth.propagate` |
| Recipe exclusion over an infinite field with a price system on the Euclidean plane | 6.2(a) | stated: `recipeExclusion_of_hasEuclideanPriceSystem`, on the proposition `RecipeExclusion` |
| The recipe exclusion passes down field extensions | 6.2(b) | stated: `RecipeExclusion.of_algebra` |
| Recipe exclusion over every field of characteristic 0 | 6.2(c), first sentence | stated: `recipeExclusion_of_charZero`; the second sentence is (a) with (b) |
| Approximable letters cannot read messages by rank | 6.3 | stated: `not_forall_readsWith` |
| No tester with light letters, over a field with the recipe exclusion | 7.3 | stated: `not_isTester` |
| Detector exclusion over an algebraically closed field with the recipe exclusion | 8.7(a) | stated: `not_works_of_isAlgClosed` |
| Detector exclusion over k when the algebraic closure of k has the recipe exclusion, with n uniform in the detector data of fixed sizes | 8.7(b) | stated: `exists_forall_not_works` |
| Detector exclusion in characteristic 0 and under Euc of the algebraic closure | 8.7(c) | stated: `exists_forall_not_works_of_charZero_or` |

Every headline is statable at the pins, so none is marked not statable.

Each kept definition is needed by a headline:

- Layer 1: `Tuple` (with `Tuple.ofMatrices`, `Tuple.pi`, `Tuple.prod`, `Tuple.copies`, `Tuple.withOps`, `Tuple.Near`, `Tuple.ShortExact`), `Repertoire`, `Repertoire.size`, `Approx` and `IsLight`.
- Layer 2: `Gate`, `signal`, `run` and `rankFrac`.
- Layer 3: `AtDepth`, `Stable` and `Packed`.
- Layer 4: `HasEuclideanPriceSystem`, on SpectralPointsOfPlacedTensors' `PriceSystem`, restated with `IsNonzero`, `label`, `pad` and `IsPrice`.
- Layer 6: `tolerance`, `bits`, `stage`, `recipe`, `shearMatrix`, `RecipeExclusion` and `ReadsWith`.
- Layer 7: `IsTester`, `cap` and `IsLarge`.
- Layer 8: `Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest` (`output`, `score`, `bound`), `Vault` (`IsGood`, `Corrects`, `HasGap`), `word`, `ReadsAffinely` and `Works`.

None has a `sorry` body.

Steps not restated in Lean stay README targets:

- 1.4–1.6, 2.2, 2.3, 3.1, 7.1 and 8.3–8.6 are steps towards the headlines.
- The costs of Layers 4–5 and the excess bound 6.1(d) are taken at the layouts of 4.2, which put several registers of a matrix at one site of the plane. Such a layout needs the grouping of legs of SpectralPointsOfPlacedTensors (its §1.1), which neither Mathlib nor Tau Ceti has. Their consequence, 6.2(a), is stated.
- The module docstring and the Conventions bullet **Formal statements** both say this.

## Corrections and changes against the accepted design

1. **C01 (REV-DESIGN~2): an empty memory gave the score 0/0.** The score of 8.1 is now 0 when ι is empty, and the Lean `DetectorTest.score` has that value, since Lean's division by 0 gives 0. Consequences:
   - The 8.1 Check "the full test" now says that for ι nonempty the score is (dim C)^(q+1), and for ι empty the output is 0 and the score 0.
   - The route of 8.6(e) no longer applies 8.6(d) with #Reg > 0, which fails for empty M. It argues by scores instead: the charged array has a gap and scores are nonnegative, so δ ≤ score_D(vac, …, vac) ≤ h/#I^(q+1) by (a).
   - The route of 8.7(a) opens by showing that I is nonempty. For I empty both scores of a gap are 0, so no gap δ > 0 exists, while the charged array has one.
   - The Summary bullet on detectors says "no working detector whose letters act on a nonempty set". `[Nonempty M]` stays in 8.7(a)–(c) in Lean, because with M empty there are working detectors (adversarial table).
2. **N01 (REV-DESIGN~2).** The Summary names "the block approximation of the title" at the definition of approximability.
3. **Unused nonemptiness hypotheses dropped.**
   - 7.3 asked for W and M "finite and nonempty"; it now asks only "finite". The new route step 0 argues as follows. As n > 1, a tester's rank fraction at the zero array is at least 1 − n^(−10) > 0, so its run is not the empty matrix. Hence W is nonempty, M is nonempty when R is, and the set S of step 4 is nonempty.
   - 8.2 and 8.7(a) asked for a vault "on a finite nonempty I"; they now ask for "a finite I", and 8.7(a) derives nonemptiness (item 1). The preamble of 8.6 keeps "finite nonempty I", since 8.6 is used only after that step.
   - In Lean, `not_isTester` has no `[Nonempty W]` or `[Nonempty M]`, and the 8.7 theorems have no `[Nonempty I]`.
4. **The formal-statement list was narrowed to the headlines.**
   - The design's Conventions bullet listed 1.6, 2.2, 2.3, 7.1 and 8.3 for the Lean file. The acceptance-test rule admits only headline theorems and the definitions they need, so those steps stay README targets.
   - The bullet now names the stated sections and the carriers the Lean file uses: `Tuple`, `Repertoire`, `Option Λ` for Λ* and the restated `PriceSystem`. It also says why the costs are not restated.
5. **Lean names at their sections.** A "Lean:" sentence names each declaration at its section.
   - The 1.7 sentence records the junk value: at n = 0 the error n^(−30) is 0. This is harmless, because largeness needs n > 1.
   - The 6.2 sentence says that the second sentence of (c) is (a) with (b).
6. **Supplier contracts.** There are entries for what the Lean file uses:
   - Mathlib `LinearMap.pi`, `LinearMap.prodMap`, `Function.Exact` and `IsAlgClosed`;
   - Tau Ceti `TauCeti.CoordTensor` and `TauCeti.CoordTensor.restrictLE`;
   - which SpectralPointsOfPlacedTensors names the Lean file restates.
7. **Summary.** The repertoire-size and K₀ corrections of this run (above).

## Plan gaps and supplier additions

The plan has no `gaps`, and the package found no statement missing from a supplier. So `additions.json` is `{"additions": []}` and there is no `additions/` folder. The README names no `gap:` token and no "must provide" line.

## Notions moved down from later roadmaps

None.

- PlanarPricesInPositiveCharacteristic comes after this roadmap in the merge order (line 514 against 513) and owns Euclidean planar price systems in prime characteristic.
- They are neither stated nor used here ("Not in this roadmap"). In prime characteristic the exclusions keep the recipe exclusion, or Euc of an extension field, as a hypothesis.

## Duplication sweep and ownership

There are no removals: the sweep found no other owner of anything this roadmap states. It was done by object, on main a47988c, at the heads of the open roadmap pull requests (`roadmaps grep`, 420 open pull requests at the last index), against the board packages, and in the pinned Mathlib and Tau Ceti.

- **Tuples, nearness, approximability, depth, recipes, detectors.** `roadmaps grep -i` for "approximable over", "repertoire", "recipe exclusion" and "working detector|detector test" matches nothing outside this roadmap.
  - "rank test" matches only GeneralizedInversesOfMatrices 1.1, Bjerhammar's rank test for generalized inverses, an unrelated notion.
  - "shear (matrix|of)" matches only unrelated shears: of T², a smooth shear in QuasiregularMaps, and an integral shear matrix in PadicHodgeRegulators.
- **Ranks of Kronecker products and block sums of finite families (1.5).**
  - Neither Mathlib nor Tau Ceti has a rank lemma for `Matrix.kronecker`, `Matrix.kroneckerPi` or `Matrix.blockDiagonal`: a grep for `rank_kronecker`, `rank_kroneckerPi` and `rank_blockDiagonal` in both pinned trees is empty. The two-block form `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` is cited.
  - CocliquesColouringsAndTheta §6.2 has the Kronecker rank only as an API remark, an inequality.
  - AsymptoticSpectra treats only the two-matrix cases.
  - RealisationOfMatrixRankFunctionals (an open pull request, earlier in the order) uses block-diagonal ranks of two blocks through the same Tau Ceti lemma, at its 7.1 Checks. It states nothing for finite families or Kronecker products.
  - So 1.5 stays here.
- **Price systems.**
  - Tau Ceti has none.
  - "Euclidean price system" and "price system on the Euclidean" (case-sensitive) occur in no other README. The Euclidean price system used here is the content of ArithmeticTensorPricesPartII §9.3(b), the cited supplier.
- **Restated declarations.** `IsNonzero`, `label`, `pad`, `IsPrice` and `PriceSystem` restate SpectralPointsOfPlacedTensors' Lean declarations under their names there, because a roadmap file imports no other roadmap. I compared their bodies with that roadmap's `Suggested.lean` at the head of its pull request (811058e): all five are identical (`diff` empty, docstrings excluded). `PriceSystem.sharedBitPrice` is not restated, since no headline uses it.
- No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap: everything sits in the namespace `TauCetiRoadmap.RankTestsAndBlockApproximation`.
- `roadmaps overlaps`: no other open pull request changes this roadmap, and no open pull request drops an id this README cites.

## What the README could not support

Nothing was dropped or weakened in the README.

- The costs of Layers 4–5 and 6.1(d) cannot be restated in the Lean file, because they need grouping of several legs at one site, which neither library has. They remain README targets with their routes.
- The C01 correction changes a convention (score 0 on an empty index set). It weakens no statement.

## Suggested.lean

- **Header.** `module`, then `public import` of:
  - `Mathlib.Analysis.InnerProductSpace.PiL2`, `Mathlib.Analysis.SpecialFunctions.Log.Base`, `Mathlib.Analysis.SpecialFunctions.Pow.Real`, `Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure`, `Mathlib.LinearAlgebra.Matrix.Kronecker`, `Mathlib.LinearAlgebra.Matrix.Rank` and `Mathlib.LinearAlgebra.PiTensorProduct.Basic`;
  - `TauCeti.LinearAlgebra.CoordTensor.Basic` and `TauCeti.LinearAlgebra.Matrix.Kronecker.Pi`.

  `#min_imports` had suggested a `Std` module of another package, and it omitted `Kronecker.Pi`. `word` uses `Matrix.kroneckerPi`, so the header keeps that module and imports nothing outside Mathlib and Tau Ceti.

  There is no `set_option`, no `lemma` and no sorry'd data, and every declaration has a docstring.
- **Carriers.**
  - `MultilinearMap` is semilinear at the pin, so `Gate` is `MultilinearMap (RingHom.id k) …`.
  - Price systems live on `EuclideanSpace ℝ (Fin 2)` over `TauCeti.CoordTensor`.
- **Elaboration.** `lake env lean <Suggested.lean>`, run from the content checkout at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c), exits 0. It gives exactly **10** warnings ``declaration uses `sorry` ``, at lines 222, 230, 365, 370, 376, 390, 434, 605, 619 and 630 (the ten theorems), and no other message.
- **`#check @name` pass.** All 60 named declarations were `#check`ed in one scratch copy of the final file (`#check @TauCetiRoadmap.RankTestsAndBlockApproximation.<name>` for each), which elaborated with exit 0 and no error.
  - I compared each elaborated type with its README statement, and every binder is in the declaration's own signature.
  - The one change is `pad`: `[Field K]` is no longer a section binder, as the type never needed it. `@pad : {K : Type u_1} → {X : Type u_2} → [DecidableEq X] → {S S' : Finset X} → S ⊆ S' → CoordTensor K ↥S → CoordTensor K ↥S'`.
  - `DetectorTest.bound` takes `k` explicitly.

## Adversarial pass

"Lean-checked" means proved in this run, by a proof and not `sorry`, in a scratch copy of the final `Suggested.lean` with the checks appended: 11 `example`s and one auxiliary inductive. With `Mathlib.FieldTheory.Finite.GaloisField` added to the scratch header for the field check, the copy elaborated with exit 0 and no message besides the 10 `sorry` warnings of the file itself. Other values in the table were computed by hand.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `Tuple.Near` (1.2) | δ < 0; δ = 1 | dim S ≤ dim t and dim t ≤ dim S + δ·dim t force dim t = 0 when δ < 0; with δ = 1 any isomorphism and S = 0 pass | negative errors reach only zero-dimensional tuples | none |
| `Approx` (1.3) | `of_copies` with I empty; the product over the empty family | Lean-checked: for a copy of the rules with no `[Nonempty I]`, the term `of_copies (I := Empty) (pi (t := fun _ : Empty => t) fun i => i.elim)` proves every tuple approximable with every error; `Approx.of_copies` takes `[Nonempty I]` in its signature, which `Empty` does not satisfy; the empty product is the zero tuple, approximable with any error | `[Nonempty I]` is essential and present | none |
| `IsLight` (1.7) | n = 0, 2 | the error `((n : ℝ) ^ 30)⁻¹` is 0 at n = 0 (junk value) and 2^(−30) at n = 2 | harmless, as `IsLarge` needs n > 1 | none |
| `run`, `rankFrac` (2.1, Conventions) | the empty matrix; the identity program with W = Unit and no cells | Lean-checked: `rankFrac` of a matrix on `Empty` is 0. By hand: with no cells the run is on W × (∅ → M), a singleton for W = Unit, whose one entry is the constant gate, so ρ = 1 when that constant is nonzero | ρ = 0 at the empty matrix, as Conventions say | none |
| `Approx.stable` (3.3) | a template; the empty product; copies of copies | template: ι = Unit, δ = 0 and S the whole space give dim ≤ dim + 0; the empty product is at depth 0 with ι empty; (t^I)^J ≅ t^(I × J) needs depth invariant under isomorphism, which holds by induction on depth | holds | none |
| `AtDepth.propagate` (3.5) | s = 2, #A = 7, templates of dimensions 1 and 1 with multiplicities 6 and 1; #A < s; the step m + 1 | r = ⌊7/2⌋ = 3, dim t = 3 ≤ 3s = 6, r·dim t = 9 ≤ 2·7 = 14; for d ≤ 3s take r = 1; p = codim S ≤ δ·d; at depth m + 1, `withOps` of `ofMatrices L` at op + x·d is `ofMatrices (L + x • D)` for the matrices D of d | holds over every field (over 𝔽₂ the line hypothesis reads P(L + D) → P(L), still a hypothesis) | none |
| `RecipeExclusion` (6.2) | bits G = 1000; bits G = 1585; the empty list; I empty | at bits G = 1000, 2^(1000/1000) = 2 < 3 = 3·1, so no w ≥ 1 exists; at 1585, 2^1.585 ≈ 3.0003 ≥ 3: satisfiable. Lean-checked: `recipe M T [] = 1`. By hand: for the empty list the conclusion is rank(1_S ⊗ sh − R ⊗ 1) > τ·#S·#G² for every R; over ℂ the Fourier transform in the second register gives Σ_χ rank(1_S ⊗ diag χ − R), and rank(1_S ⊗ diag χ − 1_S ⊗ diag χ′) ≥ #S·#G/2 for χ ≠ χ′, so the sum is at least about #S·#G²/4 > τ·#S·#G² | non-vacuous; the degenerate case is true | none |
| Summary bullet "Recipe exclusion" | repertoire of size 0 | 6.2 allows size C ≤ w with w ≥ 1, so the empty repertoire (size 0) is covered; the bullet read "size w ≥ 1", which excluded it | bullet narrower than 6.2 | now "size at most w, where w ≥ 1" |
| shear convention (5.3, 6.2) | G = ℤ/2, S = Unit; ℤ/3 | Lean-checked: `shearMatrix` over `ZMod 2` with S = Unit has entry 1 at (((), 1), 0), (((), 1), 1) and 0 at the diagonal entry at (((), 1), 1), matching Conventions (entry at (y, x) is 1 when y = f(x)). By hand, for ℤ/3, (0, 1) ↦ (0, 1) ↦ (2, 1) ↦ (2, 0) = (−1, 0), not the swap (1, 0) | consistent with 5.3(a) | none |
| `RecipeExclusion.of_algebra` (6.2(b)) | k ⊆ K | a field map is injective; ranks are kept (Tau Ceti `Matrix.rank_map`); `shearMatrix` maps to `shearMatrix` (entries 0 and 1); approximability base-changes with the same repertoire size (1.6) | holds | none |
| `recipeExclusion_of_charZero` (6.2(c)) | CharZero k | CharZero gives Infinite; ArithmeticTensorPricesPartII §9.3(b), read at 571f6d5, gives a price system on ℝ² with Euclidean wires over every field of characteristic 0; then (a) | holds | none |
| `not_forall_readsWith` (6.3) | perfect readers; b < 0; the defect | readers with A_(j₀) = 1_S and A_j = 0 read with (0, 0); b < 0 makes `ReadsWith` false and the conclusion trivially true; defect 1 ⊗ BB′ − AA′(R′R ⊗ 1) = E(1 ⊗ B′) + AE′(R ⊗ 1); step 2 gives b + #J·e (uses e ≥ 0, a hypothesis); gathering gives Σ_g τ·#S·#G = τ·#S·#G² | holds | none |
| `IsTester`, `cap`, `IsLarge` (7.2) | n⁵ ≥ 1000; α = 0; α = 1; D = K₀ = 0 | Lean-checked: `cap 0 0 r n = 1`. By hand: 3⁵ = 243 < 1000 ≤ 1024 = 4⁵; α = 0 needs n^(−4) ≤ 2^(−2000), so n ≥ 2^500; α = 1 is never large, since n⁴·2^n > τ | as the 7.2 Checks say | none |
| `not_isTester` (7.3) | W empty; R nonempty and M empty; the parameters of 6.3; n = 4 | Lean-checked: for n > 1 there is no tester with W empty, nor with R nonempty and M empty (the run is empty, ρ = 0 < 1 − n^(−10)); a field with 4² elements exists (`GaloisField 2 4`, whose `GaloisField.card` at the pin is stated with `Nat.card`, with `Fintype.ofFinite`), so the hypothesis on F is satisfiable at n = 4. By hand: #I = n⁴, b = n²·n^(−10), #J = 2^n, e = α^(n²), w = cap, δ = 3·#R·n⁴·n^(−30), bits G = n·n⁴ = n⁵, so the hypotheses of 6.3 are the third, fourth and fifth conjuncts of `IsLarge` | holds without nonemptiness | none |
| Summary bullet "Testers" | the exponent's name | 1.7 and 7.3 write K₀; the bullet wrote K | notation only | now K₀ |
| `DetectorTest.score` (8.1) | ι empty; the full test with q = 0, C = k, ι = Unit | Lean-checked: the score on `Empty` is 0. By hand: the full test with ι = Unit has output k, so its score is 1 = (dim C)^(q+1) | the C01 convention holds | none |
| `DetectorTest.bound` (8.6) | q = 0, one row, column and term, C = k | Lean-checked: for the test with `Unit` rows, columns and terms over ℚ, `DetectorTest.bound ℚ D = 5` = 1 + 1·(2·2)^1 | as the 8.6 Check says | none |
| `Vault.HasGap` (8.2) | I empty, any δ > 0 | Lean-checked: for a vault on `Empty` and δ > 0, `¬ v.HasGap D δ T`: #ι = 0·#B′ = 0, both scores are 0, and 0 + δ ≤ 0 fails | no gap on an empty I | none |
| `Works` (8.2) | M empty | B′ = M^[n²] is empty, so every word is the empty matrix and is corrected; ι is empty and score_D(S) = 0, so a gap needs only δ ≤ score_D(vac, …, vac), which is possible for I nonempty | working detectors exist with M empty | `[Nonempty M]` stays in 8.7 |
| `not_works_of_isAlgClosed` (8.7(a)) | kernel arithmetic; workspace; q = 0, K₀ = 1; δ ≥ b | n^(−20)·b·#I^(q+1) = n^(−10)·(b/δ)·n^(−10)·δ·#I^(q+1) ≤ n^(−10)·h; h ≤ b·#I^(q+1) ≤ n·n^(K₀(q+1)); for q = 0, K₀ = 1 the workspace bound is n² and h ≤ n·#I ≤ n²; for δ ≥ b, α = 0 | holds; `[Nonempty I]` derived, not assumed | none |
| `exists_forall_not_works` (8.7(b)) | uniformity; base change to the algebraic closure | b depends on (#Col, dim C, q) and α on (b, δ); N of 7.2 depends on (α, 1 + K₀(q + 1), K₀, q + 1); a prime n ≥ max(n₀, N) with b ≤ n and b/δ ≤ n^10 depends on (n₀, q, δ, K₀, c, d), and in Lean n is chosen before C, D and the detector; the base change of D has the same #Col, and finrank of the base-changed C is d (8.3) | holds | none |
| `exists_forall_not_works_of_charZero_or` (8.7(c)) | both disjuncts | CharZero k gives CharZero of the algebraic closure, then 6.2(c); Euc of the algebraic closure, which is infinite, gives 6.2(a); then (b) | holds | none |
| `pad` (restated, SpectralPointsOfPlacedTensors 1.1) | K with no structure; S = S′ | `CoordTensor K ι` needs nothing of K, and the body only reindexes `T.coeff`; with S = S′, every site of S′ lies in S, the dimension is `T.dim`, and the coordinate is `T.coeff` up to `Fin.cast` along `rfl` | the dropped `[Field K]` is unused, the elaborated type is unchanged, and the body is identical to the supplier's | section `variable` line without `[Field K]` |
| restated `IsNonzero`, `label`, `IsPrice`, `PriceSystem` | the supplier's Lean file at 811058e | `diff` of the bodies: empty | faithful | none |

## Dependency check

`gate --depcheck` with the brief's command:

```
depcheck: 56 roadmaps, 192 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The roadmap is at merge-order line 513, after both of its roadmap suppliers: SpectralPointsOfPlacedTensors at line 510 and ArithmeticTensorPricesPartII at line 512.

## Section check

`gate --sections` with the brief's command, against content main a47988c:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

I also read every cited supplier section at those heads, with `roadmaps show`. Each one exists and states what this roadmap uses:

- SpectralPointsOfPlacedTensors §§1.3, 1.4(a), 3.1(d), 4.1, 4.3, 4.4, 4.5 and 5.1, with the hypotheses used;
- ArithmeticTensorPricesPartII §§8.4 and 9.3(b) (9.3(b): for every field of characteristic 0 there is a price system on ℝ² with the Euclidean distance as wire pseudometric).

## Other checks

- **Full gate** on a scratch clone of content main a47988c with the package in place (`gate <clone> RankTestsAndBlockApproximation --base origin/main --order <merge order>`), with exit 0:

  ```
  gate RankTestsAndBlockApproximation: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  ```

- **`roadmaps resolve`**, against main a47988c and 420 open roadmap pull requests, reports "Cross-roadmap citations found nowhere: None. Lean names found nowhere: None."
  - The brief's earlier list of three names found nowhere (`Tuple.ofMatrices`, `Tuple.withOps`, `Vault.Corrects`) was leads only. All three are declarations of `Suggested.lean`, at lines 88, 107 and 558.
- **Library near-matches.** The scratch list has no Loogle hit for any declaration of this file, and LeanSearch was unavailable (HTTP 500/502). My own greps of the pinned trees for the objects (Kronecker and block-diagonal ranks, price systems) found nothing that proves a target.
- **Elaborated-signature lead.** The one flagged binder was `[Field K]` on `pad`. It is not needed, and it is now gone from the section `variable` line (This run).

## Sources

There was no new fetch, and `sources.toml` is unchanged: OAI26TCD and OAI26lib, both `certified`, licence class author-page.

- The README cites the library by module and declaration name.
- It cites the manuscript only in Scope and ownership, by printed statement numbers and pages.
- No text was copied from either.

## Notes for the maintainers

- PlanarPricesInPositiveCharacteristic comes after this roadmap in the merge order and provides Euclidean planar price systems in prime characteristic. Once it is on main, 6.2(a) with it gives the recipe exclusion over those fields. That consequence belongs in PlanarPricesInPositiveCharacteristic, which may cite 6.2(a), 7.3 and 8.7 here; nothing here changes.
- Both suppliers of sections are still open pull requests: SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII. This roadmap merges after them.
