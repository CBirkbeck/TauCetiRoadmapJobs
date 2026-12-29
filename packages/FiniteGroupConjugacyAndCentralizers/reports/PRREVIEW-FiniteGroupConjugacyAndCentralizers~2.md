# Review of FiniteGroupConjugacyAndCentralizers (pull request #5469 at 1607c9c)
**Verdict:** needs changes

**Summary.** Changes are needed: the finiteness argument relies on a Landau-bound declaration absent from the pinned library, the even-dihedral class count is already proved there, and six statable catalogue endpoints are missing from the acceptance test. The independent class and centralizer computations agree with the displayed values, including the corrections to CGR. There are no small corrections and two format notes; several source locators and the comparison of the arrangement with the most-cited source remain unverified for human review.

## R01 (P1) — The finiteness theorem relies on a library declaration that does not exist at the pin.

The order bound needed by §0.1 has no supplied proof under the stated dependency contract. In `TauCetiRoadmap/FiniteGroupConjugacyAndCentralizers/README.md`, lines 73–86, the sentence “Tau Ceti proves it as” names `TauCeti.natCard_le_pow_two_pow_sub_one_of_natCard_conjClasses_le`. That name occurs nowhere in the pinned Tau Ceti, commit `9843f4fa61c9aac863f258e8f4542716b8e7bc39`; searches by the bound and the class-number object find no replacement. `TauCetiRoadmap/QuasiHopfAlgebrasAndTwists/README.md`, §4.4, lines 543–552, instead asks for a proof from the class equation and spells out the denominator recurrence. It does not identify a completed library theorem.

Replace this purported library input with an explicit, scheduled proof obligation for the general bound, with its Lean statement, or cite an actual pinned provider. Settle the single ownership of that bound with QuasiHopfAlgebrasAndTwists §4.4 rather than introducing competing plans or an upward dependency. Correct the same implementation claim in the opening, supplier discussion, source limitation and `Suggested.lean` lines 24–26. The description’s **Shared order bound** paragraph also says “Tau Ceti already proves” this theorem; it must describe the actual provider after the repair.

## R02 (P2) — The even-dihedral class-count target duplicates a theorem in the pinned Tau Ceti.

An implementer would be asked to prove again the class count in §0.2 case 4 and `Suggested.lean`, lines 59–61. `TauCeti/GroupTheory/SpecificGroups/Dihedral/Basic.lean`, line 186, already proves `TauCeti.card_conjClasses_dihedralGroup_even` for every even nonzero `n`, a slightly stronger domain than `2 ≤ n`. After importing that module, this one-tactic proof elaborates at the pin:

```lean
example {n : ℕ} (hn : Even n) (h2 : 2 ≤ n) :
    Nat.card (ConjClasses (DihedralGroup n)) = n / 2 + 3 := by
  exact TauCeti.card_conjClasses_dihedralGroup_even hn (Nat.ne_zero_of_lt h2)
```

Cite this declaration as the provider of the class count, just as case 4 cites the existing odd count, and remove the sorried restatement. Keep the centralizer and κ targets, which this declaration does not supply.

## R03 (P2) — Six catalogue endpoints on existing carriers are absent from the acceptance test.

The opening promises the centralizer sums for the catalogue, but the Lean file omits κ(A₆)=44, κ(PSL₂(F₈))=74, κ(S₄)=21, κ(S₅)=39, κ(SL₂(F₃))=42 and κ(GL₂(F₃))=56. These are endpoints of §§1.1, 1.3, 3.3, 3.7 and 3.8, including the native matrix groups explicitly used at README lines 1417 and 1496. They are not models lacking carriers, the reason given for omissions in the module docstring.

With the file’s imports and `Mathlib.FieldTheory.Finite.GaloisField`, all six statements below elaborate at the pin with only `sorry` warnings:

```lean
open TauCetiRoadmap.FiniteGroupConjugacyAndCentralizers
example : kappa (alternatingGroup (Fin 6)) = 44 := by sorry
example : kappa (Matrix.ProjectiveSpecialLinearGroup (Fin 2)
    (GaloisField 2 3)) = 74 := by sorry
example : kappa (Equiv.Perm (Fin 4)) = 21 := by sorry
example : kappa (Equiv.Perm (Fin 5)) = 39 := by sorry
example : kappa (Matrix.SpecialLinearGroup (Fin 2) (ZMod 3)) = 42 := by sorry
example : kappa (GL (Fin 2) (ZMod 3)) = 56 := by sorry
```

