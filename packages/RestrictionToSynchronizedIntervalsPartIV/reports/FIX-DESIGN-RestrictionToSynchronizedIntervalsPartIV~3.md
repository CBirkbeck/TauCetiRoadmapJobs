# FIX-DESIGN-RestrictionToSynchronizedIntervalsPartIV~3

Repair of round 2 of the design review (REV-DESIGN-RestrictionToSynchronizedIntervalsPartIV~2). The review has two findings and no small corrections or format notes. Both findings are about `design/plan.json` alone. The README already stated both points correctly and is unchanged. `sources.toml` is unchanged too.

## F01 (P2) — applied

Plan target 3.7, clause (d): "x <~_G x', y <~_G y' give MM(s, x, y, A) <= MM(s, x', y', A), with equality for ~_G" → "for widths x, x', y and y', x <~_G x', y <~_G y' give MM(s, x, y, A) <= MM(s, x', y', A), and x ~_G x', y ~_G y' give equality". New hypotheses entry: "x, y widths for (c) and (e); x, x', y, y' widths for (d)".

Evidence: OAI26lib ER/Rebase/MM.lean, `MM_width_le` and `MM_width` take four `Width` binders (OAI26lib MM.lean extraction lines 75–89). The proof uses `v_mono hx hx'` and `ev_view` at widths. The README's 3.7(d) and filed §7(d) also say "For widths x, x′, y, y′".

## F02 (P2) — applied

Plan target 4.11: "Guards(k, N) = Sel(k, N) x Ports (nonempty factors)" → "Guards(k, N) = Sel(k, N) x Ports; Ports, paddles and Nodes(N) are nonempty, and [k] is nonempty when k > 0".

Evidence: OAI26lib Dense/Rig.lean has `Nonempty` instances only for `Ports`, `paddles` and `Bench.Row n` (OAI26lib Rig.lean extraction lines 28–31). `play` gets an element of `HFin k` from `rig.pos` (extraction lines 93–94). The README's 4.11(a) and filed §11(a) list the same three factors.

## Repairing the pattern

I compared every statement and hypothesis list in the plan with its README section, looking for the same defect: a hypothesis lost when the plan condensed the README. Two more places had it, and both are now fixed:

- **1.1(a).** The plan said "for plain plates with a marquee, mu_s is a width and Pass(mu_s, ports, 1)" with no plus-slot hypothesis. It now says "for plain plates with a marquee and a plus slot s", and the hypotheses entry reads "s a plus slot for the second sentence of (a) and for (c)". OAI26lib Dense/Echo.lean `matinee` and `session` take `hs : z.Extra s` (extraction lines 31–35), and the README's 1.1(a) says "and a plus slot s".
- **3.8(a).** The plan's conclusion "log x =a log y and 1/x =a 1/y" had lost its scale. It now reads "=a_v(g)", as in the README's 3.8(a) and filed §8(a).

The other targets agree with the README in their hypotheses: 1.2, 1.3, 2.4, 2.4(a′), 2.4(c′), 2.5, 2.6, 3.8(a′), 3.9, 3.10, 4.12, 4.13, 4.14, 5.15 and 5.16. The only "nonempty" left in the plan is 2.4(c′), "Γ nonempty", which is a hypothesis, as it should be.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.7(d) with width hypotheses | x = x′, y = y′ widths; x = −ε, x′ = 0 with ε tiny at v(G); all four = H (horizon) | x = x′: ≲_G is reflexive (difference 0), so MM ≤ MM and equality hold trivially. x = −ε: x − x′ = −ε ≺_v(G) 1, so x ≈_G x′, but Width(x) = (0 ≤ x ∧ moderate at d) fails on the sign. H: differences are 0, 0 ≤ H holds, but H is not moderate at d, so it is not a width. | Neither ≈_G nor ≲_G gives the width hypotheses, and the source route (`v_mono`, `ev_view`) uses all four. They are now stated. | F01 |
| 3.7(c), (e) hypothesis entry | x = y = μ_s for a plus slot s (a width by 1.1(a)); t = s | (c): track(1) = id, so both views are equal. (e): resX(s, s) = id, the kernel has dimension 0, and the masks are equal. | Consistent; the entry only makes explicit the widths the clauses already named. | entry added |
| 4.11 nonemptiness | k = 0; k = 1; N = 0; depth = 2, ports = 11, N = 1 | k = 0: [0] = ∅, so \|Sel(0, N)\| = \|Guards(0, N)\| = 0. k = 1: [1] = {0}, and \|Guards(1, 1)\| = 4·24·1·8·121 = 92 928 > 0. N = 0: Axis(0) = [1], \|Nodes(0)\| = 1. ports = ⌈loft²⌉ + 2 ≥ 2. There are 8(depth + 1) ≥ 8 paddles. | Ports, paddles and Nodes(N) are nonempty unconditionally; [k] only when k > 0, which a rig supplies. | F02 |
| 1.1(a), plus slot for the width claim | Plus s with band (1, 2), thickness 1; a slot with band (1, 2) and thickness H | Plus: μ_s = log 2 ≈ 0.693, a width, and μ_s + 1 ≤ ports. Thickness H: μ_s = H·log 2 is not moderate at d, so not a width, and μ_s > ports, so Pass(μ_s, ports, 1) fails. | For an arbitrary slot the claim is false; it holds for plus slots. | plan made explicit |
| 3.8(a), scale of the conclusion | x = 1, y = 1 + ε with ε ≺_v(g) 1 but not ≺_h 1 for a larger scale h (ε = exp(−(log v(g))²), log h ≥ v(g)) | log y − log x ∈ [ε/2, ε] and 1/x − 1/y = ε/(1 + ε): both ≺_v(g) 1, neither ≺_h 1. Read at 2, the conclusion holds but says less. | The conclusion holds at v(g), which is the README's scale; the bare "=a" was ambiguous. | plan made explicit |

