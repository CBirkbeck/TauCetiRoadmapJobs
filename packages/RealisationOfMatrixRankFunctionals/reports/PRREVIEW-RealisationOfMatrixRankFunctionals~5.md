# Review of RealisationOfMatrixRankFunctionals (pull request #7014 at 88c90c4)

**Verdict:** needs changes

**Summary.** Changes are needed, on two findings, neither about the truth of a kept statement: this head removes the filed sections on labelled functionals and their realisation (the roadmap's filed headline theorems, which three other open roadmaps cite as suppliers), and the four headline theorems the README now names are statable at the pins but absent from `Suggested.lean`. Every statement of the three kept layers was recomputed and checked against its source file and the supplier, and none is wrong. There are two small corrections and two format notes, none blocking. Whether the roadmap is to be split, and under which name the kept half lives, is left to the human reviewers.

## R01 (P1) — The head drops the filed sections on labelled functionals and their realisation, which are the roadmap's filed headline theorems

The filed text (board issue 36844) asks for six sections. This head carries the notation and §6 (words, normal forms, the rank formula, convergence, Lipschitz bounds, dense generation) and nothing of §§1–5: length functions and the realisation of one-sided labelled functionals by finite-mass systems (§1), two-sided functionals, ultralimits, transposition and tags (§2), their realisation (§3), interval systems (§4) and shift-preorder functionals with their level and all-level realisations (§5). The filed scope opens with exactly these ("This roadmap proves that functionals on matrices with labelled columns … are … ranks or relative sizes of subspaces"), so the statements the roadmap was filed for have no provider here. The previous head carried them as Layers 4–9 with seven Lean statements; the README at this head has no Layer 4 and its Scope section names no owner for the removed material.

A reader of the neighbouring roadmaps is left with broken supplier citations. At their open heads, GaussianModelsFromPlanarPricesPartII cites `RealisationOfMatrixRankFunctionals §§4.1, 4.2, 7.1, 7.2, 7.4, 7.6, 8.2, 8.3` on ten `*Needs:*` lines (README lines 50, 79, 100, 132, 257, 295, 361, 427, 477, 590), EntropyProfilesAndGaussianModelsPartII cites `§§9.1, 9.4, 9.5` (lines 579, 606, 634), and ArakelovDegreesOnArithmeticGaussianGeometriesPartII cites `§9.1` (line 940). LatticeSystemsWithRealScalingAndPlaces (line 1258) still describes this roadmap as the owner of "the realisation theorems for matrix rank functionals". None of these sections exists at this head, and no roadmap on main, open pull request or planned Part states them.

The smallest repair is to restore Layers 4–9 under their ids, with their Lean statements, as they stood at the previous head (that text was reviewed and had no open finding), keeping whatever edits to Layers 1–3 are wanted. If the intention is a split, the removed sections need a named owner that the citing roadmaps can point to before this text can drop them; that decision is under "For the human reviewers".

## R02 (P2) — The four headline theorems of the Summary are statable at the pins and none is stated in `Suggested.lean`

The Summary (lines 5–10) names four headline theorems: normal forms, the rank formula, the Lipschitz bounds and dense generation. `Suggested.lean` states two definitions, the inclusion of column spans under label-increasing matrices and the field case of column spans, which are API of 1.3; its docstring says only "Other targets are not restated here" (line 13) and names no headline as not statable. So the acceptance test does not test the results the roadmap exists for.

They are statable. A probe file with the file's own `colSpan`, the matrix action, an inductive type of subspace words on coordinates `Fin n` and its evaluation elaborates against `Mathlib.LinearAlgebra.Matrix.Rank` with `sorry` as the only warning:

```lean
inductive SubspaceWord (R : Type u) (Λ : Type v) : ℕ → Type (max u v)
  | gen (g : Λ) : SubspaceWord R Λ 1
  | zero (n : ℕ) : SubspaceWord R Λ n
  | inf {n} (w w' : SubspaceWord R Λ n) : SubspaceWord R Λ n
  | sup {n} (w w' : SubspaceWord R Λ n) : SubspaceWord R Λ n
  | map {n m} (t : Matrix (Fin m) (Fin n) R) (w : SubspaceWord R Λ n) : SubspaceWord R Λ m
  | comap {n m} (t : Matrix (Fin m) (Fin n) R) (w : SubspaceWord R Λ m) : SubspaceWord R Λ n
theorem SubspaceWord.exists_normalForm [CommRing R] {n : ℕ} (w : SubspaceWord R Λ n) :
    ∃ (N m : ℕ) (g : Fin N → Option Λ) (k : Matrix (Fin m) (Fin N) R) (p : Matrix (Fin n) (Fin N) R),
      ∀ (W : Type (max u v)) [AddCommGroup W] [Module R W] (U : Λ → Submodule R W),
        w.eval U = (colSpan (fun j => (g j).elim ⊤ U) (1 : Matrix (Fin N) (Fin N) R) ⊓
          LinearMap.ker (matrixAct (W := W) k)).map (matrixAct p)
```

The normal form needs no system at all (the value of a word is a submodule of `Fin n → W` for any family of submodules). The rank formula elaborated in the same file in the additive form `rel([k; p][U∘g], 0) = rel(k[U∘g], 0) + rel(w(U), 0)` over a measured-system predicate; the previous head of this file already carried `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and `IsStrictCompleteSystem` with real bodies, which is all that the rank formula, the Lipschitz bound and dense generation need. Lattice words need a reindexing of `Fin n ⊕ Fin m` or coordinates in `Type` with `Fintype`, as the source development does.

Repair: state the four headlines with the few definitions they need, or, for any the author judges not statable, name it in the module docstring with the carrier it lacks. If R01 is repaired by restoring the earlier layers, and the Summary's headlines become the realisation theorems again, the restored Lean statements answer this finding.

## C01 — `metadata.toml` has no `core = true`

The file holds only `topic = "math.RA"`. The roadmap is linear algebra over commutative rings (matrices, submodule lattices, ranks), one of the core areas, so workers that choose core roadmaps pass it over. Add the line `core = true` after the topic.

## C02 — 3.2 cites `Filter.Tendsto.sub` for ranks that the Conventions place in [0, ∞]

The Conventions (line 33) say ranks lie in [0, ∞], and the route of 3.2 (lines 244–246) takes the limit of a difference with Mathlib `Filter.Tendsto.sub`. That lemma (`Topology/Algebra/Group/Defs.lean`, the additive form of `Filter.Tendsto.div'`) asks for continuous subtraction, which the extended nonnegative reals do not have; the lemma for them is `ENNReal.Tendsto.sub` (`Topology/Instances/ENNReal/Lemmas.lean`), with a finiteness side condition. The statement is true either way, since ranks are finite in a finite-mass system and the second rank is at most the first. Say in 3.2 that the ranks are read as real numbers there, or cite the lemma for [0, ∞] with the finiteness that 10.2 of the supplier gives.

## N01 — One supplier section is still cited by a bare number

In the Conventions (line 25) "(10.2)" means ContinuousRankLatticesAndFiltrations §10.2; the sentence before it writes the roadmap's name and a sign. It is not ambiguous here; writing the name and sign would make it uniform.

## N02 — Two Lean signatures are wider or narrower than their sentences in 1.3

`colSpan_mul_le_colSpan` holds for any monotone family of submodules and any column type, with no system, while the bullet of 1.3 states it for U : T → Sub(1); a clause as for `colSpan` ("stated for any monotone family of submodules") would match them. `finrank_colSpan_top` elaborates without `[Fintype ι] [Fintype κ]`, since Mathlib's `Matrix.rank` is the rank of the span of the columns over any semiring.

## Questions for the author

- After the cut the roadmap's own headlines are intermediate results for other roadmaps. Which result is it now written for, and through which roadmaps? Neither the README nor the filed text names one in a sentence I could quote, so I propose none.

## Previous findings

The previous review had no findings and no small corrections, and two format notes.

- N01 (the module structure at R = ℤ in the realisation theorems): the passage it concerned, Layer 9, is not in this head; it returns with the repair of R01.
- N02 (supplier sections cited by a bare number): partly repaired by removal; "(10.2)" in the Conventions remains, carried as N01 above.

## Supplier citations

Each opened in ContinuousRankLatticesAndFiltrations at the head of its open pull request (6aa627a).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | Sub(ι), closure under sums and images |
| 1.3 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | column image v·U, powers, products |
| 1.3 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms: bounded-lattice maps commuting with images and preimages |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | direct sum A ⊕ B |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | |
| 2.2 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 2.2 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated family; (b) least system; ℤ/4 Check agrees |
| 2.3 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | normal form (a) and its route by adjoining coordinates |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | finite-mass systems, rank |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity; rank of direct sums |
| 3.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 3.3 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | rank distance rd |
| 3.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | triangle inequality and the four contractions, in every measured system |
| 3.3 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) a continuous rank lattice whose rel is the relative size |
| 3.4 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |

Dependency check: `depcheck: 168 roadmaps, 1163 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, with the supplier read at the head of its open pull request.

## Verified sound

| statement | instances tried | computed | other side | result |
|---|---|---|---|---|
| 1.1 label-increasing; products, blocks, selection matrices | {0<1} over ℤ: (1) from (0) to (1), and reversed; [1 1] from (0,1) to (1) and to (0); incomparable labels, 2×2 | holds, fails; holds, fails (1 ≤ 0); only diagonal matrices | Lean body `t k i ≠ 0 → a i ≤ b k`; AAC26 MeasuredSystems/GeneralPosition.lean line 17 | agrees |
| 1.1 vs Mathlib `Matrix.BlockTriangular` (Scope) | total preorder; b = (x, y) incomparable | agree for the opposite order; every 2×2 matrix block-triangular, diagonal ones label-increasing | `∀ i j, b j < b i → M i j = 0`, Block.lean | agrees |
| 1.2 right-invertible | (2) over ℤ, ℚ; [t 1]·[0; 1]; S_f·S_fᵀ, f injective; 0×1 and 1×0 | no, yes; t·0 + 1 = 1; δ; yes, no (product is the 1×1 zero) | `Matrix.mulVec_surjective_iff_exists_right_inverse` at the pin; AAC26 LatticeSystemsAndDegrees/GeneralPosition.lean line 24 | agrees |
| 1.3 column span, label-increasing inclusion | κ empty; ι empty; q_ki ≠ 0 forces U(a′_i) ⊆ U(a_k); v = [[1,1],[1,2]], U = (K, 0) | 0; 0; q_i·u ∈ ∏U(a_k); line K·(1,1) | Lean `colSpan_mul_le_colSpan` (zero matrix when κ empty gives ⊥); source lines 50–57 | agrees |
| 1.3 field case, `finrank_colSpan_top` | U_i = K | span of the columns of v | `Matrix.finrank_span_range_col : finrank (span (range A.col)) = A.rank` | agrees; not closed by `rfl`, `simp`, `exact?` |
| 2.1 words; constant family | U_g = V; t⁻¹0_1, t = [1 1]; Λ empty | V^ι at every step; {(x, −x)}; no lattice word | source lines 70–99; TFR/GenDirectSumSubmodules.lean lines 53–67 | agrees |
| 2.2 values of words | [1 1]·(e ⊕ e′); [t 1]·(e ⊕ e″); e ∩ 1⁻¹e′; ι′ empty; field, U_g = K, U_h = 0 | e + e′; te + e″; e ∩ e′; 0 by the 0×1 matrix; ker t for every t | source line 101 (generated family); TFR file line 83 (powers) | agrees |
| 2.3 normal forms | g ∩ g′; t⁻¹0_1; g ⊕ g; e ∩ t⁻¹e′ onto | ([1 −1]; [1 0]); (∗,∗; [1 1]; 1₂); (no rows; 1₂); solve y from (a, d), then y′ from (a′, td − c) | AAC26 LatticeSystemsAndDegrees/DirectSumSubmodules.lean lines 35–44, 130; GeneralPosition.lean lines 159, 166 | agrees |
| 3.1 rank formula | g ∩ g′; t⁻¹0_1 in the field system; k = 0, p = 0 | rank U + rank U′ − rank(U + U′); 2 − 1 = 1; 0 − 0 = 0 | modular law; antidiagonal of rank 1; GeneralPosition.lean line 174 | agrees |
| 3.2 convergence | point filter, rel doubled, U_g = V_g = 0, word 0⁻¹0_1 | Λ-labelled spans 0 in both; word rank 1 against 2 | hypothesis with ∗ fails (W has rank 1, 2); source line 182 quantifies over `Option A` | agrees |
| 3.3 Lipschitz bounds | g ⊕ g, U_g = K, V_g = 0; 0_ι; field system for each operation | 2 = 1 + 1; 0 ≤ 0; image, preimage, ∩C, +C each a quotient or subspace of A/(A ∩ B) | supplier §10.1 lists the four contractions in every measured system; TFR file line 88; GeneralPosition.lean line 192 | agrees |
| 3.4 dense generation | Λ empty; U_g = K, U_h = 0; U_g = K alone, ℓ = K·(1,1); φ preserving rel | iff every 𝓛(ι) empty; distance 0; 1 + 0 = 1; rel(φS, e(φ∘U)) = rel(S, e(U)) | source line 249 (same two conditions, for the lattices of a lattice system) | agrees |

- Downstream use: comparison of labelled formulas with lattice words (DimensionModulesAndDefinableSubspaces 8.2, Check), 4 clauses: lattice word → 2.1; data (g; k; p) → 2.3; value in every system → 2.3 with supplier §9.1; [k; p] right-invertible → 1.2, 2.3.
- Downstream use: ranks of words converge when ranks of column spans do (EntropyProfilesAndGaussianModelsPartII 8.3), 5 clauses: finite-mass systems → supplier §10.1; column spans labelled by Λ ∪ {∗} → 1.3; subspace words → 2.1; data independent of the system → 2.3; limit → 3.2.
- Downstream use: the realisation theorems of the filed text (its §1(b), §3, §5(c)), which GaussianModelsFromPlanarPricesPartII and EntropyProfilesAndGaussianModelsPartII cite: no provider at this head (R01).
- Filed text: 7 sections compared (scope and notation, §§1–6); departures: R01. §6 is carried: (a) → 2.2, (b) → 2.3, (c) → 3.1, (d) → 3.2, (e) → 3.3 (both filed bounds stated, with the rel bound for subspace words added), (f) → 3.4; its citations follow the supplier's present numbering (§§1.2, 9.1–9.4, 10.1–10.3).
- Source locators: 10 of 10 sections checked against 6 files of AAC26 at commit 91ea0fd, fetched from the repository of the edition's author.
- Library declarations opened at the pin: `Matrix.rank`, `Matrix.cRank`, `Matrix.finrank_span_range_col` (LinearAlgebra/Matrix/Rank.lean), `Matrix.mulVec_surjective_iff_exists_right_inverse` (NonsingularInverse.lean), `Matrix.BlockTriangular` (Block.lean), `Matrix.fromBlocks`, `fromRows`, `fromCols`, `submatrix`, `transpose`, `LinearMap.pi`, `Submodule.map`, `Filter.Tendsto.div'` with its additive form, `ENNReal.Tendsto.sub`. Tau Ceti: matroid rank functions and `rankAtStalk` exist, as the Scope section says.
- Cross-roadmap citations resolved: 16 rows above, 8 distinct supplier sections, all present; the two consumers named in the README cite §§1.1, 2.1 and 2.3, which exist.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else. One-tactic probe: neither theorem closes with `rfl`, `simp` (with the definitions unfolded), `aesop` or `exact?`.
- Signatures: the four elaborated types compared with 1.1 and 1.3; no binder lost; differences in N02.