Add named headline theorems for these catalogue endpoints, matching the README, without auxiliary encodings. The scratch examples above demonstrate statability; they are not proposed admitted `example` declarations for the delivered file.

## N01 — The introduction to §0.2 counts four families but lists five.

At README line 97, change “four families” to “five families”.

## N02 — Eight signatures use avoidable instance scaffolding.

In `Suggested.lean`, lines 112, 119 and 159, use `[Finite F]` with `Nat.card F`; in lines 130, 136, 142, 148 and 166, move the inline `haveI` to instance binders or named instances. These are signature-form issues: the elaborated statements have the intended hypotheses.

## Verified sound

Earlier findings were checked before the full pass. Previous R01 is **partly repaired**: the file now exists and says it states “the finiteness theorem of README §0.1”, but its order-bound input remains unprovided (R01 above), and the catalogue has the omissions in R03. Previous R02 is **repaired** by “If moreover K and C are nontrivial” in §0.2 and the trivial-kernel Check. Previous R03 is **repaired** by “For every finite field” in §1.1 and “For every odd prime power” in §3.5, with general Lean class-number signatures. The prior supplier-section correction, opening motivation and wording notes are repaired; the source citation was added, with its remaining implementation problem covered by R01.

The headline list used for the acceptance audit was: bounded-class-number finiteness and order control (§0.1); the general family formulas (§0.2); centred-group bounds and κ≥3k+21 (§0.3); uniform PSL₂/PGL₂ class and centralizer families (§§1.1, 3.5); and the explicit catalogue’s centralizer sums (Layers 1–3). The module gives 19 theorems and two definitions. Its restrictions are explicit; all 21 fully elaborated signatures were compared with the prose, with no lost section binder.

In the following table, tuples are (order, class number, κ) unless labelled otherwise. Class partitions and each centralizer’s classes were enumerated independently for 52 finite models; formula, boundary and socle checks were also made directly. Numerical agreement tests the statements but is not a proof of their universal quantifiers.

