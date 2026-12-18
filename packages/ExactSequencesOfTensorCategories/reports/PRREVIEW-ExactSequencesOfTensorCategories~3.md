# Review of ExactSequencesOfTensorCategories (pull request #6942 at c07e8d3)
**Verdict:** needs changes

**Summary.** Changes are needed: six findings, all P2. The mathematics first: the relative-exactness statements of 4.1 are written with a kernel and a normality that the README defines only in the absolute sense, under which Theorem 3.4 as stated fails; Hopf monads, group-scheme actions and the Hopf-algebra exactness notions that Layers 1–2 are stated in have no owner; 5.1 credits a supplier with modularization it does not state; and `Suggested.lean` states no headline theorem although the Frobenius–Perron exactness criterion is statable at the pins. Every sampled source locator checked out against the texts. There are also six small corrections and four format notes, and one fact for the human reviewers.

## R01 (P2) — `Suggested.lean` states no headline theorem, although the dimension criterion of 1.1 is statable at the pins

The file is the roadmap's acceptance test, and at this head it tests nothing: none of its fifteen declarations carries `sorry`, each being a definition, an unfolding or a one-line consequence of a library lemma. Its module docstring says that the pinned libraries lack a dominance predicate and the carriers for the classification theorems, but the criterion of 1.1 (Bruguières–Natale Proposition 3.10) needs none of them: the pinned Tau Ceti has `TauCeti.frobeniusPerronGlobalDim` in `TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean` with the fusion hypotheses as instance binders, the file already has `IsNormal` and `tensorKernelObjects`, and dominance is a one-line predicate. The following elaborates against the file's own definitions (`sorry` the only warning), for `A`, `B`, `E` carrying the instance block of `frobeniusPerronGlobalDim`:

    def IsDominant (F : C ⥤ D) : Prop := ∀ Y : D, ∃ (X : C) (f : Y ⟶ F.obj X), Mono f

    theorem fpdim_criterion (i : A ⥤ B) [i.Monoidal] [i.Linear k] [i.Full] [i.Faithful]
        (F : B ⥤ E) [F.Monoidal] [F.Linear k] [F.PreservesMonomorphisms]
        (hF : IsDominant F) (hi : ∀ X : A, tensorKernelObjects F (i.obj X)) :
        frobeniusPerronGlobalDim k A * frobeniusPerronGlobalDim k E ≤ frobeniusPerronGlobalDim k B ∧
        (frobeniusPerronGlobalDim k B = frobeniusPerronGlobalDim k A * frobeniusPerronGlobalDim k E ↔
          IsNormal F ∧ ∀ X : B, tensorKernelObjects F X → ∃ Y : A, Nonempty (i.obj Y ≅ X)) := sorry

(with exactness of `i` and `F` added as the README states it; the probe needed an explicit `[HasFiniteBiproducts E]` beside `[Abelian E]`). State this headline, and Corollary 4.16 if you want a second; then let the docstring name each remaining headline (Theorem 4.8, the centrality and small-index theorems, Theorem 0.1, the Etingof–Gelaki theorems) with the carrier it lacks.

## R02 (P2) — In 4.1, "A = Ker(F) plus normality" is false for the kernel and normality the README defines

Section 4.1 states Etingof–Gelaki Theorem 3.4 using "Ker(F)" and "normality" without defining them, so a reader takes them from 0.1: objects whose image is a sum of tensor units, and a largest trivial subobject. Etingof–Gelaki mean something else (their Definition 3.1): the kernel is the objects `X` with `F(X)` in `End(M) ⊆ C ⊠ End(M)`, and normality asks for the largest subobject of `F(X)` contained in `End(M)`. The two differ. Take `C = Vec`, `A = B = Rep(ℤ/2)` in characteristic not 2, `M = A`, and `F : B → End(M)`, `a ↦ a ⊗ −`. Then `FPdim(B) = 2 = FPdim(A)·FPdim(C)`, and in the source's sense `Ker(F) = A`; but `sign ⊗ −` is not a sum of copies of the identity functor, so the kernel of 0.1 is `Vec ≠ A` and the stated equivalence fails.

Add the definition to 4.1: the standing data (a tensor subcategory `A ⊆ B`, an indecomposable exact `A`-module category `M`, an exact monoidal `F : B → C ⊠ End(M)` sending `A` into `End(M)`), the kernel and normality relative to `End(M)`, with the locator Definition 3.1, and a sentence that at `M = Vec` they reduce to those of 0.1. The example above would serve as a Check.

