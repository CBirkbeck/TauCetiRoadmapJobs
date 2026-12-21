# Review of WeaklyGroupTheoreticalCompositionSeries (pull request #6976 at aa399cc)
**Verdict:** needs changes

**Summary.** Changes are needed: one finding. Section 0.4 asks for a composition series of `D₀` "using §0.3", while §0.3 needs §0.4, so the two sections cannot be scheduled in either order and the `*Needs:*` line of 0.4 hides the loop; one sentence moves to settle it. Both findings of the previous review are repaired (§0.5 now consumes the native Hopf-module category; the ten `*Needs:*` lines name the two open suppliers), and the mathematics of every section agrees with its sources. There is one small correction and no format note; nothing new is left for a human beyond the merge dependency on the two open suppliers.

## R01 (P2) — Section 0.4 uses §0.3, and §0.3 needs §0.4: a cycle between two sections that the `*Needs:*` line of 0.4 does not show

Work is scheduled section by section from the `*Needs:*` lines. Section 0.4 says (lines 181–183) "Construct a composition series for `D₀` using §0.3. These witnesses supply the common smaller category and its series in §2.1." Section 0.3 lists "§§0.1–0.2, 0.4" (line 145) and rests on the extension-to-central-step theorem of 0.4. So 0.4 as written cannot be finished before 0.3, and 0.3 cannot start before 0.4. The line of 0.4 (line 202) lists no section of this roadmap, which is why no check reports it: on a copy with `§0.3` added to that line, the section check prints `CYCLE: …0.3 -> …0.4 -> …0.3`.

The mathematics is not circular: the two theorems of 0.4 need nothing from 0.3, and only this one corollary sentence does. Section 2.1 already takes the step itself ("so §0.3 provides its composition series and factors `S₁,…,Sᵣ`", lines 406–407) and lists §§0.2–0.4. The smallest change is to drop the construction from 0.4, for instance: "…closure from `FusionArithmeticAndLifting` §0.2. These witnesses supply the common smaller category of §2.1." The series is then built where it is used, and the `*Needs:*` line of 0.4 is complete as it stands.

## C01 — Section 3.3 uses closure of the weakly group-theoretical class under Deligne products and centres without listing its supplier

For the factor profile of `C ⊠ D` and of `Z(C)` to exist (lines 516–520), both must be weakly group-theoretical. That is the closure "under tensor products, opposites, centres" of FusionArithmeticAndLifting §0.2 (read at the head of the pull request that adds it). The `*Needs:*` line of 3.3 (lines 527–528) does not list it, and the supplier contract (line 609) says it is "Consumed by §§0.1–0.4, 2.2–2.3 and 3.1". The edge exists through §§2.2–2.3, so nothing is mis-ordered. Adding `FusionArithmeticAndLifting §0.2` to the line of 3.3, and `3.3` to the contract's list, makes the use visible.

## Verified sound

