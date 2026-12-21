# FIX-DESIGN-ResolutionInPositiveCharacteristicPartV~3

This round repairs the design (`packages/ResolutionInPositiveCharacteristicPartV/design/README.md` and `design/plan.json`) after review REV-DESIGN-ResolutionInPositiveCharacteristicPartV~2. That review has one finding, F01, which is applied. Its two small corrections, C01 and C02, are applied too. `sources.toml` is unchanged.

## F01 (P2) — applied

§4.2 API: "every index inactive at x for F′ is inactive for F" → "every j ∈ J inactive at x for F′ is inactive for F (the contrapositive of (b))", and axes are excluded explicitly. The refinement clause "its weights are ≤ those of F" now names the weights w′(x, j) for j ∈ J. A new Check, *Axes need not stay active*, records the review's example. In plan.json, the 4.2 statement, api and tests match.

## Evidence for F01

- **The finding is right.** I recomputed the review's example. Take X = {x}, J = {j}, T = T′ = {1, 2}, v(x, j) = 0 and deg_j = deg′_j = (0, 0), with radii (1, 0) for F and (0, 1) for F′.
  - Both weights of j are ⟨(0, 0), ρ⟩ = 0, and both frames have bounds (ρ ≥ 0 and 0 ≤ 0).
  - F′ refines F. The weights satisfy 0 ≤ 0. The zero-radius clause is vacuous, since ρ(x) = (1, 0) ≠ 0. The one character is zero in both frames.
  - The active sets are I_x = {j, 2} for F and I′_x = {j, 1} for F′. Axis 2 is active for F and inactive for F′, so the old API sentence fails. The index j is active in both, as 4.2(b) says.
- **The source compares weights on J only.** In OAI26lib, G/Cox/Frame.lean, the field `weight_le` of `Refines` compares the weights, a function of x and j ∈ J (OAI26lib line 80). `radius_zero` compares whole radius vectors (line 81). No field compares axis radii coordinatewise.
- **The J-only reading is also forced.** A subdivision has the axes T ⊔ {∗}, not T, so axis radii of F′ and F cannot be compared in general. The filed §1(e) "w′ ≤ w" uses the weight w(x, j) that filed §1(b) defines for j ∈ J.
- **Why the definition needed the clarification too.** Suppose "weights" were read to include the axis weights ρ(x)_t when T = T′. Then the review's F′ would not refine F, since the weight of axis 2 would go from 0 to 1. In that reading the old API sentence would be true. So the definition had to fix the J-only reading, matching the source, for the finding and the Check to hold.
- **The repaired route is unaffected.** The repaired §4.3 route and the repaired §5.5 route use the implication only on J. The source does the same: G/Cox/Subdivision.lean, `refinesComparisons`, applies `hj i` to i ∈ J, through `le_antisymm (hb.le_weight x i) ((hr.weight_le x i).trans …)` (OAI26lib lines 275–283).

## Pattern sweep

I searched the README and plan.json for every claim that carries activity or inactivity from one frame to another.

| Place | Before | After |
|---|---|---|
| §4.2 definition | "its weights are ≤ those of F" | "its weights w′(x, j), for j ∈ J, are ≤ those of F (axis radii are not compared …)" |
| §4.2 API | unrestricted inactive transfer | restricted to j ∈ J, axes excluded, and a new Check |
| §4.3 route, step 4 | "Indices inactive for F are inactive for F₀ (4.2(b))" | "Indices of J inactive for F …". Admissibility reads only i ∈ J, so the proof is unchanged |
| §5.5 route, step 2 | "so active indices stay active" | "so active indices of J stay active; in particular an active mark stays active" |
| §5.5 route, step 3 | "the indices inactive for F₀ … the indices inactive for the new frame are among them" | "the indices of J …" (here a ∈ ℤ^J) |
| plan 4.2 statement | "with bounds, indices active for F stay active for a refinement" (the same false claim, read on axes) | "indices j in J active for F …"; the weights are on J and axis radii are not compared |
| plan 4.2 api, tests | unrestricted | restricted, and the test "axes need not stay active" added |

The other places were checked and left as they are:

- **§4.3, the subdivision clause "indices active for F stay active for F′".** This is a defining clause over all old indices. It matches `embed_mem_active` in G/Cox/Ray.lean, which ranges over J ⊔ T. The construction does satisfy it for an axis: an active axis has ρ_t = 0, and its new radius ρ_t − s·r_t = −s·r_t must be ≥ 0, so it stays 0.
- **§5.2.** The exponent a lies in ℤ^J, which already fixes the indices.
- **§7.1 step 2 and §7.3 step 5.** These compare axes inside one frame only.
- **The §4.7 route.** It speaks of weights of F₀, which are on J.
- **The §5.5 API "a compatible frame refined with bounds stays compatible".** Every clause of compatibility concerns J, the radii vector or the characters, so it is true as stated.

## Small corrections and format notes

- C01, applied. `Subdivision` moved to the Ray.lean part of the §4.3 locator: "G/Cox/Ray.lean: Ray, remainder, height, Subdivision; G/Cox/Subdivision.lean: exists_subdivision, refinesComparisons". The plan's 4.3 locator is changed the same way. Checked: `structure Subdivision` is in G/Cox/Ray.lean (OAI26lib lines 118–126). `exists_subdivision` (line 100) and `Subdivision.refinesComparisons` (line 275) are in Subdivision.lean.
- C02, applied. `isPBasis_of_isPSpanning_local` is added to the FR/RegularLocalRing.lean locator of the planned DerivedDeRhamCohomology §0.27. That covers the README supplier contracts and the unit text in the plan's `gaps` detail. `isPBasis_of_isPSpanning` stays there and in the §7.3 locator. Checked:
  - `isPBasis_of_isPSpanning` takes `[IsDomain R]` (OAI26lib lines 152–153).
  - `isPBasis_of_isPSpanning_local` is the local version (lines 169–173). It obtains regularity from `regular_of_isPSpanning` and a domain from `regular_isDomain`.
  - §0.27(c) needs no domain hypothesis, so it is unchanged.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2 refinement, the weight clause on J | the review's F, F′ (radii (1,0) → (0,1)); the same pair with axis weights compared too | J: w = w′ = 0, so 0 ≤ 0 and F′ refines F. Axis-inclusive reading: axis 2 weight 0 → 1, not ≤, so F′ would not refine F | the J-only reading (the source's) admits the example | clause made explicit |
