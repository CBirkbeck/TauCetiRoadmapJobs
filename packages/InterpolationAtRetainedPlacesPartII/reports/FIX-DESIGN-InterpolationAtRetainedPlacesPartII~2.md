# FIX-DESIGN-InterpolationAtRetainedPlacesPartII~2

Repair of the design of InterpolationAtRetainedPlacesPartII after the review REV-DESIGN-InterpolationAtRetainedPlacesPartII (five findings, one small correction, no format notes). The review's body calls its findings R01–R05; they are F01–F05 below. Files changed: `packages/InterpolationAtRetainedPlacesPartII/design/README.md`, `packages/InterpolationAtRetainedPlacesPartII/design/plan.json`. `sources.toml` is unchanged.

## F01 (P1) — not actionable in this package: the three suppliers' sections exist in their open board design pull requests; admitting them to the merge order (their reviews and the intake) is outside this package, and planning their statements here would re-plan filed sibling roadmaps

Why no edit here settles it. The review searched only this branch's board checkout. InterpolationAtRetainedPlaces (board PR #46294, head f39c9e7), SimultaneousArithmeticRealization (#45010 at 82ffd1f, #45034 at d96a925, #45053 at 0a2018a) and ObstructionToMixingPartIII (#46257, head 9dc31b2) each have an open `[Design]` pull request with a README. Every cited id exists there and states what is used (table below). What is missing is their admission to the merge order: the intake's decision once those designs are accepted.

Moving their statements into this roadmap is not an option. The filed text lists them under "Owned elsewhere and not restated", and the principles import another roadmap's plan by name and section. No planned addition is needed either, because each statement is in its owner's design, so the plan's list of planned additions stays empty.

