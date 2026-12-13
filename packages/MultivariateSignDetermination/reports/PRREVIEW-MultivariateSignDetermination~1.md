# Review of MultivariateSignDetermination (pull request #5534 at 5c5bd4f)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The correctness of the Tarski query (§2.2) and the univariate comparison (§4.2) rest on three Tau Ceti declarations that the pinned Tau Ceti does not contain, and no roadmap on main states the signature theorem at the generality used; `Suggested.lean` defines its two central objects with `sorry` bodies, so its three main theorems are about undetermined data; and the README plans executable procedures with failure branches and operation counts, which the project's roadmaps do not plan. There are five small corrections and two format notes. Two points are left for a human: whether a roadmap of this kind is in scope, and that the book cited for nearly every locator could not be read.

## R01 (P1) — The signature theorem behind §2.2 and the univariate Hermite matrix of §4.2 are cited as Tau Ceti declarations that the pinned Tau Ceti does not have, and nothing on main states the first at the generality used

An implementer of §2.2 is sent to `TauCeti.sigPos_sub_sigNeg_traceForm_compl₂_lmul` "over the real closed field `R`" for the one step that turns a signature into a sum of signs, and an implementer of §4.2 to `Polynomial.hermiteMatrix` and `Polynomial.hermiteMatrix_apply`. At the Tau Ceti commit this repository pins (`f98bd9c`) none of the three exists: the files `TauCeti/RingTheory/Trace/RealAlgebra.lean` and `TauCeti/Algebra/Polynomial/HermiteMatrix.lean` named in "From Tau Ceti" (lines 317–322) are absent, and the three names occur nowhere in the library. Every other Tau Ceti declaration the README names is there. The description says the survey used a later Tau Ceti commit; a roadmap is checked against the pin.

The roadmaps on main do not fill the hole as they stand. ZeroDimensionalIdeals §3.2 states the weighted trace signature only for quotients of `MvPolynomial σ ℝ` over `ℝ`; §2.2 and §4.1 use it for an arbitrary finite-dimensional commutative algebra over an arbitrary real closed field `R`, and the independence of the real closed extension depends on exactly that generality. RealRootCountingAndIsolation §4.1 does define the univariate Hermite matrix `Her(f, g)` as an item of its own.

Smallest change: in §4.2 cite RealRootCountingAndIsolation §4.1 (and §4.3 for the signature) instead of the two Tau Ceti names. For §2.2, add to ZeroDimensionalIdeals, at the end of its Layer 3, a unit stating the signature of `(α, β) ↦ trace(h α β)` for a finite-dimensional commutative algebra over a real closed field (the route of its §3.1–3.2 goes through with `R[i]` for `ℂ`), cite it in the `*Needs:*` line of §2.2, and replace the two bullets of "From Tau Ceti" by a `### From ZeroDimensionalIdeals` entry. The Summary already says ZeroDimensionalIdeals supplies this theorem; the contracts then agree with it.

## R02 (P1) — `tarskiQuery` and `determineCounts` are definitions whose body is `sorry`, so the three theorems about them constrain nothing that is defined

`MultiplicationTable.tarskiQuery` (line 69) and `determineCounts` (line 109) are `def … := by sorry`. `tarskiQuery_eq_sum`, `determineCounts_correct` and `determineCounts_zeroLocus` are stated about these two; `determineCounts_zeroLocus` uses both. A statement about an undefined function is not an acceptance test: it elaborates whatever the function is.

The first has a short real body. The following statement elaborates at the pins with `sorry` as its only warning:

```lean
theorem probe {K A R : Type*} {n : ℕ} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [CommRing A] [Algebra K A] [Field R] [LinearOrder R] [IsStrictOrderedRing R]
    [IsRealClosed R] [Algebra K R] (hKR : StrictMono (algebraMap K R))
    (b : Module.Basis (Fin n) K A) (h : A) [Fintype (A →ₐ[K] R)] :
    let p := (Algebra.traceMatrix K b * Algebra.leftMulMatrix b h).charpoly
    ((p.signVariations : ℤ) - (p.comp (-X)).signVariations) =
      ∑ φ : A →ₐ[K] R, (SignType.sign (φ h) : ℤ) := by sorry
```

So either define `tarskiQuery t v` as `Var(p(X)) − Var(p(−X))` for `p` the characteristic polynomial of `t.computeHermiteMatrix v` (Mathlib `Polynomial.signVariations`, `Matrix.charpoly`), or drop the definition and state the theorem in this form on `weightedHermiteMatrix b h`. For `determineCounts`, either write the recursion with a real body, or remove it and its two theorems and say in the module docstring that the correctness of the sparse recursion and its query bound are README targets not stated in Lean; the count theorem on the zero locus can then be stated only once the recursion is defined.

