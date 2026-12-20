# Review of GradedPosetsAndGeometricLattices (pull request #6060 at 4610b53)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The ordinal-sum grading of §1.5 is false when the first summand is empty, in the README and in `Suggested.lean` (the Lean statement yields `False` for `P = Empty`, `Q = Unit`); and the roadmap and LabelledPosetsAndRankSelection now supply each other. Every other statement, Check and worked value that was computed came out right, and the four findings of the previous review are repaired. There are four small corrections and three format notes, none blocking, and three points for the human reviewers.

## R01 (P2) — The ordinal-sum grading of §1.5 fails when `P` is empty

An implementer cannot prove `Sum.Lex.exists_gradeMinOrder`, and a consumer who applies it to an empty first summand derives a contradiction. The bullet "Ordinal sums" (README line 286) assumes only that `P` is finite and that every maximal element of `P` has grade `m`, and concludes that `P ⊕ₗ Q` has a grading with `ρ(inr q) = m + 1 + ρ(q)`. For `P = ∅` the hypothesis holds for every `m`, a minimal element `q` of `Q` is minimal in `P ⊕ₗ Q`, and a `GradeMinOrder` must give it grade `0`, not `m + 1`. The formula `rankGenFun R P + X^(m+1) rankGenFun R Q` fails in the same case (it gives `X^(m+1)` for `Q` a point). In Lean (`Suggested.lean` line 284) the binder is `[Finite P]`, which admits `Empty`: instantiating the theorem at `P = Empty`, `Q = Unit`, `m = 0` and using `isMin_grade` at `toLex (inr ())` proves `False`; I elaborated this against the file.

Smallest change: add nonemptiness of `P` to the bullet and `[Nonempty P]` to the Lean signature, and add the empty case as a Check beside the existing one ("for `P = ∅` and `Q` a point, the point is minimal and would have grade `m + 1`").

## R02 (P2) — The roadmap takes §1.1 of LabelledPosetsAndRankSelection and is at the same time a supplier of it

Neither roadmap can be placed before the other in the merge order. §3.2 here has `*Needs:* … LabelledPosetsAndRankSelection §1.1` (line 548), repeated in the Conventions (line 96) and under "From TauCetiRoadmap.LabelledPosetsAndRankSelection" (line 669). At this head `TauCetiRoadmap/LabelledPosetsAndRankSelection/README.md` has `GradedPosetsAndGeometricLattices §1.1` in the `*Needs:*` of its §§2.4 and 3.1 (lines 339, 388) and `§1.4` in those of §§3.2 and 3.3 (lines 417, 447), with a "From TauCetiRoadmap.GradedPosetsAndGeometricLattices" subsection (line 537); "Downstream consumers" here says the same ("LabelledPosetsAndRankSelection uses §§1.1 and 1.4"). The dependency check reports no problem although the two folders cite each other.

§3.2 does not use anything that §1.1 there constructs: the Conventions already define a linear extension as a bijection `w : Fin n → P` with `w(i) < w(j)` only if `i < j`, and `natCard_linearExtension` is written on `Fin (Fintype.card P) ≃ P` with no carrier of the other roadmap. Smallest change: remove LabelledPosetsAndRankSelection §1.1 from the `*Needs:*` of §3.2 and delete its supplier subsection; the sentence in the Conventions that the notion agrees with the one there can stay as prose.

## C01 — The Gaussian binomial coefficient and the count of `k`-dimensional subspaces are in the pinned Tau Ceti

The module docstring says the Gaussian-binomial value of §1.4 is not statable because "no Gaussian binomial coefficient exists at the pins", and §1.4 takes the subspace count from ArithmeticStatisticsPartIV §3.2. At the pin, `TauCeti/RingTheory/Polynomial/GaussianBinomial/Basic.lean` defines `TauCeti.gaussianBinomial (t : R) (n k : ℕ)`, and `TauCeti/LinearAlgebra/Submodule/CardFinrank.lean` proves `TauCeti.card_submodule_finrank_eq_gaussianBinomial`: for a finite division ring `K` and a finite `K`-vector space `V`, the number of `k`-dimensional subspaces is `gaussianBinomial (Fintype.card K) (finrank K V) k`. Correct the docstring, cite these two declarations in §1.4 and under "From Tau Ceti", and, if the value of `rankGenFun R (Submodule F (Fin n → F))` is wanted as a target, it can now be written.

