# Review of GradedPosetsAndGeometricLattices (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** Changes are needed. No stated theorem, Check or worked value was found false: every statement computed in the degenerate cases came out right, and the EC1 statements agree with the author's text. The four findings are about the plan and the Lean file: the roadmap and MobiusFunctionsOfLattices now supply each other; ten definitions and instances of `Suggested.lean` have `sorry` in their bodies; §4.4 defines again an order complex that the pinned Tau Ceti already has; and the representation of geometric lattices by simple matroids, a headline of the Summary, is statable at the pins but not stated. There are five small corrections and three format notes, and three points for the human reviewers.

## R01 (P2) — The roadmap takes six sections from MobiusFunctionsOfLattices and, in the same pull request, becomes a supplier of it, so the two roadmaps supply each other

A roadmap has one direction of supply; here neither roadmap can be placed before the other. This README cites MobiusFunctionsOfLattices §§1.1, 1.2, 2.1, 2.2, 2.3, 3.1, 4.1 in the `*Needs:*` lines of §§2.1, 2.3, 4.3, 4.5, 5.2, 5.3 and under "From TauCetiRoadmap.MobiusFunctionsOfLattices". The Summary says "It feeds MobiusFunctionsOfLattices (the grading of lower sets)" and "Downstream consumers" repeats it (line 674). At this head `TauCetiRoadmap/MobiusFunctionsOfLattices/README.md` has `*Needs:* … GradedPosetsAndGeometricLattices §1.4` in its §6.3 (lines 497–498) and a new "From TauCetiRoadmap.GradedPosetsAndGeometricLattices" subsection (line 694). The dependency check passes only because it reads MobiusFunctionsOfLattices as it is on main, where the edge does not exist yet. Two longer loops close the same way at this head: §4.5 here needs MobiusFunctionsOfLattices §4.1, which now needs ExponentialStructuresAndPartitionLattice §1.1, which needs §1.2 here; and §§2.3–2.4 here need MatroidKazhdanLusztigPolynomials §0.1, whose roadmap takes TuttePolynomialAndArrangements §2.1, while TuttePolynomialAndArrangements §3 now needs §§2.3, 2.4, 5.3 here (its line 483).

The lower-set grading is also owned twice. MobiusFunctionsOfLattices on main already declares it (`instGradeMinOrderLowerSet`, used in its §6.3), and `LowerSet.instGradeMinOrderNcard` here is the same instance; its docstring says the proof is taken from that file.

Smallest change in this folder: in §1.4 cite MobiusFunctionsOfLattices §6.3 for the grading of `LowerSet Q` by cardinality and keep only what is new here (the cover characterisation and the rank-generating function); delete MobiusFunctionsOfLattices from the Summary's "It feeds …" sentence and from "Downstream consumers". The reverse citations in MobiusFunctionsOfLattices (of §1.4 here, and of ExponentialStructuresAndPartitionLattice §1.1 for a decomposition its §4.1 proves itself on main) then have nothing to point at and go with them. For the third loop, either state the two facts about flats that §§2.3–2.4 use directly on `{F // M.IsFlat F}`, as `isLUB_rankOne_flats` already does, or say which roadmap is first.

## R02 (P2) — Ten definitions and instances of `Suggested.lean` have `sorry` in their bodies, and later theorems are stated through them

The file is the acceptance test, and a definition is only as trustworthy as its body: every statement that mentions one of these inherits an unproved obligation that no theorem names. The ten are `gradeMinOrderOfCovBy` (line 70), `Finpartition.instLatticeFinset` (123), `Finpartition.orderIsoSetoid` (136), `Finpartition.instGradeMinOrder` (149), `Setoid.instGradeMinOrder` (156), `Submodule.instGradeMinOrderFinrank` (204), `LowerSet.instGradeMinOrderNcard` (213, one field), `Prod.gradeMinOrder'` (229), `linearMatroid` (293, three arguments) and `orderComplex` (396). `rankGenFun_finpartition`, `Finpartition.isAtomistic`, `Finpartition.isUpperModularLattice`, `isFlat_linearMatroid_iff`, `isFlat_affineMatroid_iff`, `X_mul_charPoly_finpartition` and `mu_withBot_withTop_eq_reducedEulerChar` are stated through them. The module docstring says "Definitions carry honest data"; the data fields are real, but the proof fields are the targets of §§1.1, 1.2, 1.4, 1.5 and 2.4 themselves.