Previous findings at this head. R01 (§0.5 planned the monoidal and rigid category of finite-dimensional Hopf modules): repaired — "Use the native category `TauCeti.FiniteHopfModuleCat k H` … Consume these carriers, coherence, evaluation, coevaluation and triangle identities rather than constructing them again", with the local target reduced to "prove that this native category is finite, split semisimple and has simple split tensor unit, hence is fusion"; the scope and contract bullets follow. R02 (ten sections without the two open suppliers on their `*Needs:*` lines): repaired — 0.1 lists `FusionArithmeticAndLifting §0.1`; 0.2 `§§0.1–0.2`; 0.3, 0.4, 2.2, 2.3, 3.1 `§0.2`; 0.5 and 3.2 `ExactSequencesOfTensorCategories §1.3`; 1.1 `§§0.1–0.2, 1.1`. C01 (which dual carries which antipode): repaired — "Its right dual through `S` … its left dual through `S⁻¹` … Both dual objects are left `H`-modules. These are the library's left/right names; [EGNO] Corollary 5.3.7 uses the opposite dual naming", which is what the pin and EGNO p. 95 show. N01, N02: repaired (the heading and its paragraph reworded; one source line each in 0.1 and 2.1; "[GT-Hopf] Theorem 1.3").

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 composition iff factors simple (Natale Prop 2.1, Def 3.1, Lemma 3.2) | `Vect ⊊ Vec_{ℤ/2}`; `G=ℤ/4`, `N=ℤ/2` | one factor `ℤ/2`; `C_N=Vec_{ℤ/2}`, factors `ℤ/2, ℤ/2` | true; trivial steps excluded by convention | none |
| 0.2 central series; length zero iff `Vect` (Def 3.5) | `n=0`; `n≥1`, `|Gᵢ|≥2` | `FPdim=1`; `FPdim(Cᵢ)=|Gᵢ|·FPdim(Cᵢ₋₁)≥2` | true | none |
| 0.3 induced central series (Remark 3.6) | `Vec_{ℤ/2}` over `Vect` | `E=⟨e⟩⊂Z(Vec_{ℤ/2})`, `E′=E`, `(E′)_G=Vect=Z(Vect)` | true | none |
| 0.4 equivalence for given `D` (ENO Thm 1.3) | `G=1` | Morita equivalent iff centres braided equivalent (ENO Thm 3.1) | matches source | none |
| 0.4 existence of `D₀` (ENO Prop 2.9(i),(ii)) | `G=1`; `Y∈E` of dimension `d`, `A` regular algebra | `D₀=C`; `Y⊗A≅A^d`, so `E` goes to multiples of the unit of bimodules | route sound | none |
| 0.4 series for `D₀` "using §0.3" | needs graph | 0.3 needs 0.4 (line 145); 0.4 uses 0.3 (line 182); copy with `§0.3` listed: CYCLE | hidden cycle | R01 |
| 0.5 Hopf factors (HopfJH Def 1.1, Thm 1.2, Ex 4.6) | `kG`, `k^G`; `H=k` | group algebras, dual group algebras of factors of `G`; reduced family empty | consistent with stated convention | none |
| 0.5 native category is fusion | `H=k`; `H=kG` | `Vect`; `Rep(G)`, rigid by `rigidCategory hS`, `hS` from `antipode_bijective` | true; carriers exist at the pin | none |
| 0.5 grading idempotents (GN Thm 3.8, proof) | `H=k^G` | `p_g=δ_g`, `Δ(δ_g)=Σ_{ab=g}δ_a⊗δ_b`, `S(δ_g)=δ_{g⁻¹}` | true | none |
| 0.6 matched pair, cocycle conditions, `ω` (GT-Hopf (3.1)–(3.12)) | each formula against the source; `a,b,c∈F`; `a,b,c∈Γ` | six identities agree up to renaming `s↔t`; `τ_c(1,1)σ_1(b,c)=1`; `τ_1(a,b)σ_a(1,·)=1` | true; restrictions trivial | none |
| 0.6 basis formulas (HopfJH Ex 5.15) | product and coproduct | `δ_{s◁x,t}σ_s(x,y)`; `Σ_{ab=s}τ_x(a,b)(δ_a#(b▷x))⊗(δ_b#x)` | agree with source | none |
| 1.1 (Prop 4.2, Lemma 2.3) | `Z(Vec_{ℤ/2})`, `E=⟨e⟩`, `D=⟨m⟩` | `D∩E=Vect`, `m∉E′`, `F(m)` in degree 1 | consistent | none |
| 1.2 (Lemma 4.1) | `Z(Vec_{ℤ/p})`, `E={(0,χ)}`, `K={(a,0)}` | `E∩K=Vect`, `K∩E′=Vect`; both neutral parts `Vect` | true | none |
| 1.3 (Lemma 4.3) | `L=1`; `L=G₁` | `B_{G₁}⁰` on both sides in each case | true | none |
| 1.4 (Lemma 2.4, Prop 2.5) | `E∩D_e=Vect` | `FPdim E_h=1`, `E` pointed, `H` cyclic of prime order, normal | true | none |
| 2.1 common refinement (proof of Thm 4.4) | `C=Vec_{ℤ/6}`, `G=ℤ/3`, `L=ℤ/2` | `J=Rep(ℤ/6)`, `D₀=Vect`, `r=0`, `n=m=2` | true; `r=0` allowed | none |
| 2.2 Jordan–Hölder (Thm 4.4) | `Rep(S₃)`, `Vec_{S₃}`; `Vec_{ℤ/4}` | `{ℤ/2,ℤ/3}` for both; `{ℤ/2,ℤ/2}` | true | none |
| 2.3 solvable iff prime cyclic factors; central-step length | `Rep(S₃)`; `Rep(A₅)`; `Vec_{ℤ/4}` over `Vec_{ℤ/2}` | solvable; `{A₅}`, not solvable; `1+1=2` | true | none |
| 3.1 additivity (Cor 5.1) | `Rep(S₃)=(Vec_{ℤ/3})^{ℤ/2}`; `G=1` | `{ℤ/2}+{ℤ/3}`; `0+ℓ(D)` | true; widening to weakly group-theoretical `D` said to be one | none |
| 3.2 (Cor 5.2–5.3, Ex 5.4) | `n=5`; `n=6` | categorical `{A₅,ℤ/2}`, Hopf length `4+1=5`; `{A₆,ℤ/2}`, Hopf length `2+Ω(6)=4` | as stated | none |
| 3.3 (opening of §5.4, Cor 5.5–5.6) | `Vec_{ℤ/2}` | `Z` pointed on `(ℤ/2)²`: `{ℤ/2,ℤ/2}`, `2·1=2` | true; closure input unlisted | C01 |
| `FactorProfile`, `ofGroupCompositionSeries_eq` | elaboration; reading the proofs | three theorems proved, marked sanity checks; docstring names §§2.2, 2.3, 3.1, 3.3 as not statable | consistent with README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FusionArithmeticAndLifting §0.1 | yes, open head | yes | "Define extension towers", dimension multiplication |
| 0.1 | FusionExtensionsAndBrauerPicard §2.1 | yes | yes | components of a faithful grading |
| 0.1 | ConcreteFusionCategories §§0.1, 4.1 | yes | yes | `Vec_G^ω`, group-theoretical categories |
| 0.2 | FusionArithmeticAndLifting §§0.1–0.2 | yes, open head | yes | towers; weakly group-theoretical predicate |
| 0.2 | TensorMoritaAndCentres §§3.1–3.3 | yes | yes | |
| 0.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 0.2 | BraidedFusionAndModularData §0.1 | yes | yes | centralizer |
| 0.3 | FusionArithmeticAndLifting §0.2 | yes, open head | yes | nilpotent predicate, Morita invariance |
| 0.3 | TensorMoritaAndCentres §§2.2, 3.2–3.3 | yes | yes | |
| 0.4 | FusionArithmeticAndLifting §0.2 | yes, open head | yes | closure under fusion subcategories and Morita equivalence |
| 0.4 | TensorMoritaAndCentres §§2.2, 3.1–3.3 | yes | yes | |
| 0.4 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 0.4 | FusionExtensionsAndBrauerPicard §2.1; BraidedFusionAndModularData §0.1 | yes | yes | |
| 0.5 | ExactSequencesOfTensorCategories §1.3 | yes, open head | yes | normal Hopf subalgebras, ideals, cokernels, strict exactness; bijective antipode holds in finite dimension |
| 0.5 | QuantumGroups §8.5 | yes | yes | `FiniteHopfModuleCat`, its monoidal structure, right duals, `rigidCategory` |
| 0.5 | HopfologicalAlgebra §1.2 | yes | yes | `antipode_bijective` |
| 0.5 | FusionExtensionsAndBrauerPicard §2.1; ConcreteFusionCategories §0.1 | yes | yes | |
| 0.6 | ConcreteFusionCategories §§0.1, 4.1; TensorMoritaAndCentres §§1.1–1.2, 2.2 | yes | yes | |
| 1.1 | ExactSequencesOfTensorCategories §§0.1–0.2, 1.1 | yes, open head | yes | normality, kernel, `Rep(G)→C^G→C` |
| 1.1 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2; BraidedFusionAndModularData §0.1 | yes | yes | |
| 1.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2; BraidedFusionAndModularData §0.1 | yes | yes | |
| 1.3 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2; FusionExtensionsAndBrauerPicard §4.1 | yes | yes | |
| 1.4 | TensorGroupActionsAndEquivariantization §§3.1–3.2; FusionExtensionsAndBrauerPicard §§2.1, 4.1 | yes | yes | |
| 2.1 | BraidedFusionAndModularData §0.1 | yes | yes | |
| 2.2 | FusionArithmeticAndLifting §0.2; TensorMoritaAndCentres §§2.2, 3.2–3.3 | yes | yes | |
| 2.3 | FusionArithmeticAndLifting §0.2; TensorMoritaAndCentres §2.2 | yes | yes | solvable predicate |
| 3.1 | FusionArithmeticAndLifting §0.2 | yes, open head | yes | closure under extensions and equivariantizations |
| 3.1 | TensorGroupActionsAndEquivariantization §§1.1, 1.3; FusionExtensionsAndBrauerPicard §4.2 | yes | yes | crossed product, Morita comparison |
| 3.2 | ExactSequencesOfTensorCategories §1.3; ConcreteFusionCategories §§0.1, 4.1 | yes | yes | |
| 3.3 | PivotalSpherical §§6.4, 11.1–11.4; TensorMoritaAndCentres §§3.1–3.3; QuasiHopfAlgebrasAndTwists §4.2 | yes | yes | closure under products and centres is FusionArithmeticAndLifting §0.2, unlisted (C01) |
| Scope | BraidedFusionWittAndCores §4.3 | yes, open head | yes | named as not owned here |

