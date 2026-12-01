# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `2ff7e36`, and this round read the pull request's title and description against this head. Every sentence of the description that concerns this roadmap agrees with the head: the four comparisons of Layer 7, the two suppliers gained and the three lost, the unchanged statements of 3.7, 6.2, 6.3 and 6.4, and the transform added to 0.2. The one change in a section this roadmap cites (ZeroFreeRegionsAndPrimesInShortWindows 4.2 (a) now defines its twisted prime sum for `t ≥ 1`) agrees with 0.1 and leaves the citation in 6.2 valid. Accepted, with no finding and no small correction; four format notes are carried over, none blocking. Two points are left to the human reviewers.

## N01 — The symbol `C_q` is reused for an arbitrary constant

In 7.4 (e) (line 1518) and in its echo in 0.2 (line 216) the hypothesis is `|R_q(y)| ≤ C_q·y^{β−1}`, while (c) and (d) introduce `C_q` as the constant those items produce. (e) holds for any constant; "for some constant `C`" would say so.

## N02 — The docstring of `Suggested.lean` does not mention Layer 7

The module docstring lists, layer by layer, what the file does not state, and the list stops at Layer 6. A line saying that the comparisons of Layer 7 are not stated there, and why, would keep the list complete.

## N03 — The letter `m` has two meanings within three lines of the method of 3.7

Line 797 says that the modulus `q₀d` is "written `m` there", and the next sentence uses `24m log b` and `m ≤ 2^s` for the rank `m` of the data. Writing "its modulus" for the first would remove the clash.

## N04 — The *Needs:* line of 6.2 keeps a citation for a step that the method takes from 0.2

The line (1153) ends with RiemannHypothesisStatementsAndConsequences §8.4a "for the value of the constant"; the method obtains `F(1) = G_q(1) = c_q` from the transform stated in 0.2, whose own *Needs:* line names §8.4a.

## Previous findings

The previous report, of `2ff7e36`, was an acceptance with no finding (no R01) and no small correction. Its other remarks:

- N01 (`C_q` in 7.4 (e)) — not repaired: passage unchanged; written again as N01.
- N02 (docstring and Layer 7) — not repaired: `Suggested.lean` unchanged; written again as N02.
- N03 (two meanings of `m` in 3.7) — not repaired: passage unchanged; written again as N03.
- N04 (§8.4a on the *Needs:* line of 6.2) — not repaired: line unchanged; written again as N04.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| ZeroFreeRegionsAndPrimesInShortWindows 4.2 (a), cited by 6.2: `𝓔_q(t) = Σ_{n≤t} λ_q(n) − t/φ(q)`, now for `t ≥ 1` | `q = 1`, `d = 3`, `t = 5`; `1 ≤ t < 2` | `Σλ₁ = 2log 2 + log 3 + 2log 5`; `ψ(5) − [ψ(5;1,3) − ψ(5;2,3)] = (2log 2 + log 3 + log 5) + log 5`; on `[1, 2)` both sides `−t/φ(q)` | equal; range matches `∫₁^y` of 0.1 |
| 0.1, `R_q(y) = ∫₁^y 𝓔_q(t)t^{−2} dt − c_q` against the supplier's `R_q(y) = −∫_y^∞ 𝓔_q t^{−2} dt` | `y = 1`; general `y` | `y = 1`: definition gives `0 − 0 − c_q`, integral gives `−c_q`; `Σ_{n≤y}λ(n)(1/n − 1/y) = ∫₁^y S(t)t^{−2}dt`, `∫₁^y dt/(φ(q)t) = (log y)/φ(q)`; the two forms agree iff `c_q = ∫₁^∞`, as the supplier states | consistent |
| Description: suppliers gained and lost | roadmap names cited with a section, merge base against head | gained: ArakelovGeometryAndAbelianHeights (7 citations), DiophantineApproximationAndTranscendence (5), all in 1.2, 1.3, Layer 7 and the scope section; lost: AnalyticNumberTheoryPartI, RieszSumsOverPrimesAndExceptionalZeros, ExplicitNumberFields (0 at head) | as described |
| Description: "statements of 3.7 and 6.2 … unchanged", "6.3, 6.4 … unchanged", "0.2 gains the transform" | section-by-section diff with the README at the merge base | 3.7: method and *Needs:* only; 6.2: method, *In standard terms* and *Needs:* only; 6.3–6.4: empty diff; 0.2: the transform, a paragraph *In standard terms*, one locator | as described |
| Description: the four bullets on Layer 7 | 7.1 (b), (c); 7.2 (c); 7.3 (b), (d); 7.4 (a) | each bullet is the statement of the item named; 7.2: `−n^{−1}log|N(z)| ≤ c` and `≤ habs(z)`; for `z = 2`: `−log 2 ≤ log 2` | as described |
| Headlines 0.2, 6.2 (c), 6.3 conditional (Lean, unchanged) | elaboration | three `declaration uses sorry` warnings (lines 83, 97, 106), nothing else | stated |