I checked each omitted field as mathematics and found none false, so the repair is one of form. Either prove the fields (they are short, and `LowerSet.instGradeMinOrderNcard` already proves two of its three), or state each as a theorem with the data inside, in the form the file already uses for `nonempty_gradeMinOrder_of_isUpperModularLattice` and `Finpartition.nonempty_orderIso_Ici`: for instance `∃ g : GradeMinOrder ℕ (Finpartition s), ∀ P, @grade ℕ _ _ _ g.toGradeOrder P = s.card - P.parts.card`, and `Nonempty (Finpartition s ≃o Setoid s)` with the clause on parts. `orderComplex` goes by R03.

## R03 (P2) — §4.4 defines the order complex again, although the pinned Tau Ceti has it with its proof

A new roadmap cites what the library has. `TauCeti.AbstractSimplicialComplex.orderComplex` in `TauCeti/AlgebraicTopology/SimplicialComplex/OrderComplex.lean` is, for any preorder `P`, the Mathlib `AbstractSimplicialComplex P` whose faces are the nonempty finite chains: the same face set as `orderComplex` here (line 396), with the lower-set field proved where this file has `sorry`, and with `mem_orderComplex_iff` and functoriality beside it. Neither §4.4 nor "From Tau Ceti" mentions it.

Repair: delete the `def`, import that module, state `reducedEulerChar` and Prop. 3.8.6 on Tau Ceti's complex, and list the declaration under "From Tau Ceti" and in the `*Needs:*` of §4.4.

## R04 (P2) — The theorem that finite geometric lattices are the lattices of flats of finite simple matroids is a headline of the Summary, is statable at the pins, and is not stated

The module docstring says the atom matroid and its isomorphism are "Not statable at the pins" because "they need the lattice of flats of MatroidKazhdanLusztigPolynomials §0.1". An order isomorphism needs only the inclusion order on the subtype of flats, which the file itself uses in `isLUB_rankOne_flats`. This elaborates against the file's imports (simplicity written as "the empty set and every singleton are flats"):

```lean
theorem exists_simple_matroid_orderIso (L : Type*) [Lattice L] [Finite L] [OrderBot L]
    [IsAtomistic L] [IsUpperModularLattice L] :
    ∃ M : Matroid {a : L // IsAtom a}, M.E = Set.univ ∧ M.IsFlat ∅ ∧ (∀ a, M.IsFlat {a}) ∧
      Nonempty (L ≃o {F // M.IsFlat F}) := by
  sorry
```

