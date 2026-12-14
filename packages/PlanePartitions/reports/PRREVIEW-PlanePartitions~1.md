# Review of PlanePartitions (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: `Suggested.lean` declares eight equivalences and two `Fintype` instances whose whole body is `sorry`, and states theorems about them, so those statements are about unspecified data (and SymmetricFunctions' box formula sums over one of the instances). The mathematics of the README held up under computation: every generating function, the merge bijection and the Hillman–Grassl correspondence, as defined in the Lean file, were recomputed and agree. There are five small corrections and two format notes, none blocking. For the human reviewers: no text of Stanley's volume 2 could be read, so its locators and the arrangement check rest on second-hand evidence, and three structures agree with the Axiom formalization.

## R01 (P2) — Eight equivalences and two `Fintype` instances of `Suggested.lean` have `sorry` as their whole body, and theorems are stated about them

A theorem about a `sorry`'d definition says nothing an implementer can be held to: `fst_oneRowEquiv` holds for any equivalence that happens to preserve the size, and `boxPoly` and the right side of `aeval_diagramSchurPoly_eq_sum_boundedReverseSSYT` are sums over a `Finset.univ` that comes from `sorry`. The second of these reaches outside the folder: the box formula in `TauCetiRoadmap/SymmetricFunctions/Suggested.lean` (line 260) sums over `{π // π.IsInBox a b c}` through the instance at line 232 here.

The declarations are `shapeEquiv` (line 147), `oneRowEquiv` (156), `solidOrderIso` (194), `boxEquiv` (237), `boxCompl` (246), `complEquiv` (310), `shiftEquiv` (490), `ssytEquiv` (498), each `:= by sorry`, and the `Fintype` instances at lines 232 and 302. The file already shows both ways out. Either write the data and leave only the proofs open, as `rowConj`, `merge` and `hillmanGrasslEquiv` do (for `boxCompl`, `Finsupp.onFinset` on `range a ×ˢ range b` with the stated formula; for `shapeEquiv`, the map `π ↦ π.1.shape`), or state an existence theorem carrying the characterising property, as `exists_equiv_finsupp_rows_cols` does (for instance `∃ e : … ≃ …, ∀ π i j, i < a → j < b → (e π).1 (i, j) = …`); `solidOrderIso` can be the three statements that `solid` is injective, that `π ≤ π' ↔ π.solid ⊆ π'.solid`, and that its range is the finite lower sets. For the two instances, give `Finite` (a proposition, as at lines 143 and 486) and take the sums with coefficients `Nat.card`, as every series of Layers 2 and 3 already does, or build the `Finset` explicitly.

## C01 — The description says "definitions have real bodies", and the head has eight that do not

The sentence "Every `Suggested.lean` elaborates at the pins; targets are `sorry`'d theorems and definitions have real bodies" is contradicted for this folder by the declarations listed in R01. After the repair of R01 it becomes true; until then it should read that eight equivalences and two `Fintype` instances of PlanePartitions are still `sorry`.

## C02 — The Summary says the roadmap is built "following Stanley, *Enumerative Combinatorics* 2, §§7.20–7.22"

A roadmap cites its sources for its results and takes its organisation from what the targets need; the sentence (line 8) says the opposite of the plan the README then gives, where Layer 1 is assembled from two of Stanley's sections and Layer 3 is independent of the others. It would be accurate as "…and proves their classical generating functions (Stanley, *Enumerative Combinatorics* 2, Theorems 7.20.1, 7.20.4 and 7.22.1)".

## C03 — The Summary announces the generating function of semistandard tableaux as a result, and no layer states it

Lines 27–30 say that the correspondence "gives `Σ_T q^(|T|) = q^(n(λ)) ∏_u (1 − q^(h(u)))⁻¹`", while §3.3 says of the same identity that it "is not restated here" and belongs to SymmetricFunctions §3.3. A reader of the Summary looks for a target that is not there. Either say in the Summary that this is the value `ps_q(s_λ)` of SymmetricFunctions §3.3, to which the second identity of §3.3 is equivalent through the bijection of §3.1, or make it a target of §3.3 (it is statable with `Nat.card {T : SemistandardYoungTableau μ // ssytSize T = n}`, whose finiteness §3.1 already proves).

## C04 — About thirty declarations of `Suggested.lean` are API lemmas, and several close in one tactic

