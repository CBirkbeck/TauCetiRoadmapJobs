# Review of PolynomialPartitioningAndIncidences (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `7bd4391`. Accepted, with no finding. The change makes three edits, and each is true. First, the bound of §2.4 on the points of a line in a zero set becomes a remark that rests on Tau Ceti's line-vanishing lemma, and its statement stays in place. Second, Scope and ownership no longer claims the count of lines of a plane in a zero set. Third, it says instead that this count is the case of LinesOnSurfacesInThreeSpace §1.2 that §2.4 proves in the plane. I checked these against the Tau Ceti declaration at the pin, Kaplan–Matoušek–Sharir Lemma 2.1, and LinesOnSurfacesInThreeSpace §§1.1–1.2 at this head. All nine remarks of the earlier review are repaired. There is one small correction (the description does not say that a target of §2.4 is no longer a target) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The description does not say that this pull request retires a target of §2.4 or hands the planar line count to LinesOnSurfacesInThreeSpace

A maintainer who approves from the description cannot tell that a target of a roadmap on `main` stops being one. For this folder the description has only its table row ("repaired after review, not re-reviewed | 0 | 5"), and no sentence covers either of two changes:
- §2.4 (lines 279–282) turns its first "Prove" bullet into a remark ending "This is not a target".
- Scope and ownership (lines 500–501 and 528–530) drops the count of lines in a zero set from what the roadmap owns, and relates it to LinesOnSurfacesInThreeSpace §1.2.

A sentence such as this would cover both: "`PolynomialPartitioningAndIncidences`: the bound of §2.4 on the points of a line in a zero set is no longer a target, since Tau Ceti's `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` gives it, and its statement stays in §2.4. Scope and ownership leaves the count of lines of a plane in a zero set to LinesOnSurfacesInThreeSpace §1.2, whose real planar case §2.4 keeps."

## N01 — The realised line statement of §2.4 (line 282) ends "This is not a target" rather than with the usual `*In Tau Ceti:*` line

The statement stays in place, so the record is kept. If you want the usual form for an item the library realises, a line `*In Tau Ceti:* MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line.` after the statement would do it.

## Earlier findings

