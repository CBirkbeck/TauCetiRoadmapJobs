# DESIGN-RealisationOfMatrixRankFunctionals

## What the design covers

The design is in `packages/RealisationOfMatrixRankFunctionals/design/README.md`, with the same plan as data in `design/plan.json`. It has 9 layers, 37 targets, 86 tests and 0 gaps. The plan validator (`validate_plan`) reports no problem, and `design_summary` gives "9 layers, 37 targets, 86 tests, 0 gaps".

- Layer 1: label-increasing matrices, right-invertible matrices, column spans (the filed Notation).
- Layer 2: subspace words and lattice words, their values, and normal forms with data depending only on the word (filed §6, §6(a), §6(b)).
- Layer 3: the rank formula, convergence of ranks, Lipschitz bounds, dense generation (filed §6(c)–(f)).
- Layer 4: read maps of an interval system (filed §4, for any κ as in G3).
- Layer 5: length functions (filed §1(a)), the universal module with generic solutions, and the universal system (route of filed §1(b)).
- Layer 6: one-sided labelled functionals (filed §1(b)): their laws, the converse (ranks of column spans), the classification with one label over a field, the length on the universal system, the realisation by finite-mass systems, and row labels (filed §1(c)).
- Layer 7: two-sided functionals (filed §2): their laws, the identification of one-sided functionals with two-sided functionals on (T, point) (G6), ultralimits, transposition, tags and the exponential shift law.
- Layer 8: realisation of two-sided functionals (filed §3), through the auxiliary preorder and finite label sets, with a new converse, and the relative realisation of one-sided functionals on any preorder (G6).
- Layer 9: shift-preorder functionals (filed §5): their laws, level realisation, realisation at all levels, and the consequences.

The README publishes the table from the filed numbering (§§1–6 and the Notation) to the design sections, under "Numbering used by the consumers". RealisationOfMatrixRankFunctionalsPartII and EntropyProfilesAndGaussianModelsPartII cite the filed numbers.

### Decisions beyond the triage brief

- **G1 and G2 confirmed step by step.** Every step of the routes of filed §§2–5 is one of four kinds:
  - a row or column operation with coefficients 0, ±1, t_ki or v_c;
  - a block identity;
  - a label-increasing witness (including f = diag(v), g = 0 for the greatest auxiliary label);
  - an ultraproduct.

  None divides. So Layers 4 and 7–9 are stated over any commutative ring, with R = ℚ and R = ℤ named as the instances of the consumers (README, Conventions, "Generality").
- **G5 applied.** In 8.3 the index set is the pairs of finite subsets, with no ℕ coordinate. The hypothesis of ContinuousRankLatticesAndFiltrations 11.5 holds with the family {I}, since every factor is complete. In 9.4 the coordinate n_j is the level and stays.
- **Route simplification in 8.1.** L on the auxiliary preorder is shown to be a one-sided functional directly (6.1), so 6.6 applies without the row-label detour through filed §1(c).
- **New statements**, each checked in the adversarial table:
  - 6.3, the converse of 6.6, is promoted from a filed Check to a theorem. It is stated without a greatest element.
  - 6.4(b) is a theorem (one label over a field, via Tau Ceti `Matrix.rank_le_iff_exists_mul_mul_eq`). 6.4(c) adds rank along any ring homomorphism R → K, which gives the ℤ non-uniqueness witness.
  - 7.3 identifies one-sided functionals on T with two-sided functionals on (T, point) (G6).
  - 8.3 adds the converse: rel(m[U∘a], 1[K∘b]) is a two-sided functional in every measured system, whenever rel(U(c), K(d)) < ∞. So 8.3 is a characterisation, as 6.6 is.
  - 8.4 gives the relative realisation without a greatest element (G6).
- **Generality widened in two places.**
  - 3.3: the bound for subspace words holds for rel in every measured system. Each operation is rel-nonexpansive by ContinuousRankLatticesAndFiltrations 10.1. The filed rd bound in finite-mass systems follows by adding the two directions. The filed route used the joint Lipschitz inequality instead.
  - 9.3: the second property needs only o_φ and every l_i to lie below elements of 𝓛. The filed form has them in 𝓛. The filed route already proves this, since its first property needs only "below".
