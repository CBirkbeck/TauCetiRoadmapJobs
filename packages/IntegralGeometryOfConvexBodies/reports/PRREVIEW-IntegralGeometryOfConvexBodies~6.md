# Review of IntegralGeometryOfConvexBodies (pull request #3227 at 519122a)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 5 lines changed since `62c5838`: the one small correction of the previous review is repaired by a sentence in 7.2 that identifies the bound of `eulerChar_spec` (2.3) as the case `j = 0` of the bound of 7.2, and that sentence is true on every case computed (the empty set, `d = 0`, a convex body, the L-shape, two discs, the frame). There are no findings, no small corrections and no format notes. As before, none of the four cited books could be read legally, which is left to the human reviewers together with the reuse of the author's own public formalization.

## Previous findings

The previous review had no findings (R); its one small correction is accounted for here.

- C01 (2.3 and 7.2 not connected) — repaired: 7.2 now says "For `j = 0`, a representation attaining the convex ring index and `W` a ball containing the set (so `V_0(W) = 1`), it is the bound of `eulerChar_spec` (2.3), by that theorem's first clause".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 7.2, new sentence: `j = 0` case of `abs_convexRingExtension_intrinsicVolume_le` is the third clause of `eulerChar_spec` | `K = ∅` (`m = 0`); `d = 0`, `K = {0}`; convex body; L-shape; two disjoint discs; frame | 7.2 right side `(2^m - 1) · V_0(W) = 2^m - 1` with `V_0(W) = 1`: `0, 1, 1, 3, 3, 15`; left side via clause one `|χ| = 0, 1, 1, 1, 2, 0` | true; the two bounds coincide | none |
| "so `V_0(W) = 1`" | closed ball in `ℝ^d`, `d = 0` (the point) and `d ≥ 1` | nonempty compact convex, so `intrinsicVolume_zero` gives `1` in both | true | none |
| "by that theorem's first clause" | polyconvex `K` | clause one: `eulerChar K = convexRingExtension V_0 K`; turns the left side of 7.2 at `j = 0` into `|eulerChar K|` | true | none |
| "a representation attaining the convex ring index" | polyconvex `K`; `K` off the convex ring | admissible set nonempty after dropping empty pieces, infimum attained (`Nat.sInf_mem`); off the ring excluded by `IsPolyconvex` in the clause | true | none |
| 7.2 Check (cites the changed bullet) | frame of four rectangles in `[0, 3]²`, `j = 0` | `|V_0| = |4 - 4 + 0| = 0`; `(2⁴ - 1) · 1 = 15` | true | none |

The rows for the statements the diff does not touch stand as in the previous review, of `62c5838`.

- Source locators checked against the cited texts: 0; the changed sentence carries no locator, 7.2 has none of its own, and the four cited books remain unreadable (see Not verifiable).
- Library declarations opened at the pins: none new; the `#check` lines that close the Lean file all resolve in the elaboration.
- Cross-roadmap citations resolved: the change adds none; the resolution of citations and names against main and the open heads finds none missing.
- Overlap check: read MeanWidthAndCauchyFormulas, Isoperimetry, IlluminationAndCoveringByHomothets, SpatialPointProcessFoundations; the mean width, real support function and width are owned by MeanWidthAndCauchyFormulas and cited with local copies, the boundary area by Isoperimetry §2.3 and cited; nothing else shared; no other open pull request changes this roadmap and no cited id is dropped.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line. No file changed outside the roadmap folder.
- Elaboration of `TauCetiRoadmap/IntegralGeometryOfConvexBodies/Suggested.lean` at the pins: 43 `sorry` warnings, no other warning, no error, no `set_option`, no sorried definition. The Lean file is unchanged since `62c5838`; `eulerChar_spec` and `abs_convexRingExtension_intrinsicVolume_le` were read against the new sentence and agree with it (`(2 ^ m - 1) * intrinsicVolume j W`; `2 ^ convexRingIndex K - 1`).
- Padding: no Lean statement changed, so the one-tactic probe of the previous review stands.
- The pull request's title and description read against this head: the supplier lists, the 43 sorried headlines and one proved sanity check, the five Tau Ceti modules and the pins all agree; the change adds a cross-reference only and nothing they describe moved.

Source independence: changed passages only; 0 passages compared with the 4 cited sources, none of which could be read; the changed passage (one sentence of 7.2) cites no source and relates two statements of the roadmap by an elementary count; largest share Schneider–Weil, 34 of 67 source mentions in the layers; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline targets are the integral-geometric tools of stochastic geometry: Schneider and Weil (2008) use the Crofton and kinematic formulas for mean values of Boolean models and tessellations, and Adler and Taylor (2007) use intrinsic volumes and the kinematic formula for excursion sets of random fields; this rests on the README's summary and references.

## Not verifiable

- Schneider–Weil (2008), Kiderlen (2013), Adler–Taylor (2007) and Chiu–Stoyan–Kendall–Mecke (2013): paywalled or without a legal copy, as in the previous reviews; no locator of the sample could be checked against the text.
- The bound of 7.2 and its new sentence have no source locator; they follow from 2.2 and 5.2 by counting terms and were checked directly.

Automatic checks set aside as false positives: the section comment that closes the Lean file was reported as a header with no declaration under it, but it introduces the `#check` lines that pin the library declarations named in the README, which is what such lines are for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Schneider–Weil (2008) has the largest share of the locators and could not be read, nor could the other three books; wording, arrangement and all locators are unchecked against the cited sources.
- **Licence.** README "Prior formalization" says the definitions of 1.1–1.2 and five statements coincide with the author's public repository lean-MSSS (commit 6826ba2, `MSSS/StochasticGeometry/IntegralGeometry.lean`); GitHub reports its licence as Apache-2.0.
