# Review of SieveMethodsAndRookTheory (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 52 lines changed since `4610b53`, and no finding remains. The route of §3.5 now describes the sequence in the right orientation (recomputed on every Young diagram with at most 8 cells), the overview names the right consumer, the hidden "unverified" comments are gone and the undeclared name of §3.3 is written in prose. There are no small corrections and no format notes. Two questions stay with the human reviewers: the single-textbook scope and the relation of the Lean declarations to the Axiom formalization.

## Previous findings

- R01 — repaired: the route of §3.5 (lines 616–622) introduces `e_i = m − 1 − d_{m−1−i}` with `e_0 = 0`, `e_{i+1} ≤ e_i + 1`, places the values of `e` level by level, and says "`d` weakly decreases to its minimum and then rises in unit steps to `m − 1`".
- C01 — repaired: the overview (line 45) reads "It feeds LabelledPosetsAndRankSelection, which takes the inversion-weighted descent-class formulas"; that roadmap cites §1.4 in its §3.3 and under "From TauCetiRoadmap.SieveMethodsAndRookTheory".
- N01 — repaired: the README holds no HTML comment; Riordan is cited by chapter ("Ch. 3", "Chs. 7–8"), Mansour–Schork without a page, Gordon and Zeilberger with the volumes and pages EC1's bibliography gives.
- N02 — repaired: §3.3 (lines 496, 503) writes "Let `L(m, k)` be the set of k-subsets of `{0, …, m − 1}` with no two consecutive elements" and `#L(m, k) = C(m + 1 − k, k)`; no undeclared Lean name remains.
- Question on Riordan's chapter for the ménage problem — settled by the text: §3.3 now cites "Chs. 7–8".

The repairs introduce no new problem: the new Check of §3.5 is true, and the `Needs` lines, the statements and `Suggested.lean` are unchanged.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SymbolicMethodAndCombinatorialClasses §1.1 | yes, at this head | yes | subset and superset inversion in an additive commutative group; `Finset.sum_subset_eq_iff`, `Finset.sum_superset_eq_iff` are declared in that roadmap's `Suggested.lean` |
| 1.2 | SymbolicMethodAndCombinatorialClasses §1.2 | yes, at this head | yes | binomial inversion `sum_choose_eq_iff` |
| 3.1 | MatchingPolynomial §1.1 | yes, on main | yes | `matchingCount G k` as a `Set.ncard` of matchings with k edges |

Only the Source lines of §§1.1, 1.2 and 3.1 changed; their `Needs` lines are as the previous review read them. §§3.2–3.5 cite no other roadmap.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 3.5 route, `e` from `d` | rows 3, 1 with m = 5 (admissible: 3+0+2 = 5, 1+1+2 = 4) | `d = (3, 2, 2, 3, 4)`; `e_i = 4 − d_{4−i} = (0, 1, 2, 2, 1)`; `e_0 = 0`, steps +1, +1, 0, −1 | holds, as the new Check says |
| 3.5 route, `a_v` entries of `e` equal to v | rows 3, 1 and the 2 × 2 square, m = 5 | `e` of (3,1): two 1s, two 2s; square `d = (2, 3, 2, 3, 4)`: `a₁ = 2`, `a₂ = 2`; one 0 in each | holds |
| 3.5 route, level-by-level count | square 2 × 2, m = 5 | gaps: `((1, 2)) · ((2, 2)) = 1 · 3 = 3` = the three diagrams (2,2), (3,1), (2,1,1) | holds |
| 3.5 route, shape of `e` for distinct nonzero rows | all 67 Young diagrams with at most 8 cells, smallest admissible m | `e_0 = 0` and `e_{i+1} ≤ e_i + 1` in 67 of 67; "rises in unit steps to its maximum, then weakly decreases" ⇔ distinct nonzero rows in 67 of 67 | holds, both directions |
| 3.5 route, uniqueness | general argument | a multiset with values 0..M arranged as 0, 1, …, M then the rest in weakly decreasing order: one arrangement | holds |
| 3.3 linear count (reworded) | m = 4, k = 2; m = 1, k = 1 | `{0,2}, {0,3}, {1,3}`: 3 = `C(3, 2)`; `{0}`: 1 = `C(1, 1)` | holds |

The rows for the untouched statements stand as in the previous review, of `4610b53`.

- Source locators checked against the text: none new in the changed passages; the diff removes page numbers of Riordan and Mansour–Schork and keeps EC1's locators as the previous review verified them.
- Library declarations opened at the pin: none new; the changed passages name no library declaration.
- Cross-roadmap citations resolved: 4 (the three of the table above, and LabelledPosetsAndRankSelection as consumer of §1.4, its README lines 440–465 and 561).
- Automatic checks: every check of the worker passed at this head; nothing changed outside the pull request's own folders against the base.
- Dependency check: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` (unchanged since `4610b53`) elaborates with 36 `sorry` warnings and nothing else.
- Pull request text: the row for this roadmap and the paragraph "Outside this pull request" agree with the head; nothing to correct. `metadata.toml` has `topic = "math.CO"` and `core = true`.
- Filed text: none found.

Overlap check: read StirlingLahAndBellNumbers, NonintersectingPathsAndLGV, SymbolicMethodAndCombinatorialClasses, FiniteOperatorCalculus; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only: 3 passages compared with 1 source (the route of §3.5 and the definition of `L(m, k)` against EC1 pp. 233 and 236–237), none shared; largest share EC1, 11 of 26 source citations; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the involution principle is Garsia–Milne (1981), introduced for a bijective proof of the Rogers–Ramanujan identities; rook equivalence is Goldman–Joichi–White (1975); (2.20)–(2.21) are Stanley (1976), used for the flag h-vector of subspace lattices (EC1 Theorem 3.13.3, LabelledPosetsAndRankSelection §3.3). Rests on EC1's Notes, p. 249, and the README.

Scope: mainstream mathematics — R. P. Stanley, Enumerative Combinatorics vol. 1, 2nd ed., Cambridge University Press 2012 (author's version read); Goldman–Joichi–White, Proc. Amer. Math. Soc. 52 (1975); Kaplansky–Riordan, Duke Math. J. 13 (1946); venues read in EC1's bibliography. No cited work is the pull request author's.

## Not verifiable

- Riordan's chapter numbers (Ch. 3 for inclusion and exclusion; Chs. 7–8 for permutations with restricted position): no legal copy of the text was found; Chs. 7–8 are as EC1's Notes to Chapter 2 cite them.
- Mansour–Schork: the book was not read; it is cited for attribution only and no statement rests on it.
- Touchard (1934), Garsia–Milne (1981) and Kaplansky–Riordan (1946): the papers were not opened; no statement rests on them.
- The Axiom file paths of the Provenance table and the agreement of the Lean declarations with that repository were not re-opened at this head.

## Source issues

- none

## For the human reviewers

- Scope: every theorem-number locator of the README points into one textbook chapter (EC1 Chapter 2, §§2.1–2.4 and 2.6); the other sources are named for attribution, now by chapter or by article only.
- Licence: the README's Provenance section maps its sections to files of AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1); an earlier review found shared declaration names in `InclusionExclusion/RookPolynomial.lean` and `InclusionExclusion/InvolutionPrinciple.lean`. Not re-opened at this head.
