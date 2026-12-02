# Review of MaximallyEvenSetsAndWellFormedScales (pull request #3456 at a6082dd)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (the remark in 1.1 now says that maximal evenness implies the Myhill property exactly for `gcd(c, d) = 1`, which was recomputed on every subset of `ℤ/cℤ` for `c ≤ 12`), and the 21 changed lines introduce no new defect. There is one small correction (the description does not name the newly cited Equidistribution 4.3) and one format note, neither blocking. The two questions of scope from the previous review remain for the human reviewers.

## C01 — The description's list of what is taken from Equidistribution omits 4.3, which the head now cites

The *Needs* line of 4.2 and the supplier contracts now include Equidistribution 4.3 (the multiplicity `r⁺ + r⁻ − N` of the gap `η⁺ + η⁻`), and the route of 4.2 says an implementation may cite it. The description still reads "3.2 `ContFrac.convErr_pos_iff`, 3.3 …, 4.2 `Rotation.gaps_toFinset_subset` and 4.4 `Rotation.gaps_toFinset_subset_of_convDen_lt`, all used in the two-gap theorem 4.2. Its three-gap theorem, multiplicities and golden rotation are not restated." The text that would be right adds "4.3 (the multiplicities)" to the list of sections used; "not restated" stays true.

## N01 — `Real.num_convergent` and `Real.den_convergent` of the pinned Tau Ceti are named in the route of 4.2 (line 481–482) but the supplier contracts have no entry for Tau Ceti; a line `### From Tau Ceti` with the file `TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions.lean` and the two names would let a reader find them where the other suppliers are listed.

## Previous findings

- R01 — repaired: "For `gcd(c, d) = 1` it implies the Myhill property (exactly two sizes for every `0 < ℓ < d`) … for `gcd(c, d) > 1` it does not: the whole-tone scale … The converse fails: the cluster" (1.1, lines 95–98); recomputed, true.
- C01 — repaired: the route of 4.2 opens by saying that Steps 1–4 reach Equidistribution 4.3 and Step 5 the returns of 4.4; 4.3 is in the *Needs* line and the contracts; the two Tau Ceti declarations are named in the route (their contract entry: N01).
- C02 — repaired: the description reads "its 12 definitions have real bodies, 7 of them copied verbatim".
- N01 — repaired: the contracts give `Mathlib/Data/Int/GCD.lean` for `Nat.gcd_eq_gcd_ab` (line 124 at the pin).
- N02 — repaired: the summary says "Carey–Clampitt, who call these generated scales with two step sizes *well-formed*"; Amiot line 434–438 supports the attribution (one step size is the degenerate, not well-formed, case).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 remark on Myhill (changed) | every `d`-subset of `ℤ/cℤ`, `1 ≤ d ≤ c ≤ 12` | 375 maximally even sets with `gcd = 1`: all have two sizes for every `0 < ℓ < d`; 87 with `gcd > 1`, `d ≥ 2`: none has; whole-tone spans `{2},{4},{6},{8},{10}` | holds | none |
| 4.2 route, new opening sentence (Equidistribution 4.3) | `α = √2`, `N = 3, 4, 5, 6, 7` | count of `η⁺ + η⁻` = `r⁺ + r⁻ − N` = `0, 1, 0, 1, 0`; number of gap lengths `2, 3, 2, 3, 2`; `3, 5, 7` are semiconvergent or convergent denominators of `√2` | holds | none |
| 4.2 route, Tau Ceti identification | `Real.den_convergent`, `Real.num_convergent` opened | `((ξ.convergent n).den : ℝ) = (of ξ).dens n`, `((ξ.convergent n).num : ℝ) = (of ξ).nums n`, for every real `ξ` | as cited | none |
| Summary, "well-formed" clause | Amiot §2.3 and conclusion | generated scales with at most two step values; one value is degenerate, not well-formed; irrational `α`, `N ≥ 2` never gives one value | holds | none |
| Description, definition count | `Suggested.lean` at this head | 12 definitions, 7 copied; description says 7 | agrees | none |
| Description, Equidistribution sections | *Needs* line of 4.2 | head: 3.2, 3.3, 4.2, 4.3, 4.4; description: 3.2, 3.3, 4.2, 4.4 | text incomplete | C01 |

The rows for the untouched statements stand as in the previous review, of `6c8490c`; `Suggested.lean` is unchanged since then.

- Source locators checked against the text: 2 in the changed passages (Amiot lines 434–438 and 590–593 for the well-formed attribution); the seeded sample falls in untouched statements, read in the previous review.
- Library declarations opened at the pin: 3 (`Nat.gcd_eq_gcd_ab`, `Mathlib/Data/Int/GCD.lean` line 124; `Real.den_convergent` and `Real.num_convergent`, `TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions.lean` lines 113 and 121).
- Cross-roadmap citations resolved: 2 (Equidistribution 4.3 and 4.4 on main: 4.3 states that `η⁺ + η⁻` occurs `r⁺ + r⁻ − N` times; 4.4 states the returns `{convDen α k, convDen α (k − 1) + m convDen α k}`).
- Overlap check: read SturmianWordsAndThreeDistances, CombinatoricsOfWords, RiffleShufflesAndFiniteFieldPolynomials, Equidistribution, RotationDiscrepancy; nothing shared (mechanical and balanced words: SturmianWordsAndThreeDistances; Lyndon words: CombinatoricsOfWords; gaps, returns, multiplicities and convergent data: Equidistribution; all cited, none restated as targets). No open pull request changes this roadmap or drops an id it cites.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (eleven); single `import Mathlib`, no `set_option`, no sorried data.
- Nothing is changed outside the roadmap folder.

Source independence: changed passages only; 4 passages compared with 2 sources (Amiot, Alessandri–Berthé through Equidistribution 4.3), none shared; largest share Amiot, about 13 of 24 locators; no layer added, removed or reordered, so the arrangement stands as compared in the previous review: independent.

Research link: Layers 1–3 are the maximal-evenness theory of Clough–Douthett (1991) in the forms of Demaine et al. (2009) and Amiot (2006), tied to Christoffel words as in Borel–Reutenauer (2006); Layer 4 is the two-length case of the three distance theorem (Alessandri–Berthé 1998; Carey–Clampitt 1989). Rests on the README's sources, read.

## Not verifiable

- Clough–Douthett 1991, Clough–Myerson 1985 and Carey–Clampitt 1989: no legal copy was read; the README cites them only through Bushaw et al., Amiot and Clader–Jelmyer. The new clause on Carey–Clampitt's term "well-formed" was checked against Amiot's account of it, not against their paper.
- The published version of Demaine et al. (Comput. Geom. 42, 2009): only arXiv v1 was read; the README cites the numbering of v1.

## Source issues

- none

## For the human reviewers

- Scope: the subject is mathematical music theory. Refereed sources read: Demaine et al. (Comput. Geom. 2009), Borel–Reutenauer (RAIRO 2006), Alessandri–Berthé (Enseign. Math. 1998). Amiot, Bushaw et al. and Clader–Jelmyer were read as arXiv preprints.
- Scope: Layer 4 uses no object of Layers 1–3; its one theorem is stated on Equidistribution's `gaps` and `convDen` and, as its route now says, follows from Equidistribution 4.3 and 4.4 (`README.md`, 4.2). Whether it belongs here or in an extension of Equidistribution is yours to decide.