| 4.2(b) on J | the review's pair; halved radii, deg_a = (−1,−1), ρ = (1,1) | pair: v = 0 = w = w′, so j is active in both. Halved: weight −2 → −1 > −2, not a refinement, so the claim is vacuous | holds | none |
| 4.2 API, restricted | the review's pair; J = {j}, T = {1}, deg_j = (−1), v = −2, ρ = ρ′ = 1 | pair: j is active for F′, so the claim is vacuous; axis 2 is excluded. Second: w = w′ = −1 and v = −2 ≠ −1, so j is inactive in both, as the implication says | holds; the unrestricted form fails on axis 2 | API restricted |
| new Check *Axes need not stay active* | as stated | I_x = {j, 2} and I′_x = {j, 1}; bounds 0 ≤ 0 and ρ, ρ′ ≥ 0; refinement clauses 0 ≤ 0, vacuous zero-radius clause, zero character stays zero | the Check is true and tells the J-only API from the unrestricted one | added |
| 4.3 step 4, restricted | the 4.3 Check frame: deg (−1,−1), (1,−1), ρ (1,1), r (1,1), q 2, with F₀ = F | J-weights −2 and 0 are unchanged, and the inactive sets of J agree for F and F₀. Admissibility reads only d_i for i ∈ J | holds | wording |
| 5.5 step 2, restricted | the 5.1 line frame, identity refinement, depth δ > 0 | mark m has value −δ = weight, so it is active in both. Axis τ has ρ = δ ≠ 0, so it is inactive in both. Compatibility needs only an active mark | holds | wording |
| 5.5 step 3, restricted | the same line frame, expansion of z_(j₁) with a = e_m | the J-inactive set is {j₁} in both; a_(j₁) = 0 ≥ 0; ⟨e_(j₁) − e_m, w₀⟩ = 0 − (−δ) = δ ≥ 0 | holds | wording |
| §0.27(c) locator (C02) | the local, not-a-domain ring k[ε]/ε²; k[t]_(t) | k[ε]/ε²: trdeg 0, and the empty family does not p-span, since R^p = k ≠ R; so (c) is vacuous and needs no domain hypothesis. k[t]_(t): {t} p-spans, 1 ≤ 1 = trdeg, a p-basis | the statement is unchanged | locator only |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2, 4.3, 5.5 | none (own sections 4.1, 4.2, 4.7, 5.1, 5.2) | — | — | no cross-roadmap citation |
| contracts, planned DerivedDeRhamCohomology §0.27 | DerivedDeRhamCohomology §0.23 | main | yes: p-bases of fields | only the unit's OAI locator changed (C02) |

## Checks run

Dependency check (`gate --candidate … --only ResolutionInPositiveCharacteristicPartV …`):

```text
candidate: ResolutionInPositiveCharacteristicPartV is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 67 roadmaps, 245 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

Section check (`gate --sections … --name ResolutionInPositiveCharacteristicPartV …`):

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1065: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1065: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1176: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1202: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
sections: 6 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the same six lines as in the previous round and in the review's run. Three lines moved down by one because of the new 4.2 Check line. All six cite the base roadmap, ResolutionInPositiveCharacteristic. Its package is on the board, but it is neither on content main nor in an open roadmap pull request, so the check finds no roadmap of that name. The review set them aside as false positives after opening §§3.1 and 3.3 at the base package head. This round adds no supplier citation, and the brief lists no gate failure for it, so the citations are unchanged.

`validate_plan` (the worker's design validator) gives `[]`. The plan has 7 layers, 29 targets, 44 tests (one more than before, the new 4.2 test) and 4 gaps.

There is no `Suggested.lean` at the design stage, so nothing was elaborated and there was no `#check` comparison.

## Notes for the maintainer

- No name or section id that another roadmap cites changed. The section numbering is unchanged.
- The six UNRESOLVED lines of the section check stay until ResolutionInPositiveCharacteristic reaches main or an open pull request. They are a staging matter, not a citation error.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| §1(e), refinement: "w′ ≤ w" | 4.2 | reworded: "its weights w′(x, j), for j ∈ J, are ≤ those of F". Filed §1(b) defines w(x, j) for j ∈ J, so the filed reading is kept |
| §3(g), and the route of (g) | 4.3 route, step 4, and the locator | reworded: "indices of J inactive for F". The locator moves `Subdivision` to Ray.lean (C01). The subdivision clause stays as corrected: F03 |
| §4, route of (b)–(c) | 5.5 route, steps 2–3 | corrected: F05 (the earlier round). The domain is now written out as J, after F01 of this round: "the indices of J inactive for the new frame lie among those of J inactive for F₀" |
| every other section | as before | none touched |

## Beyond the filed text

- 4.2 has the Check *Axes need not stay active*, and the plan has the matching test. The API sentence it bounds is itself an addition to the filed text.
- The planned DerivedDeRhamCohomology §0.27 locator also names `isPBasis_of_isPSpanning_local` (C02).

## Doubts about the filed text

None.

## Suspicious text

None. The review and the library files were read as data.
