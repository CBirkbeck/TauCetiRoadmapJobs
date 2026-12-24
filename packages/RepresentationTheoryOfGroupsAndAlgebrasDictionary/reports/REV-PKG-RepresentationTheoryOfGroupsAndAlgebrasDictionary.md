<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44722#issuecomment-8033919240 -->
Review (claude) of dc1b38f

Verdict: needs_changes

**Source independence:** 31 passages compared with 12 sources (Lus03, BDT20, Ruh22, CS26, EM10, DWZ08, BW25, AGKRRV, AG15, RY24, FR25, Lus14), none shared beyond what the mathematics forces (the clauses of CS26 Definition 2.7 and BDT20 Definition 6.1, and the nine words naming the functors of AGKRRV §1.4.2); largest share DWZ08, about 50 of 280 source citations; contents compared with DWZ08: independent (only Layer 5 draws on it; its twelve sections regroup DWZ08 §§2–8 with BW25, §5.9 stands before §5.10 against the source's order, §§5.11–5.12 are not in it, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is forced by the *Needs:* lines).

**Research link:** the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025) and Færgeman and Raskin (2025) state their main theorems; rests on the filed text and on the sources read.

**Scope:** mainstream mathematics — headline theorems are in Lusztig, CRM Monograph Series 18 (AMS, 2003), Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008) and Brown–Wemyss, Forum Math. Pi 13 (2025); venues as given by the manifest's DOIs and the README, not opened at the publishers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The strong `G((t))`-actions of §6.5 rest on a category of D-modules on the loop group that nothing defines

   An implementer who reaches "a strong action of `H` on a DG category `C` is a module structure over `(D(H), ⋆)`" with `H = G((t))` has no object `D(G((t)))` to write, and so cannot state "`D(Gr_G)^{G[[t]]}` acts on `C^{G[[t]]}` for every category `C` with a strong `G((t))`-action", which is the second half of the filed entry on convolution (board issue 41466, "Convolution of D-modules").

   How I know. §6.2 defines `D(Y)` for a prestack as the limit of the `D(S)` over affine schemes `S` of finite type mapping to `Y`, along `!`-pullback. §6.5 (README lines 1535–1544) itself says that `G((t))` is not of ind-finite type and that for it one takes "the D-modules on infinite-dimensional ind-schemes of Raskin, as in Raskin and Yang, §1.3, cited". I read RY24 §1.3 (RY24 line 37 onwards): it is a notation paragraph. It says that the paper uses the theory of D-modules on infinite-dimensional spaces developed in another paper of Raskin, that group actions on categories are developed in a paper of Beraldo and a second paper of Raskin, that "group action" there means a strong one, and that for a subgroup `K` there is a convolution functor `D(G/K) ⊗ C^K → C`. It defines neither the category on `G((t))`, nor its convolution product, nor a strong action, nor the three-step construction (external product, descent to `H ×^K X`, pushforward) that §6.5 attributes to it. The two papers it points to are not in the sources manifest. No roadmap states the object: a search of every roadmap on main and at the open heads for D-modules on loop groups and for strong actions on DG categories finds only the strong (norm-continuous) actions of SmoothBanachRepresentations, a different notion; GeometricRepresentationCategories §1.1, cited "for comparison", is the action of a discrete group. So the clause "strong `G((t))`-action" has no provider: not a target here, not a supplier section, not a pinned declaration. Conventions item 8 covers cited theorems, and this is a cited definition.

   The smallest change. State the object in §6.5 (or in a short section before it), with a locator into the work that defines it and an entry for that work in the manifest: for a group ind-scheme `H = colim_i H_i` whose terms `H_i = lim_j H_{ij}` are limits of schemes of finite type along smooth affine surjections with pro-unipotent kernels, `D^*(H_i)` is the limit of the `D(H_{ij})` along `*`-pushforward (equivalently the colimit along `!`-pullback up to the dimension shift), `D^*(H)` the colimit of the `D^*(H_i)` along pushforward, and `⋆ = m_*` on it; a strong action is a module over that monoidal category. Then cite RY24 §1.3 only for what it states (the convolution functor `D(G/K) ⊗ C^K → C`). Tested on the instance that failed: with this text `D(G((t)))` is a named object and "strong `G((t))`-action" a definition; for `H` of ind-finite type it reduces to the `D(H)` of §6.2, so the Checks of §6.5 (`𝔾_a`, `𝔾_m`, finite `H`) are unchanged. If the author prefers not to own it, the alternative is to restrict the stated definition of a strong action to `H` of ind-finite type and to define the action of `D(Gr_G)^{G[[t]]}` only on the categories §7.1 already treats; but the filed entry names loop-group actions, so the first repair is the one that carries it.

**Summary.** The package is in good order: `Suggested.lean` elaborates with `sorry` as its only warning, none of its four theorems closes under a one-tactic probe, every library name and every supplier section it cites exists where cited, and the fifteen sampled sections agree with their sources at the locators. One finding blocks: §6.5 defines strong actions of the loop group `G((t))` on the category of D-modules on `G((t))`, which no section of this roadmap, no supplier and neither library defines, and the cited passage only points to other papers. There are five small corrections and two format notes, none blocking.

