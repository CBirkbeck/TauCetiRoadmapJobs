# FIX-RT-ArithmeticTensorProductFormulaPartII~1

Repair of red-team round 1, passes a and b. The two reviews raise two findings, both in pass b and both in the route of 4.6. They also raise four small corrections and four format notes, two of which overlap. Every finding was checked against the library files the README cites: OAI26lib RankCircuits/PriceGeometry/Assembly.lean, Compact.lean and Landscape.lean, and RankCircuits/Bose/Digit.lean. Both findings are right and are applied. Only `README.md` changed.

## RT-ArithmeticTensorProductFormulaPartII~1b/F01 (P2) — applied

Old: in the route of 4.6, the members of the closed class satisfy the laws "by 4.2(b), which are closed conditions".

New:
- 4.2(b) gains a second sentence: both laws hold for every entry-wise limit, along an ultrafilter, of pair distances of prices on S, where the field, the absolute value and the width may vary.
- The *Limits* bullet of the route of 4.2 now explains why closedness fails, and gives the robust landscape argument the library uses.
- 4.2 gains a Check: Busemann convexity is not a closed condition.
- The bullet in 4.6 now cites the second sentence of 4.2(b).

Evidence. The witness holds. Take the d_n on p, m, p′, m′ with sides 1 and diagonals 2 − 1/n. Every triangle inequality among three distinct points is strict, so no point lies at a fraction t ∈ (0, 1) between two distinct points, and d_n is Busemann convex. The limit is the ℓ¹ square, which fails: 2 ≤ 0. The library does not argue by closedness either. `knot_convex` (OAI26lib PriceGeometry/Assembly.lean line 65 ff.) obtains η from `landscape` (Landscape.lean line 162) for legs that are `Near` fraction t, and lets the tables converge. `convex` and `laws` (lines 111, 144) follow for every member of `closure (raw S)`. The filed route of §4(b) says the same: "Assembly.lean:61–158 carries both laws to limits of distances".

## RT-ArithmeticTensorProductFormulaPartII~1b/F02 (P2) — applied

Old: in 4.6, the class "allows insertion by 4.4(d), passed to the closure through 4.3(e)". The *Needs* line was §§4.1–4.5, and the Layer 4 Dependencies said "4.6 needs 4.1–4.5".

New:
- Insertion for a limit d of tables d_n now goes as follows. Extend each d_n by 4.4(d) to e_n. The bound e_n(∗, x) ≤ t·d_n(a, b) + d_n(a, x) holds. A convergent subsequence then has a limit with the same two fractions (Assembly.lean, insert_cl).
- 4.3 leaves the *Needs* line of 4.6 and the Layer 4 Dependencies, which now read "4.6 needs 4.1, 4.2, 4.4 and 4.5".

Evidence. 4.3(e) fixes one v (and so one K). The class ranges over all fields, and its closure under positive multiples itself moves v to v^r (4.1(a)). `insert_cl` (Assembly.lean line 177) bounds the extended tables in a compact interval and takes an ultrafilter limit; it does not use `compact`. The bound is the triangle inequality through a, together with e_n(a, ∗) = t·d_n(a, b).

The class's insertion property was checked against ArithmeticTensorPricesPartII §6.2 at its open head. That section asks for closedness in each ℝ^(I×I), and for a member on I ⊔ {∗} that restricts to d with the two fractions; this is what the repaired route gives.

The same bullet list now also says that pull-backs and positive multiples pass to limits because they are continuous in the table. This is the same pattern: passing a property to the closure.

Other occurrences checked:
- The two uses of 4.3(e) in the route of 4.4 keep one v and one P, so 4.3(e) applies there. They are unchanged.
- The remark after 7.3 that the distances of an air are limits of price tables, to which 4.6's route applies, is consistent with the repaired route.

## Small corrections and format notes

All are applied; none is disputed.

- **~1a/C01 and ~1b/C01, needs lines.** Merged as follows; the Dependencies paragraphs of Layers 1, 2, 3 and 8 changed to match.
  - 1.4 → §§1.1, 1.2 and 1.3 (the route of (c) uses Θ).
  - 2.1 → §§1.1, 1.3, 1.4 and 1.5. The prose list of inputs of 2.1 now names "the mixtures of 1.1, 1.3(b)".
  - 3.3 → §§3.1 and 3.2.
  - 8.2 → §§3.3, 3.5, 5.2, 6.3, 6.4, 6.7 and 8.1. Two route sentences now name the inputs: the label price is "3.3(ii) through 3.5(v)", and prices add on products (6.3(a)). A new bullet says that the two comparisons use the rules of 6.3 and the degeneration 5.2(d). This was checked against Digit.lean: `thick_eq` uses `price_prod` and `val_label_soft`, and `thin_le` and `thick_le` use `sector_le_deg_zero` and `bill_pi_le`.
  - All added ids are earlier sections; the section check reports nothing.
- **~1a/C02, Check of 4.3.** It now takes integers i ≥ 1 and a nonprincipal ultrafilter: i·ln 2 → +∞. A sentence notes that a principal ultrafilter satisfies the bound.
- **~1b/C02, route of 4.3.** Law (1) is now carried by the entry bound P_i(L, T) ≥ ln max_x v(T(x)), which is uniform in i because v is fixed.
  - This is applied with a derivation instead of a new need: restriction to one entry (law (4)), law (3), and the value 0 of the scalar 1 (laws (1) and (2)).
  - It is named as the entry bound of ArithmeticTensorPrices §9.1 in nats, so the *Needs* line of 4.3 is unchanged.
