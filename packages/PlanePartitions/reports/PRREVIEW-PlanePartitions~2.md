# Review of PlanePartitions (pull request #6060 at 4610b53)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: §2.2 states and claims ownership of the diagram with prescribed Frobenius coordinates, which PartitionFunctionAsymptotics §2.2, on main, already owns as a headline target. The mathematics held up under computation: every count, the box formula, the tiling bijection, the merge bijection with its statistics, the four generating functions and the Hillman–Grassl map with its inverse, all as `Suggested.lean` defines them, were recomputed and agree; the earlier finding on `sorry`'d data is repaired. There are one small correction and two format notes, none blocking. For the human reviewers: Stanley's volume 2, which carries most locators, could not be read.

## R01 (P2) — The diagram with prescribed Frobenius coordinates of §2.2 is already owned by PartitionFunctionAsymptotics §2.2 on main, and §2.2 does not cite it

Two roadmaps would each have the library build the same diagram and prove the same fact. PartitionFunctionAsymptotics §2.2 states, as "Surjectivity", that every pair of finite sets of naturals of equal cardinality is the arms and legs of some diagram, with the equivalence between Young diagrams and such pairs; its proof route builds the diagram with cells `i ≤ j < i + 1 + aᵢ` or `j ≤ i < j + 1 + bⱼ`, and `YoungDiagram.exists_frobenius_eq` is a headline of its `Suggested.lean`. The first paragraph of §2.2 here (lines 341–350) builds the same diagram from the decreasing list of pairs, proves that its coordinates are the list and draws the same equivalence; the Scope (line 670) lists "diagrams with prescribed Frobenius coordinates" as owned here; `ofFrobeniusCoordinates` and `frobeniusCoordinates_ofFrobeniusCoordinates` restate it in list form. A pair of finite sets of equal size and a list of pairs with both coordinates strictly decreasing are the same datum (sort decreasingly), and PartitionFunctionAsymptotics already carries the bridge from its sets to the arm and leg sequences. The README does not name PartitionFunctionAsymptotics anywhere.