| Statement | Instances tried | Computed side | Stated side | Result; change |
|---|---|---|---|---|
| Conventions: κ | 1, C₂, S₃ | 1; 2+2=4; 3+3+2=8 | 1; 4; 8 | agree |
| §0.1 order bound, R01 | K=1,2,3; 1,C₂,S₃ | orders 1,2,6 | bounds 1,4,81 | true instances; missing provider, R01 |
| §0.1 finite family | class bound 0,1,2 | no group; {1}; {1,C₂} | 0,1,2 isomorphism classes | boundary agrees |
| §0.2 product | C₂×S₃; S₃×S₃ | k=6,9; κ=32,64 | 2·3,3²; 4·8,8² | agree |
| §0.2 inversion, trivial kernel | H=1, m=2,4 | k=2,4; κ=4,16 | k=2,4; κ=4,16 | agree |
| §0.2 Frobenius boundaries | K=1,C=C₃; K=C₃,C=1 | k=3,3; κ=9,9; complements improper/trivial | formulas 3,3;9,9; complement conclusion excluded | previous R02 repaired |
| §0.2 even dihedral, R02 | n=2,4,8,12 | k=4,5,7,9; κ=16,22,46,86 | n/2+3; n²/2+14 | agree; count already proved |
| §0.2 odd dihedral | n=1,3,9 | (2,2,4); (6,3,8); (18,6,44) | κ=(n²+7)/2=4,8,44 | agree |
| §0.2 generalized quaternion | n=1,2,3,4 | k=4,5,6,7; κ=16,22,32,46 | n+3; 2n²+14 | agree, including C₄ boundary |
| §0.3 centred order bounds | C₂,C₃,C₄,D₈,Q₈ | (k,order)=(2,2),(3,3),(4,4),(5,8),(5,8) | upper bounds 2,3,4,8 | attained |
| §0.3 centred commutativity | nonabelian case, k≤4 | z=2 gives g≤4 and g≥8 | contradiction | agrees with commutativity target |
| §0.3 strict counting | ℓ=2,3,4,8 | at most 1,2,3,7 classes | ℓ−1=1,2,3,7 | agree |
| §0.3 sorted sum | first nine nonidentity classes | 2+3+4+5+5+5+5+6+6=41 | k+41+2(k−10)=3k+21 | agree |
| §0.3 κ lower bound | C₁₀,C₁₁ | κ=100,121 | lower bounds 51,54 | agree |
| §0.3 κ≤50 implication | C₇,C₈,S₃ | (κ,k)=(49,7),(64,8),(8,3) | k≤9 for first/third; second excluded | agree |
| §0.4 definitions | 1,C₂²,S₃ | (β,α,γ,d)=(0,0,1,1),(3,0,4,1),(1,1,2,2) | trivial exception; α+1≤d≤k−1 | agree |
| §0.4 necessary parameter table | (α,k)=(5,7),(5,8),(5,9),(6,8),(6,9),(7,9) | maximum β=1,2,3,1,2,1 | k−α−1=1,2,3,1,2,1 | agree |
| §1.1 PSL₂, small fields | q=2,3 | (6,3,8); (12,4,14) | k=q+1,(q+5)/2=3,4 | agree |
| §1.1 PSL₂(F₅) | projective matrices | (60,5,22) | (60,5,22) | agree |
| §1.1 PSL₂(F₇) | projective matrices | (168,6,32) | (168,6,32) | agree |
| §1.1 PSL₂(F₈), R03 | F₂[X]/(X³+X+1) | (504,9,74) | (504,9,74) | agree; missing Lean endpoint |
| §1.1 PSL₂(F₉) | F₃[X]/(X²+1) | (360,7,44) | (360,7,44) | agree |
| §1.1 PSL₂(F₁₁) | projective matrices | (660,8,58) | (660,8,58) | agree |
| §1.1 PSL₂(F₁₃) | projective matrices | (1092,9,74) | (1092,9,74) | agree |
| §1.2 A₇ | even permutations | class sizes 1,70,105,210,280,360,360,504,630 sum 2520 | order 2520; k=9 | agree |
| §1.2 A₇ centralizers | nine representatives | k(C)=9,12,9,12,9,7,7,5,4; sum 74 | κ=74 | agree |
| §1.3 simple comparisons, R03 | A₅,A₆ and PSL₂(F₅),PSL₂(F₉) | pairs (60,5,22),(360,7,44) coincide | same orders, k, κ under comparisons | numerical agreement; A₆ Lean endpoint absent |
| §1.3 simple subtable | seven listed groups | κ=22,32,44,58,74,74,74 | same seven values | agree |
| §2.1 abelian list | orders 1 through 9 | counts 1,1,1,2,1,1,1,3,2; sum 13 | 13 groups; κ=order² | agree |
| §2.2 nilpotent models | D₈,Q₈,D₁₆,Q₁₆,SD₁₆ | (k,κ)=(5,22),(5,22),(7,46),(7,46),(7,46) | same five pairs | agree |
| §2.2 distinguishing types | involutions in those five models | 5,1,9,1,5 | 5,1,9,1,5 | agree |
| §2.2 reported minima | p=3; order 32 | p²+p−1=11; 2p²−1=17; d₅(2)=11 | 11,17,11 | arithmetic agrees; source formula partly unreadable |
| §3.1 inversion models | h=3,5,7,9,11,13,15 | κ=(h²+7)/2=8,16,28,44,64,88,116 | same seven values | agree |
| §3.2 cyclic Frobenius kernels | h=7,13,19; complement C₃ | (21,5,25),(39,7,65),(57,9,129) | κ=(h²+26)/3=25,65,129 | agree |
| §3.2 vector kernels | C₂²,C₂⁴; complement C₃ | (12,4,14),(48,8,94) | (12,4,14),(48,8,94) | agree |
| §3.2 inversion families | B₃,B₅,E₃,E₅ | k=6,8,6,8; κ=32,64,32,64 | h+3; 2h²+14 | agree |
| §3.2 centralizer distinction | B₃ versus E₃ | outside centralizers C₄ versus C₂²; both k=4 | distinct Sylow-2 types | agree |
| §3.2 abelian boundaries | C₄,C₂² | (k,α,κ)=(4,2,16),(4,0,16) | first retained; second excluded from α=2 | agree |
| §3.3 central product case | C₃×S₃ | (18,9,72); γ=6,α=3 | κ=9·8=72; α=3 | agree |
| §3.3 C₄ complements | kernels C₅,C₃²,C₁₃,C₁₇ | (20,5,22),(36,6,36),(52,7,58),(68,8,88) | κ=(h²+63)/4=22,36,58,88 | agree |
| §3.3 symmetric models, R03 | S₄,S₅ | (24,5,21),(120,7,39) | (24,5,21),(120,7,39) | agree; missing Lean endpoints |
| §3.4 central product | C₂×A₄ | (24,8,56); γ=4,α=4 | κ=4·14=56 | agree |
| §3.4 order-18 model | C₉⋊C₂ | (18,6,44); socle C₃,γ=2 | α=4; κ=44 | agree |
| §3.4 C₅ complements | kernels C₁₁,C₂⁴ | (55,7,49),(80,8,76) | κ=(h²+124)/5=49,76 | agree |
| §3.4 quaternion actions | p=3,5 | A²=B²=−I; AB=−BA; fixed nonzero vectors=0 | quaternion relations; fixed-point-free | agree |
| §3.4 quaternion module algebra | p=3,5 | trace-pairing diagonal (2,−2,−2,−2), determinants 2,4 | nonzero determinant; dimension 4 | agree |
| §3.4 Q₈ complements | kernels C₃²,C₅² | (72,6,32),(200,8,100) | κ=(h²+175)/8=32,100 | agree |
| §3.5 M(9) definition | determinant-parity semilinear matrices | 720 projective elements; k=8 | order 720; (3+1)(3+5)/4=8 | agree |
| §3.5 M(9) centralizers | eight representatives | k(C)=8,7,9,8,8,8,5,4; sum 57 | κ=57 | agree |
| §3.5 M(9) convention | ξ=1+i, x,y as displayed | x²=diag(1,6), yxy=x³ | x²=a(ξ)⁻¹; yxy=x³ | agree |
| §3.5 uniform PGL₂ | q=3,5,7 | k=5,7,9; κ=21,39,65 | k=q+2; κ at q=7 is 65 | agree |
| §3.5 PGL₂(F₇) partition | nine representatives | sizes 1,21,28,42,42,42,48,56,56 sum 336 | order 336; k=9 | agree |
| §3.6 ten-model list | all ten rows | orders 18,20,36,52,68,24,120,8,8,720 | same orders; only repeated order is 8 | agree; D₈/Q₈ involutions 5/1 |
| §3.6 κ values | same ten models | 72,22,36,58,88,21,39,22,22,57 | same ten values | agree |
| §3.7 C₆ complements | kernels C₇,C₁₃,C₁₉ | (42,7,44),(78,8,64),(114,9,96) | κ=(h²+215)/6=44,64,96 | agree |
| §3.7 SL₂ identities | A,B,t over F₃ | t³=I; tAt⁻¹=B; tBt⁻¹=AB | all three identities | agree |
| §3.7 SL₂(F₃), R03 | determinant-one matrices | (24,7,42); 2·7+4+4·6=42 | κ=42 | agree; missing Lean endpoint |
| §3.8 GL₂(F₃), R03 | invertible matrices | (48,8,56); 2·8+3·8+2·6+4=56 | κ=56 | agree; missing Lean endpoint |
| §3.8 C₂³⋊C₇ | irreducible order-seven action | (56,8,58); 8+8+6·7=58 | κ=58 | agree |
| §3.8 S₃×S₃ | product classes | (36,9,64); γ=4,α=5 | κ=8²=64; α=5 | agree |
| §3.8 D₂₄ | dihedral presentation | (24,9,86); γ=4,α=5 | κ=12²/2+14=86 | agree |
| Downstream 33-model ranks | distinct entries with κ≤50 | 8 abelian+6 symmetric/alternating+8 dihedral/quaternion+7 Frobenius+4 others=33 | 33 explicit models | agrees; not a completeness proof |

