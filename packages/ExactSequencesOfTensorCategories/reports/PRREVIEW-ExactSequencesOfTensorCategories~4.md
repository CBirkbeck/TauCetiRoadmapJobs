# Review of ExactSequencesOfTensorCategories (pull request #6942 at 35209dc)
**Verdict:** needs changes

**Summary.** Changes are needed: five findings, all P2. The six findings of the previous review are repaired, one of them only in part. The mathematics first: the definition of a normal fusion subcategory in 1.2 admits subcategories that are not kernels; Proposition 4.2 of the second Bruguières–Natale paper is stated in 2.2 without its fusion hypothesis; the dual sequence of 4.1 is taken from a supplier section whose hypotheses do not cover it; the route of 5.1 uses Deligne's criterion and Hopf reconstruction from sections it does not cite and proves pseudo-unitarity a second time; and `Suggested.lean` omits Theorem 0.1 and Corollary 4.16, both statable at the pins. There are also six small corrections and two format notes; nothing is left for a human to decide.

## R01 (P2) — The definition of a normal fusion subcategory in 1.2 admits subcategories that are not kernels

Section 1.2 defines "a normal full fusion subcategory as one tensor equivalent to the kernel of a normal dominant tensor functor". Abstract tensor equivalence is the wrong relation, and the sentence does not even ask that the functor start at the ambient category. Take `C = Vec_G` for `G` the dihedral group of order 8, with centre `Z ≅ C₂` and a reflection subgroup `H ≅ C₂`. The functor `Vec_G → Vec_{G/Z}` is normal and dominant with kernel `Vec_Z` (the comodule sequence of [BN1] Proposition 2.9 for `kZ → kG → k(G/Z)`), and `Vec_H ≃ Vec_Z` as tensor categories, so `Vec_H` is normal by the sentence as written. It is not normal in the source's sense: by [BN1] Proposition 3.6 every exact sequence with middle category `Vec_G` gives an exact sequence of Picard groups, so a kernel is `Vec_N` with `N` a normal subgroup, and `H` is not normal. That the source means the subcategory itself is visible in [BN1] Proposition 5.17, whose algebra lies in `C′` and whose exact sequence is `C′ → C → mod_C(A,σ)` with the inclusion.

Write: a full fusion subcategory `C′ ⊆ C` is normal when there is a normal dominant tensor functor `F : C → C″` of fusion categories whose kernel is `C′` (the replete closure of `C′` equals `Ker(F)`). The dihedral example would serve as a Check.

## R02 (P2) — Proposition 4.2 of [BN2] is stated in 2.2 without the hypothesis that the categories are fusion

The fourth paragraph of 2.2 (line 236) reads "for a central exact sequence `C′→C→C″`, put `A=ĩ(C′)⊆Z(C)`", in a section that opens "For an exact sequence of finite tensor categories". The source's Proposition 4.2 is for a central exact sequence of fusion categories over an algebraically closed field of characteristic zero, and its conclusion is a braided exact sequence of fusion categories; in characteristic zero there are non-semisimple finite tensor categories, for which the source proves nothing and the centralizer supplier (`BraidedFusionAndModularData` §0.1, fusion subcategories of a braided fusion category) states nothing. The earlier head had the hypothesis. Restore it: "for a central exact sequence of fusion categories".

## R03 (P2) — The dual sequence of 4.1 is not an instance of the tensor-functor duality of `TensorMoritaAndCentres` §§2.3–2.4

