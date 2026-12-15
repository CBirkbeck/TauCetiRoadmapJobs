# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6434 at ed3cfa3)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 65 changed lines since `d1f6954`. The six added paragraphs of 0.2a and 1.2a were checked statement by statement: the polynomial counterexample, the morphism dictionary, the Jacobi parameter dictionary and every library name were computed or opened at the pins and in the cited fork, and the mathematics is correct. One finding: three of the new targets are stated against types of an external repository that Tau Ceti does not import, which the README itself forbids outside its source appendix. There are four small corrections and one format note, none blocking; one licence question is left for a human.

## R01 (P2) — The new targets of 1.2a are bijections with types of an external repository, so they cannot be stated in Tau Ceti

An implementer cannot write these targets: the added paragraphs of 1.2a ask to "state the exact structure bijection `VOA.WeakModule W M ≃ TauCeti.FormalVertexAxioms.WeakModule A_W M`" (lines 409–416), to compare `V →ₗ[ℂ] VOA.FormalDist (Module.End ℂ M)` with the native field map (lines 389–393), and to prove a bijection between `VOA.WeakModule.Submodule' B` and `{p // (toNativeWeakModule W B).IsStable p}` (lines 418–427). `VOA.WeakModule`, `VOA.FormalDist`, `Submodule'`, `cbz` and `gBinom` are declarations of the fork `jcguu95/Lean_VOA` (I opened `VOA/Maintained/Modules/Modules/WeakModule.lean` and `VOA/Maintained/Foundations/Foundations/FormalSeries.lean` at `72b113f`); neither Mathlib nor Tau Ceti at the pins has them, and `toNativeWeakModule` is defined nowhere in the README or the pinned libraries. The README's own rule, under "Secondary provenance" and "Module comparison proof material", is that these repositories "are not extra required libraries" and that exact source names are kept "in the maintained-source subsection or source appendix only"; the text at the merge base follows it (its layers contain no such name).

The mathematics of the paragraphs is right and can stay. The smallest repair: in 1.2a, define the second presentation in the roadmap's own terms (a linear map from V to ℤ-indexed families of endomorphisms of M, with pointwise truncation, the vacuum law, and the Jacobi identity in the (ℓ,m,n) normalisation with ℤ-indexed sums and the binomial extended by zero to negative lower index), state the structure bijection, the stable-subspace bijection and the two-carrier field dictionary against that presentation and the native `TauCeti.FormalVertexAxioms.WeakModule`, and move the fork's names (`VOA.WeakModule`, `Submodule'`, `VOA.FormalDist`, `cbz`, `gBinom`, the CFT-type restriction of its `VertexOperatorAlgebra`) to the "Module comparison proof material" list as the instance that presentation specialises to. Name the map written `toNativeWeakModule` as the forward map of that bijection.

## C01 — The description presents results that the change does not contain, and names 1.2b–c as extended

The description says the README "extends §0.2a and the existing §1.2a–c", but the diff adds text only to 0.2a (two paragraphs) and 1.2a (four paragraphs); 1.2b and 1.2c are unchanged. From "Rank and installed actual ordinary category" onwards it reports author-side Lean verifications (installed categories, kernels and cokernels, abelian and exact-functor instances, logarithmic and admissible records) for which the head adds no README text. A reader should be told at the top: "The change is 65 added lines in 0.2a and 1.2a of the README; the sections below report separate author-side checks and add nothing to the roadmap."

## C02 — The module docstring of `Suggested.lean` says the formal vertex algebra and weak-module carriers have no library realisation, while the new text reuses them from Tau Ceti

The docstring (untouched, lines 10–16) says AffineLieAlgebras' carrier "is a specification, not an importable library implementation" and that the headlines "require the library realization of those objects". The added paragraphs rightly call `TauCeti.FormalVertexAxioms.Hom` and `TauCeti.FormalVertexAxioms.WeakModule` existing: at the pin they are in `TauCeti/Algebra/Vertex/Hom.lean` and `TauCeti/Algebra/Vertex/Module/Basic.lean`, with `WeakModule.IsStable`, `restrict`, `quotient` and `pullback` beside them. The two files now disagree; the docstring should say that the formal vertex algebra, its morphisms and weak modules exist in Tau Ceti and that the conformal, graded-module and intertwiner carriers are what is missing.

## C03 — "VOA3" is not defined in the README

In 0.2a (line 114) the route for conformal data retains "T=ω_(0), VOA3, creation and all-state locality". "VOA3" occurs nowhere else; it is the docstring label, in the fork's `VOA/Maintained/Foundations/Core/VertexOperatorAlgebra.lean`, of the axiom `Y(L(−1)v)=∂Y(v)`. Write "the state-derivative law `Y(ω_(0)u)=∂Y(u)`" instead. (With that reading the route is sound: the field `[ω_(0),Y(u,w)]−∂Y(u,w)` is local to every `Y(v,z)` by Dong's lemma and kills the vacuum, hence vanishes.)

## C04 — `Module.Restrict` is a file, not a declaration

Line 422 says "Use native `Module.Restrict` to construct the complete restricted weak module". The declaration is `TauCeti.FormalVertexAxioms.WeakModule.restrict`, in `TauCeti/Algebra/Vertex/Module/Restrict.lean`; a search for `Module.Restrict` finds nothing.

## N01 — One added sentence narrates the state of the work

