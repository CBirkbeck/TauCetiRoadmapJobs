# Review of SecondOrderRandomFields (pull request #3226 at ebeb2a9)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 133 lines changed since `a3b63cc` finds both earlier findings repaired (the Check of 5.1 on `‖h‖^α` now states values that a recomputation confirms, and the scope section now draws the boundaries with MathematicalStatisticsFoundations, InfinitelyDivisibleLawsAndTriangularArrays and PowerSpectraAndWienerKhinchin), and no new defect in the changed passages. The three earlier small corrections and two format notes are repaired as well; the new route in 3.1, the `d = 1` route in 5.2 and the restated converse of 2.2 were each checked by computation. There are no small corrections and three format notes, none blocking. Four points are left to the human reviewers, one of them new: the `d = 1` overlap with the open PowerSpectraAndWienerKhinchin is kept as two statements.

## N01 — The eigenvalues in the Check of 5.1 belong to one draw of the twelve points

The Check (5.1, line 690) gives `0.61`, `0.34` and `−5.08` as if they were determined; they vary with the sample. Over 300 draws of twelve standard normal points of `ℝ³` the smallest eigenvalue ranges over `0.27 … 0.98` (`α = 0.5`), `0.07 … 0.85` (`α = 1`) and `−30 … −1.8` (`α = 2.5`); the signs, and rank `3` at `α = 2`, are the same in every draw. Would read "for one draw, for instance `0.61` …", or state only the signs.

## N02 — "continuity of `f ↦ E I(f)` on `L²(P)`" names the wrong space

In the route of the converse (2.2, line 367) `f` ranges over `L²(F)`; what is continuous on `L²(P)` is the expectation. Would read "by continuity of `f ↦ E I(f)` on `L²(F)`".

## N03 — MathematicalStatisticsFoundations §9.6 is "cited for that case" but has no entry in the supplier contracts

The scope bullet (line 973) says §9.6 is cited for a centred field on `ℤ`; the supplier contracts and the Dependencies of Layer 1 do not list it, while InfinitelyDivisibleLawsAndTriangularArrays, introduced by the same repair, has both. A `### From MathematicalStatisticsFoundations` entry of one sentence would make the two agree.

## Previous findings

- R01 — repaired: "smallest eigenvalue `0.61` for `α = 0.5` and `0.34` for `α = 1`, positive as 5.2's integral form requires; `0` to rounding for `α = 2` … of rank `3`; and `−5.08` for `α = 2.5`" (recomputed; see N01).
- R02 — repaired: "Neighbouring roadmaps" names the three, with the difference in a clause each; InfinitelyDivisibleLawsAndTriangularArrays §3.2 is now a supplier of 5.2 for `d = 1`; "Each is proved in its own generality and the common case follows from either."
- C01 — repaired: the route now passes through the quadric `z · z = r²`, "connected and smooth for `d ≥ 2`", and the points `r(s a + i√(s² − 1) b)`; checked below.
- C02 — repaired: the hypothesis is now centredness on indicators, `E W(A) = 0`, so the first conclusion is no longer an instance of it; the README states the route by density of simple functions.
- C03 — repaired: the six roadmap names are gone; "Downstream consumers" lists only DeterminantalPointProcesses, and the excluded material is "outside this roadmap".
- N01 — repaired: `theorem memLp_exp_inner_mul_I`.
- N02 — repaired: "kernels on metric spaces." and "It proves the following without `sorry`:".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 converse, `spectralIntegral_properties` (restated) | `F = δ₀`, `I(c) = c·1`; `A = ∅`; density | `E W(A) = 1` for `0 ∈ A`, hypothesis fails and `Z t = 1` is not centred; `∅` gives `0`; `f ↦ E I f` bounded by `‖f‖₂` | holds; hypothesis needed, conclusion no longer contained in it | N02 |
| 5.1 Check on `‖h‖^α` | 300 draws of 12 normal points of `ℝ³`, Helmert basis of `∑a = 0` | medians `0.656`, `0.389`, `−4·10⁻¹⁵`, `−6.81`; ranges contain `0.61`, `0.34`, `−5.08`; rank `3` at `α = 2` in all draws | Check true | N01 |
| 5.2 route for `d = 1` | symmetric triplet `(0, σ², ν)`; `γ = 1 − cos h` | `γ = σ²h²/2 + ∫(1 − cos hx)dν`; `Q = ⟪Th,h⟫`, `T = σ²/2`; `∫(1+ω²)⁻¹dχ = ∫x²/(1+x²)dν < ∞`; `ν = (δ₁+δ₋₁)/2 = χ` | agrees with (c) and with the Check | none |
| 3.1 strictness route | points `r(sa + i√(s²−1)b)`; `d = 1`; `d = 2` | `z·z = r²(s² − (s²−1)) = r²`; modulus of term `j` is `e^{−r√(s²−1)⟪xⱼ,b⟫}`; `d = 1`: two points, disconnected; `d = 2`: `uv = r²`, connected | route valid for `d ≥ 2` | none |
| 3.2 Check, note on `−0.2127` | `sin t / t` at `4.4934` | `−0.2172`; source prints `−0.2127` (Gneiting2013 line 211) | note true | none |
| Scope: neighbours | §9.6 at `G = ℤ`, `H = L²(P)`; `ω = 2πξ` | `⟪X s, X t⟫ = ⟪X 0, X(t−s)⟫` is constant-mean covariance stationarity when centred; angular density = ordinary density `/2π` | as stated | N03 |