## C02 — Five isomorphisms are stated in Lean as bare existence, while the README specifies the map

`Finpartition.nonempty_orderIso_Ici`, `Finpartition.nonempty_orderIso_Iic`, `nonempty_orderIso_supIrred_finiteLowerSets`, `nonempty_orderIso_finiteLowerSets` and `nonempty_orderIso_youngDiagram` are `Nonempty (_ ≃o _)`. The README gives each map (merge parts of `P`; restrict to each part; `p ↦ Iic p`; `x ↦ {a | a ≤ x}`; a diagram to its cells), and ExponentialStructuresAndPartitionLattice needs the maps of §1.2, not their existence: to read off the block counts of `[σ, π]` it must know where `σ` goes under `Set.Iic π ≃o ∏ Finpartition B`. The file already pins the map inside the statement in `Finpartition.exists_orderIso_setoid`, `exists_simple_matroid_orderIso` and `exists_orderIso_finpartition_flats`; the same form would serve here.

## C03 — The partition comparison of §2.5 and that of MatroidKazhdanLusztigPolynomials §3.3 are the same theorem on two carriers, and nothing connects the carriers

§2.5 says of the cycle matroid of the complete graph (TuttePolynomialAndArrangements §4.1) that it "has the same independent sets, so it is this matroid on the edge set". The two ground sets differ (pairs `i < j` here, `G.edgeSet` there), and no target in either roadmap states the identification, so the order isomorphism between flats and set partitions with rank `n − #blocks`, which MatroidKazhdanLusztigPolynomials §3.3 owns on main for the cycle matroid, would be proved a second time here. Either make the identification a stated item of §2.5 (the linear matroid of `completeGraphVector K α`, transported along `(i, j) ↦ {i, j}`, satisfies `IsGraphicMatroid` for the complete graph) and say which comparison is deduced from the other, or say in one clause that the two are proved independently.

## C04 — Theorem 3.4.1 of EC1 is on p. 290, not p. 291

The `*Source:*` line of §3.1 (line 507) gives "Theorem 3.4.1 (finite case), Prop. 3.4.3 and Example 3.4.4, p. 291". In the author's version the theorem is stated on p. 290 and its proof ends on p. 291; the References already say "pp. 290–291".

## N01 — Eleven hidden comments mark locators as unverified, and the rendered text does not show it

The locators to Kung–Rota–Yan (pp. 168–169), Aigner (Ch. II), Birkhoff (Chs. II–IV) and Rota (§7) carry `<!-- UNVERIFIED … -->`, which a reader of the rendered page never sees; what is shown is a chapter-level pointer presented like the checked ones. Say so in visible words, or give the section or theorem numbers once the books have been read.

## N02 — Three proved declarations of `Suggested.lean` ask an implementer for nothing

The `example` at line 88 (closed by `inferInstance`), `latticeOfSemilatticeInfOrderTop` (used by no statement of the file) and `Prod.gradeMinOrder` (proved in place) are finished; and the docstring's "Local copies, to be replaced by the supplier's declaration" is wording about the file's future. They could be marked as sanity checks or moved to README prose.

## N03 — `IncidenceAlgebra.mu` on `Finpartition s` needs an instance neither library supplies

`LocallyFiniteOrder (Finpartition s)` is not found by instance search at the pins (the Möbius transfer of §1.2 and `mu_sign_pos` on the partition lattice elaborate only with it as an explicit argument). One sentence in §1.2 would tell consumers to carry it as a hypothesis.

## Verified sound

