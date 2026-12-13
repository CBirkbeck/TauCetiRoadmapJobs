# Review of MultivariateSignDetermination (pull request #5534 at 4a1df4c)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: the theorem the roadmap is named for, that the support of each longer test tuple admits adapted rows inside the three-fold extension of the previous adapted rows (the invariant behind the `1 + 2sr` bound of §3.2 and §4.1), is statable on the pinned `fullMatrix` and is absent from `Suggested.lean`, whose only Layer 3 statement is the moment identity. The three findings of the previous review are repaired, and no statement, Check or worked example was found false. There are two small corrections and three format notes, none blocking. Left for a human: the book carrying ten of the eleven source locators could not be read, so its numbers and the wording and arrangement against it are unchecked.

## R01 (P2) — The adapted-row theorem of §3.2, on which the `1 + 2sr` bound rests, is statable at the pins and is not in `Suggested.lean`

The Summary gives two headline results: the query as a signature, and "the numbers of points realizing all sign vectors are determined by at most `1 + 2sr` such signatures". The Lean file states the first (`tarskiQuery_eq_sum` and its zero-locus form) and, for Layers 3 and 4, only `signMomentMatrix_mulVec`, which is the pinned `Function.mulVec_occCount` with a product weight and multiplicativity of sign. The module docstring says the adapted-row refinement and the bound "are specified in the README" without naming a missing carrier, and none is missing. An implementer who proves every statement of the file has therefore proved nothing of §3.2: the pinned `exists_isUnit_fullMatrix_submatrix` and `determineSigns` choose rows among all `3^(s+1)` exponent vectors, and the content of §3.2 is exactly that they can be chosen among the `3·|E|` candidates.

The following elaborates against the pinned Tau Ceti with `sorry` as its only warning (the tail convention is that of `fullMatrix_fin_succ`):

```lean
open TauCeti.SignDetermination in
theorem exists_adapted_rows_succ {s : ℕ} {C C' : Type*} [Fintype C] [DecidableEq C]
    [Fintype C'] [DecidableEq C']
    (cols : C → Fin s → SignType) (rows : C → Fin s → Fin 3)
    (hE : IsUnit ((fullMatrix (Fin s)).submatrix rows cols))
    (cols' : C' → Fin (s + 1) → SignType) (hinj : Function.Injective cols')
    (htail : ∀ c', ∃ c, cols c = Fin.tail (cols' c')) :
    ∃ rows' : C' → Fin (s + 1) → Fin 3,
      (∀ c', ∃ c, rows c = Fin.tail (rows' c')) ∧
        IsUnit ((fullMatrix (Fin (s + 1))).submatrix rows' cols') := by
  sorry
```