No Check or worked example uses the changed plan wording differently. The README's 4.11 Check "Counting the menu" (278 784 at k = 3) and 3.7's Checks are unchanged and still agree with the repaired plan.

## Checks

The dependency check against this branch's merge order:

```text
candidate: RestrictionToSynchronizedIntervalsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 961 edges, 0 problem(s)
```

I ran it again against a scratch copy of the board's main-branch merge order, which lists RestrictionToSynchronizedIntervals at line 637 and its Part III at line 650:

```text
candidate: RestrictionToSynchronizedIntervalsPartIV is not in the merge order yet; checked as if placed after RestrictionToSynchronizedIntervalsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 964 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

The section check gave 73 findings, all `UNRESOLVED: … no roadmap has that name`. No CYCLE, HELD, NO-NEEDS or UNSECTIONED lines.

| Cited roadmap | UNRESOLVED lines |
| --- | --- |
| HyperfiniteLengthCategories | 10 |
| HyperfiniteLengthCategoriesPartII | 15 |
| HyperfiniteLengthCategoriesPartIII | 16 |
| HyperfiniteLengthCategoriesPartV | 1 |
| VerticalFluxReduction | 1 |
| RestrictionToSynchronizedIntervals | 1 |
| RestrictionToSynchronizedIntervalsPartIII | 29 |

The checker's summary line: "sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da)". The final line: "sections: 73 finding(s) …".

This round did not change the README, so these are the same 73 lines the review recorded and set aside as false positives. Every cited roadmap in the table is an accepted board design: each has a folder under `packages/`, and none is on the content repository's main branch or in an open roadmap pull request, which are the only places the resolver looks. The HyperfiniteLengthCategories family and VerticalFluxReduction are in this branch's merge order (lines 527–532 and 627). RestrictionToSynchronizedIntervals and its Part III are in the board's main-branch order (lines 637 and 650).

There is no `Suggested.lean` at the design stage, so no Lean was elaborated and no `#check` probe was needed. The edited `plan.json` parses as JSON, and the worker's plan validator returns `[]`.

## Notes for the maintainer

- Only `design/plan.json` changed: targets 1.1, 3.7, 3.8 and 4.11. No target id, name, prerequisite, supplier or consumer changed, and `gaps` is still empty. Nothing other roadmaps cite was renamed.
- This round added no new statement or supplier, so ownership against open pull requests did not need checking again.
- The review's `## For the human reviewers` item (the licence of OAI26lib) lists no finding, and nothing was changed for it.

## Beyond the filed text

Nothing added. Every plan change brings the plan's condensed wording into line with the README and with the filed text.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §1 (a) | 1.1(a), README and plan | reworded (plan now carries the plus-slot hypothesis of the second sentence, as filed and in the README) |
| §7 (d) | 3.7(d), README and plan | reworded (plan now carries "for widths x, x′, y, y′", as filed) |
| §8 (a) | 3.8(a), README and plan | reworded (plan now names the scale of the conclusion, v(g), as the README writes the filed =ₐ_g) |
| §11 (a) | 4.11(a), README and plan | reworded (plan now lists the three nonempty factors as filed, Ports, paddles and Nodes(N), and says [k] is nonempty only when k > 0, the fact the filed §12 route takes from the rig) |
