# Review of PolynomialPartitioningAndIncidences (pull request #7280 at 4cd81a7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `7bd4391`. Accepted, with no finding. The folder's text is the one the previous review read; the three edits (the bound of §2.4 on the points of a line in a zero set becomes a remark resting on Tau Ceti's line-vanishing lemma, with its statement kept; Scope and ownership no longer claims the count of lines of a plane in a zero set; it relates that count to LinesOnSurfacesInThreeSpace §1.2) were checked again against the Tau Ceti declaration at the pin, Kaplan–Matoušek–Sharir Lemmas 2.1 and 2.2, and LinesOnSurfacesInThreeSpace §§1.1–1.2 at this head, and each is true. One small correction (the description still does not say that a target of §2.4 stops being one) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The description does not say that this pull request retires a target of §2.4 or hands the planar line count to LinesOnSurfacesInThreeSpace

A maintainer who approves from the description cannot tell that a target of a roadmap on `main` stops being one. For this folder the description has only its table row ("repaired after review, not re-reviewed | 0 | 5") and, in the paragraph on DistinctDistances, a mention that repairs of this roadmap "had removed three names"; no sentence covers either of two changes:
- §2.4 (lines 279–282) turns its first "Prove" bullet into a remark ending "This is not a target".
- Scope and ownership (lines 500–501 and 528–530) drops the count of lines in a zero set from what the roadmap owns, and relates it to LinesOnSurfacesInThreeSpace §1.2.

A sentence such as this would cover both: "`PolynomialPartitioningAndIncidences`: the bound of §2.4 on the points of a line in a zero set is no longer a target, since Tau Ceti's `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` gives it, and its statement stays in §2.4. Scope and ownership leaves the count of lines of a plane in a zero set to LinesOnSurfacesInThreeSpace §1.2, whose real planar case §2.4 keeps."

## N01 — The realised line statement of §2.4 (line 282) ends "This is not a target" rather than with the usual `*In Tau Ceti:*` line

The statement stays in place, so the record is kept. If you want the usual form for an item the library realises, a line `*In Tau Ceti:* MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line.` after the statement would do it.

## Earlier findings

The previous review, at `dea87c1`, had no finding. Its small correction C01 (the description) is not repaired: the description is unchanged on this point, and it is raised again above. Its format note N01 is not taken up (line 282 is unchanged) and is repeated above. The folder itself has not changed since that head.

## Verified sound

| statement | instances tried | values computed (README side / check side) | result | change |
|---|---|---|---|---|
| §2.4 line remark (changed): a line lies in `zeroSet f` or meets it in at most `deg f` points | `f = 0`; `f = 1`; `f = x₁` against `x₂ = 0` and `x₁ = 0`; `x₁² + x₂² − 1` against `x₂ = 0` | `f = 0`: line inside. `f = 1`: 0 ≤ 0. `x₁`: 1 ≤ 1; second line inside. Circle polynomial: 2 ≤ 2 | true; KMS Lemma 2.1 (plane); Tau Ceti lemma needs `totalDegree < T.card`, distinct `t` give distinct points as `v ≠ 0` | N01 |
| §2.4 sign classes a line meets (rests on the remark) | `fⱼ = x₁ − j`, `j = 1..D`, on the `x₁`-axis; `J = 0` | `D` zeros cut the line into `D + 1` intervals = bound `1 + D`. `J = 0`: 1 class ≤ 1 | true; Needs line (line 322) lists `Polynomial.card_roots'` and the Tau Ceti restriction lemma | none |
| §2.4 lines of the plane in `zeroSet f` (cited by the changed scope text) | `f = x₁ x₂ (x₁ − x₂)`; `f = x₁² + x₂²`; `f = 1` | 3 lines ≤ deg 3; zero set a point, 0 lines ≤ 2; 0 ≤ 0 | true; KMS Lemma 2.2 | none |
| Scope, owned list (changed) against the bullets of §2.4 | each bullet of §2.4 | owned: classes met by a line or a circle, points of a circle, circles in `zeroSet f`, divisibility; planar line count not listed | agrees with lines 528–530 and with LinesOnSurfacesInThreeSpace's scope (its line 810) | none |
| Scope: planar line count is LinesOnSurfacesInThreeSpace §1.2 for `P` without `x₃` and `Π = {x₃ = 0}` (changed) | `P = x₁ x₂ (x₁ − x₂)`; `P = 0` | `P(1, 2, 0) = −2 ≠ 0`, so `Π ⊄ Z(P)`; 3 lines of `Π` in `Z(P)` ≤ 3, same as in `E`. `P = 0` excluded on both sides | true | none |
| Scope: in `ℝ³` the line remark agrees with LinesOnSurfacesInThreeSpace §1.1 (kept sentence) | line `x₁ = x₂, x₃ = 0` against `x₁ x₂ − x₃` | restriction `t²`, one root ≤ 2; both roadmaps rest on the same Tau Ceti lemma | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | LinesOnSurfacesInThreeSpace §1.1 | yes, at this head (heading line 74) | yes: the bound on the points of a line not contained in `Z(P)` | not a needs edge |
| Scope and ownership | LinesOnSurfacesInThreeSpace §1.2 | yes, at this head (heading line 121) | yes: `P ≠ 0`, `Π ⊄ Z(P)` give at most `deg P` lines of `Π` in `Z(P)` | not a needs edge |