"Both structure inverses and all-mode morphism transport remain proof obligations until their complete checks succeed" (lines 407–408) describes progress, not mathematics; "Prove both structure inverses and the all-mode morphism transport" says the same timelessly.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.2a counterexample: state differentiation without operator translation | ℂ[X], `D(p)=coeff(p,1)X²`, `Y(p,z)=M_(p+zD(p))`; state X, mode −1, vector X | `D²=0`, `D(1)=0`; `Y(Dp,z)=M_(D(p))=∂Y(p,z)`; `Y(p,z)1=p+zD(p)=e^(zD)p`; `[D,M_X]X=D(X²)−X·X²=−X³`; `(∂Y(X))_(−1)X=X²·X=X³` | true as written | none |
| 0.2a: native axioms keep both laws | `FormalVertexAxioms` fields at the pin | `field_translation` and `lie_translation_ncoeff` are separate fields; AffineLieAlgebras A6.1 calls covariance "an independent axiom" | agrees | none |
| 0.2a conformal route (T=ω_(0), state derivative, creation, locality ⇒ operator translation) | field `A(w)=[ω_(0),Y(u,w)]−∂Y(u,w)` | `A(w)1=Te^(wT)u−∂e^(wT)u=0`; A local to all `Y(v,z)`; `w^N A(w)v=0` ⇒ `A=0`; fails for D above since D is no zero mode | sound | C03 (name) |
| 0.2a morphism dictionary, `j=−n−1` | Mathlib `VertexOperator.ncoeff_apply`; native `Hom` fields | `ncoeff A n = coeff A (−n−1)`; `Hom` = linear map + `map_vacuum'` + `map_ncoeff_field_apply'` for all a, b, n∈ℤ | matches the displayed law | none |
| 0.2a: `Hom.map_translation` | `TauCeti/Algebra/Vertex/Hom.lean` | `f (A.translation a) = B.translation (f a)` exists, proved from `T a = a_(−2)1` | exists as cited | none |
| 1.2a Jacobi dictionary (ℓ,m,n) ↔ (m,n,r)=(m,ℓ,n) | native `WeakModule.jacobi`; fork `WeakModule.jacobi` | native left `Σ C(m,i)(a_(n+i)b)_(m+r−i)` → `Σ C(m,i)(u_(ℓ+i)v)_(m+n−i)` = fork right; native right `Σ(−1)^i C(n,i)[a_(m+n−i)b_(r+i)−(−1)^n b_(n+r−i)a_(m+i)]` → fork left with ℓ | dictionary correct; sides as stated | R01 (carrier) |
| 1.2a sums ℤ versus ℕ, `cbz` | fork sums over `i : ℤ`, native over `i : ℕ` | fork lemma names `cbz_apply_neg`, `cbz_apply_nonneg` seen in `Core/Borcherds.lean`; definition body not opened | consistent with "zero for k<0" | none |
| 1.2a "CFT-type" source | fork `VertexOperatorAlgebra` | fields `vacuum_grade: grading 0 = ℂ∙vacuum`, `positivity: n<0 → grading n = ⊥` | CFT-type as stated | none |
| 1.2a stable subspaces | native `IsStable`; fork `Submodule'` | native: `∀ a n x, x∈p → (field a)[[n]] x ∈ p`; fork: `carrier` + `act_mem` for all u, n | same predicate on the same carrier | R01, C04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2a | AffineLieAlgebras (formal VA and translation contracts; untouched *Needs* line) | A6.1 on main | yes: state-derivative identity and covariance as independent axioms, morphisms and modules | no section number in the line; untouched |

- Source locators checked against the text: none in the changed passages (they cite no literature source); the seeded sample targets all lie in untouched text the change does not affect, so none was due.
- Library declarations opened at the pins: 7 (`FormalVertexAxioms.Hom`, `Hom.map_translation`, `FormalVertexAxioms` translation fields, `WeakModule`, `WeakModule.IsStable`, `WeakModule.restrict`, Mathlib `VertexOperator.ncoeff_apply`; also `Ring.choose`, `Int.negOnePow` located).
- External fork files opened at `72b113f`: 5 (`Modules/Modules/WeakModule.lean`, `Foundations/Core/VertexOperatorAlgebra.lean`, `Core/VertexAlgebra.lean`, `Core/Borcherds.lean`, `Foundations/Foundations/FormalSeries.lean`).
- Cross-roadmap citations resolved: 1 (AffineLieAlgebras A6.1).
- Record comparison: 11 layers at the merge base, none removed, retitled or added; 0 deletions.
- Dependency check: `depcheck: 33 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head, including the targeted build; `Suggested.lean` is unchanged and declares nothing, so no signature comparison or one-tactic probe applied.
- Overlap check: read TensorGroupActionsAndEquivariantization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; nothing shared (the first and third cite this roadmap for vertex-tensor and module inputs; none owns weak-module or morphism comparisons). The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 6 passages compared with 2 sources (the fork's five files above and the pinned Tau Ceti vertex files), none shared beyond declaration names and formulas; the changed passages carry no literature locator, so no largest-share source; contents not compared (no layer added, removed or reordered).

Research link: the roadmap plans Zhu's modularity of characters, the Huang–Lepowsky–Zhang logarithmic tensor category theory and Huang's rigidity and modular tensor category theorem for rational C₂-cofinite vertex operator algebras; this change serves the foundations (Layers 0–1) those theorems rest on. Rests on the README's statement of purpose and its sources Hua95, Hua95TensorIV.

## Not verifiable

- The definition bodies of `cbz` and `gBinom` in the fork: the files opened use them and name the lemmas `cbz_apply_neg` and `cbz_apply_nonneg`, but the defining file was not located.
- The description's author-side verification reports (build times, axiom reports, module counts): nothing in the pull request lets a reader check them.

## Source issues

- none

## For the human reviewers

- Licence: the added README text names declarations of `jcguu95/Lean_VOA` (Apache-2.0 per the README, lines 3180–3187), and the description says comparison proofs "adapt Popov and Rastelli's maintained" files; whether naming and adapting them fits the project's licence is yours to read.
