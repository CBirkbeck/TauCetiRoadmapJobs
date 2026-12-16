# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6434 at ea6a33e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since the review of `ea6a33e`, so this round read the pull request's title and its whole description (about 20,800 characters, including the closing section on sources) against the head. No sentence of the description is contradicted by the head, and the folder stays accepted. There is no finding and no format note; one small correction asks the description's list of mathematical changes to name two things the change does. The licence question is left for a human, as before.

## C01 — The description's list of mathematical changes leaves out the new morphism target of 0.2a and what the new `Suggested.lean` docstring now says

A reader of the description learns of the morphism comparison only from the word "morphism" in the title: the bullet on §0.2a describes the translation counterexample alone. The change also adds to 0.2a (README lines 118–128) the target that complex-linear maps preserving the vacuum and every exponent coefficient are in bijection with the existing `TauCeti.FormalVertexAxioms.Hom`, with `Hom.map_translation` reused. Likewise "plus only the Suggested.lean module docstring" does not say that the docstring reverses a claim: at the merge base it said the headline targets "require the library realization" of the formal vertex-algebra carrier and its weak actions; the head says Tau Ceti provides them (`Hom`, `WeakModule`, `restrict`, `quotient`, `pullback` are all in `TauCeti/Algebra/Vertex/` at the pin).

Two sentences would do, for example at the end of the §0.2a bullet: "§0.2a also adds the comparison of source maps preserving the vacuum and every coefficient with the existing native `FormalVertexAxioms.Hom`." and after the first paragraph: "The module docstring now records that the pinned Tau Ceti provides `FormalVertexAxioms`, its morphisms and weak modules, where it previously said a library realisation was still needed."

## Previous findings

- none — the previous report (of this same head) carried no finding, no small correction and no format note; its three earlier points (C01, N01, N02) were recorded there as repaired and the folder has not changed since.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.2a counterexample, as the description's first bullet restates it | ℂ[X], `D(p)=coeff(p,1)·X²`, `Y(p,z)` = multiplication by `p+zD(p)`; state X, mode −1, vector X | `X_(−1)`=mult. by X; `[D,X_(−1)]X = D(X²) − X·D(X) = 0 − X³ = −X³`; `∂Y(X)=X²`, so `(∂Y(X))_(−1)X = X³` | sides differ (−X³ ≠ X³), as README and description both say | none |
| same example, the laws claimed to hold | p=1, p=X, p=X² | `D(X²)=0` so D²=0; `Y(1,z)=id`; `Y(p,z)1=p+zD(p)=e^{zD}p`; `Y(Dp,z)`=mult. by `Dp` = `∂Y(p,z)` | vacuum, creation, state differentiation hold | none |
| description: "changes README §§0.2a/1.2a and the source appendix, plus only the Suggested.lean module docstring" | diff against the merge base | four README hunks: 0.2a (+25), 1.2a (+47), the appendix under "Module comparison proof material" (+2) and "Intertwiner and Zhu implementation pointers" (+43); one Lean hunk, inside the module docstring (+7 −6) | true; 124 insertions, 6 deletions, no heading or declaration removed or added | none |
| description: "pinned Lean 4.37.0-rc1/Mathlib 9a422c5" | toolchain file and manifest of this head | `leanprover/lean4:v4.37.0-rc1`; Mathlib rev `9a422c5b…` | agree | none |
| description: head named as current | live pull request | `ea6a33ec41bd57c1b6f2532dd44677527989bd73` | agrees | none |
| description, §1.2a bullet | README 1.2a at the head | P_A(M) with distinct carriers, pointwise truncation, vacuum law, (ℓ,m,n) Jacobi, both inverse laws, morphism and restriction comparison; fork names only in the appendix bullet | agrees | none |
| description, §1.4 appendix bullet | appendix paragraphs at the head | `span_ℂ(S) ⊔ O₂(W) = ⊤` premise for state generation; C₂ plus finite generation for `exists_weight_cosets`; finite-coset support before the bound equivalence | agrees | none |

The rows of the previous reviews for the folder's statements stand as in the previous review, of `ea6a33e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (no changed section) | no other roadmap | — | — | the folder did not change since the previous review; no new cross-roadmap citation |

- Source locators checked against the text: none due; no passage changed, the README flags no locator as unverified, and the seeded sample targets lie in text the previous reviews passed.
- Library declarations opened at the pin: `TauCeti.FormalVertexAxioms.Hom` and `Hom.map_translation` (`TauCeti/Algebra/Vertex/Hom.lean`), `WeakModule` (`Module/Basic.lean`), `IsStable`, `restrict` (`Module/Restrict.lean`), `quotient` (`Module/Quotient.lean`), `pullback` (`Module/Pullback.lean`): all present, as the new docstring and the description say.
- Record comparison: 11 layers at the merge base, none removed, retitled or added; nothing changed outside the folder.
- Dependency check: `depcheck: 35 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message; it declares nothing, so no signature comparison or one-tactic probe applied.
- Overlap check: read TensorGroupActionsAndEquivariantization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; nothing shared. The other open pull request touching this folder merges cleanly with this one.
- Pull request text: title and full description read against the diff from the merge base and against the head; one omission (C01), no contradiction. The description has no generated summary block.

Source independence: changed passages only; none changed since the previous review, so 0 passages compared with 0 sources this round; no largest-share source for changed text; contents not compared (no layer added, removed or reordered).

Research link: the roadmap plans Zhu's modularity of characters, the Huang–Lepowsky–Zhang logarithmic tensor category theory and Huang's rigidity and modular tensor category theorem for rational C₂-cofinite vertex operator algebras; this change serves the foundations (Layers 0–1) those theorems rest on. Rests on the README's statement of purpose and its sources Hua95, Hua95TensorIV.

## Not verifiable

- The description's author-side verification reports (pass times, module and endpoint counts, axiom reports, result hashes, the comparison against an unmerged Tau Ceti pull request): nothing in the pull request lets a reader check them; the description itself says they were not verified by the reviewer and are not declarations of this change.
- The definition bodies of `cbz` and `gBinom` in the fork: their defining file was not located (untouched text, as in the previous reviews).

## Source issues

- none

## For the human reviewers

- Licence: the README's source appendix names declarations and files of `jcguu95/Lean_VOA` (Apache-2.0 per the README, lines 3193 and 3220), and the description says comparison proofs adapt that material; whether naming and adapting them fits the project's licence is yours to read.
