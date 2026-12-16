# Review of ArithmeticKTheory (pull request #6704 at 8118a5d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 67 changed lines since `2eed295`. Accepted, with no finding. The new Layer 9 (Gabber's bound for the torsion in the homology of a based complex) states Soulé's Proposition 3 with his hypotheses, and its route is a correct elementary proof. Both Checks recompute, the cited declarations exist at the pins with the statements used, and the theorem can be written in Lean at the pins with only the README's hypotheses. There are two small corrections: Tau Ceti already has the route's last step and its ℓ¹ form, and one Check says "the norm must be Euclidean", which is more than it shows. There are also two format notes, one of them on untouched text. Nothing is left for a human to decide.

## C01 — Tau Ceti already proves the last step of §9.1's route and the ℓ¹ form of the whole route, and §9.1 does not cite them

An implementer following the route of §9.1 would prove again a step the pinned library already has. In `TauCeti/Algebra/Module/Torsion/Cokernel.lean`, `Submodule.natCard_torsion_quotient_le_of_disjoint` says the following. If `M ⧸ L` is finite and the image of `L` in `M ⧸ N` meets the torsion of `M ⧸ N` trivially, that torsion has at most `Nat.card (M ⧸ L)` elements. This is the step "the saturation of `d(C_(k+1))` modulo the span of the chosen boundaries embeds in the quotient of `C_k` by that lattice and maps onto the torsion of the cokernel" (line 4533).

The same file carries out the whole route with ℓ¹ norms in place of Euclidean ones (`Set.exists_natCard_torsion_quotient_span_le_prod`, `TauCeti.natCard_torsion_quotient_span_le_pow`), so only the Hadamard step differs. Those results are weaker than §9.1, since the ℓ¹ norm dominates the Euclidean one, so they are not a duplicate. Adding `Submodule.natCard_torsion_quotient_le_of_disjoint` to the *Needs:* line of §9.1 (line 4547) and to the Tau Ceti paragraph of the supplier contracts would show what can be reused. Optionally, add one clause naming the ℓ¹ form as the weaker statement Tau Ceti has. `Matrix.abs_det_le_prod_norm_toLp`, in the Hadamard file the README already cites, is the matrix form of Hadamard's inequality and fits the route's determinant directly.

## C02 — The second Check of §9.1 says "the norm must be Euclidean", but the example shows only that the largest coordinate cannot replace it

The example rules out only the largest coordinate. Any norm at least the Euclidean one still gives a true, weaker bound. With the ℓ¹ norm each boundary `(2, 1)`, `(−1, 2)` has norm 3, and `3² = 9 ≥ 5`. Tau Ceti proves that ℓ¹ form for cokernels (`TauCeti.natCard_torsion_quotient_span_le_pow`). Layer 9's Examples paragraph already says it precisely ("the Euclidean norm cannot be replaced by the largest coordinate"). The Check (line 4544) would end the same way: "…`2² = 4 < 5`: the largest coordinate cannot replace the Euclidean norm."

## N01 — The *Needs:* line of 9.1 names no carrier for the complex or its homology

Carried over from the previous review, not repaired. The statement is about `H_k(C_•)`, but the *Needs:* line (line 4547) lists only determinants, linear independence, torsion, the index–determinant theorem and Hadamard's inequality. Naming the carrier would tell an implementer which form the statement takes. Two options would do: Mathlib's `ChainComplex` with `HomologicalComplex.homology` over `ModuleCat ℤ`, or, as written against the pins for this review, the kernel of `d₀ : (ι → ℤ) →ₗ[ℤ] (μ → ℤ)` modulo the range of `d₁ : (κ → ℤ) →ₗ[ℤ] (ι → ℤ)` with `d₀ ∘ₗ d₁ = 0`.

## N02 — Untouched text: §7.5, Layer 7's Dependencies and the GeneralizedCohomology contract write "G3 item 9" beside "G3.9"

In `TauCetiRoadmap/ArithmeticKTheory/README.md`, §7.5's assembly of the odd-primary fourth stem (line 3644), the Dependencies of Layer 7 (line 3890) and the GeneralizedCohomology supplier contract (line 5042) say "G3 item 9". §7.5's *Needs:* line (line 3756) says "G3.9", which is how GeneralizedCohomology numbers that section on `main` ("3.9 Integral localization and derived prime completion (G3.9)"). Both forms point at one section; using one form throughout would make it easier to search. This text is as on `main` and is a matter for a separate pull request.

## Previous review

The previous review read this folder at a head whose `README.md` and `Suggested.lean` are identical to this one's. It had no finding. Its N01 is not repaired and is carried above as N01. Its N02 lies in untouched text and is carried above as N02, marked as such.