Previous review (head abb8baf): R01, the mutual supply with MobiusFunctionsOfLattices, repaired — "this section does not define a second one" (§1.4), and the MobiusFunctionsOfLattices and TuttePolynomialAndArrangements folders at this head have no `*Needs:*` on this roadmap. R02, `sorry` in definitions, repaired — all 54 `sorry` are in theorems; the gradings and isomorphisms are stated as `∃ g : GradeMinOrder ℕ _, …`. R03 and the interval form of R04 no longer apply: the incidence-algebra layers left this folder. R04 repaired — `exists_simple_matroid_orderIso` is stated. C01 repaired (`OrderIso.mu_map`), C02 repaired (pp. 281, 284, 318, Exercise 3.100(b)), C03 repaired (§1.2 scoped to `Finset`), C04 repaired (names agree), C05 now true, N02 repaired; N01 and N03 no longer apply.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 grading from covers, height, uniqueness | `Fin 3`, `i ↦ 2i`; five-element poset; empty poset | cover `0 ⋖ 1` raises by 2; `ρ(1̂)` forced to 2 and 3; empty: all sides vacuous | holds | none |
| 1.1 maximal chains of `[s, t]`, `GradeOrder` only | `s = t`; `Fin 2` graded by `i + 1` | `1 = 0 + 1`, `krullDim = 0`; `2 = 2 − 1 + 1` | holds | none |
| 1.1 characterization, rank `n` | empty `P`; two-element antichain | empty: left `0 ≠ n + 1`, right true, so `Nonempty` needed and present; antichain `n = 0` both sides | holds | none |
| 1.2 partition lattice, covers, grading, intervals | `s = ∅`; `{1,2,3}`; `Π_4` by enumeration | one partition, grade `0`; `12|3 ⊔ 13|2 = ⊤`; ranks `1, 6, 7, 1` | holds | C02 |
| 1.2 join via chains, `part` off `s` | `x ∉ s` | `P.part x = ∅` (Mathlib definition), so a chain from `a ∈ s` stays in `s` | holds | none |
| 1.3 rank-generating functions | `Π_0`, `Π_4`; `Fin 2 × Fin 3`; `Fin 0` | `1`; `1 + 6X + 7X² + X³`; `1 + 2X + 2X² + X³`; `0 = 0` | holds | none |
| 1.4 subspaces, lower sets | `F₂²`; `1<3, 2<3, 2<4`; empty `Q` | `1 + 3X + X²`; sizes `0,1,1,2,2,3,3,4`; one lower set, no cover | holds | C01 |
| 1.5 ordinal sums | `P = Empty`, `Q = Unit`, `m = 0`; `Fin 2 ⊕ₗ Fin 2` | minimal `inr ()` gets grade `1 ≠ 0`, `False` derived in Lean; `1 + X + X² + X³` | fails for empty `P` | R01 |
| 1.5 products, sums, duals | `Fin 2 ⊕ Fin 2`; dual of a bounded graded poset | `2 + 2X`; `n − ρ(⊤) = 0` at the minimum | holds | none |
| 2.1 rank criteria, three forms | pentagon; `M₃`; `Π_4` `12|34`, `13|24`; lower form with `a ⋖ a ⊔ b` | `a ⋖ 1̂` false; equality; `0 + 3 < 2 + 2`; `ρ(a ⊓ b) ≥ ρ(b) − 1` forces the cover | holds both directions | none |
| 2.2 relative complements | three-chain; one-element lattice; `Finset α` | middle element has no complement, not atomistic; both sides true; `A ∪ (B ∖ X)` | holds | none |
| 2.3 geometric lattices, strict sign, atom matroid | `U_(2,3)`; six-element atomistic lattice; three-chain; one-element `L`; `t ⋗ s` in the route | `μ = 2`; `a ⋖ 1̂` fails; `μ = 0`; no atoms, one flat `∅`, height `0`; complement `y = s`, coatom `s` | holds | none |
| 2.3 flats are atomistic, rank is height | `F = cl ∅` | set of rank-one flats below is empty, `cl ∅` is the least flat | holds | none |
| 2.4 linear and affine matroids | `(1,0),(0,1),(1,1)`; `(1,0),(2,0)` in characteristic `≠ 2` and `2`; four points of Figure 3.7; empty `ι` | five flats; parallel, or a loop: `{1}` not a flat either way; ten flats, modular (`2 + 2 = 1 + 3`); `∅ = v⁻¹'(⊥)` | holds | none |
| 2.5 complete graphic matroid | `n = 0, 3, 4` by enumeration; characteristic 2 | one flat; five; fifteen with ranks `1, 6, 7, 1`; `e_i + e_j` still has forests as independent sets | holds | C03 |
| 3.1 `J_f`, join-irreducibles, Young's lattice | `ℕ`; empty `P`; `WithTop ℕ` both ways; infinite antichain | `J_f(ℕ) ≅ ℕ`; `∅` is minimal so not `SupIrred`, both sides empty; `ℕ ≠ WithTop ℕ` twice; one element of rank `0` | holds | C02, C04 |
| 3.2 order-preserving maps and chains | antichain of 2, `m = 2`; chain of 2, `m = 3`; `m = 1`, `P = ∅`; `e(2 × 3)`, `e(2 + 3)`, `k = 0` | `4 = 4`, surjective `2 = c_2`; `6 = 6 = 6` (maps, multichains, lower sets of `P × 2`), surjective `0 = 0`; `1 = 1`, surjective `0 = 0`; `5`, `10`, `1 = catalan 0` | holds | R02 (needs only) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 3.2 | EulerianPosetsAndCdIndex §1.1 | yes | yes | `numChains`, `numMultichains`; the local copies agree word for word |
| 1.3 | ExponentialFormulaAndLabelledStructures §2.1 | yes | yes | partitions of `s` into `k` blocks counted by `Nat.stirlingSecond` |
| 1.4 | ArithmeticStatisticsPartIV §3.2 | yes | yes | also in the pinned Tau Ceti (C01) |
| 1.4 (prose) | MobiusFunctionsOfLattices §6.3 | yes | yes | `instGradeMinOrderLowerSet` |
| 2.1 (prose) | MobiusFunctionsOfLattices §2.1 | yes | yes | weak condition implies upper semimodular |
| 2.3 | MobiusFunctionsOfLattices §§2.2, 2.3 | yes | yes | coatom recurrence with `s ⋖ a ≤ u`; weak sign |
| 2.3, 2.4 | MatroidKazhdanLusztigPolynomials §0.1 | yes | yes | flats as a lattice, graded by rank, upper semimodular |
| 2.5 (prose) | TuttePolynomialAndArrangements §4.1; MatroidKazhdanLusztigPolynomials §3.3 | yes | yes | C03 |
| 3.2 | LabelledPosetsAndRankSelection §1.1 | yes | yes (`LinExt P`) | that roadmap needs §§1.1, 1.4 here (R02) |

