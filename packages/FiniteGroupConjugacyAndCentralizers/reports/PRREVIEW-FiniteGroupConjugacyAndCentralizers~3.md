# Review of FiniteGroupConjugacyAndCentralizers (pull request #5469 at 6c4a992)
**Verdict:** needs changes

**Summary.** Changes are needed because the product-centralizer identity in §0.2 is already supplied by the pinned Mathlib and should be cited as an input. All three previous findings are repaired, and the independent class and centralizer computations agree with the displayed values. There are no small corrections or format notes; several source locators and the arrangement comparison with the most-cited source remain unverified for human review.

## R01 (P2) — The product-centralizer target duplicates the pinned Mathlib theorem.

Section 0.2 case 1 schedules a proof of an input already supplied by the library. In `TauCetiRoadmap/FiniteGroupConjugacyAndCentralizers/README.md`, line 123, “Prove `C_(G×H)(g,h)=C_G(g)×C_H(h)`” is precisely the singleton specialization of `Set.centralizer_prod` in `Mathlib/Algebra/Group/Center.lean`, line 207. That theorem applies to arbitrary nonempty subsets of multiplication types, so it covers these singleton subsets of finite groups. The subgroup version follows by equality of underlying sets; the following specialization elaborates at the pin:

```lean
example {G H : Type*} [Group G] [Group H] (g : G) (h : H) :
    Subgroup.centralizer ({(g,h)} : Set (G × H)) =
      (Subgroup.centralizer ({g} : Set G)).prod
        (Subgroup.centralizer ({h} : Set H)) := by
  apply SetLike.coe_injective
  change ({(g,h)} : Set (G × H)).centralizer =
    ({g} : Set G).centralizer ×ˢ ({h} : Set H).centralizer
  simpa only [Set.singleton_prod_singleton] using
    (Set.centralizer_prod (Set.singleton_nonempty g) (Set.singleton_nonempty h))
```

Cite `Set.centralizer_prod` for this identity in case 1 and the Mathlib supplier contract, alongside the existing product-class citations. Keep the target `κ(G×H)=κ(G)κ(H)`, which this library theorem does not itself state.

## Verified sound

The previous findings were checked before the full review. Previous R01 is **repaired**: §0.1 now says “For every integer `K≥1` prove Landau's bound”, supplies the denominator recurrence, and states both the bound and finiteness theorem in Lean; QuasiHopfAlgebrasAndTwists §4.4 consumes this owner. Previous R02 is **repaired**: §0.2 now says “The class number `k=n/2+3` is Tau Ceti's” and names the pinned even-dihedral theorem; its admitted restatement is gone. Previous R03 is **repaired**: `Suggested.lean` now states “`κ(A₆) = 44`”, “`κ(PSL₂(F₈)) = 74`”, “`κ(S₄) = 21`”, “`κ(S₅) = 39`”, “`κ(SL₂(F₃)) = 42`” and “`κ(GL₂(F₃)) = 56`” on native carriers. Previous N01 is repaired by “five families”; previous N02 is repaired by `[Finite F]` and the named primality instance.

The headline audit covered the order bound and finite isomorphism family (§0.1), reusable class/centralizer families (§0.2), centred-group bounds and κ≥3k+21 (§0.3), uniform PSL₂/PGL₂ class descriptions (§§1.1, 3.5), and the explicit models' centralizer sums (Layers 1–3). The 25 admitted theorems state the general numerical bounds and native-carrier endpoints. The module docstring identifies its omitted presentation and semilinear models and the Frobenius-complement clause. All 28 actual declarations were checked with `#check @...`; their elaborated types retain the required binders. The infinite-group case of the first bound has `Nat.card G=0`; at Q=0 its conclusion is 0≤0. The finite-family statement chooses small representatives and expresses uniqueness by `∃! i`.

Tuples below are (order, class number, κ), unless labelled otherwise. Class partitions and centralizer class numbers were independently computed for 56 finite models. Other rows use the displayed formulas, direct subgroup arguments or explicit matrix multiplication. These tests do not replace proofs of the universal statements.

