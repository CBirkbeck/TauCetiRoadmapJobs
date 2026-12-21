# Review of WeaklyGroupTheoreticalCompositionSeries (pull request #6976 at 79d20c6)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings. Section 0.5 now plans, as a local target, the tensor and rigid structure on finite-dimensional modules over a Hopf algebra, which the pinned Tau Ceti already has and QuantumGroups §8.5 owns; and ten sections use FusionArithmeticAndLifting or ExactSequencesOfTensorCategories without listing them on their `*Needs:*` lines, although those names are now accepted there. The three findings of the previous review are all repaired, and the mathematics of the new existence statement in §0.4 and of its use in 2.1 is sound. There are one small correction and two format notes, none blocking; one point is left for a human.

## R01 (P2) — Section 0.5 plans the monoidal and rigid category of finite-dimensional Hopf modules, which Tau Ceti already has

Section 0.5 says (lines 241–256) "Construct here the fusion-category structure on the actual category `Rep_k(H)`": tensor product through `Δ`, the counit module as unit, "prove the associativity and unit coherence", both duals with evaluation, coevaluation and triangle identities, and bijectivity of the antipode from finite dimensionality. An implementer would build a second copy of an existing carrier. At the pin, `TauCeti.FiniteHopfModuleCat k H` is the category of left `H`-modules finite-dimensional over `k`, with `TauCeti.FiniteHopfModuleCat.instMonoidalCategory` (and its `MonoidalLinear` instance) in `TauCeti/Algebra/Category/FiniteHopfModuleCat/Monoidal.lean`, `instRightRigidCategory` in `RightRigid.lean`, and `rigidCategory` (left duals through `S⁻¹`, given bijectivity) in `Rigid.lean`; the Larson–Sweedler theorem is `antipode_bijective` in `TauCeti/Algebra/HopfAlgebra/Frobenius.lean`. On main, QuantumGroups §8.5 states this category and HopfologicalAlgebra §1.2 the bijectivity.

The smallest change: replace the construction sentences by a citation of these declarations (and QuantumGroups §8.5), and keep as the local target only what is new: for `H` semisimple over the algebraically closed characteristic-zero field, this category is finite and semisimple with simple split unit, hence fusion. List the declarations in "Exact supplier contracts", and adjust the last bullet there and the "Owned here" line of the scope section ("Hopf fusion-category carrier") accordingly.

## R02 (P2) — Ten sections use the two open suppliers but do not list them on their `*Needs:*` lines

The project schedules from the `*Needs:*` lines. Sections 0.1, 0.2, 0.3, 0.4, 2.2, 2.3 and 3.1 take extension towers, the predicates or their closure from FusionArithmeticAndLifting §§0.1–0.2, and 0.5, 1.1 and 3.2 take normality, tensor kernels or Hopf exact sequences from ExactSequencesOfTensorCategories; each says so in a prose sentence ("…come from `FusionArithmeticAndLifting` §0.1; see "Exact supplier contracts"", line 99) and none lists it as a need. So no edge to either supplier exists for scheduling or for the merge order, and nothing but the description's dependency block keeps this roadmap behind them. When the previous round was written a name outside the tree was refused on these lines; that is no longer so. I tried it on a copy: with the ten items below added, the section check reads both roadmaps at the heads of the pull requests that add them and reports no finding, and the dependency check reports no problem.

The smallest change: add to the `*Needs:*` lines — 0.1: `FusionArithmeticAndLifting §0.1`; 0.2: `FusionArithmeticAndLifting §§0.1–0.2`; 0.3, 0.4, 2.2, 2.3, 3.1: `FusionArithmeticAndLifting §0.2`; 0.5 and 3.2: `ExactSequencesOfTensorCategories §1.3`; 1.1: `ExactSequencesOfTensorCategories §§0.1–0.2, 1.1`. The prose sentences that stand in for them can then go.

## C01 — The duals of 0.5 are described as a "left action" and a "right action"

Line 251: "the usual vector-space dual with antipode-induced left action and inverse-antipode-induced right action". Both duals are left `H`-modules; what the cited Corollary 5.3.7 of [EGNO] gives is the left dual through `S` and the right dual through `S⁻¹`. In the library's convention the names are the other way round: the dual through `S` is the right dual of `instRightRigidCategory`, the one through `S⁻¹` the left dual of `rigidCategory`. Say which dual carries which antipode and in whose convention (this sentence shrinks to a citation under R01).

## N01 — Wording that narrates

"Full completion includes all original …" (line 570), "`Suggested.lean` retains …" (line 577) and "cannot yet be stated" (line 580) describe the text's history or a moment in time; the closing sentence of 3.2 (line 526) repeats the one before it.