The smallest change: cite PartitionFunctionAsymptotics §2.2 for the existence of the diagram and the equivalence (on the `*Needs:*` line of §2.2, in the Layer 2 Dependencies and under the supplier contracts), move the object from "This roadmap owns" to the roadmaps named after it, and keep here at most the list form as a variant, with one clause saying how it differs (the explicit diagram for a sorted list, in the form of Tau Ceti's `YoungDiagram.frobeniusCoordinates`, used to describe a column of the merge). Nothing else depends on it: `merge` is defined in closed form, and the column-wise description is not stated in the Lean file.

## C01 — The convention for infinite products says the finite product holds "the factors of degree at most N", and the symmetric identity of §2.4 multiplies by factors of degree up to 2N

The sentence of the Conventions (lines 73–75) describes the two identities of §2.3 but not the last display of §2.4, whose product over `i < N` contains `1 − x^(2i+1)` and `1 − x^(2i+2)` for all `i < N`. The identity is true as written (recomputed for `N ≤ 7`; a factor `1 − x^d` with `d > N` is 1 modulo `x^(N+1)`), so only the sentence needs a clause: "a finite product containing every factor of degree at most N".

## N01 — Twenty-six declarations of `Suggested.lean` have no docstring

Among them `size_eq_zero_iff`, `mem_solid`, `card_solid`, `range_solid`, `le_iff_solid_subset`, `solid_rowConj`, `rowConj_rowConj`, the three `boxCompl` theorems, the two `boxPoly_swap` theorems, `frobeniusCoordinates_ofFrobeniusCoordinates`, the six `merge` statistics, `size_shiftEquiv`, `ssytSize_eq` and `hillmanGrassl_bijective`. One line each, with the section number, would let a reader match them to the README.

## N02 — Two locators can be made exact

Morales–Pak–Panova define reverse plane partitions in their §2.2 and give the subtraction of the row index in §1.4, so the Source line of §3.1 would be exact as "§§1.4 and 2.2". In Propp's version of 11 August 2014 the count is displayed on p. 3 and the bijection is stated on p. 4.

## Verified sound

Earlier findings at this head. R01 (ten `sorry`'d equivalences and instances): repaired; the module docstring now says "Definitions, equivalences and instances are complete, proofs included", and all 51 `sorry` warnings of the elaboration are on theorems. C01 (description): repaired, "no definition is a bare `sorry`". C02 ("following Stanley"): repaired, the sentence is gone. C03 (tableau generating function announced as a result): repaired, the Summary now says the third theorem "is equivalent to the value of the stable principal specialization of a Schur function, which SymmetricFunctions owns". C04 (API lemmas): repaired, the docstring lists them under "Not stated" and none of the 51 remaining theorems closes by `rfl`, `simp` or `infer_instance`. C05 (hidden comments): repaired, none remain and the clause on EC2's exercises is dropped. N01: repaired. N02: repaired but for line 97 of the README.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 carrier, counts, one-row and shape equivalences | n = 0..8; `31`, `3/1`, `21/1`, `2/2`; π = 0 | 1, 1, 3, 6, 13, 24, 48, 86, 160; traces 3, 3; π = 0 gives empty parts, n = 0 | agree | none |
| 1.2 solid, row conjugation, coordinate permutations | all π of size ≤ 8; `31`; orbits of `2`, `21` | rowConj involutive, size and rows kept, columns ↔ largest part; rowConj(31) = 211; orbits {2, 11, 1/1}, {21, 2/1, 11/1} | agree | none |
| 1.3 box model, complement, symmetries | all (a, b, c) ∈ {0..3}³ | sizes sum to abc; polynomial palindromic and equal for all six orders; 2×3×1: 1,1,2,2,2,1,1; 2×2×2: 20 | agree | none |
| 1.4 box formula, `boxPoly_mul_prod`, `card_isInBox_mul_prod` | all (a, b, c) ∈ {0..3}³ | both sides equal as polynomials; 2,2,1: 6·12 = 72; 2,2,2: 20·12 = 240 | agree | none |
| 1.5 `hexRegion`, `boxTiling`, `boxTiling_bijOn`, tiling count | all (a, b, c) ∈ {0..3}³ with abc ≤ 12, zeros included | faces 2(ab+bc+ca); images distinct and equal to the set of all tilings by exhaustive matching; ab, bc, ac edges per type; (1,2,1): 10 faces, 3 tilings; (2,2,2): 24, 20 | agree | none |
| 1.5 Checks | (1,1,1) both π; (1,2,1) with `10` | {((0,0),3), ((−1,0),1), ((0,−1),2)}, {((0,0),1), ((0,0),2), ((−1,−1),3)}; five edges as listed, one back wall | agree | none |
| 2.1 reverse tableaux, complement, specialization | μ ∈ {(2), (1,1), (2,1), (3,1), (2,2)}, N = 0..3 | size distributions of bounded SSYT and bounded reverse SSYT equal; N = 0, μ = ∅: 0 = 0 | agree | none |
| 2.2 `ofFrobeniusCoordinates` | [(3,2),(1,0)], [(1,0)], [] | (4,3,1); (2); ∅ | agree | R01 |
| 2.2 `merge`, bijection, (7.98), transpose | all (ν, P, Q) of total size ≤ 7; Stanley's example | 1, 1, 3, 6, 13, 24, 48, 86 distinct images; trace = card ν, diagonal = rowLen, rows = Q(0,0)+1, columns = P(0,0)+1; 4322/4311/2211/11/11, size 30 | agree | none |
| 2.2 merge as row conjugate of the column-wise merge | Stanley's example | columns (4,4,4,2,2), (4,2,2), (2,2), (1,1) of sizes 16, 8, 4, 2; row conjugates give the same array | agree | none |
| 2.3 `traceSizeSeries_mul_prod` | r, c ∈ {0..3}, degree ≤ 7 | every coefficient of `q^a x^n` of the product is that of 1 | agree | none |
| 2.3 rows ≤ r and all plane partitions, truncated | r = 0..4, N = 0..7 | truncation equals 1; r = 2: 1,1,3,5,10,16,29; 3×3: 1,1,3,6,11,18,32 | agree | none |
| 2.4 `symmTraceSizeSeries_mul_prod`, `trunc_symmSizeSeries_mul_prod` | r = 0..3, degree ≤ 7; N = 0..7 | coefficients equal; 1,1,1,2,3,4,6,8,12; size 4: `4`, `21/1`, `11/11` | agree | C01 |
| 3.1 shift, tableau bijection | all μ with ≤ 7 cells, n ≤ 7 | #SSYT of size n = #RPP of size n − n(μ); #positive of size n = #RPP of size n − card μ | agree | none |
| 3.2 Hillman–Grassl as the Lean definitions, with their fuel | 4777 fillings, all shapes of ≤ 7 cells, size ≤ 7 | each step leaves an RPP; path length = hook of recorded cell; record order as stated; images distinct and as many as solutions of Σ a·h = n; insertion in the stated order returns the filling | agree | none |
| 3.2 Checks | `11/1`, `01/1`, `00/2`, `02/0`; `1/2`; `012/113/2` | (0,0); (1,0),(0,1); (1,0)²; (0,1)²; (1,0),(0,0); (2,0),(0,0),(1,2),(1,2),(0,2) with path lengths 1, 5, 1, 1, 2 | agree | none |
| 3.3 hook series, both forms | μ = ∅, (1), (2,1), (1,1), (2,2) and all μ with ≤ 7 cells to degree 7 | (2,1): 1,2,3,5,7,9; (2,2): 1,1,3,4,7,9,14; counts equal the product's coefficients | agree | none |
| Summary formulas against the sections | index shift by one | `i+j−1` ↔ `i+j+1`; `⌊i/2⌋` on `1 − x^(2i)` ↔ `⌊(i+1)/2⌋` on `1 − x^(2i+2)`; `min(i, r)` ↔ `min(i+1, r)` | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | SymmetricFunctions §3.5 | yes, on main and at this head | yes | antitone maps `Fin a × Fin b → Fin (c + 1)` with their size |
| 1.4 | SymmetricFunctions §3.5 | yes | yes | the formula in `ℤ[q]`, products multiplied out, zero sides allowed; `sum_planePartition_mul_prod` sums over the same `Finset` as `boxPoly_eq_sum_antitone` |
| 1.5 | DimerModelsAndLozengeTilings §§1.1, 1.3, 1.4 | yes, on main | yes | edges and faces, `Faces(V)`, `IsTiling`, the tilings `T_a`, `T_b` of the unit hexagon |
| 2.3 | SchurWeyl §7.2 | yes, on main | yes | RSK for matrices of natural numbers with inverse, shape and weight identities; its Check has the column indices in P |
| 2.4 | SchurWeyl §7.2 | yes, on main | yes | `RSK(Aᵀ) = (Q(A), P(A))` |
| 2.2 | (none) | — | — | PartitionFunctionAsymptotics §2.2 owns the object: R01 |

- Downstream use: the trace generating function (EC2 Theorem 7.20.1), 5 clauses: carrier with rows and columns bounds → §1.1; trace and size → §1.1; finiteness of each size → §1.1 `finite_size_eq`; `R[q]⟦x⟧` → Mathlib `PowerSeries`, `Polynomial`; matrix encoding → §2.3 with §§2.1–2.2 and SchurWeyl §7.2.
- Downstream use: the box formula and the number of tilings of the hexagon, 5 clauses: box → §1.3; antitone-map model → §1.3 `boxEquiv`; formula → SymmetricFunctions §3.5; region and tilings → DimerModelsAndLozengeTilings §§1.3–1.4 (Tau Ceti `facesOf`, `IsTiling`); bijection → §1.5.
- Downstream use: the Hillman–Grassl bijection with the size identity, used by TableauEnumeration only through §2.1, 4 clauses: reverse plane partitions → §3.1; `μ.cells → ℕ` → Mathlib; hook length → Tau Ceti `YoungDiagram.hookLength`; bijection and identity → §3.2.
- Source locators checked against a text: 7 (Morales–Pak–Panova §1.4 with (1.5), §2.2, Definitions 5.1 and 5.3, Theorems 5.2 and 5.4, the reference to Sagan's Lemma 4.2.4; Propp, author's version pp. 3–4).
- Library declarations opened at the pin: 17 (`TriEdge`, `TriFace` with `vertices`, `edges`, `TriEdge.faces`, `facesOf`, `IsTiling`, `BoundedSSYT`, `diagramSchurPoly`, `diagramSchurPoly_eq_sum`, `isSymmetric_diagramSchurPoly`, `hookLength`, `card_hook`, `frobeniusCoordinates`, `frobeniusCoordinates_injective`, `mk_mem_iff_of_le`, `mk_mem_iff_of_ge`, `durfeeSize`, `robinsonSchenstedKnuthEquiv`, `standardCount_mul_prod_hookLength`); the pins have no plane partition, reverse plane partition, reverse tableau or diagram built from Frobenius coordinates.
- Cross-roadmap citations resolved: 5 supplier sections in 3 roadmaps, 6 deferrals of the Scope (SymmetricFunctions §§3.2, 3.3, 3.5, 3.6, 5.3; LabelledPosetsAndRankSelection), 1 consumer (TableauEnumeration §2.1).
- Automatic checks: `depcheck: 52 roadmaps, 177 edges, 0 problem(s)`; `sections: 0 finding(s)`; the file elaborates with `sorry` as its only warning (51, all theorems); the elaborated types were compared with the README and no binder is lost.
- One-tactic probe: 0 of 51 theorems closed by `rfl`, `simp` or `infer_instance`.

Overlap check: read SymmetricFunctions, NonintersectingPathsAndLGV, PartitionFunctionAsymptotics (main), DifferentialPosets, SchurWeyl, ClassicalGroups (open, by search), and TableauEnumeration, PartitionProductsAndShapes, LabelledPosetsAndRankSelection, DimerModelsAndLozengeTilings; the diagram with prescribed Frobenius coordinates: owner PartitionFunctionAsymptotics §2.2 (R01); the box formula: SymmetricFunctions §3.5 owns it for antitone maps and this roadmap the carrier, as both say; reverse tableaux of a straight shape: this roadmap, cited by TableauEnumeration §2.1; tilings of regions: DimerModelsAndLozengeTilings, the hexagon here; NonintersectingPathsAndLGV has the box count as an Example only.

Source independence: 7 passages compared with 2 sources (Morales–Pak–Panova; Propp), none shared; largest share EC2, 20 of 57 locators; its text and table of contents could not be read, so the contents were not compared with it.

Research link: Theorem 7.22.1 by the Hillman–Grassl correspondence is the straight-shape case that Morales–Pak–Panova (2018) extend to skew shapes, and Propp (2015) takes the tilings of the hexagon as the prototype of exact enumeration of tilings; rests on those two texts, which were read.

Scope: mainstream mathematics — headline targets in Stanley, Enumerative Combinatorics 2 (Cambridge University Press, 1999), Hillman–Grassl, J. Combin. Theory Ser. A 21 (1976), Gansner, ibid. 30 (1981), Morales–Pak–Panova, ibid. 154 (2018); the three articles' venues read in the reference list and header of the arXiv text; no cited author matches the pull request's author.

## Not verifiable

- Every locator into Stanley's volume 2 (§7.10 p. 314; §7.20 pp. 365–368, Theorems 7.20.1, 7.20.4, Corollaries 7.20.2, 7.20.3, 7.20.5, (7.98); §7.21 pp. 371–372, 375, Theorem 7.21.7; §7.22 pp. 379–380, Theorem 7.22.1, (7.112); the second-edition pages): no legal copy found.
- The Orientation paragraph's account of EC2's construction in §3.2: same reason; it agrees with Morales–Pak–Panova, Definitions 5.1 and 5.3, which refer to EC2 §7.22.
- Hillman–Grassl (1976), Gansner (1981), Bender–Knuth (1972): each resolves only to a paywalled page.
- Aigner p. 377; Andrews §11.2; Bressoud Chapters 3 and 4; Macdonald I.1 and I.5; MacMahon vol. 2; Sagan §4.2 (known only through Morales–Pak–Panova §5.1): not read.
- Propp, printed p. 545 of the Handbook: only the author's version was read.

Automatic checks set aside as false positives: two names reported as undeclared are declarations of the Axiom formalization, cited as such in the Source line of §1.3 and in the Provenance table; the file reported as changed outside the roadmap folders is the classification of the pull request's edits to existing roadmaps that the repository requires, and concerns none of this folder.

## Source issues

- **Misprint** in Morales–Pak–Panova (arXiv:1512.08348v5) at Definition 5.1(ii), p. 13: the source says the path moves East when the entry is smaller than the one above it, to the cell written (i + 1, j); it should be when the entry exceeds the one above, to (i, j + 1); affects nothing.
- **Misprint** in Morales–Pak–Panova (arXiv:1512.08348v5) at Definition 5.3(ii), p. 14: the source says South leads to (i − 1, j) and West to (i + 1, j); it should be South to (i + 1, j) and West to (i, j − 1); affects nothing.

## For the human reviewers

- **Not tested.** Stanley's *Enumerative Combinatorics* 2 carries 20 of 57 locators and could not be read; wording and arrangement were not compared with it, and the description says the author did not read it either.
- **Licence.** The Provenance table of the README lists Axiom's `PlanePartition`, `size`, `trace`, `shape`, `numRows`, `numCols`, `IsSymmetric`, `maxPart`; `TauCetiRoadmap/PlanePartitions/Suggested.lean` declares the same names (github.com/AxiomMath/EnumerativeCombinatorics, Apache-2.0, cited).
- **Scope.** §3.2 defines the Hillman–Grassl map by an iterated path procedure, written in `Suggested.lean` as recursive definitions with a step bound; whether a bijection given by a procedure falls under the rule against computational algorithms is yours to decide.