Downstream use: the bound of §2.4 on the sign classes a line meets, used by DistinctDistances §3.3 (its lines 449 and 472), 4 clauses: line `{a + t v}`, `v ≠ 0` → §2.4 convention; family of polynomials → Mathlib `MvPolynomial`; line not in `zeroSet (∏ f_j)` → §1.1 `zeroSet`; at most `1 + ∑ deg f_j` classes → §2.4 target, via Tau Ceti `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` and Mathlib `Polynomial.card_roots'`.

Overlap check: read DistinctDistances, LinesOnSurfacesInThreeSpace and PolynomialMethodInCombinatorics on main (the first two also at this head), with IncidenceGeometryAndTheCrossingLemma and TopologicalCombinatorics as the README's scope section describes them; the line lemma: PolynomialMethodInCombinatorics §3.3, realised in Tau Ceti; the count of lines of a plane in a zero set: LinesOnSurfacesInThreeSpace §1.2, of which §2.4 keeps the real planar case; planar incidences and the partitioning proof of Szemerédi–Trotter: this roadmap's §§3.1–3.2; the hyperplane ham sandwich theorem: TopologicalCombinatorics §5.1.

- Source locators checked against the text: 2 (KaplanMatousekSharir2012 Lemma 2.1, line 145, and Lemma 2.2, line 150; arXiv numbering), the sampled §2.4; the other sampled sections lie in untouched text the change does not affect.
- Library declarations opened at the pin: 2, `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` and `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` (`TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`), over a commutative domain, for a finite set of parameters larger than the total degree.
- Cross-roadmap citations resolved: LinesOnSurfacesInThreeSpace §§1.1, 1.2 and its scope at this head; DistinctDistances' citations of §§2.2, 2.4, 3.1–3.3 at this head.
- Record: 3 layers at the merge base and at this head, no heading removed or added; the retired bullet of §2.4 keeps its full statement in place.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) gives 12 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed; the note on `import Mathlib` is form only and not raised. Nothing changes outside the pull request's sixteen roadmap folders. `metadata.toml`: `math.CO`, `core = true`.

Source independence: changed passages only; 3 passages compared with 1 source (KaplanMatousekSharir2012, Lemmas 2.1 and 2.2), none shared beyond the forced "inside, or at most `D` points"; largest share KaplanMatousekSharir2012, 14 of 21 locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: §2.2 is the cell decomposition (Guth–Katz 2015, Theorem 4.1) behind the distinct-distances theorem; §3.2 is the Pach–Sharir incidence bound in Kaplan–Matoušek–Sharir's (2012) partitioning proof, §4; DistinctDistances consumes both. Rests on the README's overview and GuthKatz2015 §4.

Scope: mainstream mathematics — the headline targets are in Guth–Katz, Ann. of Math. 181 (2015) 155–190, and Kaplan–Matoušek–Sharir, Discrete Comput. Geom. 48 (2012). Both venues were verified by search (the Annals article page; dblp and arXiv records). No cited author matches the pull request's author. Tau Ceti and the roadmap on main supply the lowest rungs.

## Not verifiable

- The published Discrete Comput. Geom. numbering of Kaplan–Matoušek–Sharir was not compared; the README cites the arXiv numbering, which is the version read.

## Source issues

- none

## For the human reviewers

- none
