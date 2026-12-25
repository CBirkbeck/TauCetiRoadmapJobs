# FIX-DESIGN-HyperfiniteLengthCategoriesPartVI~2

Repair of the design (`packages/HyperfiniteLengthCategoriesPartVI/design/README.md`, `design/plan.json`, `sources.toml`) after the review REV-DESIGN-HyperfiniteLengthCategoriesPartVI of ab03db2: one finding, four small corrections, three format notes. All are applied. A design has no `Suggested.lean`, so there is no elaboration and no `#check` step in this round.

## F01 (P2) — applied

Every bare family citation on the 14 `*Needs:*` lines (1.1–1.4, 2.7, 3.8–3.10, 4.11–4.16) and in the four Dependencies paragraphs is now signed, with consecutive ids merged. Example for 1.1: `HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; …` became `HyperfiniteLengthCategories §§3.8 and 4.9; HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartV §§2.5, 3.11 and 3.12`. No unsigned citation remains. The section check now reads all 95 citations.

Evidence that the signed ids are right. All five sibling designs are now readable at their board pull-request heads. This includes Parts II and IV, which the review could check only against their filed texts. A scratch script (`ids_exist.py`) checked every id the section check reads against the `###` headings at those heads. Result: Part I 8 ids, Part II 11, Part III 5, Part IV 12, Part V 5, none missing.

The clauses used were also read against the Part II and Part IV designs:
- Part II: §2.6(a), (c) (R_G and √ with (√x)² = max(x, 0)), §2.7(b)–(d), §3.8(a), (e), (f), §3.9(b), (c), §4.11(a), (d), (e), §4.13(e) and §5.14(f).
- Part IV §4.13: the opening, (a), (b) and (d) are T1 and (c) is T2, as 3.9's status says.
- Part V: §4.17(a)–(b) are outlines in its Conventions, so T2 as cited.

None of the five siblings cites this roadmap on a `*Needs:*` line, so there is no cycle.

The residue is outside this package. The 95 UNRESOLVED lines say "no roadmap has that name", because Parts I–V are board designs, not yet on main, in an open roadmap pull request, or in the merge order. When this roadmap enters the order relative to them is the intake's and the maintainers' decision, as the review's human section says.

## C01 (small correction) — applied

Conventions, "Formal statements": "The arena of views (3.9) is stated against the companion files of …" became "The arena of views (3.9) is not statable at the pins: its carriers (length categories, charts and their points, legality, the residue fields, rich families) are defined by HyperfiniteLengthCategories through HyperfiniteLengthCategoriesPartV and by neither pinned library, and the module docstring names it; the same holds for the statements of Layers 1–4."

## C02 (small correction) — applied

Conventions: "their routes are the collection's routes, which use only …" became "their routes are the collection's, except in 0.19, where the triangle inequality and (b) are routed as that section says; all of them use only …". Checked in OAI26lib Curvature.lean: `pair_diff_cs` is the cone algebra, `d_triangle` follows from `d_quad`, and the gap form `d_seg_diag_sq_gap` uses `d_seg_sq` three times plus `d_quad`. That last route is the same as clause (iii), so it needs no exception.

## C03 (small correction) — applied

- 4.13 Checks, opening sentence: added "the instance of OAI26TSF Example 3.8 (p. 45) and Example 7.23 (p. 141), where the plane has length one (so the squared distances there are half of those here)".
- 4.15, first Check: added "As in OAI26TSF Example 7.23 (p. 141), where … d(X, Y)² = 1".
- The same pattern in the Conventions sentence "the Checks are written here": it now says that the three-lines instance is the manuscript's and its values are computed here.
- Both examples were added to the OAI26TSF entry in References and to `sources.toml` (locator; `cited_for` gains 4.13), and the Scope comparisons now list 4.13–4.15.

The locators were verified at OAI26TSF lines 2199–2205 (running head 45) and 6975, 7008–7013 (running head 141).

## C04 (small correction) — applied

The 2.7 Check "(f) in one arena" was replaced by "(f) on two pairs of constants". It uses objects of weight 1 of two arenas, with X = c(1), Y = c(0), Z = c(2) and W = c(0).
- owe(X, Y, t) = max(1 + t, 0) ≤ max(2 + t, 0) = owe(Z, W, t), and owe(Y, X, t) = 0 = owe(W, Z, t) for t ≤ 0.
- The conclusions are max(1 + b, 0) ≤ max(2 + b, 0), the window [−1, 0] (1 ≤ 3), and d = 1 ≤ 2.
- With the pairs exchanged, the hypothesis fails.

The plan's test is now `twoPairsOfConstants`.

## N01 (format note) — applied

Conventions, lines 21 and 31: "the short references §1–§16 of its filed text" became "the family's short references §1–§16", and "The clause §3(b) of the filed text" became "The clause §3(b) of the family's short references".

## N02 (format note) — applied

The Terminology bullet now ends with "an arena here (1.1) is not the arena for costs over a scene of PressureLawsAndTaggedPacketsPartIII §1.2". The citation is §1.2, not the §1.3 the note names: at that roadmap's open head (#8415 in the overlap index), §1.2 *Tests and arenas* defines "an arena for C at v" (Definition (b)), and §1.3 constructs arenas.

## N03 (format note) — applied

`design/plan.json`: the gap `stop-loss-half-line-window` had `neededBy: ["2.7"]` and now has `neededBy: []`. Its `detail` already said that the addition is a comparison only and on no `*Needs:*` line, as the README says.

## Also changed (citation resolution)

