# Repair report: FIX-DESIGN-InterpolationAtRetainedPlacesPartIV~4

Review settled: REV-DESIGN-InterpolationAtRetainedPlacesPartIV~3, of `669f573`. It raises one finding (F01, P2), four small corrections (C01–C04), one format note (N01) and one question for the author. Its summary calls the finding "R01" in two places; it is the same item as F01. Its section for the human reviewers (the admission of InterpolationAtRetainedPlaces and its Parts II and III) lists no finding, so nothing was changed for it.

Files changed:
- `packages/InterpolationAtRetainedPlacesPartIV/design/README.md`: 5.22(b) and its Check; 1.1 and 4.15 (names); 2.5 and 2.6 (Needs lines, and the route of 2.6(f)); the Layer 2 Dependencies; the Check of 3.13; one Conventions bullet; one scope sentence; four supplier-contract lines and one new contract line.
- `packages/InterpolationAtRetainedPlacesPartIV/design/plan.json`: the statement and one test of 5.22; the statement of 4.15; the prerequisites of 2.5 and 2.6; the RestrictionSpacesOfStations supplier entry.
- `sources.toml` is unchanged: no source was added or dropped.

## F01 (P2) — applied

Old: "(b) With WAPI and I hyperfinite: x ≤ Σ_i μ(u_i) (the internal sum) and ev(u_i, x)p = 0 for every i give p = 0; and Strip y with x ≤ y give unit·res x ≤ rank Π_i ev(u_i, y)."

New: "(b) With WAPI and I hyperfinite, let x ≤ Σ_i μ(u_i) (the internal sum). Then ev(u_i, x)p = 0 for every i gives p = 0; and, if moreover Strip y and x ≤ y, then unit·res x ≤ rank Π_i ev(u_i, y)."

The plan's statement of 5.22 now reads the same way.

**Why the finding is right.**
- The library has the hypothesis on the rank clause. OAI26lib Bl/AllCast.lean, `reach_rank`, carries `(le : x ≤ y)` and `(reach : x ≤ hsum (fun i => (u i).mu))`, with `hx : Strip x` from the section variables. That is lines 52–54 of the worker's extraction of that file.
- Without the hypothesis the clause is false. Take one lamp s with μ_s = log 2 and x = y = 1, where Strip 1 holds.
  - The old clause asserts unit·res 1 ≤ rank ev(s, 1).
  - But 5.22(c) gives rank ev(s, 1) = unit·min(res 1, res log 2) = unit·0.6931 < unit·1.
- With the hypothesis the clause does not apply there, since 1 > 0.6931.
- At x = log 2 and y = 1 the repaired clause reads unit·0.6931 ≤ unit·min(1, 0.6931), which is an equality.

**The pattern, repaired.**
- The Check "Beyond the critical width" of 5.22 now says that at y = x the rank is below unit·res x. So the hypothesis cannot be dropped from either clause of (b). Before, it said "the first clause". The plan's test says the same.
- The route of (c) already used the second clause only where reach holds: at x, or at Σ_i μ(u_i) when that is below x. It needed no change.
- I searched the README and the plan for other statements of the form "H₁ and H₂ give C₁; and H₃ give C₂" where C₂ needs H₁. These are the statements of 1.1(a), 3.13(a), 4.15(a), 4.16(b), 4.18(c) and 5.19(a). Each clause there carries its own hypotheses.
- No restatement of 5.22(b) exists elsewhere: not in the Summary, the scope, the consumers or another section.
- 4.18(a), (b) and (d) state their reach hypotheses clause by clause already.

The filed §22(b) has the same sentence, so this is recorded below as `corrected: F01`.

## Small corrections and the format note