| Statement | Instances tried | Computed side | Stated side | Result; change |
|---|---|---|---|---|
| Conventions: κ | 1, C₂, S₃ | 1; 2+2=4; 3+3+2=8 | 1; 4; 8 | agree |
| Conventions: left conjugation | H=C₅, inversion complement | v(ut)v⁻¹=v²ut; v=a,u=1 gives a²t | exponent +2 | agree |
| §0.1 order bound | K=1,2,3; 1,C₂,S₃ | orders 1,2,6 | bounds 1,4,81 | agree |
| §0.1 denominator argument | S₃; d=(2,3,6) | residuals 1,1/2,1/6; Pq=1,1,1 | positive integers; d≤3,4,6 | agree |
| §0.1 finite family | K=1,2 | {1}; {1,C₂} | one; two isomorphism classes | agree |
| §0.1 Lean junk-cardinality boundary | infinite G; Q=0 | Nat.card G=0 | 0^1=0 | agree |
| §0.2 product classes and κ | C₂×S₃; S₃×S₃ | k=6,9; κ=32,64 | 2·3,3²; 4·8,8² | agree |
| §0.2 product centralizer, R01 | S₃×S₃, two transpositions | centralizer C₂×C₂, order 4 | product order 2·2=4 | true; cite pinned provider |
| §0.2 inversion boundary | H=1, m=2,4 | k=2,4; κ=4,16 | k=2,4; κ=4,16 | agree |
| §0.2 Frobenius boundaries | K=1,C=C₃; K=C₃,C=1 | k=3,3; κ=9,9 | same; complement clause excluded | agree |
| §0.2 even dihedral | n=2,4,8,12 | k=4,5,7,9; κ=16,22,46,86 | n/2+3; n²/2+14 | agree |
| §0.2 odd dihedral | n=1,3,9 | (2,2,4); (6,3,8); (18,6,44) | κ=(n²+7)/2=4,8,44 | agree |
| §0.2 quaternion | n=1,2,3,4 | k=4,5,6,7; κ=16,22,32,46 | n+3; 2n²+14 | agree; n=1 is C₄ |
| §0.3 centred order bounds | C₂,C₃,C₄,D₈,Q₈ | (k,order)=(2,2),(3,3),(4,4),(5,8),(5,8) | upper bounds 2,3,4,8 | attained |
| §0.3 centred commutativity | hypothetical nonabelian group, k≤4 | z=2 implies g≥8 and g≤4 | contradiction | agree |
| §0.3 counting small centralizers | ℓ=2,3,4,8 | maximum numbers 1,2,3,7 | ℓ−1=1,2,3,7 | agree |
| §0.3 sorted sum | first nine nonidentity classes | 2+3+4+5+5+5+5+6+6=41 | k+41+2(k−10)=3k+21 | agree |
| §0.3 lower bound | C₁₀,C₁₁ | κ=100,121 | lower bounds 51,54 | agree |
| §0.3 cutoff | C₇,C₈,S₃ | (κ,k)=(49,7),(64,8),(8,3) | k≤9 for first/third; second excluded | agree |
| §0.4 socle definitions | 1,C₂²,S₃ | (β,α,γ,d)=(0,0,1,1),(3,0,4,1),(1,1,2,2) | trivial exception; α+1≤d≤k−1 otherwise | agree |
| §0.4 necessary table | (α,k)=(5,7),(5,8),(5,9),(6,8),(6,9),(7,9) | β≤1,2,3,1,2,1 | k−α−1=1,2,3,1,2,1 | agree |
| §1.1 uniform PSL₂ boundary | q=2,3 | (6,3,8); (12,4,14) | k=q+1,(q+5)/2=3,4 | agree |
| §1.1 PSL₂(F₅) | projective matrices | (60,5,22) | (60,5,22) | agree |
| §1.1 PSL₂(F₇) | projective matrices | (168,6,32) | (168,6,32) | agree |
| §1.1 PSL₂(F₈) | F₂[X]/(X³+X+1) | (504,9,74) | (504,9,74) | agree |
| §1.1 PSL₂(F₉) | F₃[X]/(X²+1) | (360,7,44) | (360,7,44) | agree |
| §1.1 PSL₂(F₁₁) | projective matrices | (660,8,58) | (660,8,58) | agree |
| §1.1 PSL₂(F₁₃) | projective matrices | (1092,9,74) | (1092,9,74) | agree |
| §1.1 outside-catalogue Check | q=17 | (17+5)/2=11 | k=11>9 | agree |
| §1.2 A₇ class partition | even permutations | sizes 1,70,105,210,280,360,360,504,630; sum 2520 | order 2520; nine classes | agree |
| §1.2 A₇ centralizers | representatives of those classes | k(C)=9,12,9,12,9,7,7,5,4; sum 74 | κ=74 | agree |
| §1.3 comparisons | A₆ and PSL₂(F₉); orders for A₅/PSL₂(F₅) | (360,7,44) for both; 5!/2=60=5·24/2 | matching invariants under comparisons | agree; numerical test only |
| §1.3 simple subtable | seven models | κ=22,32,44,58,74,74,74 | same seven values | agree |
| §2.1 abelian models | orders 1 through 9 | counts 1,1,1,2,1,1,1,3,2; total 13 | 13 groups; κ=order² | agree |
| §2.2 nonabelian nilpotent models | D₈,Q₈,D₁₆,Q₁₆,SD₁₆ | (k,κ)=(5,22),(5,22),(7,46),(7,46),(7,46) | same five pairs | agree |
| §2.2 model separation | involutions in those five groups | 5,1,9,1,5 | 5,1,9,1,5 | agree |
| §2.2 reported minima | p=3; order 32 | p²+p−1=11; 2p²−1=17; d₅(2)=11 | 11,17,11 | arithmetic agrees; extraction limited |
| §3.1 inversion groups | kernel orders 3,5,7,9,11,13,15 | κ=8,16,28,44,64,88,116 | (h²+7)/2 | agree |
| §3.1 elementary kernel | C₃²⋊C₂ | (18,6,44); β=4,γ=5,α=1 | same invariants | agree |
| §3.2 cyclic kernels, C₃ complement | C₇,C₁₃,C₁₉ | (21,5,25),(39,7,65),(57,9,129) | κ=(h²+26)/3=25,65,129 | agree |
| §3.2 vector kernels, C₃ complement | C₂²,C₂⁴ | (12,4,14),(48,8,94) | same triples; α=2 | agree |
| §3.2 inversion and product families | B₃,B₅,E₃,E₅ | k=6,8,6,8; κ=32,64,32,64 | h+3; 2h²+14 | agree |
| §3.2 centralizer distinction | B₃,E₃ | outside centralizers C₄,C₂²; both k=4 | distinct group types | agree |
| §3.2 abelian boundary | C₄,C₂² | (k,α,κ)=(4,2,16),(4,0,16) | only C₄ has α=2 | agree |
| §3.3 central product model | C₃×S₃ | (18,9,72); γ=6,α=3 | κ=9·8=72; α=3 | agree |
| §3.3 alternating-socle family | H=1,C₃; inversion action | k=7,12; at h=3, 6+(15−3)/2=12 | k=6+(5h−3)/2; h=1 gives S₅ separately | agree |
| §3.3 C₄ complements | kernels C₅,C₃²,C₁₃,C₁₇ | (20,5,22),(36,6,36),(52,7,58),(68,8,88) | κ=(h²+63)/4=22,36,58,88 | agree |
| §3.3 symmetric groups | S₄,S₅ | (24,5,21),(120,7,39) | same triples; α=3 | agree |
| §3.4 central product | C₂×A₄ | (24,8,56); γ=4,α=4 | κ=4·14=56 | agree |
| §3.4 cyclic-kernel dihedral model | C₉⋊C₂ | (18,6,44); socle C₃,γ=2 | α=4; κ=44 | agree |
| §3.4 C₅ complements | kernels C₁₁,C₂⁴ | (55,7,49),(80,8,76) | κ=(h²+124)/5=49,76 | agree |
| §3.4 quaternion actions | p=3,5 | A²=B²=−I; AB=−BA; nonzero fixed vectors=0 | faithful fixed-point-free Q₈ action | agree |
| §3.4 quaternion algebra | p=3,5 | trace-pairing determinant −16=2,4 | nonzero; dimension 4 | agree |
| §3.4 Q₈ complements | kernels C₃²,C₅² | (72,6,32),(200,8,100) | κ=(h²+175)/8=32,100 | agree |
| §3.4 abelian boundary | C₄×C₂ | k=8; socle size4; α=4; κ=64 | same four values | agree |
| §3.5 defect reduction | A₅×C₂ | k=10,β=2,d=8 | satisfies d≤8, fails k≤9 | agrees with non-equivalence |
| §3.5 M(9) | semilinear determinant-parity model | (720,8,57); five untwisted, three twisted classes | (720,8,57); α=3 | agree |
| §3.5 M(9) centralizers | eight classes | k(C)=8,7,9,8,8,8,5,4; sum 57 | κ=57 | agree |
| §3.5 M(9) convention | ξ=1+i; displayed x,y | x²=diag(1,2i); yxy=x³; x⁸=1 | x²=a(ξ)⁻¹; semidihedral relation | agree |
| §3.5 uniform PGL₂ | q=3,5,7 | k=5,7,9; κ=21,39,65 | k=q+2; κ(PGL₂(F₇))=65 | agree |
| §3.5 PGL₂(F₇) partition | nine classes | sizes 1,21,28,42,42,42,48,56,56; sum 336 | order 336; nine classes | agree |
| §3.6 ten α=3 models | ten listed groups | κ=72,22,36,58,88,21,39,22,22,57 | same ten values | agree |
| §3.6 separation | orders of ten models | 18,20,36,52,68,24,120,8,8,720 | only D₈/Q₈ share order; involutions 5/1 | agree |
| §3.7 order-six multipliers | p=7,13,19; j=3,4,8 | j³=6,12,18; inverses 5,10,12 | j³=−1; order six | agree |
| §3.7 C₆ complements | kernels C₇,C₁₃,C₁₉ | (42,7,44),(78,8,64),(114,9,96) | κ=(h²+215)/6=44,64,96 | agree |
| §3.7 SL₂ matrices | A,B,t over F₃ | t³=I; tAt⁻¹=(1,1;1,2); tBt⁻¹=(1,2;2,2) | t³=I; B; AB | agree |
| §3.7 SL₂(F₃) | determinant-one matrices | (24,7,42); 2·7+4+4·6=42 | κ=42; α=5 | agree |
| §3.8 GL₂(F₃) | invertible matrices | (48,8,56); 2·8+3·8+2·6+4=56 | κ=56; α=6 | agree |
| §3.8 C₂³⋊C₇ | irreducible order-seven action | (56,8,58); 8+8+6·7=58 | κ=58; α=6 | agree |
| §3.8 S₃×S₃ | product classes | (36,9,64); γ=4,α=5 | κ=8²=64; α=5 | agree |
| §3.8 D₂₄ | dihedral presentation | (24,9,86); γ=4,α=5 | κ=12²/2+14=86 | agree |
| Downstream explicit 33 models | groups from CGR with corrected κ≤50 | 8+6+8+7+4=33 | 33 explicit models | agrees; no completeness assertion |