It is true by the argument of §3.2: the candidate matrix is a Kronecker product of two invertible matrices, the columns `cols'` are distinct candidate columns, hence independent, and a maximal independent set of candidate rows is square. Smallest change: add this statement (or the author's form of it) under a Layer 3 heading, and let the docstring say that the count `1 + 2sr` is its consequence by the arithmetic of §3.2 (one unit moment, then at most `2·|E| ≤ 2r` new moments per test), stated in the README only. The earlier report offered leaving the recursion to the README when its definition had no body; that concerned the definition, and the invariant needs no recursion to be stated.

## C01 — The docstring's reason for omitting the univariate comparison covers the matrix identity only; the agreement of the query with `Polynomial.tarskiQuery` is statable

The docstring says the comparison of §4.2 "uses the Hermite matrix specified by RealRootCountingAndIsolation §4.1", which the pin indeed lacks. The second half of §4.2, that the query of §2.2 for `K[X]/(p)` equals `Polynomial.tarskiQuery (p.map _) (h.map _)`, uses only pinned carriers. With `P` the characteristic polynomial of `weightedHermiteMatrix (AdjoinRoot.powerBasis hp).basis (AdjoinRoot.mk p h)`, for `p ≠ 0` and a strictly monotone `algebraMap K R` into a real closed `R`, the statement `(P.signVariations : ℤ) − (P.comp (−X)).signVariations = Polynomial.tarskiQuery (p.map (algebraMap K R)) (h.map (algebraMap K R))` elaborates at the pins. Either state it, or let the docstring say that only the matrix identity waits for the Hermite matrix.

## C02 — §3.2 orders the Kronecker pair opposite to the pinned lemma it cites

§3.2 says the candidate matrix "is the tensor product of the old matrix and `signMatrix`, with the old index first in each pair", and its `*Needs:*` line cites `TauCeti.SignDetermination.fullMatrix_fin_succ`. At the pin that lemma reads `fullMatrix (Fin (n + 1)) = (signMatrix ⊗ₖ fullMatrix (Fin n)).submatrix …` along `Fin.consEquiv`: the adjoined coordinate comes first and the old tuple second. Both orders give true statements, but an implementer following the README's order cannot apply the cited lemma without a reindexing the text does not mention. Write the pair as (new sign, old column), or say that the README's order is the transpose of the lemma's.

## N01 — The Lean names of the table and its operations do not appear in the README

§§1.1, 2.1 and 2.2 describe the table, the coordinate product, the multiplication matrix, the contraction formula and the query in prose; `Suggested.lean` declares them as `MultiplicationTable`, `Represents`, `mulCoords`, `leftMulMatrix`, `hermiteMatrix`, `tarskiQuery`. Naming each once at its prose statement lets a reader match the two files.

## N02 — §3.1 takes values in an ordered field, `signMomentMatrix_mulVec` in an ordered commutative ring

The Lean statement is the more general one and is true (a strictly ordered ring has no zero divisors, so sign is multiplicative). Say "ordered commutative ring" in §3.1, or keep the field in Lean.

## N03 — "certified" in §4.1 is not defined, and four sections carry no locator at their claims

"For a supplied certified Gröbner basis" (§4.1) presumably means the finite monic Gröbner basis of §1.2; say so. §§1.2, 2.1, 3.1 and 4.2 cite no source at the claim: the References already give Proposition 10.59 for §3.1 and Theorem 4.100 for §2.1, and the box criterion of §1.2 is a textbook statement that deserves one locator.

## Verified sound

**Earlier findings.** R01 (declarations absent from the pin): repaired. §2.2 now needs "ZeroDimensionalIdeals §3.3; RealRootCountingAndIsolation §2.4" and §4.2 "RealRootCountingAndIsolation §§4.1, 4.3"; all 32 library names of the README resolve at the pins (`#check`). R02 (definitions with `sorry` bodies): repaired. `tarskiQuery` is `(p.signVariations : ℤ) - (p.comp (-Polynomial.X)).signVariations` for `p` the characteristic polynomial of `t.hermiteMatrix v`; `determineCounts` and its theorems are gone. R03 (executable procedures): repaired. No "Implement", "Return failure", "Instrument" or operation count remains; §3.2 states an existence and a count of moments. C01–C05, N01–N02: repaired (`*Needs:*` of §§3.1–3.2 cite the `Adapted.lean` theorems; both files named for `Function.occCount`; Cordwell–Tan–Platzer cited as §§2.3.1–2.3.4; docstrings on all 14 declarations; `AlgHom.liftEquiv` named; description rewritten).

Supplier citations of the sections (all new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | GroebnerGeometry §1.11 | yes, added by this pull request at the end of Layer 1 | yes: every maximal division chain by a finite monic Gröbner basis ends at the normal form, whose coefficients are the `basisQuotient` coordinates | recomputed its Check: `x³ + y ↦ xy + y` |
| §2.2 | ZeroDimensionalIdeals §3.3 | yes, added by this pull request at the end of Layer 3 | yes: finite-dimensional commutative algebra over a real closed `R`, signature of `u ↦ trace(h u²)` = signed count of `R`-algebra maps; zero and nonreduced algebras included | the base change `K → R` is §2.2's own step (`AlgHom.liftEquiv`, `trace_baseChange_tmul`) |
| §2.2 | RealRootCountingAndIsolation §2.4 | yes, added by this pull request at the end of Layer 2 | yes: indices `Var(p(X))`, `Var(p(−X))` for a symmetric matrix over ordered `K`, over any real closed extension, `N = 0` included | — |
| §4.2 | RealRootCountingAndIsolation §4.1 | yes, on main | yes: `Her(f, g)` of size `deg f`, entries traces of `g Xʲ⁺ᵏ` on `K[X]/(f)`; empty for constants | its Check `Her(x² − 2, x) = [[0,4],[4,0]]` equals the Check of §2.2 here |
| §4.2 | RealRootCountingAndIsolation §4.3 | yes, on main | yes: signature of `Her(f, g)` is `TaQ(g, f)` over a real closed field | — |

Adversarial table:

| statement | instances | values on each side | result | change |
|---|---|---|---|---|
| 1.1 table, multiplication matrix | `ℚ[x]/(x²−2)`, basis `(1,x)`; `N = 0` | `x·1 = (0,1)`, `x·x = (2,0)`, trace 0; entry `(k,j) = Σ_i v_i c[i,j,k]` = `repr(h b_j)_k`; empty sums 0 | agree | none |
| 1.2 box criterion | `{x²−y, y²−1}` lex; `{x}` in two variables; `n = 0`, `G = ∅`; leading monomial 1 | tuples `(0,0),(0,1),(1,0),(1,1)` = `1,y,x,xy`; `x² = y`, `(xy)² = y·1`; all `yᵏ` standard; basis `(1)`; no standard monomial | agree | N03 |
| 2.1 `weightedHermiteMatrix` | entry `Σ_k tr(b_i b_k)·repr(h b_j)_k` | `tr(b_i h b_j)` = README `tr(h b_i b_j)`; proved in the file | agree | none |
| 2.1 contraction, `hermiteMatrix` | `τ_k = tr(b_k)`, `D[i,j] = tr(b_i b_j)`, `w_k = tr(h b_k)` | `Σ_k c[i,j,k] w_k = tr(h b_i b_j)`; Lean `let`s match term by term | agree | none |
| 2.2 query = sum of signs (`tarskiQuery_eq_sum`) | `x²−2`, `h = 1, x, x²`; `x²+1`; `x²`; `N = 0` | `X²−6X+8`: 2−0 = 2; `X²−16`: 1−1 = 0; `X²−12X+32`: 2; `X²−4`: 1−1 = 0 = no map; `X²−2X`: 1−0 = 1; `H(x) = 0`: 0; `p = 1`: 0 | agree with sums `1+1`, `1−1`, `1+1`, ∅, `1`, `0`, ∅ | none |
| `tarskiQuery_eq_sum_zeroLocus` | `n = 0`, `I = ⊥`; unit ideal | one point, `sign g`; `N = 0`, both sides 0 | agree | none |
| 3.1 `signMomentMatrix_mulVec` | `s = 0`; exponent 0 at a zero value; points `−1,0,1`, test `x` | entry 1, moment `|S|`; `0⁰ = 1 = sign(1)`; rows `0,1,2` give `3, 0, 2` = `1+1+1`, `−1+0+1`, `1+0+1` | agree | N02 |
| 3.2 adapted rows within candidates | points `−1,0,1`, tests `(x,x)`; `r = 0`; `s = r = 1` | 9 candidates, 3 positive columns, rank 3, 3 rows; empty families; moments `1, q, q²` = 3 = `1 + 2·1·1` | agree | R01, C02 |
| 3.2 bound `1 + 2sr` | per step `|E| ≤ r` rows, exponent-0 extensions known | new moments `2|E| ≤ 2r`; total `≤ 1 + 2sr`; candidate size `3|E| ≤ 3r` | agree | R01 |
| 4.1 counts on `Z` | `card_algHom_le_finrank` hypotheses at the pin: `K` commutative ring, `M` free and finite, `L` a domain | `r ≤ dim_K A`; bound `1 + 2s·dim_K A` | covered | none |
| 4.2 univariate comparison | nonzero constant `p`; `p = x²`; `x² − 2`, `h = x` | size 0 both sides; one root counted once (`roots.toFinset`); `[[0,4],[4,0]]` on both sides | agree | C01 |
| Worked examples | `(x²−y, y²−1)`, tests `(x,y,x−1)`; `(y, x²(x−1))`, tests `(x,y,x)`; `(y, x²+1)` | `(1,1) ↦ (+,+,0)`, `(−1,1) ↦ (−,+,−)`; `(0,0) ↦ (0,0,0)`, `(1,0) ↦ (+,0,+)`, dimension 3; no point | agree | none |

- Downstream use: the Tarski query of a weight on a finite algebra is the Hermite signature (Summary; §2.2), 6 clauses: ordered field `K`, finite basis → Mathlib; `H_b(h)` → §2.1; `Var` of the characteristic polynomial → Mathlib `Matrix.charpoly`, `Polynomial.signVariations`; real closed `R` with monotone embedding → Mathlib `IsRealClosed`, `StrictMono (algebraMap K R)`; signed count of maps → ZeroDimensionalIdeals §3.3; inertia through Descartes → RealRootCountingAndIsolation §2.4. In Lean: `tarskiQuery_eq_sum`.
- Downstream use: counts of all sign vectors from at most `1 + 2sr` signatures (Summary; §§3.2, 4.1), 5 clauses: samples and evaluations → §3.1; count table → Tau Ceti `Function.occCount`; moment system → §3.1, `signMomentMatrix_mulVec`; adapted rows inside the candidates → §3.2, statable on Tau Ceti `fullMatrix` and absent from Lean (R01); number of moments → §3.2, prose.
- Source locators checked against the text: 1 of 11 (Cordwell–Tan–Platzer §§2.3.1, 2.3.3, 2.3.4: matrix equation, combination step, reduction step, as cited).
- Library declarations opened at the pin: 32 by `#check`, all present; `fullMatrix_fin_succ`, `exists_isUnit_fullMatrix_submatrix`, `Function.mulVec_occCount`, `card_algHom_le_finrank` and the module text of `Recursive.lean` read in full.
- Cross-roadmap citations resolved: 5 (table above).
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- Elaboration: `Suggested.lean` gives six `sorry` warnings and nothing else; no `set_option`, no sorried data; the elaborated types of the three headline statements carry every binder of the written ones. One-tactic probe: none of the four statements tried (`mulCoords_eq_repr_mul`, `leftMulMatrix_eq`, `hermiteMatrix_eq_weightedHermiteMatrix` by `simp` with the definitions, `signMomentMatrix_mulVec` by `simpa` from `Function.mulVec_occCount`) closes.
- Changes outside the roadmap's folder: only the three supplier folders, each an addition reviewed separately.
- Overlap check: read ZeroDimensionalIdeals, RealRootCountingAndIsolation, RealAlgebraicGeometry (completed), UniformQuantifierEliminationForRealClosedFields, GroebnerGeometry; weighted trace signature → ZeroDimensionalIdeals §3.3; univariate Hermite matrix and inertia through Descartes → RealRootCountingAndIsolation; univariate recursive sign determination with rows chosen among all exponent vectors → RealAlgebraicGeometry Layer 3 (Tau Ceti `determineSigns`); the choice inside the candidates and the bound → this roadmap; nothing else shared.
- Source independence: 3 passages compared with 1 source (§§3.1–3.2 against Cordwell–Tan–Platzer §§2.3.1, 2.3.3, 2.3.4), none shared; largest share Basu–Pollack–Roy, 10 of 11 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it (by the README's own locators the layers draw on its Chapters 12, 4 and 12, 10, 12, which is not a run of consecutive chapters).
- Research link: The headline targets are the multivariate Hermite signature theorem and the sign determination with `1 + 2sr` Tarski queries of Basu–Pollack–Roy (2006), the algebraic core of quantifier elimination over real closed fields; Cohen–Mahboubi (2012) and Cordwell–Tan–Platzer (2021) are formal precedents. Rests on the README's References.

## Not verifiable

- Basu–Pollack–Roy (2006): Theorem 4.100, Proposition 8.20, Algorithm 8.18, Proposition 10.59, Algorithms 10.11, 12.4–12.5, 12.7–12.8 and their pages. The DOI resolves to a paywalled page and the copy on an author's page timed out; the numbers and what each supports are unchecked.
- Cordwell–Tan–Platzer was read in its arXiv version (v2), not the ITP proceedings the README cites; the section numbers are those of the arXiv version.
- Cohen–Mahboubi carries no locator.

No automatic check was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- Not tested: Basu–Pollack–Roy carries 10 of the 11 locators in `TauCetiRoadmap/MultivariateSignDetermination/README.md` and could not be read; wording and arrangement were not compared with it.
- Scope: the main source is a monograph on algorithms; the README now states identities and existence theorems, with the count of moments as its only complexity statement (§3.2, §4.1).
- Licence: none observed; the description says the text and Lean interfaces were drafted with an AI system other than the project's.
