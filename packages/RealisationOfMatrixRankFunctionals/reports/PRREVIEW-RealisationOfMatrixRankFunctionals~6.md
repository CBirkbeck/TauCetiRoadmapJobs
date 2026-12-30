# Review of RealisationOfMatrixRankFunctionals (pull request #7014 at a68f833)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the three layers and each of the eight sorried Lean theorems was recomputed on instances, read against its source file and against the supplier's sections, and none is wrong; the four headline theorems are now stated in `Suggested.lean`. There is one small correction (a sentence of the description written for an earlier head) and one format note, neither blocking. Two things are left to the human reviewers: other open roadmaps still cite the sections on rank functionals that this roadmap no longer has, and the folder name no longer describes the content.

## C01 — The description says two Lean statements were added; the head states eight theorems

The last paragraph of the description ends "Claude Fable 5.2 checked it and added two Lean statements". That was true of the head before the repair. At this head `Suggested.lean` has eight sorried theorems and fourteen definitions: the two statements of 1.3, the two normal forms of 2.3, the rank formula of 3.1, the two bounds of 3.3 and dense generation under morphisms of 3.4. A reader of the description expects a file that states two things. Text that would be right: "… checked it; `Suggested.lean` states the four headline theorems (2.3, 3.1, 3.3, 3.4) and the label-increasing inclusion of 1.3 with its field case."

## N01 — Two hypotheses of `GeneratesDensely.map` are wider than its proof uses

The statement assumes both systems measured (`hM`, `hM'`); the route of 3.4 uses of the source system only that it is a submodule system (so that values of lattice words are distinguished) and of the target nothing beyond the morphism. This matches the README ("in a measured system") and is harmless; a clause in the docstring would say so.

## Questions for the author

- The roadmap's headlines are intermediate results for other roadmaps. Which result is it written for, and through which roadmaps is that reached? Neither the README nor its consumers' texts name one in a sentence that could be quoted in the Summary, so none is proposed here.

## Previous findings

- R01 (the head drops the sections on labelled functionals and their realisation) — not repaired, and no longer raised. The README still ends at Layer 3 ("Layer 3 uses the rank formula to prove convergence of ranks and treats Lipschitz bounds and dense generation"). Its two grounds do not hold at this review: no filed text is held for this roadmap, so there is no filed statement to depart from; and the roadmap is new to main, so no published id is dropped. The description states the cut ("the layers on rank functionals and their realisation were removed"). What it leaves for other roadmaps is under "For the human reviewers".
- R02 (the four headlines statable and absent from `Suggested.lean`) — repaired. The module docstring now reads "Every headline theorem of the README is statable at the pins and is stated here", and the file declares `SubspaceWord.exists_normalForm`, `LatticeWord.exists_normalForm`, `SubspaceWord.rank_wordValue_eq`, `SubspaceWord.rel_wordValue_le`, `LatticeWord.rel_wordValue_le` and `GeneratesDensely.map`, each checked below.
- C01 — not repaired: deferred (D01)
- C02 (3.2 cites `Filter.Tendsto.sub` for ranks in [0, ∞]) — repaired: "All these ranks are finite (Conventions), and they are read as real numbers here."
- N01 (a supplier section cited by a bare number) — repaired: "(ContinuousRankLatticesAndFiltrations §10.2)".
- N02 (two signatures wider than their sentences in 1.3) — repaired: "stated for every monotone map from T to the submodules of W, with no system, and columns of q indexed by any type"; "for index types of any size".

## Deferred findings

- D01 — stands

## Supplier citations

Each opened in ContinuousRankLatticesAndFiltrations at the head of its open pull request (6aa627a).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | Sub(ι); closure under sums, images, preimages |
| 1.3 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | column image v·U, powers, products, direct sums |
| 1.3 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms: bounded-lattice maps commuting with tA and t⁻¹B |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | A ⊕ B as an intersection of preimages under restrictions |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | |
| 2.2 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 2.2 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated family; (b) least system; its ℤ/4 Check gives the same three subgroups |
| 2.3 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | normal form (a), route by adjoining coordinates |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | finite-mass systems, rank(A) = rel(A, 0) |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity in every measured system; ranks finite at finite mass |
| 3.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 3.3 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | rank distance, with rd = rel + rel in its Conventions |
| 3.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | triangle inequality and the four contractions, in every measured system |
| 3.3 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) a continuous rank lattice whose rel is the relative size |
| 3.4 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |

Dependency check: `depcheck: 165 roadmaps, 1148 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, the supplier read at the head of its open pull request.

## Verified sound

| statement | instances tried | computed | other side | result |
|---|---|---|---|---|
| 1.1 label-increasing; products, blocks, selection matrices | {0<1} over ℤ: (1) from (0) to (1) and back; [1 1] from (0,1) to (1), to (0); S_f, S_eᵀ entrywise | holds, fails; holds, fails; conditions b_f(k′) ≤ b′_k′ and a′_i′ ≤ a_e(i′) | Lean body `t k i ≠ 0 → a i ≤ b k`; AAC26 MeasuredSystems/GeneralPosition.lean line 17 (column label ≤ row label) | agrees |
| 1.1 vs `Matrix.BlockTriangular` (Scope) | total preorder; b = (x, y) incomparable | agree for the opposite order; all 2×2 block-triangular, only diagonal label-increasing | `∀ i j, b j < b i → M i j = 0` at the pin | agrees |
| 1.2 right-invertible | (2) over ℤ, ℚ; [t 1]·[0; 1]; S_f·S_fᵀ; 0×1, 1×0 | no, yes; 1; identity for injective f; yes, no | `Matrix.mulVec_surjective_iff_exists_right_inverse` at the pin; AAC26 LatticeSystemsAndDegrees/GeneralPosition.lean line 24, TFR/GenDirectSumSubmodules.lean lines 22–35 | agrees |
| 1.3 `colSpan_mul_le_colSpan` | κ empty; q_ki ≠ 0, u ∈ U(a′_i); v = [[1,1],[1,2]], U = (K, 0) | ⊥ ≤ ⊥; q_ki·u ∈ U(a_k), so (vq)_i·u ∈ v[U∘a]; line K·(1,1) | README bullet; source lines 50–57 (span as image of the product) | agrees; not closed by one tactic |
| 1.3 `finrank_colSpan_top` | U_i = K, any index types | span of the columns of v | `Matrix.rank` = `toNat` of rank of span of range `col`; `Matrix.finrank_span_range_col` | agrees; not closed by `rfl` or `simp` |
| 2.1 words, values, generators | U_g = V constant; t⁻¹0_1, t = [1 1]; Λ empty; g ⊕ g | V^ι at each step; {(x, −x)}; no lattice word; list [g, g] by `rfl` | source lines 70–99; TFR file line 67 (constant family gives powers) | agrees |
| 2.2 values of words | [1 1]·(e ⊕ e′); [t 1]·(e ⊕ e″); e ∩ 1⁻¹e′; ι′ empty; field, U_g = K, U_h = 0 | e + e′; te + e″; e ∩ e′; 0 via the 0×1 matrix; ker t for every t | source line 101 (generated family ⇔ value of a word); TFR file line 83 (powers) | agrees |
| 2.3 `SubspaceWord.exists_normalForm` | g; 0_ι; g ∩ g′; t⁻¹0_1; t⁻¹w in general | (g; no rows; (1)); N = 0 gives ⊥ = ⊥; ([1 −1]; [1 0]); (∗,∗; [1 1]; 1₂); {x : ∃y ∈ X, ky = 0, tx = py} | source line 159 (same quantifier order: data before the system) | agrees |
| 2.3 `LatticeWord.exists_normalForm` | g ⊕ g; t·e; e ∩ t⁻¹e′ | (g, g; no rows; 1₂); [k; tp] = diag(1, t)[k; p]; solve y from (a, d), then y′ from (a′, td − c) | source line 166, with right-invertibility of `fromRows k p` | agrees |
| 3.1 `SubspaceWord.rank_wordValue_eq` | g ∩ g′; t⁻¹0_1 in the field system; k, p empty | rank U + rank U′ − rank(U + U′); 2 − 1 = 1; 0 = 0 − 0 | rank–nullity (supplier §10.2); ⊤ distinguished as 0⁻¹(0); subtraction in [0, ∞] exact since the subtrahend is finite and ≤ | agrees; source line 174 |
| 3.2 convergence | point filter, rel doubled, U_g = V_g = 0, word 0⁻¹0_1 | Λ-labelled spans 0 on both sides; word rank 1 against 2 | with ∗-labels the hypothesis fails (rank W is 1, 2); source line 182 quantifies over `Option A` | agrees |
| 3.3 `SubspaceWord.rel_wordValue_le`, `LatticeWord.rel_wordValue_le` | g ⊕ g, U_g = K, V_g = 0; 0_ι; each operation from axioms (i)–(iv) | 2 ≤ 1 + 1; 0 ≤ 0; rel(tA, tB) = rel(A, t⁻¹tB) ≤ rel(A, B); rel(t⁻¹A, t⁻¹B) = rel(tt⁻¹A + B, B) ≤ rel(A, B) | supplier §10.1 contractions; TFR file line 88 (lattice words, measured systems); source line 192 (rd, finite mass) | agrees |
| 3.4 `GeneratesDensely`, `GeneratesDensely.map` | Λ empty; U_g = K, U_h = 0; U_g = K alone, ℓ = K·(1,1); e(V) = φ(e(U)) by induction on e | iff every 𝓛(ι) empty; distance 0; 1 + 0 = 1 ≥ ε; rel′(φS, e(V)) = rel(S, e(U)) | source line 249 (same two conditions, for the lattices of a lattice system) | agrees |
| Restated supplier definitions | `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem` | bodies identical field by field | supplier's companion file at 6aa627a | agrees |

- Downstream use: comparison of labelled formulas with lattice words (DimensionModulesAndDefinableSubspaces 8.2, second Check), 4 clauses: lattice word → 2.1 (`LatticeWord`); data (g; k; p) → 2.3; value in every system → 2.3 (`LatticeWord.exists_normalForm`, every module and family); [k; p] right-invertible → 1.2, 2.3.
- Downstream use: ranks of words converge when ranks of column spans do (EntropyProfilesAndGaussianModels 9.7 and its Part II 8.3), 5 clauses: finite-mass systems → supplier §10.1; column spans labelled by Λ ∪ {∗} → 1.3 (`colSpan`); subspace words → 2.1; data independent of the system → 2.3; limit → 3.2 with `Filter.Tendsto.sub` on reals.
- Filed text: none found.
- Source locators: 10 of 10 sections checked against 5 files of AAC26 at commit 91ea0fd (MeasuredSystems/GeneralPosition, LatticeSystemsAndDegrees/GeneralPosition and DirectSumSubmodules, TFR/GenDirectSumSubmodules, IsomRelIdentity, RelEqENNReal opened for 1.3).
- Library declarations opened at the pin: `Matrix.rank`, `Matrix.cRank`, `Matrix.finrank_span_range_col`, `Matrix.mulVec_surjective_iff_exists_right_inverse`, `Matrix.BlockTriangular`, `Matrix.fromBlocks`, `fromRows`, `fromCols`, `submatrix`, `transpose`, `LinearMap.pi`, `LinearMap.proj`, `LinearMap.funLeft`, `Submodule.pi`, `LinearMap.ker`, `Filter.Tendsto.sub` (additive form of `Filter.Tendsto.div'`); all in the files the supplier contracts name.
- Cross-roadmap citations resolved: 16 rows, 8 distinct supplier sections, all present; consumers cite §§1.1, 1.3, 2.1, 2.3, 3.1–3.4, which exist.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: eight `sorry` warnings and nothing else.
- One-tactic probe on a copy: none of the eight theorems closes with `rfl`, `simp` with the definitions unfolded, or `intros; rfl`. Signatures of the 22 declarations compared with the README; no binder lost.
- Duplication: `IsLabelIncreasing`, `colSpan` and `SubspaceWord` recur in three consumers' companion files in their own namespaces, each attributed to this roadmap; no second owner.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, DimensionModulesAndDefinableSubspaces, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, GaussianModelsFromPlanarPricesPartII (no roadmap on main and none by results is listed); label-increasing matrices, column spans, subspace and lattice words, their normal forms and rank formula: owner this roadmap, cited by the others; submodule and measured systems: owner ContinuousRankLatticesAndFiltrations; nothing owned twice.