Overlap check: read DimensionModulesAndDefinableSubspaces, DimensionModulesAndDefinableSubspacesPartII, EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, ArithmeticGaussianGeometriesPartII (no roadmap on main and none by results is listed); label-increasing matrices, column spans, subspace and lattice words and their normal forms: owner this roadmap, cited by the first three and the last; nothing owned twice. The realisation theorems, which LatticeSystemsWithRealScalingAndPlaces attributes to this roadmap, have no owner at this head (R01).

Source independence: 15 passages compared with 1 source (6 Lean files of AAC26, which hold no prose), none shared, and no declaration name or binder list reused; largest share AAC26, 10 of 10 locator lines; contents: the source has no table of contents; Layers 2–3 share the declaration order of one file where 2.1 → 2.3 → 3.1 → 3.2 force it: independent.

Research link: the kept layers are the word calculus of the Alpöge–Anonymous–Claude development (2026, readable edition Sutherland), used there in its framework of submodule systems; the supplier compares measured systems with bivariant Sylvester rank functions (Li 2021). Rests on the README's source lines and the supplier's README; this README names no published result.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics and importance for 2.3, 3.1, 3.2, 3.3, 3.4, carried by AAC26 (LatticeSystemsAndDegrees/GeneralPosition.lean, TFR/GenDirectSumSubmodules.lean); two additions are short corollaries (rel bound for subspace words; dense generation under morphisms). Field: algebra. No cited author matches the pull request's.

## Not verifiable

- 2.2(c): the three sums and intersections of values of lattice words were not located as declarations in the two files 2.2 cites; they were checked by computing the explicit words of the route.
- Whether the removed sections are stated elsewhere in work not visible here (a board package not yet opened as a pull request) was checked only against the roadmaps on main and the open pull requests.

## Source issues

- none

## For the human reviewers

- Split: the description says the roadmap "was cut back to its Layers 1–3"; the filed target (board issue 36844) still asks for the realisation theorems, and three open roadmaps cite the removed §§4–9. Whether to split, and who owns the removed half, is yours.
- Name: the folder and Lean namespace are `RealisationOfMatrixRankFunctionals`, the README title is "labelled matrices, column spans and lattice words", and no rank functional or realisation remains in the text.
- Licence: AAC26 is recorded as Apache-2.0 from the repository of the edition's author; its licence file was not opened in this review.
