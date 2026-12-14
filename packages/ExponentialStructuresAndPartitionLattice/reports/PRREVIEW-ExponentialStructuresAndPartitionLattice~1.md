# Review of ExponentialStructuresAndPartitionLattice (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** Changes are needed, for two small repairs: a definition and an instance of `Suggested.lean` carry `sorry` in their bodies (both have short real proofs, checked here), and one Check of §5.3 asserts that a pair of permutations is not unique at `n = 1`, where it is. Every identity, count and worked value recomputed here agrees with the text. There are six small corrections and three format notes, none blocking. Stanley's EC2, which carries almost every locator, could not be read legally, so its theorem numbers and pages are unverified; that and two other points are left to the human reviewers.

## R01 (P2) — A definition and an instance of `Suggested.lean` have `sorry` in their bodies, and two headline statements are stated over them

`multiplicativeSubmonoid` (lines 172–175 of `Suggested.lean`) proves its two closure fields by `sorry`, and the `Monoid (FormalSubstitution R)` instance (lines 205–208) proves `mul_assoc`, `one_mul` and `mul_one` by `sorry`. The monoid anti-isomorphism of Theorem 5.1.11 (`exists_mulEquiv_multiplicativeEGF`) and `FormalSubstitution.nonempty_mulEquiv_units` are then statements about a monoid whose laws nobody has proved, so the file's acceptance test rests on unproved structure, and the description's sentence "definitions have real bodies" does not hold for this folder.

Both have real bodies of one line per field, which elaborate against the built module at the pins. For the instance: `mul_assoc φ ψ χ := FormalSubstitution.ext (subst_comp_subst_apply (HasSubst.of_constantCoeff_zero' ψ.constantCoeff_toPowerSeries) (HasSubst.of_constantCoeff_zero' χ.constantCoeff_toPowerSeries) _)`, `one_mul φ := FormalSubstitution.ext (subst_X (HasSubst.of_constantCoeff_zero' φ.constantCoeff_toPowerSeries))`, `mul_one φ := FormalSubstitution.ext (X_subst (f := φ.toPowerSeries))`. For the submonoid, it is enough that it stands after the two sorried theorems it needs, which the file already has: `mul_mem' := fun ⟨_, hf⟩ ⟨_, hg⟩ => ⟨_, isMultiplicativeWith_mul hf hg⟩` and `one_mem' := ⟨_, isMultiplicativeWith_one⟩`.

## R02 (P2) — The last Check of §5.3 says the pair `{σ, τ}` is not unique at `n = 1`; it is unique there

The Check at README lines 701–702 says of `n = 1` that "the uniqueness of the pair fails only there, which is why the count is stated for `n ≥ 2`". At `n = 1` the only permutation is the identity, so `A = [2] = P_σ + P_τ` forces `σ = τ = 1` and the unordered pair is unique. What fails is the two-to-one count: for `n ≥ 2` an irreducible matrix comes from the two distinct ordered pairs `(σ, τ)` and `(τ, σ)`, while at `n = 1` these coincide, so `2 f_2(1) = 2 ≠ 1! · 0! = 1`. A reader who takes the sentence at its word looks for a second decomposition of `[2]` that does not exist.

Replace the clause by: "the ordered pairs `(σ, τ)` and `(τ, σ)` coincide only there, so the matrix arises from one ordered pair, not two, which is why the count is stated for `n ≥ 2` and `f_2(1) = 1`".

## C01 — The second half of Proposition 5.3.1 in §3.3 is FormalLagrangeInversion §7.2 after the identification the README itself makes

§3.3 states `R = X · exp R` as a target (second conjunct of `egf_allForestCount`), then notes that `R` is the tree function `T` of FormalLagrangeInversion §7.2, because `r(n) = n^{n−1}` by its §7.3 through the bridge of §3.1. FormalLagrangeInversion §7.2, on main, already states `T = X e^T` with the same locator (EC2 Proposition 5.3.1), and the Scope section here says the tree function belongs to that roadmap. So the conjunct is a second statement of a theorem another roadmap owns. Either keep it and say in one clause how it differs (a proof by removing the root, with no Lagrange inversion and no count of trees), or state it as the corollary of FormalLagrangeInversion §§7.2–7.3 and keep only `egf p = exp R` as this section's target.

## C02 — The forest hypothesis of "Roots and children" in §3.1 is not used

`∑_v numChildren p v + #rootSet p = #V` holds for every function `p : V → Option V`: each vertex is either a root or the child of exactly one vertex. A proof with no hypothesis on `p` elaborates at the pins (partition `univ` by the value of `p`). As written, `IsRootedForest.sum_numChildren_add_card_rootSet` suggests that acyclicity enters. Drop the hypothesis, in the README sentence and in the Lean statement.