## R03 (P2) — Hopf monads, tensor actions of finite group schemes, and the Hopf-algebra exactness notions of 1.3 have no owner

Three sections are stated in notions that nothing provides, so an implementer cannot write them. (i) Sections 2.1 and 2.2 classify extensions by "normal faithful k-linear right-exact Hopf monads" and speak of their induced Hopf algebra, semisimplicity, cocommutativity and the Hopf monad of a tensor functor; the README defines none of these and cites no supplier, no roadmap on main states Hopf monads, and neither pinned library has them (no bimonad or Hopf monad in Mathlib or Tau Ceti at the pins). (ii) Section 2.2 states Theorem 3.5 for "an equivariantization under a finite group-scheme action"; `TensorGroupActionsAndEquivariantization` §§1.1 and 2.1–2.2, the only cited supplier, treats actions of finite groups. (iii) Section 1.3 states the comodule sequence `comod-K → comod-H → comod-H′` for arbitrary Hopf algebras with bijective antipode, using normal Hopf subalgebras and ideals, faithful flatness and coflatness, and categorical kernels and cokernels of Hopf maps; its *Needs* line cites `HopfologicalAlgebra` §§1.1–2.1, which state integrals, the Frobenius property and the monoidal category of `H`-modules of a finite Hopf algebra, and nothing about comodule categories or these notions.

For (i), add a target at the start of Layer 2 that defines bimonads and Hopf monads on a monoidal category, the category of modules, the Hopf monad of a tensor functor with a left adjoint and its induced Hopf algebra (Bruguières–Natale, first paper, §§1.5–1.8 and 2.3, Lemma 4.4), and let 2.1 and 2.2 need it. For (ii), add the definition of a tensor action of a finite group scheme and its equivariantization (second paper, §3.3) as a target of 2.2. For (iii), state the Hopf-algebra notions in 1.3 with their locator (first paper, §2.2) and cite the owner of the comodule tensor category: `NonsymmetricTannakaReconstruction` Layer 0 has `FGComoduleCat k H` with its monoidal structure and duals.

## R04 (P2) — Section 5.1 takes modularization and the canonical spherical structure from a supplier that states neither, and three inputs of its route have no provider

5.1 says it "consumes the canonical spherical structure, transparent centre and modularization from `BraidedFusionAndModularData`", and needs its §§0.1–0.2 and 1.2. Those sections construct centralizers, the transparent centre, the central functor and the nondegeneracy criterion; the README on main contains no modularization and no canonical spherical structure. The braided quotient by a Tannakian transparent centre is `TensorGroupActionsAndEquivariantization` §3.2 (the case `E = D′`), which 2.2 cites and 5.1 does not; pseudo-unitarity is `PivotalSpherical` §6.3.

Beyond that, the route as the source runs it (Lemmas 6.2–6.4 and the last paragraph of §6.2) uses three results that no target, cited section or pinned declaration provides: that the transparent subcategory, a symmetric fusion category of odd dimension with trivial twist, is Tannakian; the classification of braided pointed fusion categories used in Lemma 6.3; and the theorem that a quasitriangular Hopf algebra of odd square-free dimension is a group algebra, which the README asks to "keep explicit" without saying as what. Cite the two suppliers above in the sentence and the *Needs* line, and for each of the three inputs either cite the section that owns it or state it as a target of 5.1 with its locator; if the last is to remain a hypothesis, say so in the statement, which is then not Theorem 0.1.

## R05 (P2) — The two citations of `FusionArithmeticAndLifting` name no section

Sections 2.3 and 5.1 need "`FusionArithmeticAndLifting` at its landed revision", so neither a reader nor the dependency tools can tell which statement is used, or check that it is there. The proof of Theorem 6.2 uses that a weakly integral fusion category that is not integral has a faithful `ℤ/2`-grading, hence even dimension; Lemma 6.3 uses that the squared dimension of a simple object of a modular category divides the dimension of the category. In that roadmap's README (it is still an open pull request, adding the roadmap) §0.3 speaks of the square-class neutral component and integrality, and of divisibility. Replace both citations by the sections that state these two facts (`FusionArithmeticAndLifting §0.3`, if that is where they are), and drop "at its landed revision".

## R06 (P2) — Sections 2.1 and 3.1 need each other, and 2.2 and 4.1 use sections their *Needs* lines omit