- Source locators checked against the text this round: Natale (arXiv v2) Proposition 2.1, Remark 2.2, Lemmas 2.3–2.4, Proposition 2.5, Definition 3.1, Lemma 3.2, Remark 3.3, Example 3.4, Definition 3.5, Remark 3.6, Lemmas 4.1, 4.3, Proposition 4.2, Theorem 4.4 and its proof, §§5.1–5.4 with Corollaries 5.1–5.6 and Example 5.4; ENO Theorem 1.3, Proposition 2.9, Theorem 3.1, Lemma 3.4 and the proof in §3, Proposition 4.1; GN Theorem 3.8 and proof; GNN Theorem 3.5, Corollary 3.7; HopfJH Definition 1.1, Theorem 1.2, Examples 4.6, 4.7, 5.15; GT-Hopf Theorem 1.3, (3.1)–(3.12), §4; EGNO Definitions 1.8.5–1.8.6, 4.1.1 (p. 65), Corollary 5.3.7 (p. 95), Proposition 5.3.15 (pp. 96–97).
- Library declarations opened at the pin: `TauCeti.FiniteHopfModuleCat.instMonoidalCategory` and the `MonoidalLinear` instance (`TauCeti/Algebra/Category/FiniteHopfModuleCat/Monoidal.lean`), `instRightRigidCategory` (`RightRigid.lean`), `rigidCategory` with hypothesis `hS` (`Rigid.lean`), `TauCeti.antipode_bijective` (`TauCeti/Algebra/HopfAlgebra/Frobenius.lean`), `TauCeti.GroupCompositionSeries.jordan_holder`, `.factors`, `.card_factors`, `.factors_eq`, `.extension`, `.factors_add`, `TauCeti.compositionFactors`, `TauCeti.compositionLength` (`TauCeti/GroupTheory/CompositionSeries/JordanHolder.lean`), `TauCeti.IsoClass` (`TauCeti/Algebra/Category/Grp/FiniteGrp.lean`). No fusion-category, Tannakian-subcategory, equivariantization or categorical Morita carrier at the pins.
- Cross-roadmap citations resolved: 31 rows above; every heading found on main or at the open head; text read this round for FusionArithmeticAndLifting §§0.1–0.2, ExactSequencesOfTensorCategories §§0.1, 0.2, 1.1, 1.3, QuantumGroups §8.5, HopfologicalAlgebra §1.2, and the opening of every other cited section.
- Dependency check: `depcheck: 70 roadmaps, 254 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)` at this head; one `CYCLE` line on the copy of R01. The citation-sign check reports no problem. The automatic checks all passed.
- Elaboration of `Suggested.lean`: no error, no warning, no `sorry`; the five elaborated types agree with the README (no section variables involved). The three theorems are proved and labelled sanity checks; no headline is statable at the pins, and the module docstring names §§2.2, 2.3, 3.1 and 3.3 with the carriers each lacks.
- Downstream use: Jordan–Hölder theorem 2.2 (README summary), 7 clauses: fusion category over `k` → PivotalSpherical; weakly group-theoretical → FusionArithmeticAndLifting §0.2; central step → 0.2 with TensorGroupActionsAndEquivariantization §3.2 and BraidedFusionAndModularData §0.1; simple factors → Mathlib `IsSimpleGroup`; equivalence of factor families → 0.2, `Multiset TauCeti.IsoClass`; existence of a series → 0.3, 0.4; induction through the common smaller term → 0.4 existence statement, 1.3, 2.1.
- Downstream use: additivity 3.1, 3 clauses: profile → 2.2; extension as a central step → 0.4, 2.3; equivariantization Morita equivalent to the crossed product → TensorGroupActionsAndEquivariantization §1.3. Twisted-double criterion 3.3, 3 clauses: `Rep(D^ω(G)) ≃ Z(Vec_G^ω)` → QuasiHopfAlgebrasAndTwists §4.2; Morita invariance → 2.2 with TensorMoritaAndCentres §3.3; the centre is weakly group-theoretical → FusionArithmeticAndLifting §0.2 (C01).
- The pull request's text: the description's statements about this head (ten sections, sixteen numbered targets, README the only file changed since the previous head, the two open suppliers) agree with the head; no remark.
- Filed text: none found.