- **C01, applied.** I checked the latest board revision of InterpolationAtRetainedPlacesPartIII's design, `b925a9e` (round 3), which is later than the `2d89fa8` the review read.
  - Its §4.17(b) defines Within(w, x) and its §4.17(c) defines drive(A).
  - Its Conventions say that Range and play are the library's names for these, and that its play is the map of a signed cell table on the hall (§2.7).
  - The renamed places:
    - 1.1 now reads "Within(w, x_j) (the library's Range)", and its route says "the laws of Within".
    - 4.15 defines belt through "drive(A) (the library's play)", the action of A on maps from the seats to spectrum wires (InterpolationAtRetainedPlacesPartIII §4.17(c)). Its route says "the pull-back along drive(A)".
    - The scope's list for InterpolationAtRetainedPlacesPartIII and the contract line §4.17 now read "Within, Timbre, sing, drive and shades".
    - The plan's 4.15 statement reads drive(A).
  - No "Range" or "play" naming those objects remains. The library declaration name `ribbon_play` stays on a locator line.
  - The laws used by 1.1(a) are all in that §4.17(b) under Within: monotone, negation, max + 1 on sums, and 0 below radius 0.
- **C02, applied.** Added "§1.1: the row height rowHt (1.2)" under `### From TauCetiRoadmap.RestrictionSpacesOfStations`. The plan's supplier entry gains §1.1 and "row heights". At the open head of RestrictionSpacesOfStations, §1.1 "Sizes of numbers and matrices" defines rowHt(A) = log⁺ N(A).
- **C03, applied.** The route of 2.6(f) now reads: "overhead is moderate at the scale u of the station parameters (RestrictionSpacesOfStationsPartII §1.3(c)), hence at G, since u < G (RestrictionSpacesOfStations §1.7(c)) and moderate elements stay moderate at larger scales (HyperfiniteLengthCategoriesPartII §1.2(d))".
  - Checked: RestrictionSpacesOfStations §1.7(c) gives ⊥ < u < r < h < G ≤ sharp, and RestrictionSpacesOfStationsPartII §1.3(c) gives overhead moderate at u.
  - HyperfiniteLengthCategoriesPartII §1.2(d) at the accepted board design: "Moderate at G implies moderate at every G′ ≥ G".
  - Because the route now cites §1.2(d), HyperfiniteLengthCategoriesPartII §1.2 is added to the Needs line of 2.6, to 2.6 in the Layer 2 Dependencies, and to the plan's prerequisites of 2.6.
  - The contract lines now say this too: HyperfiniteLengthCategoriesPartII §1.2 adds "moderate at every larger scale (2.5, 2.6)", and RestrictionSpacesOfStations §1.7 adds "their scale u < G".
- **C04, applied.** HyperfiniteLengthCategoriesPartII §1.1 is added to the Needs line of 2.5, to 2.5 in the Layer 2 Dependencies, and to the plan's prerequisites of 2.5. The contract line for §1.1 now lists 2.5 among its users. §1.1(a) of that design defines ≺_g, which the route of 2.5(c) uses.
- **N01, applied.** The Conventions bullet on words with other meanings now names RestrictionSpacesOfStationsPartVI for "clips; and dyes, tints, marks and paints, the colours of a fair boat of its §§2.5, 2.7 and 2.9, not those of 4.15–4.16 and 5.19". At its open head these are §2.5 "Dyes, hues and tints", §2.7 "Marks and tiles" and §2.9 "Paints and plots", and its own Conventions draw the same line from the other side.

## The question for the author (3.13)

The review asks which statement of PressureLawsAndTaggedPackets gives Off(d, 0) at every desk. None states it as a clause. It follows from the definitions at the open head of that roadmap:
- hear(x, f) = f∘call(x) (InterpolationAtRetainedPlacesPartIII §5.20), so hear(x_b, 0) is constant, and Vanish_d asks proj_(G,U)(g∘f) = 0 on positive cells U (§1.9).
- For a constant c ∈ A_inf, ghost_j(wval c) = val(const ghost_j c) = ghost_j(c)·1, because a symbol is a ℂ_p-algebra map (§§1.3, 1.4).
- So the j-th entry of proj_(F,U)(c) is ghost_j(c)·e_(F, p^j U)(1) (§§1.4, 1.5). This is 0 by the unit law of §1.3, because p^j U is again a positive cell and does not contain 0 (§1.1).

The Check of 3.13 now carries this one-line derivation with that citation. Neither the statement nor the Needs line of 3.13 changed: as the review notes, the statement uses only the inclusion, and the library's `late` takes it that way.

## Checks

Dependency check (gate `--candidate`, final README):

