# Review of ExactSequencesOfTensorCategories (pull request #6942 at 831aae8)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding (P2): the divisibility fact that 2.3 undertakes to prove, and that 5.1 uses, is stated for every nondegenerate braided fusion category, while the theorem behind it is for weakly integral ones and the statement read in the integers fails on the Fibonacci category. The five findings of the previous review are all repaired. There are two small corrections and two format notes, none blocking. For the human reviewers there is one fact about the merge order, no question of scope.

## R01 (P2) — The squared-dimension divisibility of 2.3 lacks the hypothesis that the category is weakly integral

Section 2.3 says the unit proves that "in a nondegenerate braided fusion category the squared Frobenius–Perron dimension of a simple object divides that of the category" (lines 282–284), and 5.1 consumes it as "the squared-simple-dimension divisibility of §2.3". An implementer is asked for a theorem no cited source proves. The proof of [BN2] Theorem 6.2 applies it to `Z(C)` only after reducing to integral `C`, and the theorem it invokes there, Etingof–Nikshych–Ostrik, *Weakly group-theoretical and solvable fusion categories* (arXiv:0809.3031v2), Theorem 2.11(i), is for a weakly integral nondegenerate braided category: `FPdim(C)/FPdim(X)²` is then an integer. Without weak integrality the statement, read as divisibility of integers, is false: the Fibonacci category is nondegenerate braided with `FPdim(C) = 1+φ² = (5+√5)/2` and `FPdim(τ)² = φ² = (3+√5)/2`, and the quotient is `(5−√5)/2 ≈ 1.38`. Read in the ring of algebraic integers it is a statement the sources do not make.

Both uses are weakly integral (`Z(C)` for integral `C` in 2.3, the modular quotient of odd integer dimension in 5.1), so the repair is the hypothesis and the locator: "in a weakly integral nondegenerate braided fusion category `FPdim(C)/FPdim(X)²` is an integer for every simple `X`" with the Etingof–Nikshych–Ostrik theorem, added to the References.

## C01 — [BLV] has no Definition 2.1; Hopf monads by fusion operators are its §§2.6–2.7

Section 2.0 cites "[BLV] Definition 2.1" for the definition by invertible fusion operators. In arXiv:1003.1920v2 the fusion operators are defined in §2.6 and left, right and two-sided Hopf monads in §2.7, in running text with no numbered definition; 2.1 there is the subsection on monads. Cite §§2.6–2.7.

## C02 — The Lean form of Corollary 4.16 concludes semisimplicity only

README 1.1 says the middle category is fusion, and the source's proof also gives that it is finite. `isFiniteSemisimple_of_exactSequence_of_fusion_ends` concludes `TauCeti.IsFiniteSemisimpleCategory M`, which at the pin says that every object is a finite biproduct of simple objects and nothing about the number of simple classes. Adding finiteness of `TauCeti.SimpleClasses M` to the conclusion would make the two agree; or say in the docstring that the finiteness half is left to the README.

## N01 — Some sentences still answer a review, and three wordings are process words

"Defining normality by abstract tensor equivalence to some kernel must fail this Check", "it is consumed here rather than proved again", the parenthesis in the definition of 1.2 explaining where the functor starts, "substituting absolute normality/kernel in Theorem 3.4 must fail this Check"; in the Lean file "The existing … declarations", "must still be instantiated", "The body is an unfinished headline target". The title of Layer 5 ("a source-driven braided application") could name its mathematics, and the bold "**fusion**" in 2.2 needs no emphasis.

## N02 — The README does not name two of the three headline declarations

`braided_oddSquarefree_equiv_fdRep` and `isFiniteSemisimple_of_exactSequence_of_fusion_ends` are declared in `Suggested.lean`; 5.1 and 1.1 state the theorems without the names, while 1.1 does name `frobeniusPerronGlobalDim_exactness_criterion`.

## Verified sound