Source independence: 15 passages compared with 1 source (5 Lean files of AAC26, which hold no prose), none shared, and no declaration name reused; largest share AAC26, 10 of 10 locator lines; contents: the source has no table of contents; Layers 2–3 share the declaration order of one file where 2.1 → 2.3 → 3.1 → 3.2 force it: independent.

Research link: the layers are the word calculus of the Alpöge–Anonymous–Claude development (2026, readable edition Sutherland), used there in its framework of submodule systems; the supplier compares measured systems with bivariant Sylvester rank functions (Li 2021). Rests on the README's source lines and the supplier's README; this README names no published result.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics and importance for 2.3, 3.1, 3.2, 3.3, 3.4, carried by AAC26 (LatticeSystemsAndDegrees/GeneralPosition.lean, TFR/GenDirectSumSubmodules.lean); two additions are short corollaries (rel bound for subspace words; dense generation under morphisms). Field: algebra. No cited author matches the pull request's.

## Not verifiable

- 2.2(c): the three sums and intersections of values of lattice words were not located as declarations in the two files 2.2 cites; they were checked by computing the explicit words of the route.

## Source issues

- none

## For the human reviewers

- Removed sections still cited: at their open heads, EntropyProfilesAndGaussianModelsPartII cites this roadmap's §§9.1, 9.4, 9.5 and GaussianModelsFromPlanarPricesPartII its §§4.1, 4.2, 7.1–7.6, 8.3; this README ends at Layer 3 and names no owner for that material.
- Name: the folder and Lean namespace are `RealisationOfMatrixRankFunctionals`; the README title is "labelled matrices, column spans and lattice words", and no rank functional or realisation remains in the text.
- Licence: `GeneratesDensely` and the two normal-form statements have the same clause structure as declarations of AAC26 (LatticeSystemsAndDegrees/GeneralPosition.lean), under other names and binders; the repository is recorded as Apache-2.0 and its licence file was not opened here.
