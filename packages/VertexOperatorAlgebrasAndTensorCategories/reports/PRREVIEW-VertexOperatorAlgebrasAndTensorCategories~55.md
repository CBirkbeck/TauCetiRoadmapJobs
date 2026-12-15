# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6434 at 1b1c0e9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 143 lines changed since `ed3cfa3`. The finding of the previous review is repaired: 1.2a now defines the coefficient presentation in the roadmap's own terms, its Jacobi identity agrees term by term with the native `TauCeti.FormalVertexAxioms.WeakModule.jacobi`, and the external names stand only in the source appendix. The new appendix paragraphs for 1.4 were checked against the seven files of the fork they name, and each stated premise is the one the file has. No finding; one small correction and two format notes, none blocking; one licence question is left for a human.

## C01 — The finite support of the iterate side of the Jacobi identity comes from the truncation of A, not from the truncation on M

In 1.2a (line 404) the text asks to "prove each summand family has finite support from pointwise truncation", and the only truncation the paragraph has introduced is that of the presentation on M. That gives the commutator side: `b_(n+i)x=0` and `a_(m+i)x=0` for large i. On the iterate side with m<0 it does not: for m=−1 the coefficient `b(−1,i)=(−1)^i` is nonzero for every i≥0, and in `(a_(ℓ+i)b)_(m+n−i)x` the state changes with i while the mode index decreases, so the truncation on M bounds nothing. The family is finite because `a_(ℓ+i)b=0` for large i in A. Saying "from pointwise truncation on M for the commutator side and from the truncation of the state products of A for the iterate side" would tell an implementer which hypothesis each sum uses.

## N01 — "the map previously written `toNativeWeakModule`" refers to a name the README no longer contains

In the 1.2a bullet of "Module comparison proof material" (line 3253) the phrase describes an earlier state of the text; "specialise Φ_A to this instance" says the same without it.

## N02 — Two of the appendix's pointers into the fork are not written as the fork has them

`ABDWeakAdmissibleEigenCyclic.iSup_homogeneousDegreeSpan_eq_top` (line 3487) uses a file name as a namespace: the theorem is in the namespace `VOA.Classification.COne.ABDWeakAdmissible`, in `VOA/Maintained/Modules/Classification/COne/ABDWeakAdmissibleEigenCyclic.lean`. The 1.4 paragraphs give paths relative to `VOA/Maintained/`, while the 1.2a bullet gives them from `VOA/`; one form throughout would let a reader open each file directly.

## Previous findings

- R01 — repaired: 1.2a defines "a coefficient presentation P_A(M) as a complex-linear map from V to ℤ-indexed families of endomorphisms of M" and compares it with the native weak module; the fork's names are only in the source appendix.
- C01 — repaired: the description opens "This PR changes README §§0.2a/1.2a and the source appendix, plus only the Suggested.lean module docstring" and calls the author-side checks "not Lean declarations installed by this documentation PR".
- C02 — repaired: the docstring now reads "TauCeti provides the formal vertex-algebra state carrier `FormalVertexAxioms`, its morphisms and full weak modules, including mode-stable restriction, quotient and pullback constructions."
- C03 — repaired: "the state-derivative law `Y(ω_(0)u)=∂Y(u)`" replaces the undefined label.
- C04 — repaired: "Use `TauCeti.FormalVertexAxioms.WeakModule.restrict` to construct the complete restricted weak module."
- N01 — repaired: "Prove both complete structure inverse laws and all-mode morphism transport."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2a Jacobi identity of P_A(M) against native `WeakModule.jacobi` | substitution (m,n,r)=(m,ℓ,n) in the pinned field | native left `Σ C(m,i)(a_(ℓ+i)b)_(m+n−i)x` = README right; native right `Σ(−1)^i C(ℓ,i)(a_(m+ℓ−i)b_(n+i)x−(−1)^ℓ b_(ℓ+n−i)a_(m+i)x)` = README left | identical term by term | none |
| same identity, vacuum instances | a=𝟙, (ℓ,m,n)=(0,0,0) and (0,−1,n); b=𝟙, (0,m,−1) and (−1,0,0) | 0=0; `b_(n)x−b_(n)x=0`, right 0 since `𝟙_(i)b=0`, i≥0; 0=0 since `a_(i)𝟙=0`; left `𝟙_(−1)a_(0)x=a_(0)x`, right `(a_(−1)𝟙)_(0)x=a_(0)x` | consistent | none |
| 1.2a mode, truncation and vacuum conventions | `a_(n)=c_(−n−1)`; 𝟙 | `c_j x=0` for j<J ⇔ `a_(n)x=0` for n>−J−1; `c_0(𝟙)=𝟙_(−1)=id`; native `ncoeff_field_vacuum`: 1 at n=−1, else 0 | agree | none |
| 1.2a binomial b(s,i) against `Ring.choose` | s=−1; s=2, i=3; i<0 | `b(−1,i)=(−1)^i`; `b(2,3)=2·1·0/6=0`; 0 by definition, native sum runs over ℕ | agree | none |
| 1.2a finite support of the two sums | m=−1 on the iterate side | `b(−1,i)≠0` for all i≥0; finiteness needs `a_(ℓ+i)b=0` in A, not truncation on M | true, source of finiteness unstated | C01 |
| 1.2a structure bijection P_A(M) ↔ native weak module | native record at the pin; M=0 | native fields: `field : V →ₗ VertexOperator R M`, `field_vacuum`, `jacobi`, nothing else; M=0: one structure on each side | same data | none |
| 1.2a stable subspaces | native `IsStable`; fork `Submodule'` | native: `∀ a n x, x∈p → (field a)[[n]] x∈p`; fork: `carrier` and `act_mem` for all u, n | same predicate | none |
| Appendix 1.4: state generation | fork `iterProdSpan_eq_top`, `…_of_finite` | hypotheses `∀ s∈S, IsHomog W s` and `⊤ = span ℂ S ⊔ O₂ W`; conclusion on 𝒱, no module | as described | none |
| Appendix 1.4: C₂-dependent coset suppliers | `LogFin.exists_weight_cosets`, `exists_finite_cosetBases`, `exists_homogeneous_generators` | first two take `hC2 : C2Cofinite W` and `hfg : FinGen N.toWeakModule`; the third takes `hfg` only | as described | none |
| Appendix 1.4: C₂-free suppliers | `spectralSubmodule`, `cyclic_le_cosetBlock` | hypotheses: translation-stable set; `x ∈ (L0 A).maxGenEigenspace α`; no C₂, no bound; `{𝒱 M : Type u}` | as described | none |
| Appendix 1.4: generation definitions and the excluded theorem | `ModeStable`, `Generates`, `FinGen`, `iSup_homogeneousDegreeSpan_eq_top` | `Generates A S := ∀ P, S⊆P → ModeStable A P → P=⊤`; `FinGen := ∃ S finite, Generates A S`; the last takes `hC2` and calls `weak_cyclic_spanning` | as described | N02 (name) |
| Appendix 1.4: bounds and cosets | finitely many cosets μ_k+ℤ with bounds B_k; weights `−k+1/(k+2)`, k∈ℕ | global bound `min_k B_k`; window `Re<R`: finitely many n per coset; infinite family: each coset bounded, real parts unbounded below | three sentences true | none |
| `Suggested.lean` docstring | pinned Tau Ceti vertex files | `Hom`, `WeakModule`, `IsStable`, `restrict`, `quotient`, `pullback` present in `TauCeti/Algebra/Vertex/Hom.lean` and `Module/` | true | none |

