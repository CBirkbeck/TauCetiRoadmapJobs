# FIX-DESIGN-RestrictionSpacesOfStationsPartVI~2

Repair of the design after REV-DESIGN-RestrictionSpacesOfStationsPartVI (review of b9be6bb). Files changed: `packages/RestrictionSpacesOfStationsPartVI/design/README.md` and `packages/RestrictionSpacesOfStationsPartVI/design/plan.json`; `sources.toml` unchanged (no new source).

## F01 (P2) — not actionable in this package: the repair is a merge-order decision (accepting the designs of the eight family suppliers and placing them before this roadmap), which the review itself assigns to a human; no edit of this package can make the suppliers readable or ordered

The facts of the finding are true and are not disputed. What this package can and cannot do:

- **Signs cannot be restored.** A test copy with the section sign put back on every family citation of the Needs lines and Dependencies paragraphs (489 bare citations) gives, under the section check, `sections: 244 finding(s)`, all `UNRESOLVED: … no roadmap has that name` (RestrictionSpacesOfStationsPartV 100, PartII 65, RestrictionSpacesOfStations 25, HyperfiniteLengthCategoriesPartIII 27, PartII 15, HyperfiniteLengthCategories 7, RestrictionSpacesOfStationsPartIII 3, PartIV 2). None of the eight is on the content repository's main branch or in an open roadmap pull request (`open-pull-requests.md` has none of these names), so the signed form is refused whatever ids are written.
- **The dependency check cannot see them in either form.** Local merge order: bare and signed both give `checked as if placed after PressureLawsAndTaggedPacketsPartIII`, `678 edges, 0 problem(s)`. With the board's current main merge order, which now lists RestrictionSpacesOfStationsPartIII (its design was accepted), bare and signed both give `placed after RestrictionSpacesOfStationsPartIII`, `679 edges`: the bare form already orders this roadmap after the one family supplier the order holds. The other seven have no accepted design (RestrictionSpacesOfStations and HyperfiniteLengthCategories I–III have designs on branches; Parts II, IV and V of RestrictionSpacesOfStations have filed texts and triages only).
- **The bare ids are not read as this roadmap's own.** Clone edge test (content at main, this README added, the repository's own goal reader): the README as written and a copy with every family id deleted give the same 148 internal edges, line for line, so no `RestrictionSpacesOfStationsPartV 1.2`-type citation becomes an edge to this roadmap's 1.2. Adding the five family designs that exist (RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIII, HyperfiniteLengthCategories I–III) gives 225 edges in both the bare and the signed form, identical, with 77 edges to those five; the risk the brief describes concerns a second id after one opener, and every family citation here repeats the name before its id.
- **The ids of the Conventions table.** In that test every one of the 77 citations of the five designs resolves to a section of that number and subject (e.g. RestrictionSpacesOfStations §2.8 rolls, §2.9 free bars; RestrictionSpacesOfStationsPartIII §1.3 section maps, §1.5 evaluation at the critical width; HyperfiniteLengthCategoriesPartIII §§2.4–2.8, 3.9, 3.12–3.14). The 167 citations of Parts II, IV and V use the scheme their triages recommend and the accepted RestrictionSpacesOfStationsPartIII follows (minor id = the family's number). They cannot be checked against a text until those designs exist.

What settles it: the designs of the eight suppliers accepted and placed in the merge order before this roadmap; then the signs go back on the Needs and Dependencies citations and the Conventions sentence on the bare form is deleted. This is the human decision the review lists under "For the human reviewers". No README change was made for F01.

## F02 (P2) — applied

4.20(c) old: "For valid a, drain(s, p, q, a) is a plot with pen winch(q)⁻¹, onto, with kernel rollIm(basket(s, p, q, a), B)." New: for every mode a, the pour is a plot with pen winch(q)⁻¹ over [baseboard(s), winch(q)·bowtop(s, stow a)] → [stern(s, stow a), bowtop(s, stow a)], onto, kernel rollIm(basket, B); for valid a the intervals at a. Route (c) now goes through safety at the light mode stow a. plan.json 4.20 is updated to match.

Evidence: OAI26lib at 25d68c0, Rect/Vessel/Basket.lean: `plot_drain_any (a)`, `drain_surj (a)`, `drain_ker (a)` and `model_basket_any (a)` take any mode; Rect/Vessel/Hoist.lean `stirs` gives safety at every light mode; Rect/Install/Trays.lean (`trays`) fills `pour_surj` and `pour_ker` with `drain_surj` and `drain_ker`. RestrictionSpacesOfStationsPartII's filed §12 says "Clauses (3)–(6) hold for every m", and this roadmap's filed §20(c) has no restriction on the mode.

Pattern: the other "for valid a" restrictions in Layers 4–5 (4.17(b), (c), 4.20(a), (b) second claim, (d), 5.24(b)–(d)) are those of the filed text and of the pages that use them (the hot page is for valid modes); the first claim of 4.20(b) and 4.17(a), 5.24(a) already cover every mode. The table of 5.26 ((3)–(6) from 4.20(b), (c)) needs no change.

## F03 (P2) — applied

The Check "The pour loses one bar" of 4.20, old: "for a = canon this is 3B/2·unit·res μ_s − B/2·unit·res μ_s". New: at a = unwind(p, q, canon) the tray is rollIm(obj hull₂(s, p), B/2) and its roll image at time B is rollIm(obj hull₂(s, p), 3B/2) (rolls compose additively, RestrictionSpacesOfStations §2.8); (2B − B/2)·m − (2B − 3B/2)·m = B·m, m = unit·res μ_s, for p = ϖ and p ≠ ϖ. A clause records that at canon and p = ϖ both terms move by c(p)·unit. plan.json test `pour_loses_a_bar` updated.

Recomputed: the Check "The tray at the unwound mode" (unchanged) agrees: its dimension 3B/2·unit·res μ_s is the first term here. 4.20(b) at canon, p = ϖ gives dim tray/unit = 3B/2·res μ_s − c(p) (dep(s, p, canon) = 0), which the old Check contradicted when res(fare(ϖ, q)·ν_s) ≠ 0 (the library's `basket_dim` carries that term).

## Small corrections and format notes

All applied; none disputed.

- C01: 3.14 Locators now list stageFilm and stageY under Rect/Deck/Sheet.lean (declared there as `def stageFilm` and `def stageY`, beside `stage₂`); Spool.lean keeps only its lemmas.
- C02: the Summary's lead sentence of the headline list now says the last three are stated on a boat with Fair⁰(z), the fairness hypothesis without the plus page, and so hold on every fair boat.
- C03: 5.28 now opens "Let z satisfy Fair⁰(z). In (a), let p be in the menu, s be live, Seat q, …"; (b) reads "Let s be a plus slot, not assumed live, p in the menu, …" (OAI26lib Rect/Mail/Light.lean `aux` assumes only a plus slot and p in the menu). plan.json 5.28 hypotheses split by clause.
- N01: "the filed hypothesis" (Conventions, 1.2(a)) and "the filed forms" (Layer 5 opening) replaced by "the hypothesis of the collection's declarations", "(which Fair(z) gives, by (d))" and "the forms with the plus page".
- N02: "Words with other meanings" now also names the hues of PressureLawsAndTaggedPacketsPartX, the dye theorem of SimultaneousArithmeticRealizationPartIII, the stencils, stages and tints of ActivationOfProjectedProductsPartIV and the rolling theaters of SimultaneousArithmeticRealizationPartII (checked with `roadmaps show`: PartIV §§1.1, 2.4, 3.9; PartX Conventions; SimultaneousArithmeticRealizationPartIII Summary and §2.11; SimultaneousArithmeticRealizationPartII Layer 2, "Rolling theaters"). Written without section signs, as the other names of that bullet, so that no supplier edge arises.

## Checks

Dependency check (as given in the brief):

```
candidate: RestrictionSpacesOfStationsPartVI is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 138 roadmaps, 678 edges, 0 problem(s)
```

No UPWARD or CYCLE line. With the board's current main merge order: `checked as if placed after RestrictionSpacesOfStationsPartIII`, `679 edges, 0 problem(s)`.

Section check (as given in the brief):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (at 2c122f3)
sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Test copy with the family citations signed (F01 evidence only, not submitted): `sections: 244 finding(s)`, all UNRESOLVED "no roadmap has that name".

No gate failures were listed for this round. A design has no `Suggested.lean`; nothing was elaborated.

## Adversarial pass (changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.20(c), valid a | stow a = a | intervals [baseboard, winch·bowtop(s, a)] → [stern(s, a), bowtop(s, a)], as `plot_drain` | reduces to the old clause | none |
| 4.20(c), a not valid | stow a light; winch safe at stow a (`stirs`) | Φ holds: baseboard ≤ winch·stern(stow a) ≤ winch·bowtop(stow a) ≤ plain(s); winch⁻¹ sends baseboard into stern(stow a) and winch·bowtop(stow a) onto bowtop(stow a) | plot, onto, kernel as for valid modes | clause widened (F02) |
| 4.20(c), kernel | roll image of the tray stage at time B against the kernel of the plot | U^(4)·winch·bowtop(stow a) = winch·stern(stow a) ≥ baseboard, so rollIm marks winch·stern(stow a); the kernel marks (winch⁻¹)^*(stern(stow a)) = winch·stern(stow a) | equal by 2.7(a) | none |
| 4.20(c), q = 0 | winch(0) = 1, rewind = id, c(p) = res(0·ν_s) = 0 | pen 1 from [baseboard, bowtop(stow a)] to [stern, bowtop](stow a); at canon: tray 3B/2·m, kernel B/2·m, hull B·m | consistent with 5.24(a) | none |
| 4.20(c), p ≠ ϖ | winch acts trivially on berths at p (`jib_off_berth`) | tray = tile(hull₂, bowtop(s, stow a)); c(p) = 0 | consistent | none |
| 4.20 Check, pour | a = unwind(p, q, canon), p ≠ ϖ and p = ϖ; free bar of length 2B, mass m | (2B − B/2)·m − (2B − 3B/2)·m = 3B/2·m − B/2·m = B·m = dim hull (5.24(a)) | holds in both cases | Check moved to the unwound mode (F03) |
| 4.20 Check, wrong variant | a = canon, p = ϖ, r = res(fare(ϖ, q)·ν_s) ≠ 0 | 4.20(b): dim tray = (3B/2·res μ_s − r)·unit ≠ 3B/2·unit·res μ_s; kernel = tray − hull = (B/2·res μ_s − r)·unit | old values false, difference still B·m | recorded in the Check |
| 5.28(b) | s a plus slot that is not live; s live and plus | `aux` hypotheses: plus slot, p in the menu, x = s.t·log p, 0 ≤ y ≤ x, 0 ≤ h ≤ bar, res(y + h·s.b) < res x; no Seat q, no modes | (b) covers both; (a) keeps s live | standing hypotheses scoped to (a) (C03) |
| Summary, Drawing / Dimension / Free hulls | against 2.11(a), 2.6(b), (c), 5.24(a) | each opens "Let z satisfy Fair⁰(z)"; Fair(z) gives Fair⁰(z) (1.2(d)) | Summary now carries the hypothesis | C02 |

## Notes for the maintainer

- F01 is the order question the review lists for the human reviewers. RestrictionSpacesOfStationsPartIII is now in the board's merge order; the other seven family suppliers are not. When they are accepted and readable, the Needs and Dependencies citations take the sign again (the clone test shows the same edges in both forms) and the Conventions sentence on the bare form goes.
- No name or id that other roadmaps cite changed. 4.20(c) is now stronger (every mode); InterpolationAtRetainedPlaces and the tray page of RestrictionSpacesOfStationsPartII, which need clauses (4) and (5) for every mode, are now served by it.
- Ownership against open pull requests: unchanged by this round (no new construction).

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| §20 | 4.20 | reworded; (c) now carries the filed generality (every mode, as filed), with the intervals of the plot named; the Check under it corrected (F03) |
| §28 | 5.28 | reworded (the standing hypotheses scoped to (a); (b) for a plus slot not assumed live, as the filed (b) states it) |

The Summary sentence (C02), the Conventions wording (N01, N02) and the 3.14 Locators (C01) touch no filed statement.

## Beyond the filed text

- 4.20(c) names the intervals of the plot ([baseboard(s), winch(q)·bowtop(s, stow a)] → [stern(s, stow a), bowtop(s, stow a)]), which the filed §20(c) leaves implicit (OAI26lib `plot_drain_any`).
- The 4.20 Check now records the values at canon for p = ϖ beside those at the unwound mode.