## N02 — Two `Source:` lines in 0.1 and in 2.1, and an unnumbered locator

Sections 0.1 (lines 84, 106) and 2.1 (lines 424, 429) each carry two source lines; one would do. The "introduction's theorem on exact factorizations" of [GT-Hopf] is its Theorem 1.3.

## Verified sound

Previous findings at this head. R01 (the fusion category under the common smaller term): repaired — §0.4 now states "for any fusion category `C`, finite group `G` and Tannakian `E⊆Z(C)` … construct a fusion category `D₀`, a fusion category `C′` with a specified faithful `G`-grading … and a braided equivalence `(E′)_G≃Z(D₀)`", and 2.1 uses "the existence theorem of §0.4 for the generated Tannakian category `J≃Rep(G×L)`", with `D₀` weakly group-theoretical by Morita invariance and closure under fusion subcategories. R02 (compiled Python files): repaired — the pull request changes nothing outside the roadmap folder. R03 (second definition of normal Hopf subalgebras): repaired — "Consume the normal Hopf-subalgebra, normal Hopf-ideal and Hopf quotient/cokernel carriers from `ExactSequencesOfTensorCategories` §1.3 … Do not introduce a second adjoint-normality predicate or quotient carrier." C01 repaired (0.3 no longer cites FusionExtensionsAndBrauerPicard §1.1); C02 repaired (description rewritten); C03 repaired (`core = true`); N01 repaired (no pull-request numbers); N02 repaired (source lines separated). The question on the `Rep(H)` carrier was answered by a local construction, which is R01 above.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 composition iff factors simple (Natale Lemma 3.2, Prop 2.1) | `Vect ⊊ Vec_{ℤ/2}`; `G=ℤ/4`, `ker q=ℤ/2` | one factor `ℤ/2`; neutral part `Vec_{ℤ/2}`, factors `ℤ/2, ℤ/2` | true; trivial steps excluded | none |
| 0.2 central series, length zero iff `Vect` (Def 3.5) | `n=0`; `n≥1`, `|Gᵢ|≥2` | `FPdim=1`; `FPdim(Cᵢ)=|Gᵢ|·FPdim(Cᵢ₋₁)≥2` | true | none |
| 0.3 induced central series (Remark 3.6) | `Vec_{ℤ/2}` over `Vect` | `E=⟨e⟩` in `Z(Vec_{ℤ/2})`, `E′=E`, `(E′)_G=Vect` | true | none |
| 0.4 equivalence for given `D` (ENO Thm 1.3) | `G=1` | Morita equivalent iff centres braided equivalent | matches source | none |
| 0.4 existence of `D₀` (ENO Prop 2.9(i),(ii)) | `A` regular algebra of `E`, summand `Aᵢ` of its image in `C`; `Y∈E` of dimension `d` | `Y⊗A≅A^d`, so `Y⊗Aᵢ≅(Y⊗A)⊗_A Aᵢ≅Aᵢ^d`: `E` maps to multiples of the unit of `Aᵢ`-bimodules | route sound; 2.9(i) then gives the grading | none |
| 0.4 `D₀` weakly group-theoretical | `D₀=C′ₑ⊆C′`, `C′∼C` | FusionArithmeticAndLifting §0.2 states Morita invariance and closure under fusion subcategories | true | R02 (needs line) |
| 0.5 Hopf factors (HopfJH Def 1.1, Thm 1.2) | `kG`, `k^G`; `H=k` | group algebras, dual group algebras of the factors of `G`; reduced: empty | consistent with stated convention | none |
| 0.5 `Rep_k(H)` tensor and rigid (EGNO Cor 5.3.7, Prop 5.3.15) | pinned library | `FiniteHopfModuleCat`: monoidal, right rigid, rigid given bijective `S`; Larson–Sweedler proved | already in Tau Ceti | R01, C01 |
| 0.5 grading idempotents (GN Thm 3.8 and proof) | `H=k^G` | `p_g=δ_g`, `Δ(δ_g)=Σ_{ab=g}δ_a⊗δ_b`, `S(δ_g)=δ_{g⁻¹}` | true | none |
| 0.6 cocycle `ω` | `a,b,c∈F`; `a,b,c∈Γ` | `τ_c(1,1)σ_1(b,c)=1`; `τ_1(a,b)σ_a(1,1)=1` | restrictions trivial | none |
| 1.1 (Prop 4.2, Lemma 2.3) | `Z(Vec_{ℤ/2})`, `E=⟨e⟩`, `D=⟨m⟩` | `m∉E′`, `F(m)` in degree 1, not in neutral part | consistent | none |
| 1.2 (Lemma 4.1) | `Z(Vec_{ℤ/p})`, `E={(0,χ)}`, `K={(a,0)}` | both neutral parts `Vect` | true | none |
| 1.3 (Lemma 4.3) | `L=1`; `L=G₁` | both sides `B_{G₁}⁰` | true | none |
| 1.4 (Lemma 2.4, Prop 2.5) | `E∩D_e=Vect` | `FPdim E_h=1`, `E` pointed, `H` cyclic of prime order, normal | true | none |
| 2.1 common refinement (proof of Thm 4.4) | `C=Vec_{ℤ/6}`, `G=ℤ/3`, `L=ℤ/2` | `J=Rep(ℤ/6)`, `D₀=Vect`, `r=0`, `n=m=2` | true; `D₀` now provided by 0.4 | none |
| 2.2 Jordan–Hölder (Thm 4.4) | `Rep(S₃)`, `Vec_{S₃}`; `Vec_{ℤ/4}` | `{ℤ/2,ℤ/3}` both; `{ℤ/2,ℤ/2}` | true | R02 (needs line) |
| 2.3 solvable iff prime cyclic factors; central-step length | `Rep(S₃)`; `Rep(A₅)`; `Vec_{ℤ/4}` over `Vec_{ℤ/2}` | solvable; `{A₅}`, not solvable; `1+1=2` | true | R02 (needs line) |
| 3.1 additivity (Cor 5.1) | `Rep(S₃)=(Vec_{ℤ/3})^{ℤ/2}`; `G=1` | `{ℤ/2}+{ℤ/3}`; `0+ℓ(D)` | true; widening to weakly group-theoretical `D` stated as such | R02 (needs line) |
| 3.2 (Cor 5.2–5.3, Ex 5.4) | `n=5`; `n=6`; `kA₅` vs `k^{A₅}` | `{A₅,ℤ/2}` vs Hopf length `4+1=5`; `{A₆,ℤ/2}` vs `2+Ω(6)=4`; `Rep(A₅)` not nilpotent, `Vec_{A₅}` is | as stated; nilpotence needed | none |
| 3.3 (opening of §5.4, Cor 5.5–5.6) | `Vec_{ℤ/2}` | `Z` has `FPdim 4`, pointed on `(ℤ/2)²`: `{ℤ/2,ℤ/2}`, `2·1=2` | true | none |
| `FactorProfile`, `ofGroupCompositionSeries_eq` | elaboration; reading the proofs | three theorems proved and marked as sanity checks; docstring names §§2.2, 2.3, 3.1, 3.3 as not statable | consistent with README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FusionExtensionsAndBrauerPicard §2.1 | yes | yes | components of a faithful grading |
| 0.1 | ConcreteFusionCategories §§0.1, 4.1 | yes | yes | `Vec_G^ω`, group-theoretical categories |
| 0.1 (prose) | FusionArithmeticAndLifting §0.1 | yes, open head | yes | "Define extension towers"; not on the needs line (R02) |
| 0.2 | TensorMoritaAndCentres §§3.1–3.3 | yes | yes | |
| 0.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 0.2 | BraidedFusionAndModularData §0.1 | yes | yes | centralizer |
| 0.2, 0.3, 0.4, 2.2, 2.3, 3.1 (prose) | FusionArithmeticAndLifting §0.2 | yes, open head | yes | predicates; closure under Morita equivalence, extensions, equivariantizations, fusion subcategories; R02 |
| 0.3 | TensorMoritaAndCentres §§2.2, 3.2–3.3 | yes | yes | |
| 0.4 | TensorMoritaAndCentres §§2.2, 3.1–3.3 | yes | yes | |
| 0.4 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 0.4 | FusionExtensionsAndBrauerPicard §2.1; BraidedFusionAndModularData §0.1 | yes | yes | |
| 0.5 | FusionExtensionsAndBrauerPicard §2.1; ConcreteFusionCategories §0.1 | yes | yes | gradings; pointed case |
| 0.5, 3.2 (prose) | ExactSequencesOfTensorCategories §1.3 | yes, open head | yes | normal Hopf subalgebras, ideals, cokernels, exact sequences; R02 |
| 0.6 | ConcreteFusionCategories §§0.1, 4.1; TensorMoritaAndCentres §§1.1–1.2, 2.2 | yes | yes | |
| 1.1 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2; BraidedFusionAndModularData §0.1 | yes | yes | |
| 1.1 (prose) | ExactSequencesOfTensorCategories §§0.1–0.2, 1.1 | yes, open head | yes | normality, kernel, `Rep(G)→C^G→C`; R02 |
| 1.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2; BraidedFusionAndModularData §0.1 | yes | yes | |
| 1.3 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2; FusionExtensionsAndBrauerPicard §4.1 | yes | yes | |
| 1.4 | TensorGroupActionsAndEquivariantization §§3.1–3.2; FusionExtensionsAndBrauerPicard §§2.1, 4.1 | yes | yes | |
| 2.1 | BraidedFusionAndModularData §0.1 | yes | yes | |
| 2.2 | TensorMoritaAndCentres §§2.2, 3.2–3.3 | yes | yes | |
| 2.3 | TensorMoritaAndCentres §2.2 | yes | yes | |
| 3.1 | TensorGroupActionsAndEquivariantization §§1.1, 1.3; FusionExtensionsAndBrauerPicard §4.2 | yes | yes | crossed product, Morita comparison |
| 3.2 | ConcreteFusionCategories §§0.1, 4.1 | yes | yes | |
| 3.3 | PivotalSpherical §§6.4, 11.1–11.4; TensorMoritaAndCentres §§3.1–3.3; QuasiHopfAlgebrasAndTwists §4.2 | yes | yes | |
| Scope | BraidedFusionWittAndCores §4.3 | yes, open head | yes | named as not owned here |