Overlap check: read FusionArithmeticAndLifting, ExactSequencesOfTensorCategories, BraidedFusionWittAndCores, WeaklyGroupTheoreticalBraidImages, FiniteGroupDoubleSubcategories, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization; shared: extension towers and the predicates, owner FusionArithmeticAndLifting §§0.1–0.2; normal tensor functors, normal Hopf subalgebras and exact sequences, owner ExactSequencesOfTensorCategories §§0.1–0.2, 1.1, 1.3; the tensor and rigid category of finite-dimensional Hopf modules, owner Tau Ceti and QuantumGroups §8.5; all three consumed here. Hopf composition series, matched pairs and bicrossed products, central series and the central-step theorem have no other owner on main or at those heads.

Source independence: 13 passages compared with 7 sources, none shared beyond formulas and standard terms; largest share Natale (arXiv:1506.00250), 21 of about 37 locators; contents compared with Natale: Layer 0 joins its §§2.1 and 3 with material of five other texts, Layer 1 joins §2.3 with the lemmas of §4, Layer 2 joins Theorem 4.4 with the opening of §5; the order is forced by the `*Needs:*` lines of 2.1 and 3.1–3.3: independent.

Research link: the headline is Natale's Jordan–Hölder theorem (Math. Z. 283, 2016) for the weakly group-theoretical categories of Etingof–Nikshych–Ostrik (Adv. Math. 226, 2011); its factors give a necessary condition for braided equivalence of twisted doubles. Rests on the source, §§1 and 5.

