# FIX-RT-ArithmeticTensorProductFormulaPartV~2

Both red-team passes of round 2 (RT-ArithmeticTensorProductFormulaPartV~2a and ~2b) accept the roadmap. Neither raises a finding (R or F). Between them they give one small correction (~2b/C01) and two format notes (~2a/N01, ~2b/N01). I checked each against the README, the cited roadmaps at their heads and the filed text. All three are applied and none is disputed. Each has a section below for the record. Only `README.md` changed, in four lines.

## RT-ArithmeticTensorProductFormulaPartV~2b/C01 (small correction) — applied

4.1, the comparison after the route: "For D = d² with d a pseudometric, the family form of (a) also follows …" → "For D = d² with d a pseudometric that satisfies the quadrilateral inequality of 1.2(iii) (so that D is a square function), the family form of (a) also follows …".

The witness holds. On (ℤ/2)² with the Hamming distance, a₁ = (1, 0) and a₂ = (0, 1) have shift_(d²)(a₁) = shift_(d²)(a₂) = 1, but shift_(d²)(a₁ + a₂) = 4 > 2. ContinuousRankLatticesAndFiltrationsPartII §5.1, at its pull request's head, opens "Let X be a pseudometric space with the quadrilateral inequality", and its ℓ¹ Check shows that the hypothesis is needed.

Same pattern searched:

- 4.1(a) states the claim for members of 𝒞, which have 1.2(iii).
- The comparison line under `## Scope and ownership` ("4.1(a) at exponent 2 with the cube inequality") makes no claim about general pseudometrics.
- 5.2 applies 4.1(a) to (g(x) − g(y))², a square function by 4.1(a).

No other place needed a change.

## RT-ArithmeticTensorProductFormulaPartV~2b/N01 (format note) — applied

6.3 opening: "Let n ≥ 1." → "Let n ≥ 1 and A > 0."

The filed §6 opens "Let k ≥ 1 and A > 0; in (c) and (d), n ≥ 1", so this restores a filed hypothesis to the section whose (c) speaks of A-smooth members. The one consumer applies 6.3(c) at A = l² with l = 2r ≥ 2, inside the route of 6.4, so the hypothesis holds there. No Lean declaration states 6.3.

## RT-ArithmeticTensorProductFormulaPartV~2a/N01 (format note) — applied

In the route of 7.2(i), "d(Y_i, ref) ≤ 2m, since d(r_0 a, s_i a) ≤ 2i + 1 along the chain" → "… since d(r_0 x, s_i x) ≤ 2i + 1 for every site x along the chain".

The same clash occurred in 7.2's Check "One pair", whose sentence also has probe(r_0, s_0, a) at the axis a. There "with d(r_0 a, s_0 a) ≤ 1" → "with d(r_0 x, s_0 x) ≤ 1 for every site x".