- **~1a/N01 and ~1b/N02, the seventeen Lean names.** One sentence added to *Lean statements* names all seventeen, each with its section. A script check finds every declaration of `Suggested.lean` backticked in the README.
- **~1a/N02, the Summary.** It no longer says "restating the formal library behind the tensor chapter". It now says "on the tensor geometry that a machine-written manuscript … and its formal library use".
- **~1b/N01, Scope and ownership.** The sentence on ArithmeticTensorPricesPartII's publication state is removed. The text now reads "As a statement it belongs in ArithmeticTensorPricesPartII Layer 6, after §6.2; 4.5 states it here in that layer's generality …".

## The adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 4.2(b), limit sentence | principal ultrafilter; one site; t = 0; the d_n of the new Check | limit = d_i, a price table; all distances 0; d(z, Z) = d(x, X) ≤ 1·d(x, X); d_n Busemann convex, limit 2 ≤ 0 fails, so only finitely many d_n are price tables | true; consistent with 4.2 Checks | added |
| 4.2 Check, non-closedness | n = 1 (all distances 1); n = 2 (diagonals 1.5); limit | 1 + 1 > 1, 1 + 1 > 1.5, 1 + 1.5 > 1, so all strict; at the limit d(m, m′) = 2 against (1/2)·0 + (1/2)·0 = 0 | true | added |
| 4.2 route, robust step | the d_n with legs p, m, p′ and p, m′, p′ at t = 1/2 | d_n(p, m) − (1/2)·d_n(p, p′) = 1/(2n) → 0, so the legs are at fraction 1/2 up to η for large n, while d_n(m, m′) → 2 | consistent: such d_n cannot be price tables | route rewritten |
| 4.3 route, entry bound | entry size at W = 0, 3-adic, T = (3, 9); cut price at trivial v; values −i | equality, ln(1/3) ≈ −1.098612 on both sides; g·ln rank ≥ 0 = ln 1; −i < ln max v(T(x)) for large i, so excluded | true | route completed |
| 4.3 Check | nonprincipal u on i ≥ 1; principal at i = 3 | i·ln 2 → +∞; bound C = 3, limit 3·ln 2 ≈ 2.079442 | true | Check made exact |
| 4.6 route, insertion in the closure | Euclidean plane a = (0, 0), b = (2, 0), t = 1/2, x = (0, 2); t = 0 | e(∗, x) = √5 ≈ 2.236068 ≤ 1 + 2 = 3; e(∗, x) = d(a, x) ≤ 0 + d(a, x) | true | route rewritten |
| 8.2 needs | F = ∅, F = {r} (8.2 Checks) | statement unchanged; thermal value 0 on both sides | true | needs only |

## Checks

`Suggested.lean` is unchanged by this repair. Elaborating it with `lake env lean` from the content checkout exits 0. It reports ten `declaration uses sorry` warnings, at lines 92, 102, 113, 141, 245, 254, 305, 410, 431 and 451: the ten headline theorems. There are no errors. The elaborated signatures supplied with the head (`signatures.md`, 44 declarations) were compared with the README statements of the changed sections. No README statement whose Lean form exists changed: 4.2(b) has no Lean declaration, and 4.6(c) is unchanged. So no `#check` file was needed.

Dependency check:

```text
depcheck: 74 roadmaps, 267 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at d367250); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 320ecc716bb8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.3 | ArithmeticTensorPrices §9.1 (in prose, as the same bound) | yes, main | yes | "For every T, F(T) ≥ e_v(T)" for flexible prices, in bits; the route derives it from the laws of 3.2(b), so it is no need |
| 4.6 | ArithmeticTensorPricesPartII §6.2 | yes, open head | yes | closedness in ℝ^(I×I) and insertion as used |
| 8.2 | ArithmeticInterpolationDeterminants §§1.1 and 1.3 | yes, main | yes | unchanged |

Ownership: a search of the open roadmaps and main for Busemann convexity under limits or closures found no other owner of the limit sentence of 4.2(b). It belongs to Layer 4, which this roadmap owns.

## For the maintainer

- No name changed. No section id changed, and none was added or removed. The clause 4.2(b) keeps its label and gains a sentence; ArithmeticTensorProductFormulaPartX and PressureLawsAndTaggedPacketsPartII, which cite 4.2(b), lose nothing.
- 4.6 no longer needs 4.3. 4.3(e) is still used by 4.4 and cited by ArithmeticTensorProductFormulaPartX.
- `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the two additions are unchanged.

## Filed text

| Filed section (board issue 40700) | Where now | Result |
| --- | --- | --- |
| §1 | 1.4 | same; *Needs* line and Dependencies add 1.2 |
| §2 | 2.1 | same; *Needs* line, Dependencies and the list of inputs add 1.1 and 1.3 |
| §3 | 3.3 | same; *Needs* line and Dependencies add 3.2 |
| §4 | 4.2(b), 4.3, 4.6 | same statements. 4.2(b) keeps the filed sentence and gains a second sentence, the limit form that the filed route of (b) gives ("carries both laws to limits of distances, as (c) needs"). The route of 4.6 now follows the filed route of (c) ("with insertion by (d) and the laws by (b)") with the passage to the closure made exact. The route of 4.3 completes the filed "the laws are closed conditions" for law (1). |
| §8 | 8.2 | same; *Needs* line, Dependencies and two route sentences name 3.5, 5.2 and 6.3 |

The earlier correction F02 (6.3(c), f(1) = 1) is untouched and stays `corrected: F02`.

## Beyond the filed text

- The second sentence of 4.2(b): the wire laws for ultrafilter limits of pair distances of prices over varying fields, absolute values and widths.
- The Check of 4.2 showing that Busemann convexity is not a closed condition.
- The entry-bound step in the route of 4.3, and the step in the route of 4.6 that passes insertion to the closure.
