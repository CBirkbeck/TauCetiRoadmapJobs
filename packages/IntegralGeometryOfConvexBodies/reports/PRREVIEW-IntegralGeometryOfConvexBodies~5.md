# Review of IntegralGeometryOfConvexBodies (pull request #3227 at 62c5838)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 62 lines changed since `c9b855f`: the two small corrections and two format notes of the previous review are all repaired, and the one new mathematical statement, the bound `|χ(K)| ≤ 2^m - 1` for a polyconvex set of convex ring index `m`, is true on every degenerate case computed and agrees with its Checks. There are no findings; one small correction (the new bound is the case `j = 0` of the bound of 7.2, and the text does not say so) and no format note. As before, none of the four cited books could be read legally, which is left to the human reviewers together with the reuse of the author's own public formalization.

## C01 — The new third clause of `eulerChar_spec` is the case `j = 0` of the bound of 7.2, which 2.3 does not say

An implementer meets the same inclusion–exclusion count twice, in 2.3 (line 263) and in 7.2 (line 669), with nothing connecting them. A polyconvex set `K` is bounded, so it lies in a closed ball `W` with `V_0(W) = 1`; take a representation of `K` by `m = convexRingIndex K` nonempty convex bodies (the infimum is attained, as the route of 2.3 says); then `abs_convexRingExtension_intrinsicVolume_le` with `j = 0` gives `|convexRingExtension V_0 K| ≤ (2^m - 1) · 1`, and the first clause of `eulerChar_spec` turns the left side into `|eulerChar K|`. The Check of 7.2 already computes this case for the frame (`0 ≤ 15`). The clause is true and need not move; a sentence would do, either in the route of 2.3 ("this is 7.2 for `j = 0` and `W` a ball containing the set, at a representation that attains the index") or in 7.2 ("for `j = 0` and a minimal representation this is the bound of 2.3").

## Previous findings

The previous review had no findings (R); its small corrections and format notes are accounted for here.

- C01 (Summary, monotone form) — repaired: the Summary now reads "with nonnegative coefficients when it is increasing and vanishes on the empty set", the hypotheses of `hadwiger_monotone`.
- C02 (description, suppliers) — repaired: the description lists SpecialFunctionsHigherSpheres and MeanWidthAndCauchyFormulas under "Suppliers, on main" and has "Suppliers, open PRs: none"; both folders are on main.
- N01 (`convexRingIndex` unused) — repaired: the third clause of `eulerChar_spec` uses it, `|eulerChar K| ≤ 2 ^ convexRingIndex K - 1`; see C01 for its relation to 7.2.
- N02 (dated sentence in "Downstream consumers") — repaired: the section now opens "By subject, its intended consumers are:".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 `eulerChar_spec`, third clause (new) | `K = ∅`; `d = 0`; convex body; L-shape; two disjoint discs; square frame; set off the convex ring | `0 ≤ 2⁰ - 1 = 0`; `K = {0}`: `1 ≤ 1`; `1 ≤ 1`; `1 ≤ 3`; `2 ≤ 3`; `0 ≤ 15` at index `4`; excluded by `IsPolyconvex` (index would be `sInf ∅ = 0`) | true | C01 |
| 2.3 route of the bound (new) | indicator functional as input of 2.2; attainment of the index | union convex and both nonempty forces a common point, `1 + 1 = 1 + 1`; constant `1` on nonempty bodies, `0` at `∅`; admissible set nonempty after dropping empty pieces, `Nat.sInf_mem` | true | none |
| 2.3 Checks (changed) | `∅`, body, L-shape, two discs | index `0, 1, 2, 2`; `χ = 0, 1, 1, 2`; bounds `0, 1, 3, 3` | true | none |
| 2.3 `eulerChar_spec`, clauses one and two (untouched, restated in the diff) | `m = 0`; disjoint union | `0 = 0`; only singletons survive, sum `m` | true | none |
| 7.2 bound, as cited by C01 | `j = 0`, `W` a ball, minimal representation | `(2^m - 1) · V_0(W) = 2^m - 1` | true; implies the new clause with clause one | C01 |
| Summary, monotone Hadwiger (changed) | the control `φ = -1` on nonempty sets, `-2` at `∅` | excluded by `φ(∅) = 0`; with it `c_0 = φ({0}) - φ(∅) ≥ 0` | true | none |

The rows for the statements the diff does not touch stand as in the previous review, of `c9b855f`.

- Source locators checked against the cited texts: 0; the changed passages carry no new locator, and the four cited books remain unreadable (see Not verifiable).
- Library declarations opened at the pins: none new; the 17 `#check` lines that close the Lean file all resolve in the elaboration.
- Cross-roadmap citations resolved: the two links added to the opening (MeanWidthAndCauchyFormulas, SpecialFunctionsHigherSpheres) point at folders that exist on main; the worker's resolution of citations and names found none missing.
- Overlap check: read MeanWidthAndCauchyFormulas, Isoperimetry, IlluminationAndCoveringByHomothets, SpatialPointProcessFoundations; the mean width, real support function and width are owned by MeanWidthAndCauchyFormulas and cited with local copies, the boundary area by Isoperimetry §2.3 and cited; nothing else shared; no other open pull request changes this roadmap and no cited id is dropped.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line. No file changed outside the roadmap folder.
- Elaboration of `TauCetiRoadmap/IntegralGeometryOfConvexBodies/Suggested.lean` at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): 43 `sorry` warnings, no error, no `set_option`, no sorried definition. `#check @eulerChar_spec` shows the three clauses with `{d : ℕ}` only, as the README states them.
- Padding probe on the changed theorem: `eulerChar_spec` tried with `rfl`, `simp`, `simp` with the four definitions unfolded, and `infer_instance`; none closed.
- The pull request's title and description read against this head: the supplier lists, the 43 sorried headlines and one proved sanity check, the five Tau Ceti modules and the pins all agree; nothing they describe was changed.

Source independence: changed passages only; 0 passages compared with the 4 cited sources, none of which could be read; the changed passages (one Summary clause, the bound of 2.3 with its route and Check, one sentence of "Downstream consumers") cite no source and state an elementary count; largest share Schneider–Weil, 34 of 67 source mentions in the layers; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline targets are the integral-geometric tools of stochastic geometry: Schneider and Weil (2008) use the Crofton and kinematic formulas for mean values of Boolean models and tessellations, and Adler and Taylor (2007) use intrinsic volumes and the kinematic formula for excursion sets of random fields; this rests on the README's summary and references.

## Not verifiable

- Schneider–Weil (2008), Kiderlen (2013), Adler–Taylor (2007) and Chiu–Stoyan–Kendall–Mecke (2013): paywalled or without a legal copy, as in the previous review; no locator of the sample could be checked against the text.
- The new bound of 2.3 has no source locator; it follows from 2.2 by counting terms and was checked directly.

Automatic checks set aside as false positives: the section comment that closes the Lean file was reported as a header with no declaration under it, but it introduces the `#check` lines that pin the library declarations named in the README, which is what such lines are for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Schneider–Weil (2008) has the largest share of the locators and could not be read, nor could the other three books; wording, arrangement and all locators are unchecked against the cited sources.
- **Licence.** README "Prior formalization" says the definitions of 1.1–1.2 and five statements coincide with the author's public repository lean-MSSS (commit 6826ba2, `MSSS/StochasticGeometry/IntegralGeometry.lean`); GitHub reports its licence as Apache-2.0.