The file has 100 declarations for eight headline theorems. As targets, statements such as `mem_shape`, `transpose_apply`, `apply_le_maxPart` and `transpose_transpose` ask an implementer for nothing: on a copy of the file they are closed by `exact Finsupp.mem_support_iff`, by `rfl`, by `exact π.antitone (Prod.mk_le_mk.2 ⟨Nat.zero_le _, Nat.zero_le _⟩)` and by `ext c; rfl`. The same holds in kind for the `@[simp]` lemmas on `size`, `trace` and `shape` of the transpose, `card_shape_le_size`, `maxPart_le_size`, `solid_max`, `solid_min`, `size_rowConj` and the `…_apply` lemmas. The README already states each of them in §§1.1–1.3; the Lean file needs only the definitions its headlines use. Keeping a few as marked sanity checks of the definitions is a reasonable alternative.

## C05 — Four hidden comments mark claims as unverified; two can be settled, and two rest on a text that was not read

Hidden comments in a published README are read by nobody who should see them. Two can go with their doubt resolved. The journal data of Morales–Pak–Panova is right: J. Combin. Theory Ser. A 154 (2018), 350–405, by the publisher's metadata for DOI 10.1016/j.jcta.2017.09.002. The section of Sagan's book is §4.2: Morales–Pak–Panova, §5.1, refer to it for the construction and to its Lemma 4.2.4 for the fact that the reverse path reaches the bottom of its column.

The other two concern Stanley's volume 2 and stay open. In §3.2 the orientation is correctly attributed to Morales–Pak–Panova (their Definitions 5.1 and 5.3 give the start at the lowest nonzero entry of the leftmost nonzero column, the recorded cell, and the insertion order from right to left and top to bottom), so the comment can be dropped without loss. In the scope section, "which EC2 treats only in exercises and notes" is asserted in the text and flagged as unchecked beside it; the scope needs only that Gansner's refinement is outside this roadmap, so the clause can be dropped unless the book is consulted.

## N01 — The References explain the page numbering of EC1, which the README never cites

The sentence on the author's version of 15 July 2011 can go; only the half about the 1999 printing of volume 2 applies here.