## R03 (P2) — The README specifies executable procedures, with failure branches, instrumentation and operation counts, where a roadmap states mathematics

Tau Ceti roadmaps plan theorems; the background of an algorithm is welcome, a specification of a program is not. Here the targets themselves are programs: "Implement coordinate multiplication" (§1.1), "Specify failure when some bound is missing" (§1.2), "use `O(N³)` field operations with dense tables" (§2.1), "Return failure if the initial count is negative, a required pivot is absent…" and "Instrument the procedure by the oracle calls it issues" (§3.2), and the bound `O((1 + sr)(N+1)⁴)` on arithmetic (§4.1). The two suppliers this roadmap leans on say the same of themselves: GroebnerGeometry's scope reads "Executable procedures, their programs and complexity bounds are outside this roadmap", and ZeroDimensionalIdeals excludes "every procedure that computes a Gröbner basis, a normal form or a solution".

The mathematics underneath is all statable without a program, and most of the text survives: the weighted Hermite matrix and its contraction formula from structure constants (§§1.1, 2.1); the query as a signature, independent of the basis and of the real closed extension (§2.2); the moment system and the existence, for the support of each tail of the test tuple, of as many rows of the tensor matrix as there are realized sign vectors giving an invertible square matrix (§§3.1–3.2); and the bound as a statement about that family, "the counts of `s` tests on `r` points are determined by the values of at most `1 + 2sr` products of the tests and their squares". Smallest change: restate each "Implement / Return failure / Instrument" sentence as the identity or existence theorem it stands for, and remove the operation counts and the failure branches. Whether an executable layer belongs in this project at all is put to the human reviewers below.

## C01 — §3.2 rebuilds the existence of an adapted square matrix that the pinned Tau Ceti already proves

`TauCeti/Geometry/RealAlgebraic/SignDetermination/Adapted.lean` at the pin has `linearIndependent_fullMatrix_columns`, `rank_fullMatrix_columns`, `exists_isUnit_fullMatrix_submatrix` and `exists_inv_fullMatrix_submatrix_mulVec_signSum`: distinct sign columns of the full matrix are independent, some choice of rows gives an invertible square submatrix, and its inverse recovers the counts. The second paragraph of §3.2 ("Using the rank of the restricted matrix, show that the pivot indices select a square invertible submatrix") re-derives the existence part and the `*Needs:*` line does not name these. Cite them there and in "From Tau Ceti"; what §3.2 adds is the particular selection inside the three-fold extension.

## C02 — `Function.occCount` is not in the file the contracts give

"From Tau Ceti" (line 325) says `TauCeti/Data/Matrix/OccCount.lean` supplies `Function.occCount` and `Function.mulVec_occCount`. At the pin the definition is in `TauCeti/Data/Fintype/Fiber.lean`; only `mulVec_occCount` is in `OccCount.lean`. Name both files.

## C03 — The locator "§2.2" for Cordwell–Tan–Platzer points at the wrong section

The References cite §2.2 as the precedent for recursive adapted queries. In the arXiv version (2102.03003v2, the text read) §2.2 is the reduction to sign determination at the roots of one polynomial; the matrix equation and the recursion are §2.3 (§2.3.1 the matrix equation, §2.3.3 the combination step, §2.3.4 the reduction step). Cite §2.3, or say which version's numbering is meant.

## C04 — The module docstring of `Suggested.lean` does not say which headline theorems it states, and two definitions serve no statement

The docstring calls the file "Lean forms for selected targets". A reader cannot tell that the query bound `1 + 2sr`, the independence of basis and real closure (§§2.2, 4.1) and the univariate comparison (§4.2) are absent, nor why (the last is not statable at the pins: R01). Say so in the docstring. `standardBasis` and `MultiplicationTable.leftMulMatrix` are used by no theorem of the file; either state the theorem each is for (agreement with `Algebra.leftMulMatrix b h` for the second) or leave them to the README.

## C05 — The description presents as existing in Tau Ceti what the repository's pin lacks

"The roadmap uses Tau Ceti's existing weighted trace signature over real closed fields, … univariate Hermite matrix" is true of the later commit it links, not of the pinned one (R01). After the repair it would read: "The weighted trace signature over real closed fields is added to ZeroDimensionalIdeals as §3.3; the univariate Hermite matrix is RealRootCountingAndIsolation §4.1." The description also calls the changes to the two suppliers additions only, while the RealRootCountingAndIsolation change rewrites three existing passages (the guide to the layers, the Layer 2 Dependencies line and the "Owned here" paragraph); say so.

