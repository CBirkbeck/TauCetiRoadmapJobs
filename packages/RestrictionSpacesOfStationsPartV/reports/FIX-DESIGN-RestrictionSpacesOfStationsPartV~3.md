# FIX-DESIGN-RestrictionSpacesOfStationsPartV~3

This round repairs the design after the review REV-DESIGN-RestrictionSpacesOfStationsPartV~2. The review has one finding (F01, P2), one small correction (C01) and two format notes (N01, N02), plus a question for the author. Two files were edited: `packages/RestrictionSpacesOfStationsPartV/design/README.md` and `packages/RestrictionSpacesOfStationsPartV/design/plan.json`. `sources.toml` is unchanged, and no name or id changed.

## F01 (P2) — applied

The review is right. From pt(z_α − 1) ≤ α ≤ β ≤ pt(z_β + 1) we get only z_β ≥ z_α − 2, with equality exactly when α = β is a mesh point. At δ = (log 2)/10 and α = β = pt(3), z_α = 4 and z_β = 2, so neither case of the old route applied.

Changes to the route of 0.23:
- "so z_β ≥ z_α − 1" → "so z_β ≥ z_α − 2, with equality exactly when α = β is a mesh point";
- the case "If z_β = z_α − 1 …" → "If z_β < z_α, the sum is empty, and pt(z_α − 1) ≤ α ≤ β ≤ pt(z_β + 1) ≤ pt(z_α) gives 0 ≤ f(β) − f(α) ≤ f(pt(z_α)) − f(pt(z_α − 1)) ≤ e, the increment at z = z_α − 1 being nonnegative, so that e ≥ 0 and e ≤ 2e".

The statement was already true and is unchanged.

I added the degenerate instance as a Check of 0.23, "Both ends at one mesh point" (α = β = 2^(3/10): z_α = 4, z_β = 2; α = β = 1.3: z_α = 4, z_β = 3), and a matching test in the plan.

Pattern: no other route uses extreme mesh indices (searched for z_α, z_β, "least z", "greatest z"). The route of 1.3(b) uses 0.23 only for a band, where α < β. The route of 1.3(c) argues with laps, and its inequality "j < lap would give p^lap·a_i > p·I.a ≥ I.b" is correct.

## C01 (small correction) — applied

Confirmed. The route of 4.19(f) opens "With 'small' as in the route of 3.14(f)". A small number is < bar in absolute value by 1 ≺_v(buoy) bar, which is 3.13(b). The filed needs of §19 ("§§1, 5, 8–14, 17, 18") include §13.

3.13 is now in three places: the `*Needs:*` line of 4.19 (after 3.12), the sentence for 4.19 in the Layer 4 Dependencies paragraph, and the `prerequisites` of 4.19 in plan.json (`target:3.13`).

Pattern: a scan compared the own ids used in each section's statement and route (outside Checks and Locators) with its `*Needs:*` line, and found no other omission. It flags two false positives:
- 1.1 "enters in 1.2" is a forward pointer;
- 4.17 "2.7(c) and the powers of 2.7(a) there" refers to RestrictionSpacesOfStationsPartIV §2.7.

## N01 (format note) — disputed

Restoring `§` on the citations of the six family suppliers would put 103 defects into the section check now. Those suppliers are RestrictionSpacesOfStations, its Parts II–IV, HyperfiniteLengthCategories and its Part II.

Evidence from this round:
- None of the six is on content main (dfb5fd6). None is in the open-pull-request list of this job, which has only PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII.
- I signed the current README on a scratch copy: 206 replacements, on the 22 `*Needs:*` lines and in the four Dependencies paragraphs.
- On that copy, `gate --sections` gives `sections: 103 finding(s)`, each `UNRESOLVED: … no roadmap has that name`: 37 RestrictionSpacesOfStationsPartIV, 22 Part II, 19 HyperfiniteLengthCategoriesPartII, 14 HyperfiniteLengthCategories, 6 RestrictionSpacesOfStations, 5 Part III.
- The README as it stands gives 0 findings (below).

The brief counts every UNRESOLVED line as a defect of the README. As the review itself found, the bare form is read to the same edges. In this round, `depgraph.supplier_edges` keeps all eight supplier roadmaps, and `sign_problems` returns `[]`.