## C01 — The last sentence of the second Check of §1.1 is true only for the regular character divided by `dim A`

The Check (line 156) says that a definition that "forgot the trace and used the regular character would give `n` in both cases" for `M_n(K)`. With `τ` the regular character itself, `τ = n · trace`, the dual basis of `(E_{ij})` is `(n⁻¹ E_{ji})`, the central element is `n⁻¹`, and the Schur element is `1/n` (the rescaling rule of the same section with `c = n`). The value `n` comes out for `τ = (regular character)/dim A = trace/n`, the normalisation that gives `|G|/dim E` on a group algebra. Say "the regular character divided by `dim A`", or "the formula `dim A/dim E`".

## C02 — The completed path algebra is cited as a section in the prose and as a whole layer on the *Needs:* lines, and its roadmap is named two ways

The *Needs:* lines of §§5.1, 5.3, 5.4, 5.6 and 5.7 and the Dependencies paragraph of Layer 5 cite "RepresentationTheory/QuiverRepresentations Layer 0 (its section on the completed path algebra)", while the Layer 5 opening, the scope section and the supplier contracts cite "QuiverRepresentations §0.2", without the folder prefix every other citation of that roadmap carries. A reader, and the scheduling built from those lines, sees a dependency on all of Layer 0 where one section is used. Once the unit `0.2` stands in the supplier, write `RepresentationTheory/QuiverRepresentations §0.2` in all eleven places. The unit itself (`additions/completed-path-algebra.md`) is sound: it follows §0.1, takes the next free id in the form of the layer's last unit, cites only locators this README gives, and its automatic-continuity argument is correct (an element of `𝔪` in a diagonal corner whose image had constant term `λ e_i ≠ 0` would give a unit `f − λ e_i` of the corner with non-unit image).

## C03 — The module docstring of `Suggested.lean` is silent on one clause of the third headline

The Summary's third bullet says that the corank is the number of loops of every reduced summand and the dimension of `𝔪/𝔪²` for the Jacobian algebra. The file states the first clause (`natCard_arrows_reduced_eq_corank`); the second is neither stated nor named under "Not statable at the pins". It needs the completed Jacobian algebra of §5.3 (the continuous extension of the cyclic derivative and the closure of an ideal), which neither library has. Add one sentence to the docstring saying so.

## C04 — §6.2 cites EnhancedDerivedSheaves E3.1 for "limits of categories", and that section is on Kan extensions

The heading of E3.1 on main is "Kan extensions and finality"; limits of presentable categories are in E5:presentability.2 ("Presentable categories, their limits and spectra"), which §7.8 cites for exactly that. The limit of §6.2 is a right Kan extension, so E3.1 is a fair citation, but the parenthesis misdescribes it and the limit itself has its provider elsewhere. Write "E3.1 (Kan extensions)" and add EnhancedDerivedSheaves E5:presentability.2 to the *Needs:* line of §6.2 and to the Dependencies paragraph.

## C05 — §6.5 writes the unit of convolution as `δ_1` in the definition and `δ_e` in the first Check, and `e` is the coefficient field of Layer 6

The opening of Layer 6 fixes `e` as the field of coefficients (`Vect_e` appears three lines below the Check). Write `δ_1 ⋆ F ≅ F ≅ F ⋆ δ_1`.

## N01 — Several lines of the README run past the wrap of the rest (for example the guide to the layers at Layer 4, the openings of Layer 5 and of §5.7, and the Dependencies of Layer 7). Rewrap them.

## N02 — The third Check of §1.6 repeats the second API bullet of the same section word for word in substance (`E ↦ E ⊗ sgn` permutes the families). It is a filed Check and stays; a clause saying what it would catch (a definition without the `⊗ sgn` clause is still symmetric, so this one tests little) would be honest.

## Questions for the author

- §6.1 fixes a Betti context ("constructible sheaves of `e`-vector spaces on `X(ℂ)`" as a DG category with `f^!`, `f_*`) and a de Rham context of holonomic D-modules on singular schemes. Its *Needs:* line names suppliers for coherent D-modules on smooth varieties, Kashiwara's equivalence and the étale case. Which section provides the Betti category and the holonomic subcategory with their functors? I did not search every roadmap for a provider, so this is a question, not a finding.
- §1.6, product of families: the route is convincing (I followed both directions), but it has no locator; if Lus84 §4.2 states it, a locator would help. I could not read Lus84.

## Verified sound

**Elaboration.** `lake env lean` on `packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/Suggested.lean` from the content repository: four warnings "declaration uses `sorry`" (lines 71, 174, 193, 214), nothing else. No `set_option`, no sorried data, no `lemma`, imports are six `TauCeti.*` modules that exist at the pin. The elaborated types of the 12 declarations keep every binder their README statements need (`[Finite V]`, `[∀ i j, Finite (A i j)]`, `[DecidableEq W]`, the hypothesis `(2 : k) ≠ 0 ∨ ∀ i, IsEmpty (A i i)`).

