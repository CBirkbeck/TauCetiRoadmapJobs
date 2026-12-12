# Review of MatroidKazhdanLusztigPolynomials (pull request #5478 at 7e90b29)

**Verdict:** needs changes

**Summary.** Needs changes, for two reasons, neither of which is an error in the mathematics: every formula and value I recomputed (the cancellation, the recursion, the inverse family and its reciprocity, the uniform recursion and generating function, the braid recurrence) is correct and agrees with the cited texts. The folder has no `Suggested.lean` although the existence and uniqueness theorem of 1.2 can be stated at the pins with one short definition, and the lattice of flats, simplification and the uniform characteristic polynomial are attributed to suppliers that do not state them. There are four small corrections and three format notes, none blocking; two facts are left for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, although the headline theorem of 1.2 is statable at the pins

The Lean file is the roadmap's acceptance test: without it nothing fixes what "the Kazhdan–Lusztig polynomial of a matroid exists and is unique" means against the pinned libraries, and the README's closing sentence ("No native implementation or Lean verification is included in this prose-only roadmap") leaves an implementer with no signature to aim at.

The theorem is statable. Mathlib at the pin has `Matroid.IsFlat` (`Mathlib/Combinatorics/Matroid/Closure.lean`), `Matroid.Loopless` (`Mathlib/Combinatorics/Matroid/Loop.lean`), restriction `M ↾ F`, contraction `M ／ F` on the same type, `Matroid.eRank`, and `Polynomial.reflect` (`Mathlib/Algebra/Polynomial/Reverse.lean`), which is the README's `rev_d`. With the Whitney form of the characteristic polynomial as the one definition, the following elaborated at the pins with `sorry` as the only warning:

```lean
open Polynomial Matroid
variable {α : Type*}
noncomputable def charPoly [Finite α] (M : Matroid α) : ℤ[X] :=
  ∑ A ∈ M.ground_finite.toFinset.powerset,
    (-1 : ℤ[X]) ^ A.card * X ^ ((M.eRk M.E).toNat - (M.eRk (A : Set α)).toNat)
def IsKL [Finite α] (P : Matroid α → ℤ[X]) : Prop := ∀ M : Matroid α, M.Loopless →
  (M.eRank = 0 → P M = 1) ∧ (0 < M.eRank → 2 * (P M).natDegree < M.eRank.toNat) ∧
  (P M).reflect M.eRank.toNat =
    ∑ F ∈ (Set.toFinite {F | M.IsFlat F}).toFinset, charPoly (M ↾ F) * P (M ／ F)
theorem exists_isKL [Finite α] : ∃ P : Matroid α → ℤ[X], IsKL P := sorry
theorem isKL_unique [Finite α] {P P' : Matroid α → ℤ[X]} (h : IsKL P) (h' : IsKL P')
    (M : Matroid α) (hM : M.Loopless) : P M = P' M := sorry
```

