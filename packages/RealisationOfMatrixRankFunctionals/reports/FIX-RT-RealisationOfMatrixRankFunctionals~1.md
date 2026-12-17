# FIX-RT-RealisationOfMatrixRankFunctionals~1

Reviews settled:

- `RT-RealisationOfMatrixRankFunctionals~1a`: accepted, no finding, two small corrections (C01, C02) and one format note (N01).
- `RT-RealisationOfMatrixRankFunctionals~1b`: accepted, no finding, three small corrections (C01–C03) and two format notes (N01, N02).

The two C01s are the same remark and are settled once. So are 1a/C02 and 1b/N02. No item is disputed.

Only `packages/RealisationOfMatrixRankFunctionals/README.md` changed. These files are unchanged:

- `Suggested.lean`;
- `metadata.toml` and `sources.toml`;
- `additions.json`, with its one own-section record for 5.4;
- `design/plan.json`.

No source was added. No Lean name was added, renamed or deleted.

## RT-RealisationOfMatrixRankFunctionals~1a/C01, RT-RealisationOfMatrixRankFunctionals~1b/C01 (small correction) — applied

Old → new:

- 6.3: the closing sentence now says the cited file states 6.7 and 6.6, and that 6.3 is this roadmap's, by the route above.
- 7.3: "for the two definitions"; the bijection is this roadmap's.
- 8.3: "for the existence"; the converse is this roadmap's.
- 8.4: "for the two-sided realisation applied"; the one-sided statement is this roadmap's.

Evidence. The cached extractions of AAC26 at commit 91ea0fd hold the following.

- `PreorderMatrixRankBoundElimLamData.lean` (AAC26, that file, lines 19–50) holds three things: the row-labelled structure (6.7), a private reduction to the one-sided structure that labels every row by ⊤, and the realisation `surjectiveEqRel` (6.6). Nothing in it says that ranks of column spans satisfy the five axioms.
- `HcolsMatrix.lean` has one theorem (line 18), the existence of a realisation.
- `MvPolynomialIdentity.lean` has the product identities and the ultrafilter step (lines 20–114).
- `AppUltrafilter.lean` has the ultraproduct of finite-mass systems (lines 22–102).
- None of those three builds a two-sided functional from a measured system.
- `TagPreorder.lean` (lines 16–26) and `PreorderMatrixRowFromRowsData.lean` (lines 15–26) are the two definitions behind 7.3.
- Among the 213 AAC26 files in the cache, only three mention the one-sided structure: `PreorderMatrixRowFromRowsData.lean`, `LenEq.lean` and `PreorderMatrixRankBoundElimLamData.lean`. None of them maps it to the two-sided structure or back.

The routes of 6.3, 7.3, 8.3 (converse) and 8.4 are complete as written. Both reviews recomputed them, and I re-read them.

Pattern. I compared the locator of every section with the declarations of the files it cites. Three more sections cite files that hold only the definition or a special case:

- 6.2: `PreorderMatrixRowFromRowsData.lean` has only the axioms and three row identities (lines 32–68). `TFR/Reindex2.lean` has reindexing, subadditivity and the entry bound for *two-sided* functionals over ℚ (lines 18–67). New text: "for the axioms", "for … two-sided functionals over ℚ, as in 7.2", and "The one-sided forms are this roadmap's".
- 6.4: the file holds the axioms only. New text: "for the axioms read in (a)", and "(b) and (c) are this roadmap's". No cached AAC26 file in the folders cited uses `Matrix.rank`.
- 7.5: `TagPreorder.lean` states transposition only for tag functionals composed with negation (`tagIdentity_8`, lines 79–93). The general comparison of the two block-triangular forms is at lines 62–75. New text says this, and "The statement on (Q^op, P^op) for all preorders is this roadmap's".

3.3 and 5.4 already say which parts are this roadmap's. The other locators match their files: 1.x, 2.x, 3.1, 3.2, 3.4, 4.x, 5.1–5.3, 6.5–6.7, 7.1, 7.2, 7.4, 7.6, 8.1, 8.2 and 9.x.

## RT-RealisationOfMatrixRankFunctionals~1a/C02, RT-RealisationOfMatrixRankFunctionals~1b/N02 (small correction) — applied

Old → new, Conventions, Sources:

- Old: "The terminology (labelled rank functionals, two-sided functionals, tags, shift-preorder functionals, lattice words) is the source's."
- New: "Tags and the shift of a preorder occur in the source's names of structures and files; the other terms (labelled rank functionals, two-sided functionals, shift-preorder functionals, lattice words) are this roadmap's."

Evidence:

- In the 213 cached AAC26 files, a case-insensitive search for "two-sided", "lattice word", "labelled" or "labeled", "rank functional", "shift-preorder" and "Sylvester" finds nothing.
- The tag structure is at `TagPreorder.lean` line 28.
- The shift is the field `sh` of the structure in `ShiftPreorder.lean` (line 21), which is also the file's name.
- The other terms come from the filed statement, not from the source.

I took pass a's wording, which is the more exact of the two.

## RT-RealisationOfMatrixRankFunctionals~1a/N01 (format note) — applied

Old → new, 9.4:

- Route, last step. Old: "need not be bounded … in general not of finite mass". New: the masses of the M_j are unbounded on every member of 𝒰, since rel(U_j(o_ψ), U_j(o_φ)) = φ − ψ by 9.3 and (r2) with κ empty; "never of finite mass (9.5)".
- Second Check: "for every shift-preorder functional … M never has finite mass. In the example of 9.1, rel(U(0), U(−2)) = 2."

Evidence. By (r2) with κ empty, r_φ((1), (o_ψ)) = φ − ψ for ψ ≤ φ. So 9.4, or 9.3 at level n_j ≥ φ, gives rel(U(o_ψ), U(o_φ)) = φ − ψ. Then rel(W, 0) ≥ rel(U(o_ψ), 0) ≥ rel(U(o_ψ), U(o_φ)), by the monotonicity in ContinuousRankLatticesAndFiltrations 10.1. So the mass is infinite for every φ − ψ.

In the M_j, the tail set {j ≥ ({o_ψ, o_φ}, ⌈φ⌉)} lies in 𝒰 and meets every member of 𝒰. So the masses are unbounded on every member.

Pattern. The 8.4 Check ("M does not have finite mass") concerns one functional on ℕ. There finite mass can hold for other functionals (rank on a point), so it stays.

## RT-RealisationOfMatrixRankFunctionals~1b/C02 (small correction) — applied

Old → new, 2.3: "0_ι gives n = 0 and p = 0" → "0_ι gives n = 0 and m = 0, with k the matrix with no rows and no columns and p = 0".

Evidence:

- With m = 0, the rule for t⁻¹w applied to 0_1 and t = [1 1] gives k = [[0 k]; [t −p]] = [1 1] and p = [1 0] = 1₂. That is the data of the second Check, (∗, ∗; [1 1]; 1₂).
- With m > 0 there would be m zero rows above [1 1]. The value and the ranks are unchanged: rank([0 0; 1 1; 1 0; 0 1]·K²) − rank([0 0; 1 1]·K²) = 2 − 1 = 1.
- The choice only fixes the data. The Checks of 3.1 (antidiagonal, 2 − 1 = 1), 3.2 (0⁻¹0_1 with data (∗; (0); (1))) and 3.3 (0_ι, empty list) agree with it.

## RT-RealisationOfMatrixRankFunctionals~1b/C03 (small correction) — applied

New bullet under "Roadmaps and libraries that use nearby words own other objects", in Scope and ownership:

- Mathlib `Matrix.BlockTriangular` M b asks M i j = 0 whenever b j < b i.
- A square matrix that is label-increasing from b to b is block-triangular for b read in the opposite order (`OrderDual`).
- On a linear order the two conditions agree. They differ on other preorders: for incomparable labels every 2 × 2 matrix is block-triangular, but only the diagonal ones are label-increasing.

Evidence. The definition is at the pinned Mathlib, `LinearAlgebra/Matrix/Block.lean` line 66: `∀ ⦃i j⦄, b j < b i → M i j = 0`.

Label-increasing from b to b says that M i j ≠ 0 implies b j ≤ b i. In a preorder, b i < b j implies not b j ≤ b i, so label-increasing implies block-triangular for the opposite order. On a linear order the converse holds as well.

Witnesses:

- On {0 < 1}, take b = (0, 1) and M = [[1, 0], [1, 1]]. M is label-increasing, since 0 ≤ 1 at (2, 1). It is not `BlockTriangular M b`, since b 1 < b 2 but M 2 1 = 1. It is block-triangular for the opposite order.
- For incomparable x and y, the 2 × 2 matrix J of ones is block-triangular for both orders. It is not label-increasing, since its (1, 2) entry needs y ≤ x.

