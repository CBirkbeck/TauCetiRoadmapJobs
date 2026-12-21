# Review of GradedPosetsAndGeometricLattices (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (the ordinal sum now requires a nonempty first summand, in the README and in Lean, and the roadmap no longer takes anything from LabelledPosetsAndRankSelection), and every statement, Check and worked value recomputed at this head came out right. There are three small corrections (two page locators in Ardila, the owner of the grading of Young's lattice, one consumer missing from the list) and one format note, none blocking. Three points are left for the human reviewers: the order of the layers against EC1, the cited Axiom formalization, and four second sources that could not be read.

## C01 — Ardila defines the direct product on p. 64 and states no product formula for rank-generating functions

The `*Source:*` line of §1.3 gives "Ardila, §4.1, p. 63 (definition and products)" and that of §1.5 "Ardila, §4.1, p. 63 (direct sums and products)". In arXiv:1409.2562v2 the rank-generating function and the direct sum are on p. 63, but the definition of `P × Q` is the first sentence of p. 64, and §4.1 only gives examples of products (`2^A`, `D_n`); the formula `F(P × Q) = F(P) F(Q)` of §1.3 is EC1 (3.3), not Ardila. A reader sent to p. 63 for the product formula finds nothing. Write "pp. 63–64 (direct sums and products)" in §1.5 and "p. 63 (definition)" in §1.3. In the same style, items (8)–(9) of Example 4.1.1, cited in §1.4 as "pp. 62–63", are both on p. 63.

## C02 — The grading of Young's lattice by the number of cells has an owner in this pull request that §3.1 does not name

§3.1 says of `YoungDiagram ≃o finiteLowerSets (ℕ × ℕ)` that it is "graded by the number of cells". PartitionProductsAndShapes §4.1, added by this same pull request, has as a target `GradeMinOrder ℕ YoungDiagram` with `grade μ = μ.card`, and says the grading is a target of that section. Here the grading follows from the cardinality grading of `J_f(P)` along the isomorphism, and no declaration of this roadmap builds the instance, so nothing is stated twice in Lean; but a reader of §3.1 cannot tell which roadmap supplies the instance, and the list "Left to named roadmaps" does not mention it. One clause would settle it, as §1.4 does for `LowerSet`: "the instance on `YoungDiagram` is PartitionProductsAndShapes §4.1; by §1.1 its grade is the one transported from `J_f(ℕ × ℕ)`", with the same roadmap named in "Scope and ownership".

## C03 — "Downstream consumers" omits LatticePointEnumeration

LatticePointEnumeration, in this pull request, has `GradedPosetsAndGeometricLattices §1.1` on two `*Needs:*` lines (its README lines 205 and 224) and a subsection "From TauCetiRoadmap.GradedPosetsAndGeometricLattices"; the paragraph "Downstream consumers" names three consumers and not this one. Add a sentence for it (it uses the gradings of §1.1).

## N01 — Three books are cited by name alone

The `*Source:*` lines of §§1.1, 1.2, 2.1, 2.2, 2.3, 2.5 and 3.1 cite Kung–Rota–Yan, Aigner and Birkhoff with a topic in parentheses and no chapter, section or page, so a reader cannot find the statement in them; the EC1 and Ardila locators beside them carry every result. A chapter or section number would make these usable, or the References could say that no locator is given for them.

## Verified sound