**One-tactic probe (all four sorried theorems).** On a scratch copy each `sorry` was replaced by `first | rfl | simp | infer_instance | (intros; trivial) | decide`: all four fail (`heckeCanonicalTrace_Tw_mul_Tw`, `exists_isRightEquivalent_directSumPotential`, `isRightEquivalent_of_directSumPotential`, `natCard_arrows_reduced_eq_corank`). No padding. The eight definitions and instances have real bodies and each is used by a theorem.

**Headline theorems.** (1) `τ(T_x T_y) = δ_{xy,1}` for every Coxeter system, ring and parameter: stated. (1′) generic degrees and families: named in the docstring as not statable (needs split semisimplicity of the Hecke algebra over `ℂ(v)` and Tits' deformation; the pinned Tau Ceti and Mathlib have no Schur elements and no trace on `CoxeterMatrix.HeckeAlgebra`, by a search of both; I did not find a deformation theorem for it either, but searched for that by name only). (2) splitting, existence and uniqueness: stated. (3) corank counts the loops of every reduced summand: stated; the `𝔪/𝔪²` clause is C03. Every backticked name the README gives as this roadmap's own (12 names) is declared.

**Adversarial table** (sampled targets, headlines, the target of R01).

| statement | instances | values computed | result |
|---|---|---|---|
| Conv. 2, §1.2 trace | type `A₁` | `τ(T_s²) = τ(cT_s + 1) = 1`; central element `1 + vT_s` acts by `1 + v²` on `1_v`, `1 + (−v⁻¹)²` on `sgn_v` | Schur elements `1 + v²`, `1 + v⁻²` as stated |
| `heckeCanonicalTrace_Tw_mul_Tw` | zero ring; `c = 0`; `x = y = s` | both sides `0` in the zero ring; `τ(T_sT_s) = 1`, `s·s = 1` | holds; `W` infinite allowed (Lus03 10.4 has no finiteness) |
| §1.1 Schur element | `K[S₃]`; `M_n(K)` with `trace`, `trace/n`, `n·trace` | `6, 6, 3`; `1`; `n`; `1/n` | Checks hold; last sentence C01 |
| §1.3 generic degree | `S₃`; `B₂` | `S₃`: `P/D_ρ = (1+t)(1+t+t²)/(t(1+t)) = t⁻¹+1+t`; `1 + 2(t+t²) + t³ = P_W`. `B₂`: `1 + t(t+1)² + t(t²+1) + t⁴ = 1+2t+2t²+2t³+t⁴ = (1+t)(1+t+t²+t³)` | hold |
| §1.4 `a` | `A₁`, `S₃`, `B₂` | `0,1`; `0,1,3`; `0,1,1,1,4`; Lusztig's `a_E` is the pole order of `tr(T_x, E_v)` and `f_{E_v} = f v^{−2a} + …`, so `D_E` has order `2a` in `v` | agrees with Lus03 20.6, 20.7 |
| §1.5 `j` | `B₂`, `J = {s}`, `sgn` | `Ind = sgn + ρ + ε` (degrees `1+2+1 = 4`); `a = 4, 1, 1` against `a(sgn_J) = 1` | `j = ρ + ε` |
| §1.6 families | `A₁`, `S₃`, `B₂`; full induction as wrong model | `A₁`: `{1},{sgn}`; `S₃`: `j(sgn_J) = ρ` so three singletons; `B₂`: `ρ ~ ε′`, `ρ ~ ε″`; with full induction `1 ~ ρ ~ sgn` | Checks hold and exclude the wrong model |
| §1.7 dual | `B₂` | `ρ ⊗ sgn = ρ`, `ε′ ⊗ sgn = ε″`; `N − a(ρ) = 3 ≠ 1` | holds |
| §2.3 | `SL₂(q)`, `s` the split involution of `PGL₂(q)` | `|C(s)^F| = 2(q−1)`, index `(q²−1)/(2(q−1)) = (q+1)/2`; `⟨χ, R⟩ = 1 = ⟨J(χ), Ind 1⟩` with `Ind_{T}^{N} 1 = 1 + sgn` | holds |
| §3.2 | `A = X = C₂`, `χ = 1`, `χ′ = sgn` | factor sets trivial; `P(c) = 1`, `P′(c) = −1` | `≥` without `≥_c` |
| §3.3 `≥_b` | `ℓ ∤ |A|`; `(S₃, S₃, 1)` and `(S₃, S₃, sgn)`, `ℓ = 5` | `C_A(1) = A ≤ H` forces `H = A`; blocks are single characters so `χ′ = χ`; `Z(S₃) = 1` gives `≥_c` | `≥_b` strictly finer |
| §3.5 iMK | `A₅`, `ℓ = 2, 5`; `SL₂(5)`, `ℓ = 5` | `4 = 4` (`1,3,3,5` / `1,1,1,3`); `4 = 4` (`1,3,3,4` / `1,1,2,2`); `8 = 8`, normalizer `C₅ ⋊ C₄` of order 20 with four linear and four degree-2 characters, four faithful on each side (`2,2,4,6` / two linear, two of degree 2) | hold |
| §3.6 iAM | `D ≤ Z(G)`; `A₅`, `ℓ = 2` | `N_G(D) = G`, no proper `M`; `4 = 4` | holds |
| §4.1 | `ℤ/2`; `ℤ/3` on `ℂ` by `ζ` | `s(α^∨) = α^∨ − ½(1−λ⁻¹)·2·α^∨ = λ⁻¹α^∨`; `s(y) = y − 2y = −y`; `λ_s = ζ⁻¹`, `λ_{s²} = ζ` | formula and Checks hold |
| §4.2 | `ℤ/2`; `S₂` on `ℂ²`; exchanged convention | `[y,x] = t − 2cs`; `[y₁,x₁] = t − cs`, `[y₁,x₂] = cs`; root and coroot of `s` on `𝔥*` are `α^∨, α` | agree with EM10 3.2, 3.4 |
| §5.4 | one loop, `x²` and `x² + x³`, characteristic `0`, `2` | `φ(x)² = x²(1+x)`; in characteristic 2, `P = k[[x]]` against `k[[x]]/(x²)` | holds |
| §5.5 trivial | `ab`; `W = 0`; loop `x²` in characteristic `2` | `∂ = b, a` span; span `0`; `∂_x x² = 0` | definition separates them |
| §5.7 splitting | `W = x` (degree one); `x² + xw`, `w = xy + y²`; `±x²` over `ℝ` | `∂_x W = 1`, no splitting, excluded by `W^{(1)} = 0`; `w′ = −wy/2`, `φ(W) ∼ x² − xwy/2 − w²/4 + w²y/4`; `φ(x²)^{(2)} = c²x²` | hypothesis needed and present; route's `S_{1,l}` correct |
| Lean existence, uniqueness | non-cyclic terms in `W`; `A` without loops in characteristic 2; universes | a path `i → j`, `i ≠ j`, is `[e_j, p]`, so `h₁` allows it and the conclusion ignores it; the linear part gives `A_{ii} ≅ B_{ii} ⊕ C_{ii}`, so the summands have no loops; `B, C : V → V → Type` suffice for finite arrow sets | statements say what §5.7 says |
| §5.8 | `A₃` at `2`; the 3-cycle at `1` | `[ba]a*b*`; premutation `c(b* + a**[ba]*)`, both paths `3 → 2`, reduced part `3 → 1 → 2` with `W = 0` | holds |
| §5.9 | Kronecker; 3-cycle with `W = 0` | sinks and sources only; 2-cycle with no quadratic term | holds |
| §5.11, §5.12, Lean corank | `x²` and `xy` in characteristic 2; `xy + yx`; `d = 0`; `f = x²`, `d = 1`, characteristic 2 | `H(x²) = 0`, `rank H(xy) = 2`; `C + Cᵀ = (0 2; 2 0)`, rank `2` or `0`; `0 = 0 − 0`; no decomposition exists (a trivial loop needs `2c ≠ 0`, a reduced one needs `c² y² ∼ 0`), statement vacuous there; in general `|B| + |C| = d` and `rank ∂f₂ = |B|` | hold in every characteristic |
| §6.3 | `𝔸¹`: `δ_0`, `O`, `D/D(x∂ − ½)`; `pt/G`; `ℙ¹` | conormal line; zero section; zero section with `T*_0`; `H⁰` of `𝔤*[−1]` is `0`; `End(e_{ℙ¹}) = e[η]/η²` | hold; ℙ¹ as AGKRRV E.2.6 |
| §6.5 | `𝔾_a`, `𝔾_m`, finite `H`; `H = G((t))` | `δ_a ⋆ δ_b = δ_{a+b}`; `Vect^{⊕H}`; no category defined | R01 |
| §7.10 | `X = pt`; `d + tω` on a curve of genus `≥ 1` | `pt/H`; `(t − t′)ω = d log f`, `f` constant, `t = t′` | holds |

**Library declarations opened at the pin** (name, file): `CoxeterMatrix.HeckeAlgebra`, `.lift`, `.T_mul_self`, `.T_sub_algebraMap_mul_T_add_algebraMap_eq_zero`, `.Tw`, `.Tw_mul_Tw` (`TauCeti/GroupTheory/Coxeter/Hecke/Basic.lean`); `.basisTw` (`Hecke/Basis.lean`); `TauCeti.poincarePolynomial`, `eval_one_poincarePolynomial` (`Coxeter/Poincare.lean`); `CoxeterSystem.parabolic` (`Coxeter/Parabolic/Basic.lean`); `TauCeti.TypeAHeckeAlgebra.canonicalTrace`, `canonicalTrace_Tw_mul_Tw` (`Algebra/TypeAHeckeAlgebra/CanonicalTrace.lean`, on its own carrier, so §1.2 is no restatement); `TauCeti.irreducibleCharacters` (`CharacterTable/Table.lean`), `ClassFunction.characterPairing` (`CharacterTable/Pairing.lean`), `IsProjectiveRep` (`ProjectiveRepresentation/Basic.lean`), `IsProjectiveInertiaExtension` (`Induction/Clifford/Obstruction/Basic.lean`), `.tensorRep` (`Clifford/TensorFactorization.lean`), `Representation.finrank_dvd_card` (`CharacterTable/Degree/Basic.lean`), `gelfandGraev` (`CharacterTable/GLn/GelfandGraev.lean`); `pathAlgebra`, `PathAlgebra.vertexIdempotent` (`Quiver/PathAlgebra/Basic.lean`, later factor first, as Conventions item 4 says), `PathAlgebra.grade`, `pathSpan`, `gradeBy_const_one` (`PathAlgebra/Grading.lean`), `mapAlgHom`, `mapAlgHom_mem_gradeBy` (`PathAlgebra/Map.lean`), `cyclicDerivative`, `cyclicDerivative_mul_comm`, `cyclicDerivativeCyclicQuotient`, the cyclic identity (`PathAlgebra/Cyclic/Derivative.lean`; its convention, `u` followed by `v` for a cycle through `v`, `a`, `u`, is the formula of §5.2), `commutatorSubmodule`, `cyclicQuotient`, `cyclicQuotientEquivOfComm` (`Algebra/Algebra/CyclicQuotient.lean`), `gradedCompletion`, `mem_gradedCompletion_iff`, `toGradedCompletion` (`RingTheory/GradedAlgebra/Completion.lean`), `ginzburgThreeDifferential`, `IceQuiver.mutation`. Mathlib: `CoxeterSystem.lengthParity`, `LinearMap.BilinForm.dualBasis`, `LinearMap.BilinForm.exists_orthogonal_basis` (it asks `Invertible (2 : K)`, as §5.7 uses it), `Representation.ind`, `RootPairing.pairing_same`, `Matrix.rank`, `LinearMap.trace`, `SkewMonoidAlgebra`. All exist.

**Supplier citations.** Roadmaps read on main, except DonaldsonThomasTheoryDictionary and QuasicoherentSheavesOnPrestacks, read at the heads of the open pull requests that add them (both earlier in the merge order).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | SpringerResolutionAndCharacteristicCycles §11.3 | yes | yes | constructs the Hecke algebra of a finite Weyl group with `(T_s−v)(T_s+v⁻¹)=0` |
| §2.1 | ReductiveGroups Layers 7, 7a and §7a.5 | yes | yes | headings: structure theory; Frobenius and rational points; rational maximal tori |
| §2.1 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | the dual group and its Galois action |
| §2.1 | DeligneLusztigTheory §1.2 | yes | yes | Deligne–Lusztig characters |
| §2.2 | DeligneLusztigTheory §§1.2, 1.8 | yes | yes | §1.8 defines `E(G^F, κ)` |
| §2.2 | InductionRestriction Layer 5 | yes | yes | Clifford theory over a normal subgroup; the roadmap in the folder `TauCetiRoadmap/RepresentationTheory/InductionRestriction` |
| §2.3 | DeligneLusztigTheory §§1.2, 1.7 | yes | yes | degree, sign |
| §2.4 | ReductiveGroups Layers 4, 7, 7b | yes | yes | by headings |
| §2.4 | NilpotentOrbits §§2.1, 2.2 | yes | yes | Jacobson–Morozov; gradings |
| §2.5 | ReductiveGroups Layer 4 | yes | yes | Jordan decomposition |
| §2.6 | ReductiveGroups §7i.1 | yes | yes | regular characters, `Γ_ψ` |
| §2.6 | InductionRestriction Layer 2 | yes | yes | induced characters; the roadmap in the folder `TauCetiRoadmap/RepresentationTheory/InductionRestriction` |
| §2.6 | FiniteReductiveGroups §2.1 | yes | yes | comparison only; the roadmap in the folder `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups` |
| §3.1 | InductionRestriction §§7.2, 7.5 | yes | yes | `ρ(g)ρ(h) = α(g,h)ρ(gh)`; the `Q₈` Check is there; the roadmap in the folder `TauCetiRoadmap/RepresentationTheory/InductionRestriction` |
| §3.2 | InductionRestriction §7.5 | yes | yes | the roadmap in the folder `TauCetiRoadmap/RepresentationTheory/InductionRestriction` |
| §3.3 | ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | block partitions transported by isomorphisms; defect groups; block induction; the roadmap in the folder `TauCetiRoadmap/RepresentationTheory/ModularCharactersAndBlocks` |
| §3.4 | ModularCharactersAndBlocksPartII §§6.3, 6.4 | yes | yes | heights |
| §3.5 | ModularCharactersAndBlocksPartII §1.1 and Layer 1 | yes | yes | `(s·χ)(g) = χ(s⁻¹•g)`, as Conventions item 1 |
| §3.6 | ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2 | yes | yes | §9.2 has the `A₅` Check `4 = 4` |
| §3.6 | ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | the roadmap in the folder `TauCetiRoadmap/RepresentationTheory/ModularCharactersAndBlocks` |
| §3.7 | FiniteGroupInvariants §1.5 | yes | yes | quasisimple groups |
| §3.7 | ModularCharactersAndBlocksPartII §§6.3, 6.4, 9.2 | yes | yes |  |
| §4.1 | ReflectionInvariantTheory Layer 2 | yes | yes | pseudoreflections |
| §4.2 | McKaySkewGroup §§3.1, 3.2 | yes | yes | skew group algebras; action on the tensor algebra |
| §4.2 | ReflectionInvariantTheory Layers 2 and 3 | yes | yes |  |
| §5.1 | QuiverRepresentations Layer 0 (the unit §0.2 of this package) | the unit is in `additions/` | yes | C02; the roadmap in the folder `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations` |
| §5.3 | QuiverRepresentations Layer 0 (the unit §0.2 of this package) | the unit is in `additions/` | yes | C02; the roadmap in the folder `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations` |
| §5.4 | QuiverRepresentations Layer 0 (the unit §0.2 of this package) | the unit is in `additions/` | yes | C02; the roadmap in the folder `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations` |
| §5.6 | QuiverRepresentations Layer 0 (the unit §0.2 of this package) | the unit is in `additions/` | yes | C02; the roadmap in the folder `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations` |
| §5.7 | QuiverRepresentations Layer 0 (the unit §0.2 of this package) | the unit is in `additions/` | yes | C02; the roadmap in the folder `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations` |
| §5.2 | ZigzagPreprojective §6.1 | yes | yes | `d(a*) = ∂_a W` |
| §5.3 | DonaldsonThomasTheoryDictionary §4.2 | yes (open head) | yes | the Jacobi algebra `kQ/(∂_a W)` |
| §5.8 | ClusterAlgebras §1.1 | yes | yes | matrix mutation |
| §6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.2 | yes | yes |  |
| §6.1 | EnhancedDerivedSheaves E5:presentability.1 | yes | yes | Ind-completion |
| §6.1 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | constructible `D_c(𝒳, Λ)` on stacks |
| §6.1 | EtaleDualityAndPerverseSheaves Layer 2 | yes | yes | by heading |
| §6.2 | QuasicoherentSheavesOnPrestacks §2.1 and Layer 7 | yes (open head) | yes | equivariant objects as a limit |
| §6.2 | SchemeAndStackFoundations §§1.19, 1.21 | yes | yes |  |
| §6.2 | EnhancedDerivedSheaves E3.1 | yes | partly | C04 |
| §6.2 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes |  |
| §6.3 | SpringerResolutionAndCharacteristicCycles §8.5 | yes | yes | `Ch(M) ⊂ T*Y` |
| §6.3 | EtaleCohomologyFoundations §F.2.3 | yes | yes | local acyclicity |
| §6.3 | SchemeAndStackFoundations §§1.19, 1.22 | yes | yes |  |
| §6.4 | ReductiveGroups Layers 7, 7b | yes | yes |  |
| §6.4 | SchemeAndStackFoundations §1.21 | yes | yes |  |
| §6.4 | SpringerResolutionAndCharacteristicCycles §2.1 | yes | yes |  |
| §6.4 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes |  |
| §6.5 | MixedHodgeModulesAndIrregularHodgeTheory §2.3 | yes | yes | `δ_a ⋆ M` is the translate |
| §6.5 | FormalConnectionsOpers §§3.1, 3A.5 | yes | yes | loop groups, Grassmannian; not D-modules on them (R01) |
| §6.5 | GlobalShtukasAndFunctionFieldLanglands §1.7 | yes | yes | the `𝔾_m` Check is in §1.7, not §1.5 as filed |
| §6.5 | GeometricRepresentationCategories §1.1 | yes | yes | discrete group actions, comparison |
| §7.1 | FormalConnectionsOpers §§3.1, 3A.5 | yes | yes | by headings |
| §7.1 | GlobalShtukasAndFunctionFieldLanglands §§1.1, 1.7 | yes | yes | by headings |
| §7.1 | KloostermanSheavesAndBesselIsocrystals §1.3 | yes | yes | by headings |
| §7.1 | GeometricSatakeAndFusion §2.4 | yes | yes | by headings |
| §7.1 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | by headings |
| §7.2 | ReductiveGroups Layer 7b | yes | yes |  |
| §7.2 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes |  |
| §7.3 | GlobalShtukasAndFunctionFieldLanglands Layer 0 | yes | yes |  |
| §7.3 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes |  |
| §7.4 | NilpotentOrbits Layer 1 | yes | yes |  |
| §7.4 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes |  |
| §7.4 | GlobalShtukasAndFunctionFieldLanglands §0.1 | yes | yes |  |
| §7.5 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes | yes | tensor product of presentable categories |
| §7.5 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | tensor product of presentable categories |
| §7.6 | QuasicoherentSheavesOnPrestacks §2.2 | yes | yes |  |
| §7.6 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes |  |
| §7.6 | AutomorphicGaloisRepresentationsPartII AG2.6.13 | yes | yes |  |
| §7.7 | VirtualFundamentalClass §0.2 | yes | yes | dimension of a stack |
| §7.7 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | dimension of a stack |
| §7.8 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes | yes |  |
| §7.8 | EnhancedDerivedSheaves E5:presentability.1, .2 | yes | yes |  |
| §7.8 | LanglandsParameterStacks §§1.16, 1.17 | yes | yes |  |
| §7.9 | EnhancedDerivedSheaves E5:presentability.3 | yes | yes | Verdier quotients |
| §7.9 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | Verdier quotients |
| §7.10 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2, 7.4 | yes | yes | §7.4: classical quotient stacks |
| §7.10 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | §7.4: classical quotient stacks |

**Dependency check.** Output: `depcheck: 117 roadmaps, 535 edges, 0 problem(s)`. No UPWARD, no CYCLE.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary; QuasicoherentSheavesOnPrestacks` and `sections: 0 finding(s)`. None of the never-cite roadmaps is cited.

**Sources at their locators (the seeded sample).** §1.1: Lus03 §19.1 and Proposition 19.2 (b)–(e) say what is stated (`f_E` there). §1.5: Lus03 §20.15, with (a). §1.6: Lus14 §0.1 and BDT20 §1.2 refer to the partition; the recursive definition is Lus84 §4.2 (not read). §1.7: BDT20 §1.3. §3.3: Ruh22 Definition 1.6. §3.5: CS26 Definition 2.7, with Definition 2.5 and Lemma 2.6 (a)–(c). §3.6: Ruh22 Definition 1.8 and Remark 1.7. §4.1: EM10 §§2.2, 2.5. §5.4: DWZ08 Definition 4.2 and the paragraph after it. §5.5: DWZ08 Definition 4.3, Propositions 4.4, 4.5. §5.9: DWZ08 Definition 7.2. §5.11: the Conventions of RightEquivalenceOfFormalPowerSeries (open pull request, not in the merge order) define `H(f)` and `corank f = n − rank H(f)` as §5.11 says. §6.3: AGKRRV §§1.2.4, 1.2.9, E.2.6, E.5.4–E.5.6, F.6.1, F.6.3, F.8.1, H.1.2; FR25 §2.2.4; Bei16 §1.2. §6.5: AG15 §12.2.1 (compact generation, convolution preserves compacts); RY24 §1.3 (see R01). §7.10: AG15 §§10.1.1, 10.2.1, 10.2.5, Lemma 10.1.6, Proposition 10.3.8 (b), §10.4.3, Proposition 10.4.5; AGKRRV §4.1.1, Lemma 4.1.4, Example 4.1.5, Proposition 4.1.8. Beyond the sample: Lus03 §§10.3, 10.4, 20.1, 20.4, 20.6, 20.7, 20.14, 20.18; BDT20 §§3.4, 4.1, Definitions 4.2, 6.1, 6.6, Lemmas 6.3, 6.5, (6.4); Ruh22 Definitions 1.1, 1.2, 1.9, 1.11, Theorem 1.3, Lemma 1.4; EM10 Propositions 3.2, 3.5, Example 3.4; DWZ08 Definitions 2.1, 3.1, 4.1, 6.10, Theorem 4.6, (5.1), (5.2), Example 8.5; BW25 Notation 2.6, Definition 2.7, Remark 2.8, Definition 4.3, Remark 4.4, Theorem 4.5; AGKRRV §1.4.2; FR25 §§2.2.2, 2.2.3, 2.7.1, 5.2.1. All agree with the README.

**Duplication audit.** By object, in the pinned libraries and in every roadmap on main and at the open heads: Schur elements, generic degrees, `a`-invariants, families, rational Lusztig series, Jordan decomposition of characters, generalized Gelfand–Graev characters, character triples, the inductive conditions, rational Cherednik algebras, right-equivalence, completed Jacobian algebras, the spherical Hecke category, `Shv_Nilp`, restricted local systems, Whittaker coefficients, tempered parts. No second owner. The hits are other objects (an "abstract Schur element" of partitions in PSHAlgebras; coherent singular support on parameter stacks in LanglandsParameterStacks, which §7.8 cites; a bibliography entry in MacdonaldParkingFunctions). The package's `additions.json` has a record for each of the two planned statements.

Overlap check: read DonaldsonThomasTheoryDictionary, DeligneLusztigTheory, RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups, TannakaDualityForStacks, SpringerResolutionAndCharacteristicCycles, ModularCharactersAndBlocksPartII, KloostermanSheavesAndBesselIsocrystals; the uncompleted Jacobi algebra is DonaldsonThomasTheoryDictionary's and the completed one this roadmap's; geometric Lusztig series are DeligneLusztigTheory's and rational series this roadmap's; the Hecke algebra of a Weyl group is SpringerResolutionAndCharacteristicCycles' and its Schur elements this roadmap's; the Alperin–McKay predicate is ModularCharactersAndBlocksPartII's and the inductive conditions this roadmap's; the perverse Satake category is KloostermanSheavesAndBesselIsocrystals' and GlobalShtukasAndFunctionFieldLanglands' and the full spherical category this roadmap's; nothing has two owners.

Downstream use: the inductive McKay condition as Cabanes and Späth state their Theorem B (the filed entry), 6 clauses: Sylow subgroup and `Aut(X)_S` → Mathlib `Sylow`, `MulAut`; `Irr_{ℓ′}` → §3.4; the action on characters → ModularCharactersAndBlocksPartII §1.1; `X ⋊ Γ_χ` → Mathlib `SemidirectProduct`; `≥_c` → §3.2 on §3.1; equivariant bijection → §3.5.

Downstream use: "the reduced part of a quiver with potential is well defined, so mutation is" (the filed entries of Casals and Gao), 5 clauses: completed path algebra → the unit QuiverRepresentations §0.2; cyclic equivalence → §5.1 (`IsCyclicallyEquivalent`); right-equivalence and direct sum → §5.4 (`IsRightEquivalent`, `directSumPotential`); trivial and reduced → §§5.5, 5.6; existence and uniqueness → §5.7, written in Lean in the package's own file, where the attempt shows the binders it needs (finite vertex and arrow types, `2 ≠ 0` or no loops, `W^{(0)} = 0`, `W^{(1)}` a sum of commutators) and no hypothesis the README lacks.

Downstream use: "a category with a strong `G((t))`-action carries an action of `D(Gr_G)^{G[[t]]}` on its `G[[t]]`-invariants" (the filed entry of Raskin and Yang), 3 clauses: `D(Gr_G)^{G[[t]]}` → §7.1 with §6.2; invariants → §6.2; strong `G((t))`-action → no provider (R01).

Filed text: 28 sections compared; departures: none. The two changed statements are the rows `corrected: F02` (reduced part: the hypothesis `W^{(1)} = 0` and the loop case as a target) and `corrected: F03` (zero singular support is `QLisse`) of the repair reports under `reports/`, and both corrections are right: one loop with `W = x` has no splitting, and `IndLisse(ℙ¹)` is not `QLisse(ℙ¹)`. The Check locator GlobalShtukasAndFunctionFieldLanglands §1.5 → §1.7 is a plain slip corrected (the Check stands in §1.7). The filed rule that `Suggested.lean` declares definitions and short Checks is carried as the headline statements only, as this stage requires.

Source independence: 31 passages compared with 12 sources (Lus03, BDT20, Ruh22, CS26, EM10, DWZ08, BW25, AGKRRV, AG15, RY24, FR25, Lus14), none shared beyond what the mathematics forces (the clauses of CS26 Definition 2.7 and BDT20 Definition 6.1, and the nine words naming the functors of AGKRRV §1.4.2); largest share DWZ08, about 50 of 280 source citations; contents compared with DWZ08: independent (only Layer 5 draws on it; its twelve sections regroup DWZ08 §§2–8 with BW25, §5.9 stands before §5.10 against the source's order, §§5.11–5.12 are not in it, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is forced by the *Needs:* lines).

Research link: the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025) and Færgeman and Raskin (2025) state their main theorems; rests on the filed text and on the sources read.

Scope: mainstream mathematics — headline theorems are in Lusztig, CRM Monograph Series 18 (AMS, 2003), Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008) and Brown–Wemyss, Forum Math. Pi 13 (2025); venues as given by the manifest's DOIs and the README, not opened at the publishers.

## Not verifiable

- Lus84 (§§4.1, 4.2), DM20 (§11.5, Definition 11.1.10), GM20 (Definition 1.5.17, Theorem 2.6.22) and Car85 (Chapter 4) are recorded as uncertified: the recursive definition of families and the general existence of Jordan decompositions were checked on instances only.
- The published versions of the sources: every text read is the arXiv version the manifest records.
- Whether a provider exists for the Betti context of §6.1 (first question above).

## Source issues

- **Misprint** in Lus03 at §20.15, proof of the transitivity formula (a): the source says the inequality `a_{E″} ≤ a_{E′} ≤ a_E` holds by 2.10(a); it should be 20.14(a); affects nothing.
- **Misprint** in AGKRRV at §H.1.2: the source says `F ∈ Shv(F)` and speaks of irreducible components of constructible sub-objects; it should be `F ∈ Shv(Y)` and the components of the singular supports of those sub-objects; affects nothing.

## For the human reviewers

- §5.7 states the splitting theorem with loops, over any field of characteristic other than 2 and any finite quiver, as this roadmap's own target; the refereed sources read state it without loops (DWZ08, Theorem 4.6) and for one vertex over `ℂ` (BW25, Theorem 4.5).
- AGKRRV, GLC1, EM10, DG16, Gec17 and FGV01 are listed in the References as arXiv preprints; the venues on the `Scope:` line come from the manifest's DOIs.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dc1b38f04d8ae902121f239c0aec536bdd01997b", "job": "REV-PKG-RepresentationTheoryOfGroupsAndAlgebrasDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