The review's sentence omitted the reversal of the order. The bullet states it.

## RT-RealisationOfMatrixRankFunctionals~1b/N01 (format note) — applied

Old → new: the 7.6 Needs line is now "7.1, 7.2, 7.5", and the Layer 7 Dependencies paragraph now reads "7.6 uses 7.1, 7.2 and 7.5".

Pattern. A Needs line should name the section that defines each object its statement uses. Eight more sections missed one:

| section | added to Needs | why |
|---|---|---|
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1 | "every finite-mass system" |
| 3.2 | 1.3, 2.1, ContinuousRankLatticesAndFiltrations 10.1 | column spans, subspace words, finite-mass systems |
| 4.1 | ContinuousRankLatticesAndFiltrations 10.1 | strict complete measured system, finite mass |
| 5.4 | ContinuousRankLatticesAndFiltrations 10.1 | complete measured systems |
| 6.6 | 6.1 | one-sided functional |
| 8.3 | 7.1 | two-sided functional |
| 8.4 | 1.3, 6.1, ContinuousRankLatticesAndFiltrations 10.1 | column spans, one-sided functional, complete strict measured system |
| 9.3 | ContinuousRankLatticesAndFiltrations 10.1 | finite-mass system |
| 9.4 | 9.1 | shift-preorder functional, and (r2) in the route |
| 9.5 | 1.3 | column spans v[U∘l] |

The Dependencies paragraphs of Layers 3, 4, 5, 6, 8 and 9 follow the same changes. The ContinuousRankLatticesAndFiltrations 10.1 line of the supplier contracts now reads "used in 3.1–3.4, 4.1–4.2, 5.1, 5.4, 6.3, 6.4, 6.6, 8.2–8.4 and 9.3–9.5". 3.4 was already missing from that line.

No added item is later than the section that cites it. 9.4 mentions 9.5 only in a remark that its route does not use, so 9.5 is not in its Needs.

## Checks run

**Elaboration.** `lake env lean packages/RealisationOfMatrixRankFunctionals/Suggested.lean` was run from the content checkout. It gives 7 warnings `declaration uses 'sorry'`, at lines 150, 160, 170, 215, 239, 259 and 314, and no error. The file is unchanged.

**Signatures.** I elaborated a scratch copy of `Suggested.lean` with `#check @name` for all 16 declarations, once.

- Every elaborated type carries its binders in its own signature, and nothing changed.
- `isOneSidedFunctional_rank_colSpan` has `IsMeasuredSystem D rel`, `rel Unit ⊤ ⊥ < ∞`, `Monotone U` and the distinguishedness hypothesis.
- `IsOneSidedFunctional.eq_mul_rank` has `[Field K]`.
- `IsOneSidedFunctional.exists_rank_colSpan_eq` has `[OrderTop T]`, and its conclusion includes finite mass.
- `IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq` has `[Finite P] [Finite Q]`.
- `isTwoSidedFunctional_rel_colSpan` has `hfin`.
- `IsShiftPreorderFunctional.exists_rel_colSpan_eq` asserts no finite mass. That agrees with the new 9.4 text.
- The types match `scratch/signatures.md` and the README statements.