Previous review's findings at this head. R01 repaired: "A full fusion subcategory `C′⊆C` is **normal** when there is a normal dominant tensor functor `F:C→C″` of fusion categories whose kernel is `C′`", with the dihedral Check. R02 repaired: "for a central exact sequence of **fusion** categories". R03 repaired: the dual sequence (8) of [EG] §2.10 and Proposition 2.12 are targets of 4.1; the supplier's duality is kept for semisimple `M` and `N`, where a semisimple module category is exact and `End(M)` is multifusion. R04 repaired: `TannakianCategories §4.4`, `NonsymmetricTannakaReconstruction §§2.2–2.4, 3.2` and `BraidedFusionAndModularData §4.2` are cited in the text and in *Needs*. R05 repaired: both statements are in `Suggested.lean` and the docstring names the missing statement carrier of each remaining headline. C01–C06 and N02 applied (C01 with the gap above: R01); N01 in part.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 normality, `IsNormal` | `Rep(S₃)→Rep(C₃)`, `→Rep(C₂)` | C₂: largest trivial part of `k³` has dim 2; submodules of dims 0,1,2,3 restrict to trivial parts 0,1,1,2 | Check true; Lean matches | none |
| 0.1 dominance, `IsDominant` | [BN1] Lemma 2.1 (i)⇔(ii) | monomorphism form is the Lean predicate; supplier §0.5 has the subquotient form | agrees | none |
| 0.2 exact sequence, Prop 2.8 | `C′` trivial; `C″` trivial | F equivalence ⇔ kernel trivial; embedding equivalence ⇔ quotient trivial | agrees | none |
| 1.1 Prop 3.10, Lean headline | S₃ with C₃, C₂ | 6 = 2·3 exact; kernel `Vec`, 6 > 1·2, not normal | agrees | none |
| 1.1 Cor 4.16, Lean | source p. 22; pin definition | source: extension of fusion categories is fusion; Lean concludes finite biproducts of simples only | weaker conclusion | C02 |
| 1.2 Def 5.16 and Check | `Vec_{D₄}`, centre `Z`, reflection `H` | kernels are `Vec_N`, N normal (Prop 3.6); `Vec_H ≃ Vec_Z` but H not normal; new definition excludes `Vec_H` | definition and Check true | none |
| 1.3 §2.2, Prop 2.9, Lemma 2.10 | `kZ→kD₄→k(D₄/Z)` | comodule sequence `Vec_Z→Vec_{D₄}→Vec_{D₄/Z}` covariant | agrees | none |
| 2.0 Hopf monads | [BLV] v2 | fusion operators §2.6, Hopf monads §2.7; no Definition 2.1 | locator beside the text | C01 |
| 2.1 Thm 4.8, Cor 4.14, Prop 5.7, Cor 5.8 | — | hypotheses as at the previous head (finite `C′`; exact, then faithful exact right adjoint) | agrees | none |
| 2.2 [BN2] Thm 2.4, 3.5, 3.6, Prop 4.2 | non-semisimple finite tensor category, char 0 | Prop 4.2 now for fusion categories, as the source | agrees | none |
| 2.3 [BN2] Thm 6.1, 6.2, first fact | weakly integral, not integral | graded by an elementary abelian 2-group, so faithful `ℤ/2` grading, FPdim even | agrees | none |
| 2.3 second fact | Fibonacci; `Z(C)`, C integral | Fib: `(5+√5)/2` over `(3+√5)/2` = `(5−√5)/2`, not an integer; ENO Thm 2.11(i) needs weakly integral | hypothesis missing | R01 |
| 3.1 Prop 5.1, Cor 5.6 | — | faithful exact right adjoint ⇒ `D ≃ mod_C(A,σ)`; 5.6 semisimple A, `Hom(𝟙,A)=k` | agrees | none |
| 4.1 [EG] Def 3.1, Thm 3.4, 3.6, 3.8 | `A=B=Rep(C₂)`, `C=Vec`, `M=A` | relative kernel A; 2 = 2·1; absolute kernel `Vec` | Check true | none |
| 4.1 dual sequence, Prop 2.12, Thm 4.1 | M, N semisimple; non-semisimple | (i) tensor category, (ii) `C*_N ⊆ Ker(ι*)`, (iii) `F*` injective, (iv) `ι*` surjective; Remark 2.13(2) by-hand dual | agrees with source | none |
| 5.1 Thm 0.1 and Lean | `Vec_{ℤ/3}`; N = 1; N = 15 | FPdim 3, `≃ Rep(ℤ/3)`; N=1: `Vec = FDRep k 1`; 15: odd ⇒ integral excludes `FPdim(X)²=3` | statement agrees | none |
| 5.1 route inputs | [ENO] Prop 8.24; [N] Thm 1.2; TannakianCategories §4.4 | integer FPdim ⇒ pseudo-unitary; odd square-free quasitriangular ⇒ `kG`, no semisimplicity assumed; Tannakian ⇔ dimensions in ℕ, char 0 | agrees; divisibility input: R01 | R01 |
| Lean headlines, one-tactic probe | `rfl`, `simp`, `infer_instance`, `simp_all` on the three `sorry` | none closes | not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FiniteTensorAndExactModuleCategories §§0.1–0.3, 0.5 | yes, main | yes | |
| 1.1 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes | |
| 1.1 | TensorGroupActionsAndEquivariantization §1.1 | yes, main | yes | |
| 1.3 | NonsymmetricTannakaReconstruction Layer 0 | yes, main | yes | |
| 1.3 | HopfologicalAlgebra §§1.1–2.1 | yes, main | yes for finite modules; the rest is local in 1.3 | |
| 2.0 | FiniteTensorAndExactModuleCategories §0.3 | yes, main | yes | |
| 2.0 | NonsymmetricTannakaReconstruction Layer 0 | yes, main | yes | |
| 2.1 | TensorMoritaAndCentres §3.1 | yes, main | yes | |
| 2.2 | TensorMoritaAndCentres §3.1 | yes, main | yes | |
| 2.2 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes, main | yes (fusion) | |
| 2.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes, main | yes | |
| 2.3 | FusionArithmeticAndLifting §0.3 | yes, open pull request adding the roadmap | yes (weak integrality, square-class component) | |
| 2.3 | TensorGroupActionsAndEquivariantization §1.1 | yes, main | yes | |
| 3.1 | TensorMoritaAndCentres §3.1 | yes, main | yes | |
| 3.1 | TensorGroupActionsAndEquivariantization §2.1 | yes, main | yes | |
| 3.1 | FiniteTensorAndExactModuleCategories §0.3 | yes, main | yes | |
| 4.1 | FiniteTensorAndExactModuleCategories §§0.4–0.5, 2.1–2.2 | yes, main | yes | |
| 4.1 | TensorMoritaAndCentres §§2.1–2.4 | §§2.1–2.2 main; §§2.3–2.4 in the open revision the description names | yes, for the semisimple case 4.1 uses them in | |
| 5.1 | PivotalSpherical §6.3 | yes, main | yes | |
| 5.1 | BraidedFusionAndModularData §§0.1–0.2, 1.2, 4.2 | §4.2 in the open revision the description names | yes (weakly integral ⇒ pseudo-unitary over ℂ) | |
| 5.1 | TensorGroupActionsAndEquivariantization §3.2 | yes, main | yes | |
| 5.1 | FusionArithmeticAndLifting §0.3 | yes, open | yes (field of definition, embedding in ℂ, descent) | |
| 5.1 | ConcreteFusionCategories §2.1 | yes, main | yes | |
| 5.1 | TannakianCategories §4.4 | yes, main | yes (dimension criterion, characteristic zero) | |
| 5.1 | NonsymmetricTannakaReconstruction Layer 0, §§2.2–2.4, 3.2 | yes, main | yes (bialgebra, antipode, braided reconstruction) | |