## N01 — Ten declarations of `Suggested.lean` have no docstring

`weightedHermiteMatrix_apply`, `Represents`, `mulCoords`, `leftMulMatrix`, `computeHermiteMatrix_eq_weightedHermiteMatrix`, `tarskiQuery_eq_sum`, `solveMomentSystem_eq_some`, `CountTable` and the two `determineCounts_*` theorems state no mathematics in words.

## N02 — "The tensor product universal property" in the `*Needs:*` of §2.2 names no declaration

The equivalence `(R ⊗[K] A →ₐ[R] R) ≃ (A →ₐ[K] R)` is used; name the Mathlib declaration meant (for instance `Algebra.TensorProduct.lift` or the lifting equivalence built on it).

## Verified sound

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | GroebnerGeometry §1.11 | yes, added by this pull request at the end of Layer 1 | yes: remainder by a finite monic Gröbner basis equals the normal form, coordinates in `basisQuotient` | GroebnerGeometry's own scope excludes executable procedures (R03) |
| §2.2 | RealRootCountingAndIsolation §2.4 | yes, added by this pull request at the end of Layer 2 | yes: indices `Var(p(X))`, `Var(p(−X))`, trailing degree, over any real closed extension | its input `Polynomial.signVariations_eq_countP_pos_of_card_roots_eq_natDegree` is not at the pin: for that folder's review |
| Scope, Summary | ZeroDimensionalIdeals (weighted trace forms) | §3.2 on main | no: over `ℝ` and polynomial quotients only | R01 |
| Scope | RealRootCountingAndIsolation (univariate Hermite matrices) | §4.1, §4.3 on main | yes | not cited by section in §4.2 (R01) |
| Summary, Scope | RealAlgebraicGeometry (sign counting) | completed roadmap; Tau Ceti `SignDetermination/` at the pin | yes | C01 |

Adversarial table:

| statement | instances | values on each side | result | change |
|---|---|---|---|---|
| 1.1 table and left multiplication | `ℚ[x]/(x²−2)`, basis `(1,x)`; `N = 0` | columns `x·1 = (0,1)`, `x·x = (2,0)`, trace 0; empty sums 0 | agree | none |
| 1.2 standard-monomial box | `[x²−y, y²−1]` lex; `[x]` in two variables; `n = 0`, `G = ∅` | tuples `(0,0),(0,1),(1,0),(1,1)` = `1,y,x,xy`; `x² = y`, `(xy)² = y·1 = y`; no `y` bound; basis `(1)` | agree | none |
| 2.1 `weightedHermiteMatrix` | entry `(T·L)[i,j] = Σ_k tr(b_i b_k) L[k,j]` | `= tr(b_i · h b_j)`; README `tr(h b_i b_j)`; proved in the file | agree | none |
| 2.1 `computeHermiteMatrix` | unfold: `τ_k = tr(b_k)`, `D[i,j] = tr(b_i b_j)`, `w_k = tr(h b_k)` | entry `Σ_k c[i,j,k] w_k = tr(h b_i b_j)` | agrees with 2.1 | none |
| 2.2 query = sum of signs | `x²−2`: `H(1)=diag(2,4)`, `H(x)=[[0,4],[4,0]]`, `H(x²)=diag(4,8)`; `x²+1`; `x²`; `N=0` | signatures `2,0,2` = sums `1+1`, `1−1`, `1+1`; `diag(2,−2)` → 0 = no map; `diag(2,0)` → 1, `H(x)=0` → 0; empty → 0 | agree | R01 (supplier), R02 (Lean) |
| `solveMomentSystem_eq_some` | `n = 0`; invertible `a`: Gauss–Jordan sweep of `[a | rhs]` | `[] = []`, unique `x`; pivots `0..n−1` in increasing order, rows `e_j | x_j`, no pivot in last column | true | none |
| 3.2 recursion and bound | points `−1,0,1`, tests `(x,x)`; unit query 0 | 9 candidate columns, 3 positive, 3 rows kept; per test `2·|old support| ≤ 2r` new products; total `1 + 2sr` | agree | R03 (form of statement) |
| `determineCounts_correct` | `s = 0`, `S = ∅`; `R` ordered ring (sign multiplicative: a domain) | table `[]`; right side no `k > 0` | consistent, but about a `sorry` definition | R02 |
| `determineCounts_zeroLocus` | `n = 0`, `I = ⊥`; unit ideal; `(x²−y, y²−1)` with `(x,y,x−1)` | one point; none; `(1,1) ↦ (+,+,0)`, `(−1,1) ↦ (−,+,−)` | agree with Worked examples | R02 |
| 4.2 univariate comparison | nonzero constant `p`; `p = x²` | size 0 both sides; one root, counted once (Tau Ceti `tarskiQuery` uses `roots.toFinset`) | agree in prose | R01 |
| Worked examples | `(y, x²(x−1))`, tests `(x,y,x)`; `(y, x²+1)` | `(0,0) ↦ (0,0,0)`, `(1,0) ↦ (+,0,+)`, dimension 3; empty | agree | none |