The rows of the previous review for untouched statements stand as in that review, of `ed3cfa3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| module docstring of `Suggested.lean` | AffineLieAlgebras (its Suggested file, as a specification) | on main; `FormalVertexAxioms` declared there, section A6.1 in its README | yes | no changed README section cites another roadmap |

- Source locators checked against the text: none due; the changed passages carry no literature locator and the seeded sample targets lie in untouched text.
- Library declarations opened at the pins: 8 (`FormalVertexAxioms.WeakModule` and its `jacobi`, `ncoeff_field_vacuum`, `IsStable`, `restrict`, `quotient`, `pullback`, `FormalVertexAxioms.Hom`; Mathlib `VertexOperator`).
- Fork files opened at `72b113f`: 8 (`FiniteGenerationProof`, `LogTensorFinSpan`, `LogHuangCosetBases`, `PlusSplitCosets`, `LogTensorAnnihilator`, `LogTensorTargets`, `WeakModule`, `ABDWeakAdmissibleEigenCyclic`).
- Cross-roadmap citations resolved: 1 (AffineLieAlgebras).
- Record comparison: 11 layers at the merge base, none removed, retitled or added; no heading or declaration removed.
- Dependency check: `depcheck: 33 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message; it declares nothing, so no signature comparison or one-tactic probe applied.
- Overlap check: read TensorGroupActionsAndEquivariantization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; nothing shared. The other open pull request touching this folder merges cleanly with this one. The title and description were read against this head: no sentence contradicted.

Source independence: changed passages only; 7 passages compared with 2 sources (the fork's files above and the pinned Tau Ceti vertex files), none shared beyond declaration names and formulas; the changed passages carry no literature locator, so no largest-share source; contents not compared (no layer added, removed or reordered).

Research link: the roadmap plans Zhu's modularity of characters, the Huang–Lepowsky–Zhang logarithmic tensor category theory and Huang's rigidity and modular tensor category theorem for rational C₂-cofinite vertex operator algebras; this change serves the foundations (Layers 0–1) those theorems rest on. Rests on the README's statement of purpose and its sources Hua95, Hua95TensorIV.

## Not verifiable

- The definition bodies of `cbz` and `gBinom` in the fork: the files opened use them with the lemma `cbz_apply_neg`, but the defining file was not found among the twelve opened.
- The description's author-side verification reports (times, axiom reports, module counts): nothing in the pull request lets a reader check them.

## Source issues

- none

## For the human reviewers

- Licence: the README's source appendix names declarations and files of `jcguu95/Lean_VOA` (Apache-2.0 per the README, lines 3191 and 3218), and the description says comparison proofs adapt that material; whether naming and adapting them fits the project's licence is yours to read.
