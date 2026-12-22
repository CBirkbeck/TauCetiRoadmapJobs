# FIX-RT-ArithmeticTensorProductFormulaPartVI~2: repair of red-team round 2 (passes a and b)

There were two reviews, and both accepted the roadmap. Neither lists an F or R item; their remarks are small corrections and format notes.
- **Pass a:** small correction C01 and format notes N01–N04.
- **Pass b:** small corrections C01–C02 and format notes N01–N03.

I verified every correction and note against the README, the cited sections and the sources. All of them hold, and none is disputed. Each has a section below; where the two reviews make the same remark, one section settles both and names each.

Three files changed:
- `packages/ArithmeticTensorProductFormulaPartVI/README.md`;
- `packages/ArithmeticTensorProductFormulaPartVI/additions/multiplicative-weights-against-best-responses.md`;
- `packages/ArithmeticTensorProductFormulaPartVI/additions/multiplicative-weights-against-best-responses.lean`.

`Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-ArithmeticTensorProductFormulaPartVI~2a/C01 (small correction) — applied

The review offered two repairs; I dropped the binder.
- At N = 0 the hypothesis R·log |κ| ≤ ε²·v·N with R > 0 forces |κ| = 1. The conclusion is in any case the empty sum 0 ≤ (1 + 2ε)·v·0 = 0, witnessed by the empty family of rows. So `hN : 1 ≤ N` is unused.
- In the unit's Lean file, `exists_rows_sum_le_of_bestResponse` loses `(hN : 1 ≤ N)`. Its docstring now reads "for every `N` with …" and ends "At `N = 0` both sides are `0`."
- In the unit's README text, "every integer `N ≥ 1` with" → "every natural number `N` with". Its sentence at ε = 1 keeps `N ≥ max(1, (R/v) log |κ|)`, because an average needs N ≥ 1.
- Pattern: the same hypothesis appeared twice in this README.
  - The contract under From TauCetiRoadmap.RegretMinimizationAndEquilibria: "every integer N ≥ 1 with" → "every natural number N with". Its clause on averages, "once N ≥ max(1, …)", stays.
  - The route of 2.5: "so N ≥ (R/v)·ln #columns and N ≥ 1; hence" → "so N ≥ (R/v)·ln #columns; hence". Here N = (n + l + 1)·2^k is positive anyway.
- No consumer is affected.

## RT-ArithmeticTensorProductFormulaPartVI~2a/N01, RT-ArithmeticTensorProductFormulaPartVI~2b/C02 (format note, small correction) — applied

The Examples line of Layer 8, "The two potentials of difference 1 on the loop of 1.3.", now works the example out.
- New text: the two-lane loop of 1.3 under both measures of item 1 of 8.2.
  - Its potential at (1, 1) is W + V = 2 + 4 = 6.
  - The formula Y² = nd·Σ w² of ATG Section 10.3 (p. 41) gives 2·1·2 = 4, with n = 2 positions, d = 1 and two arcs of width 1.
  - The loop is no network of ATG, whose arcs join distinct bases; only the formula is evaluated.
- Source: ATG line 2068 ("Each arc joins distinct bases"), lines 2069–2071 (the nd arcs, mass 1/(nd), Y² = nd Σ_e w_e²), running head "Arithmetic tensor geometry 41".

## RT-ArithmeticTensorProductFormulaPartVI~2a/N02, RT-ArithmeticTensorProductFormulaPartVI~2b/N02 (format note) — applied

Both reviews offered two repairs; I took the first.
- The filed Needs of §6, which holds the waist, list "CAT §1.1". So `CATZeroSpaces §1.1` now stands on the *Needs:* line of 5.2 and in the Layer 5 Dependencies sentence on 5.2.
- I checked CATZeroSpaces §1.1 on main. Its condition (ii), d(z, m)² ≤ (d(z, x)² + d(z, y)²)/2 − d(x, y)²/4, is, times 4, the inequality the route of 5.2 uses at t = 1/2.
- CATZeroSpaces is on main, so the edge goes down the merge order. The contract under From TauCetiRoadmap.CATZeroSpaces already names 5.2 and is unchanged.

## RT-ArithmeticTensorProductFormulaPartVI~2a/N03 (format note) — applied

- In the Summary's certificate headline, "α = (1 + 2c)·#S·(#C)^(1/2) for the value c of the cost at its market" → "α = (1 + 2A)·#S·(#C)^(1/2) for the value A of the cost at its market".
- This is α(shape, A) of 4.1, with A = cost(market) as in the quality of 4.3. The letter c no longer stands both for the cost c(a) of a supply (3.1) and for the value of a cost map.

## RT-ArithmeticTensorProductFormulaPartVI~2b/C01 (small correction) — applied

The Conventions sentence "each section states them beside its general form" was false for 3.6, 3.8(d)–(e), 4.1–4.3, 5.4(h), 6.4(vi) and 7.3(iii). It now reads:

> The family's statements about prices are those for 𝒞 = 𝒞_ℚ. Sections 3.5, 5.2, 5.3, 5.5, 6.1, 6.5, 7.1 and 7.4 write that case out beside the general form; elsewhere it is read off by putting 𝒞 = 𝒞_ℚ.

- I checked each listed section: 3.5 (the family's quote), 5.2(e′), 5.3(f) ("every price on Σ_D within the caps"), 5.5(j) ("In particular this holds for 𝒞_ℚ"), 6.1 (meshes for prices), 6.5(vii), 7.1 ((M) is (M_𝒞) for 𝒞_ℚ) and 7.4(iv′).
- I added 7.1 to the review's list because it defines (M) as the case of 𝒞_ℚ.
- 3.8(f) is not listed: it defines OAI26lib's strategy class, not the price case of a general statement of that section.

## RT-ArithmeticTensorProductFormulaPartVI~2b/N01 (format note) — applied

I repaired the three cases the review names, and the same pattern elsewhere:
- 6.4 now needs §6.2: its route (v) takes 2^span(b)·π(b, ∗) ≤ 2^k "by (ii)", which is 6.2(ii).
- 3.5 and 3.6 now need §3.1: they use the supply ends, the costs c(a) and the market's ε.

I scanned mechanically for the same construction. The criterion: a section that cites a numbered clause or field of a section it does not list, or that uses the supply data of 3.1 (the ends e(a, ·), the costs c(a), the market's ε). Four more cases:
- 3.3 now needs §3.1: hosting uses the ends e(a, 0), e(a, 1).
- 4.1 now needs §3.1: field (3) is the market's ε, field (9) uses c(a).
- 5.5 and 6.5 now need §4.1: their routes go through the fields (4)–(9) of the bill.

The Dependencies paragraphs of Layers 3, 4, 5 and 6 follow. Every added id is an earlier section, and the section check reports no cycle.
- Left as they are: sections that use only a shape, a fabric or a cost map that a section they list already fixes (for example 3.4, 3.7, 3.8, 4.3 and 7.3). Those uses are reached through 3.2, 3.4, 3.8 or 4.3, which these sections cite.
- Other clause labels are already covered: 5.3 → 5.2(e), 5.4 → 5.3(f), (g), 5.5 → 5.4(h), (i), 6.3 → 6.2(ii), 6.5 → 6.2(ii) and 6.4(iv)–(vi), 7.4 → 7.2(i) and 7.3(iii).

## RT-ArithmeticTensorProductFormulaPartVI~2a/N04, RT-ArithmeticTensorProductFormulaPartVI~2b/N03 (format note) — not actionable in this package: the id clash is with another board package and is settled at merge, where the second to merge renumbers

- The design of ArithmeticTensorProductFormulaPartIV plans a RegretMinimizationAndEquilibria §2.3 too, with parts (a) and (b).
- The second to merge renumbers its addition and its citations. This package's unit and record keep the id 2.3 that the supplier on main takes; see the maintainer notes.

## Checks

**Elaboration of `Suggested.lean`** (`lake env lean` on the package's file, from the content checkout): it elaborates. The only messages are three `declaration uses 'sorry'` warnings, at lines 172, 192 and 252: `exists_laneMixer_deck`, `isMixed_repack_of_bank_le` and `dist_le_of_far_pair`. The file is unchanged in this round.

**Signatures:**
- I appended `#check @name` for all 24 declarations to a scratch copy and elaborated it once. There were no errors.
- The elaborated types are those of the worker's signature listing. Every binder is in its own signature; for example `dist_le_of_far_pair` keeps `[Finite I] [Nonempty I]`, and `isMixed_repack_of_bank_le` keeps `[Fintype D] [Fintype B]`. No change.