Add it (or the author's preferred form) and correct the docstring. The same holds for the Summary's sentence that `μ(s, t)` is the reduced Euler characteristic of the order complex of the open interval `(s, t)`: the file states only the `WithBot (WithTop P)` form, and the interval form of §4.4 is statable with `Set.Ioo s t`.

## C01 — The Tau Ceti lemma cited as `IncidenceAlgebra.mu_map` is `OrderIso.mu_map`

§1.2 (line 172), the `*Needs:*` of §4.5 (line 582) and "From Tau Ceti" (line 756) name `IncidenceAlgebra.mu_map`. At the pin, `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean` declares `mu_map` in the namespace `OrderIso` (`OrderIso.mu_map (e : α ≃o β) (a b : α) : mu 𝕜 (e a) (e b) = mu 𝕜 a b`); `#check @IncidenceAlgebra.mu_map` fails. `IncidenceAlgebra.map_mu`, cited beside it, is right. Replace the name in the three places.

## C02 — Four source locators do not lead to the statement

Checked against the author's version of EC1 that the References name. (i) §1.1 cites "3.1.15, 3.1.24" (line 131): EC1 has no items with these numbers (§3.1 has only Example 3.1.1); the rank function and `ρ(s, t) = ℓ(s, t)` are on p. 281. (ii) §1.3 cites "§3.1, p. 282, (3.3) and (3.35)" (line 225): the rank-generating function is defined on p. 281, (3.3) is in §3.2 on p. 284, and (3.35) is in Example 3.10.4 on p. 318. (iii) §2.3 cites "§3.10 (Prop. 3.10.1 and the remark on geometric lattices)" for the strict sign (line 366): §3.10 has no such remark; the strict statement is Exercise 3.100(b), p. 428, and the route of §2.3 is that of its parts (a)–(b). (iv) Since "Scope and ownership" puts the book's exercises outside the roadmap, say there that Exercise 3.100(b) is the one exception.

## C03 — §1.2 states the lattice of `Finpartition a` for a modular or distributive lattice `α`, while the Lean file and every later section use finite sets only

The first bullet of §1.2 (lines 153–159) claims a join-semilattice for `a` in a modular lattice and a lattice in a distributive one, under the names `Finpartition.instSemilatticeSup` and `Finpartition.instLattice`, with an open Mathlib pull request as its only reference. `Suggested.lean` declares `Finpartition.instLatticeFinset` for `s : Finset α` and nothing more general, and the headline is about finite sets. Either make the general statement a target with its own route (in a modular lattice the sets of parts whose join lies above a given `x ≤ a` are closed under intersection, which gives the merge), or scope the bullet to `Finset α` and keep the general form as a remark on where Mathlib is heading.

## C04 — Several results have one name in the README and another, or none, in the Lean file

A prose statement cannot be matched to its formal one. README `Prod.gradeMinOrder` is `Prod.gradeMinOrder'`; `charPoly_finpartition` is `X_mul_charPoly_finpartition`; `moebiusAlgebraEquiv` is `exists_algEquiv_moebiusDelta`; `orderIsoFiniteLowerSets` and `YoungDiagram.orderIsoFiniteLowerSets` are `nonempty_orderIso_finiteLowerSets` and `nonempty_orderIso_youngDiagram`; `Finpartition.orderIsoIci` is `Finpartition.nonempty_orderIso_Ici`; and `Finpartition.covBy_iff`, `Finpartition.card_parts_eq_natCard_quotient` and `natCard_linearExtension_fin_two_prod` appear in no README bullet. Use one name for each.

## C05 — The description's sentence "targets are `sorry`'d theorems and definitions have real bodies" does not hold for this folder

Ten definitions and instances have `sorry` in their bodies (R02). After the repair the sentence is true; until then it should read "the data fields of definitions are real; ten carry `sorry` in proof fields".

## N01 — About thirty names in code font are declared nowhere

Examples: `grade_eq_grade`, `nonempty_gradeMinOrder_iff`, `isMaxChain_Icc_iff_covBy`, `rankGenFun_pi`, `rankGenFun_congr`, `isAtomistic_Icc`, `atomMatroid`, `tfae_isUnit`, `card_span_eq_top`, `charPoly_congr`, `charPoly_prod`, `mu_bot_top_eq_sum_crosscut_dual`. A reader who searches for them finds nothing and cannot tell a proposal from a declaration. Write proposed names in prose, or declare them.

## N02 — The README and one docstring refer to an open Mathlib pull request by number and by its state

Lines 156, 745–746 and 833 of the README and line 121 of `Suggested.lean` ("the open Mathlib pull request #46395", "when it lands"). A reader a year on cannot use this; describe the construction and drop the number and the state.

## N03 — §5.1 is written for a finite meet-semilattice with a top element, the Lean statements for a bounded lattice

`moebiusDelta` and the three theorems after it take `[Lattice L] [BoundedOrder L]`. The two classes of objects agree (§2.1), so nothing is lost; one sentence in §5.1 saying so would match the two.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 grading from covers; height | `Fin 3` with `i ↦ 2i`; five-element poset `0̂<a<1̂`, `0̂<b<c<1̂`; empty poset | `2i` jumps by 2 on a cover; `ρ(1̂)` forced to 2 and 3; empty: left side `0 ≠ n+1`, right side true | Checks true; `Nonempty` needed | none |
| 1.1 lengths in `[s,t]` for `GradeOrder` | `Fin 2` graded by `i+1`; `s = t` | chain `{0,1}`: `2 = 2−1+1`; `s=t`: `1 = 0+1`, `krullDim = 0` | holds | none |
| 1.2 partition lattice | `s = ∅`; `{1,2,3}`; `Π_4` | one partition, grade `0−0=0`; `12|3 ⊔ 13|2 = ⊤`, meet `⊥`; ranks `1,6,7,1`, total 15 | holds | R02, C03 |
| 1.3 rank-generating function of `Π_n` | `n = 0, 4` | `n=0`: `S(0,0)=1`; `n=4`: `1+6X+7X²+X³`; sum to `n−1` gives `0` at `n=0` | holds; (3.35) is for `n ≥ 1` | C02 |
| 1.4 lower sets | `1<3, 2<3, 2<4` | eight lower sets, sizes `0,1,1,2,2,3,3,4` → `1+2X+2X²+2X³+X⁴` | Check true | R01 |
| 1.5 sums, ordinal sums, products, duals | `Fin 2 ⊕ₗ Fin 2`; point ⊔ chain, then `⊕ₗ Fin 1`; `Fin 2 × Fin 3` | `1+X+X²+X³`; top covers grades 0 and 1; `(1+X)(1+X+X²) = 1+2X+2X²+X³` | holds | R02 (`Prod.gradeMinOrder'`) |
| 2.1 rank criteria | pentagon; `M₃`; `Π_4`, `12|34`, `13|24`; empty lattice | pentagon: `0̂ ⋖ c`, `a ⋖ 1̂` false; `M₃` equality; `0+3 < 2+2`; empty: both sides vacuous | holds both directions | none |
| 2.2 Prop. 3.3.3 | three-chain; `Finset α` | chain: `x` has no complement, not atomistic; complement of `X` in `[A,B]` is `A ∪ (B∖X)` | holds | none |
| 2.3 geometric lattices, strict sign | `U_(2,3)`; six-element atomistic non-semimodular lattice; three-chain; `Π_3`; `F₂²` | `μ=2`; `a ⋖ 1̂` fails, `μ(0̂,1̂)=1`; `μ=0`; `2`; `2` | holds; `isLUB_rankOne_flats` true also for `F = cl ∅` (empty set of atoms) | R04, C02 |
| 2.4 linear and affine matroids | `(1,0),(0,1),(1,1)`; Figure 3.7; `(1,0),(2,0)` also in characteristic 2 | `U_(2,3)`, 5 flats; 10 flats, rank identity checked on line/line, point/line, point/point; `{1}` not a flat (parallel, or a loop) | holds | R02 (`linearMatroid`) |
| 3.1 `J_f`, Young's lattice | `ℕ`; infinite antichain | `J_f(ℕ) ≅ ℕ`; one element of rank 0, infinitely many of rank 1; `1,1,2,3,5,7` | holds | none |
| 3.2 order-preserving maps | antichain of 2, `m=2`; chain, `m=2`; `m=0,1`; `P=∅` | 4 maps = 4 multichains, 2 surjective = `c_2`; 3 maps; `m=0`: `1` iff `P=∅` on both sides; `e(∅)=1=c_0` | holds, also at `m=0` | none |
| 4.1 units | two-chain, diagonal `2,3` | inverse over `ℚ`: `1/2, −1/6, 1/3`; not a unit over `ℤ` | holds | none |
| 4.2 `(ζ−1)^k`, `(2−ζ)⁻¹` | `B_2`; three-chain; `k=0`; `s ≰ t` | `1+2=3`; `1+1=2`; `[s=t]` both sides; `0` both sides | holds | none |
| 4.3 chains, `B_n`, spanning sets | `ℕ`; `F₂¹`, `F₂²`, `n=0` | `μ(2,3)=−1`, `μ(2,4)=0`; `−1+3=2`; `2−9+15=8`; `n=0`: `1` | holds | none |
| 4.4 order complex | `P=∅`; 2-antichain; 2-chain | `−1`; `−1+2=1`; `−1+2−1=0` | holds | R03, R04 |
| 4.5 `μ` on partitions, (3.38) | `n=0,3` | `n=0`: `1 = descPochhammer 0`; `X³−3X²+2X` | holds | C01 |
| 5.1 Möbius algebra | two-chain, meet and join | `(1̂−0̂)² = 1̂−0̂`; with join `0̂−1̂`; `θ(δ_t)(u) = Σ_{u≤s≤t} μ(s,t) = [u=t]` | holds | N03 |
| 5.2 crosscut theorem | `M₃`; `X` ∪ `{⊤}`; one-element lattice; two-chain | `3−1=2`; `(3−1)+(−3+1)=0`; `X=∅`, `Y=∅`, sum `1=μ`; coatom `⊥`, hypothesis of vanishing false | holds | none |
| 5.3 characteristic polynomial | `Π_3`; `F₂²`; three-chain; `U_(2,4)` | `X²−3X+2`; `(X−1)(X−2)`; `X²−X`; `X²−4X+3` | holds | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 3.2, 4.2, 4.4 | EulerianPosetsAndCdIndex §1.1 | yes | yes | `numChains`, `numMultichains` copied verbatim; Philip Hall at `m = 1` |
| 1.3 | ExponentialFormulaAndLabelledStructures §2.1 | yes | yes | partitions of `s` with `k` blocks counted by `Nat.stirlingSecond` |
| 1.4, 4.3, 5.3 | ArithmeticStatisticsPartIV §3.2 | yes | yes | subspace count and the recurrence |
| 2.1 | MobiusFunctionsOfLattices §2.1 | yes | yes | R01 |
| 2.3 | MobiusFunctionsOfLattices §§2.2, 2.3 | yes | yes | coatom recurrence with `s ⋖ a ≤ u`; weak sign |
| 2.3, 2.4 | MatroidKazhdanLusztigPolynomials §0.1 | yes (open pull request adding the roadmap) | yes | flats lattice, graded, upper semimodular; R01 |
| 3.2 | SymmetricFunctions §5.2 | yes | yes | linear extension as a bijection `Fin n → P` |
| 4.3, 5.3 | MobiusFunctionsOfLattices §§1.1, 1.2, 3.1 | yes | yes | |
| 4.3, 4.5 | SymbolicMethodAndCombinatorialClasses §1.4 | yes | yes | dual form needs finite `Ici`, true here |
| 4.5 | MobiusFunctionsOfLattices §§1.1, 4.1 | yes | yes | on `Setoid`; R01 |
| 4.5 | StirlingLahAndBellNumbers §1.2 | yes | yes | coefficients of `descPochhammer` |
| 5.2 | MobiusFunctionsOfLattices §1.1 | yes | yes | |

- Source locators checked against the text: 33 in EC1 (author's version of 15 July 2011); 4 need correction (C02).
- Library declarations opened or elaborated at the pin: 41; one misnamed (C01); `TauCeti.upperSetEquivAntichains` and `TauCeti.Order.IsCatenary.krullDim_Icc_eq_length` read in their files.
- Cross-roadmap citations resolved: 13 sections of 8 roadmaps, plus two prose pointers (ExponentialStructuresAndPartitionLattice §1.1, TuttePolynomialAndArrangements §2.1).
- Dependency check output: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)` (it reads MobiusFunctionsOfLattices on main; see R01).
- Elaboration: a copy of `Suggested.lean` elaborates with `sorry` as the only warning; `#check @name` types of all 61 declarations compared with the README; the three "lost binder" leads (`numChains`, `numMultichains`, `moebiusDelta`) drop only unused `Fintype`/`DecidableEq` binders.
- One-tactic probe (`simp`, `rfl`, `infer_instance`) on every sorried theorem: none closes. The proved `example` at line 83 and `Finpartition.instBoundedOrderFinset` are instance bookkeeping.
- Downstream use: the crosscut theorem for subgroup lattices (FiniteGroupInvariants §5.1), 5 clauses: finite bounded lattice → Mathlib; `X` with `⊤ ∉ X` and the covering condition → §5.2; `μ` → Mathlib; meet of a subset → `Finset.inf`; interval form → §5.2 with MobiusFunctionsOfLattices §1.1.
- Downstream use: the intersection lattice of a central arrangement is geometric with characteristic polynomial `χ` (TuttePolynomialAndArrangements §3), 5 clauses: linear matroid → §2.4; flats as preimages of subspaces → §2.4; lattice of flats, grading, semimodularity → MatroidKazhdanLusztigPolynomials §0.1; atomistic → §2.3; `χ` → §5.3.
- Downstream use: the partition lattice of ExponentialStructuresAndPartitionLattice, 4 clauses: lattice on `Finpartition s` → §1.2; isomorphism with `Setoid` → §1.2; grading → §1.2; upper and lower intervals → §1.2.

Overlap check: read MobiusFunctionsOfLattices, EulerianPosetsAndCdIndex, MatroidKazhdanLusztigPolynomials, TuttePolynomialAndArrangements; the grading of lower sets by cardinality is shared with MobiusFunctionsOfLattices, which owns it on main (R01); `η^k = c_k` is a step of the route of EulerianPosetsAndCdIndex §1.1 and a target only here; `μ` of the boolean algebra is an Example of MobiusFunctionsOfLattices Layer 1 and a target only here; nothing else shared.

Source independence: 43 passages compared with 1 source (33 locators and 10 further passages of prose and docstrings), none shared beyond seven consecutive words of a forced phrase; largest share EC1, 58 of 58 source locators (the Axiom formalization is cited by file name 25 times, not by statement); contents compared with EC1: the layers run in the order of §§3.1–3.10 (Layer 1 ↔ 3.1–3.2, Layer 2 ↔ 3.3, Layer 3 ↔ 3.4–3.5, Layer 4 ↔ 3.6, 3.8 and parts of 3.10, Layer 5 ↔ 3.9–3.10) but not one to one: 17 sections against 9 book sections, §§1.2, 1.4, 4.3, 4.5 each draw on two of them, §3.7 is left to another roadmap; flagged to the human reviewers.

Research link: The crosscut theorem and the sign theorem are Rota (1964); Layer 5 feeds P. Hall's vanishing theorem for subgroup lattices (FiniteGroupInvariants §5.1) and characteristic polynomials of arrangements and matroids (TuttePolynomialAndArrangements, MatroidKazhdanLusztigPolynomials). Rests on the README's References and "Downstream consumers".

## Not verifiable

- The open Mathlib pull request that §1.2 describes (`mergeAlong` and its lemmas): not read; an open pull request is not a source at the pin.
- The Axiom formalization named in each `*Source:*` line and in "Provenance": its files were not opened, so the file-by-file table was not checked.
- Rota (1964) and Weisner (1935) in the References carry no locator in the layers and were not opened.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in EC1 at Example 3.4.4(a), p. 291: the source says that for an infinite antichain `P` the lattice of finite order ideals has infinitely many elements on each level; it should be on each level of positive rank, since rank 0 holds only the empty ideal; affects nothing.

## For the human reviewers

- Scope: every source locator of the README is to one textbook (Stanley, EC1, §§3.1–3.10, 58 locators); the Summary says the material is that of these sections, and the layers run in their order though not one to one.
- Licence: the README and the description say the roadmap was written from the book and from the Apache-2.0 repository AxiomMath/EnumerativeCombinatorics (commit 21382f1), cited file by file under "Provenance"; `Suggested.lean` was not compared with that repository.
- Not tested: the "Provenance" table and the claim that Axiom's definitions differ from the README's conventions.
