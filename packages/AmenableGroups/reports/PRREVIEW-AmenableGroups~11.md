# Review of AmenableGroups (pull request #3268 at 8ddfa10)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `8ddfa10`, reading the pull request's title and description against this head: accepted, with no finding. The title and the six bullets of the description agree with Layer 9 and with the seven added statements of `Suggested.lean`. Two small corrections to the description (it does not mention the new `## Provenance` section, and its sentence on consumers is looser than what the consuming roadmap cites) and one format note carried from earlier rounds, none blocking; the provenance paragraph and three unread sources are left to the human reviewers.

## C01 — The description does not say that the README gains a `## Provenance` section naming an external formalization

A reader of the description learns that the text was drafted with an AI assistant, but not that the README now states that the linear forms of §§9.2–9.3 and the solvable case of §9.6 "were formalized in openai/math (Apache-2.0, commit `adc7f124`)" (README, `## Provenance`, lines 1710–1717), nor that three references (Markov 1936, Kakutani 1938, Day 1961) are added. The sentence "The Summary, Conventions (new Convention 9), Scope, supplier contracts and `Suggested.lean` are updated to match" lists the other touched parts and omits these two. A text that would be right: "… supplier contracts, References and `Suggested.lean` are updated to match, and a new Provenance section records the earlier formalization of the linear cases of 9.2, 9.3 and 9.6 in openai/math (Apache-2.0)."

## C02 — "Planned roadmaps on polynomial orbits and cube groups consume 9.2 and 9.6" names one roadmap, whose only *Needs* citation is §9.6

The open roadmap PolynomialOrbitsAndCubeGroups is a single roadmap; its §2.2 has "*Needs:* AmenableGroups §9.6" (its README line 299) and its supplier contract names `exists_regular_smulInvariantMeasure_of_isSolvable`, mentioning §§9.2–9.3 only as where that statement comes from (lines 845–847). A text that would be right: "The roadmap PolynomialOrbitsAndCubeGroups consumes the solvable case of 9.6, which rests on 9.2 and 9.3."

## N01 — Untouched text: §7.6 and §4.3, four notes of the earlier reviews still stand

§7.6: the clause "once those instances exist" neither plans nor excludes the packaged `AddEquiv` and `OrderIso`; the paragraph does not say that it holds for every measure on a measurable space; its *Needs:* line closes the Checks instead of the statement. §4.3: "a section `s` of `φ`" for a `φ` that need not be surjective. None is affected by this change; they are for a separate pull request.

## Previous findings

- (The previous report, of `8ddfa10`, had no finding R01, R02, ….)
- N01 — not repaired (untouched text, outside this change): §7.6 and §4.3 read as before; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Description, 9.2 against README §9.2 and `exists_forall_isFixedPt_of_commute` | elaborated type; `ι` empty; `T x = x/2`, `S x = (x+1)/2` on `[0,1]` | binders: `T2Space E`, `IsCompact K`, `Convex ℝ K`, `K.Nonempty`, no `LocallyConvexSpace`; empty family: any point of `K`; `S(Tx) = x/4 + 1/2 ≠ x/4 + 1/4 = T(Sx)`, fixed points `0`, `1` | description agrees: "nonempty compact convex", "Local convexity is not assumed" |
| Description, 9.4 against §9.4 and `amenable_iff_forall_exists_smul_eq` | elaborated type; trivial group; `K = ∅` | binders: `LocallyConvexSpace ℝ E`, `T2Space E`, `ContinuousSMul G K`, `K.Nonempty`; trivial `G`: amenable, every point of nonempty `K` fixed; `K = ∅` has no fixed point, excluded by "nonempty" | description agrees |
| Description, 9.6 against §9.6 and the two `exists_regular_smulInvariantMeasure_*` | `X = ∅`; one-point `X` | head has `[Nonempty X]`; `X = ∅` carries no probability measure; one point: `δ`, invariant and regular; the description's "compact Hausdorff spaces" omits "nonempty" | summary-level omission, not raised |
| Description, added declarations and headings | diff against the base | 7 theorems added, 0 removed, 0 restated; 10 headings added (`Layer 9`, 9.1–9.6, Examples, Dependencies, Provenance), 0 removed; 8 base layers kept | description lists 9.1–9.6; Provenance unstated (C01) |
| Description, consumers | PolynomialOrbitsAndCubeGroups at its open head | one roadmap; `*Needs:* AmenableGroups §9.6` once; §§9.2–9.3 named as the source of §9.6 | C02 |

The rows for the untouched statements stand as in the previous review, of `8ddfa10`.

- Source locators checked against a text: 0 in this round (no passage of the folder changed; the seeded sample falls in no changed passage); the checks of the previous review stand.
- Library declarations opened at the pin: 0 new; the elaborated types of the 9 declarations of `Suggested.lean` were compared with the description's bullets (2 quoted in the table), and none has lost a section binder.
- Cross-roadmap citations resolved: 1 (PolynomialOrbitsAndCubeGroups at its open head, its lines 36, 299, 778, 845–847, for C02); the README's own citations all resolve.
- Elaboration of `Suggested.lean` at the pins: nine `sorry` warnings and nothing else, as the description's "Checks done" says.
- Automatic checks, run again on this head: all passed. Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against the merge base the head removes no heading, layer, item or declaration; nothing changed outside the folder.

Overlap check: read ClassicalErgodicTheory, AmenableTracesOnCStarAlgebras, BanachSpaceTheory (main), KestenAmenabilityAndSpectralRadius, AlmostPeriodicityAndBohrSets, LocallyCompactAbelianGroups (open), as the previous review did; the folder is unchanged, so its result stands: ClassicalErgodicTheory §7.4 owns the Følner-average construction for countable discrete groups on compact metrizable spaces, AmenableGroups §9.6 the general existence statement; nothing else shared.

Source independence: changed passages only; the folder changed by 0 lines, so 0 passages compared with 0 sources in this round; largest share of the Layer 9 locators BDHV (1 of 4, with one each for Markov, Kakutani and Day), as in the previous review; no layer added, removed or reordered since, so the arrangement was not compared again.

Research link: Layer 9 states the Markov–Kakutani theorem (Markov 1936; Kakutani 1938) and Day's fixed point characterization of amenability (Day 1961; Bekka–de la Harpe–Valette 2008, Theorem G.1.7); the open roadmap PolynomialOrbitsAndCubeGroups consumes §9.6 for invariant measures of solvable actions. Rests on the README, BDHV §G.1 and that roadmap's text.

## Not verifiable

- Day 1961, that it states the theorem for discrete groups (§9.4): no open file at the DOI, as in the previous review.
- Kakutani 1938 and Markov 1936 (§9.2): no open copy, as in the previous review.

## Source issues

- none

## For the human reviewers

- Licence: the `## Provenance` section of the README says §§9.2, 9.3 and the solvable case of §9.6 were formalized in openai/math (Apache-2.0, commit `adc7f124`). That repository was not opened; the Lean statements were not compared with it. The pull request's description does not mention it (C01).
- Not tested: three of the four sources of Layer 9 (Markov 1936, Kakutani 1938, Day 1961) could not be read, so wording was not compared with them; BDHV §G.1 was read in an earlier round.