Each finding of the earlier review was checked against this head. All were already repaired in the text on `main`, and this change undoes none of them.
- R01 (§1.1 restated the null zero set): repaired. §1.1 has no such target, and `Suggested.lean` has no `volume_zeroSet`. §1.3 (lines 115–116) and "Already in the libraries" (lines 510–511) cite `MvPolynomial.volume_setOfPred_eval_eq_zero`.
- R02 (second owner of the planar incidence count): repaired. Lines 531–536 name IncidenceGeometryAndTheCrossingLemma, its 2.0 and 2.1, and say that its count is the count of §3.1 for points of `ℝ × ℝ`.
- R03 (false reason for `max 1 (2D)`): repaired. Lines 332–333 now read "For `D = 0`, for example the empty family, a circle meets one class while `2D = 0`".
- C01 (Harnack's theorem): repaired. Lines 410–412 now name Bézout's theorem (Theorem 2.4) and the component bound "that their count of the cells a curve meets tacitly needs".
- C02 (no locators in §3.3): repaired. The locators added are Guth–Katz Theorem 1.4 (read: arXiv v3, points on at least `k` of `L` lines), Kaplan–Matoušek–Sharir §7 (read: the unit distance bound `O(n^(4/3))`), and their Theorems 1.2 and 4.1.
- C03 (degree-of-freedom facts only in Checks): repaired. "Prove also" (lines 378–384) states the three facts with routes.
- C04 (consumers and LinesOnSurfacesInThreeSpace): repaired. Line 524 lists §§2.2, 2.4, 3.1, 3.2 and 3.3, and this change rewrites lines 525–530 further (reviewed below).
- N01 (undeclared names in code font): repaired. Every backticked name in the README is now a declaration of `Suggested.lean`, a library declaration or a variable.
- N02 (parabola Check): repaired. Lines 394–399 say what the Check tests.

## Verified sound

| statement | instances tried | values computed (README side / check side) | result | change |
|---|---|---|---|---|
| §2.4 line remark (changed): a line lies in `zeroSet f` or meets it in at most `deg f` points | `f = 0`; `f = 1`; `f = x₁` against `x₂ = 0` and `x₁ = 0`; `x₁² + x₂² − 1` against `x₂ = 0`; `n = 1` | `f = 0`: deg 0, line inside. `f = 1`: 0 ≤ 0 points. `x₁`: 1 ≤ 1, and the second line lies inside. Circle polynomial: 2 ≤ 2. `n = 1`: d roots at most | true. KMS Lemma 2.1 states it in the plane. Tau Ceti lemma: distinct `t` give distinct points since `v ≠ 0` | N01 |
| §2.4 sign classes a line meets (rests on the remark) | `f = (x₁ − 1, …, x₁ − D)` on the `x₁`-axis; `J = 0` | `D` zeros, `D + 1` classes, which equals the bound `1 + D`. `J = 0`: 1 class ≤ 1 | true. The Needs line lists both Tau Ceti lemmas and `Polynomial.card_roots'` | none |
| Scope, owned list (changed) against the bullets of §2.4 | each bullet of §2.4 | Covered: classes met by a line or a circle; points of a circle; circles in `zeroSet f`; divisibility. Planar line count left out | consistent with lines 528–530 and LinesOnSurfacesInThreeSpace scope, lines 809–811 | none |
| Scope: planar line count is LinesOnSurfacesInThreeSpace §1.2 with `x₃` absent and `Π = {x₃ = 0}` (changed) | `f = x₁ x₂ (x₁ − x₂)`; `f = 0` | `P(1, 2, 0) = −2 ≠ 0`, so `Π ⊄ Z(P)`. Three lines of `Π` in `Z(P)` ≤ `deg P = 3`, the same count as in `E`. `f = 0` is excluded on both sides | true | none |
| Scope: in `ℝ³` the line remark agrees with LinesOnSurfacesInThreeSpace §1.1 (kept sentence) | a line `p + t v` and the line `x₁ = x₂, x₃ = 0` against `x₁ x₂ − x₃` | Both say "at most `deg P` points", both rest on the same Tau Ceti lemma, and neither is a target. `t² − 0` has one root, ≤ 2 | true | none |
| §3.2 route's use of the counts of §2.4 | `D = 0`; `D = 3` | Line `1 + D`, circle `max 1 (2D)`, both ≤ `2D + 1`. `D = 0`: 1 ≤ 1. `D = 3`: 4 and 6 ≤ 7. Members in `zeroSet g` ≤ `D + D/2` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | LinesOnSurfacesInThreeSpace §1.1 | yes, at this head (heading line 74; the remark after its Prove list) | yes: a line not in `Z(P)` meets it in at most `deg P` points, from the Tau Ceti lemma | not a needs edge |
| Scope and ownership | LinesOnSurfacesInThreeSpace §1.2 | yes, at this head (line 121) | yes: `P ≠ 0` and `Π ⊄ Z(P)`, `K` infinite, give at most `deg P` lines of `Π` in `Z(P)` | its route is KMS Lemma 2.2's argument, as in §2.4; not a needs edge |

Downstream use: the bound of §2.4 on the sign classes a line meets, used by DistinctDistances §3.3 in `ℝ³`. It has 4 clauses: line `{a + t v}`, `v ≠ 0` → §2.4 convention; nonzero family → Mathlib `MvPolynomial`; line not in `zeroSet (∏ f_j)` → §1.1 `zeroSet`; at most `1 + ∑ deg f_j` classes → §2.4 target, whose zero count comes from Tau Ceti `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` and Mathlib `Polynomial.card_roots'`. Retiring the line remark leaves no clause unprovided.

Overlap check: I read DistinctDistances, LinesOnSurfacesInThreeSpace and PolynomialMethodInCombinatorics on main, and IncidenceGeometryAndTheCrossingLemma and TopologicalCombinatorics at their open heads. The shared objects and their owners:
- the line lemma: PolynomialMethodInCombinatorics §3.3, realised in Tau Ceti;
- the count of lines of a plane in a zero set: LinesOnSurfacesInThreeSpace §1.2; §2.4 keeps the real planar case, and both scope sections now say so;
- the planar incidence count and Szemerédi–Trotter: this roadmap's §§3.1–3.2; the open roadmap states the case;
- the hyperplane ham sandwich theorem: TopologicalCombinatorics §5.1.

- Source locators checked against the text: 4.
  - KaplanMatousekSharir2012: Lemma 2.1 (arXiv v1, p. 4, line 145) and Lemma 2.2 (line 150), for the changed §2.4; §7 (line 642), for the earlier C02.
  - GuthKatz2015: Theorem 1.4 (arXiv v3, line 110), for the earlier C02.
- Library declarations opened at the pin: Tau Ceti `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` and `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` (`TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`). They are stated over `[CommRing A] [IsDomain A]`, for a finite set of parameters larger than the total degree.
- Cross-roadmap citations resolved: LinesOnSurfacesInThreeSpace §§1.1, 1.2 and its scope at this head; DistinctDistances §3.3's use of §2.4 and its supplier list at this head; PolynomialMethodInCombinatorics §3.3 on main.
- Record: the README has 3 layers and 27 headings both at the merge base and at this head. No id is removed or retitled, and the retired §2.4 bullet keeps its full statement in place.
- Elaboration: `lake env lean` on `Suggested.lean`, which the change leaves alone, gives 12 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. The note on `import Mathlib` is form only and not raised. The pull request changes nothing outside its sixteen roadmap folders. `metadata.toml` has `math.CO` with `core = true`.

Source independence: changed passages only. Three passages were compared with one source (KaplanMatousekSharir2012, Lemma 2.1 and its proof): the line remark of §2.4, the owned-list sentence, and the LinesOnSurfacesInThreeSpace paragraph. Nothing is shared beyond the forced "either inside, or at most `D` points". Largest share: KaplanMatousekSharir2012, 14 of 21 locators. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: §2.2 is the cell decomposition (Guth–Katz 2015, Theorem 4.1) behind the distinct-distances theorem. §3.2 is the Pach–Sharir incidence bound in Kaplan–Matoušek–Sharir's (2012) partitioning proof, §4. DistinctDistances consumes both. This rests on the README's overview and on GuthKatz2015 §4.

Scope: mainstream mathematics — the headline targets are in Guth–Katz, Ann. of Math. 181 (2015) 155–190, and Kaplan–Matoušek–Sharir, Discrete Comput. Geom. 48 (2012). Both venues were verified by search (the Annals article page; dblp and arXiv records). No cited author matches the pull request's author. Tau Ceti and the roadmap on main supply the lowest rungs.

## Not verifiable

- I did not compare the published Discrete Comput. Geom. numbering of Kaplan–Matoušek–Sharir. The README cites the arXiv v1 numbering, and that is the version I read.

## Source issues

- none

## For the human reviewers

- none