## C03 — `isMultiplicativeWith_zeta` holds by unfolding

After `intro n σ π h`, `simp [IncidenceAlgebra.zeta_apply, h]` closes it at the pins: both sides are `1`. As a target of the acceptance file it asks an implementer for nothing. The README keeps the fact as an API bullet of §2.1; in `Suggested.lean` mark it as a sanity check of `IsMultiplicativeWith`, or leave it to the README.

## C04 — A hidden comment in the Source line of §4.3 leaves open what the Scope section decides

README lines 578–580 hold an HTML comment saying that Examples 5.5.2(a)–(c) of EC2 are not checked and that it is still to be decided whether they belong here. The Scope section says definitely that exponential structures other than the partition lattices and the r-partitions are outside this roadmap. A reader of the source file sees an undecided scope, a reader of the rendered page does not see the doubt at all. Remove the comment; if the three examples are to be named, name them in the Scope sentence once they have been read.

## C05 — The Summary says the roadmap follows Chapter 5 of EC2 and that all of it rests on the interval decomposition; Layer 3 does not

The first paragraph says the roadmap "builds the enumerative theory that rests on that fact, after Chapter 5 of Stanley's *Enumerative Combinatorics*". Layer 3 (rooted forests) uses nothing of Layers 1 and 2, and Layers 4 and 5 use nothing of it: its `*Needs:*` lines cite only SpanningTreesAndShortestPaths, ExponentialFormulaAndLabelledStructures, Tau Ceti and Mathlib. And a roadmap's organisation is stated as its own, not as a source's. Would read true as: "This roadmap builds the enumerative theory that rests on that fact, and the enumeration of labelled rooted forests by numbers of children", with Stanley cited at the statements, as the layers already do. The heading "2.3 Theorem 5.1.11" names a section by a source's number; a mathematical title (for instance "Convolution as composition of exponential generating functions") would serve a reader without the book.

## C06 — The module docstring calls "not statable at the pins" two things that are statable and owned elsewhere

The last paragraph of the docstring of `Suggested.lean` lists as not statable the count of set partitions by block type and the upper and lower intervals of `Finpartition`. Both are statable at the pins (`Finpartition`, `Multiset.bell`, `Set.Ici`, `Set.Iic` are in the pinned Mathlib); they are absent because BellPolynomialsAndRiordanArrays §4.2 and GradedPosetsAndGeometricLattices §1.2 own them. Say "owned by … and not restated here", and keep "not statable" for the compatibility with the `Setoid` isomorphism, which does lack its carrier.

## N01 — Mathlib pull-request numbers in the README

Lines 120 and 788 cite open Mathlib pull requests by number. They date the text; "an open Mathlib pull request adding `Finpartition.congr`" and "… a lattice structure" say the same without the numbers.

## N02 — Six names in code font are declared nowhere

`ncard_of_isMaxChain_pi` (§1.2), `IsRootedForest.existsUnique_root` (§3.1), `exists_numChildren_eq_iff` (§3.2), `isLineSumComponent_permMatrix_add_permMatrix_iff` (§5.3), `multiplicativeEGF_one` (§2.3) and, as this roadmap's name, `Finpartition.congr` (§1.1) are not in `Suggested.lean`, so a reader cannot tell a proposed name from a declared one. Write them in prose as proposed names, or declare them.

## N03 — `IsExponentialStructure.type` picks its list by choice

The definition takes the list `b` from `Classical.choose`. The independence statement `map_eq_type_parts` makes this harmless, and the README says so. An option, if the choice is unwanted: define the parts as the multiset every admissible list shares.

## Questions for the author