Previous review (head 4610b53). R01, the ordinal sum with an empty first summand: repaired — §1.5 now reads "If `P` is finite and nonempty and every maximal element of `P` has grade `m`", the Lean signature has `[Nonempty P]`, and the empty case is a Check ("for `P = ∅` and `Q` a point … the point is minimal in `P ⊕ₗ Q` and has grade `0`, not `m + 1`"). R02, mutual supply with LabelledPosetsAndRankSelection: repaired — the `*Needs:*` of §3.2 is "§§1.1, 1.4; EulerianPosetsAndCdIndex §1.1; Mathlib `OrderHom`, `catalan`, `Nat.choose`", the supplier subsection is gone, and the Conventions compare the linear extensions with SymmetricFunctions §5.2, which is on main, has the same definition word for word and cites nothing of this roadmap. C01 repaired (§1.4 and "From Tau Ceti" cite `TauCeti.gaussianBinomial` and `TauCeti.card_submodule_finrank_eq_gaussianBinomial`; `rankGenFun_submodule` is stated). C02 repaired (the five isomorphisms pin their maps: `Finpartition.exists_orderIso_Ici`, `…_Iic`, `exists_orderIso_supIrred_finiteLowerSets`, `exists_orderIso_finiteLowerSets`, `exists_orderIso_youngDiagram`). C03 repaired by the offered clause ("The two comparisons are proved independently"). C04 repaired ("Theorem 3.4.1 (finite case), p. 290"). N01: the hidden comments are gone, and so are the locators they marked (N01 above). N02 repaired (no `example`; the docstring says which constructions are complete). N03 repaired ("Neither library has an instance `LocallyFiniteOrder (Finpartition s)`…").

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 grading from covers, height, uniqueness | `Fin 3` with `i ↦ 2i`; five-element poset; empty `P` | cover `0 ⋖ 1` raises by 2; `ρ(1̂)` forced to 2 and 3; empty: vacuous both sides | holds | none |
| 1.1 maximal chains of `[s, t]`, `GradeOrder` only | `s = t`; `Fin 2` graded by `i + 1` | `1 = 0 + 1`, `krullDim = 0`; `2 = 2 − 1 + 1` | holds | none |
| 1.1 characterizations | empty `P`; two-element antichain; extension of chains of `Iic t` by a chain of `Ici t` | empty: `0 ≠ n + 1` against a vacuous right side, `Nonempty` present; antichain `n = 0`; sizes add | holds both directions | none |
| 1.1 saturated chains, chains of length `ρ(⊤)` | `a = b`; `ρ(⊤) + 1` elements between grades `0` and `ρ(⊤)` | `C = {a}` maximal; grades consecutive, so consecutive elements are covers | holds | none |
| 1.2 lattice, relations, covers, grading | `s = ∅`; `{1,2,3}`; `Π_4`; `x ∉ s` in the join description | one partition, grade 0; `12|3 ⊔ 13|2 = ⊤`; ranks `1, 6, 7, 1`; `P.part x = ∅`, chains from `s` stay in `s` | holds | none |
| 1.2 intervals with their maps | `P = ⊤`; `s = ∅`; `Q = P` in `Iic P` | `Ici ⊤` and `Finpartition univ` on one part: one element each; both empty-index cases one element; parts `{B}`, the family of `⊤` | holds | none |
| 1.3 rank-generating functions | `Π_0`, `Π_1`, `Π_4`; `Fin 2 × Fin 3`; `Fin 0` | `1`; `S(1,1) + S(1,0)X = 1`; `1 + 6X + 7X² + X³`; `1 + 2X + 2X² + X³`; `0 = 0` | holds | C01 (locator) |
| 1.4 subspaces, lower sets | `F₂²`; `n = 0`; `1<3, 2<3, 2<4`; empty `Q` | `1 + 3X + X²`; `[0 0] = 1`; sizes `0,1,1,2,2,3,3,4`; one lower set, no cover, no `p` | holds | none |
| 1.5 ordinal sums | `P = ∅`; `Fin 2 ⊕ₗ Fin 2`; point plus chain, then `Fin 1`; empty `Q` | excluded by `Nonempty`; `1 + X + X² + X³`; top covers grades 0 and 1; grading of `P` alone | holds | none (R01 repaired) |
| 1.5 products, sums, duals | `Fin 2 ⊕ Fin 2`; dual of a bounded graded poset | `2 + 2X`; `n − ρ(⊤) = 0` at the least element of the dual | holds | C01 (locator) |
| 2.1 rank criteria, three forms | pentagon; `M₃`; `Π_4` with `12|34`, `13|24`; dual grading `ρ(⊤) − ρ` | `a ⋖ 1̂` fails; equality; `0 + 3 < 2 + 2`; submodular for the dual is supermodular for `ρ` | holds both directions | none |
| 2.2 relative complements | three-chain; one-element lattice; `Finset α` | middle element: no complement, not atomistic; both sides true; `X ∩ (A ∪ (B∖X)) = A`, union `B` | holds | none |
| 2.3 intervals, flats, sign, atom matroid | `U_(2,3)`; six-element lattice; three-chain; one-element `L`; `F = cl ∅` | `μ = 2`; `a ⋖ 1̂` fails, chains of 3 and 4; `μ = 0`; no atoms, one flat, height 0; LUB of `∅` is the least flat | holds | none |
| 2.3 route of the strict sign | atom `a`, relative complement `y` in `[s, t]` | `y ≠ t` since `a ⊓ t = a ≠ s`; `a ≤ x` gives `t = a ⊔ y ≤ x`; sum over a nonempty set of terms of one sign | holds | none |
| 2.4 linear and affine matroids | `(1,0),(0,1),(1,1)`; `(1,0),(2,0)`, also characteristic 2; Figure 3.7 points; empty `ι` | five flats; parallel, or a loop: `{1}` not a flat; ten flats, lines meet pairwise; `∅ = v⁻¹'(⊥)` | holds | none |
| 2.5 complete graphic matroid | `n = 0, 1, 3, 4`; characteristic 2 | one flat, rank `0 − 0`; one flat, rank `1 − 1`; five; fifteen with `1, 6, 7, 1`; cycles sum to `2Σ = 0`, forests independent | holds | none |
| 3.1 `J_f`, join-irreducibles, Young's lattice | `ℕ`; empty `P`; `WithTop ℕ` both ways; infinite antichain; ranks `0..5` | `J_f(ℕ) ≅ ℕ`; `∅` is minimal, not `SupIrred`; `ℕ ≠ WithTop ℕ` twice; one element of rank 0; `1,1,2,3,5,7` | holds | C02 |
| 3.2 maps, chains, linear extensions | antichain of 2, `m = 2`; chain of 2, `m = 3`; `m = 1`; `P = ∅`; `e(2 × 3)`, `e(2 + 3)`, `k = 0` | `4 = 4`, surjective `2 = c_2`; `6 = 6 = 6`; `1 = 1 = 1`; `1 = 1`, surjective `0 = 0`; `5`, `10`, `1` | holds | none (R02 repaired) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 3.2 | EulerianPosetsAndCdIndex §1.1 | yes (main and this head) | yes | `c_k`, `Z(a, b; m)`; its `numChains`, `numMultichains` agree with the copies here |
| 1.3 | ExponentialFormulaAndLabelledStructures §2.1 | yes | yes | partitions of `s` with `k` blocks counted by `Nat.stirlingSecond (#s) k` |
| 1.4 | ArithmeticStatisticsPartIV §3.2 | yes | yes | `[n k]_t` and the subspace count; also at the pin as the two Tau Ceti declarations cited |
| 1.4 (prose) | MobiusFunctionsOfLattices §6.3 | yes | yes | `instGradeMinOrderLowerSet` |
| 2.1 (prose) | MobiusFunctionsOfLattices §2.1 | yes | yes | the weak condition implies upper semimodularity |
| 2.3 | MobiusFunctionsOfLattices §§2.2, 2.3 | yes | yes | coatom recurrence for `s ⋖ a ≤ u`; weak sign `≥ 0` |
| 2.3, 2.4 | MatroidKazhdanLusztigPolynomials §0.1 | yes | yes | flats as a finite lattice graded by rank, covers raise rank by one, upper semimodular |
| 2.5 (prose) | TuttePolynomialAndArrangements §4.1; MatroidKazhdanLusztigPolynomials §3.3 | yes | yes | §3.3 is on the cycle matroid of `K_n`; stated here as proved independently |
| Conventions (prose) | SymmetricFunctions §5.2 | yes | yes | same definition of a linear extension |