- **Corrections found.**
  - The filed §5 Checks read ranks over ℚ in the T = ℝ example. The triage brief already uses a field K. The design reads the ranks over any field K through a ring homomorphism R → K, which is what G2 needs.
  - A draft Check of 6.5 claimed that the universal system of a point is not strict. That is false: for R = K a field and N = rank, X(a, k, p) depends only on S = p(ker k) ⊆ K^ι and ℓ(X) = dim S. The Check states this instead.

## Adversarial pass

Each statement was tested on degenerate cases, a convention witness, generality in both directions, vacuity, the imported lemmas, duplication by object, self-consistency and its interfaces. K is a field, and "field system" means K with every subspace of every K^ι distinguished and rel(A, B) = dim(A/(A ∩ B)).

| Statement | Instances tried | Computed values | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 label-increasing | {0 < 1} over ℤ; ℕ ordered by equality; a point; transposes | (1) from (0) to (1): 0 ≤ 1 holds; from (1) to (0): 1 ≤ 0 fails. [1 1] from (0, 1) to (1): 0 ≤ 1, 1 ≤ 1; to (0): 1 ≤ 0 fails. ℕ: t_ki ≠ 0 forces a_i = b_k | holds; direction is columns to rows, as filed | API from the filed routes (blocks, selection matrices, ⊤) made explicit |
| 1.2 right-invertible | (2) over ℤ and ℚ; field rank; 0 × 1 and 1 × 0 matrices; zero ring | 2s = 1 has no integer solution, s = 1/2 over ℚ. Field: rank v = card ρ. 0 × 1: the empty identity. 1 × 0: every product is the 1 × 1 zero matrix | holds; the zero ring makes every matrix right-invertible, so "nonzero ring" is stated for 1 × 0 | none |
| 1.3 column spans | field system, v = [[1, 1], [1, 2]]; ℚ scaling; v = [1 1] on (V, V) | v[K, 0] = K·(1, 1), dimension 1; v[K, K] = K², dimension 2 = rank v. (2v)[U] = v[U] over ℚ. [1 1](V × V) = V | holds over any ring | morphism and power laws added as API (from TFR/RelEqENNReal.lean, TFR/IsomRelIdentity.lean) |
| 2.1 words and values | constant family V; Λ = ∅; t = [1 1] | every lattice word gives V^ι, since tV^ι = V^κ for right-invertible t and V^ι ⊆ t⁻¹V^κ. Subspace word t⁻¹0_1 gives {(x, −x)} ≠ V² | holds; shows the two kinds of words differ | morphism and renaming API added |
| 2.2 values of words | Λ = ∅ with W = ℤ/4 over ℤ; field kernels; U_g^∅ | least system Sub(1) = {0, {0, 2}, W}. ker [1 1] = U_g² ∩ [1 1]⁻¹U_h¹ = antidiagonal with U_g = K, U_h = 0. U_g^∅ = 0 = image of g under the 0 × 1 matrix | holds | none |
| 2.3 normal forms | g ∩ g′; t⁻¹0_1; g ⊕ g; e ∩ t⁻¹e′ | [1 0](U × U′ ∩ ker [1 −1]) = U ∩ U′. 1₂(W² ∩ ker [1 1]) = antidiagonal. Stacked matrix of e ∩ t⁻¹e′ is onto: y from [k; p], then y′ from [k′; p′] | holds; duplication with ContinuousRankLatticesAndFiltrations 9.4(a) checked: that section is per system, this one gives data depending only on the word (G4) | cites 9.4, does not re-prove it |
| 3.1 rank formula | modular law; antidiagonal of K², also in characteristic 2 | rank([[1, 1], [1, 0], [0, 1]]K²) = 2, rank([1 1]K²) = 1, difference 1 = rank of the antidiagonal; in characteristic 2 the antidiagonal is the diagonal, still 2 − 1 = 1 | holds | none |
| 3.2 convergence | field system against its double; ℚ against ℤ | spans labelled by Λ = {g} with U_g = V_g = 0 are 0 in both; the word 0⁻¹0_1 has ranks 1 and 2 | holds; the ∗ labels in the hypothesis are needed | witness added as a Check |
| 3.3 Lipschitz bounds | g ⊕ g with U_g = K, V_g = 0; 0_ι | rel(K², 0) = 2 = 2·rel(K, 0); with g counted once the bound would be 1 < 2. rd(K², 0) = 2 ≤ 2·rd(K, 0) = 2 | holds, also in measured systems of infinite mass | widened: rel bound for subspace words in every measured system |
| 3.4 dense generation | Λ = ∅; field system with {K, 0} and with {K} | {K, 0}: every subspace is a lattice-word value, distance 0. {K}: every value is K^ι, rel(K², ℓ) + rel(ℓ, K²) = 1 + 0 = 1 for ℓ = K·(1, 1) | holds; the definition determines its object (no choices) | none |
| 4.1 read maps | A = B; κ = 1, A = K, B = 0 | zero system with read ≡ 0; read(S) = S | holds | none |
| 4.2 laws of read maps | field system with κ = 2, A = K², B = K·(1, 0), ℓ′ = K·(0, 1), ℓ″ = K·(1, 1) | read(ℓ′) = read(ℓ″) = W_N (rank 1), read(ℓ′ ∩ ℓ″) = read(0) = 0 | holds on the interval; off it, intersections are not preserved | witness added: read is not a morphism |
| 5.1 length functions | ℓ = c·dim, ℓ ≡ 0, ℓ = −dim; t = [1 1], A = K², B = 0 | ℓ(tA + B) + ℓ(A ∩ t⁻¹B) = c + c = 2c = ℓ(A) + ℓ(B). ℓ ≡ 0: measured, not strict. ℓ = −dim: identity holds, rel(K, 0) = −1 | holds; monotonicity is a needed hypothesis | non-example added |
| 5.2 universal module | k without rows; k = (1); T a point | coordinate (α, S) ≅ R^ν with y the standard basis; k = (1) forces y = 0 and l = sθ − c works; G has the factor R^ℕ, not finitely generated for R nonzero | holds; ⊤ is used for α off e(ν) and for V_⊤ = G | universe max(R, T) stated |
| 5.3 universal system | T a point; p = 0 | X(a, k, p) = p(ker k), the least system on G; X(a, k, 0) = 0 | holds; via ContinuousRankLatticesAndFiltrations 9.4(a), not re-proved | none |
| 6.1 one-sided functional | {0 < 1}, rank of the columns labelled 1 | (col) with t = s = (1), a = (0), b = (1): 0 ≤ 1; with a, b exchanged the inequality would be 1 ≤ 0 and t is not label-increasing | holds; convention witness for the direction in (col) | none |
| 6.2 elementary laws | the 2 × 2 matrix J; one label with N((1)) = 0; reindexing by a bijection | rank(J) = 1 ≤ 4; N ≡ 0; equality under bijections | holds | none |
| 6.3 ranks of column spans | {0 < 1}, U(0) = 0, U(1) = K; [[1, 1], [0, 1]] with columns labelled (0, 1) | (tri): N((0), (1)) + N((1), (1)) = 0 + 1 = 1 ≤ rank of the column labelled 1 of [[1, 1], [0, 1]] = 1 | holds without ⊤ | promoted from a Check to a theorem, ⊤ dropped |
| 6.4 one label | ℤ with ℚ and 𝔽_2; field; zero ring | rank_ℚ((2)) = 1, rank_(𝔽_2)((2)) = 0, both 1 at (1); N(diag(1, 0)) = N((1)) + N((0)) = c over a field; zero ring: (1) = 0 | holds; (b) needs a field | (b) and (c) promoted from the filed Check |
| 6.5 length on the universal system | R = K, T a point, N = rank; p = 0 | ℓ(X) = rank[k; p] − rank k = dim p(ker k); ℓ(G) = 1; ℓ(X(a, k, 0)) = 0 | holds; well defined by monotonicity in both directions | Check corrected (see above) |
| 6.6 realisation | c·rank over K; ℕ ordered by equality with Σ_n n·rank(t_n) | mass c = N((1)); ℕ: rank U(n) = N((n), (1)) = n, unbounded, while finite mass bounds ranks by the mass | holds; ⊤ needed for finite mass | none |
| 6.7 row labels | ⊤ on every row; a point | each axiom of 6.1 is an instance; a point gives one-label functionals | holds; nothing is claimed for other row labels | none |
| 7.1 two-sided functional | rank over K on points; (T, T) | rank satisfies all four axioms; (col), (row) give the two halves of 6.7 | holds | none |
| 7.2 elementary laws | (1) + (−1); J; S_f for f non-injective | rank((1)) + rank((−1)) = 2 > rank(0) = 0; rank(J) = 1 ≤ 4; rank([1; 1]) = 1 ≤ rank((1)) = 1 | holds | none |
| 7.3 one-sided as two-sided | Σ_n n·rank(t_n) on (ℕ, point); a point | axioms match one for one; diag equality from 6.2 | holds both ways | new (G6) |
| 7.4 ultralimits | n·rank with a nonprincipal ultrafilter; a principal ultrafilter | N_n((1)) = n has no limit in [0, ∞); principal at σ₀ gives N_(σ₀) | holds; boundedness is needed | none |
| 7.5 transposition | rank on points; P = {0 < 1}, Q a point, columns labelled 1 | N^T((1), a, (1)) = 1, N^T((0), a, (1)) = 0; on (Q, P), (row) would need 1 ≤ 0 | holds only with opposite orders | witness added |
| 7.6 tags and the shift law | C = D = point, N(b, a, m) = ∫∫ rank_K(m_(y,x))·e^(x−y) dx dy; rank ignoring labels | N((0), (0), (1)) = 1, N((0), (1), (1)) = e = e¹·1, N((1), (0), (1)) = e^(−1); N′((d), (c), (1)) = N((−c), (−d), (1)) = e^(c−d); rank: raising columns leaves 1, not e^u | holds; N′ keeps the signs of the shift law | witness and non-example added |
| 8.1 auxiliary preorder | points with N = rank; P empty | L(⊤, (1)) = rank((1)) − rank(0) = 1; P empty gives no columns and L ≡ 0; τ ≤ ⊤ through f = diag(v), g = 0 | holds; exchange inequality re-derived | L shown one-sided directly |
| 8.2 finite labels | points with N = rank, t = (x); one coordinate | key identity: rank of [[0, 0], [0, 1], [x, 1]] minus rank diag(0, 1) = rank(x), and L(σ_b, 1) = rank([1; 1]) − rank((1)) = 0, so both sides equal rank(x). Mass N(id, id, J) = 1 | holds | none |
| 8.3 arbitrary labels and converse | points with N = rank; p = [1 1] with q = (1, 0)ᵀ and with q = (1, −1)ᵀ; K[x] | pq = (1): qK = K·(1, 0) meets ker p in 0, rel = 1 = rank(pq). pq = (0): qK = ker p, rel = 0. K[x]: rel(W, 0) = ∞ | holds; converse needs rel(U(c), K(d)) < ∞ | converse new; ℕ coordinate dropped (G5) |
| 8.4 relative realisation | Σ_n n·rank(t_n) on ℕ; rank on a point | rel(U(n), K) = n, unbounded; W = K, U = W, K = 0 | holds without ⊤ | new (G6) |
| 9.1 shift-preorder functional | T = ℝ, r_φ(v, l) = ∫ from −∞ to φ of rank_K(v_x) dx; labels sh_φ(o) instead of o_φ | r_φ((1), (x₀)) = max(0, φ + x₀); r_1((1), (0)) = 1, r_(−1)((1), (0)) = 0; (r2) holds: [v_x 1] has rank card ρ for x ≥ φ. With sh_φ(o): max(0, φ′ + φ) = 3 ≠ 1 = φ′ − φ for φ = 1, φ′ = 2 | holds; convention o_φ = sh_(−φ)(o) is forced | ranks over any K through R → K |
| 9.2 elementary laws | T a point (o_φ ≈ o_φ″); ℝ example | (r2) gives φ′ − φ = φ′ − φ″, contradiction; o_φ = −φ decreases | holds | none |
| 9.3 level realisation | ℝ example with 𝓛 = {0}, n = 1; κ empty | rank U(0) = r_1((1), (0)) = 1 = n − 0 by (r2); rank U(−1) = r_1((1), (−1)) = 0; κ empty: rel(0, U(o_φ)) = 0 = r_φ(empty) | holds | widened to tags below 𝓛 |
| 9.4 all levels | ℝ example | rel(U(0), U(−1)) = r_1((1), (0)) = 1; rel(U(0), U(1)) = r_(−1)((1), (0)) = 0; rel(O_φ, O_φ′) = φ′ − φ unbounded | holds; not of finite mass | none |
| 9.5 consequences | ℝ example, v = (1), l = (0), φ = −1, φ′ = 1 | rel(U(0) + O_(−1), O_1) = rel(U(1), U(−1)) = r_1((1), (1)) = 2 = r_(−1)((1), (0)) + 2 = 0 + 2 | holds | none |

