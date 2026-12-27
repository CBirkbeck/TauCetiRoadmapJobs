# Review of InterpolationAtRetainedPlaces (pull request #9373 at 88480e4)
**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the four lines changed since `0befce8`, together with the pull request's title and description. Both small corrections of the previous review are repaired: the two rewritten bullets of the Downstream consumers list agree with the READMEs of InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartV at their heads, and the description now names the four suppliers that are neither on main nor pull requests; no sentence of the title or description is contradicted by this head. There is no finding and no small correction; one format note is carried, not blocking. The human reviewers are left the same three questions (two on the merge order, one on a licence).

## N01 — The opening overview runs to about 940 words, against the guide's 500 or so for a long roadmap

Unchanged since the previous review. The four headline statements with all their hypotheses make most of the length; if a shorter opening is wanted, they could stand under a `## How to read the build` heading directly after the overview, or the overview could keep each in one clause.

## Previous findings

The previous review, of `0befce8`, had no finding (no R01); its two small corrections and its format note are accounted for here.

- C01 — repaired: the description now reads "Four suppliers are neither on main nor yet pull requests, so the merge order below does not list them: HyperfiniteLengthCategories and its Parts II and III, … and SimultaneousArithmeticRealization, … this pull request merges after them."
- C02 — repaired: the Part II bullet (line 781) now names 1.3(a), 2.10(b)–(c) and 3.14; the Part V bullet (line 784) now names "hearing, coefficient modules and blends (5.16, 5.16(a)–(b))". Each added clause was checked against the consumer's head (table below). The repair introduced no new problem.
- N01 — not repaired: the overview is unchanged; carried above as a format note.

## Verified sound

The diff changes no statement; the rows are for the statements the two changed bullets cite, each recomputed and set beside the consumer's use.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.3(a), cancellation of a nonzero multiplier in a tag | c = 0; Part II's use with d a common denominator | c = 0: a ↦ 0 is always tagged, so the equivalence would fail; (a) asks c ≠ 0, and Part II's common denominator has d ≠ 0 in O_K | true; use covered | none |
| 2.10(b)–(c), masked cap and coat | n = 2, u = v = o = 1, b = 1, band (1, 2), t = 1 | max(0, 1 − 2·log 2) = 0; mcap = 3 + 0 + 1 + 100·log 12 = 252.490665; Part II's guest ceiling (ii)–(iii) with one input names these two clauses | true; use covered | none |
| 3.14, Denom and twists | ℚ, one lane, A = (1/2), d = 2 and d = 1 | d = 2: twist = 2·p₂ − p₁, Part II's form(x, y) = 2y − x; d = 1: Denom fails here, not a common denominator there | agree | none |
| 5.16(a), dual and hearing | X = R^N, the full panel | dual(R^N) = 𝔡^N = floor_D(N) (test on unit vectors); Part V hears "the pane dual of the full panel, the pane floor" | agree | none |
| 5.16(b), blends | A = 1 | blend(c, y) = κ(1)·blend(c, x) = blend(c, x); Part V's val_D is the blend by a c in coef(scanTime, w), the c : α → R of 5.16 | agree | none |

The rows for every other statement stand as in the previous review, of `0befce8`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers | InterpolationAtRetainedPlacesPartII (consumer, no Needs edge) | yes, open head a2333eb | yes | its 4.20 route cites §1.3(a) ("a tag of d·y cancels d"); its 4.26 and Boundaries cite §2.10(b)–(c); its definition of form(A, d, σ) cites §3.14 for the twist and Denom |
| Downstream consumers | InterpolationAtRetainedPlacesPartV (consumer, no Needs edge) | yes, open head 71a381e | yes | cites §5.16 (pane floor, pane dual, coef) in six Needs lines, §5.16(a) three times, §5.16(b) twice, §5.16(d) twice, §5.17(d) once |

The changed section has no `*Needs:*` line and adds no supplier citation; the two rows are the consumer roadmaps the changed bullets name.