The docstrings of `Frame.Fits`, `Frame.IsPair` and `Frame.IsChain` in `Suggested.lean` use `a` for a site, but no axis appears in those declarations, so they are left as they are.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1, comparison with the cube inequality, with the added hypothesis | (ℤ/2)², Hamming distance, a₁ = (1, 0), a₂ = (0, 1) | d² on the unit square: diagonals 4 + 4 = 8 against sides 1 + 1 + 1 + 1 = 4. The quadrilateral inequality fails, so the comparison no longer applies. Without the hypothesis: shifts 1, 1, 4 and 4 > 1 + 1 | the sentence is true only with the hypothesis | hypothesis added |
| 4.1, comparison, the averaged cube inequality | the cube s ↦ x + Σ_(i∈s) a_i, exponent 2, q coordinates | x_s − x_s̄ = Σ_(i∈s) a_i − Σ_(i∉s) a_i = Σ_i a_i, and each edge is a translation by a_i. Averaging §5.1 over x gives 2^q·shift(Σ a_i) ≤ 2^q·Σ_i shift(a_i). On (ℤ/2)² with D = (g(x) − g(y))² and g = first coordinate: shift(a₁) = 1, shift(a₂) = 0, shift(a₁ + a₂) = 1 ≤ 1 | holds at exponent 2 | none |
| 6.3, "Let n ≥ 1 and A > 0" | the Check "The placement" (n = 2, b = 1, A² = 2); 6.4's use at A = l² = 36 for r = 3 | A = √2 > 0, and ‖φ_1(00) − φ_1(11)‖² = (2/2)·2 + 2 = 4 is unchanged. l² = 36 > 0 | consumer satisfies it | hypothesis restored as filed |
| 7.2(i) route, d(r_0 x, s_i x) ≤ 2i + 1 | chain links per ArithmeticTensorProductFormulaPartVIII §0.7: pair d(r_i x, s_i x) ≤ 1, splice d(s_i x, r_(i+1) x) ≤ ς, with m·ς ≤ 1 | d(r_0 x, s_i x) ≤ (i + 1)·1 + i·ς ≤ 2i + 1. At i = m − 1 this is 2m − 1 ≤ 2m. m = 1: d(r_0 x, s_0 x) ≤ 1 | holds | wording only |
| 7.2 Check "One pair" | m = 1, L = 4, ς = 1 | d(r_0 o, s_0 o) ≤ 1 (the site o) and d(s_0 o, s_0 δ_a) ≤ c(o, δ_a) ≤ L. probe ≤ 1 + 4 = 5 ≤ 1·4 + 3 = 7 | holds | wording only |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | CATZeroSpaces Layer 1 (the added §1.4) | the unit of this package (`additions/`) | yes | symmetric D with the quadrilateral inequality, averaged over a finite abelian group; unchanged |
| 4.1 (comparison, not a need) | ContinuousRankLatticesAndFiltrationsPartII §5.1 | yes, at its pull request's head | yes | the cube inequality for a pseudometric space with the quadrilateral inequality, which is the hypothesis now carried |
| 6.3 | (none beyond §§1.2, 5.1 of this roadmap) | — | — | Needs line unchanged |
| 7.2 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes, at its pull request's head (e7bb34d) | yes | pair: d(r a, s a) ≤ 1 for all sites; chain: splice ≤ ς for i + 1 < m, closing link ≤ 1, for all sites |

## Checks

- **Elaboration** of `packages/ArithmeticTensorProductFormulaPartV/Suggested.lean` with `lake env lean` from the content checkout gave no error. It gave five warnings `declaration uses 'sorry'`, at lines 125, 132, 167, 194 and 310, one for each headline theorem: 2.3(e), 2.3(f), 4.3(e), 6.4(e) and 7.3(iii). This round does not change the file.
- **Signatures.** `Suggested.lean` is unchanged, so no declaration's type changed. Round 1 compared the elaborated types with `#check @name`, and the job's signatures file lists the same types, none with a lost binder.
- **Dependency check:** `depcheck: 99 roadmaps, 426 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check:**
  - It read the citations of roadmaps not on main at the heads of their pull requests:
    - ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    - ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
    - ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
    - PlanarPricesInPositiveCharacteristic (#7654 at 031ad26)
    - ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1)
    - ArithmeticTensorProductFormulaPartVIII (#8092 at e7bb34d)
    - ArithmeticTensorProductFormula (#7719 at f8019b2)
    - ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484)
  - Result: `sections: 0 finding(s) against 654a550b4e3c`.
- **Gate failures listed for this round:** none.

## For the maintainer

- **Changed files.** Only `README.md` changed, in four lines: the comparison paragraph of 4.1, the opening of 6.3, one route bullet of 7.2(i) and one Check of 7.2. No section id, Lean name, *Needs:* line or supplier edge changed, so no other roadmap's citation is affected.
- **Unchanged files.** `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, the units under `additions/` and `design/plan.json` are untouched.
- **Ownership.** No construction was added, so ownership against open pull requests needed no new search.

## Beyond the filed text

None added this round. The 4.1 comparison with ContinuousRankLatticesAndFiltrationsPartII §5.1 was already the roadmap's own, not filed, and it now carries its hypothesis.

## Doubts about the filed text

None.

## Filed text

| filed section | where | status |
|---|---|---|
| §4, Route of (a) | 4.1 | same: the filed statements are unchanged. The corrected comparison paragraph is the roadmap's own and not part of the filed text |
| §6, standing hypotheses "Let k ≥ 1 and A > 0; in (c) and (d), n ≥ 1" | 6.2, 6.3 | same: 6.3 now opens with n ≥ 1 and A > 0, as filed (~2b/N01) |
| §7, Route of (i) | 7.2 | reworded: "along the chain" now names the sites x over which the bound holds (~2a/N01). Statement unchanged |
