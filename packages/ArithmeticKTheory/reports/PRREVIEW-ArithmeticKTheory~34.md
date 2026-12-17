# Review of ArithmeticKTheory (pull request #6704 at 9c74256)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 67 changed lines since `2eed295`. Accepted, with no finding. The new Layer 9 states Gabber's bound for the torsion in the homology of a based complex with the hypotheses of Soulé's Proposition 3, its route (Hadamard's inequality and an index argument) is a correct proof, both Checks recompute, the cited declarations exist at the pins with the statements used, and the statement can be written in Lean at the pins with only the README's hypotheses. The folder's text is the one the previous review read, so its two small corrections and two format notes stand, none blocking: Tau Ceti already has the last step of the route, one Check says more than its example shows, the *Needs:* line names no carrier for the complex, and one note concerns untouched text. Nothing is left for a human to decide.

## C01 — Tau Ceti already proves the last step of §9.1's route, and its ℓ¹ form, and §9.1 does not cite them

An implementer who follows the route of §9.1 would prove again a step the pinned library has. `Submodule.natCard_torsion_quotient_le_of_disjoint` (in `TauCeti/Algebra/Module/Torsion/Cokernel.lean`) says: if `M ⧸ L` is finite and the image of `L` in `M ⧸ N` meets the torsion of `M ⧸ N` trivially, that torsion has at most `Nat.card (M ⧸ L)` elements. That is the route's sentence "the saturation of `d(C_(k+1))` modulo the span of the chosen boundaries embeds in the quotient of `C_k` by that lattice and maps onto the torsion of the cokernel" (line 4533).

The same file carries the whole route through with ℓ¹ norms (`Set.exists_natCard_torsion_quotient_span_le_prod`, `TauCeti.natCard_torsion_quotient_span_le_pow`). These are weaker than §9.1, since the ℓ¹ norm dominates the Euclidean one, so §9.1 is no duplicate of them. Adding `Submodule.natCard_torsion_quotient_le_of_disjoint` to the *Needs:* line of §9.1 (line 4547) and to the Tau Ceti paragraph of the supplier contracts would show what is reusable; a clause naming the ℓ¹ form as the weaker statement Tau Ceti has would help as well. `Matrix.abs_det_le_prod_norm_toLp`, in the Hadamard file the README already cites, is the matrix form of the inequality and fits the route's determinant directly.

## C02 — The second Check of §9.1 says "the norm must be Euclidean", but its example excludes only the largest coordinate

Any norm that dominates the Euclidean one gives a true, weaker bound: with the ℓ¹ norm the boundaries `(2, 1)` and `(−1, 2)` have norm 3, and `3² = 9 ≥ 5`. Layer 9's Examples paragraph says it exactly ("the Euclidean norm cannot be replaced by the largest coordinate"). The Check (line 4544) would end the same way: "…`2² = 4 < 5`: the largest coordinate cannot replace the Euclidean norm."

## N01 — The *Needs:* line of 9.1 names no carrier for the complex or its homology

The statement is about `H_k(C_•)`, and the *Needs:* line (line 4547) lists determinants, linear independence, torsion, the index–determinant theorem and Hadamard's inequality only. Naming the carrier would fix the form of the statement: Mathlib's `ChainComplex` with `HomologicalComplex.homology` over `ModuleCat ℤ`, or the kernel of `d₀ : (ι → ℤ) →ₗ[ℤ] (μ → ℤ)` modulo the range of `d₁ : (κ → ℤ) →ₗ[ℤ] (ι → ℤ)` with `d₀ ∘ₗ d₁ = 0`, in which the statement elaborates at the pins.

## N02 — Untouched text: §7.5, Layer 7's Dependencies and the GeneralizedCohomology contract write "G3 item 9" beside "G3.9"

In `TauCetiRoadmap/ArithmeticKTheory/README.md`, §7.5's assembly of the odd-primary fourth stem (line 3644), Layer 7's Dependencies (line 3890) and the GeneralizedCohomology supplier contract (line 5042) say "G3 item 9"; §7.5's *Needs:* line (line 3756) says "G3.9", as GeneralizedCohomology numbers that section on `main` ("3.9 Integral localization and derived prime completion (G3.9)"). One form throughout would be easier to search. The text is `main`'s and is a matter for a separate pull request.

## Previous review