- Sources: CGR equation (2.25), Theorem 2 and its proof, printed pp. 12–14; PS20 definition, Tables 1–2, Proposition 1 and class-count formula, printed pp. 1–6; VLnil85 Examples 1(b), 1–2, printed pp. 212–213, with extraction limitations below. All 15 seeded sections were examined; inaccessible locators are not certified.
- Pinned declarations opened: `sum_conjClasses_card_eq_card` (`Mathlib/GroupTheory/ClassEquation.lean:34`), `commGroupOfCyclicCenterQuotient` (`Mathlib/GroupTheory/SpecificGroups/Cyclic.lean:210`), `DihedralGroup.card_conjClasses_odd` (`Mathlib/GroupTheory/SpecificGroups/Dihedral.lean:299`), `TauCeti.card_conjClasses_dihedralGroup_even` (`TauCeti/GroupTheory/SpecificGroups/Dihedral/Basic.lean:186`), `ConjClasses.prodEquiv` and `ConjClasses.natCard_prod` (`TauCeti/Algebra/Group/Conj/Prod.lean:44,69`), `TauCeti.IsFrobeniusComplement` (`TauCeti/GroupTheory/TrivialIntersection.lean:473`), `TauCeti.card_conjClasses_GL2` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Conjugacy/Classes.lean:394`). R01’s proposed declaration is absent.
- Supplier audit: five sections of two main-branch suppliers resolved; all cross-roadmap Needs citations are recorded below. The supplier-gap check reported no new gap; the missing library input was found independently in R01. No outside-folder change or fingerprint change to this new folder was found. `metadata.toml` has `core = true`.
- Automatic checks: the targeted build passed; dependency output was `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; section output was `sections: 0 finding(s) against 7883fe9c39d7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Neither was set aside.
- Lean: direct elaboration passed with 19 `sorry` warnings only; all 21 `#check @...` signatures retained their needed binders. The `simp`/`rfl`/`infer_instance` probes closed none of the 19 targets; the single-library-lemma probe closed R02. The six R03 statements elaborated with no errors.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | CharacterTheory §8.1 | yes, main | yes | proper nontrivial TI complement; new hypotheses match |
| 0.4 | FiniteGroupInvariants §§0.3, 0.7 | yes, main | yes | minimal normals and socle |
| 1.1 | CharacterTheory §9.1 | yes, main | yes | GL₂ class families and centralizer orders |
| 1.3 | FiniteGroupInvariants §0.7 | yes, main | yes | socle of a simple group |
| 2.1 | FiniteGroupInvariants §0.9 | yes, main | yes | invariant-factor classification and uniqueness |
| 3.1 | FiniteGroupInvariants §§0.3, 0.7 | yes, main | yes | minimal normals and socle |
| 3.2 | CharacterTheory §8.1 | yes, main | yes | Frobenius kernel/complement |
| 3.2 | FiniteGroupInvariants §§0.3, 0.7 | yes, main | yes | minimal normals and socle |
| 3.3 | CharacterTheory §8.1 | yes, main | yes | Frobenius kernel/complement |
| 3.3 | FiniteGroupInvariants §§0.3, 0.7 | yes, main | yes | minimal normals and socle |
| 3.4 | CharacterTheory §8.1 | yes, main | yes | Frobenius kernel/complement |
| 3.4 | FiniteGroupInvariants §§0.3, 0.7 | yes, main | yes | minimal normals and socle |
| 3.5 | CharacterTheory §9.1 | yes, main | yes | GL₂ conjugacy input |
| 3.5 | FiniteGroupInvariants §§0.3, 0.7 | yes, main | yes | minimal normals and socle |
| 3.7 | CharacterTheory §8.1 | yes, main | yes | Frobenius kernel/complement |
| 3.7 | FiniteGroupInvariants §§0.3, 0.7 | yes, main | yes | minimal normals and socle |
| 3.8 | CharacterTheory §9.1 | yes, main | yes | GL₂ classes |
| 3.8 | FiniteGroupInvariants §§0.3, 0.7 | yes, main | yes | minimal normals and socle |