- Source locators checked against the text: 19 in EC1 (author's version of 15 July 2011, printed pages equal the page positions) and 12 in Ardila (arXiv:1409.2562v2); one needs correction (C04).
- Library declarations checked by `#check` at the pins: 36 named in the `*Needs:*` lines and supplier contracts, all found; `Finpartition.part`, `Prod.gradeOrder`, `Fin.gradeMinOrder`, `TauCeti.gaussianBinomial` and `TauCeti.card_submodule_finrank_eq_gaussianBinomial` read in their files.
- Cross-roadmap citations resolved at this head: 11 sections of 7 roadmaps.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the elaborated types of all 66 declarations were compared with the README (the three flagged binders are unused `Fintype`/`DecidableEq` arguments of the copied chain counts). One-tactic probe (`rfl`, `infer_instance`, `simp`, `simp_all`) on the 54 sorried theorems: none closes.
- Downstream use: the partition lattice for ExponentialStructuresAndPartitionLattice, 4 clauses: lattice on `Finpartition s` → §1.2 instance; isomorphism with `Setoid s` → `Finpartition.exists_orderIso_setoid`; grading `#s − #parts` → `Finpartition.exists_gradeMinOrder`; upper and lower intervals with their maps → §1.2 README, Lean existence only (C02).
- Downstream use: `μ` and the sign theorem on `Π_n` for IncidenceAlgebrasAndBinomialPosets, 4 clauses: transfer along the isomorphism → Tau Ceti `OrderIso.mu_map` (elaborated); atomistic and upper semimodular → `Finpartition.isAtomistic`, `Finpartition.isUpperModularLattice`; grading → §1.2; `LocallyFiniteOrder (Finpartition s)` → no instance at the pins, carried as a hypothesis (N03).
- Downstream use: gradings of `Submodule F V` and `LowerSet Q` for LabelledPosetsAndRankSelection §§3.2–3.3, 2 clauses: grade `finrank` → `Submodule.exists_gradeMinOrder_finrank`; grade `ncard` → `LowerSet.grade_eq_ncard` with MobiusFunctionsOfLattices §6.3.

Overlap check: read MobiusFunctionsOfLattices, MatroidKazhdanLusztigPolynomials, EulerianPosetsAndCdIndex, DifferentialPosets, CombinatorialConvexPolytopes; the cardinality grading of lower sets is owned by MobiusFunctionsOfLattices §6.3 and cited; the flats of the matroid of `K_n` as set partitions are owned by MatroidKazhdanLusztigPolynomials §3.3 on the cycle matroid and stated here on the vector configuration (C03); nothing else shared.

Source independence: 24 passages compared with 2 sources (14 with EC1, 10 with Ardila, among them six docstrings and two Conventions paragraphs), none shared beyond forced phrases; the ten flats of the Check of §2.4 are the example of EC1 Figure 3.7, cited; largest share EC1, 19 of 31 verified locators; contents compared with EC1 §§3.1–3.5: Layers 1, 2, 3 come in the order of §§3.1–3.2, 3.3, 3.4–3.5 but not one to one (§§1.2 and 1.4 draw on §§3.3, 3.4 and 3.10, §§2.3–2.5 on matroid theory that EC1 has only in a note); `*Needs:*` of §§2.1 and 3.1 force Layer 1 first. Kung–Rota–Yan, Aigner, Birkhoff and Rota were not read.

Research link: Rota's sign theorem (Rota 1964) and the correspondence between geometric lattices and simple matroids (Ardila 2015, §7.2) feed characteristic polynomials of matroids and arrangements; the partition lattice feeds Stanley's exponential structures (ExponentialStructuresAndPartitionLattice). Rests on the README's References and "Downstream consumers" and on Ardila §§4.2, 7.2 as read.

Scope: mainstream mathematics — Stanley, *Enumerative Combinatorics 1*, 2nd ed. (author's version of 2011 read; Cambridge University Press 2012 per the References), and Ardila's chapter of the *Handbook of Enumerative Combinatorics* (CRC 2015; arXiv text names the Handbook) state every headline; no cited author matches the pull request's author; the lowest rung is Mathlib's `GradeMinOrder`, `Finpartition`, `Matroid`.

## Not verifiable

- Kung–Rota–Yan pp. 168–169, Aigner Ch. II, Birkhoff Chs. II–IV: no legal copy; the locators the README marks as unverified stay unverified.
- Rota (1964), §7: the article resolves only to a paywalled page.
- The Axiom formalization named in the `*Source:*` lines and in "Provenance": its files were not opened.

Automatic checks set aside as false positives: two Mathlib lemmas of the `Submodule` namespace cited in §§1.4 and 2.1 were read as declarations of this roadmap, and both resolve at the pin; the one change outside the roadmap folders is the file that classifies the pull request's edits to existing roadmaps, which the repository's rules require and which has no entry for this new folder.

## Source issues

- **Error** in EC1 at Example 3.4.4(a), p. 291: the source says that for an infinite antichain the lattice of finite order ideals has infinitely many elements on each level; it should be on each level of positive rank, rank 0 holding only the empty ideal; affects nothing.

## For the human reviewers

- Scope: the three layers come in the order of EC1 §§3.1–3.5 (19 of the 31 locators checked are to EC1), though the sections do not map one to one and §§2.3–2.5 rest on Ardila §7.
- Licence: the README cites the Apache-2.0 repository AxiomMath/EnumerativeCombinatorics (commit 21382f1) file by file under "Provenance"; `Suggested.lean` was not compared with that repository.
- Not tested: the second sources Kung–Rota–Yan, Aigner, Birkhoff and Rota (1964) could not be read; their locators are chapter-level and marked unverified in hidden comments.