The third paragraph of 2.1 states Proposition 5.7 and Corollary 5.8 in terms of the induced central algebra `(A, σ)`, the monoidal category `mod_C(A, σ)` and the free-module functor; these are constructed in 3.1 (Proposition 5.1), which 2.1 does not list. Section 3.1 in turn lists §2.1, of which Proposition 5.1 and Corollary 5.6 use nothing. As written the build order is circular. Remove §2.1 from the *Needs* of 3.1 and add §3.1 to those of 2.1 (or move the central-algebra paragraph of 2.1 after 3.1).

Two more lines are short in the same way. Section 2.2 uses the Hopf monad and the induced central algebra of an exact sequence and the centre `Z(C)`, but needs only §0.2 and two suppliers: add §§2.1 and 3.1 and `TensorMoritaAndCentres §3.1`. Section 4.1 uses `C ⊠ End(M)` and Frobenius–Perron dimensions of finite tensor categories, and Theorem 4.1 uses the dual of a tensor functor: add `FiniteTensorAndExactModuleCategories §§0.4–0.5` and say which section supplies the dual sequence.

## C01 — Dominance already has an owner on main, and the duality exchange is used by 4.1, not by 0.2

The boundary section, the last paragraphs of 0.1 and the module docstring say that dominance comes from §§2.3–2.4 of an open revision of `TensorMoritaAndCentres`, and that the pins have "no landed general dominance predicate". On main, `FiniteTensorAndExactModuleCategories` §0.5 already defines a surjective tensor functor by the subquotient condition on every object, which is the notion meant; 0.1 lists §§0.1–0.3 and 0.2 lists only §0.1. Cite §0.5 in 0.1 and say there that the monomorphism form of Bruguières–Natale Lemma 2.1 is compared with it. The sentence "The exact-sequence package in §0.2 additionally consumes `TensorMoritaAndCentres` §§2.3–2.4" does not hold for Definition 2.7, which uses no duality of tensor functors; the section that does is 4.1 (Theorem 4.1). Move the citation to the *Needs* of 4.1; it holds once that revision is on main, as the description says.

## C02 — The locators do not say which Bruguières–Natale paper, or which numbering

"Bruguières–Natale Definition 2.4" in 0.1 is in the first paper and "Bruguières–Natale Theorem 2.4" in 2.2 in the second; Proposition 4.2 and Theorems 6.1–6.2 of 2.2–2.3 are the second paper's, while Lemmas 6.1–6.4 of 5.1 are the first's. Say which paper at each locator. The first paper's numbers are those of arXiv:1006.0569v1; the second paper cites it as [3, Proposition 3.15], [3, Proposition 4.13] and [3, Propositions 5.29–5.30] for what v1 numbers 2.15, 3.13 and 4.29–4.30, so the journal version appears to number the sections one higher. Say in the References that the numbering is that of the arXiv version.

## C03 — The sentence on elaboration in 0.1 is out of date

"Its elaboration remains an upstream-CI obligation because the exact Mathlib cache is unavailable on this OD" describes an earlier state: `Suggested.lean` elaborates at this head with no error and no warning. Delete the sentence.

## C04 — The fifteen declarations ask an implementer for nothing, and one carries a hypothesis it does not need

`isLargestTrivialSubobject_iff`, `isNormal_iff` and `tensorKernelObjects_iff` hold by `Iff.rfl`; the remaining theorems are closed in the file by one library lemma each. If they are kept as sanity checks of the definitions, say so in their docstrings; as targets they are padding beside the headline of R01. In `tensorKernelObjects_tensorUnit` the hypothesis `[PreservesFiniteProducts F]` (and the zero morphisms and biproducts on the source) is not needed: `(TauCeti.isSumOfUnits_tensorUnit D).of_iso (Functor.Monoidal.εIso F)` proves it for every strong monoidal `F`. The matching sentence of 0.1 ("whenever the strong monoidal functor preserves finite products") can drop the condition.

## C05 — "Perfect" is used in 2.2 without a definition

"Thus perfect central exact sequences give group-scheme equivariantizations" uses the second paper's term (§2.3: the quotient functor has an exact adjoint) which the README never introduces. Define it where it is used.

## C06 — The finite-group example of 1.1 has no statement and no locator

1.1 asks to "prove only the additional exact-sequence interpretation of the supplied functors" without saying what is proved. The statement is Corollary 4.22 of the first paper: an action of a finite group `G` on a tensor category `C` by tensor autoequivalences gives an exact sequence `Rep G → C^G → C`, of fusion categories when `k` is algebraically closed, `C` is fusion and the characteristic does not divide `|G|`. State it with that locator.

## N01 — Process text in the README and the docstring

