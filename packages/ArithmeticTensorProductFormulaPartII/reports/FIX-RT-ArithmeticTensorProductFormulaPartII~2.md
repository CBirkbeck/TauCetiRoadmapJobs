# FIX-RT-ArithmeticTensorProductFormulaPartII~2: repair of red-team round 2

Reviews: RT-ArithmeticTensorProductFormulaPartII~2a (accepted; C01, C02, N01, N02) and RT-ArithmeticTensorProductFormulaPartII~2b (needs_changes; F01, C01, C02, N01). One finding in all: ~2b/F01. Only `README.md` changed; `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, the two units and `design/plan.json` are unchanged.

## RT-ArithmeticTensorProductFormulaPartII~2b/F01 (P2) — applied

Verified. ArithmeticTensorProductFormulaPartIII §6.1(a), at the head of its open pull request (da1e5c2), has the same class hypotheses (closed, pull-backs and positive multiples, insertion at every fraction, the two laws of ArithmeticTensorPricesPartII §6.1), the same fraction convention (d(o, x) = t·d(x, y), d(o, y) = (1 − t)·d(x, y), which is this README's d(x, o) = t·d(x, y), d(o, y) = (1 − t)·d(x, y)) and the same inequality. It cites nothing of this roadmap on a Needs line, so the new edge closes no cycle.

Direction. The local `merge-order/ORDER.txt` does not list Part III, but the board's `origin/main` merge order does, before this roadmap (position 525 against 527, inserted by "Merge order: insert ArithmeticTensorProductFormulaPartIII after its last supplier"). So Part III is the earlier owner and this roadmap cites it. That also matches Part III's own text, which calls this roadmap "the later part".

Old → new: 4.5(f) said "Let 𝒞 … Then d(o, z)² ≤ …", stated here, with its proof cited from ArithmeticTensorPricesPartII §6.2, step 2. It now reads "The CN inequality for classes of pseudometrics, cited from ArithmeticTensorProductFormulaPartIII §6.1(a)", with the class, the convention and the inequality described. The label (f), the Checks and the proof route stay.

The same change was made everywhere else it applies:
- the 4.5 Needs line and the Layer 4 Dependencies gain ArithmeticTensorProductFormulaPartIII §6.1, and the 4.5 Status names both sources;
- the opening paragraph of 4.5;
- the Conventions: the *cited* status, and the clause-label note on 4.5(f);
- the Summary sentence on suppliers;
- the three sentences of Scope and ownership (owner, "not an addition", "cites, and does not restate");
- the supplier contracts: a new `### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII`, and the ArithmeticTensorPricesPartII §6.2 entry.

The route of 4.6 is unchanged: it applies (f) on {a, b, m, z}, and the cited clause has exactly those hypotheses.

## RT-ArithmeticTensorProductFormulaPartII~2b/C02 (small correction) — applied differently

The remark is out of date as the review says, but part of the proposed sentence is false.

Old → new: "three cases …, all at the trivial absolute value … stated here and nowhere else" → "three cases … at the trivial absolute value", followed by a paragraph saying:
- ArithmeticTensorProductFormulaPartIII §§3.2(i), 3.3(ii) state both laws at every tariff, for functions obeying the other laws (law (6) included), folding at rate + |s|·c_C;
- at nonarchimedean tariffs these are flag-on crude prices and the laws agree;
- with the tariff's flag on they reach the ℓ² size, which is no crude price;
- here no law (6) is assumed.

Where the proposal is wrong.
- It says that "the flag off (ℓ¹ row sums) at any absolute value, which no tariff has". At the tariff (|·|^(1/2), flag on, scale 2) on ℚ, ‖x‖_C² = Σ_i |x_i| = ‖x‖₁ and ‖A‖_op² = ‖A‖_(1→1). So that tariff's law (4) is monotonicity, at cost ln‖A‖_(1→1), under the kernels with Σ_y |f(x, y)| ≤ 1 for every x: the flag-off bound of 3.3. The ℓ¹ crude price ln‖T‖₁ = 2·ln‖T‖_C obeys laws (1)–(4) there, and law (6) with W = 0, since ℓ¹ ignores the layout.
- A flag-on crude price is also a flag-off one, since a row-sum bound implies the entry bound.
- The ℓ² size at the 2-adic absolute value, a function at the flag-on tariff of scale 1, is a flag-off crude price: Σ_y v(Σ_x T_x f(x, y))² ≤ Σ_x v(T_x)²·(Σ_y v(f(x, y)))², and (5′) holds with c_s = (1/2)·ln 2.