Downstream use: exact sequence of tensor categories (0.2), 5 clauses: tensor categories and functors → conventions, FiniteTensorAndExactModuleCategories §§0.1–0.2; dominant → 0.1, `IsDominant`; normal → 0.1, `IsNormal`; full embedding → Mathlib; image equals kernel → 0.1, `tensorKernelObjects`.
Downstream use: dimension criterion (1.1, Proposition 3.10), 4 clauses: fusion categories and FPdim → Tau Ceti `frobeniusPerronGlobalDim`; dominance, fullness, kernel containment → as above; equality ⇔ exact → `frobeniusPerronGlobalDim_exactness_criterion`; consumed by WeaklyGroupTheoreticalCompositionSeries.
Downstream use: Theorem 0.1 (5.1), 4 clauses: braided fusion category → Mathlib, Tau Ceti; odd square-free FPdim → `frobeniusPerronGlobalDim`; `Rep_k(Γ)` → Mathlib `FDRep`; tensor equivalence → Mathlib; stated as `braided_oddSquarefree_equiv_fdRep`.

- Source locators checked against the text this round: the changed ones, 4 in [BN1] (Propositions 2.9, 3.6, Corollary 4.16, Theorem 0.1), 3 in [BN2] (Theorem 6.2 and its proof), 5 in [EG] (§2.10, sequence (8), Proposition 2.12, Remark 2.13(2), Remark 3.2), [ENO] Proposition 8.24, [N] Theorem 1.2, [BLV] §§2.6–2.7; one beside the text (C01). The others were checked at the previous head and their sentences are unchanged.
- Library declarations opened at the pin: `TauCeti.IsFiniteSemisimpleCategory` (`TauCeti/CategoryTheory/Semisimple/Basic.lean`), `TauCeti.frobeniusPerronGlobalDim` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`).
- Cross-roadmap citations resolved: 25 (table above); all exist and state what is used.
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; four UNRESOLVED lines (README lines 288, 375, 423, 425), for `FusionArithmeticAndLifting §0.3` (twice), `TensorMoritaAndCentres §2.4` and `BraidedFusionAndModularData §4.2`, set aside below.
- Elaboration of `Suggested.lean`: `sorry` in the three headline theorems the only warnings. Elaborated signatures compared with the README: every section binder is present in the three theorems; the binders listed as dropped differ only in universe names.
- Duplication: no other roadmap, on main or open, states normal tensor functors, tensor kernels or exact sequences of tensor categories; normal Hopf subalgebras and faithful (co)flatness are stated nowhere else.
- No change outside the roadmap folder; the description matches the head.

Overlap check: read WeaklyGroupTheoreticalCompositionSeries (open; consumes §§0.1–0.2, 1.1, 1.3 here and introduces no second normality predicate), FusionArithmeticAndLifting and BraidedFusionWittAndCores (open), ConcreteFusionCategories, TensorFibreFunctorsAndReconstruction and FusionExtensionsAndBrauerPicard (main); shared: weak integrality ⇒ pseudo-unitarity, owner BraidedFusionAndModularData §4.2, now cited; Deligne's criterion, owner TannakianCategories §4.4, now cited.

Source independence: 9 passages compared with 6 sources, none shared beyond what the definitions force; largest share [BN1], about 30 of 55 locators; contents compared with [BN1]: independent (Layer 0 draws on §2.1, Layer 1 on §§2.2, 3.2, 4.2–4.3, 5.4–5.5, Layer 2 on §§1.5–1.8, 4.1, 5.2 and [BN2], Layer 3 on §5.1, Layer 5 on §6).

Research link: The targets are the main results of Bruguières–Natale (2011, 2014) and Etingof–Gelaki (2017); normal functors and kernels are the language of the Jordan–Hölder theory for fusion categories that the open roadmap WeaklyGroupTheoreticalCompositionSeries consumes. Rests on the README's sources and that roadmap's supplier list.

Scope: mainstream mathematics — headline targets are stated in Bruguières–Natale, Int. Math. Res. Not. 2011, and J. Math. Soc. Japan 66 (2014) 257–287, Etingof–Gelaki, Adv. Math. 308 (2017) 1187–1208, and Natale, Int. Math. Res. Not. 2006; the first three venues were verified from Crossref records in an earlier review, Natale's is as the README and [BN1]'s bibliography give it. None of the cited authors is the pull request's author.

## Not verifiable

- The journal versions of [BN1], [BN2], [EG], [N] and [BLV]: locators were checked in the arXiv versions the README says it cites.
- `TensorMoritaAndCentres` §§2.3–2.4, `BraidedFusionAndModularData` §4.2 and `FusionArithmeticAndLifting` §0.3 were read at the heads of their open pull requests; main does not have them.

Automatic checks set aside as false positives: the section check reports four citations as unresolved; each is a section of one of the three roadmaps whose open pull requests the description declares as dependencies, and each exists at that head and states what is used, so the lines record the merge order and no defect of the text.

## Source issues

- none

## For the human reviewers

- Four *Needs* citations (README lines 288, 375, 423, 425) resolve only at the heads of open pull requests #6418 and #6631, which the description names; this folder cannot merge before them.