The rows for the statements the change does not touch stand as in the previous review, of `a3b63cc`.

- Source locators checked against the text: 2, both in Gneiting (2013), arXiv v5 (the citation of Sun at line 149; the printed infimum at line 211).
- Library and roadmap texts opened: InfinitelyDivisibleLawsAndTriangularArrays, Conventions (line 69, truncation `1{|x| ≤ 1}`), §3.1 (line 284, exponent `ibt − σ²t²/2 + …`), §3.2 (line 297, existence, representation, uniqueness); MathematicalStatisticsFoundations §9.6 (line 1522); PowerSpectraAndWienerKhinchin at its open head, 1.0, 1.1, 2.2, 3.2, 3.3 and its scope (lines 71, 106, 192, 305, 331, 407).
- Cross-roadmap citations resolved: 8 in the changed passages (the five sections of PowerSpectraAndWienerKhinchin, §9.6, §3.2, StochasticCalculus Layer 1); all exist where cited; InfinitelyDivisibleLawsAndTriangularArrays and MathematicalStatisticsFoundations are on main.
- Dependency check: `depcheck: 47 roadmaps, 417 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration: `Suggested.lean` elaborates at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`), 75 `sorry` warnings and no other message; no `set_option`, no `lemma`, no sorried data; the elaborated type of `spectralIntegral_properties` read against the README's bullet: same hypothesis and four conclusions.
- Padding: the restated converse was decided by reading: its first conjunct now needs the density argument, and no conjunct is an instance of a hypothesis.
- The pull request's title and description read against this head: suppliers, the count of 75 targets and one proved helper, the pins and the three boundaries agree; nothing to correct. No file changed outside the folder.
- Automatic checks: one form check reported, set aside below; the targeted build and the dependency check pass.

Overlap check: read PowerSpectraAndWienerKhinchin, MathematicalStatisticsFoundations, InfinitelyDivisibleLawsAndTriangularArrays (scope and the cited sections; the other closest roadmaps stand as read in the previous review); the Lévy–Khintchine representation on `ℝ` is owned by InfinitelyDivisibleLawsAndTriangularArrays and consumed in 5.2; second-order stationarity on `ℤ` is owned by MathematicalStatisticsFoundations §9.6 and cited; the spectral measure, isometry, density and mean-square derivative are stated on `ℝ → E` by PowerSpectraAndWienerKhinchin and on real fields over `ℝ^d` here, neither containing the other, with the common case `d = 1` named in the scope section.

Source independence: changed passages only; 2 passages compared with 1 source (Gneiting (2013)), none shared: the route of 3.1 is not in the source, which cites Sun for the step; largest share Stein (1999), as in the previous review, text and contents not readable; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 3 and 7 are Schoenberg's characterizations (1938, 1942) as used by Gneiting (2013) for covariances on spheres; Layer 6 is Gneiting's (2002) nonseparable construction; Layer 4 is the Matérn model of Stein (1999). Rests on the README's citations and on the text of Gneiting (2013).

## Not verifiable

- The printed page `1331` given for the misprinted infimum in the Check of 3.2: read in arXiv v5 (its page 6), whose pagination may differ by one from the journal's; the publisher's page offered no text.
- Stein, §2.5, p. 23, and Adler–Taylor, Theorem 5.4.2, p. 110, for the restated converse of 2.2: paywalled, as in the previous review.
- The sentence of "Prior formalization" that the centredness conjunct of the converse is not stated in lean-MSSS: that repository was not read in this round.
- All other items stand as in the previous review.

Automatic checks set aside as false positives: the section heading of `Suggested.lean` that is followed only by `#check` lines was reported as a heading with no declaration under it; the lines pin library declarations, which the form allows.

## Source issues

- **Misprint** in Gneiting2013 at Section 2, after (8) (arXiv v5 p. 6, line 211): the source says the infimum of `sin t / t` is `−0.2127…`; it should be `−0.2172…`; affects nothing.

## For the human reviewers

- **Not tested.** Stein (1999) has the largest share of the locators (27 of about 134) and could not be read; wording and arrangement were compared only with Gneiting (2013).
- **Licence.** 54 declaration names of `Suggested.lean` coincide with names in `MSSS/RandomFields/` of github.com/bjbraams/lean-MSSS at 6826ba2, which the README gives as Apache-2.0 and by the pull request's author.
- **Scope.** Ten of eleven sources are textbooks, a handbook and lecture notes of spatial statistics; the refereed research articles cited are Gneiting (2002) and Gneiting (2013).
- **Ownership.** For `d = 1` (and `m = 1` in 2.3) the spectral measure, isometry and derivative criterion are stated both here and in the open PowerSpectraAndWienerKhinchin; the README (line 983) keeps both, each in its own generality, rather than one citing the other.