## N02 — Two lines of the module docstring of `Suggested.lean` (18 and 24) and line 525 of the README run past 100 characters

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 carrier, counts | n = 0..8 by enumeration | 1, 1, 3, 6, 13, 24, 48, 86, 160; README gives 1, 1, 3, 6, 13 and 24, 48 | agree | none |
| 1.1 trace, symmetry | `31`, `3/1`, `21/1`, `2/2` | traces 3, 3; `21/1` symmetric; `2/2` has π(1,0) = 2, π(0,1) = 0 | agree | none |
| 1.2 solid, row conjugation | `21/1`, `31`, orbits of `2` and `21` | card 4; rowConj(31) = 211; orbits {2, 11, 1/1}, {21, 2/1, 11/1} | agree | none |
| 1.3 box | 2×2×2; 2×3×1, 1×2×3, 3×1×2; a = 0 | 20; 10 each with coefficients 1,1,2,2,2,1,1; a = 0 gives only 0, sum 0 = abc | agree | R01 on `boxEquiv`, `boxCompl`, instance |
| 2.1 reverse tableaux | μ = (2), (1,1), N = 2; N = 1; N = 0 | sizes 0,1,2 = h₂(1,q); size 1 = e₂(1,q); none; (N−1)·card = 0 with μ empty | agree | R01 on `complEquiv`, instance |
| 2.2 `ofFrobeniusCoordinates` | [(3,2),(1,0)], [(1,0)], [] | rows (4,3,1); (2); empty diagram | agree | none |
| 2.2 merge formula | Stanley's example lowered by one; ν = (2), P = Q = `10` | rows 4322/4311/2211/11/11, size 30 = 10+12+8, trace 8; `21/1` | agree | none |
| 2.2 merge bijection, (7.98) | all (ν, P, Q) of total size n ≤ 7 | 1, 1, 3, 6, 13, 24, 48, 86 distinct images = all plane partitions; trace = card ν, rows = Q(0,0)+1, cols = P(0,0)+1, transpose swaps P, Q | agree | none |
| 2.3 Theorem 7.20.1 | r, c ∈ {0..3}, degree ≤ 7, both gradings | coefficient of q^a x^n equal on both sides for every (a, n); r = 0 or c = 0 gives 1 = 1 | agree | none |
| 2.3 Corollaries 7.20.2, 7.20.3 | r = 0..4, degree ≤ 7 | r = 2: 1,1,3,5,10,16,29; r = 3, c = 3: 1,1,3,6,11,18,32; all: as 1.1 | agree | none |
| 2.4 Theorem 7.20.4, Corollary 7.20.5 | r = 0..3, degree ≤ 7; all symmetric, n ≤ 8 | bigraded coefficients equal; 1,1,1,2,3,4,6,8,12; size 4: `4`, `21/1`, `11/11` | agree | none |
| 3.1 reverse plane partitions | μ = (2,1) size 1; tableau `00/1` | two fillings `01/0`, `00/1`; n((2,1)) = 1 | agree | R01 on `shiftEquiv`, `ssytEquiv` |
| 3.2 Hillman–Grassl, as the Lean definitions | 2440 fillings, shapes of ≤ 7 cells, size ≤ 7 | path length = hook of recorded cell; images distinct, count = product coefficient; insertion in the stated order returns the filling; recorded order as stated | agree | none |
| 3.2 Checks | `11/1`, `01/1`, `00/2`, `02/0`; `1/2`; `012/113/2` | (0,0); (1,0),(0,1); (1,0)²; (0,1)²; (1,0),(0,0); (2,0),(0,0),(1,2),(1,2),(0,2) with hooks 1+5+1+1+2 = 10 | agree | none |
| 3.3 Theorem 7.22.1 | μ = (1), (2,1), (2,2), (1,1) | (2,1): 1,2,3,5,7,9; (2,2): 1,1,3,4,7,9,14 by enumeration and by product | agree | none |
| Summary, symmetric product | index shift i ↦ i+1 | Lean exponent ⌊(i+1)/2⌋ on 1 − x^(2i+2) equals Stanley's ⌊i/2⌋ on 1 − x^(2i) | agree | none |
| Lean truncations | N = 0; factors of degree > N | constant coefficient 1 = 1; a factor 1 − x^d with d > N is 1 modulo x^(N+1) | agree | none |
| `Suggested.lean` proof obligations inside written definitions | `rowConj`, `merge`, `ofFrobeniusCoordinates` support bounds | nonzero value forces i < numRows, k < maxPart; i ≤ Q(0,0), s ≤ P(0,0); j ≤ a₀ < N | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | SchurWeyl §7.2 | yes, on main | yes | RSK for nonnegative integer matrices with inverse, shape and weight identities |
| 2.4 | SchurWeyl §7.2 | yes, on main | yes | `RSK(Aᵀ) = (Q(A), P(A))` is stated there |
| 3.3 (prose) | SymmetricFunctions §3.3 | yes, at this head | yes | `ps_q(s_λ) · ∏ (1 − q^(h(u))) = q^(n(λ))` |
| Scope | SymmetricFunctions §§3.2, 3.5, 3.6, 5.2, 5.3 | yes, at this head | yes | deferrals, not suppliers |