The rows of the previous review, of `2ff7e36`, for the untouched statements stand as they are there.

- Folder: 0 lines changed since `2ff7e36`; no statement, layer or Lean declaration touched.
- Changes outside the folder since `2ff7e36`: ten files of the same family, each with a review of its own. Those in roadmaps this README cites: ZeroFreeRegionsAndPrimesInShortWindows 4.2 (a) (`t ≥ 2` to `t ≥ 1`, checked above); DivisibilityOfThetaDerivatives (a renaming in its Summary, notation table, 2.1 and Layer 6; the cited §§1.1, 1.5–1.7, 2.1, 4.6 are untouched); AdelicUnitaryGroupsAndAlgebraicModularForms (a docstring of its Lean file; §§3.1, 6.6, 8.6 exist as cited). This README uses none of the three replaced names ("sigma function", "even classes", "profinite").
- Cross-roadmap citations resolved at this head: ZeroFreeRegionsAndPrimesInShortWindows §§1.4, 2.1, 2.2, 3.5, 4.2 (headings at lines 218, 274, 322, 514, 659); AdelicUnitaryGroupsAndAlgebraicModularForms §§6.6, 8.6; CongruencesOfTwistedThetaLifts §1.5 (its "twisted lattice", line 450, is the other notion that 1.3 says it is).
- The description, read in full as it stands on the pull request: title ("22 roadmaps") agrees with the 22 folders changed; the definitions of 1.1, 1.2 and 1.3 each say what the name means in the literature, as the description states for "colength" and "height".
- The record: no layer or item removed, renumbered or retitled against the merge base (five headings added, Layer 7 and 7.1–7.4).
- Overlap check: read ZeroFreeRegionsAndPrimesInShortWindows (head), and the scope of RiemannHypothesisStatementsAndConsequences and GeneralizedRiemannHypothesisFromWindowBounds as in the previous review; nothing shared, ownership as in the previous review.
- Dependency check: `depcheck: 41 roadmaps, 334 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning.
- Source independence: changed passages only: none in the folder, so no passage was compared in this round; largest share [ShortProof], which carries nearly all external locators of the README; no layer added or reordered since `2ff7e36`, so the arrangement was not compared again.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, by the route of [ShortProof] with Landau's theorem (Landau 1905). Layer 7 ties the route's objects to the explicit formula for Riesz remainders, Arakelov degrees and Weil heights. Rests on the README's overview and References.

## Not verifiable

- The seeded sample falls wholly in untouched text and no source locator changed, so no source was reopened in this round.
- "[ShortProof] states no such comparison" (Origins of 7.1, 7.2, 7.4) and "[ShortProof] proves the implications 1.1 (f) and 1.1 (g), and states no comparison" (Origin of 7.3): negative statements about a whole repository, in untouched text.

## Source issues

- none

## For the human reviewers

- Scope: the route follows [ShortProof], which the References describe as a Lean formalization of RH and GRH in a GitHub repository at commit `72fead1`; no refereed publication is cited for the route.
- Not tested: [ShortProof], the source with the largest share of locators, was not reopened in this round; its arrangement was not compared with the README's.