Downstream use: HopfBraidingAndDoubles §3.7 bounded-rank finiteness, four clauses: finite G → native `Group`/`Finite`; κ and k≤κ → Conventions and the identity summand; general order bound → missing pinned provider, R01; finite isomorphism family → §0.1 and its Lean theorem, once R01 is repaired.

Downstream use: HopfBraidingAndDoubles §3.8 ranks of 33 explicit doubles, four clauses: simple-module rank equals Σk(C) → HopfBraidingAndDoubles §3.4; explicit group models and centralizers → §§1.1, 1.3, 2.1, 2.2, 3.1–3.4, 3.7; their κ values → those sections, with native-carrier omissions in R03; κ≤50 implies k≤9 → §0.3. No clause here asserts that these models exhaust all finite groups of rank at most 50.

Downstream use: uniform rank-two projective class calculations, three clauses: arbitrary finite field and native carrier → Mathlib `ProjectiveSpecialLinearGroup` and `ProjGenLinGroup`; class representatives and centralizer isotypes → §§1.1, 3.5 using CharacterTheory §9.1; class counts → the three general PSL₂/PGL₂ Lean theorems. The custom PGL2 abbreviation is the same quotient as Mathlib’s carrier.

Overlap check: read GlaubermanZStar, OddOrderTheorem, FiniteTwoTransitiveGroups, PrimitiveGroupSocles and NonabelianLevelStructures from the three closest-roadmap lists, including the available open heads. None owns this class-centralizer catalogue or κ computations. Shared minimal-normal/socle theory belongs to FiniteGroupInvariants; Frobenius and GL₂ inputs belong to CharacterTheory; native carriers belong to Mathlib; the even-dihedral count belongs to Tau Ceti (R02). QuasiHopfAlgebrasAndTwists §4.4 plans the shared order-bound argument (R01). No conflicting copy or dropped cited id was found.

