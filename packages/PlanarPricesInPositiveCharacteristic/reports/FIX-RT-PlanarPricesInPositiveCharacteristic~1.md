# FIX-RT-PlanarPricesInPositiveCharacteristic~1

Repair of red-team round 1 of PlanarPricesInPositiveCharacteristic. It covers two reviews, `RT-PlanarPricesInPositiveCharacteristic~1a` and `~1b`. Both reviews accept the roadmap with no finding (no R or F item). They list small corrections (C) and format notes (N). Each is settled below. Where both reviews raise the same point, one section settles both. I checked every item against the sources, the sibling roadmaps and the pins. None was wrong. One note was applied differently, and one note was applied in part, as explained in its section.

## RT-PlanarPricesInPositiveCharacteristic~1a/C01, RT-PlanarPricesInPositiveCharacteristic~1b/C02 (small correction) — applied

Change: `exists_spectralPoint_scale_mul_logb_eq_dist` is deleted from `Suggested.lean`. The module docstring now says that (P′)_p is `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` at the algebraic closure of `𝔽_p`, with `a = V₁(S)`. The 6.3 "Lean:" sentence and Conventions, "Formal statements", now say the same. The two imports only it used are removed.

Evidence: at x ≠ y in S, 6.4(d) gives `V₁(S)·log₂ F(E_xy(2)) = ‖x − y‖ > 0`. Also `F(E_xy(2)) ≥ F(1) = 1`, because `TauCeti.asymptoticSpectrum` requires `φ 1 = 1` and monotonicity. So `V₁(S) > 0`; equivalently, `V₁(S) ≥ diam S > 0`.

Review b offered two options. I took deletion, which is how (P)_p, (S)_p and (N)_p were already handled.

## RT-PlanarPricesInPositiveCharacteristic~1a/C02, RT-PlanarPricesInPositiveCharacteristic~1b/C01 (small correction) — applied

Change: the Needs line of 6.4 went from `4.3, 5.2, 5.4, 6.2; …` to `4.3, 5.2, 5.4, 6.2, 6.3; …`. The Layer 6 Dependencies sentence for 6.4 now also lists 6.3.

Evidence that this adds no cycle: 6.3 needs only 4.3 and 6.1, and neither of those needs 6.4. The section gate reports 0 findings.

## RT-PlanarPricesInPositiveCharacteristic~1a/C03 (small correction) — applied

Change, in 5.1: new locator "OAI26, Proposition 3.3 (p. 14), with one endpoint choice for all the legs, and Corollary 3.4 (p. 15)", marked compared only.

Change, in 5.2: new locator "OAI26, Theorem 5.3 (p. 25)… mean width W, which is V₁", marked compared only.

The same pattern is repaired in four other places:
- Conventions now says the manuscripts are compared "at 5.1, 5.2 and 6.1".
- One sentence is added to "Comparison with the manuscripts".
- The OAI26 entry in References lists the three new locators.
- In `sources.toml`, the OAI26 locator, `cited_for` and `version_note` are updated.