- Downstream use: MacMahon's box formula on this carrier (SymmetricFunctions §3.5), 5 clauses: carrier → §1.1; `IsInBox` → §1.3; finiteness of the box → §1.3 instance (R01); size → §1.1; antitone-map model → §1.3 `boxEquiv` (R01).
- Downstream use: Theorem 7.20.1, 5 clauses: rows and columns bounds → §1.1; trace, size → §1.1; finiteness per size → §1.1 `Finite` instance; `R[q]⟦x⟧` → Mathlib `PowerSeries`, `Polynomial`; matrix encoding → §2.3 with SchurWeyl §7.2.
- Downstream use: Hillman–Grassl with the size identity, 4 clauses: reverse plane partitions → §3.1; `μ.cells → ℕ` → Mathlib; hook length → Tau Ceti `YoungDiagram.hookLength`; bijection and identity → §3.2.
- Source locators checked against a text: 3 (Morales–Pak–Panova §5.1, Definitions 5.1 and 5.3, Theorems 5.2 and 5.4; MPP lines 881–915); 3 bibliographic records against publisher metadata.
- Library declarations opened at the pin: 12 (`TauCeti.BoundedSSYT` in `Combinatorics/Young/SemistandardTableau.lean`, `YoungDiagram.frobeniusCoordinates` as arm and leg lengths in `FrobeniusCoordinates.lean`, `TauCeti.robinsonSchenstedKnuthEquiv`, `hookLength`, `card_hook`, `durfeeSize`, `diagramSchurPoly_eq_sum`, `isSymmetric_diagramSchurPoly`, `mk_mem_iff_of_le`, `mk_mem_iff_of_ge`, `frobeniusCoordinates_injective`, `standardCount_mul_prod_hookLength`); the pin has no plane partition, reverse plane partition or reverse tableau.
- Cross-roadmap citations resolved: 9 sections in 2 roadmaps; NonintersectingPathsAndLGV, PartitionFunctionAsymptotics and DimerModelsAndLozengeTilings on main searched for the same objects.
- Automatic checks: the dependency check reports `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; the file elaborates with `sorry` as its only warning; the elaborated types of all declarations were compared with the README (no binder lost).
- One-tactic probe: 4 of 7 statements tried closed (C04).

Overlap check: read SymmetricFunctions, NonintersectingPathsAndLGV, PartitionFunctionAsymptotics, DifferentialPosets (by search), SchurWeyl; plane partitions in a box: this roadmap owns the carrier and SymmetricFunctions §3.5 the box formula, as both say; NonintersectingPathsAndLGV mentions the box count as an example only; nothing else shared. Ownership against the open pull requests was checked by search over their heads.

Source independence: 6 passages compared with 2 sources (Morales–Pak–Panova §5.1; the Axiom formalization's docstrings), none shared in wording; largest share Stanley's *Enumerative Combinatorics* 2, 27 of about 35 locators; its text and table of contents could not be read, so the contents were not compared.

Research link: Theorem 7.22.1 through the Hillman–Grassl correspondence is the straight-shape case that Morales–Pak–Panova (2018) extend to skew shapes (their (1.5), Theorem 5.2 and §§6–7), and Gansner (1981) refines it by traces; rests on Morales–Pak–Panova §§1 and 5, which was read.

## Not verifiable

- Every locator into Stanley's volume 2 (§7.10 p. 314; §7.20 pp. 365–368, Theorems 7.20.1, 7.20.4, Corollaries 7.20.2, 7.20.3, 7.20.5, (7.98); §7.21 pp. 371–372, 375; §7.22 pp. 379–380, Theorem 7.22.1, (7.112)): no legal copy of the book was found (it is not on its author's page). The numbers agree with the labels the Axiom formalization attaches to its declarations, which is second-hand.
- Whether Stanley's §7.22 draws the paths in this orientation and states the inverse, and where volume 2 treats Gansner's refinement: same reason.
- Hillman–Grassl (1976) and Gansner (1981), §2: both resolve only to a paywalled publisher; bibliographic data confirmed, content not read.
- Sagan's book, §4.2 and Lemma 4.2.4: not readable; the locator is taken from Morales–Pak–Panova §5.1.
- Macdonald, Chapter I §1 and §5 Examples; MacMahon vol. 2: not read.

Automatic checks set aside as false positives: two names reported as undeclared are declarations of the Axiom formalization, cited as such in the Source line of §1.3 and in the Provenance table; of the twenty definitions reported with a `sorry` in the body, eight have their data written out and leave only a proof obligation open (antitonicity, a support bound, the laws of an inverse), and two are `Finite` instances, which are propositions; the remaining ten are R01.

## Source issues

- **Misprint** in Morales–Pak–Panova (arXiv:1512.08348v5) at Definition 5.1(ii), p. 13: the source says the path moves East when the entry is smaller than the one above it, to the cell written (i + 1, j); it should be when the entry differs from (exceeds) the one above, to (i, j + 1); affects nothing.
- **Misprint** in Morales–Pak–Panova (arXiv:1512.08348v5) at Definition 5.3(ii), p. 14: the source says South leads to (i − 1, j) and West to (i + 1, j); it should be South to (i + 1, j) and West to (i, j − 1); affects nothing.

## For the human reviewers

- **Not tested.** Stanley's *Enumerative Combinatorics* 2 carries 27 of about 35 locators and could not be read; the description says the author did not have it either and took its numbers from the Axiom formalization's labels.
- **Scope.** The README states that its content is "the main-text results of EC2 §§7.20 and 7.22, and the plane-partition material of §7.21" (line 531); Layers 2 and 3 have the scope of §7.20 and §7.22. The arrangement could not be compared with the book's contents.
- **Licence.** `PlanePartition` (fields `toFinsupp`, `antitone'`, and `size`, `shape`, `numRows`, `numCols`, `maxPart`) and `ReversePlanePartition` (fields of Axiom's `WeakRPP` with a prime added) agree with `EnumerativeCombinatorics/Definitions.lean` of github.com/AxiomMath/EnumerativeCombinatorics at 21382f1 (Apache-2.0, cited in the README).
- **Scope.** §3.2 defines the Hillman–Grassl map by an iterated path procedure, and `Suggested.lean` writes it as eight recursive definitions with a step bound; whether a bijection given by a procedure falls under the rule against computational algorithms is yours to decide.