Imported lemmas checked at the pins:

- Mathlib `Matrix.mulVec_surjective_iff_exists_right_inverse` (`LinearAlgebra/Matrix/NonsingularInverse.lean`) needs `[Finite m]` and `[Fintype n]`.
- `Matrix.exists_rank_normal_form` (`LinearAlgebra/Matrix/Rank.lean`) is for square matrices over a field, which is why the route of 6.4(b) uses Tau Ceti instead.
- `Matrix.rank_mul_le` is over a commutative semiring with the strong rank condition, and `Matrix.rank_transpose` is over a field.
- `Filter.Tendsto.sub` is the additive form of `Filter.Tendsto.div'` (`Topology/Algebra/Group/Defs.lean`).
- `WithTop` is in `Order/TypeTags.lean`.
- `isCompact_Icc` and `IsCompact.ultrafilter_le_nhds` are as cited.
- Tau Ceti `Matrix.rank_le_iff_exists_mul_mul_eq` and `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` are in `TauCeti/LinearAlgebra/Matrix/Rank.lean`, namespace `Matrix`, over a field.

## Notions moved down

None. Every notion used is in Mathlib, in Tau Ceti, in ContinuousRankLatticesAndFiltrations (earlier in the merge order, sixth in `merge-order/ORDER.txt`), or here.