The previous review read this folder at a head whose `README.md` and `Suggested.lean` are identical to this one's (the head has since changed only AnabelianGeometryAndNonabelianChabauty). It had no finding. Its C01, C02 and N01 are not repaired and are carried above under the same numbers; its N02 lies in untouched text and is carried as N02.

## Verified sound

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| §9.1, Gabber's bound (seeded sample) | `C_(k+1) = 0`, `a = 0` | `H_k ⊂ C_k` free, torsion of order 1 / `b⁰ = 1` | holds, sharp |
| §9.1, hypothesis `b ≥ 1` | all boundaries zero, `a = 1` | torsion order 1 / `b = 0` would give `0¹ = 0`; with `b ≥ 1`, `1 ≤ b` | needed and present (Soulé's `Sup(…, 1)`) |
| §9.1 with proper cycles | `ℤ → ℤ² → ℤ`, `d₂(1) = (2,0)`, `d₁(x,y) = y` | `H₁ = (ℤ×0)/(2ℤ×0) = ℤ/2` / `b = 2`, `a = 1`: 2 | holds, sharp |
| §9.1, rank-deficient boundary | `ℤ² → ℤ²`, `e₁ ↦ (2,0)`, `e₂ ↦ (4,0)` | cokernel `ℤ/2 ⊕ ℤ`, torsion 2 / `4² = 16`; chosen family `{(2,0)}`: 2 | holds; rank 1 < a = 2 |
| route: cycles saturated | same three-term complex | `n·x ∈ Z₁` gives `n·d₁x = 0`, so `d₁x = 0` in torsion-free `C₀` / `x ∈ Z₁` | holds; uses freeness of `C_(k−1)`, assumed |
| route: embedding into `C_k/L` | `S′ = ⟨(2,0)⟩`, `L = ⟨(2,0),(0,1)⟩` | `Sat(S) ∩ L = S′`; `Sat(S)/S′` of order 2 / index of `L` = 2 ≤ 2·1 | holds |
| Check 1 | `ℤ → ℤ`, multiplication by 3 | `H₀ = ℤ/3`, order 3 / norm 3, `a = 1`: 3 | holds, attained |
| Check 2 | boundaries `(2,1)`, `(−1,2)` | `det = 2·2 − (−1)·1 = 5` (`decide` in Lean) / `(√5)² = 5`; largest coordinate `2² = 4 < 5`; ℓ¹: `3² = 9` | holds; last clause overstated (C02) |
| Hadamard contract | standard basis of ℝ², same vectors | `‖det‖ = 5` / `√5·√5 = 5`, inner product `−2 + 2 = 0` | equality case of orthogonal vectors |
| `AddSubgroup.index_eq_natAbs_det` as used | `L = ⟨(2,1),(−1,2)⟩ ⊂ ℤ²` | index 5 / `natAbs` of the basis determinant 5 | matches the use |
| overview: "nine layers", "Layer 8's examples" | layer headings; K₂ computations | 9 `## Layer` headings / "nine"; `K₂(ℤ[i])` in §8.5, golden field in §§8.6–8.9 | holds |
| locator: Soulé 1999, Proposition 3, p. 6 | arXiv v1, printed p. 6 | `a(k)` = smaller cardinality, `b(k)` = max of the largest norm and 1, torsion `≤ b^a`, attributed to Gabber / README the same | matches |
| locator: Soulé 1999, Lemma 1, p. 5 | arXiv v1, printed p. 5 | cokernel torsion `≤ ∏` norms over a basis of the real span, by arithmetic degrees / README the same | matches |
| §9.1 in Lean at the pins | `ℤ^κ → ℤ^ι → ℤ^μ`, `d₀ ∘ₗ d₁ = 0`, real `b ≥ 1`, `Real.sqrt` column norms | elaborates, `sorry` the only warning / no hypothesis beyond the README's | statable |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.1 | (no other roadmap) | — | — | the *Needs:* line cites Mathlib and Tau Ceti only; rows below |
| §9.1 | Mathlib `AddSubgroup.index_eq_natAbs_det` | `Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean` | yes | `N.index = (bE.det (bN ·)).natAbs` for bases on one index type |
| §9.1 | Mathlib `AddCommGroup.torsion` | `Mathlib/GroupTheory/Torsion.lean` (additive form of `CommGroup.torsion`) | yes | an `AddSubgroup` |
| §9.1 | Mathlib `Matrix.det`, `LinearIndependent` | core Mathlib | yes | — |
| §9.1 | Tau Ceti `OrthonormalBasis.norm_det_le_prod_norm` | `TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean` | yes | `‖b.toBasis.det v‖ ≤ ∏ i, ‖v i‖`; Mathlib has no Euclidean Hadamard inequality at the pin |

- Downstream use: §9.1 as BernoulliBoundsForClassGroupEigenspaces §9.2 quotes it, 6 clauses: free based complex → linear maps on `ι → ℤ` (or Mathlib `ChainComplex`); Euclidean norm → `Real.sqrt` of a sum of squared coordinates; `b ≥ 1` → a real hypothesis; `a` → `min` of two `Fintype.card`s; torsion of `H_k` → `AddCommGroup.torsion` of a quotient; order → `Nat.card`. All provided at the pins.
- Source locators checked against the text: 2 (Soulé 1999, Lemma 1 at printed p. 5 and Proposition 3 at printed p. 6; `soule-perfect-forms` lines 175 and 240). Of the fifteen seeded targets one, 9.1, lies in the changed text and is checked; the README flags no locator as unverified.
- Library declarations opened at the pins: the 5 cited, plus `Matrix.abs_det_le_prod_norm_toLp`, `Submodule.natCard_torsion_quotient_le_of_disjoint`, `TauCeti.natCard_torsion_quotient_span_le_pow` and `Matrix.natCard_torsion_quotient_range_mulVecLin_le_pow`. Neither library states Gabber's lemma or the Euclidean Lemma 1.
- Cross-roadmap citations: the changed text cites no roadmap. No open pull request drops an id this README cites, this pull request drops none, and no other roadmap refers to this one's "last layer" or "eight layers".
- Record: the README at the merge base has Layers 1–8; the head keeps all eight with their titles and adds Layer 9. No heading or Lean declaration is removed.
- Dependency check: `depcheck: 39 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing is changed outside the folders the pull request owns.
- Automatic checks: all passed. `Suggested.lean` is unchanged and elaborates with `declaration uses sorry` at lines 67, 73, 98 and 115 and nothing else. Layer 9 is not among the overview's headline theorems, so nothing is missing from `Suggested.lean`.
- The pull request's text: for this folder it says "ArithmeticKTheory §9.1, a new Layer 9: Gabber's bound for torsion in the homology of a based complex, after Soulé", which is the folder's change against `main` apart from the two overview sentences that follow from it. This head merges cleanly with `main`.

Overlap check: read KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger, ArithmeticKTheoryPartII and K2SymbolsBrauerPartII (the list by results is empty), and also BernoulliBoundsForClassGroupEigenspaces. On `main` the last owns the ℓ¹ cokernel bound (its §9.1) and the bound for a group acting on an acyclic complex (its §9.2), where it quotes Gabber's lemma from Soulé as a comparison and does not list it among what it owns. Owner of Gabber's lemma: ArithmeticKTheory §9.1; of Hadamard's inequality: Tau Ceti. Nothing else is shared.

Source independence: changed passages only. 9 passages compared (the statement, the route, the two Checks, the Examples, the Dependencies, the ownership sentence, the Tau Ceti contract paragraph, the reference entry) with 1 source (`soule-perfect-forms`, pp. 5–6); the longest shared run is the opening of the statement, about 8 words that the mathematics forces, and the route (Hadamard plus an index argument) is not Soulé's (arithmetic degrees). Largest share of the changed passages' locators: `soule-perfect-forms`, 3 of 3. The change adds a layer; it has no counterpart in the contents of `kbook`, the source the whole README cites most, and covers only Soulé §§2.1–2.2: independent.

Research link: §9.1 is the lemma Soulé (1999, Theorems 1–2) combines with Voronoi's cell decomposition to bound the torsion of `H_k(SL_N(ℤ))` and of `K_m(ℤ)`, from which he deduces vanishing of eigenspaces of cyclotomic class groups toward Vandiver's conjecture, the hypothesis of §7.5's conditional table. Rests on `soule-perfect-forms` §§2–3 and the README's overview.

## Not verifiable

- The published version in the Journal für die reine und angewandte Mathematik 517 (1999) was not read; the README cites arXiv version 1 by its own numbering and printed pages, and says so.

## Source issues

- **Misprint** in soule-perfect-forms at §2.2, the display before (15), p. 6: the source says the boundary of `c` is a sum over `c′` with coefficients indexed by σ, σ′; it should be the boundary of σ as a sum over σ′ in the degree-k basis; affects nothing.

## For the human reviewers

- none