The source-verification block with its receipts and line counts, the pull-request numbers (three places, one of them standing for a roadmap that should be named, `HopfBiGaloisFoldings`), "Rebase on … before publishing", "live", "already-landed", "now expresses", "the fixed Appendix C witness", "the definition corpus", "source gates", the authorship paragraph with an e-mail address, and the two "follow-up lead" references that no section cites: none of this is for a reader of the roadmap. The description of the pull request is the place for it.

## N02 — A Conventions section would settle what "tensor category" and "tensor functor" mean

The first paper's tensor categories need not be finite and its tensor functors are exact and `k`-linear, hence faithful; the suppliers work with finite tensor categories. One paragraph fixing this, and which statements assume finiteness or a fusion category, would remove the question from every section. A section listing what is taken from each supplier would do the same for the citations.

## N03 — The Etingof–Gelaki paper is published

It is cited as a preprint only; it appeared in Advances in Mathematics 308 (2017), 1187–1208.

## N04 — Two Checks that would pin the definitions

For normality: restriction `Rep(S₃) → Rep(C₃)` is normal, and `Rep(S₃) → Rep(C₂)` is not (for the permutation representation on three points the largest trivial subobject of the restriction has dimension 2, and no subrepresentation, of dimensions 0, 1, 2, 3, restricts to it). For the dimension criterion: `Rep(C₂) → Rep(S₃) → Rep(C₃)` has `6 = 2·3`, while for restriction to `C₂` the kernel is `Vec` and `6 > 1·2`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 normality (Def 2.4) and `IsNormal` | `Rep(S₃)→Rep(C₃)`, `Rep(S₃)→Rep(C₂)`, identity, fibre functor | C₃: `V₂↦ω⊕ω²`, largest trivial 0 = F(0); C₂: perm. rep, trivial part dim 2, subreps dims 0,1,2,3, none maps to it | definition separates normal from non-normal; Lean matches README | N04 |
| 0.1 tensor kernel, `tensorKernelObjects` | unit object; iso-invariance | `F(𝟙) ≅ 𝟙` by `εIso`, no product preservation used (probe elaborates) | true; hypothesis superfluous | C04 |
| 0.1 dominance (Def 2.2, Lemma 2.1) | supplier on main | FiniteTensorAndExactModuleCategories §0.5: surjective = every object a subquotient of some `F(X)` | owner exists on main | C01 |
| 0.2 exact sequence (Def 2.7), Prop 2.8 | `G` trivial; `Rep(C₂)→Rep(S₃)→Rep(C₃)` | source: F dominant normal, f full embedding, image = Ker F; 2.8(1),(2) as README | agrees | none |
| 1.1 Def 3.2, Prop 3.10 | S₃ with C₃ (normal), C₂ (not) | 6 = 2·3 exact; kernel Vec, 6 > 1·2, not normal | agrees; source misprint `i(C)` corrected in README | N04 |
| 1.1 Cor 4.16, Def 4.19 | `Rep(ℤ/p)` in char p | kernel of fibre functor is the whole category, not fusion: hypothesis not met | consistent | none |
| 1.1 finite-group example | Cor 4.22 | `Rep G → C^G → C`; fusion if k alg. closed, char ∤ |G| | true, unstated | C06 |
| 1.2 Defs 5.16, 5.18 | `Rep G` | normal subcategory ≃ Ker of normal dominant functor; simple: not Vec, one end Vec | agrees | none |
| 1.3 §2.2, Prop 2.9, Lemma 2.10 | `K = k` | (a)(b)(c) ⇔ (a′)(b′)(c′); comodule sequence covariant, module sequence reversed, H finite-dim. | agrees with source; carriers unowned | R03 |
| 2.1 Thm 4.8, Cor 4.14, Defs 4.3, 4.20, 5.2, 5.13 | — | C′ finite; T normal faithful k-linear right exact, K: C′ ≃ comod-H; Cor 4.14 alg. closed, T semisimple | agrees; Hopf monads unowned | R03 |
| 2.1 Prop 5.7, Cor 5.8 | — | exact F with exact right adjoint: normal ⇔ A self-trivializing, Ker F = ⟨A⟩; 5.8 faithful right adjoint | agrees; uses 3.1 | R06 |
| 2.2 second paper Thms 2.4, 3.5, 3.6, Prop 4.2 | — | 2.4 (i)⇔(ii), lifting essentially unique; 3.5 exact and cocommutative, G = Spec H; 4.2 alg. closed char 0, fusion | agrees; group-scheme actions unowned, "perfect" undefined | R03, C05 |
| 2.3 second paper Thms 6.1, 6.2 | index 2; smallest prime p | char 0; 6.2 needs FPdim C ∈ ℕ and index = least prime divisor | agrees; supplier section unnamed | R05 |
| 3.1 Prop 5.1, Cor 5.6 | — | R faithful exact ⇒ D ≃ mod_C(A,σ), K∘F ≅ F_A; 5.6 alg. closed, A semisimple, Hom(𝟙,A)=k | agrees; does not use 2.1 | R06 |
| 4.1 EG Thms 3.4, 3.6, 3.8, 4.1, Cor 3.7 | `C=Vec`, `A=B=Rep(ℤ/2)`, `M=A` | FPdim 2 = 2·1; relative kernel A; kernel of 0.1 is Vec | theorems as in source; false under README's own definitions | R02 |
| 5.1 Thm 0.1, Lemmas 6.1–6.4 | — | route: T Tannakian, T→C→C̃, Prop 3.10 gives FPdim C̃ = N/FPdim T, Lemma 6.3 pointed, then quasitriangular theorem | statement agrees; suppliers misattributed, inputs unowned | R04, R05 |
| headline in Lean | probe of Prop 3.10 at the pins | elaborates with `frobeniusPerronGlobalDim`, `IsNormal`, `tensorKernelObjects`, one-line dominance; needed `[HasFiniteBiproducts E]` | statable, absent | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FiniteTensorAndExactModuleCategories §§0.1–0.3 | yes, main | yes (finite categories, tensor and duality, adjoints) | dominance is §0.5: C01 |
| 1.1 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes (FPdim, surjective functors) | |
| 1.1 | TensorGroupActionsAndEquivariantization §1.1 | yes, main | yes (`C^G`, forgetful functor, `Rep_k(G) → C^G`) | |
| 1.3 | HopfologicalAlgebra §§1.1–2.1 | yes, main | partly: `H`-modules of finite Hopf algebras only | R03 |
| 2.1 | TensorMoritaAndCentres §3.1 | yes, main | yes for the centre and commutative algebras in it; the general induced algebra is 3.1 here | R06 |
| 2.2 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes, main | yes (centralizers, transparent centre, nondegeneracy) | |
| 2.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes, main | yes (regular algebra, de-equivariantization, braided quotient) | finite groups only: R03 |
| 2.3 | FusionArithmeticAndLifting (no section) | roadmap in an open pull request | cannot be checked | R05 |
| 2.3 | TensorGroupActionsAndEquivariantization §1.1 | yes, main | yes | |
| 3.1 | TensorMoritaAndCentres §3.1 | yes, main | yes (centre) | |
| 3.1 | TensorGroupActionsAndEquivariantization §2.1 | yes, main | yes (free modules over the regular central algebra) | |
| 3.1 | FiniteTensorAndExactModuleCategories §0.3 | yes, main | yes (adjoints of exact functors) | |
| 4.1 | FiniteTensorAndExactModuleCategories §§2.1–2.2 | yes, main | yes (exact module categories and functors) | §§0.4–0.5 missing: R06 |
| 4.1 | TensorMoritaAndCentres §§2.1–2.2 | yes, main | yes (relative products, duals, Morita witnesses) | dual functor only in an open revision: C01 |
| 5.1 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes, main | no: no modularization, no canonical spherical structure | R04 |
| 5.1 | FusionArithmeticAndLifting (no section) | roadmap in an open pull request | cannot be checked | R05 |