## Proposed Part IIs

None beyond RealisationOfMatrixRankFunctionalsPartII, which is already filed. The design's Scope section lists what it owns.

## Gaps

None. `plan.json` has `"gaps": []`.

## Suppliers and their status

- ContinuousRankLatticesAndFiltrations is the only roadmap supplier, cited by its design numbers: 1.2, 9.1–9.4, 10.1–10.3, 11.3, 11.5(a), 11.6 and 12.3.
  - Its design was accepted, and its package README (branch `chris-x24/PKG-ContinuousRankLatticesAndFiltrations`) has the same headings.
  - Its own "Downstream consumers" section names this roadmap as citing 9.2, 9.4(a), 10.1, 11.5(a), 11.6 and 12.3.
  - The design also cites 1.2 (rd, for 3.3), 9.1, 9.3 (morphisms), 10.2–10.3 and 11.3 (separation).
- That roadmap outlines two routes cited here: 11.2, used through 11.3, and the diagonal choice of 11.5(a). The realisation theorems 6.6, 6.7, 8.2–8.4 and 9.3–9.5 rest on 11.3, 11.5(a) and 11.6 as statements. The README says so under Conventions, "Routes", and in the supplier contracts.
- The Lean carriers for systems (`IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem` in that package's `Suggested.lean`) take D(ι) for ι in the lowest universe. The realisation theorems need a system whose module lies in the larger universe of R and the preorders. The README states each realisation with the system in that universe (Conventions, "Universes"). This bears on the package stage.

## Sources

- AAC26: author-page, certified, fetched file TFR/ShiftPreorder.lean at commit 91ea0fd. The other 22 files of the filed statement were read through the sources service at the same commit (cached extractions from the triage job). The design cites them per section.
- Li21: arXiv 1901.07158v2, certified, read in v2. Definition 2.2 is on printed p. 4 (Li21 line 142), and Theorem 2.4 on pp. 4–5 (Li21 line 178). It is a comparison for 6.4 and 8.3 only.
- `sources.toml`:
  - `cited_for` now lists design ids: AAC26 all 37 sections, Li21 6.4 and 8.3.
  - The AAC26 locator points at the README sections instead of the triage brief.
  - The version notes name the design sections and the any-ring generality.
  - No key was added.

No source is unread and nothing was requested, so there is no `needs-references.toml`.

## Ownership

Ownership was checked with `roadmaps grep` on main and in every open roadmap pull request:

- "label-increasing", "Malcolmson", "two-sided functional", "shift-preorder", "lattice word", "subspace word", "Sylvester rank" and "matrix rank function": "no match on main or in any open roadmap pull request".
- "column span": other objects. These are ordinary column spaces in ArithmeticRamseyTheory, EffectiveDiophantineMethods, MordellLawrenceVenkatesh, MathematicalStatisticsHighDimensional, TaylorBoundsAndDepthsOnHeightTwoFormalGroups and AdelicUnitaryGroupsAndAlgebraicModularForms.
- "submodule system": only PadicFamilies' "open-submodule system", a different notion.
- "rank functional": an adjacent-rank functional on representations (ExceptionalThetaCorrespondencesForG2) and a radical in LogCalabiYauPairs.
- "Sylvester matrix": resultant matrices (ArithmeticDynamics, LocallyAnalyticDistributions, PolynomialGaloisGroups and others).

`roadmaps overlaps RealisationOfMatrixRankFunctionals` refuses a design-stage name. It answers: "no roadmap RealisationOfMatrixRankFunctionals on main or in an open roadmap pull request". The tools give no `overlaps.md`. The list of 42 open roadmap pull requests given with the job contains no roadmap of this family: a search for Realisation, ContinuousRank, EntropyProfiles and LatticeSystems found 0 lines.

Duplication by object:

- 2.3 is the uniform, word-level form of ContinuousRankLatticesAndFiltrations 9.4(a) and cites it.
- 4.1–4.2 add only the read maps to that roadmap's 12.3.
- The column span of EntropyProfilesAndGaussianModels (its local cs_v(U)) is the object of 1.3. "Downstream consumers" says that roadmap could cite 1.3.
- Mathlib and Tau Ceti have no carrier for labelled functionals, Sylvester rank functions or submodule systems.

## Dependency check

`tauceti-roadmap … gate --candidate …/design/README.md --only RealisationOfMatrixRankFunctionals --order …/merge-order/ORDER.txt --content …`:

```
candidate: RealisationOfMatrixRankFunctionals is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
depcheck: 40 roadmaps, 150 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. "Not in the merge order" is expected at the design stage.

The full gate ran on a scratch copy of the README, with a placeholder `Suggested.lean` (`import Mathlib`) and a metadata file from another roadmap with the name substituted:

```
gate RealisationOfMatrixRankFunctionals: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: RealisationOfMatrixRankFunctionals (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

Both failures are artefacts of the scratch copy and of the design stage. Every style check (latex, tex, readme-ids-missing, round-labels, long-fences, layer-ids, target-ids) passes.

## Untrusted text

No issue, pull request, source file or fetched page contained an instruction to run a command, change files outside the job, use a credential or change the way of working. Nothing suspicious to quote.