- Source locators checked against the text this round: Natale (arXiv v2) Proposition 2.1, Lemmas 2.3–2.4, Proposition 2.5, Definition 3.1, Lemma 3.2, Remark 3.3, Example 3.4, Definition 3.5, Remark 3.6, Lemmas 4.1, 4.3, Proposition 4.2, Theorem 4.4, §§5.1–5.4 with Corollaries 5.1–5.6 and Example 5.4; ENO Theorem 1.3, Proposition 2.9, Lemma 3.4, Proposition 4.2 and the proof in §3; EGNO Definitions 1.8.5–1.8.6 (pp. 9–10), 4.1.1 (p. 65), Corollary 5.3.7 (p. 95), Proposition 5.3.15 (pp. 96–97); HopfJH Definition 1.1, Theorem 1.2, Example 4.7; GN Theorem 3.8; GNN Theorem 3.5, Corollary 3.7; GT-Hopf Theorem 1.3.
- Library declarations opened at the pin: `TauCeti.GroupCompositionSeries.jordan_holder`, `.card_factors`, `.factors_eq`, `.extension`, `TauCeti.compositionFactors`, `TauCeti.compositionLength` (`TauCeti/GroupTheory/CompositionSeries/JordanHolder.lean`), `TauCeti.IsoClass` (`TauCeti/Algebra/Category/Grp/FiniteGrp.lean`), `TauCeti.FiniteHopfModuleCat` with its monoidal, right-rigid and rigid structures, `antipode_bijective` (`TauCeti/Algebra/HopfAlgebra/Frobenius.lean`). No fusion-category, Tannakian-subcategory or de-equivariantization carrier at the pins.
- Cross-roadmap citations resolved: 26 rows above, headings on main for all; text opened this round for FusionArithmeticAndLifting §§0.1–0.2, ExactSequencesOfTensorCategories §§0.1, 1.1, 1.3, ConcreteFusionCategories §4.1, FusionExtensionsAndBrauerPicard §2.1, QuasiHopfAlgebrasAndTwists §1.2, QuantumGroups §8.5, HopfologicalAlgebra §§1.2, 2.1.
- Dependency check: `depcheck: 63 roadmaps, 224 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Both give the same result on the copy with the ten needs of R02 added.
- Elaboration of `Suggested.lean`: no error, no warning, no `sorry`; the five elaborated types agree with the README (no section variables involved). The automatic checks all passed.
- Downstream use: Jordan–Hölder theorem 2.2 (README summary), 7 clauses: fusion category over `k` → PivotalSpherical; weakly group-theoretical → FusionArithmeticAndLifting §0.2; central step → 0.2 with TensorGroupActionsAndEquivariantization §3.2 and BraidedFusionAndModularData §0.1; simple factors → Mathlib `IsSimpleGroup`; equivalence of factor families → 0.2, `Multiset TauCeti.IsoClass`; existence of a series → 0.3, 0.4; induction through the common smaller term → 0.4 existence statement, 1.3, 2.1.
- Downstream use: additivity 3.1, 3 clauses: profile → 2.2; extension as a central step → 0.4, 2.3; equivariantization Morita equivalent to the crossed product → TensorGroupActionsAndEquivariantization §1.3. Twisted-double criterion 3.3, 2 clauses: `Rep(D^ω(G)) ≃ Z(Vec_G^ω)` → QuasiHopfAlgebrasAndTwists §4.2; Morita invariance → 2.2 with TensorMoritaAndCentres §3.3.

Overlap check: read FusionArithmeticAndLifting, ExactSequencesOfTensorCategories, BraidedFusionWittAndCores, WeaklyGroupTheoreticalBraidImages, FiniteGroupDoubleSubcategories, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization; shared: the tensor and rigid category of finite-dimensional Hopf modules, owner Tau Ceti and QuantumGroups §8.5 (R01); extension towers and the predicates, owner FusionArithmeticAndLifting §§0.1–0.2, and normal Hopf subalgebras and exact sequences, owner ExactSequencesOfTensorCategories §1.3, both consumed here; nothing else. Hopf composition series, matched pairs and bicrossed products, and the central-step theorem have no other owner on main or at those heads.

Source independence: 12 passages compared with 6 sources, none shared beyond formulas and standard terms; largest share Natale (arXiv:1506.00250), 21 of about 36 locators; contents compared with Natale: Layer 0 joins its §§2.1 and 3 with material of five other texts, Layer 1 joins §2.3 with the lemmas of §4, Layer 2 joins Theorem 4.4 with the opening of §5; the order is forced by the `*Needs:*` lines of 2.1 and 3.1–3.3: independent.

Research link: the headline is Natale's Jordan–Hölder theorem (Math. Z. 283, 2016) for the weakly group-theoretical categories of Etingof–Nikshych–Ostrik (Adv. Math. 226, 2011); its factors give a necessary condition for braided equivalence of twisted doubles. Rests on the source, §§1 and 5.

Scope: mainstream mathematics — headline targets are in S. Natale, Mathematische Zeitschrift 283 (2016), 367–379 (venue verified in Crossref in an earlier round; text read on arXiv); notions from Etingof–Nikshych–Ostrik, Adv. Math. 226 (2011), per the source's bibliography. No cited author is the pull request's author. No carrier at the pins; suppliers are roadmaps on main.

## Not verifiable

- The 3-cocycle identity for the Kac cocycle of 0.6 was not computed in general; only its formula's two restrictions. The nine displayed formulas of 0.6 were compared with GT-Hopf §3 in the previous round and the section's statement is unchanged since; they were not compared again.
- The results Natale's proofs import (Drinfeld–Gelaki–Nikshych–Ostrik Theorem 5.11, Corollary 4.31, Lemma 4.32; Müger Proposition 7.7) were read only as she quotes them.
- The numbering of the published versions against the arXiv versions cited was not compared.
- The section pointers into [EGNO] in the reference list that carry no statement (§§4.14, 7.12, 8.20, 9.6–9.8) were not opened.

## Source issues

- **Gap** in Natale at Definition 3.1 and Lemma 3.2, printed p. 7: the source allows non-strict inclusions and arbitrary factor groups, so a trivial step refines any series; it should be that factor groups are nontrivial; affects a stated result.
- **Misprint** in Natale at Definition 3.5, printed pp. 8–9: the source says equivalence is a bijection of the index sets starting at 0; it should be a bijection of the steps 1 to n with 1 to m; affects nothing.
- **Misprint** in Natale at the proof of Theorem 4.4, printed p. 11: the source says the neutral part for `L` is the centre of the term of index n−1 of the second series; it should be index m−1; affects nothing.
- **Error** in Natale at the proof of Theorem 4.4, printed p. 12: the source says the common smaller term has r ≥ 1 composition factors; it should be r ≥ 0, since that term can be trivial; affects nothing.
- **Gap** in Natale at the proof of Theorem 4.4, printed pp. 11–12: the source says the common de-equivariantized term has a central series, without giving a fusion category of which it is the centre; it should be supplied by an existence form of the extension theorem; affects the proof.
- **Misprint** in Natale at §5.1 and Corollary 5.1, printed p. 12: the source says `D` is group-theoretical; it should be weakly group-theoretical, which is what the proof uses; affects nothing.
- **Error** in Natale at Example 5.4, printed p. 14: the source says, for n ≥ 5, the Hopf factors include the dual group algebra of the alternating group on n−1 letters; it should be n ≥ 6; affects nothing.

## For the human reviewers

- The two suppliers FusionArithmeticAndLifting and ExactSequencesOfTensorCategories are open pull requests of the same author; until R02 is repaired they are named in prose and in the description's dependency block only (README lines 44–49), so the merge order rests on that block.