Section 4.1 constructs the dual sequence "using tensor-functor duality from TensorMoritaAndCentres §§2.3–2.4", and the conventions say those sections "supply the tensor-functor duality exchange used in §4.1". In the revision of that roadmap which defines them, §2.3 takes a tensor functor `F : C → D` of finite multitensor categories and a `D`-module category that is faithful and exact over `D` and, by restriction, over `C`; §2.4 keeps those exact pairs. The two functors dualized here do not satisfy this in general. The target `C ⊠ End(M)` of `F` is the category of right-exact endofunctors and is multitensor only when `M` is semisimple ([EG] §2.8, footnote 5; the README's own conventions say `End(M)` is not treated as a tensor category). For `ι : A → B` the module category `N ⊠ M` is in general not exact over `A`, and the source defines the dual there by hand as the right-exact `A`-linear endofunctors, `A*_M ⊠ End(N)` ([EG] Remark 2.13(2)). So outside the case of semisimple `M` and `N` the construction and the properties the proof of Theorem 4.1 uses have no provider.

State them in 4.1 as targets with their locator: the dual sequence (8) of [EG] §2.10 with the duals as defined there, and Proposition 2.12 (the dual of `B` is a tensor category, `C*_N ⊆ Ker(ι*)`, `F*` is fully faithful, `ι*` is surjective). Keep the citation of `TensorMoritaAndCentres` §§2.3–2.4 for the case where its hypotheses hold, and say so.

## R04 (P2) — Three inputs of the route of 5.1 are owned by sections its *Needs* line does not cite, and one of them is proved a second time

(i) 5.1 owns the target that the odd-dimensional symmetric transparent subcategory with trivial twist is Tannakian, with locator [BN1] Lemmas 6.1–6.2 and the proof of Lemma 6.4. Those lemmas give integrality and triviality of the twist; the step to "Tannakian" in the source is Bruguières' modularization criterion and the Andruskiewitsch–Etingof–Gelaki integrality theorem, both resting on Deligne's theorem. No section listed provides it. On main, `TannakianCategories` §4.4 states Deligne's theorem and the criterion that a tensor category in characteristic zero is Tannakian exactly when every dimension is a nonnegative integer. Cite it in the sentence and in *Needs*.

(ii) The last step, "construct the fibre functor on `C`, reconstruct the quasitriangular Hopf algebra", needs only `NonsymmetricTannakaReconstruction` Layer 0, which is the comodule category as a target. The reconstruction of a Hopf algebra from a fibre functor is its §§2.2–2.4 and the coquasitriangular structure from a braiding its §3.2. Cite those.

(iii) 5.1 says "explicitly prove that weak integrality implies pseudo-unitarity … This is an additional local input". The revision of `BraidedFusionAndModularData` in the pull request this one already depends on states exactly that in its §4.2 ("Over ℂ prove that a weakly integral fusion category is pseudo-unitary", with the canonical spherical structure from `PivotalSpherical` §6.3), and `FusionArithmeticAndLifting` §0.3, which 5.1 cites, sends its reader there. Two roadmaps would own one theorem. Cite `BraidedFusionAndModularData` §4.2 instead of proving it here; if you prefer not to depend on that revision's numbering, say in one clause why the statement is kept here.

## R05 (P2) — Theorem 0.1 and Corollary 4.16 are statable at the pins and absent from `Suggested.lean`

The module docstring lists [BN1] Theorem 0.1 and Corollary 4.16 under "Remaining headline carrier work" and ends "no claim is made that the pinned libraries cannot state them". The carriers it names for them (modularization, the reconstructed fibre functor, "finite-category representation of the middle category") are carriers of the proofs, not of the statements. Both statements elaborate against the file's own definitions with `sorry` the only warning, in the instance context of `frobeniusPerronGlobalDim_exactness_criterion` (with `M` rigid abelian `k`-linear monoidal, finite-dimensional Hom spaces, simple unit, not assumed semisimple):

    theorem thm01 [CharZero k] [BraidedCategory B] (N : ℕ) (hodd : Odd N) (hsq : Squarefree N)
        (hN : TauCeti.frobeniusPerronGlobalDim k B = N) :
        ∃ (Γ : Type) (_ : Group Γ) (_ : Finite Γ) (e : B ≌ FDRep k Γ),
          Nonempty e.functor.Monoidal := sorry

    theorem cor416 [∀ X : M, IsArtinianObject X] [∀ X : M, IsNoetherianObject X]
        (i : A ⥤ M) [i.Monoidal] [i.Linear k] [i.Full] [i.Faithful]
        [PreservesFiniteLimits i] [PreservesFiniteColimits i]
        (F : M ⥤ E) [F.Monoidal] [F.Linear k] [F.PreservesMonomorphisms]
        [PreservesFiniteLimits F] [PreservesFiniteColimits F]
        (hF : IsDominant F) (hN : IsNormal F)
        (hK : ∀ X : M, tensorKernelObjects F X ↔ ∃ Y : A, Nonempty (i.obj Y ≅ X)) :
        TauCeti.IsFiniteSemisimpleCategory M := sorry

Theorem 0.1 is the end theorem of the roadmap and mentions only pinned carriers. State both (adjusting the form as you see fit), and let the docstring say of each remaining headline that it is not statable and which carrier of its statement is missing, in place of the closing disclaimer.

## C01 — Sections 2.3 and 5.1 each use a fact that only the other states

The proof of [BN2] Theorem 6.2 uses, besides the evenness fact that 2.3 states, that the squared dimension of a simple object of a nondegenerate braided fusion category divides its dimension (applied to `Z(C)`); the README states that divisibility only in 5.1, "in addition to the arithmetic framework". Conversely the pointedness step of [BN1] Lemma 6.3 needs the simple dimensions to be integers, not only square roots of divisors of `N` (otherwise `FPdim(X)² = 3` is not excluded for `N = 15`), which is the evenness fact of 2.3. Neither *Needs* line lists the other section. Stating both facts in 2.3 and adding §2.3 to the *Needs* of 5.1 avoids a circular pair.

## C02 — "Even global dimension" in 2.3 should be the Frobenius–Perron dimension

The source's step is that a faithful `ℤ/2`-grading makes `FPdim(C)` even. The global dimension is an element of `k`, and the arithmetic supplier keeps the two notions apart.

## C03 — Two [EG] locators in 4.1 point beside the statement

"at `M=Vec` they reduce to those definitions ([EG] Corollary 3.7)": the reduction of the definition is the sentence after Remark 3.2 in §3.1; Corollary 3.7 is the tensor-product characterization at `M = Vec`. The dual sequence is defined in §2.10 (sequence (8)), not in §4.1, which proves Theorem 4.1 about it.

## C04 — [ENO] is cited in 5.1 and has no entry in the References

Proposition 8.24 is of Etingof–Nikshych–Ostrik, *On fusion categories*, Annals of Mathematics 162 (2005), 581–642. If R04 (iii) is applied the citation may go with the sentence.

## C05 — Four definitions of `Suggested.lean` serve no stated theorem and are not named in the README

`inclusionImageObjects`, `relativeKernelObjects`, `IsLargestInclusionImageSubobject` and `IsRelativeNormal` are used by no declaration of the file, and 4.1 does not mention them. If they stay as a record of the relative notions, say so in 4.1; a statement they make possible (for instance that for the inclusion `V ↦ V ⊗ 𝟙` of finite-dimensional vector spaces the relative kernel is `tensorKernelObjects`) would give them a purpose.

## C06 — The description does not say that the pull request adds a roadmap, and its supplier paragraph is incomplete

"Repairs the exact-sequence specification in response to the review of this PR" reads as a revision; the pull request adds the folder `TauCetiRoadmap/ExactSequencesOfTensorCategories/`, which main does not have. The paragraph on dependencies names three suppliers; the head also consumes `TensorGroupActionsAndEquivariantization`, `NonsymmetricTannakaReconstruction`, `HopfologicalAlgebra`, `BraidedFusionAndModularData`, `PivotalSpherical` and `ConcreteFusionCategories`. Say also that §§2.3–2.4 of `TensorMoritaAndCentres` exist only in the open revision of that roadmap.

## N01 — Several sentences answer a review instead of stating mathematics

"A general integrality/divisibility slogan is not this statement", "do not silently apply positivity over `k`", "No modularization or canonical spherical structure is attributed to the transparent-centre supplier alone", "has no reverse dependency on this section", "source citations, unproved contracts and Checks are not proofs", "Its proof is a target": a reader a year from now cannot tell what they guard against. The statements around them already say what is meant.

## N02 — The definition of a Hopf monad by invertible fusion operators has no reference

Section 2.0 gives [BN1] §§1.5–1.8, where a Hopf monad on a rigid category is a bimonad with antipodes and the general definition is only cited. The fusion-operator definition is that of Bruguières–Lack–Virelizier, *Hopf monads on monoidal categories* (arXiv:1003.1920, reference [7] of [BN1]); add it to the References.

## Verified sound

Previous review's findings at this head: R01 repaired in part (`frobeniusPerronGlobalDim_exactness_criterion` is stated with `sorry` and elaborates; see R05). R02 repaired ("Define the relative kernel to consist of `X:B` such that `F(X)` belongs to the essential image of `End(M)`", with the Check on `Rep(C₂)`). R03 repaired (2.0, the group-scheme paragraph of 2.2, the local Hopf-algebra notions of 1.3 with `FGComoduleCat k H`). R04 repaired in part (suppliers corrected, the three inputs stated as targets; see R04). R05 repaired (`FusionArithmeticAndLifting §0.3`). R06 repaired (2.1 needs §3.1, 3.1 no longer needs 2.1; see C01 for 2.3 and 5.1). C01–C06 and N01–N04 applied.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 normality, `IsNormal`, `IsSumOfUnits` | `Rep(S₃)→Rep(C₃)`, `→Rep(C₂)`; empty index | C₂: fixed space of `k³` dim 2; submodules dims 0,1,2,3 restrict to trivial parts 0,1,1,2 but dim-3 is not trivial; empty sum gives 0 as trivial | Check true; Lean matches | none |
| 0.1 dominance, `IsDominant` | Lemma 2.1 (i)⇔(ii) | subobject form (i) is the Lean predicate; supplier §0.5 subquotient form | agrees | none |
| 0.2 exact sequence, Prop 2.8 | `C′` trivial; `C″` trivial | (1) F equivalence ⇔ `C′` trivial; (2) f equivalence ⇔ `C″` trivial | agrees with source | none |
| 1.1 Prop 3.10 and Lean headline | S₃ with C₃, C₂ | 6 = 2·3 exact; kernel `Vec`, 6 > 1·2, not normal; Lean: equality ↔ normal ∧ kernel ⊆ image | agrees; hypotheses in signature | none |
| 1.1 Cor 4.16, 4.22, Def 4.19 | — | 4.22: `rep G → C^G → C`, fusion if alg. closed, char ∤ order | agrees | R05 (4.16 statable) |
| 1.2 Def 5.16 | `Vec_{D₄}`, `Z` vs reflection `H` | `Vec_H ≃ Vec_Z`; kernels are `Vec_N`, N normal (Prop 3.6); H not normal | README's definition admits `Vec_H` | R01 |
| 1.2 Def 5.18 | `Rep G`, G simple | not `Vec`, every exact sequence has a trivial end | agrees | none |
| 1.3 §2.2, Prop 2.9, Lemma 2.10 | `K = k` | (a)(b)(c) ⇔ (a′)(b′)(c′); comodule sequence covariant, module sequence reversed for finite-dim. H | agrees | none |
| 2.0 §§1.5–1.8, 2.3, Lemma 4.4, Defs 4.3, 4.20 | `C = vect` | `T = F∘L`; normal: `T(𝟙)` trivial; `L(ω_U) ≃ H*` finite-dim. for `T = H⊗?` | agrees; general definition uncited | N02 |
| 2.1 Thm 4.8, Cor 4.14, Prop 5.7, Cor 5.8, Defs 5.2, 5.13 | — | 4.8: `C′` finite, T normal faithful linear right exact; 5.7 exact right adjoint; 5.8 faithful right adjoint | agrees (5.8 with exactness added, as Prop 5.1 needs) | none |
| 2.2 [BN2] Thm 2.4, 3.5, 3.6, §§2.3, 3.2–3.3 | — | 2.4 (i)⇔(ii)⇔(iii), lifting essentially unique; 3.5 exact and cocommutative, `G = Spec H`; perfect: adjoint exact | agrees | none |
| 2.2 [BN2] Prop 4.2 | non-semisimple finite tensor category in char 0 | source: fusion categories; README: "a central exact sequence" of finite tensor categories | hypothesis dropped | R02 |
| 2.3 [BN2] Thm 6.1, 6.2 | index 2; least prime p | proof uses evenness and `(FPdim W)² ∣ FPdim Z(C)` | statements agree; second input stated only in 5.1 | C01, C02 |
| 3.1 Prop 5.1, Cor 5.6 | — | R faithful exact ⇒ `D ≃ mod_C(A,σ)`; 5.6 alg. closed, A semisimple, `Hom(𝟙,A)=k` | agrees | none |
| 4.1 [EG] Def 3.1, Thm 3.4, 3.6, 3.8 | `A=B=Rep(C₂)`, `C=Vec`, `M=A` | `End(M)` has four simples, `F(triv)=E₁₁+E₂₂`, `F(sign)=E₁₂+E₂₁`: surjective; 2 = 2·1; relative kernel A, absolute kernel `Vec` | Check true | C03 |
| 4.1 [EG] Thm 4.1, dual sequence | M or N non-semisimple | `C⊠End(M)` not multitensor; `N⊠M` not exact over A (Remark 2.13) | supplier hypotheses not met | R03 |
| 5.1 Thm 0.1, Lemmas 6.1–6.4, [N] Thm 1.2 | N = 15 | `FPdim(X)² ∣ 15` leaves 3, 5 unless dimensions are integers; [N]: alg. closed char 0, `H ≃ kG` | statement agrees; inputs uncited or duplicated | R04, C01 |
| Lean headlines | probes of Thm 0.1 and Cor 4.16 | both elaborate, `sorry` only | statable, absent | R05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FiniteTensorAndExactModuleCategories §§0.1–0.3, 0.5 | yes, main | yes (finite categories, duality, adjoints, surjective functors) | |
| 1.1 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes | |
| 1.1 | TensorGroupActionsAndEquivariantization §1.1 | yes, main | yes (`C^G`, forgetful functor, `Rep_k(G) → C^G`) | |
| 1.3 | NonsymmetricTannakaReconstruction Layer 0 | yes, main | yes (`FGComoduleCat k H`, monoidal structure, duals) | |
| 1.3 | HopfologicalAlgebra §§1.1–2.1 | yes, main | yes for finite `H`-modules; the rest is local in 1.3 | |
| 2.0 | FiniteTensorAndExactModuleCategories §0.3 | yes, main | yes (adjoints) | |
| 2.0 | NonsymmetricTannakaReconstruction Layer 0 | yes, main | yes (comodule category) | |
| 2.1 | TensorMoritaAndCentres §3.1 | yes, main | yes (centre, canonical central algebra) | |
| 2.2 | TensorMoritaAndCentres §3.1 | yes, main | yes | |
| 2.2 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes, main | yes for fusion categories | R02 |
| 2.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes, main | yes (regular algebra, de-equivariantization, braided quotient) | |
| 2.3 | FusionArithmeticAndLifting §0.3 | yes, open pull request adding the roadmap | yes (weak integrality, square-class component) | |
| 2.3 | TensorGroupActionsAndEquivariantization §1.1 | yes, main | yes | |
| 3.1 | TensorMoritaAndCentres §3.1 | yes, main | yes | |
| 3.1 | TensorGroupActionsAndEquivariantization §2.1 | yes, main | yes | |
| 3.1 | FiniteTensorAndExactModuleCategories §0.3 | yes, main | yes | |
| 4.1 | FiniteTensorAndExactModuleCategories §§0.4–0.5, 2.1–2.2 | yes, main | yes (Deligne products, FPdim, exact module categories) | |
| 4.1 | TensorMoritaAndCentres §§2.1–2.4 | §§2.1–2.2 main; §§2.3–2.4 only in the open revision the description names | §§2.3–2.4: no, exact pairs of multitensor categories only | R03 |
| 5.1 | PivotalSpherical §6.3 | yes, main | yes (canonical spherical structure of a pseudo-unitary category) | |
| 5.1 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes, main | yes (transparent centre) | pseudo-unitarity is §4.2 of its open revision: R04 |
| 5.1 | TensorGroupActionsAndEquivariantization §3.2 | yes, main | yes (case `E = D′`, nondegenerate quotient) | |
| 5.1 | FusionArithmeticAndLifting §0.3 | yes, open | yes (field of definition, embedding into ℂ, descent) | |
| 5.1 | ConcreteFusionCategories §2.1 | yes, main | yes (pre-metric groups) | |
| 5.1 | NonsymmetricTannakaReconstruction Layer 0 | yes, main | no: reconstruction is §§2.2–2.4, 3.2 | R04 |

Downstream use: exact sequence of tensor categories (0.2), 5 clauses: tensor categories and functors → conventions, FiniteTensorAndExactModuleCategories §§0.1–0.2; dominant → 0.1, `IsDominant`, supplier §0.5; normal → 0.1, `IsNormal`; full embedding → Mathlib; image equals kernel → 0.1, `tensorKernelObjects`.
Downstream use: dimension criterion (1.1, Proposition 3.10), 4 clauses: fusion categories and FPdim → Tau Ceti `frobeniusPerronGlobalDim`; dominance, fullness, kernel containment → as above; equality ⇔ exact → stated in `Suggested.lean`; consumed by WeaklyGroupTheoreticalCompositionSeries (§§0.1–0.2, 1.1).
Downstream use: Theorem 0.1 (5.1), 4 clauses: braided fusion category → Mathlib, Tau Ceti; odd square-free FPdim → `frobeniusPerronGlobalDim`; `Rep_k(Γ)` → Mathlib `FDRep`; tensor equivalence → Mathlib; statement written in R05; route inputs → R04.

- Source locators checked against the text: 36 in [BN1] (arXiv v1), 10 in [BN2] (arXiv v1), 8 in [EG] (arXiv v1), 1 in [N] (arXiv v1); two beside the statement (C03), the rest at the stated numbers.
- Library declarations opened at the pin: `TauCeti.IsSumOfUnits` (`TauCeti/CategoryTheory/Monoidal/SumOfUnits.lean`), `TauCeti.frobeniusPerronGlobalDim`, `frobeniusPerronGlobalDim_def` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`), Mathlib `FDRep`, `IsArtinianObject`, `IsNoetherianObject`.
- Cross-roadmap citations resolved: 24 (table above); 22 hold, 2 do not state what is used.
- Dependency check: `depcheck: 49 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: `sorry` in `frobeniusPerronGlobalDim_exactness_criterion` the only warning. Elaborated signatures compared with the README: the binders listed as dropped are section binders the types do not mention; nothing is lost.
- Padding: the unfolding, transport and unit lemmas are marked as sanity checks in their docstrings; the headline does not close by one tactic.
- Duplication: no other roadmap, on main or open, states normal tensor functors, tensor kernels or exact sequences; Hopf monads appear elsewhere only as one specific monad in GradedCentresAndHQFTComparison §1.2; the pinned libraries have none of the declarations.
- No change outside the roadmap folder.

Overlap check: read WeaklyGroupTheoreticalCompositionSeries (open; consumes §§0.1–0.2, 1.1 and 1.3 here, owns none of it), FusionArithmeticAndLifting, BraidedFusionWittAndCores and WeaklyGroupTheoreticalBraidImages (open), ConcreteFusionCategories, FusionExtensionsAndBrauerPicard and TensorFibreFunctorsAndReconstruction (main); shared: weak integrality ⇒ pseudo-unitarity, owner BraidedFusionAndModularData §4.2 in its open revision (R04); Deligne's recognition, owner TannakianCategories (R04).

Source independence: 11 passages compared with 4 sources, none shared beyond what the definitions force; largest share [BN1], 30 of about 50 locators; contents compared with [BN1]: independent (Layer 0 draws on §2.1, Layer 1 on §§2.2, 3.2, 4.2–4.3, 5.4–5.5, Layer 2 on §§1.5–1.8, 4.1, 5.2 and [BN2], Layer 3 on §5.1, Layer 5 on §6).

Research link: The targets are the main results of Bruguières–Natale (2011, 2014) and Etingof–Gelaki (2017); normal functors and kernels are the language of the Jordan–Hölder theory for fusion categories that the open roadmap WeaklyGroupTheoreticalCompositionSeries consumes. Rests on the README's sources and that roadmap's supplier list.

Scope: mainstream mathematics — headline targets are stated in Bruguières–Natale, Int. Math. Res. Not. 2011, and J. Math. Soc. Japan 66 (2014) 257–287, Etingof–Gelaki, Adv. Math. 308 (2017) 1187–1208, and Natale, Int. Math. Res. Not. 2006; the first three venues were verified from Crossref records in the previous review, Natale's is as the README and [BN1]'s bibliography give it. None of the cited authors is the pull request's author.

## Not verifiable

- The journal versions of [BN1], [BN2], [EG] and [N]: locators were checked in the arXiv v1 texts, which the README says it cites.
- [ENO] Proposition 8.24 and the Bruguières–Lack–Virelizier paper were not opened; no remark rests on their text.
- `TensorMoritaAndCentres` §§2.3–2.4 were read at the head of the open revision of that roadmap, not on main, where they do not exist.

## Source issues

- **Misprint** in Bruguières–Natale, arXiv:1006.0569v1 at Proposition 3.10, p. 16: the source says the hypothesis is that the image of C under i lies in the kernel of F; it should be the image of C′; affects nothing.
- **Misprint** in Bruguières–Natale, arXiv:1006.0569v1 at Corollary 4.14, p. 22: the source says the exact sequence ends in the module category over C″ and in C″; it should be the module category of T over C and C; affects nothing.
- **Misprint** in Bruguières–Natale, arXiv:1006.0569v1 at the proof of Proposition 5.7, p. 32: the source says R denotes a left adjoint of F; it should be a right adjoint, as in the statement; affects nothing.
- **Misprint** in Bruguières–Natale, arXiv:1006.0569v1 at the proof of Proposition 5.17, p. 35: the source says the result follows from Corollary 5.6 and Proposition 5.17; it should be Corollary 5.6 and Proposition 5.7; affects nothing.
- **Misprint** in Bruguières–Natale, arXiv:1006.0569v1 at the proof of Proposition 5.20, p. 36: the source says one concludes with Lemma 2.8; it should be Proposition 2.8; affects nothing.
- **Misprint** in Bruguières–Natale, arXiv:1006.0569v1 at the proof of Lemma 6.4, p. 38: the source says Proposition 6.3 gives the fibre functor on the modular quotient; it should be Lemma 6.3; affects nothing.
- **Gap** in Bruguières–Natale, arXiv:1006.0569v1 at the proof of Lemma 6.3, p. 37: the source says the cited divisibility gives simple dimensions equal to 1; it should first note that odd dimension forces integral simple dimensions; affects the proof.
- **Misprint** in Bruguières–Natale, arXiv:1112.3135v1 at §2.3, p. 7: the source says the quotient category C″ is equivalent to comodules over the induced Hopf algebra; it should be the kernel category C′; affects nothing.

## For the human reviewers

- none