**The supplier unit:**
- I made a scratch file: RegretMinimizationAndEquilibria's `Suggested.lean` on main, followed by `additions/multiplicative-weights-against-best-responses.lean`.
- It elaborates with `declaration uses 'sorry'` warnings only. The two added declarations are at its lines 494 and 507, and there is no other message.
- `exists_rows_sum_le_of_bestResponse` elaborates without `hN`.

**Dependency check:**

```text
depcheck: 83 roadmaps, 328 edges, 0 problem(s)
```

**Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citation resolve:** one cross-roadmap lead, "263: RegretMinimizationAndEquilibria §2.3: RegretMinimizationAndEquilibria has no 2.3 (checked main)". That id is this package's own addition (`additions/multiplicative-weights-against-best-responses.md`, id 2.3). No Lean name was found nowhere; the worker's earlier lead `LaneFabric.packetError` is declared in `Suggested.lean`, and `#check` confirms it.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 (*Needs:*) | CATZeroSpaces §1.1 | yes (main) | yes, as the form of the inequality | condition (ii) of `isCATZeroSpace_tfae`, d(z, m)² ≤ (d(z, x)² + d(z, y)²)/2 − d(x, y)²/4; the version for classes that the route applies is ArithmeticTensorProductFormulaPartII §4.5(f), already on the line |
| 2.5 (route) | RegretMinimizationAndEquilibria §2.3 | this package's addition | yes | rows against best responses, now for every natural number N; used at ε = 1 with N = (n + l + 1)·2^k |
| 3.5 (*Needs:*, unchanged cites) | ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §1.2 | yes (open heads, as the section check reads them) | yes | only §3.1 was added to the line |
| contract of RegretMinimizationAndEquilibria §2.3 | RegretMinimizationAndEquilibria §2.3 | this package's addition | yes | wording follows the unit: "every natural number N" |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| unit §2.3, rows against best responses, without N ≥ 1 | N = 0; N = 1 with \|κ\| = 1; R = 10, v = 1, \|κ\| = 2, ε = 1 | N = 0: R·log \|κ\| ≤ 0 forces \|κ\| = 1, and both sides are 0 (`Fin 0 → ι` has `Fin.elim0`). \|κ\| = 1, R = v = ε = 1: 0 ≤ 1, and the best row has sum ≤ 1 ≤ 3. Rows (10, 0), (0, 10), (0.5, 0.5): N ≥ 10·ln 2 ≈ 6.93, so N = 7, and seven copies of the third row give column sums 3.5 ≤ 21 | holds | binder dropped |
| 2.5 route at ε = 1 | n = k = 10, h = l = 0; n + l = 0 | R = 11·1024 = 11264, v = 11, #columns = 1023, (R/v)·ln 1023 ≈ 1024·6.9305 ≈ 7097 ≤ N = 11264; sum ≤ 3vN ≤ 4vN; no nonzero character when n + l = 0 | holds without "N ≥ 1" | clause removed |
| Summary, α | #S = 4, #C = 1, A = 2 | (1 + 2·2)·4·1 = 20, the Check of 4.1 | agrees with α(shape, A) of 4.1 and α(shape, cost(market)) of 4.3 | letter c → A |
| Conventions, sections with the case 𝒞_ℚ | each listed and unlisted section | price forms found at 3.5, 5.2(e′), 5.3(f), 5.5(j), 6.1, 6.5(vii), 7.1, 7.4(iv′); none in 3.6, 3.8(d)–(e), 4.1–4.3, 5.4, 6.4, 7.3 (3.6 mentions only "the price clause of the wire templates"; 3.8(f) is OAI26lib's class) | sentence true | reworded |
| Layer 8 Examples | the two-lane loop of 1.3 | W = 2, V = (2·8)^(1/2) = 4, potential at (1, 1) = 6; Y² = nd·Σ w² = 2·1·(1 + 1) = 4; d = 1 = 2⁰ is a power of two, but the arcs join the base to itself, which ATG Section 10.3 excludes | values right; the reservation stated | reworded |
| new needs (3.3, 3.5, 3.6, 4.1 → 3.1; 5.5, 6.5 → 4.1; 6.4 → 6.2; 5.2 → CATZeroSpaces §1.1) | order of ids and of roadmaps | 3.1 < 3.3, 3.5, 3.6, 4.1; 4.1 < 5.5, 6.5; 6.2 < 6.4; CATZeroSpaces on main; each use named in its section (hosting with e(a, ·); caps c(a); ε and c(a) in fields (3) and (9); bill fields (4)–(9); "by (ii)" in 6.4(v); the CN form at t = 1/2) | no cycle, no upward edge; section check 0 findings | added |

## For the maintainer

- No Lean name of this roadmap changed, and no section id changed. Nothing another roadmap cites has moved.
- The supplier unit changed. `TauCetiRoadmap.RegretMinimizationAndEquilibria.exists_rows_sum_le_of_bestResponse` no longer takes `hN : 1 ≤ N`. A consumer that passes that argument by position must drop it. No consumer inside this roadmap passes it.
- ArithmeticTensorProductFormulaPartIV's design also plans a RegretMinimizationAndEquilibria §2.3, with parts (a) and (b). The second to merge renumbers its addition and its citations. Part IV could instead cite this unit for its part (a) and add only its balanced splits.
- When the unit is applied to RegretMinimizationAndEquilibria, two follow-ups become possible:
  - the *Needs:* line of 2.5 can cite `RegretMinimizationAndEquilibria §2.3` in place of its layer form;
  - the supplier's Downstream consumers can take an entry for this roadmap (2.5).
- Ownership against open pull requests: unchanged since the package. No new object was introduced in this round.

## Filed text

| filed section | where it is | verdict |
|---|---|---|
| Scope and conventions paragraphs (prices as the case 𝒞_ℚ) | Conventions, Summary | reworded: the Conventions now list the sections that write the 𝒞_ℚ case out; the Summary's α uses the letter A |
| §4 | 3.5, 3.6 | same; *Needs:* add §3.1 (the filed §3, which the filed §4 builds on) |
| §5 | 4.1 | same; *Needs:* add §3.1 (within the filed "§§2–4") |
| §6 | 5.2, 5.5 | same; 5.2's *Needs:* now carries the filed "CAT §1.1"; 5.5's *Needs:* add §4.1 (within the filed "§§2–5") |
| §7 | 6.4, 6.5 | same; *Needs:* add §6.2 to 6.4 (§7(b), (ii) of the same filed section) and §4.1 to 6.5 (within the filed "§§2–5") |
| §10 | 2.5 and the unit RegretMinimizationAndEquilibria §2.3 | same: the statement of 2.5 is unchanged; its route and the unit no longer ask N ≥ 1. The filed text names the addition ("part (a) at ε = 1") without stating its hypotheses |
| §12 | Layer 8, Examples | same: the Examples line now evaluates item 1 of the filed §12(b) on the loop of 1.3 |

## Beyond the filed text

- The Layer 8 Examples line evaluates ATG's energy formula on the loop of 1.3 (Y² = 4).
- The list in the Conventions of the sections that write out the case 𝒞_ℚ.
- The added *Needs:* ids, other than CATZeroSpaces §1.1, which is filed.

## Doubts about the filed text

None new.