- Sources: all 15 seeded sections and all expressly unverified references examined; readable blocks include CGR equation (2.25), Theorem 2 and its proof, PS20 §§1–3, Tables 1–2 and Proposition 1, and the readable portions of VLnil85 Examples 1(b), 1–2. Unread locators are listed below.
- Pinned library audit: opened `Set.centralizer_prod` (`Mathlib/Algebra/Group/Center.lean:207`), `sum_conjClasses_card_eq_card` (`Mathlib/GroupTheory/ClassEquation.lean:34`), `commGroupOfCyclicCenterQuotient` (`Mathlib/GroupTheory/SpecificGroups/Cyclic.lean:210`), `DihedralGroup.card_conjClasses_odd` (`Mathlib/GroupTheory/SpecificGroups/Dihedral.lean:296`), `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple` (`Mathlib/LinearAlgebra/Projectivization/PSL/PSL2.lean:139`), `TauCeti.card_conjClasses_dihedralGroup_even` (`TauCeti/GroupTheory/SpecificGroups/Dihedral/Basic.lean:186`), `ConjClasses.prodEquiv`/`natCard_prod` (`TauCeti/Algebra/Group/Conj/Prod.lean:44,69`), `TauCeti.IsFrobeniusComplement` (`TauCeti/GroupTheory/TrivialIntersection.lean:473`) and `TauCeti.card_conjClasses_GL2` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Conjugacy/Classes.lean:394`).
- Supplier audit: five sections of two main-branch suppliers resolved; 26 individual Needs edges appear below. The supplier-gap check reported no new gap. No unlisted outside-folder change, conflicting copy, dropped cited id or fingerprint change to this new folder was found; `core = true` is present.
- Automatic checks: the targeted build passed; rerunning dependencies gave `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; rerunning sections gave `sections: 0 finding(s) against db419a78e7ac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Lean: direct elaboration passed with 25 `sorry` warnings only; 28 actual declarations were checked for binder retention. The 25 single-tactic `simp`/`rfl`/`infer_instance` probes closed no target; candidate library statements were compared at the pin. R01's product-centralizer specialization elaborated separately.
- PR text: the description identifies the new folder, shared order-bound ownership, current Lean endpoints and supplier sections; no contradiction with this folder's change was found.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | CharacterTheory §8.1 | main, line 1078 | yes | proper nontrivial Frobenius complement; hypotheses supplied |
| 0.4 | FiniteGroupInvariants §0.3 | main, line 160 | yes | minimal normals, disjointness and commutation |
| 0.4 | FiniteGroupInvariants §0.7 | main, line 243 | yes | socle as join |
| 1.1 | CharacterTheory §9.1 | main, line 1127 | yes | four GL₂ class families and centralizer orders |
| 1.3 | FiniteGroupInvariants §0.7 | main, line 243 | yes | socle of a simple group |
| 2.1 | FiniteGroupInvariants §0.9 | main, line 283 | yes | invariant factors and uniqueness |
| 3.1 | FiniteGroupInvariants §0.3 | main, line 160 | yes | minimal normal subgroups |
| 3.1 | FiniteGroupInvariants §0.7 | main, line 243 | yes | socle |
| 3.2 | CharacterTheory §8.1 | main, line 1078 | yes | Frobenius kernel and complement |
| 3.2 | FiniteGroupInvariants §0.3 | main, line 160 | yes | minimal normals |
| 3.2 | FiniteGroupInvariants §0.7 | main, line 243 | yes | socle |
| 3.3 | CharacterTheory §8.1 | main, line 1078 | yes | Frobenius kernel and complement |
| 3.3 | FiniteGroupInvariants §0.3 | main, line 160 | yes | minimal normals |
| 3.3 | FiniteGroupInvariants §0.7 | main, line 243 | yes | socle |
| 3.4 | CharacterTheory §8.1 | main, line 1078 | yes | Frobenius kernel and complement |
| 3.4 | FiniteGroupInvariants §0.3 | main, line 160 | yes | minimal normals |
| 3.4 | FiniteGroupInvariants §0.7 | main, line 243 | yes | socle |
| 3.5 | CharacterTheory §9.1 | main, line 1127 | yes | GL₂ conjugacy input |
| 3.5 | FiniteGroupInvariants §0.3 | main, line 160 | yes | minimal normals |
| 3.5 | FiniteGroupInvariants §0.7 | main, line 243 | yes | socle |
| 3.7 | CharacterTheory §8.1 | main, line 1078 | yes | Frobenius kernel and complement |
| 3.7 | FiniteGroupInvariants §0.3 | main, line 160 | yes | minimal normals |
| 3.7 | FiniteGroupInvariants §0.7 | main, line 243 | yes | socle |
| 3.8 | CharacterTheory §9.1 | main, line 1127 | yes | GL₂ classes |
| 3.8 | FiniteGroupInvariants §0.3 | main, line 160 | yes | minimal normals |
| 3.8 | FiniteGroupInvariants §0.7 | main, line 243 | yes | socle |

The supplier files are `TauCetiRoadmap/RepresentationTheory/CharacterTheory/README.md` and `TauCetiRoadmap/FiniteGroupInvariants/README.md`. The conventions and supplier-contract paragraphs resolve to these same five sections.

Downstream use: HopfBraidingAndDoubles §3.7 bounded-rank finiteness, five clauses: finite G → native `Group`/`Finite`; rank=κ → HopfBraidingAndDoubles §3.4; k≤κ → the identity summand in κ; order bound → §0.1 and its Lean theorem; finite isomorphism family → §0.1 and its unique-representative Lean statement. QuasiHopfAlgebrasAndTwists §4.4 consumes the same bound.

Downstream use: HopfBraidingAndDoubles §3.8 ranks of 33 explicit doubles, four clauses: rank=Σk(C) → HopfBraidingAndDoubles §3.4; explicit models and centralizers → §§1.1, 1.3, 2.1, 2.2, 3.1–3.4, 3.7; κ values → those sections and the native-carrier Lean endpoints; κ≤50 implies k≤9 → §0.3. This does not claim completeness of the 33-model list.

Downstream use: uniform projective rank-two class calculations, three clauses: arbitrary finite field and groups → Mathlib's projective special linear group and the real scalar-quotient `PGL2` abbreviation; class representatives and centralizer types → §§1.1, 3.5 with CharacterTheory §9.1; class counts → the three general PSL₂/PGL₂ Lean theorems. The expanded Lean signatures carry `[Field F] [Finite F]` and the appropriate parity hypothesis.

Overlap check: read GlaubermanZStar, FiniteTwoTransitiveGroups, OddOrderTheorem, PrimitiveGroupSocles and NonabelianLevelStructures, including their available revisions in pull request #6810 and the main copies from the three closest-roadmap lists. None owns this class-centralizer catalogue or its κ computations. Shared abstract socles belong to FiniteGroupInvariants; Frobenius and GL₂ class inputs belong to CharacterTheory; product classes and the even-dihedral count belong to Tau Ceti; the product-centralizer identity belongs to Mathlib (R01). This roadmap owns the class-number order bound; the sibling consumers cite it. Searches of the available open roadmaps and board packages revealed no additional owner of these targets.

Source independence: 15 passages compared with three texts (CGR, PS20, VLnil85); no non-forced shared prose identified. VLsocle86 has the largest share, eight of 27 bracketed source citations before References. Its article and contents were unavailable, so Layer 3's arrangement against it is not certified. CGR's and PS20's readable section arrangements do not match the roadmap's layers; its family formulas precede their specializations, and its independent simple and nilpotent layers supply centralizers used later.

Research link: the centralizer sum and explicit low-rank groups serve Drinfeld-double simple modules and finite-group modular data in Coste–Gannon–Ruelle (2000), equation (2.25) and Theorem 2. The M(9) model is a member of the sharply three-transitive family studied by Pavlíková–Širáň (2022). These connections appear in the source texts and the stated downstream consumers.

Scope: mainstream mathematics — finite-group theory: CGR, [Nuclear Physics B 581 (2000)](https://www.sciencedirect.com/science/article/pii/S0550321300002856); PS20, [Communications in Algebra 50 (2022)](https://www.tandfonline.com/doi/full/10.1080/00927872.2022.2057505); Landau, [Mathematische Annalen 56 (1903)](https://www.cambridge.org/core/books/abs/essays-in-classical-number-theory/bibliography/83E9389F8C301AAB5DCE0F2EE23E58D0); Vera López, [Padova 73 (1985)](https://www.numdam.org/item/RSMUP_1985__73__209_0/), [Rev. R. Acad. Cienc. 80 (1986)](https://eudml.org/doc/42759). Venues verified through publisher records/bibliography, Numdam and EuDML.

The field test concerns group-theoretic statements. Published sources carry the central notions and headline results; none of their authors or cited repository owners matches Jin-Cheng Guu (`jcguu95`). The classification thesis is used for a literature remark, not a target requiring a new classification proof. The lowest layer starts from native finite groups, conjugacy classes and matrix groups; the research use is specified above. No maintainers' scope exception was needed.

## Not verifiable

- Landau03, printed pp. 674–676: the source service retrieved only the Göttingen viewer HTML, not the article; the historical attribution and exact pages remain unverified, although the displayed denominator proof was checked independently.
- Landauer, printed p. 3 and Table I, p. 50: the source service could not classify the primary Caltech thesis host; the classification remark and locators remain uncertified.
- VLsocle86, Theorems 1–4 and Lemma 4, printed pp. 87–95: the cached EuDML file is bibliographic metadata; the primary DMLE retrieval was refused by the source service. Neither theorem contents nor arrangement could be compared.
- VLproperties86, definition of β, Theorem 2 and Corollary, printed pp. 27–30: likewise metadata only, with the primary retrieval refused; the reported defect classification was not certified.
- VLnil85, Example 1(b) and Theorem 2, printed pp. 212–213: extraction drops formulas; the readable minima were checked, but the full inequalities and hypotheses could not be certified from this extraction.
- VL85 and VL86: publisher access was uncertified/paywalled; the full classification tables were not read. They are explicitly literature remarks, not proof inputs to the model calculations.

Automatic checks set aside as false positives: the process-word scan's six occurrences of “catalogue” name the mathematical collection of finite groups, not workflow history.

## Source issues

- **Error** in CGR at Theorem 2, printed p. 13: the source gives 43 primaries for the dihedral group of order 18; it should be 44, from (9²+7)/2; affects a stated result.
- **Error** in CGR at Theorem 2, printed p. 13: the source gives 32 primaries for C₇⋊C₃; it should be 25, from 5+2·7+2·3; affects a stated result.
- **Error** in CGR at Theorem 2, printed p. 13: the source gives 44 primaries for C₂×S₃; it should be 32, from 4·8; affects a stated result.
- **Error** in CGR at Theorem 2, printed p. 13: the source gives 35 primaries for PSL₂(F₇); it should be 32, from 6+7+7+3+4+5; affects a stated result.

## For the human reviewers

- VLsocle86 is the most-cited source, but only its bibliographic record was readable. Its wording and arrangement could not be checked against Layer 3; the reported theorem locators also remain uncertified.
- The Landau03 and Landauer page locators and the reported Vera López classification passages remain unverified as detailed above. Their mathematical model computations were checked independently; access to the cited texts would settle the remaining source questions.