- Downstream use: counts of realized sign vectors on a zero-dimensional system from a multiplication table (README Summary; `determineCounts_zeroLocus`), 6 clauses: finite quotient with basis → Mathlib `Module.Basis`; table → §1.1; points ↔ algebra maps → Tau Ceti `Ideal.zeroLocusEquivAlgHom`; query as signature → §2.1 and RealRootCountingAndIsolation §2.4; signature = sum of signs over real closed `R` → no provider at the pin or on main (R01); joint counts from queries → §§3.1–3.2 (Lean carrier undefined, R02).
- Downstream use: query bound `1 + 2sr` (README Summary), 2 clauses: adapted rows of size the support → §3.2 and Tau Ceti `exists_isUnit_fullMatrix_submatrix`; count of products → §3.2 only, not stated in Lean and not named in the docstring (C04).
- Source locators checked against the text: 1 (Cordwell–Tan–Platzer, C03); the 8 locators into Basu–Pollack–Roy were not readable.
- Library declarations opened at the pin: 31 named by the README; 28 present (grep and `#check`), 3 absent (R01); `TauCeti.rowReduce` read in full for the pivot order and normalisation.
- Cross-roadmap citations resolved: 5 (table above).
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives seven `sorry` warnings and nothing else; every binder is explicit in each signature, so the elaborated types equal the written ones; no `set_option`. One-tactic probe: the only non-`sorry` theorem, `weightedHermiteMatrix_apply`, is proved in four lines and is the README's entry formula; no other declaration closes in one tactic by reading.
- Changes outside the three folders of the pull request: none.
- Overlap check: read ZeroDimensionalIdeals, RealRootCountingAndIsolation, RealAlgebraicGeometry (completed), GroebnerGeometry; weighted trace signature → ZeroDimensionalIdeals (R01); univariate Hermite matrix → RealRootCountingAndIsolation §4.1 (R01); existence of adapted matrices → Tau Ceti, from RealAlgebraicGeometry (C01); nothing else shared.
- Source independence: 3 passages compared with 1 source (README §§3.1–3.2 against Cordwell–Tan–Platzer §§2.3.1, 2.3.3, 2.3.4), none shared; largest share Basu–Pollack–Roy, 8 of 9 locators; its text and contents could not be read, so wording and arrangement were not compared with it.
- Research link: The headline targets are the multivariate Hermite signature theorem and the sign determination of Basu–Pollack–Roy (2006), Chapters 4, 10 and 12, the algebraic core of quantifier elimination over real closed fields; formal precedents are Cohen–Mahboubi (2012) and Cordwell–Tan–Platzer (2021). Rests on the README's References.

## Not verifiable

- Basu–Pollack–Roy, Theorem 4.100, Algorithm 8.18, §10.3 with Proposition 10.59 and Algorithm 10.11, §12.2 with Algorithms 12.4–12.8: the DOI is paywalled, and the copy on an author's page did not answer (three attempts, time-outs). The numbers, and that Algorithms 12.4–12.5 are what §1.1 "realizes", are unchecked.
- That the three declarations of R01 exist at the later Tau Ceti commit the description links: only the pin was read.
- Cordwell–Tan–Platzer was read in its arXiv version, not the ITP proceedings; Cohen–Mahboubi carries no locator.

No automatic check was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's targets are executable procedures with query and operation counts (§§1.2, 3.2, 4.1), and this pull request adds executable sections to GroebnerGeometry (§1.11), whose scope paragraph excludes them, and RealRootCountingAndIsolation (§2.4).
- Not tested: Basu–Pollack–Roy carries 8 of the 9 locators and could not be read; wording and arrangement (the README's layers against its Chapters 4, 10, 12) were not compared.
- Licence: none observed; the description states the text was drafted with an AI system other than the project's.