The attempt showed two things the prose hides: uniqueness can only be asserted on loopless matroids (a family is unconstrained on the others), and the sum over flats needs no lattice structure, only the finite set of flats. The smallest repair is to add `Suggested.lean` with this headline (and, if wanted, direct-sum multiplicativity of 2.1 on `Matroid.sum`), and to name in its module docstring the headlines that are not statable at the pins and what each lacks (the inverse family needs the flats as a locally finite order for Mathlib's incidence algebra; the braid statements need the graphic matroid of `K_n`).

## R02 (P2) — The lattice of flats, simplification and the uniform characteristic polynomial are attributed to suppliers that do not state them

The first row of the inputs table gives "Finite matroids, flats, ranks, restriction, contraction, simplification and direct sum" to "Mathlib Matroid API and MatroidOptimization", and the conventions then assert that the flats "form a finite ranked lattice L(M)". An implementer of 1.1, 2.3 or 3.3 who goes to those suppliers finds neither object. Mathlib at the pin has the predicate `Matroid.IsFlat` and no lattice of flats (no order, rank function or locally finite structure on the flats, which the incidence algebra of 2.3 needs), and no simplification of a matroid. MatroidOptimization on main is about weighted bases, greedy, intersection, union and submodular functions: the word "flat" does not occur in its README and it states nothing on simplification. Rota's sign theorem, used in 2.3 for the constant term, is MobiusFunctionsOfLattices §2.3, which assumes a graded, upper semimodular, locally finite lattice; that the lattice of flats is one is stated by no cited section. In the same way 3.1 uses "the supplied uniform characteristic polynomial", but TuttePolynomialAndArrangements §§2.1–2.2 states the definition, the flats formula for loopless matroids, single-element deletion and contraction, and broken circuits; the uniform case appears only as the Check `χ(U_(2,4)) = (q − 1)(q − 3)`.

The smallest repair: state these in this roadmap, since no roadmap on main owns them. In the conventions, or as a first unit of Layer 1, make the flats of a finite matroid a finite lattice graded by rank and upper semimodular (so that MobiusFunctionsOfLattices §2.3 applies), built on `Matroid.IsFlat` and `Matroid.closure`; state simplification with the isomorphism of flat lattices that 1.2 and 3.3 use; in 3.1 state `χ_(U_(d,m+d)) = Σ_(0≤i<d) (−1)^i binom(m+d,i)(t^(d−i) − 1)` as a target (it is the form the source's proof of Proposition 2.21 uses, and I checked it against the recursion for `m ≤ 5`, `d ≤ 11`). Then name MatroidOptimization in the table only for a section it has, or drop it, and cite MobiusFunctionsOfLattices §2.3 by number where Rota's theorem is used.

## C01 — Three targets are named but not stated

In 2.2 "derive higher coefficients recursively; each accepted formula must retain its index/rank range", and in 3.3 "Prove the corresponding formal generating-function identity" and "the stated Whitney-number/Stirling comparisons on their valid ranges" each ask for a result the README never writes down, so an implementer has to take the statement from the source. The statements are short: the identity is `Ψ(t⁻¹,tu) = Σ_ν m(ν̃) u^(|ν̃|−1) ∏_(1≤j≤ν₁)(t−j)^(ν^T_j) · D^(|ν̃|)(u^(|ν|+1) Ψ(t,u))`, the sum over all partitions `ν`, with `ν̃` obtained by adding 1 to every part and `D^(k)` the Hasse derivative in `u` (EPW Proposition 2.27); the comparison is `W_(i,j) = S(n,n−i) S(n−i,n−j)` for `i ≤ j` (EPW Lemma 2.23). For 2.2, either state the quadratic coefficient (EPW Proposition 2.16) with its range or drop the sentence.

## C02 — BHMPW and GX20 are cited but missing from the References

Section 2.3 and the opening paragraph rest on "BHMPW arXiv:2010.06088v2", and 2.3 ends with "GX20's original proof is not newly qualified", but the References list only Elias–Proudfoot–Wakefield and Stanley, and "GX20" is expanded nowhere. Add Braden–Huh–Matherne–Proudfoot–Wang, *Singular Hodge theory for combinatorial geometries*, and Gao–Xie, *The inverse Kazhdan–Lusztig polynomial of a matroid* (BHMPW p. 5 credits its Theorem 1.2 with the three-condition characterisation), or remove the GX20 sentence. The opening "the cited public paper" would then read "papers".

## C03 — "Coxeter inverse K–L has its own Bruhat/Eulerian supplier" names a supplier that does not exist

In 2.3 (line 152) a reader is told that the inverse Kazhdan–Lusztig polynomials of Coxeter groups are supplied elsewhere. KazhdanLusztigCombinatorics on main states the R-polynomials and the Kazhdan–Lusztig polynomials and never mentions an inverse family, and no other roadmap on main does. Say instead that the Coxeter inverse polynomials are outside this roadmap.

## C04 — The description does not say plainly that the pull request adds no Lean file

The only hints are "No … native implementation is claimed" and "Native remains UNRUN", which a reader outside the author's workflow cannot decode. Once R01 is repaired the text would read, for example, "adds the README, `Suggested.lean` stating the existence and uniqueness theorem of 1.2, and the `math.CO` metadata".

## N01 — Process wording in the README

"the accepted target here", "each accepted formula", "No corrected source edition is asserted", "is not newly qualified", "Acceptance requires", "No native implementation or Lean verification is included in this prose-only roadmap" describe the drafting, not the mathematics; a timeless text would state the range, the target or the source's slip directly.

## N02 — Lemma 2.1 of EPW is on printed p. 5 only

The source line of 1.1 gives "printed pp.5–6"; the lemma and its proof end on p. 5, and p. 6 begins with Theorem 2.2.

## N03 — `rev_d` is Mathlib's `Polynomial.reflect`

The conventions define the reversal by its coefficients; naming `Polynomial.reflect d` (`Mathlib/Algebra/Polynomial/Reverse.lean`) there would tell an implementer not to build it again.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 cancellation | general expansion; rank 0; U(1,1) | sum collapses to `t^d Σ_A μ(∅,A)`; rank 0 gives 1; U(1,1): `(t−1)+(1−t)=0` | true; EPW Lemma 2.1 (EPW line 181) | N02 |
| 1.2 existence, uniqueness | rank 0, rank 1, even d middle term | rank 1: `ct = c + t − 1` gives `c = 1`; `2i<d`: `[t^i]P = −[t^i]R`; middle: `2R_(d/2)=0` | true; EPW Thm 2.2 p. 6 (EPW line 214) | R01 |
| 2.1 direct sums, Boolean | U(1,1) sums; m = 0 in 3.1 | Boolean `P = 1`; `c¹_(0,d) = d − d = 0` | true; Prop 2.7 p. 7, Cor 2.10 p. 8 | none |
| 2.2 constant and linear terms | d = 1, 2, 3 (U(3,4)), U(4,5), K₄ | d=1: `1−1=0`; d=2: 0; U(3,4): `6−4=2`; U(4,5): `10−5=5`; K₄: `7−6=1` | true; Props 2.11–2.12 pp. 8–9 | C01 |
| 2.3 inverse family | U(2,3), U(3,4), Boolean | U(2,3): `J=μ=2`, `Q=2`; U(3,4): `J=−(1+2t)+10−12`, `Q=3+2t`; Boolean `Q=1` | true; BHMPW Remark 1.16 (BHMPW line 449) | C02, C03 |
| 2.3 reciprocity | U(2,3), U(3,4); derivation `bar J = J*bar κ` | U(2,3): both sides `2t²`; U(3,4): both sides `−3t³−2t²` | true; equals BHMPW p. 5 (c) read on the rendered page | R02 |
| 2.3 degree bound, constant term | chain of length m; U(3,4) | `2n ≤ r − m < r`; `Q(0)=3=(−1)³μ=(−1)³(−3)` | true | R02 (Rota) |
| 3.1 uniform recursion | 216 triples `m≤5`, `d≤11`, `2i<d`; `m=d=i=1` | 0 mismatches with the recursion of 1.2; `c²_(1,5)=15−60+20+30=5`; outside range: formula −1, true value 0 | true on `2i<d`; Prop 2.19 p. 11 | R02; source issue |
| 3.2 uniform generating function | `m = 0..3` through `u⁸`; `u¹`, `u²` by hand | `u¹`: `t` both sides; `u²`: `t²` both sides; machine check equal through `u⁸` | true; Prop 2.21 pp. 12–13 | none |
| 3.3 braid recurrence | n = 1, 3, 4 | n=3: `P₃=1`; n=4: right side `t³+t²` = `t³P₄(1/t)` with `P₄=1+t`; `S(4,2)−S(4,3)=1` | true; §2.5, Cor 2.24, Prop 2.27 pp. 13–15 | C01 |
| Controls in "Acceptance" | U(3,4), U(4,5), M₄ | `1+2t`, `1+5t`, `1+t` | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Inputs table; 1.1, 1.2, 3.1 | TuttePolynomialAndArrangements §§2.1–2.2 | yes, on main | partly | flats formula for loopless matroids is in §2.1; uniform case not stated (R02) |
| Inputs table; 1.1, 2.1, 2.3 | MobiusFunctionsOfLattices §1 | yes, on main (Layer 1: 1.1, 1.2) | yes | interval and product invariance of μ |
| Inputs table | MatroidOptimization (no section) | roadmap on main | no | no flats, lattice of flats or simplification (R02) |
| 2.3 | Rota's sign theorem (no roadmap named) | MobiusFunctionsOfLattices §2.3 | yes, for graded upper semimodular lattices | semimodularity of the flats lattice has no owner (R02) |
| Scope paragraph | KazhdanLusztigCombinatorics, MatroidHodgeTheory | yes, on main | yes (boundary only) | no inverse Coxeter family there (C03) |


Downstream use: existence and uniqueness of `P_M` (1.2; consumed as "MatroidKazhdanLusztigPolynomials §1.2" by the open roadmap MatroidIntersectionCohomology), 7 clauses: finite loopless matroid → Mathlib `Matroid`, `Matroid.Loopless`; flats → Mathlib `Matroid.IsFlat` (set only; lattice: no provider, R02); rank → `Matroid.eRank`; χ → TuttePolynomialAndArrangements §2.1; `M|F`, `M/F` → Mathlib restrict, contract; `rev_d` → `Polynomial.reflect`; ℤ[t] → Mathlib.

Downstream use: the inverse family `Q` with its reciprocity (2.3), 5 clauses: `f` → 1.2 with interval comparison; incidence algebra over ℤ[t] → Mathlib `IncidenceAlgebra` (needs a locally finite order on flats: no provider, R02); μ → Mathlib; sign theorem → MobiusFunctionsOfLattices §2.3 (hypothesis unowned, R02); reversal → `Polynomial.reflect`.
- Source locators checked against the text: 13 in EPW (Lemma 2.1, Theorem 2.2, Propositions 2.7, 2.11, 2.12, 2.19, 2.21, 2.27, Corollaries 2.10, 2.20, 2.24, Lemma 2.23, §2.5) and 2 in BHMPW (p. 5, Remark 1.16 pp. 12–13); one page slip (N02).
- Library declarations opened at the pin: `Matroid.IsFlat` (Closure.lean), `Matroid.Loopless`, `Matroid.removeLoops` (Loop.lean), `Matroid.sum`, `Matroid.disjointSum` (Sum.lean), `Polynomial.reflect` (Reverse.lean), `Nat.stirlingSecond` (Enumerative/Stirling.lean); Tau Ceti has `Matroid.tuttePolynomial` and no characteristic polynomial.
- Cross-roadmap citations resolved: 5 roadmaps on main, all present; dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`.
- Elaboration: no `Suggested.lean` to build; the statement shown in R01 elaborated with `sorry` as the only warning. No declarations exist for the `#check` comparison or the one-tactic probe.
- Automatic checks: one hit, the missing Lean file, which is R01.

Overlap check: read MatroidIntersectionCohomology (open), MatroidZetaFunctions, MatroidHodgeTheory, TuttePolynomialAndArrangements; `P_M` and `Q` are owned here alone (MatroidIntersectionCohomology cites §1.2 and owns the Z-polynomial and positivity); the characteristic polynomial is owned by TuttePolynomialAndArrangements §2.1; the lattice of flats has no owner (R02).

Source independence: 9 passages compared with 2 sources, none shared; largest share EPW, 14 of 17 locators; contents compared with EPW §2: independent (three layers against five subsections, the interval and invariance targets and the inverse family are not in §2; definition → products → coefficients → families is forced by 2.1 feeding 3.1 and 3.3 and 2.2 feeding 3.3). Stanley's text could not be read.

Research link: `P_M` is the polynomial of Elias–Proudfoot–Wakefield (2016); Braden–Huh–Matherne–Proudfoot–Wang (2020) prove its nonnegativity and that of the inverse polynomial of Gao–Xie (2020). Rests on EPW §2 and BHMPW §1.1, both read; the open roadmap MatroidIntersectionCohomology consumes §1.2.

## Not verifiable

- Stanley, *Enumerative Combinatorics* 1, Chapter 3: no legal copy readable here; it is cited by chapter only, for generic facts that MobiusFunctionsOfLattices states with its own locators.
- Gao–Xie (GX20): not fetched; the README uses it for no statement, and BHMPW p. 5 was read for the characterisation.
- The hosted build linked in the description was not opened.

## Source issues

- **Error** in EPW at Proposition 2.19, printed p. 11 (and the `c¹` line of Corollary 2.20, p. 12): the source says the coefficient formula holds for all m, d and i; it should be restricted to `2i < d` (at `m = d = i = 1` the formula gives −1, the coefficient is 0); affects a stated result.

## For the human reviewers

- **Scope / arrangement.** Seven of the README's eight units correspond, in order, to EPW §§2.1–2.5 (1.1–1.2 ↔ 2.1, 2.1 ↔ 2.2, 2.2 ↔ 2.3, 3.1–3.2 ↔ 2.4, 3.3 ↔ 2.5); 2.3 comes from BHMPW. I judged the order forced; a human may weigh it differently.
- **Not tested.** Stanley's EC1 could not be read; it carries one chapter-level citation in `TauCetiRoadmap/MatroidKazhdanLusztigPolynomials/README.md` (References).