So "which no tariff has", "which no crude price has" and "neither contains the other", read as classes of functions, are not safe, and the README does not say them. It claims only what was checked: the agreement at nonarchimedean tariffs, and one function that Part III reaches and that is no crude price.

The same comparison was added under "Cases elsewhere in the tree" ("elsewhere the two statements assume different laws"). That list's closing sentence now reads "These citations are comparisons, not needs", since Part III is also a supplier (4.5).

## RT-ArithmeticTensorProductFormulaPartII~2a/N01 (note) — disputed

The note asks for the plain citations "StandardDistributions §11.6" and "§3.11" on the Needs lines, and for the units in the supplier contracts to shrink to one line each, "once the units stand in StandardDistributions". They do not stand there yet: they are this package's additions, which the worker applies at the port.
- An id that only `additions.json` adds is UNRESOLVED on a package Needs line for the section check. The resolver at this head still reports both ids as "found nowhere" (main and #5447). So on Needs lines the layer form with the title must stay.
- The full unit under `## Exact supplier contracts` is what lets a reader of this package check what is assumed of a section that does not yet exist.

No change.

## Other small corrections and notes

- **~2a/C01 and ~2b/C01** (downstream consumers and later parts). The consumers named under Downstream consumers are now marked as planned ("The consumers below are planned"; "is to use"), and the Summary says "are planned to state" and "the planned later parts … are to build / construct".
  - The false entry "ArithmeticTensorProductFormulaPartIII uses Layers 3 and 4" is replaced by a sentence saying what Part III does: it comes before this roadmap and cites none of its sections, it supplies the clause cited in 4.5, and its §§3.2(i), 3.3(ii) are compared with 3.4.
  - In Scope and ownership, "Parts III–X" is split. Flats, anchors and thermal families are owned by Part III (its Layers 1, 2, 4–7 and 14, as its "Owned here" list says). The existence of flats in dimension ≥ 3, the classes of the induction, the press, speed, the diagonal step, reduction, modular prices and stars are left to the planned Parts IV–X, and the packet calculus to the planned later parts of PressureLawsAndTaggedPackets.
- **~2a/C02** (needs lines).
  - 4.2 now needs ArithmeticTensorPricesPartII §§1.1 and 6.1. The exterior decomposition of a doubled wire is step 3 of the route of §1.1 there, read at #6991, 571f6d5.
  - 4.4 now needs ArithmeticTensorPrices §8.3 (flexible prices, main).
  - The Layer 4 Dependencies paragraph and the supplier-contract entries ArithmeticTensorPrices §8.3 "(3.2, 4.4)" and ArithmeticTensorPricesPartII §1.1 "(4.2)" were updated to match.
- **~2a/N02** (a Check for 2.1(a)). Added *The constant of β* to 2.1. For a radial density β on ℝ³, the half-space mass satisfies m″(a) = 2π·a·β(a). With m(a) = 1/(e^a − 1), both sides are cosh(a/2)/(4·sinh³(a/2)), and 4π in place of 8π doubles the right side. Values computed at a = 0.5, 1 and 2: 15.995915, 1.992295 and 0.237680 on both sides.
- **~2b/N01** (placement of the §3.11 unit). The note asks for no change and says that the placement stands as filed. The plan's gap puts the unit in StandardDistributions Layer 3, so it stays there; see the maintainer notes.

## Checks

Dependency check (as given in the brief):

```text
depcheck: 77 roadmaps, 276 edges, 0 problem(s)
```

That is the final run. An earlier run in this round, against the open-PR index of 07:17, gave "75 roadmaps, 263 edges, 0 problem(s)", against 262 edges for the pre-edit README. So the new edge to ArithmeticTensorProductFormulaPartIII is counted, and no run shows an UPWARD, CYCLE or `moved:` line. A run against a scratch copy of the board's `origin/main` merge order (which lists Part III at position 525, before this roadmap at 527) also gave 0 problems.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at d367250); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorProductFormulaPartIII (#7833 at da1e5c2); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 65feb4bf74f9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Elaboration: `lake env lean packages/ArithmeticTensorProductFormulaPartII/Suggested.lean`, run from the content checkout: exit 0, 0 errors, 10 warnings "declaration uses `sorry`" (the ten theorems). The file is unchanged.

`#check @name`: all 44 declarations were checked in one scratch file. All elaborate, and the types are those of `signatures.md`. No binder changed, since the file is unchanged. The README statements behind `price_dist_sq_le_of_between` (4.6(c)) and `crudePrice_fold` / `crudePrice_direct` (3.4) are unchanged: only their citations and comparisons changed.

Citations (`roadmaps resolve`): only StandardDistributions §11.6 and §3.11, this package's two additions, are found nowhere. ArithmeticTensorProductFormulaPartIII §§3.2, 3.3 and 6.1 resolve.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.5 | ArithmeticTensorProductFormulaPartIII §6.1 | yes, #7833 at da1e5c2 | yes | clause (a): same four class properties, same fraction convention, same inequality, for every z ∈ I |
| 4.5 | ArithmeticTensorPricesPartII §6.1 | yes, #6991 | yes | the two laws in the class hypothesis |
| 4.5 | ArithmeticTensorPricesPartII §6.2 | yes, #6991 | yes | the class; step 2 of its route is the proof |
| 4.5 | CATZeroSpaces §§1.1 and 6.2 | yes, main | yes | the CN inequality at t = 1/2; normed CAT(0) spaces are inner product spaces (step 1 of the cited route) |
| 4.2 | ArithmeticTensorPricesPartII §1.1 | yes, #6991 | yes, in its route | step 3: "the exterior decomposition of the doubled wire into two cut summands" |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes, #6991 | yes | unchanged |
| 4.4 | ArithmeticTensorPrices §8.3 | yes, main | yes | flexible prices for a nonarchimedean v |
| 3.4 (comparison) | ArithmeticTensorProductFormulaPartIII §§3.2(i), 3.3(ii) | yes, #7833 | — | not a need; Split and Fold from Crude at every tariff, and Fold for prices at their rate |

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 4.5(f) as cited | the three Checks; t = 0 | Euclidean: 1 = (1/2)·2 + (1/2)·2 − (1/4)·4 = 1; tripod: 1 ≤ 3; ℓ∞: 4 ≤ 0 fails; t = 0: d(o, x) = 0, so d(o, z) = d(x, z) and both sides equal d(x, z)² | true of Part III §6.1(a) | none |
| 4.5 fraction convention against Part III | o at fraction t between x and y | here d(x, o) = t·d(x, y), d(o, y) = (1 − t)·d(x, y); there d(o, x) = t·d(x, y), d(o, y) = (1 − t)·d(x, y) | same | none |
| 3.4 remark: agreement at a nonarchimedean tariff | entry size at the 3-adic tariff of scale 1, s = {a} | Part III: ρ = 0, c_C = 0, Fold({a}, 0); here: crude price of charge 1, flag on, w_P({a}) = 0 by 3.3(ii), (iii) at width 0 | same law (the ultrametric inequality) | none |
| 3.4 remark: Part III reaches functions that are no crude price | ℓ² size ln‖T‖₂ on ℚ, usual absolute value; it obeys laws (1)–(4) at (usual, on, 1) and law (6) with W = 0 | kernel with entries 1 from the one-point layout to atom_a(2) (flag-on bound): 0 → ln √2 ≈ 0.346574; kernel with entries 1 from atom_a(2) to the one-point layout (flag-off bound): ln √2 → ln 2 ≈ 0.693147 | no crude price of either flag | stated |
| draft wording "a bound no tariff uses" (and the review's "which no tariff has") | tariff (|·|^(1/2), on, 2) on ℚ | ‖x‖_C² = ‖x‖₁; ‖A‖_op² = ‖A‖_(1→1), the largest column sum; ℓ¹ = 2·ln‖·‖_C | false: that tariff's law (4) is the flag-off bound | wording withdrawn |
| draft wording "flag-on tariffs there only" | ℓ² size at the 2-adic absolute value, tariff flag on, λ = 1 | Σ_y v(U_y)² ≤ Σ_x v(T_x)²·(Σ_y v(f(x, y)))² ≤ Σ_x v(T_x)² under row-sum kernels; (5′) with c_s = (1/2)·ln 2 | false: a flag-off crude price that is also a function at a flag-on tariff | wording withdrawn |
| 2.1 Check *The constant of β* | a = 0.5, 1, 2; β(1) against Σ n²e^(−n)/(2π) | m″(a) = 15.995915, 1.992295, 0.237680; 2π·a·β(a) the same; β(1) = 0.317084 both ways; with 4π, 3.984590 at a = 1 | true; separates 8π from 4π | added |
| 4.2 Needs + ArithmeticTensorPricesPartII §1.1 | cycle | §1.1 there needs ArithmeticTensorPrices and SpectralPointsOfPlacedTensors only | no cycle | added |
| 4.4 Needs + ArithmeticTensorPrices §8.3 | cycle | §8.3 on main needs its 8.2 and SpectralPointsOfPlacedTensors 1.3 | no cycle | added |
| Scope: Part III owns flats, anchors, thermal families | Part III "Owned here" | Layer 1 thermal families, Layer 2 flats, Layers 4–7 anchors, Layers 9–14 thermal families from an anchor | agrees | reworded |

## Filed text

| Filed section (board issue 40700) | Where now | Result |
| --- | --- | --- |
| §2 | 2.1 | same; one Check added (~2a/N02) |
| §3 | 3.4 and its remark | statements same. The filed remark "they are stated here and nowhere else" is `corrected: RT-ArithmeticTensorProductFormulaPartII~2b/C02`: ArithmeticTensorProductFormulaPartIII §§3.2(i), 3.3(ii) now state the two laws at every tariff. The remark now names them, says where the two agree, and keeps "(v) uses them at nontrivial v". |
| §4 | 4.2, 4.4, 4.5, 4.6 | statements same. The filed addition to ArithmeticTensorPricesPartII §6.2 (its route step 2 as a statement) is `cited: ArithmeticTensorProductFormulaPartIII §6.1(a)`, which states it in the same words of mathematics, with the same placement after ArithmeticTensorPricesPartII §6.2. It differs only in adding that the wire pseudometrics of dual-test prices form such a class. Needs of 4.2 and 4.4 gain ArithmeticTensorPricesPartII §1.1 and ArithmeticTensorPrices §8.3 (~2a/C02). |

The earlier correction F02 (6.3(c), f(1) = 1) is untouched and stays `corrected: F02`.

## Beyond the filed text

- The Check *The constant of β* in 2.1.
- The comparison of 3.4 with ArithmeticTensorProductFormulaPartIII §§3.2(i), 3.3(ii), in 3.4 and under "Cases elsewhere in the tree".
- The supplier subsection for ArithmeticTensorProductFormulaPartIII.

## For the maintainer

- **New dependency.** This roadmap now cites ArithmeticTensorProductFormulaPartIII (open roadmap pull request #7833, head da1e5c2) for 4.5(f), so that roadmap must reach main first.
  - The board's `origin/main` merge order already has it before this one (525 against 527). The `merge-order/ORDER.txt` of this branch predates that insertion, which is why the brief's list of earlier roadmaps lacks it.
  - The ids cited are Part III §6.1(a), as a need, and §§3.2(i), 3.3(ii), as comparisons. The overlaps report lists no open pull request that drops them.
- **Ownership.** Before this round the CN clause for classes of pseudometrics had two statements, Part III §6.1(a) and this 4.5(f). It now has one owner, Part III, which places it after ArithmeticTensorPricesPartII §6.2. The planned Parts V and VI, which are to cite "§4(f)", reach the same clause through this citation. They could cite Part III §6.1(a) directly.
- **Part III's text agrees.** It calls this roadmap "the later part" and states its recognition law at every tariff with a pointer to the crude prices here. Nothing in Part III needs to change.
- **~2b/N01.** A reviewer of StandardDistributions may prefer the Laplace-as-mixture unit at the end of its Layer 4 (relations among laws) rather than Layer 3. The plan's gap and the filed text put it in Layer 3, so it stays there. Moving it is a decision on the supplier's organisation, not a defect here.
- No Lean name changed, so no other roadmap's citation of a name of this one changes. No local path or source line number was written into the roadmap.
- Ownership against open pull requests was checked in the listed sibling checkouts: ArithmeticTensorProductFormulaPartIII, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormula, PlanarPricesInPositiveCharacteristic, SpectralPointsOfPlacedTensors and PressureLawsAndTaggedPackets.

## Doubts about the filed text

None beyond the corrected remark of §3, which was true when filed.