- Source locators checked against the text: 21 in EC1 (author's version of 15 July 2011; page markers equal printed pages) and 16 in Ardila (arXiv:1409.2562v2; printed pages read from the page feet); all hold except the two of C01.
- Library declarations: 40 names of the `*Needs:*` lines and supplier contracts resolved by `#check` at the pins, four more of `TauCeti/Order/Catenary.lean`, `TauCeti/Order/UpperLower.lean` and `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean` read in their files; `Finpartition.part`, `Nat.Partition.genFun`, `Nat.Partition.hasProd_genFun`, `YoungDiagram.equivPartition`, `TauCeti.gaussianBinomial`, `TauCeti.card_submodule_finrank_eq_gaussianBinomial` read at their definitions. No instance `LocallyFiniteOrder (Finpartition s)` and no `Prod.gradeMinOrder`, linear matroid or lattice of flats at the pins.
- Cross-roadmap citations resolved at this head: 12 sections of 7 roadmaps; none of the five suppliers has a `*Needs:*` on this roadmap or on a consumer of it.
- Dependency check: `depcheck: 66 roadmaps, 233 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (55). Elaborated types of the 67 declarations compared with the README: the three binders reported as dropped are unused `Fintype`/`DecidableEq` arguments of the copied chain counts and the `Fintype α` of `completeGraphVector`, which its definition does not need. One-tactic probe (`rfl`, `infer_instance`, `simp`, `simp_all`) on the 55 sorried theorems: none closes.
- Downstream use: the partition lattice for ExponentialStructuresAndPartitionLattice, 4 clauses: lattice on `Finpartition s` → §1.2 instance; isomorphism with `Setoid s` → `Finpartition.exists_orderIso_setoid`; grading `#s − #parts` → `Finpartition.exists_gradeMinOrder`; upper and lower intervals with their maps → `Finpartition.exists_orderIso_Ici`, `Finpartition.exists_orderIso_Iic`.
- Downstream use: the strict sign on `Π_n` for IncidenceAlgebrasAndBinomialPosets, 4 clauses: atomistic and upper semimodular → `Finpartition.isAtomistic`, `Finpartition.isUpperModularLattice`; grading → §1.2; `LocallyFiniteOrder (Finpartition s)` → an argument, as §1.2 says; conclusion → `mu_sign_pos` (the statement elaborates on `Finpartition s` with these four inputs and nothing else).
- Downstream use: gradings of `Submodule F V` and `LowerSet Q` for LabelledPosetsAndRankSelection §§3.2–3.3, 2 clauses: grade `finrank` → `Submodule.exists_gradeMinOrder_finrank`; grade `ncard` → `LowerSet.grade_eq_ncard` with MobiusFunctionsOfLattices §6.3.

Headline theorems (ranks from covers and uniqueness; the partition lattice with its rank-generating function and its flats description; the rank criteria, relative complements, the matroid representation and the strict sign; the representation of finitary distributive lattices, Young's lattice and the counts of order-preserving maps): all are stated in `Suggested.lean`; the module docstring names none as not statable, and none is.

Overlap check: read MobiusFunctionsOfLattices, MatroidKazhdanLusztigPolynomials, EulerianPosetsAndCdIndex, DifferentialPosets, CombinatorialConvexPolytopes, RegularCellComplexes, and PartitionProductsAndShapes and PeckOrdersAndGaussianUnimodality for the objects they share; the cardinality grading of lower sets is owned by MobiusFunctionsOfLattices §6.3 and cited; the flats of the matroid of `K_n` as partitions are owned by MatroidKazhdanLusztigPolynomials §3.3 on the cycle matroid and stated here on the vector configuration, declared independent; the grading of `YoungDiagram` is owned by PartitionProductsAndShapes §4.1 (C02); nothing else shared.

Source independence: 16 passages compared with 2 sources (11 with EC1, 5 with Ardila, among them four docstrings), none shared beyond forced statements, the longest common run 7 words (EC1 line 14040); the ten flats of the Check of §2.4 are the example of EC1 Figure 3.7, cited; largest share EC1, 21 of 38 locators; contents compared with EC1 §§3.1–3.5: Layers 1, 2, 3 come in the order of §§3.1–3.2, 3.3, 3.4–3.5 but not one to one and not with the same scope (§§1.2 and 1.4 draw on §§3.3, 3.4 and 3.10; §§2.3–2.5 are matroid theory that EC1 has only in a note); the `*Needs:*` of §§2.1 and 3.1 force Layer 1 first. Kung–Rota–Yan, Aigner, Birkhoff and Rota were not read.

Research link: Rota's sign theorem (Rota 1964) and the correspondence between geometric lattices and simple matroids (Ardila 2015, §7.2) feed characteristic polynomials of matroids and arrangements; the partition lattice feeds Stanley's exponential structures (ExponentialStructuresAndPartitionLattice). Rests on the README's References and "Downstream consumers" and on Ardila §§4.2, 7.2 as read.

Scope: mainstream mathematics — Stanley, *Enumerative Combinatorics 1*, 2nd ed. (author's version of 2011 read; Cambridge University Press 2012 per the References), and Ardila's chapter of the *Handbook of Enumerative Combinatorics* (CRC 2015; arXiv text read) state every headline; no cited author matches the pull request's author; the lowest rung is Mathlib's `GradeMinOrder`, `Finpartition`, `Matroid`.

## Filed text

Filed text: none found.

## Not verifiable

- Kung–Rota–Yan, Aigner, Birkhoff: no legal copy found; the README gives no locator into them.
- Rota (1964), §7, Thm. 4: the article resolves only to a paywalled page.
- The Axiom formalization named in the `*Source:*` lines and in "Provenance": its files were not opened.

Automatic checks set aside as false positives: two Mathlib lemmas of the `Submodule` namespace, cited in §§1.4 and 2.1, were read as declarations this roadmap claims to make; both are Mathlib's and resolve at the pin.

## Source issues

- **Error** in EC1 at Example 3.4.4(a), p. 291: the source says that for an infinite antichain the lattice of finite order ideals has infinitely many elements on each level; it should be on each level of positive rank, rank 0 holding only the empty ideal; affects nothing.

## For the human reviewers

- Scope: the three layers come in the order of EC1 §§3.1–3.5 (21 of the 38 source locators are to EC1), though the sections do not map one to one and §§2.3–2.5 rest on Ardila §7.
- Licence: the README cites the Apache-2.0 repository AxiomMath/EnumerativeCombinatorics (commit 21382f1) file by file under "Provenance"; `Suggested.lean` was not compared with that repository.
- Not tested: the second sources Kung–Rota–Yan, Aigner, Birkhoff and Rota (1964) could not be read; the first three are cited by name with no locator.