```
candidate: InterpolationAtRetainedPlacesPartIV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 155 roadmaps, 813 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The counts grew from the review's 154 and 807 because the content index changed, not because of this edit.

Section check (gate `--sections`, final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (PR 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (PR 8422 at 9924448); ActivationOfProjectedProductsPartII (PR 8982 at 63c359e); RestrictionSpacesOfStations (PR 9131 at 6d21986); RestrictionSpacesOfStationsPartII (PR 9230 at c369113); GlobalAndLocalRegisters (PR 9167 at e7d3cee); PressureLawsAndTaggedPacketsPartIII (PR 8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (PR 9112 at cd41dea); RestrictionSpacesOfStationsPartV (PR 9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (PR 8425 at aa68aba)
sections: 134 finding(s) against 1137a882c13a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

(The pull-request numbers are printed by the tool; the README carries none.)

All 134 lines are UNRESOLVED with the reason "no roadmap has that name". There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

| Roadmap | Lines | Before this round |
| --- | --- | --- |
| HyperfiniteLengthCategoriesPartII | 11 | 9 |
| HyperfiniteLengthCategoriesPartIII | 36 | 36 |
| InterpolationAtRetainedPlaces | 4 | 4 |
| InterpolationAtRetainedPlacesPartII | 37 | 37 |
| InterpolationAtRetainedPlacesPartIII | 46 | 46 |

- The two new lines are the citations C03 and C04 asked for: HyperfiniteLengthCategoriesPartII §1.1 on the Needs line of 2.5, and §1.2 on that of 2.6.
- The roadmap is in the merge order above this one and has an accepted board design, in which both sections exist.
- These lines clear when that roadmap opens its pull request.
- The other groups are unchanged and stand as the previous report explains: the review's "Not verifiable" section, and the human question on admitting the three Interpolation designs.
- RestrictionSpacesOfStationsPartII is now read at `c369113` (the review saw `8a7fff1`). The check lists no line for it, so every cited id of it still resolves.

No gate failures were listed for this round.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 5.22(b), second clause, repaired | one lamp, μ_s = log 2 (band (1, 2)), x = y = 1 | hypothesis 1 ≤ 0.6931 fails, so nothing is asserted; the old reading asserted unit·1 ≤ unit·0.6931 | the old form was false; the new form is silent there | F01 |
| same | x = log 2, y = 1 | unit·0.6931 ≤ rank ev(s, 1) = unit·min(1, 0.6931) = unit·0.6931 | equality, holds | none |
| same | I empty, Strip x | Σ = 0, so x = 0; unit·res 0 = 0 ≤ rank of a map into the zero object = 0. First clause: p ∈ V(0) = axis(0) = ⊥, so p = 0 | holds | none |
| same | two apart lamps s, t, x = y = μ_s + μ_t | unit·(res μ_s + res μ_t) ≤ rank = unit·min(res x, res μ_s + res μ_t) = unit·(res μ_s + res μ_t), matching (d) | holds with equality | none |
| 5.22 Check "Beyond the critical width" | one lamp μ_s = log 2, x = 1 | rank ev(s, 1) = unit·0.6931 < unit·1 = dim V(1); kernel dimension unit·0.3069; at y = x the second clause would claim unit·1 ≤ unit·0.6931 | the Check now separates both clauses from their hypothesis-free variants | F01 |
| 1.1 Box via Within | single coordinate 1 at w = 0; x + x | Within(0, x_j): 1 ≤ e^0; Within(1, x + x): 2 ≤ e, and Within(0, x + x) fails (2 > 1), as the law max + 1 says | agrees with InterpolationAtRetainedPlacesPartIII §4.17(b) | C01 |
| 4.15 belt via drive | A = 1; A = BC | belt(1, c) = drive(1)c = c; belt(BC, c) = drive(B)(drive(C)c), as drive(AB) = drive(A)∘drive(B) there | consistent with the tint laws of 4.16 (tint(s, 1) = id) | C01 |
| 2.6(f) route, the tiny term | overhead ≤ v(u)^a (moderate at u), u < G, v strictly increasing; n > v(G)^m for every standard m | overhead ≤ v(G)^a; with m = a + k + 1, 2·overhead/n ≤ 2·v(G)^(−k−1) ≤ v(G)^(−k), as v(G) ≥ 2 | tiny at v(G); the step needs §1.2(d), now cited | C03 |
| 2.5(c) route | bar = 2, master = 4 | 12·4 + 4 = 52 ≤ v(R)^j ≤ Q_(3·10^8)^i < Q_(5·10^8) = rolls ≤ 2·widthTape, so 6·4 + 2 = 26 ≤ widthTape. The last strict step is the definition of 1 ≺_g Q in §1.1(a) (Q ≼_g 1 fails) | unchanged values; the citation is now on the Needs line | C04 |
| 3.13 Check, Off(d, 0) | a positive cell U ⊆ {1 < q₁ < 2}, p = 2, j = −1; the point model | p^j U ⊆ {1/2 < q₁ < 1} avoids 0, so e_(F, p^j U)(1) = 0 and the projection of any constant is 0. Control: on M_F (not positive, contains 0) e(1) = 1, so the constant 1 would not vanish | holds; positivity of the cell is what makes it true | answer to the question |
| N01, C02 | none (wording and a contract line) | rowHt over ℚ(i) of A = (1, i) is log 2 ≈ 0.6931, the value of RestrictionSpacesOfStations §1.1, Checks | no statement changed | none |

## For the maintainer

- **Names other roadmaps cite.** No section id of this roadmap changed. InterpolationAtRetainedPlacesPartV's citations (1.3(c), 2.6(d), 3.13, 4.15, 4.15(c), 4.16(c), (d), (g), 4.17(a), (d), 5.19, 5.26, 5.26(1), 5.28(c)) are unaffected; it cites no clause of 5.22.
- **InterpolationAtRetainedPlacesPartIII's names.** This README now follows that design's names Within and drive. If that design's names change again before it is accepted, 1.1, 4.15, the scope list and the §4.17 contract line follow.
- **Ownership against open pull requests.** Nothing new is stated this round, so there was nothing new to own. The open heads and board designs read are named above.
- **The planned addition** `second-isomorphism-theorem-length-category` is unchanged: it is planned in this roadmap as 0.27, with its gap entry and its supplier-contract line.

## Beyond the filed text

- In the 3.13 Check, a one-line derivation of Off(d, 0) from PressureLawsAndTaggedPackets §§1.1, 1.3–1.5 and 1.9.
- Citations added to Needs lines and contracts: HyperfiniteLengthCategoriesPartII §1.1 (2.5) and §1.2 (2.6), and RestrictionSpacesOfStations §1.1 (contracts).

## Doubts about the filed text

None beyond F01, which is corrected.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §1 (boxes and blends) | 1.1 | reworded: Range(w, x_j) of InterpolationAtRetainedPlacesPartIII §17(b) follows that design to its present name, Within(w, x_j) at its §4.17(b), with "the library's Range" kept beside it (C01) |
| §5 (the radix floor) | 2.5 | same; its Needs line gains HyperfiniteLengthCategoriesPartII §1.1, which its route already used (C04) |
| §6 (the width rule) | 2.6 | same statement. The route of (f) names the scale u (RestrictionSpacesOfStations §1.7(c)) and the passage to G (HyperfiniteLengthCategoriesPartII §1.2(d)) where the filed route said "u-moderate" (C03) |
| §13 (benches and late desks) | 3.13 | same; only its Check gains a derivation |
| §15 (colours at a desk) | 4.15 | reworded: play(A) of InterpolationAtRetainedPlacesPartIII §17(c) follows that design to its present name, drive(A) at its §4.17(c), with "the library's play" kept beside it (C01) |
| §22 (joint evaluation) | 5.22 | corrected: F01. Filed: "(b) I hyperfinite: x ≤ Σ_i μ(u_i) and ev(u_i, x)p = 0 for all i give p = 0; and Strip y, x ≤ y give unit·res x ≤ rank Π_i ev(u_i, y)". New: the hypothesis x ≤ Σ_i μ(u_i) governs both clauses of (b), as in the library's `reach_rank` |
| The owned-elsewhere paragraph (unnumbered) | Scope and ownership; contracts | reworded: "Range" and "play" of Part III §17 follow that design to Within and drive (C01) |