- Changed passages: 2 bullets (4 lines) of `## Downstream consumers`; 6 added clause references (1.3(a), 2.10(b)–(c), 3.14, 5.16, 5.16(a)–(b)) each opened in this README and found in the consumer's README at its head.
- Pull request text: title and description read sentence by sentence against the head (five parts; six hypotheses under PrismAPI and WAPI; the three results and the chain through Parts II–V; VerticalFluxReductionPartII and PartIII as consumers of 6.20–6.21; `exists_integral_multiples` in 3.14; the four suppliers without pull requests; the folder's three files; nothing outside the folder). None contradicted; the opening block names the end goal and the chain as the README's Summary does.
- Automatic checks: every check passed at this head. Dependency check, rerun: `depcheck: 166 roadmaps, 946 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Section check, rerun: `sections: 0 finding(s) against 83b55e7459fb`. Nothing changes outside the folder; `metadata.toml` has `topic = "math.NT"` and `core = true`; no unit of the folder changes fingerprint.
- Elaboration: `lake env lean` on `Suggested.lean` gives two warnings "declaration uses `sorry`" (lines 57 and 70) and nothing else; the file is unchanged since `0befce8`.
- The seeded sample: none of the fifteen sampled sections has a changed line; their locators stand as checked in the previous review.
- Supplier status, rechecked: HyperfiniteLengthCategories, its Parts II and III and SimultaneousArithmeticRealization are still neither on main nor among the open roadmap pull requests.
- Filed text: one paragraph compared (the changed consumer bullets, which the filed text does not state); departures: none.

Overlap check: read InterpolationAtRetainedPlacesPartII, InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlacesPartV and RestrictionSpacesOfStationsPartV (the open list; the lists on main and by results are empty); nothing shared: Parts II–V leave marks, hues, loads, boxes, the ceiling, caps, chunks, paints, Masked, Discount and broad scripts to this roadmap, and RestrictionSpacesOfStationsPartV owns the meshes, panes and scanners that 5.16 and 5.22 cite. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 2 passages (the two rewritten consumer bullets) compared with 0 sources, since they cite none and describe other roadmaps' use in this roadmap's own words; none shared. Largest share OAI26lib, 22 of 37 locator sites, as in the previous review; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: the ceiling, spin, dial and discount are steps of the formal proof of Theorem 15.1, interpolation at all retained places, of OpenAI (2026), Finiteness of Tate–Shafarevich groups, with its Theorem 8.19; that collection's proofs on zeros of elliptic L-functions, ranks and Ш apply it. Rests on the README's Summary and OAI26TSF pp. 172–176 and 399, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the ceiling, spin, dial and discount are Frost/Ceiling, Frost/Spin, Frost/Dial and Rectangle/Mail/Price of the OpenAI collection at 25d68c0, which I opened. Field: number theory. No cited author matches CBirkbeck. The lowest rung (2.7, 2.11) is stated against Mathlib.

## Not verifiable

- SimultaneousArithmeticRealization §§2.7, 2.8, 3.12, 3.13 and 3.15 (6.20(b)–(d)): that roadmap is not on main and has no pull request, so the cited ids could not be checked, as in the previous review.
- HyperfiniteLengthCategories and its Parts II and III: not on main and without pull requests; the cited sections were not reread in this round.
- The sentence of the description on the number of review and red-team rounds before the port describes the history of the work, not the change, and was not checked against the head.

## Source issues

- none

## For the human reviewers

- Merge order: 6.20(b)–(d) and the Boundaries rest on SimultaneousArithmeticRealization §§2.7–4.17. That roadmap is not on main, has no pull request and no line in the merge order. The description now says so.
- Merge order: 4.15 and 6.21 rest on HyperfiniteLengthCategories and its Parts II and III, which have no pull request. Their Needs lines carry no section ids (Conventions, line 32), so no check or dependency label holds this merge back.
- Licence: `side`, `log_card_le_mul_log_side`, `chunk` and `eq_of_chunk_eq_of_modEq` agree in body and statement with openai/math lean/OAI/NumberTheory/RankCircuits/Rectangle/Tin.lean (side, log_card) and Frost/Granule.lean (chunk, chunk_sep). The filed text reports Apache-2.0 with the copyright line unfilled.