**Dependency check** (the brief's command):

```
depcheck: 39 roadmaps, 144 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line. The unedited README (`git show HEAD:`) gives the same counts, and these are also the counts both reviews recorded.

**Scratch gate.** I ran `gate` on a scratch tree holding the three package files. Every count is 0 except `git=1`: "not a git repository", an artefact of the scratch copy. In particular `readme-ids-missing=0`, `latex=0`, `tex=0`, `round-labels=0` and `layer-ids=0`.

**Citations.** The worker's resolver leads are five names that "occur nowhere". All five are this roadmap's own declarations in `Suggested.lean` and are confirmed by `#check`. The new backticked names `Matrix.BlockTriangular` (`Mathlib/LinearAlgebra/Matrix/Block.lean:66`) and `OrderDual` (`Mathlib/Order/OrderDual.lean:36`) exist at the pin.

**Sources.** No new source. The locator evidence rests on the cached AAC26 extractions at commit 91ea0fd: 213 files, covering every file the README cites. The repository has more files than that, so the "this roadmap's" sentences say what the cited and cached files do not state.

## Citations of the changed sections

Every changed section cites only ContinuousRankLatticesAndFiltrations, read at its open head. It is earlier in the merge order.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | normal form 9.4(a), the route model |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | finite-mass systems defined there |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank–nullity, stated for every measured system |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | finite-mass systems |
| 4.1 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | constructions inside a system |
| 4.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | strict complete measured, finite-mass |
| 4.1 | ContinuousRankLatticesAndFiltrations 12.3 | yes | yes | A^ι, sub-quotient A/B, its mass rel(A, B) |
| 5.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | complete measured systems |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.2, 11.3, 11.5, 11.6 | yes | yes | 11.2 names the universe of R and W; 11.3, 11.5(a), 11.6 as before |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | monotonicity of rel; rank–nullity in every measured system |
| 6.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | field system Check |
| 6.6 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.6 | yes | yes | morphisms; finite mass; completion |
| 8.3 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | (i)–(iv) and derived inequalities; separation; 11.5(a) |
| 8.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | complete strict measured system |
| 9.3 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | finite-mass system; rel as a difference of ranks |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | 11.5(b) needs mass bounded on a member of 𝒰, which fails here; 10.1 gives rel(W, 0) ≥ rel(A, B) |
| 9.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (iii), (iv) |
| Supplier contracts | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | list of using sections completed |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.3, data of 0_ι | ι = 1 and ι = 0 | value p(W^0 ∩ ker k) = 0 in W^ι; rank formula 0 − 0 = 0 | holds | m = 0 fixed |
| 2.3, data of t⁻¹0_1 with t = [1 1] | the t⁻¹w rule with m = 0 | k = [1 1], p = 1₂, value {(x, −x)} | agrees with the Checks of 2.1 and 2.3 | none |
| 2.3, wrong variant m = 1 | zero row above [1 1] | ranks 2 − 1 = 1, same value | only the data differ | none |
| 3.2 Check, 0⁻¹0_1 | data (∗; (0); (1)); rel doubled | rank W = 1 in M, 2 in M′ | agrees | none |
| 9.4 route, masses of M_j | example of 9.1: ψ = 0, φ = 2, 𝓛_j ∋ 0, −2, n_j ≥ 2 | rel_j(U_j(0), U_j(−2)) = r_2((1), (0)) = max(0, 2) = 2 = φ − ψ | holds | sentence restated |
| 9.4 route, ψ = φ | (r2) with ρ a point, κ empty | r_φ((1), (o_φ)) = 0 | consistent with (r1) | none |
| 9.4, never finite mass | any T carrying a functional; one-point T | rel(W, 0) ≥ φ′ − φ for all φ ≤ φ′, so infinite; on a point no functional exists (9.2) and 9.4 is vacuous | holds | "never (9.5)" |
| 9.4 Check | example of 9.1, φ = 0, φ′ = 2 | rel(U(0), U(−2)) = 2; first Check gives max(0, 2 + 0) = 2; 9.5 gives 2 − 0 = 2 | three agree | Check restated |
| Scope, `Matrix.BlockTriangular` | {0 < 1}, b = (0, 1), M = [[1, 0], [1, 1]]; incomparable x, y with J | label-increasing yes, `BlockTriangular M b` no, opposite order yes; J block-triangular in both orders, not label-increasing | holds | bullet added |
| 6.2, 6.3, 6.4, 7.3, 7.5, 8.3, 8.4 locators | the cited files, declaration by declaration | see the C01 section | sentences now match the files | locator sentences |
| Needs lines of the N01 table | each added item against the statement | every added section defines an object the statement names; none is later than the citing section | no cycle; depcheck unchanged | items added |

## For the maintainer

- No Lean name changed. Other roadmaps cite no identifier of this README that changed. Section ids, headings and section tags are untouched.
- The ownership of label-increasing matrices against Mathlib is now explicit. `Matrix.BlockTriangular` is a weaker square notion and does not duplicate them.
- Ownership against open pull requests was not re-searched beyond the overlap report, which lists only ContinuousRankLatticesAndFiltrations. The changes add no construction another roadmap could own.
- Nothing in either review read as an instruction. Both "For the human reviewers" sections (scope, licence, reuse of field order) were left alone, as the brief directs.