## Verified sound

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| §9.1, Gabber's bound | `C_(k+1) = 0`, so `a = 0` | torsion of `H_k ⊂ C_k` free: order 1 / `b⁰ = 1` | holds, sharp |
| §9.1, the hypothesis `b ≥ 1` | all boundaries zero, `a = 1` | order 1 / with `b = 0`: `0¹ = 0` fails; with `b ≥ 1`: `1 ≤ b` | hypothesis needed and present (Soulé's `Sup(…, 1)`) |
| §9.1 with proper cycles | `ℤ → ℤ² → ℤ`, `d₂(1) = (2,0)`, `d₁(x,y) = y` | `H₁ = ℤ/2`, cokernel torsion `ℤ/2` / `b = 2`, `a = 1`: 2 | holds, sharp; torsion of `H₁` equals torsion of cokernel |
| §9.1, rank-deficient boundary | `ℤ² → ℤ²`, `e₁ ↦ (2,0)`, `e₂ ↦ (4,0)` | cokernel `ℤ/2 ⊕ ℤ`, torsion 2 / `b = 4, a = 2`: 16; chosen subfamily `{(2,0)}`: 2 | holds; `t = 1 < a` |
| route, saturation of cycles | complex above | `2x ∈ B₁` forces `d₁x = 0` since `C₀` torsion-free / `x ∈ ℤ×0 = Z₁` | holds; needs `C_(k−1)` free, which is assumed |
| route, embedding into `C_k/L` | `S′ = ⟨(2,0)⟩`, `L = ⟨(2,0),(0,1)⟩` | `Sat(S)/S′ = (ℤ×0)/(2ℤ×0)`, order 2 / index `[ℤ²:L]` = absolute determinant 2 ≤ 2·1 | holds; `Sat(S) ∩ L = S′` |
| Check 1 | `ℤ → ℤ`, multiplication by 3 | `H₀ = ℤ/3`, order 3 / norm 3, `a = 1`: 3 | holds, sharp |
| Check 2 | boundaries `(2,1)`, `(−1,2)` | absolute determinant 5 (by `decide` in Lean) / Euclidean `(√5)² = 5`; largest coordinate `2² = 4 < 5`; ℓ¹ `3² = 9 ≥ 5` | holds; "must be Euclidean" overstated (C02) |
| Hadamard contract, `OrthonormalBasis.norm_det_le_prod_norm` | standard basis of ℝ², same vectors | `‖det‖ = 5` / `√5·√5 = 5`; inner product `−2 + 2 = 0` | equality case of orthogonal vectors, as the declaration's equality lemma says |
| `AddSubgroup.index_eq_natAbs_det` as used | `L = ⟨(2,1),(−1,2)⟩ ⊂ ℤ²` | index 5 / `natAbs det = 5` | matches the use (same index type for both bases) |
| overview: "nine layers", "Layer 8's examples" | `## Layer` headings; K₂ computations | Layers 1–9 / "nine"; K₂(ℤ[i]) in §8.5, golden field in §§8.6–8.9 | holds |
| locator, Soulé 1999 Proposition 3, p. 6 | arXiv v1, printed p. 6 | `a(k) = min` of the two cardinalities, `b(k) = max(sup of norms, 1)`, order of torsion `≤ b^a` / README same | matches; attributed to Gabber there |
| locator, Soulé 1999 Lemma 1, p. 5 | arXiv v1, printed p. 5 | torsion of cokernel `≤ ∏` norms over a basis of the real span, proved by arithmetic degrees / README same | matches |
| §9.1 in Lean at the pins | `ℤ^κ → ℤ^ι → ℤ^μ`, `d₀ ∘ₗ d₁ = 0`, real `b ≥ 1`, `Real.sqrt` column norms, `AddCommGroup.torsion` of `ker d₀ ⧸ comap range d₁` | elaborates with only `sorry` / no hypothesis beyond the README's | statable |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.1 | (no other roadmap) | — | — | the *Needs:* line cites only Mathlib and Tau Ceti; rows below |
| §9.1 | Mathlib `AddSubgroup.index_eq_natAbs_det` | `Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean` | yes | index of a full-rank sublattice is `natAbs` of a basis determinant |
| §9.1 | Mathlib `AddCommGroup.torsion` | `Mathlib/GroupTheory/Torsion.lean` (additive form of `CommGroup.torsion`) | yes | — |
| §9.1 | Mathlib `Matrix.det`, `LinearIndependent` | core Mathlib | yes | — |
| §9.1 | Tau Ceti `OrthonormalBasis.norm_det_le_prod_norm` | `TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean` | yes | `‖b.toBasis.det v‖ ≤ ∏ ‖v i‖`; Mathlib has no Euclidean Hadamard inequality at the pin |

- Downstream use: §9.1 as BernoulliBoundsForClassGroupEigenspaces §9.1 uses it at the head of #3027, 6 clauses: free complex with bases → linear maps on `ι → ℤ` (or Mathlib `ChainComplex`); Euclidean norm → `Real.sqrt` of a coordinate sum of squares; `b ≥ 1` → real hypothesis; `a` → `min` of `Fintype.card`s; torsion of `H_k` → `AddCommGroup.torsion` of a quotient; order → `Nat.card`. All provided at the pins.
- Source locators checked against the text: 2 (Soulé 1999, Lemma 1 at printed p. 5 and Proposition 3 at printed p. 6, `soule-perfect-forms` lines 175 and 240). The README flags no locator as unverified, and none of the fifteen seeded targets lies in a changed or affected passage.
- Library declarations opened at the pins: 5 cited, plus `Matrix.abs_det_le_prod_norm_toLp` and the four public theorems of `TauCeti/Algebra/Module/Torsion/Cokernel.lean`. Neither library states Gabber's lemma or Soulé's Euclidean Lemma 1.
- Cross-roadmap citations: the changed text cites no roadmap. No open pull request drops an id this README cites, this pull request drops no id, and no roadmap refers to ArithmeticKTheory's "last layer" or "eight layers".
- Dependency check: `depcheck: 38 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` is unchanged and elaborates with `declaration uses sorry` at lines 67, 73, 98 and 115, and nothing else. Layer 9 adds no headline theorem, so nothing is missing from `Suggested.lean`.
- The pull request's text: for this folder the description says it adds "ArithmeticKTheory §9.1, a new Layer 9: Gabber's bound for torsion in the homology of a based complex, after Soulé", in Soulé's generality. That is the folder's whole change against `main`, apart from two overview sentences that follow from it. Every folder changed outside this one is the pull request's own. #2772 and #5417 also change this roadmap and merge cleanly with this head. #3027 carries this folder byte for byte.

Overlap check: read KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger, ArithmeticKTheoryPartII and K2SymbolsBrauerPartII (the list by results is empty), and also BernoulliBoundsForClassGroupEigenspaces, LatticePackingsAndPerfectForms and GeometryOfNumbersAndQuadraticArithmetic. On `main`, BernoulliBoundsForClassGroupEigenspaces owns the ℓ¹ cokernel bound (its §9.1) and quotes Gabber's lemma from Soulé inside its §9.2. At the head of #3027, which the description says merges after this part, both cite ArithmeticKTheory §9.1. Owner of Gabber's lemma: ArithmeticKTheory §9.1. Owner of the ℓ¹ corollary: BernoulliBoundsForClassGroupEigenspaces §9.1. Owner of Hadamard's inequality: Tau Ceti. Nothing else is shared.

Source independence: changed passages only. 9 passages compared (the statement, the route, the two Checks, the Examples, the Dependencies, the ownership sentence, the Tau Ceti contract paragraph and the reference entry) with 1 source (`soule-perfect-forms`, pp. 5–6) and the Tau Ceti docstring of the cited module. The longest shared run with Soulé is 8 words, the opening of the statement, which the mathematics forces; the route is Hadamard plus an index argument, where Soulé argues by arithmetic degrees. The largest share of the changed passages' locators goes to `soule-perfect-forms`, 3 of 3. Since the change adds a layer, the contents were compared with `kbook`, the largest share of the whole README (81 mentions): independent. Layer 9 has no counterpart in the K-book and covers only Soulé §§2.1–2.2.

Research link: §9.1 is the lemma Soulé (1999, Theorems 1–2) combines with Voronoi's cell decomposition to bound the torsion of `H_k(SL_N(ℤ))` and `K_m(ℤ)`. Soulé derives from those bounds the vanishing of eigenspaces of cyclotomic class groups for large p, toward Vandiver's conjecture, on which §7.5's conditional table rests. This rests on `soule-perfect-forms` (introduction and §§2–3) and the README's overview.

## Not verifiable

- The published version in the Journal für die reine und angewandte Mathematik 517 (1999) was not read. The README cites arXiv version 1 by its own numbering and printed pages, and says so.

## Source issues

- **Misprint** in soule-perfect-forms at §2.2, the display before (15), p. 6: the source writes the boundary of `c` as a sum over `c′` with coefficients indexed by σ, σ′; it should be the boundary of σ as a sum over σ′ in the basis of degree k; affects nothing.

## For the human reviewers

- none
