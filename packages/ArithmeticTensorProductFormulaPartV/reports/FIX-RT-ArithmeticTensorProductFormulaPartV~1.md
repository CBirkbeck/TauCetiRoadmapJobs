# FIX-RT-ArithmeticTensorProductFormulaPartV~1

Both red-team passes of round 1 (RT-ArithmeticTensorProductFormulaPartV~1a and ~1b) accept the roadmap. Neither review raises a finding (R or F); they give three small corrections and one format note. All four were checked against the cited roadmaps at their heads. All are applied, two with the same pattern repaired elsewhere, and none is disputed. Each has its own section below.

## RT-ArithmeticTensorProductFormulaPartV~1a/C01 (small correction) — applied

1.1: "A point z is *at fraction t* between a and b" → "A point z is *at fraction t ∈ [0, 1]* between a and b". This matches the filed §1(a), the insertion bullet of 1.1(a), and `IsBusemannConvex` and `IsWireMetricClass.exists_insert` in `Suggested.lean` (both `0 ≤ t → t ≤ 1`).

Same pattern searched: 1.2(i)–(ii), the route of 1.4(ix), the route of 2.1 (fraction 1/2) and the route of 3.1 (t ∈ (0, 1]) use only fractions in [0, 1]. The additions under `additions/` do not use the word. No other change.

## RT-ArithmeticTensorProductFormulaPartV~1a/C02 (small correction) — applied