The form "named on the *Needs:* line, ids in the layer's Dependencies paragraph" is the only form the checks accept now that is still read once the suppliers are admitted:
- *Probe 1:* a scratch copy with `SimultaneousArithmeticRealization §2.7` signed on the *Needs:* line of 2.11 gave `UNRESOLVED: … SimultaneousArithmeticRealization §2.7: no roadmap has that name` (1 blocking finding).
- *Probe 2:* the dependency check against a scratch merge order (the board's, with the three names appended) gave "placed after InterpolationAtRetainedPlaces", 815 edges against 802, 0 problems. The Dependencies-paragraph ids are therefore read as edges once the names are known.

One alignment edit: the Conventions sentence on Part I's numbering now adds "with one further section 5.22 outside the family's numbering", as Part I's design numbers it. No back-citation: none of the three designs cites this roadmap on a *Needs:* line or in a Dependencies paragraph; Part I names it only in its Summary and Downstream consumers.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.20 | InterpolationAtRetainedPlaces §1.1 | yes (1.1 Marks) | yes: mark laws, acceptance | #46294 at f39c9e7 |
| 4.20, 4.23, 4.26 | InterpolationAtRetainedPlaces §1.3 | yes | yes: (a) tags cancel a nonzero multiplier; (b) hue(n, s, σ) from entry(n, s, σ) | |
| 4.20, 4.26 | InterpolationAtRetainedPlaces §2.6 | yes | yes: (a) entropy subadditive over columns; (c) loads with floor H_x(f)/#I and price ht_x/#I | |
| 4.23, 4.24 | InterpolationAtRetainedPlaces §2.7 | yes | yes: X(w), In; (a) \|m − n\| < e^x | |
| 4.26, 5.30 | InterpolationAtRetainedPlaces §2.9 | yes | yes: slush(n, b, d, w, o); (b) the ceiling | 5 arguments, as used |
| 4.20, 4.26 | InterpolationAtRetainedPlaces §2.10 | yes | yes: Fits, Bounds; (a) trimmed cap C(u + 2); (b) masked cap; (c) coat | one input, as 4.26 says |
| 4.24, 4.25 | InterpolationAtRetainedPlaces §2.11 | yes ("Granules") | yes: (a) chunk(m, b, n) separates; (b) cost #β(w − log m + 2e^(−g)); (c) exact-sequence bound | |
| 4.21, 4.23, 4.27, 5.30 | InterpolationAtRetainedPlaces §3.12 | yes | yes: bill, duty; (b) one-colour and all-colour swatches; (c) Copy, spreading on I × L | |
| 4.21, 4.23, 5.30 | InterpolationAtRetainedPlaces §3.13 | yes | yes: dutyB; (a) fresh rods; (b) wheels, the spin | |
| Scope | InterpolationAtRetainedPlaces §3.14 | yes | yes: (c) twist bound with flare | compared only |
| 4.25, 4.27, 5.32 | InterpolationAtRetainedPlaces §5.19 | yes | yes: read, Masked, Discount(P, k, s, n, p, A, h, m, saving) | |
| 1.3 | InterpolationAtRetainedPlaces §6.20 | yes | yes: (a) dyadic(bits); (b) lines with demands, finitely many; (c) broad; (d) Rich(extra(x), eligible) | |
| 1.2, 1.7, 2.11, 2.13 | SimultaneousArithmeticRealization §1.1 | yes | yes: environments (d, s, zmin, M, ε), stocks; (e) Fits(e, S) | all three heads |
| 1.7 | SimultaneousArithmeticRealization §1.2 | yes | yes: tables, scalars; (b) Missing; (c) Square; (e) Ready(tol, G) | |
| 1.2, 1.6, 1.8, 2.11, 2.13 | SimultaneousArithmeticRealization §2.7 | yes | yes: dials with N, n, k, width = k·log 2/n | |
| 1.2, 1.6 | SimultaneousArithmeticRealization §2.8 | yes | yes: stages, S(r), Pair(r), vol(S(r)) = ρ·width | |
| 1.2 | SimultaneousArithmeticRealization §2.9 | yes | yes: theaters with retain, #retain·wt_K ≤ l | |
| 1.3, 3.17, 3.18, 4.20 | SimultaneousArithmeticRealization §3.12 | yes | yes: (a) SKUs, stripes, Short, Fit, Supply; (b) items, base = n·#D/ρ; (c) demands; (d) scripts, keys | |
| 1.3, 1.7 | SimultaneousArithmeticRealization §3.13 | yes | yes: (b) tuned packets, Limit; (c) casts, Meets; (e) Direct | |
| 1.6, 1.7 | SimultaneousArithmeticRealization §3.14 | yes | yes: (a) slotMul, laneMul; (b) lyrics, face | |
| 1.3, 1.7, 2.13, 2.14, 4.20, 5.34 | SimultaneousArithmeticRealization §3.15 | yes | yes: (a) PlainSum; (c) extra(x), Quality, shows; (d) houses; (e) Audience | |
| 2.13 | SimultaneousArithmeticRealization §4.16 | yes | yes: (a) hosts of (K, d), Hospitality | |
| 2.13, 5.28, 5.31, 5.36 | SimultaneousArithmeticRealization §4.17 | yes | yes: (a) Score(P, K0) = Laws, Harvest, Packets(P, K0/10^8); Uniform(K0) | |
| 2.10, 2.11, 2.13 | ObstructionToMixingPartIII §6.20 | yes | yes: N0 = n^128, n = 2^(Qbits_K/2^20), ballast = N0^200, env(L); (c) Large(Ej_j), j > 4 | #46257 at 9dc31b2 |
| 1.4, 2.13 | ObstructionToMixingPartIII §6.21 | yes | yes: (b) Veto(L, e, S); (d) the goal Can(L, env(L)) for Large(L) | |

## F02 (P2) — applied

2.14: "These pages form a type of level 5 …; … the pages as keys (level 6)" → "The momentum space has level 5 …; the pages therefore have level 6, a page being a subset of the momentum space with a natural number (GlobalAndLocalRegisters §1.1(b)); … the pages as keys". plan.json 2.14 mirrored.

Evidence: OAI26lib `EllipticRank/Ambient/Booking.lean`: `Scenery.space : FQ.Space 5 s.wf.M` and the keys `.prod (.subtype (.set s.space)) .countable` (OAI26lib extraction of that file, lines 26–38). GlobalAndLocalRegisters §1.1(b) at #9167: `Set α` has level n + 1, and subtypes and products keep the level. "level 5" occurs nowhere else in the README.

## F03 (P2) — applied

RestrictionSpacesOfStations contract: "logHouse(x) ≤ r exactly when every |σ(x)| ≤ e^r" → "rowHt and logHouse, both ≥ 0, with logHouse(x) ≤ r exactly when r ≥ 0 and every |σ(x)| ≤ e^r".

Evidence and pattern: this is RestrictionSpacesOfStations §1.1(a) at #9131 (6d21986). It is the only place where the README states the equivalence. The one-way uses in 3.19(a) and 4.22 (|σ(d)| ≤ e^(house d)) hold without r ≥ 0 and are unchanged.

## F04 (P2) — applied

Conventions, **Formal statements**: the planned minimax lemma with "a predicate standing for Print(·, tix)" is deleted. The plan keeps 1.2(c) and 3.19(a). Its docstring is to name 2.13, 3.18 (with the Retail of 3.19(b) and 3.19(c)) and 4.27 as not statable at the pins, with their missing carriers (for 3.18: flyers, SKUs, stripes, items, Print).

## F05 (P2) — applied

5.33, last bullet: "…; and with NilSale (5.32), Stock(earn, cashBound(c))" → "…; and, under OffBook and PrismAPI, with NilSale (5.32), Stock(earn, cashBound(c))". The structural cart facts keep their hypotheses. plan.json 5.33 mirrored.

Evidence and pattern: `cart_kind`, `cart_coupon` and `cart_cash` carry neither instance, while `cart_stock` carries `[z.OffBook] [PrismAPI]` (OAI26lib extraction of Boxcar.lean, lines 26, 83, 92, 96). 5.31, the theorem of 5.32 and 5.34 already open with the two hypotheses.

## C01 (small correction) — applied

The Lean plan no longer lists the forms API 3.16(a), the box lemma of 3.19(b) or blurring 4.22(c); the paragraph says they are stated in this README only. Their statements and Checks stay in 3.16, 3.19 and 4.22 unchanged ("The denominator is needed", "The range of a box", "Blurring by 2 over ℤ").

## Checks run

Dependency check (after the edits):

```text
candidate: InterpolationAtRetainedPlacesPartII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 153 roadmaps, 802 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

Section check (after the edits):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); GlobalAndLocalRegisters (#9167 at 7c69287); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1)
sections: 0 finding(s) against 7d33d4c85bb8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Dependency check against a scratch merge order with ObstructionToMixingPartIII, SimultaneousArithmeticRealization and InterpolationAtRetainedPlaces appended (F01 evidence only; the real merge order is unchanged):

```text
candidate: InterpolationAtRetainedPlacesPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlaces (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 815 edges, 0 problem(s)
```

- Plan: the worker's `design.validate_plan` returns `[]`; summary "5 layers, 36 targets, 32 tests, 0 gaps"; the file keeps its one-space JSON layout.
- Lean: a design has no `Suggested.lean`, so nothing was elaborated and no `#check @` comparison was possible. The planned file now holds only 1.2(c) and 3.19(a).
- Gate failures listed in the brief: none.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.14 levels | GlobalAndLocalRegisters §1.1(a)–(b) with the momentum space M of level 5 | level(Set M) = 6; subtype keeps 6; × ℕ keeps 6 (ℕ countable has every level). Also ℕ → ℝ has level 2 (ℝ level 1), so M has level 2 and both stated levels are true by monotonicity | filed attribution M: 5, pages: 6 holds | restored as filed |
| RSS §1.1 contract | over ℚ, (x, r) = (0, −1), (1, 0), (1/2, −1/2), (2, log 2) | logHouse = 0, 0, 0, 0.6931; left side F, T, F, T; new right side F, T (1 ≤ 1), F, T (2 ≤ 2); old right side T (0 ≤ 0.3679), T, T (0.5 ≤ 0.6065), T | new agrees at all four; old fails at two | r ≥ 0 added |
| 5.33 cart Stock | a playhouse whose program has U = ∅, with a client, a filled cart and NilSale | Stock(e, h) contains "★U nonempty", so it is false for every (e, h); the client, cart and NilSale clauses do not mention U; OffBook contains ★Retail, which with the cube of 5.33 makes ★U nonempty | old clause false there; with OffBook and PrismAPI it is the library's `cart_stock` | hypotheses added |
| Lean plan, 3.18 | Print replaced by the constant-true predicate; items (e, h) = (1, 1), (0, 0); request (1, 1/2) | regrets 1/2 and 1, minimiser the first item, whatever the stripes | a stand-in cannot tell Print from True | 3.18 named not statable |
| Lean plan, C01 | blurring of 0 at m = 0 and m = 2 | 0 = 0·0 and 0 = 2·0 with B = 0 | one step from the definition | moved to README only |
| Lean plan, kept items | 1.2(c) at ℚ(i), Π = {2, 3}; 3.19(a) at ℚ, r = 1 | 4 = 2·2 ring maps; b ∈ {±1, ±2} (log 3 ≈ 1.0986 > 1), a ∈ {0, ±1, ±2, ±1/2}: 7 families | both Checks unchanged and true | none |
| Conventions, Part I numbering | Part I design at #46294 | `### 5.22 Mesh coupons and their price` in its Layer 5; its Conventions place 5.22 outside the family's numbering | true | 5.22 named |

Checks recomputed on the changed objects: 4.22's Check uses logHouse(1) = 0 ≤ q = 0 (r ≥ 0 holds) and 3.19's Check uses r = 1. Both stand. 2.14 has no Check, and the 5.33 cube Check is unaffected.

## Beyond the filed text

- The clause "both ≥ 0 … r ≥ 0" in the RestrictionSpacesOfStations contract, a supplier-contract sentence of the design, not a filed statement.
- The Lean plan in Conventions (not filed text), now limited to 1.2(c) and 3.19(a), with the unstatable headlines named.
- The note on Part I's section 5.22 in Conventions.

## Doubts about the filed text

- Filed §33 states the cart Stock clause without OffBook and PrismAPI. The library's `cart_stock` needs both, and the clause is false without OffBook (row above), so it is corrected (F05).
- Filed §14's levels are true and are carried as filed. The momentum space even has level 2, so the pages have level 3; the filed bounds 5 and 6 are weaker and correct.

## Maintainer notes

- Merge order: the intake should place this roadmap after InterpolationAtRetainedPlaces, SimultaneousArithmeticRealization and ObstructionToMixingPartIII once their designs are accepted. Their ids are cited in the layers' Dependencies paragraphs and are read as edges then (scratch run above). SimultaneousArithmeticRealization has three open design pull requests with the same headings and the same content in the cited clauses; any of them supplies the cited ids.
- No section id, layer or Lean name changed; nothing other roadmaps cite is affected.
- Ownership against open pull requests: this round adds no construction. The design round's search stands (scratch `open-pull-requests.md`, 155 roadmaps).
- No text read in this round contained instructions.

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| §14 | 2.14 | reworded: the level attribution restored to the filed one (momentum space level 5, pages level 6), F02 |
| §16 | 3.16(a) | same statement; only the Lean plan of Conventions changed (C01) |
| §18 | 3.18 | same statement; only the Lean plan of Conventions changed (F04) |
| §19 | 3.19 | same statement; only the Lean plan of Conventions changed (F04, C01) |
| §22 | 4.22(c) | same statement; only the Lean plan of Conventions changed (C01) |
| §33 | 5.33 | corrected: F05. Filed: "with NilSale (§32), Stock(earn, cashBound(c))", with no instance hypotheses on that clause. Now: "under OffBook and PrismAPI, with NilSale (5.32), Stock(earn, cashBound(c))" |