The note says the Conventions sentence "would go with it once the suppliers are in the roadmap repository". That is the condition under which the signs go back, and it does not hold yet.

## N02 (format note) — applied differently

The review is right that area = [k:ℚ]·#L·n² belongs to a station, and that a station's field is totally complex, never ℚ. It proposed a clause saying the computation is at an atlas. I removed the restriction to ℚ instead, because the factor [k:ℚ] cancels. The Checks now hold at every station:
- **1.6, "Linking is needed in (a)":** "At a chip with K = ℚ … (index q)" → "At a chip c = (v, i) … (1/a_i − 1/b_i)·μ_c/area (index q_c^[k:ℚ], so length [k:ℚ]·μ_c, RestrictionSpacesOfStationsPartIV §2.9(b), and the factor [k:ℚ] cancels)".
- **2.7, "The volume clause on a computed pair":** "with K = ℚ", index q_c, step μ_c → general k, index q_c^[k:ℚ], step [k:ℚ]·μ_c (RestrictionSpacesOfStationsPartIV §4.16(d)). The terms are (1/a_i − 1/b_i)·[k:ℚ]·μ_c/([k:ℚ]·area) = (1/a_i − 1/b_i)·μ_c/area. In the control, [O : C(e, 1)] = q_c^(e·[k:ℚ]); the crate index is renamed e so that it does not clash with the field k.
- **Pattern, 3.12, "The sign of Δ":** "For k = ℚ … μ_c·#L/(b_i·#L·n²)" → gap [k:ℚ]·μ_c, and Δ = [k:ℚ]·μ_c·#L/(b_i·[k:ℚ]·#L·n²) = height_c(1)·runs(1). A clause about the atlas would not fit here, since this value uses area = [k:ℚ]·#L·n².

Two related edits follow from this. The Layer 2 Examples line "at one chip over ℚ" became "at one chip". The plan tests "volume of U" and "sign of Δ" now say the same as their Checks.

Other places that use ℚ need no change:
- The Check of 1.2 and the Conventions witness use K = ℚ at an atlas or a prism, where any Galois K is allowed, and they divide by no area.
- The Checks of 3.11 use ℚ(i) and ℚ(√−3), which are totally complex.

## The review's question (0.22 and RestrictionSpacesOfStationsPartIV §1.1)

Answered with one clause in the route of 1.6(a)–(c), (e): "At each chip the terms of (a)–(c) are the laws of lengths of RestrictionSpacesOfStationsPartIV §1.1(a) and (c), of which 0.22 is the weighted sum."

