# FIX-DESIGN-ArithmeticTensorProductFormulaPartV~3

This round repairs the design after REV-DESIGN-ArithmeticTensorProductFormulaPartV~2 (head eec8a79). The review numbers its one finding F01 in its list and calls it R01 in its summary, so both names refer to the same finding. Files changed: `packages/ArithmeticTensorProductFormulaPartV/design/README.md` and `packages/ArithmeticTensorProductFormulaPartV/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Verified. In OAI26lib HeckeWeil/Flats/Paid.lean at commit 25d68c0 (lines 46–51 of the cached file), the constructor `mix` takes `{I : Type} [Fintype I]` and no `Nonempty I`. Its conclusion cost is `a + (8 * k * r) * Nat.clog 2 (Nat.card I)`, and `Nat.clog 2 0 = 0`. Views have finite support (ArithmeticTensorProductFormula §3.1(a)), so some r ≥ 0 is always admissible. So (mix) over I = ∅ pays the empty sum at every a, −5 included, with no premise.

Changed: 8.4 Check "Negative costs", old → new:
- Old: "every other rule … has a premise at a negative cost …; and these rules send a premise that is the zero function to the zero function".
- New, the reviewer's clause: (mix) over an empty index set has no premise and concludes with the empty sum, the zero function.
- New, a further clause: the old last sentence was also loose for (mix) over a nonempty I, since one zero summand does not make a sum zero. The induction now says that all premises of (mix) share the cost a, so every f_i is zero.
- New: the instance a = −5 is added.

Pattern: the route of 8.3(a), "Sums of N", now also says that for N = 0 the sum is the zero function, with the trace T = 0. Summed indices already treated an empty Y_i. No other induction over the rules appears in the README. plan.json 8.4 test `negativeCost` mirrors the change.

## C02 (correction) — applied differently

The review says the Needs of 3.1 and 4.1 wait for the units, and I agree. I checked a signed form in round 2: `CATZeroSpaces §5.3` and `§1.4` give UNRESOLVED at the design stage, so the Needs keep the layer form.

Applied: each unit text under "Sections this roadmap adds to CATZeroSpaces" (and its plan gap `detail`) now gives its needs line in CATZeroSpaces's form:
- §1.4: "1.3 (quadrilateral inequality)";
- §5.3: "1.3, 2.1; Tau Ceti `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.isGeodesicSegment_lineMap`, `TauCeti.IsGeodesicSegment.comp_isometry`; Mathlib `ProperSpace`, `IsCompact.exists_isMinOn`".

Disputed part: the review asks for §5.2 in the second unit's Needs. The route uses neither §5.2 nor anything from it. "For dim E = 1 this is §5.2" compares the two statements. A *Needs:* line holds prerequisites only, so §5.2 stays out. The text says so.

The code-span form of the formulas, and the contracts entry without the unit text, belong to the package stage, when the units are written.

## Small corrections and format notes

- **C01, applied.** Removed "(its Layer 5)", "(its Layer 1)" and "(its Layer 7)" from the opening sentences of 8.4, 9.4, 10.2 and 10.3, and from Scope and ownership. Each now names only the subject (certificates of an upper price, scales and errors, trips, fast functions/speed/trips). plan.json statements of 8.4, 9.4, 10.2 and 10.3 match. ArithmeticTensorProductFormulaPartIV's triage (board) numbers its filed text §§1–10 and says its design will renumber, which confirms the point.
- **N01, applied.** "Sections this roadmap adds to a roadmap on main" became "Sections this roadmap adds to CATZeroSpaces".

## Checks

Dependency check (`gate --candidate`):

```text
candidate: ArithmeticTensorProductFormulaPartV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 298 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorProductFormulaPartIII (#7833 at c84b58a); PlanarPricesInPositiveCharacteristic (#7654 at c4face1); ArithmeticTensorProductFormula (#7719 at d367250)
sections: 0 finding(s) against f2816f450a66 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

PlanarPricesInPositiveCharacteristic has a new head (c4face1, was 36ed10d). I reread its §1.2 (API "Pull-backs and multiples") and §4.2 (route steps 1 and 3) there. Both still state what 1.3 and 1.4 use.

- `validate_plan`: `[]`. Design summary: 10 layers, 33 targets, 70 tests, 2 gaps (2 for suppliers). plan.json round-trips at indent 1.
- `roadmaps resolve`: one lead, "CATZeroSpaces §5.3: CATZeroSpaces has no 5.3". That is the planned addition, as before. No Lean names were flagged.
- The resolver did not check Lean names outside TauCetiRoadmap on this host, so I grepped the pins for the four names new in the README:
  - `TauCeti.isGeodesicSegment_lineMap`: TauCeti/Topology/MetricSpace/Length.lean:436, namespace TauCeti;
  - `TauCeti.IsGeodesicSegment.comp_isometry`: same file, :325;
  - `IsCompact.exists_isMinOn`: Mathlib/Topology/Order/Compact.lean:255;
  - `ProperSpace`: Mathlib/Topology/MetricSpace/ProperSpace.lean.
- There is no `Suggested.lean` at the design stage, so nothing was elaborated and no `#check` pass applies.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.3 (route clause) | ArithmeticTensorProductFormulaPartIII §3.3 | yes (head c84b58a) | yes | (ii): Fold(s, W(s) + (\|s\| + 1)·c_C) for nonempty s and "every finite family", the empty family included |
| 8.3 | ArithmeticTensorProductFormula §§1.3, 2.3, 3.1, 3.2 | yes (head d367250) | yes | unchanged citations |
| 8.4 (Check) | ArithmeticTensorProductFormula §3.1 | yes | yes | (a): a view is nontrivial at finitely many points, so (mix) over I = ∅ admits some r |
| 9.4 (sentence) | ArithmeticTensorProductFormula §§2.2, 3.1; ArithmeticTensorPrices §3.1 | yes (main for ArithmeticTensorPrices) | yes | unchanged citations |
| CATZeroSpaces units (contracts) | CATZeroSpaces §§1.3, 2.1 | yes (main f2816f4) | yes | 1.3 quadrilateral inequality; 2.1 Busemann convexity; Layer 1 ends at 1.3 and Layer 5 at 5.2 |

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 8.4 Check, (mix) over I = ∅ | a = −5, any admissible r | cost −5 + 8k·r·⌈log₂ 0⌉ = −5 + 0 = −5; empty sum = 0 | zero function at −5, consistent with the claim | clause added |
| 8.4 Check, (mix) over nonempty I | \|I\| = 2, a = −1, r = 0; \|I\| = 1 | −1 + 8k·0·1 = −1: both f_i at −1, zero by induction, sum 0; \|I\| = 1: ⌈log₂ 1⌉ = 0, cost a | holds; "one zero premise" alone would not suffice (f_1 = 0, f_2 = 1 sums to 1) | wording tightened |
| 8.4 Check, (mul) | a = 1, b = −3 | a + b = −2 < 0, so b < 0, g = 0, f·g = 0 | holds | none |
| 8.4 Check, (place) | r = 2, a = −1 | r·a = −2; a < 0 ⇒ f = 0, still 0 on φ_*V | holds | none |
| 8.4 Check, (wires) | I = ∅; some Y_i = ∅ | Π over ∅ is one point, cost a; X × ∅ empty, sum over ∅ = 0, cost a + ‖p_i − q_i‖·0 | holds | none |
| 8.4 Check, (mono), (pull) | b ≥ a, b = −1 | a ≤ −1 < 0; 0∘s = 0 | holds | none |
| 8.3 route, N = 0 | a = −5 and a = 2 | sum 0, trace T = 0 of price −∞ ≤ a·ln 2; Fold bound a·ln 2 + w(s)·0 | holds | clause added |
| CATZeroSpaces §1.4 needs | ℤ/8, eighth roots | E(1) = 2 − √2 = 0.585786, E(2) = 2, E(0) = 0; 2 > 1.171573; 2 + 0 ≤ 2.343146 | example needs only 1.3 | needs line added |
| CATZeroSpaces §5.3 needs | route steps; B = 0 | (H1) 2.1; (H2) `dist_sq_le` via `comp_isometry`, `isGeodesicSegment_lineMap`; (H3) 1.3; ball of radius 2B compact in finite-dim E (`ProperSpace`), minimum by `IsCompact.exists_isMinOn`; B = 0: ball {0}, o = 0, D = 0 | §5.2 unused | needs line added, without §5.2 |

## Beyond the filed text

- The 8.4 Check "Negative costs" (outside the filed text) now has the empty-index case and the instance a = −5.
- The 8.3 route has the clause for N = 0.
- The CATZeroSpaces unit texts (supplier additions, outside the filed text) now give their needs lines.

## Doubts about the filed text

None new.

## For the maintainer

- No section id, Lean name or cited id changed.
- The sentences placing 8.4, 9.4, 10.2 and 10.3 in ArithmeticTensorProductFormulaPartIV now name subjects, not layers. When Part IV's design numbers its layers, nothing here needs to follow.
- At the package stage:
  - 3.1 and 4.1 (Needs and Dependencies) switch to `CATZeroSpaces §5.3` and `CATZeroSpaces §1.4`;
  - the two units are written as `###` headings with code-span formulas and the needs lines given here;
  - the contracts list the two sections without the unit text.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Layer 4 preamble (the eight rules "of Part IV §5") | 8.4 (Check "Negative costs" changed); the belonging sentence of 8.4 | corrected: F01 of REV-DESIGN-ArithmeticTensorProductFormulaPartV (round 1), as in the last repair. This round removes only the layer number from the belonging sentence (C01); the rules are unchanged |
| §8 | 8.3; route gains the N = 0 clause | same (statement unchanged; the route is the filed route with one degenerate case made explicit) |
| §9 (notation "With Part IV §§2(a), 7(b)") | 9.4 belonging sentence | corrected: F01 of round 1, carried; layer number removed (C01) |
| §10 ("scale (Part IV §1(a))", "trip (Part IV §7(d))", "large scales (Part IV §1(b))") | 10.2 and 10.3 belonging sentences | corrected: F01 of round 1, carried; layer numbers removed (C01) |
| Owned elsewhere (Part IV) | Scope and ownership | corrected: F01 of round 1, carried; layer numbers removed (C01) |