Downstream use: exact sequence of tensor categories (0.2, Definition 2.7), 5 clauses: tensor categories and tensor functors → FiniteTensorAndExactModuleCategories §§0.1–0.2 and Mathlib; dominant → FiniteTensorAndExactModuleCategories §0.5 (C01); normal → 0.1, `IsNormal`; full embedding → Mathlib; essential image equals the kernel → 0.1, `tensorKernelObjects`.
Downstream use: dimension criterion (1.1, Proposition 3.10), 4 clauses: fusion categories and FPdim → Tau Ceti `frobeniusPerronGlobalDim`; dominant, full, kernel containment → as above; exactness → 0.2; statement written in Lean in R01.
Downstream use: finite-kernel classification (2.1, Theorem 4.8), 4 clauses: extension → 0.2; finite `C′` → FiniteTensorAndExactModuleCategories §0.1; normal faithful right-exact Hopf monad with induced Hopf algebra → no provider (R03); `comod-H` → NonsymmetricTannakaReconstruction Layer 0, uncited (R03).

- Source locators checked against the text: 28 in the first Bruguières–Natale paper, 6 in the second, 5 in Etingof–Gelaki; all found at the stated numbers in the arXiv versions.
- Library declarations opened at the pin: `TauCeti.IsSumOfUnits`, `isSumOfUnits_tensorUnit`, `Functor.map_isSumOfUnits`, `Equivalence.isSumOfUnits_obj_iff` (`TauCeti/CategoryTheory/Monoidal/SumOfUnits.lean`); `frobeniusPerronDim`, `frobeniusPerronGlobalDim` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`); `TauCeti.SubquotientPresentation`. No Hopf monad or bimonad in either library.
- Cross-roadmap citations resolved: 16 (table above); 13 on main hold, 1 misattributed, 2 without a section.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: no error, no warning (no `sorry` in the file). The elaborated signatures were compared with the README; the listed "dropped binders" are binders the types do not mention, and nothing is lost.
- Duplication: no other roadmap, on main or open, states normal tensor functors, tensor kernels or exact sequences of tensor categories; the pinned libraries have none of the fifteen declarations.
- Pull request text read against the head: no sentence contradicted.

Overlap check: read WeaklyGroupTheoreticalCompositionSeries (open; it consumes this roadmap's normal functors and kernels), FusionArithmeticAndLifting (open), TensorGroupActionsAndEquivariantization and FusionExtensionsAndBrauerPicard (main); nothing shared.

Source independence: 9 passages compared with 3 sources, none shared beyond what the definitions force (the normality clause, the list of conditions of a strictly exact sequence); largest share the first Bruguières–Natale paper, 28 of 40 locators; contents compared with it: independent (Layer 1 draws on its §§2.2, 3.2, 4.2–4.3 and 5.4–5.5, Layer 2 on §§4.1 and 5.2, Layer 3 on §5.1).

Research link: The targets are the main results of Bruguières–Natale (2011, 2014) and Etingof–Gelaki (2017); they are the language of Natale's Jordan–Hölder theory for fusion categories, which the open roadmap WeaklyGroupTheoreticalCompositionSeries consumes. Rests on the README's sources and that roadmap's supplier list.

Scope: mainstream mathematics — headline targets are stated in Bruguières–Natale, Int. Math. Res. Not. 2011, and J. Math. Soc. Japan 66 (2014) 257–287, and Etingof–Gelaki, Adv. Math. 308 (2017) 1187–1208; venues verified from Crossref records of the three DOIs. None of the cited authors is the pull request's author.

## Not verifiable

- The journal versions of the two Bruguières–Natale papers (paywalled or not served): locators were checked in arXiv:1006.0569v1 and arXiv:1112.3135v1, the only arXiv versions; whether the second paper's journal numbering agrees with its arXiv version was not checked.
- The journal version of Etingof–Gelaki: checked in arXiv:1504.01300v1, the version the README cites.
- The two "follow-up" references (Shibata–Shimizu; Perez-Lona et al., Appendix C) were not opened; no target rests on them.

## Source issues

- **Misprint** in Bruguières–Natale, arXiv:1006.0569v1 at Proposition 3.10, p. 16: the source says the hypothesis is that the image of C under i lies in the kernel of F; it should be the image of C′; affects nothing.
- **Misprint** in Bruguières–Natale, arXiv:1006.0569v1 at Corollary 4.14, p. 22: the source says the exact sequence ends in the module category over C″ and in C″; it should be the module category of T over C and C; affects nothing.
- **Misprint** in Bruguières–Natale, arXiv:1006.0569v1 at the proof of Proposition 5.17, p. 35: the source says the result follows from Corollary 5.6 and Proposition 5.17; it should be Corollary 5.6 and Proposition 5.7; affects nothing.
- **Misprint** in Bruguières–Natale, arXiv:1006.0569v1 at the proof of Lemma 6.4, p. 38: the source says Proposition 6.3 gives the fibre functor on the modular quotient; it should be Lemma 6.3; affects nothing.
- **Misprint** in Bruguières–Natale, arXiv:1112.3135v1 at §2.3, p. 7: the source says the quotient category C″ is equivalent to comodules over the induced Hopf algebra; it should be the kernel category C′; affects nothing.

## For the human reviewers

- The README (opening paragraphs) says the roadmap was written with AI assistance and that "no independent expert review is claimed"; it also prints the contributor's e-mail address. Whether either belongs in a roadmap file is yours to decide.