I checked this against RestrictionSpacesOfStationsPartIV at its board package head (caed0c89d). There, §1.1(a) has the meet and join laws of relative indices and the monotonicity with non-vanishing. §1.1(c) has len ≥ 0, additivity along X ≤ Y ≤ Z with ind(X, Z) ≠ 0, and len(V, V′) ≤ len(X, Y). The `*Needs:*` line of 1.6 already lists RestrictionSpacesOfStationsPartIV 1.1.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.23, route, index bound | δ = (log 2)/10; (α, β) = (pt 3, pt 3), (1.3, 1.3), (1.05, 1.9), (pt 3, pt 5), (pt 3, pt 4) | (z_α, z_β) = (4, 2), (4, 3), (1, 9), (4, 4), (4, 3) | z_β ≥ z_α − 2 holds each time; equality only at α = β = pt(3) | F01 |
| 0.23, route, empty case | the same five bands, f = log | S = ∅ in four of them, with differences 0, 0, 2δ = 0.138629, δ = 0.069315; S = {1, …, 8} in the third, difference 0.038546 | all in [0, 2δ = 0.138629]; at (pt 3, pt 5), the case z_β = z_α, the bound 2δ is attained | F01 |
| 0.23, route, e ≥ 0 | f nondecreasing, z = z_α − 1 | pt(z_α) > α, so the hypothesis gives e ≥ f(pt(z_α)) − f(pt(z_α − 1)) ≥ 0 | e ≤ 2e is justified | F01 |
| 0.23, new Check | 2^(3/10), 2^(2/5) | 1.231144, 1.319508; 1.3 lies strictly between | true | F01 |
| 4.19, Needs | route of 4.19(f) | "small": moderate at buoy, < bar by 1 ≺_v(buoy) bar (3.13(b)) | 3.13 used, now listed | C01 |
| 1.6, Check | [k:ℚ] = 1 and 2 (ℚ(i)); p = 2, N = 10, cell 1 | index q_c, q_c²; length μ_c, 2μ_c; 1/a_1 − 1/b_1 = 0.933033 − 0.870551 = 0.062482; term 0.062482·μ_c/area both times | true; leaving out [k:ℚ] in the index would give 0.062482·μ_c/(2·area) at ℚ(i) | N02 |
| 2.7, Check | [k:ℚ] = 2 | [lat : U·lat] = q_c² = [U·lat : U²·lat]; both terms (1/a_i − 1/b_i)·2μ_c/(2·area); control [O : C(e, 1)] = q_c^(2e) → ∞, both terms 0 | true | N02 |
| 3.12, Check | [k:ℚ] = 1, 2; m = 1 | gap [k:ℚ]·μ_c; Δ = μ_c/(b_i·n²); height_c(1)·runs(1) = (μ_c/(b_i·n))·(1/n) = μ_c/(b_i·n²) | equal; agrees with 3.12(a) at d = 1 and panes 1 | N02 |
| 1.6, route clause | RestrictionSpacesOfStationsPartIV §1.1(a), (c) at the package head | additivity with ind(X, Z) ≠ 0; meet and join laws; monotonicity with non-vanishing index | matches 1.6(a)–(c) termwise | question |

## Checks

Dependency check, after the edits:

    candidate: RestrictionSpacesOfStationsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
    depcheck: 138 roadmaps, 679 edges, 0 problem(s)

There is no UPWARD or CYCLE line.

Section check, after the edits:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against dfb5fd60829e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The worker's own checks, run with its interpreter:
- `validate_plan` returns `[]`;
- `design_summary` gives "5 layers, 22 targets, 47 tests, 0 gaps";
- the process-residue, TeX, LaTeX and private-path scans of the README are all empty;
- `depgraph.sign_problems` returns `[]`;
- `depgraph.supplier_edges` keeps all eight supplier roadmaps.

A design has no `Suggested.lean`, so nothing was elaborated. No gate failure was listed for this round.

## For the maintainer

- No name and no id of this roadmap changed, so its consumers (RestrictionSpacesOfStationsPartVI, InterpolationAtRetainedPlaces) are unaffected.
- RestrictionSpacesOfStationsPartIV now has a package on the board (branch `chris-x63/PKG-RestrictionSpacesOfStationsPartIV`, caed0c89d), but no content pull request yet. The ids this round cites there (§§1.1(a), (c), 2.9(b), 4.16(d)) exist with the content used.
- The six family suppliers stay unsigned on the `*Needs:*` lines and in the Dependencies paragraphs until each is on content main or in an open roadmap pull request (N01).
- Ownership against open pull requests: no new construction was introduced, so nothing new needed checking.
- To find the supplier's design history, I ran one `git fetch` of the board's `fork` remote. It only updated remote-tracking refs.
- No passage of the review was suspicious.

## Beyond the filed text

- The 0.23 Check "Both ends at one mesh point", with its plan test. 0.23 is itself beyond the filed text.
- The Checks of 1.6, 2.7 and 3.12 restated for a general station field. These Checks were added by the design.
- The clause in the route of 1.6 that names RestrictionSpacesOfStationsPartIV §1.1(a) and (c) as the termwise laws.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §6 | 1.6 | same statement. One clause was added to its route, naming the termwise laws of RestrictionSpacesOfStationsPartIV §1.1, which the filed route already uses ("Part IV §1"). The Check changed is beyond the filed text. |
| §19 | 4.19 | same statement. 3.13 was added to its `*Needs:*` line, as the filed needs "§§1, 5, 8–14, 17, 18" include §13. |

No other filed section was touched. 0.23, where F01 lay, is beyond the filed text.

## Doubts about the filed text

None.