- §3.1 cites "Proposition 5.3.2(e)" for the count `(n + 1)^{n − 1}` and parts (a)–(d) for the other counts. Does the printed Proposition 5.3.2 carry these letters, or are they labels of the Axiom blueprint? FormalLagrangeInversion §7.3 cites the same proposition without letters and at p. 26, while §3.1 gives pp. 23–25 for the section. No legal copy of EC2 was available to check.
- The References say page numbers for EC2 refer to the 1999 printing, and the description says EC2 was not available. Were pages 45 and 51 and pp. 23–25 read from the book, or taken from the docstrings of the Axiom files (which give "p. 45" and "pp. 44–54")? If the latter, the References should say so.
- The Conventions say the simultaneous reading of (E3) is "the reading in which Stanley's exponents `a_i` are those of both products". Is that Stanley's wording of Definition 5.5.1, or the reading of the Axiom file? The equivalence proved in §4.1 makes the mathematics independent of the answer.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 interval decomposition | `Fin 4`, `⊥ ≤ 01\|23`; `Fin 5`, `0\|1\|2\|34 ≤ 012\|34`; `01\|2 ≤ ⊤` on `Fin 3`; `σ = π` | 4 = 2·2; 5 = #Π_3·#Π_1; interval 2 vs wrong model `Π_3` = 5; point | holds; EC1 Ex. 3.10.4 read | none |
| 1.2 products: intervals, minimal elements, chains | `Π_2 × Π_2`; chain × antichain; `m = 0` | 1 minimal, chains of 1+1+1 = 3; minimal 1·2 = 2; empty product 1 element, chain 1 | holds; not closed by library search | none |
| 1.3 factors determined | `{2}` vs `{2,1}`; `{2}` vs `{2,0}`; `{2,2}` vs `{3,1}`; route: rank `k−1` with `C(k,2)` atoms | sums 2 ≠ 3; `Π_0` one element; 4 ≠ 5; convexity forces one block of size `k`, count `∑ C(b_j,k)` | holds; both hypotheses needed | none |
| 2.1 multiplicative sequences | `ζζ`; `μ`; `F = #σ`; `f ≡ 2` over ℤ, ℚ; `n = 0`; composition law at `(⊥,⊤)` | Bell 1,2,5,15; `(−1)^{n−1}(n−1)!`; needs `f(1)² = 2`; diagonal `f(1)^{#π}`; `F_0 = 1`; `∑_τ g(#τ)∏f(#B)` | holds | C03 (zeta closes by simp) |
| 2.2 composition monoid | `X²∘(X+X²)`, `(X+X²)∘X²`; inverse of `X+X²`; monoid laws | `X²+2X³+X⁴` vs `X²+X⁴`; `X−X²+2X³−5X⁴`; three laws elaborate with one library lemma each | holds; convention equals `TauCeti.FormalCoordinate` Mul | R01 |
| 2.3 Theorem 5.1.11 | `F = ζ`, `g = (1,1,0,…)`, `n = 4`, both orders; `φ(δ)`; `φ(μ)` | `FG`: 8 = 4!·[X⁴](e^{2X}−1)/2; `GF`: 10 = involutions of 4; `X`; `log(1+X)`, values 1,−1,2,−6,24 | holds; order `φ(G)(φ(F))` right | none |
| 3.1 rooted forests | `#V = 0, 2, 3`; `R = {0,2}` on `Fin 3`; 2-cycle; `R = ∅` | 1 = 1^0; 3; 16 = 9+6+1; edge sets `{01}`, `{12}` = 2·3^0; not a forest; `rootedForests ⊤ ∅` empty iff `V` nonempty | holds | C02 |
| 3.2 degree polynomial, 5.3.4, 5.3.5 | `n = 2, 3`, `S = {0}`; `S = ∅`; `k = n`; `δ = (2,0,0)`, `(1,1,0)`; types `{2,0,0}`, `{1,1,0}`; determinant route | `X₀`; `X₀(X₀+X₁+X₂)`; 0; 1 = C(n−1,n−1); 1 and 2; 3·2·2 = 12 = 6·2·1 = 1·2!·3!; `(∑X)^{n−#S−1}∑_{S}X_s` | holds | none |
| 3.3 EGFs of forests | `k = 0`; `k = 2, n = 3`; `p(0..3)`; `r(1..4)`; unrooted trees | `1 = 1`; 6 = 3!·1; 1,1,3,16; 1,2,9,64; coefficient ½ vs 1 | holds | C01 |
| 4.1 exponential structures | `Q = Π`; `Q_0`; chains `Fin n`; `Q_1`; one-list vs two-list (E3); top of `Q_n` | `M ≡ 1`; `m = 0` satisfies (E3); 3-chain is no `Π_k` (1,1,2,5); one element; `[ρ_j,⊤] ≅ Π_{b_j}` by chain length; `k ∈ {0,1}` at `n = 1` | holds; equivalence of readings rederived | N03 |
| 4.2 Lemma 5.5.3, Thm 5.5.4, Cor 5.5.5 | `Π_4`, `λ = (2,1,1)`; 2-partitions `n = 2, 3`; `n = 0`; `Π_3` | 6·4 = 24; 1·4 = 2·2 = 4; 1, 3, 16 from `exp ∑ Xⁿ/n!²`; `h(0) = g(0)`; 1·6 = 3·2 = 1·6 | holds | none |
| 4.3 r-partitions | `r = 2`, `n = 1, 2, 3`; `r = 0`; `r = 1` | 1; 3; 16 = 6+9+1 = 36/6+36/4+36/36; one element for all `n`, (E1) fails; `Π_n` | holds; `M(n) = n!^{r−1}` | C04 |
| 5.1 components | permutation matrix; `[[1,1],[1,1]]`, `r = 2`; `r = 0`; `n = 0`; intersections, complements | `n` singletons; irreducible; overlapping singleton components; `f_r(0) = 0`; supports force `T∩T' ≠ ∅` when `r ≥ 1` | holds | none |
| 5.2 Prop 5.5.8, Cor 5.5.9 | `r = 1`; `r = 2`, `n = 2`; `t(1) = 0` | `e^{t(1)X}` both sides; `H = 3`, `4[X²]exp(X+X²/4) = 3`, `H* = 1`; factor `e^{−X}` | holds | none |
| 5.3 line sum two | `n = 1, 2, 3`; coefficient of `X³` in `(1−X)^{−1/2}e^{±X/2}` | `2f_2`: 2 ≠ 1 at `n = 1`; 2 = 2!·1!; 12 = 3!·2!; 7/12 → 21, 1/6 → 6 | statements hold; Check sentence on uniqueness false | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GradedPosetsAndGeometricLattices §1.2 | yes (this pull request) | yes | upper and lower intervals, `Setoid` isomorphism |
| 1.2 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes | yes | chain lengths by grades; grading `#s − #σ` |
| 1.3 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes | yes | ranks and covers |
| 2.3 | SymbolicMethodAndCombinatorialClasses §4.5 | yes | yes | `g(0) = 0`; the section does not name the codomain of the weights, read as a ℚ-algebra through `egf` |
| 2.3 | ExponentialFormulaAndLabelledStructures §1.1 | yes | yes | `egf` |
| 3.1 | SpanningTreesAndShortestPaths §5.2 | yes (main) | yes | `card_isTree`, nonempty type |
| 3.3 | ExponentialFormulaAndLabelledStructures §1.1 | yes | yes | `k`-block form, `c(0) = 0` |
| 3.1, 3.3 (prose) | FormalLagrangeInversion §§4.1, 7.2, 7.3 | yes (main) | yes | see C01 |
| 4.1 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes | yes | |
| 4.2 | BellPolynomialsAndRiordanArrays §4.2 | yes (open, a new roadmap of another author) | yes | named in the description |
| 4.2 | SymbolicMethodAndCombinatorialClasses §4.5; ExponentialFormulaAndLabelledStructures §1.1 | yes | yes | |
| 4.3 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes | yes | |
| 5.1, 5.2 | QuasipolynomialsAndEhrhartTheory §8.1 | yes (this pull request) | yes | `magicCount`, finiteness |

- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Source locators checked against the text: 1 (EC1 Example 3.10.4, author's version pp. 318–319: StanleyEC1 lines 15222–15249); EC2 locators: 0 of about 22, no legal copy.
- Library declarations opened at the pins: `TauCeti.IsArborescence` (`Combinatorics/Digraph/Arborescence.lean`), `SimpleGraph.rootedForests`, `spanningTrees`, `rootedForests_singleton` (`Combinatorics/SimpleGraph/RootedForest.lean`), `TauCeti.FormalCoordinate` and `toPowerSeries_mul` (`RingTheory/PowerSeries/Coordinate/Basic.lean`), `Pi.gradeMinOrder` (`Order/Grade.lean`), `TauCeti.det_submatrix_outLaplacian`; Mathlib `PowerSeries.log`, `subst_log_exp_sub_one`, `binomialSeries`, `Finpartition.map`, `Finpartition.ofSetoid`, `Equiv.Perm.card_of_cycleType_singleton`, `exists_eq_sum_perm_of_mem_doublyStochastic`, `Matrix.det_one_add_replicateCol_mul_replicateRow`, `Finset.sum_pow_eq_sum_piAntidiag`, `Multiset.bell`. Mathlib has no `Lattice (Finpartition _)` instance, as the README says.
- Cross-roadmap citations resolved: 13 rows above, and the Scope pointers to LaplacianSpectraAndSpanningTrees §§2.1–2.3, BienaymeGaltonWatsonTrees §§1.1, 2.1, 2.4, 2.6, FormalLagrangeInversion §5.1, TransferMatrixMethod §4.2 (open), MobiusFunctionsOfLattices §4.1.
- Elaboration: the module is built at the pins; two probe files elaborated against it. The elaborated types of all 78 declarations were compared with the README; the eight flagged as losing a section binder lose only instances their types do not use.
- One-tactic probes: `Pi.isMin_iff`, `Pi.nonempty_orderIso_Icc`, `Finpartition.nonempty_orderIso_of_equiv` are not closed by library search over Mathlib alone; `card_lineSumMatrices` is not closed by `simp`; `isMultiplicativeWith_zeta` closes (C03).
- Downstream use: MobiusFunctionsOfLattices §4.1 (its `*Needs:*` line), 3 clauses: finite `α`, `σ ≤ π` in `Setoid α` → §1.1 `Setoid.nonempty_orderIso_Icc`; factors indexed by the classes of `π` → the same; each factor the partitions of the `k_B` classes of `σ` in the class → the same.
- Downstream use: Theorem 5.1.11 as a monoid anti-isomorphism (Summary), 4 clauses: multiplicative sequences as a monoid → §2.1 (R01); series with constant term 0 under substitution → §2.2 (R01); `φ` → `multiplicativeEGF`; order of composition → `multiplicativeEGF_mul`, recomputed.
- Downstream use: Theorem 5.5.4 (Summary), 4 clauses: exponential structure → §4.1; type and `|π|` → `IsExponentialStructure.type`; `M(n)` → `denom`; composition → §2.2 conventions and SymbolicMethodAndCombinatorialClasses §4.5.

Overlap check: read FormalLagrangeInversion, ExponentialFormulaAndLabelledStructures, DirectedMatrixTreeAndBEST (main and this pull request), BellPolynomialsAndRiordanArrays, RandomMappingsAndFunctionalGraphs (open); shared: the functional equation of the tree function, owner FormalLagrangeInversion §7.2 (C01); set partitions by block type, owner BellPolynomialsAndRiordanArrays §4.2, cited; nothing else shared.

Source independence: 1 passage compared with EC1 (Example 3.10.4, own words, no shared run) and 4 docstrings with the Axiom files `ExponentialFormula/MultiplicativeFunction.lean` and `ExponentialStructure.lean` (theorem labels shared, statements the mathematics forces); largest share EC2, about 22 of 24 locators, text and contents page not read; by its published section list Layers 2, 3, 4–5 draw on §5.1, §5.3, §5.5 in that order, not one to one (Layer 1 has no section, §5.5 is split, §§5.2, 5.4, 5.6 are absent): not a run of sections, see C05.

Research link: the headline targets are the main results of R. P. Stanley, Exponential structures (1978), as presented in Stanley, Enumerative Combinatorics vol. 2 (1999), §§5.1, 5.3, 5.5; inside Tau Ceti, MobiusFunctionsOfLattices §4.1 uses §1.1. Rests on the README's References; neither text was read.

## Not verifiable

- Every EC2 locator of the sampled targets (Lemma 5.1.10, Theorem 5.1.11, Proposition 5.1.12, (5.11), Propositions 5.3.1 and 5.3.2(e), Theorem 5.3.4, Corollary 5.3.5, (5.40), (5.42), (5.46), (5.47), Definition 5.5.1, Example 5.5.2(d), Lemma 5.5.3, Theorem 5.5.4, Corollaries 5.5.5, 5.5.9, 5.5.11, Propositions 5.5.8, 5.5.10, pp. 23–25, 45, 51): the publisher's page is paywalled and no open copy exists.
- Examples 5.5.2(a)–(c) of EC2, which the README flags as unverified: the same.
- Stanley, Exponential structures, Stud. Appl. Math. 59 (1978): the copy on the author's own page was refused by the sources service, which did not recognise the page as the author's; no other legal copy.
- The numbers of the two Mathlib pull requests named in the README: not looked up.

## Source issues

- none

## For the human reviewers

- Not tested: EC2 carries about 22 of the README's 24 source locators and could not be read; the description says the author had no copy either, so its theorem numbers and pages rest on the labels of the Axiom formalization.
- Licence: `Suggested.lean` shares declaration names and statement shapes with Axiom's Apache-2.0 formalization (`bijOn_multiplicativeEGF`, `multiplicativeEGF_mul`, `PartitionIncidence`, `IsExponentialStructure`, `Finpartition.nonempty_orderIso_of_equiv`; `ExponentialFormula/MultiplicativeFunction.lean`, `ExponentialStructure.lean`, commit `21382f1`), which the README cites.
- Scope: the roadmap gathers the parts of one textbook chapter that no other roadmap owns; Layer 3 (rooted forests) shares no dependency with Layers 1, 2, 4, 5 and is not covered by the title.
