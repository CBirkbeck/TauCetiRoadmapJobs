# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6434 at ea6a33e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since the review of `ea6a33e`, so this round read the pull request's title and description as they now stand against the head. The description now states the two things the previous review asked it to add (the morphism comparison of 0.2a and what the new module docstring says), and no sentence of the part read is contradicted by the head. There is no finding, no small correction and no format note; the folder stays accepted. The licence question is left for a human, as before.

## Previous findings

- C01 (small correction; the previous report had no finding) — repaired: the description now reads "§0.2a also adds the bijection between source complex-linear maps preserving the vacuum and every exponent coefficient and the existing native `FormalVertexAxioms.Hom`", and its second paragraph states the docstring's reversal.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.2a counterexample, as the description's first bullet restates it | ℂ[X], `D(p)=coeff(p,1)·X²`, `Y(p,z)` = multiplication by `p+zD(p)`; state X, mode −1, vector X | `X_(−1)` = mult. by X; `[D,X_(−1)]X = D(X²) − X·D(X) = 0 − X³`; `∂Y(X)=X²`, so `(∂Y(X))_(−1)X = X³` | −X³ ≠ X³, as README and description say | none |
| same example, laws the description says hold | p = 1, X, X² | `D(1)=0`, `D(X²)=0` so D²=0; `Y(1,z)=id`; `Y(p,z)1=p+zD(p)=e^{zD}p`; `Y(Dp,z)` = mult. by `Dp` = `∂Y(p,z)` | vacuum, creation, state differentiation hold | none |
| 1.2a Jacobi identity and its native correspondence (description: "full (ℓ,m,n)-normalised Jacobi", comparison "with the existing native weak module") | ℓ=0; substitution (m,n,r)=(m,ℓ,n) into the `jacobi` field of `TauCeti.FormalVertexAxioms.WeakModule` | ℓ=0: left side is `a_(m)b_(n)x − b_(n)a_(m)x`, right side `Σ b(m,i)(a_(i)b)_(m+n−i)x` (commutator formula). Native left becomes `Σ choose(m,i)(a_(ℓ+i)b)_(m+n−i)x`; native right `Σ(−1)^i choose(ℓ,i)(a_(m+ℓ−i)b_(n+i) − (−1)^ℓ b_(ℓ+n−i)a_(m+i))x` | both agree with the README's display, sides swapped as it says | none |
| description: "changes README §§0.2a/1.2a and the source appendix, plus only the Suggested.lean module docstring" | diff against the merge base | four README hunks: 0.2a (+25), 1.2a (+47), two appendix passages (+2, +43); one Lean hunk inside the module docstring (+7 −6); metadata untouched | true: 124 insertions, 6 deletions, no heading or declaration added or removed | none |
| description, repair sentence: "the Jacobi commutator uses module truncation, while the iterate uses state-product truncation" | README 1.2a at the head | "use pointwise truncation on M for the commutator side and truncation of the state products a_(ℓ+i)b in A for the iterate side" | agrees | none |
| description, §1.4 appendix bullet | appendix paragraphs at the head | `span_ℂ(S) ⊔ O₂(W) = ⊤` premise for state generation; C₂ plus finite generation for `exists_weight_cosets` and the lowest-coset bases; C₂-free `spectralSubmodule`/`cyclic_le_cosetBlock`; `FinGen` definition; finite-coset support before the bound equivalence | agrees | none |
| description: head named as the documentation head | this checkout | `ea6a33ec41bd57c1b6f2532dd44677527989bd73` | agrees | none |

The rows of the previous reviews for the folder's statements stand as in the previous review, of `ea6a33e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (no changed section) | no other roadmap | — | — | the folder did not change since the previous review; no new cross-roadmap citation |

- Source locators checked against the text: none due; no passage changed, the README flags no locator as unverified, and the seeded sample targets lie in text the previous reviews passed.
- Library declarations opened at the pin: `TauCeti.FormalVertexAxioms.Hom` and `Hom.map_translation` (`TauCeti/Algebra/Vertex/Hom.lean`), `WeakModule` with its `jacobi` field (`Module/Basic.lean`), `IsStable`, `restrict` (`Module/Restrict.lean`), `quotient` (`Module/Quotient.lean`), `pullback` (`Module/Pullback.lean`): all present, as the docstring and the description say.
- Record comparison: 11 layers at the merge base, none removed, retitled or added; nothing changed outside the folder.
- Dependency check: `depcheck: 36 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message (exit 0); it declares nothing, so no signature comparison or one-tactic probe applied.
- Overlap check: read TensorGroupActionsAndEquivariantization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; nothing shared. The other open pull request touching this folder merges cleanly with this one.
- Pull request text: the title and the description's opening paragraphs, its three bullets of mathematical changes and its statement of the head were read against the diff from the merge base and against the head; no contradiction and no unstated change (a revision of a roadmap on main, no section or declaration removed, no supplier added or dropped). The description has no generated summary block.

Source independence: changed passages only; none changed since the previous review, so 0 passages compared with 0 sources this round; no largest-share source for changed text; contents not compared (no layer added, removed or reordered).

Research link: the roadmap plans Zhu's modularity of characters, the Huang–Lepowsky–Zhang logarithmic tensor category theory and Huang's rigidity and modular tensor category theorem for rational C₂-cofinite vertex operator algebras; this change serves the foundations (Layers 0–1) those theorems rest on. Rests on the README's statement of purpose and its sources Hua95, Hua95TensorIV.

## Not verifiable

- The description's author-side verification reports (pass times, module and endpoint counts, axiom reports, result hashes, the comparison against an unmerged Tau Ceti pull request): nothing in the pull request lets a reader check them; the description says they are separate from the documentation checks, and they are not declarations of this change.
- The end of the description, beyond the roughly 20,000 characters read this round, was not checked.
- The definition bodies of `cbz` and `gBinom` in the fork: their defining file was not located (untouched text, as in the previous reviews).

## Source issues

- none

## For the human reviewers

- Licence: the README's source appendix names declarations and files of `jcguu95/Lean_VOA` (Apache-2.0 per the README), and the description says comparison proofs adapt that material; whether naming and adapting them fits the project's licence is yours to read.