Evidence (worker's cached text, with printed page numbers read from the running heads):
- Proposition 3.3 is at OAI26 lines 608–612 (p. 14). With all t_i = t and the law that moves every leg to its b-end at once, its inequality is exactly 5.1.
- Corollary 3.4 is at OAI26 lines 678–681 (p. 15).
- Theorem 5.3 is at OAI26 lines 1139–1141 (p. 25). Its mean width W is normalised so that a segment has its own length (OAI26 lines 1121–1125), so W is V₁.

Review a cited only Corollary 3.4. I added Proposition 3.3 because it is the statement that carries the endpoint law.

## RT-PlanarPricesInPositiveCharacteristic~1a/N01, RT-PlanarPricesInPositiveCharacteristic~1b/C03 (format note; small correction) — applied

Change: one sentence is added to Conventions, "Sources and route detail". It names the sections with no locator (1.3, 1.4, 5.3, 5.4, 6.2, 6.3 and 6.4) and says they cite no source for their statements: their statements and routes are given here in full from the sections they cite.

After the repair of ~1a/C03, 5.1 and 5.2 carry locators, so the list has review a's seven sections, not review b's nine. I confirmed the list mechanically: every other section has a "Locator:" line. Review b's suggestion for 5.2 is taken up under ~1a/C03, with Theorem 5.3 rather than Theorem 1.1, item 1. Theorem 5.3 is the general statement on a Euclidean space embedded in a spectral space.

## RT-PlanarPricesInPositiveCharacteristic~1a/N02 (format note) — applied

Change, in Conventions, "Two routes": "(its 9.2(b))" became "(ArithmeticTensorPricesPartII §9.2(b))", and "(its 2.3(b))" became "(ArithmeticTensorPricesPartII §2.3(b))".

The same pattern occurred in the second route of 6.3: "and §2.3(b) along ℤ → 𝔽_p" became "and ArithmeticTensorPricesPartII §2.3(b) along ℤ → 𝔽_p". I found no other bare id of a supplier there.

## RT-PlanarPricesInPositiveCharacteristic~1a/N03, RT-PlanarPricesInPositiveCharacteristic~1b/N01 (format note) — applied differently

Change: the Needs lines keep only what the statement and its written route use. One sentence is added to Conventions, "Sources and route detail": a section cited only in a Check, or only in a second route (3.3, 6.3), is named where it is used and not on the Needs line.

Reason: the scheduler reads every item on a Needs line as a prerequisite. Listing the sections a Check cites would hold a section back behind supplier sections its proof does not use. These are AsymptoticSpectra §3.2, SpectralPointsOfPlacedTensors §§5.1, 5.2 and 9.3, ArithmeticTensorPrices §8.4, and this roadmap's own 1.1, 1.3, 3.3 and 5.2. The second routes are already listed as such in the Layer 3 and Layer 6 Dependencies paragraphs.

The full search found two cases that the reviews did not list: the Check of 4.3 cites 1.1, and the Check of 6.3 cites 3.3.

## RT-PlanarPricesInPositiveCharacteristic~1a/N04 (format note) — applied differently

The first part is applied. The Needs line of `additions/price-systems-are-local-prices.md` went from `8.1–8.4;` to `8.1–8.4, 9.3;`. The unit's statement and its third Check use 9.3(b), and 9.3 needs only 9.1 and 9.2, so this adds no cycle.

The second part is not applied in this round. It asks that the Needs lines of 1.4 and 5.1 cite `ArithmeticTensorPrices §9.4`. I tested that on a scratch copy of the README. The section gate reports, and these lines block:

```
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:92: ArithmeticTensorPrices §9.4: not in the README
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:419: ArithmeticTensorPrices §9.4: not in the README
```

The gate reads main, where §9.4 does not exist until the port. So both Needs lines keep "ArithmeticTensorPrices Layer 9 (its section on price systems as local prices)"; the routes, the Dependencies paragraphs and the supplier contract already cite §9.4. The sentences for 9.4 in ArithmeticTensorPrices' own Layer 9 Dependencies and Downstream consumers are added when the unit is ported; a unit file carries only the unit. Both points are under "For the maintainer" below.

## RT-PlanarPricesInPositiveCharacteristic~1b/C04 (small correction) — applied

Change, in the 3.2 Check "The count at one step": "At D = 3, w = 100 and k = 40: … 22 ≤ 33" became "At K = 1 (N = 4, J = 17), w = 1000 and D = 3: k = ⌊1000/17⌋ = 58, and ⌊58/6⌋ + ⌊1000/6⌋ = 9 + 166 = 175 ≤ 333 = ⌊1000/3⌋".

I chose w = 1000 so that both terms of the sum are nonzero. At w = 100 the route gives k = 5, and ⌊5/6⌋ = 0.

## RT-PlanarPricesInPositiveCharacteristic~1b/C05 (small correction) — applied

Change: the RankTestsAndBlockApproximation bullet leaves the consumer list. Its sentence now ends the bullet "Roadmaps that could cite this one", and says that roadmap keeps the planar hypothesis.

Evidence: that roadmap's design says of planar price systems in prime characteristic that it "neither states nor uses them" (packages/RankTestsAndBlockApproximation/design/README.md, line 909). It is also earlier in the merge order (513) than this roadmap (514). Its hypothesis Euc(k) (its 4.1) is a price system on ℝ² over k, which 6.4(c) gives.

## RT-PlanarPricesInPositiveCharacteristic~1b/N02 (format note) — applied

Change, in 4.2: "Schanuel/Cube/Geodesic.lean" became "lean/OAI/NumberTheory/Transcendence/Schanuel/Cube/Geodesic.lean".

Change, in 4.3: "AlgebraicGeometry/FunctionFieldBSD/RankTests/Rectangles/Shear.lean" became "lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Rectangles/Shear.lean".

A grep finds no other library path outside the folders FF and D.

## RT-PlanarPricesInPositiveCharacteristic~1b/N03 (format note) — applied

Change: a sentence is appended to the 2.2 Check "Areas at one vertex": the library's area (D/Disk.lean) is twice the signed area, 2(x₁y₂ − x₂y₁) here. Every statement of 2.2 is homogeneous in the area, so the factor changes nothing.

Evidence: the docstring of `area` in D/Disk.lean, at commit 25d68c0, reads "Twice the signed area". Its recursion `area (p :: l) = area l + wedge p l.sum` gives:
- area[x, y, −x, −y] = 2 at x = (1, 0), y = (0, 1);
- area[x, −x, y, −y] = 0.

## RT-PlanarPricesInPositiveCharacteristic~1b/N04 (format note) — applied

Change: the docstring of `exists_priceSystem_sharedBitPrice_eq` went from "README 6.4(c), first clause" to "README 6.4(c), for one price system". It adds that the shared-bit price V₁ comes from the second clause of 6.4(c) (README 5.2 with C = ℝ²).

The same wording was in the README: in the "Lean:" sentence of 6.4, "the first clause of (c), whose second clause is 5.2" became "states (c) for one price system, with Euclidean wires and, by the second clause of (c), which is 5.2, shared-bit price V₁". The statement is unchanged.

## Checks

**Elaboration.** `lake env lean` on `packages/PlanarPricesInPositiveCharacteristic/Suggested.lean`, run from the content checkout, gives no errors. Its only warnings are six "declaration uses `sorry`", at lines 309, 322, 336, 345, 353 and 362, one for each remaining theorem. No `TauCeti.*` module had to be built first.

**Imports.** `#min_imports` on a scratch copy proposed dropping `Mathlib.Algebra.Field.ZMod` and `Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure`. Only the deleted theorem used them. Both are removed, and the file elaborates with the new header:
- `Mathlib.Analysis.SpecialFunctions.Log.Base`
- `TauCeti.Algebra.Order.AsymptoticSpectrum.Spectrum`
- `TauCeti.Geometry.Euclidean.IntegralGeometry.IntrinsicVolume`
- `TauCeti.LinearAlgebra.CoordTensor.Basic`

**Elaborated types.** I put `#check @name` for all 24 declarations in one scratch file, elaborated it once, and compared each type with its README statement. They agree. No type changed in this round: the only change is the deletion of one theorem.
- `pad` and `moveSites` drop `[Field K]`, which their bodies do not use. This is as in the suppliers' files.
- Every theorem keeps the hypotheses its README statement has: `2 ≤ m`; `Convex ℝ C` and `S.Nonempty`; `[DecidableEq K]`; `2 ≤ S.card`.

**Dependency check** (`gate --depcheck`):

```
depcheck: 62 roadmaps, 222 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations.** `roadmaps resolve` lists one citation it finds nowhere, `ArithmeticTensorPrices §9.4`: it is this package's own addition. It lists no Lean name found nowhere.

**Gate failures listed in the brief.** None.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 6.3: (P′)_p as 6.4(d) at 𝔽̄_p, a = V₁(S) | two points at distance ℓ; unit square | V₁ = ℓ, F = rank, ℓ·log₂ 2 = ℓ, a = ℓ > 0; V₁ = 2, side 2·log₂ √2 = 1, diagonal 2·log₂ 2^(√2/2) = √2 | agrees with the 6.1 Checks; a > 0 since F(E(2)) ≥ F(1) = 1 | as C01 |
| 6.4 Needs with 6.3 | section graph | 6.3 → {4.3, 6.1}; 6.1 → {1.2, 4.1, 4.2, 5.4}; no path back to 6.4 | no cycle (gate: 0 findings) | as C02 |
| 5.1 against OAI26 Proposition 3.3 | t = 1/2, wire ends (0,0)/(2,0) and (0,0)/(0,2), all legs to the same end | H(z) = √2 ≈ 1.414 ≤ (1/2)·2 + (1/2)·2 = 2; at t = 0, H(z) = H(x) on both sides | same inequality | locator added |
| 5.2 against OAI26 Theorem 5.3 | unit square; equilateral triangle of side 1; one point | W = per/2 = 2 = δ; W = 3/2 = δ; W = 0 = δ (OAI26 lines 1137, 1224) | W = V₁ on all three | locator added |
| 3.2 Check, count at one step | K = 1, w = 1000, D = 3 | k = 58; 9 + 166 = 175 ≤ 333; in general ⌊k/2D⌋ + ⌊w/2D⌋ ≤ 2⌊w/2D⌋ ≤ ⌊w/D⌋ for k ≤ w | true, and an instance of the route | C04 |
| 2.2 Check, library area | x = (1,0), y = (0,1), both pairings | library 2 and 0; signed area 1 and 0 | factor 2 on both; the statements are homogeneous | N03 |
| `exists_priceSystem_sharedBitPrice_eq` docstring | S = ∅, a point, the unit square | 0 = 0, 0 = 0, 2 = 2 | statement unchanged, docstring now matches it | N04 |
| addition 9.4, Needs with 9.3 | section graph of ArithmeticTensorPrices Layer 9 | 9.3 → {9.1, 9.2}; 9.2 → {8.1, 8.2, 8.4, 9.1}; no path to 9.4 | no cycle | N04 |
| RankTests bullet | its Euc(k) (its 4.1) against 6.4(c) | a price system on ℝ² over k with Euclidean wires, on both sides | the statement is true; only its place changed | C05 |
| Conventions: sections with no locator | every section heading | Locator line absent exactly at 1.3, 1.4, 5.3, 5.4, 6.2, 6.3, 6.4 | the sentence is accurate | N01 |

## For the maintainer

- **Lean name deleted.** `TauCetiRoadmap.PlanarPricesInPositiveCharacteristic.exists_spectralPoint_scale_mul_logb_eq_dist` is gone. `roadmaps grep` finds it on main in no roadmap and in no open roadmap pull request. A grep of the board's packages finds it nowhere outside this package's reports.
- **ArithmeticTensorPrices §9.4 after the port.** Once the unit is on main, the Needs lines of 1.4 and 5.1 can cite `ArithmeticTensorPrices §§8.4 and 9.4` and `ArithmeticTensorPrices §9.4`. ArithmeticTensorPrices then wants two sentences:
  - in its Layer 9 Dependencies: "9.4 uses 8.1–8.4, 9.3 and SpectralPointsOfPlacedTensors 1.3, 1.4, 4.1, 4.2 and 5.1";
  - in its Downstream consumers: an entry for this roadmap, naming its 1.4 and 5.1.
- **GaussianModelsFromPlanarPrices.** When it is packaged, it cites 5.1, 5.2 and ArithmeticTensorPrices §9.4 here and does not add 9.4 again.
- **Ownership.** No construction was added in this round: the edits add locators, clarifications and one Needs item. Ownership was not checked again beyond the search for the deleted name.
- **Untrusted text.** Neither review contains an instruction outside its findings. Their "For the human reviewers" sections were read and changed nothing.