8.1 *Needs:* "ArithmeticTensorProductFormula §§1.3, 2.1, 2.3, 3.1 and 3.2" → "§§1.3, 2.1, 2.2, 2.3, 3.1 and 3.2", and the same in 8.1's sentence of Layer 8's Dependencies. ArithmeticTensorProductFormula §2.2 ("Layouts and local matrices", at the head of that roadmap's pull request) supplies the one-element layout and the local matrix of 8.1's route.

Same omission repaired elsewhere:

- 8.3: its statement speaks of a layout L, and its route extends each summand to the layout of the expansion. Added ArithmeticTensorProductFormula §2.2 to its *Needs:* line and Dependencies sentence.
- 9.2: its statement takes a tensor on a layout and an exact price H, but its *Needs:* line named only ArithmeticTensorProductFormulaPartIII. Added ArithmeticTensorProductFormula §§2.2 and 2.3 to its *Needs:* line and Dependencies sentence.

The other sections of Layers 8–10 either list these sections already (8.2, 9.1, 9.4) or reach them through a listed section of this roadmap (9.3 through 8.3, 9.1 and 9.2). The supplier contract "§§2.1, 2.2, 2.3 … (Layers 8 and 9)" already covered them.

## RT-ArithmeticTensorProductFormulaPartV~1b/C01 (small correction) — applied

1.4, after the route: "For K of characteristic 0 and j ≤ 2 the hypothesis of (x) holds" → "For every field K and j ≤ 2 …", the planar flat coming from ArithmeticTensorPricesPartII §8.4(d) in characteristic 0 and PlanarPricesInPositiveCharacteristic §4.3 in characteristic p. The *Status:* and *Needs:* lines, Layer 1's Dependencies and two lists follow.

Evidence: PlanarPricesInPositiveCharacteristic §4.3, at its pull request's head, proves that for every prime p and every field K of characteristic p some dual-test price on ℝ² over K has Euclidean wires. That roadmap defines a dual-test price as one of ArithmeticTensorPricesPartII §8.4, in bits. So this is a flat over K in the sense of ArithmeticTensorProductFormulaPartIII §2.1. The changes in detail:

- The paragraph after 1.4's route now says that the hypothesis of (x) holds for every field K and j ≤ 2, each source of the planar flat with the status of its section. "No other instance is stated here" is kept.
- 1.4's *Status:* line names both statuses.
- 1.4's *Needs:* line adds "PlanarPricesInPositiveCharacteristic §4.3 (for the paragraph after the route only)", and Layer 1's Dependencies say the same.
- New entries list §4.3 under `### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic` and in the ownership list of `## Scope and ownership`.

Left as they are: the Check "The plane" of 1.3, the Examples line of Layer 1 and the Checks of 3.2 and 7.1. Each takes characteristic 0 as an example and stays true. Extending the 1.3 Check would also put §4.3 on 1.3's *Needs:* line.

## RT-ArithmeticTensorProductFormulaPartV~1b/N01 (format note) — applied

3.2 *Needs:* "§§1.2, 2.3, 3.1" → "§§1.2, 3.1"; Layer 3's Dependencies: "3.2 needs 1.2, 2.3 and 3.1" → "3.2 needs 1.2 and 3.1". No statement changes.

3.2's route uses 3.1(b), 1.2(i) and the definition of exclusion in 1.1 (reached through 1.2), and nothing from Layer 2:

- for D = 0, the 2^(k+1) points carry D times the distance of Q_(k+1);
- the axis step is arithmetic on o.

The filed §3 lists §2(e) among its needs because the library's hypothesis is "no flat over ℚ on ℝ^(k+1)", which reaches cube exclusion through §2(e). Here the hypothesis is cube exclusion itself. Layer 3 now needs Layer 1 and CATZeroSpaces only. The layer order is unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 "at fraction t ∈ [0, 1]" | ℝ, a = 0, b = 2: z = 0.5; z = 3; a = b = z with t = 5 | z = 0.5: 0.5 = (1/4)·2 and 1.5 = (3/4)·2, so at fraction 1/4. z = 3: the second equation forces t = 1/2, then the first reads 3 = 1, so at no fraction. a = b = z: both equations read 0 = 0 for every real t, and t = 5 is now excluded by the range | definition as filed | range restored |
| 1.2(ii) (CN) with the restored range | ℝ, a = 0, b = 2, z = 0.5, t = 1/4, y = 1 | left 0.25; right 0.75·1 + 0.25·1 − (3/16)·4 = 0.25 (equality, Euclidean) | holds | none |
| 1.4, hypothesis of (x) for every field and j ≤ 2 | K = 𝔽₂ (§4.3 at p = 2), K = ℚ and ℂ (§8.4(d)); j = 0, 1, 2 | j = 0: a point, wire pseudometric 0 = distance. j = 1: along t ↦ (t, 0) the wire pseudometric is \|s − t\|. j = 2: identity. Every field has characteristic 0 or a prime p, so the two citations cover every K | holds | added |
| 1.4(x) at K = 𝔽₂, j = 2, against 1.3(vii) and 2.3(e) | Q_2 and Q_3 in ℝ² | Corners of the unit square: sides 1, diagonals √2 = \|{1} Δ {2}\|^(1/2). So Q_2 lies in the Euclidean class, and 𝒞_𝔽₂ does not exclude the 2-cube, in agreement with 2.3(e) given a flat on ℝ². Q_3 needs an affine span of dimension 3 > 2, so it is excluded | consistent | none |
| 3.2(c) route of D = 0, without 2.3 | k = 1, the two lines of 3.1's Check (D = 0.8, o = −0.3) | The points f(±0.4) and g(o ± 0.4) have distances 0.8 = D·1 (f to f, and f(x) to g(o + x)) and √(0.64 + 0.64) = D·√2 (f(0.4) to g(o − 0.4)). These are D times Q_2. Only 3.1(b), 1.2(i) and 1.1 enter | holds | Needs line only |
| 8.1, 8.3, 9.2 *Needs:* lines | — | ArithmeticTensorProductFormula §2.2 ("Layouts and local matrices": layouts, atoms, dense layouts, local matrices) and §2.3 ("Prices at a tariff", with exact prices) opened at the head | correct | Needs lines only |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | PlanarPricesInPositiveCharacteristic §4.3 | yes | yes | a flat on ℝ² over every field of characteristic p; status that of its section (route in full given its §3.3) |
| 1.4 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (d), the plane in characteristic 0, unchanged |
| 8.1 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts and local matrices |
| 8.3 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts |
| 9.2 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts |
| 9.2 | ArithmeticTensorProductFormula §2.3 | yes | yes | exact prices |

## Checks

- **Elaboration** of `packages/ArithmeticTensorProductFormulaPartV/Suggested.lean` with `lake env lean` from the content checkout: no error. Five warnings `declaration uses 'sorry'`, at lines 125, 132, 167, 194 and 310, one for each headline theorem (2.3(e), 2.3(f), 4.3(e), 6.4(e), 7.3(iii)). The file is not changed by this round.
- **Signatures.** A scratch copy of the file had `#check @name` appended for all 25 declarations, the seven `Frame.*` names under their namespace, and was elaborated once. Every type elaborated, with no error. They agree with the listing in the job's signatures file and with the README statements; none lost a binder. Nothing changed.
- **Dependency check:** `depcheck: 96 roadmaps, 418 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check:** It read the citations of roadmaps not on main at the heads of ArithmeticTensorPricesPartII (#6991 at 571f6d5), ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9), ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442), PlanarPricesInPositiveCharacteristic (#7654 at 031ad26), ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1), ArithmeticTensorProductFormulaPartVIII (#8092 at e7bb34d), ArithmeticTensorProductFormula (#7719 at f8019b2) and ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484). Result: `sections: 0 finding(s) against d536f2fbd090`.
- **Gate failures listed for this round:** none.

## For the maintainer

- **Changed files.** Only `README.md` changed: 14 lines. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, the two units under `additions/` and `design/plan.json` are untouched. No Lean name or section id changed, so no other roadmap's citation is affected.
- **New edge to PlanarPricesInPositiveCharacteristic §4.3.** 1.4 now has a supplier edge to §4.3 of PlanarPricesInPositiveCharacteristic, which stands earlier in the merge order. That section rests on its §§3.3, 4.1 and 4.2. 1.4 already needed ArithmeticTensorPricesPartII §8.4, whose clause (d) is the characteristic-0 counterpart. The new edge carries only the remark on instances of (x), and the line names it so.
- **Layer 3 no longer needs Layer 2.** 3.2's *Needs:* line now lists only §§1.2 and 3.1.
- **Ownership.** No construction was added, so ownership against open pull requests needed no new search.

## Beyond the filed text

- 1.4: the hypothesis of (x) for j ≤ 2 over fields of characteristic p, by PlanarPricesInPositiveCharacteristic §4.3. Also its entries under `## Exact supplier contracts` and `## Scope and ownership`. The filed §1 Check gives only the planar case over ℚ.

## Doubts about the filed text

None.

## Filed text

| filed section | where | status |
|---|---|---|
| §1(a), definition of a point at fraction t | 1.1 | same: the range t ∈ [0, 1] of the filed definition is restored (~1a/C01) |
| §1, Check (instances) | 1.4 | reworded: the planar case of (x) is stated over every field, characteristic p added. The filed case over ℚ and "no other instance" are kept |
| §3, Needs | 3.1, 3.2 | reworded: the filed need §2(e) is not on 3.2's *Needs:* line, because the class form uses cube exclusion as its hypothesis (~1b/N01). Statements unchanged |
| §8, Needs | 8.1, 8.3 | same statements. The *Needs:* lines now name ArithmeticTensorProductFormula §2.2, layouts and local matrices, part of the filed "Part I §2" |
| §9, Needs | 9.2 | same statements. The *Needs:* line now names ArithmeticTensorProductFormula §§2.2 and 2.3, within the filed "Part I §§2(a)–(c)" |