The Conventions' map of HyperfiniteLengthCategoriesPartII said "Layer 1 holds §§1–4". Its design at its head numbers §§1, 2 and 4 as 1.1, 1.2 and 1.4, and places the family's §3 in HyperfiniteLengthCategories. The map now reads "Layer 1 holds §§1, 2 and 4". No section of this roadmap cites that part's §3.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.7(f) Check, two pairs | m = 1; (x, y) = (1, 0), (z, w) = (2, 0); t ∈ ℝ, b = 0, window [−1, 0] | owe(c(x), c(y), t) = (max(x + t, y) − y)·m = max(x − y + t, 0); hypotheses max(1 + t, 0) ≤ max(2 + t, 0) and max(t − 1, 0) = 0 = max(t − 2, 0) for t ≤ 0; window 1² − 0 = 1 ≤ 2² − 1² = 3; d = 1 ≤ 2 | holds; exchanged pairs: 2 ≤ 1 fails at t = 0, both in the hypothesis and in d | C04 |
| 2.7(f) Check, weight-1 objects exist | probability view (V, unit dim V, g), dim V > 0, g ≤ G | weight dim V/dim V = 1 (3.9(d)) | exists in every length category with an object of positive dimension | none |
| Conventions: 3.9 and Layers 1–4 not statable | grep of the pins by object (charts, R_g, legality) | only the real CAT(0) declarations named in the Tau Ceti contract | true | C01 |
| Conventions: 0.19 route exceptions | library proofs in Curvature.lean | triangle: README by CAT(0) and t = d(Z, X)/(d(Z, X) + d(Z, Y)), library by `d_quad` with Y = Z; (b): README by addition (ii), library by the cone algebra; gap form: library = clause (iii) route | the exception names exactly the two departures | C02 |
| Three lines, units | manuscript V of length 1, here dim V = 2 | d² there = 1, here 2 (pair scales with mass) | half, as written | C03 |
| Arena in PLTP III §1.2 | its Definition (b) | "arena for C at v", C costs over (S, K), S a scene | the clause is accurate | N02 |
| Signed ids | 41 distinct ids against the five sibling heads | 0 missing | all resolve once the parts are admitted | F01 |
| Part II layer map | Part II Conventions at its head | §§1, 2, 4 ↦ 1.1, 1.2, 1.4; §3 in HyperfiniteLengthCategories | corrected | map only |

## Checks run

Plan validator (worker python, `design.validate_plan` and `design_summary`): `[]`. Summary: `design of HyperfiniteLengthCategoriesPartVI: 5 layers, 20 targets, 41 tests, 2 gaps (2 for suppliers)`.

Dependency check (after the last edit):

```
candidate: HyperfiniteLengthCategoriesPartVI is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
depcheck: 137 roadmaps, 667 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. Parts I–V give no edge in either form, because they are on no list the check reads. This placement is the open question the review hands to the maintainers.

Section check (after the last edit, the same findings as the run straight after the signing):

```
UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartVI/README.md:204: HyperfiniteLengthCategories §3.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartVI/README.md:204: HyperfiniteLengthCategories §4.9: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartVI/README.md:204: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name
… (95 lines of this form: HyperfiniteLengthCategories 16, PartII 30, PartIII 6, PartIV 38, PartV 5)
UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartVI/README.md:596: HyperfiniteLengthCategoriesPartIV §3.9: no roadmap has that name
sections: 95 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every line names one of Parts I–V, and the review predicted exactly these 95. There is no CYCLE, no HELD, no NO-NEEDS and no UNSECTIONED line. There is also no line for the planned CATZeroSpaces section, which is cited by its layer and a description. Each of the 95 ids exists at its sibling's design head (F01), so the lines clear when Parts I–V reach main or open roadmap pull requests. No edit of this package can clear them.

`roadmaps resolve`: the same five leads as before (first mentions of Parts I–V, lines 31–32), and no Lean name found nowhere.

## For the maintainer

- The sibling designs are board pull requests: Part I #45021 (b8bf133), Part II #45038 (5367a1d), Part III #45041 (67ae22b), Part IV #45046 (6bd711b), Part V #45047 (f684b54). None is in ORDER.txt. This roadmap has to follow all five.
- No name that another roadmap cites changed. Section ids are unchanged. The 2.7 Check was renamed in the plan only (`oneArena` → `twoPairsOfConstants`).
- Ownership against open pull requests was checked only for what the changed text names: PressureLawsAndTaggedPacketsPartIII's arena, read at its head.

## Filed text

| Filed section | Where | Carried |
| --- | --- | --- |
| §§1–4 | 1.1–1.4 | same; only the signs of the Parts I–V citations on the *Needs:* lines and in Dependencies changed |
| §7 | 2.7 | same; *Needs:* sign; the design's own Check of (f) replaced (C04) |
| §§8–10 | 3.8–3.10 | same; *Needs:* signs |
| §§11–16 | 4.11–4.16 | same; *Needs:* signs; manuscript locators on the three-lines Checks of 4.13 and 4.15 (C03) |
| Citations of Parts I–V | *Needs:* lines and Dependencies, now `§`/`§§`; prose unchanged | same sections at their L.k ids, now signed |
| Addition to StochasticOrders §4.1 | plan gap `stop-loss-half-line-window` | same; `neededBy` emptied (N03), statement unchanged |

## Beyond the filed text

- The 2.7 Check on two pairs of constants (replacing the design's own one-arena Check).
- The clause in Terminology separating this roadmap's arenas from those of PressureLawsAndTaggedPacketsPartIII §1.2.
- OAI26TSF Example 3.8 (p. 45) and Example 7.23 (p. 141) as locators of the three-lines Checks.

## Doubts about the filed text

None new.