Scope: mainstream mathematics — headline targets are in S. Natale, Mathematische Zeitschrift 283 (2016), 367–379 (venue read from Crossref this round, DOI 10.1007/s00209-015-1601-x; text read on arXiv); notions from Etingof–Nikshych–Ostrik, Adv. Math. 226 (2011), per the source's bibliography. No cited author is the pull request's author. No carrier at the pins; suppliers are roadmaps on main and two open ones.

## Filed text

Filed text: none found.

## Not verifiable

- The 3-cocycle identity for the Kac cocycle of 0.6 was not computed in general; its formula was compared with GT-Hopf (3.12) and its two restrictions were computed.
- The results Natale's proofs import (Drinfeld–Gelaki–Nikshych–Ostrik Theorem 5.11, Corollary 4.31, Lemma 4.32, Proposition 4.30; Müger Proposition 7.7) were read only as she quotes them.
- The numbering of the published versions against the arXiv versions cited was not compared.
- The section pointers into [EGNO] in the reference list that carry no statement (§§4.14, 7.12, 8.20, 9.6–9.8) were not opened.

## Source issues

- **Gap** in Natale at Definition 3.1 and Lemma 3.2, printed p. 7: the source allows non-strict inclusions and arbitrary factor groups, so a trivial step refines any series; it should be that factor groups are nontrivial; affects a stated result.
- **Misprint** in Natale at Definition 3.1, printed p. 7: the source says the refinement indices increase up to the one of index m; it should be up to index n−1, one for each intermediate term of the coarser series; affects nothing.
- **Misprint** in Natale at Definition 3.5, printed pp. 8–9: the source says equivalence is a bijection of the index sets starting at 0; it should be a bijection of the steps 1 to n with 1 to m; affects nothing.
- **Misprint** in Natale at the proof of Theorem 4.4, printed p. 11: the source says the neutral part for `L` is the centre of the term of index n−1 of the second series; it should be index m−1; affects nothing.
- **Error** in Natale at the proof of Theorem 4.4, printed p. 12: the source says the common smaller term has r ≥ 1 composition factors; it should be r ≥ 0, since that term can be trivial; affects nothing.
- **Gap** in Natale at the proof of Theorem 4.4, printed pp. 11–12: the source says the common de-equivariantized term has a central series, without giving a fusion category of which it is the centre; it should be supplied by an existence form of the extension theorem; affects the proof.
- **Misprint** in Natale at §5.1 and Corollary 5.1, printed p. 12: the source says `D` is group-theoretical; it should be weakly group-theoretical, which is what the proof uses; affects nothing.
- **Error** in Natale at Example 5.4, printed p. 14: the source says, for n ≥ 5, the Hopf factors include the dual group algebra of the alternating group on n−1 letters; it should be n ≥ 6; affects nothing.
- **Misprint** in GT-Hopf at §3.1, before (3.6), arXiv p. 4: the source says the second cocycle is defined on pairs of elements of `F` with values in functions on `G`; it should be on pairs of elements of `G` with values in functions on `F`; affects nothing.
- **Misprint** in GT-Hopf at (3.9), arXiv p. 4: the source says the first normalization has arguments in `G` and the second in `F`; it should be the first in `F` and the second in `G`; affects nothing.

## For the human reviewers

- The two suppliers FusionArithmeticAndLifting and ExactSequencesOfTensorCategories are open pull requests of the same author; this roadmap now names them on its `*Needs:*` lines and cannot merge before both (description's dependency block; README lines 96, 128, 273, 334).
