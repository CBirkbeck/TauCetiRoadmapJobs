# Review of FiniteTensorAndExactModuleCategories (pull request #6418 at 158e1d9)
**Verdict:** accepted

**Summary.** Accepted on this incremental re-review: the README and Lean targets are unchanged, and the 62 added lines are inherited from main. The previous description correction is repaired; there are no findings, small corrections or format notes. The checks pass, and nothing remains for a human to decide beyond final approval. One source misprint is recorded below; it affects no roadmap statement.

## Previous findings

The previous report had no findings.

- C01 — repaired: the description now names §0.6, unit self-extension vanishing, the §0.5 projective-action matrices and Cartan comparison, the EO reference, and the unchanged Lean file; it no longer assigns projective-unit semisimplicity to this folder.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.2 projective/injective comparison, cited by the inherited progress text | Regular category of A=k[C₂], char k=2; A and its simple quotient k | A: projective=true, injective=true; k: projective=false, injective=false; multiplication by g−1 has rank 1 and square 0 | Both directions agree | none |
| §0.6 block products, named by the repaired description | Matrix multitensor category Mat₂(Vec_k); simple matrix objects E₁₂ and E₂₁ | E₁₂⊗E₂₁=E₁₁; E₁₂⊗E₁₂=0; E₁₁⊗E₁₁=E₁₁; all four blocks are nonzero | Matched and unmatched indices agree | none |
| EGNO Corollary 4.3.9, incidental source check | V=k² in finite vector spaces | Evaluation: dimension 4→1, rank 1, kernel dimension 3; coevaluation: dimension 1→4, rank 1, cokernel dimension 3 | Mono/epi names reversed in source | source issue only |

The rows for untouched statements stand as in the previous review, of `831061e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| none changed | n/a | n/a | n/a | No README section or supplier citation changed since `831061e`. |

- Change attribution: 23 PROGRESS lines, 38 STATUS lines and `core = true` match merge base `ece7efb`; README and Suggested.lean have zero changes since `831061e`; the outside-scope diff is empty.
- Fingerprints: all 17 entries for this folder read against destination main `31da9d5`; 16 editorial entries preserve the units' statements through the native-convention explanation, and §0.5 is strengthened for its added matrices and Cartan comparison.
- Source spot checks: EGNO Propositions 4.2.12 and 6.1.3, Theorems 4.3.1, 4.3.8 and 4.4.1, Remark 4.3.4 and Exercise 4.3.11; no new source or sampled target requires a fresh full review.
- Pinned declarations opened: Mathlib/CategoryTheory/Limits/Shapes/BinaryBiproducts.lean:47 (`BinaryBicone`); Mathlib/CategoryTheory/Abelian/Basic.lean:111,259 (`Abelian`, `ofCoimageImageComparisonIsIso`).
- Elaboration: Suggested.lean passes with only four `sorry` warnings; a separate `#check @name` probe covers all seven declarations. All required category binders remain, with renamed universe parameters; no signature correction is needed.
- Automatic checks: every worker check passed, including targeted build and supplier-gap check. Independent dependency output: `depcheck: 165 roadmaps, 1123 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`.
- Pull request text and overlap: the description accurately states this folder's changes against main; #6810's README equals this folder's merge-base README, so its listed overlap introduces no competing revision; no cited id is dropped.
- Filed text: none found.

Overlap check: read TensorMoritaAndCentres (main, #6631, #6810), TensorFibreFunctorsAndReconstruction (main, #6810), ConcreteFusionCategories (main, #6810), BraidedFusionAndModularData (#6845); finite exact modules and internal reconstruction belong here; relative products and Morita theory belong to TensorMoritaAndCentres, fibre reconstruction to TensorFibreFunctorsAndReconstruction, concrete classification to ConcreteFusionCategories, and centralizers/modular data to BraidedFusionAndModularData. No new duplicate ownership.

Source independence: changed passages only; 0 changed README or Lean passages and 0 changed locators, so no new wording or reuse comparison is required. EGNO retains the largest locator share; contents comparison stands from the previous review because no layer was added, removed or reordered.

Research link: §0.6 is the Deligne–Milne semisimplicity of the unit and the Etingof–Ostrik absence of unit self-extensions as given in Etingof–Gelaki–Nikshych–Ostrik (2015, §§4.3–4.4); Layers 2–3 are their exact module categories, with Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Math. Surveys Monogr. 205, 2015; AMS notice in the text read), Douglas–Schommer-Pries–Snyder (Kyoto J. Math. 59, 2019; arXiv journal reference) and Etingof–Ostrik (Moscow Math. J. 4, 2004; per EGNO's bibliography). No cited author matches the pull request's author.

## Not verifiable

- The description's historical counts of author-run checks and build jobs cannot be independently recovered from this folder; the present checks and elaboration above were verified.

## Source issues

- **Misprint** in EGNO at Corollary 4.3.9, printed p. 70: the source says evaluation maps are monomorphisms and coevaluation maps are epimorphisms; it should be evaluation maps are epimorphisms and coevaluation maps are monomorphisms for nonzero objects; affects nothing.

## For the human reviewers

- none