Source independence: 15 passages compared with three texts (CGR, PS20, VLnil85), with no non-forced shared prose identified. VLsocle86 has the largest share, eight of 25 bracketed source citations before References; its article and contents were unavailable, so the arrangement of Layer 3 against it is not certified. The readable CGR and PS20 section arrangements do not match this roadmap’s layers.

Research link: the centralizer sum and low-rank catalogue serve finite-group modular data and Drinfeld-double simple modules in Coste–Gannon–Ruelle (2000), equation (2.25) and Theorem 2. The M(9) model belongs to the sharply three-transitive group family whose characters Pavlíková–Širáň compute (2022). This follows from the source texts and the stated downstream use.

Scope: mainstream mathematics — finite-group theory: CGR, [Nuclear Physics B 581 (2000)](https://www.sciencedirect.com/science/article/pii/S0550321300002856); PS20, [Communications in Algebra 50 (2022)](https://www.tandfonline.com/doi/full/10.1080/00927872.2022.2057505); Vera López, [Padova 73 (1985)](https://www.numdam.org/item/RSMUP_1985__73__209_0/), [Rev. R. Acad. Cienc. 80 (1986)](https://eudml.org/doc/42759); Landau, [Math. Ann. 56 (1903)](https://www.cambridge.org/core/books/abs/essays-in-classical-number-theory/bibliography/83E9389F8C301AAB5DCE0F2EE23E58D0). Venues verified through publisher metadata, Numdam and EuDML.

The field test concerns group-theoretic theorems, not physical models. The published sources carry the central notions and headline results; no cited source author or repository owner matches Jin-Cheng Guu (`jcguu95`). The lowest layer uses native finite groups, conjugacy classes and matrix groups already formalised; the research connection is the one stated above. No maintainers’ scope exception was needed.

## Filed text

Filed text: none found.

## Not verifiable

- Landau03, pp. 671–676: the source service returned a paywalled/uncertified citation; neither its precise effective bound nor its locator was certified from the text.
- Landauer, p. 3 and Table I, p. 50: the primary Caltech thesis URL could not be fetched by the sources service; the seven-group classification remark was not certified.
- VLsocle86, Theorems 1–4 and Lemma 4, pp. 87–95: only the EuDML bibliographic record was available; the primary DMLE host was refused by the sources service. The reported classification locators and source arrangement were not certified.
- VLproperties86, Theorem 2 and Corollary, pp. 28–30: only the EuDML bibliographic record was available; the primary DMLE host was refused by the sources service.
- VL85 and VL86: DOI requests returned uncertified/paywalled citations; their classification tables were not read.
- VLnil85, Theorem 2, p. 213: the text extraction omits the displayed inequality; rendering the supplied PDF failed. The surrounding argument and numerical Examples 1–2 were readable, but the complete theorem formula was not certified.

Automatic checks set aside as false positives: the no-process-residue check’s six occurrences of “catalogue” name the mathematical collection of groups, not workflow history.

## Source issues

- **Error** in CGR at Theorem 2, printed p. 13: the source gives 43 primaries for the dihedral group of order 18; it should be 44, from (9²+7)/2; affects a stated result.
- **Error** in CGR at Theorem 2, printed p. 13: the source gives 32 primaries for C₇⋊C₃; it should be 25, from 5+2·7+2·3; affects a stated result.
- **Error** in CGR at Theorem 2, printed p. 13: the source gives 44 primaries for C₂×S₃; it should be 32, from 4·8; affects a stated result.
- **Error** in CGR at Theorem 2, printed p. 13: the source gives 35 primaries for PSL₂(F₇); it should be 32, from 6+5+2·7+3+4; affects a stated result.

## For the human reviewers

- VLsocle86 is the most-cited source; only its bibliographic record was readable. The wording and arrangement comparison against its article remains outstanding, especially README §§3.1–3.4.
- The reported Landauer, VLproperties86, VL85/VL86 and Landau03 locators remain uncertified; VLnil85’s displayed Theorem 2 was unreadable. The report distinguishes these limitations from verified mathematical findings.
