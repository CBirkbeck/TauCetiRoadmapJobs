# FIX-DESIGN-EllipticCurveEnvironmentsPartIII~2

Repair of the design (`packages/EllipticCurveEnvironmentsPartIII/design/README.md`, `design/plan.json`)
against the review REV-DESIGN-EllipticCurveEnvironmentsPartIII (codex, head 8335408): two findings
(F01, F02, both P2) and one small correction (C01). All three were verified and applied. No statement
of a theorem changed. One sentence of a route and one parenthesis of 1.1a changed, two Checks were
added and one relabelled. `sources.toml` is unchanged.

## F01 (P2) — applied

Change (1.1a, definition of t): "at the points of order 2, where ρ = 1" → "at the nonzero points with y(P) = 0, where |x(P)| ≤ 1 …, so that ρ(P) = 1 …; in characteristic 2 these need not be the points of order 2". Check relabelled "Points with y = 0"; characteristic-2 Check and plan test added.

Evidence. The finding is right. Over K = 𝔽₂((u)), |u| = 1/2, with a = b = 0, the point P = (u⁻², u⁻³)
satisfies y² = u⁻⁶ = x³. It is nonsingular in Mathlib's sense: `WeierstrassCurve.Affine.nonsingular_iff'`
(Mathlib `AlgebraicGeometry/EllipticCurve/Affine/Basic.lean` line 214, at the pin) asks for
a₁y − (3x² + 2a₂x + a₄) ≠ 0 or 2y + a₁x + a₃ ≠ 0, and the first is −3u⁻⁴ = u⁻⁴ ≠ 0 in characteristic 2.
`negY` (`Affine/Formula.lean` line 120) is −y − a₁x − a₃ = −y = y, and `neg_some` (`Affine/Point.lean`
line 637) gives −P = P. So 2P = 0, P ≠ 0, y(P) ≠ 0, ρ(P) = max(1, 4)^(−1/2) = 1/2 and t(P) = u. The old
parenthesis said that the points of order 2 are where t is read as 0 and that ρ = 1 there. Both claims are
false here.

The true statement behind the parenthesis concerns the points with y = 0. Take such a point with
x³ + ax + b = 0. If |x| > 1, then |ax| ≤ |x| < |x|³ and |b| ≤ 1 < |x|³, so |ax + b| < |x³|, which is a
contradiction. So |x| ≤ 1 and ρ = 1. Clauses (a)–(c) read t only at points with ρ < 1 (in (b), ρ(P + Q) ≤ r
< 1; in (c), ρ(nP) ≤ ρ(P) < 1), and those points are 0 or have y ≠ 0. The theorem keeps characteristic 2
and singular curves, as the review asks. At the example, (a) holds (|t| = 1/2 = ρ). (d) and (e) say
nothing for n = 2, since |2| = 0. The second clause of (f) with p = 2 reads 0 ≤ 1/16, which is true.

## F02 (P2) — applied

Change (1.1a route): "Hence t(P) + t(Q) − t(P + Q) = −(2amτ − 3bm²)/(yvY)" → "Hence, when y, v and Y are all nonzero, …"; (b) adds "so y, v and Y are nonzero and the quotient form of the key identity applies". New Check and plan test `quotient_needs_nonzero_y`.

Evidence. The finding is right. Over ℚ₅, take y² = x³ + 3x (Mathlib's Δ = −16·(4·27) = −1728 ≠ 0,
|3|₅ = 1), P = (0, 0) and Q = (1, 2) (4 = 1 + 3). Then m = 2, τ = 0, X = 4 − 0 − 1 = 3 and
Y = 2(0 − 3) − 0 = −6, and (3, −6) lies on the curve (36 = 27 + 9). All three points are nonzero. The
polynomial identity reads 0 = 0. The left side of the quotient form is 0 + 1/2 − (−1/2) = 1, and its
denominator yvY is 0. So the old sentence was false under its stated assumptions. The polynomial
identity itself is unconditional and stays.

The only use of the quotient form is (b). There all three points are nonzero with ρ ≤ r < 1, so
|x|, |u|, |X| ≥ r⁻² > 1 and |y|² = |x|³ > 1 (and likewise for v and Y), so the denominators are nonzero.
The new clause says this where the route uses it. The counterexample has ρ = 1 at all three points
(|0|, |1|, |3|₅ ≤ 1), so it does not contradict (b). The same sentence is in the filed §1 route. The row
under "Filed text" records the correction.

## C01 (small correction) — applied

Change (README 1.3, second Check): "The first statement of (a) by roots of unity" → "The first statement
of (a) by rational powers of an element of absolute value greater than 1". The argument after the label is
unchanged. The n-th roots of c^m have absolute value |c|_w^(m/n), and for |c|_w > 1 these values are dense
in (0, ∞). Roots of unity all have absolute value 1, so the old label was wrong. The filed §3(a) parenthesis
has the same argument with no such label.

## Pattern search

- *Order-2 points identified with y = 0.* I searched README and plan.json for "order 2", "2P = 0",
  "two-torsion" and "2-torsion". Apart from 1.1a, the only hits are 3.12 ("∂_y(P) = 0 if and only if
  2P = 0") and its route. These hold in every characteristic: ∂_y(P) = y(P) − y(−P), and on a curve with
  a₁ = a₃ = 0 in characteristic 2 both sides hold at every point. 1.1 (over ℂ, characteristic 0) does not
  state the identification. The plan test `two_torsion` carried the same false reading and was restated as
  `zero_y`.
- *Quotients without nonzero denominators.* I searched README for "/(" and every route division. The 1.1
  Check on y² = x³ + 17 divides by 3·4·(−9) ≠ 0. 3.12 divides by x(P) − x(Q) only under x(P) ≠ x(Q).
  2.9(e) records that the x_i are nonzero (take g = 1). The plan's "key identity" lemma is the polynomial
  form. Nothing else needed a change.
- *"Roots of unity" used for density.* The other hits (the 1.4(a) route, the Layer 1 Examples, the
  comparison with OAI26BSD §3.2.2, the scope paragraph, the RestrictedPowerSeries comparison) use roots of
  unity for averaging or the Gauss norm, where they are correct.

## Checks

Plan validation (`validate_plan`): `[]`. `design_summary`: "design of EllipticCurveEnvironmentsPartIII:
4 layers, 18 targets, 44 tests, 0 gaps". The two new 1.1a tests bring the count from 42 to 44.

Dependency check (`gate --candidate … --only EllipticCurveEnvironmentsPartIII`):

```
candidate: EllipticCurveEnvironmentsPartIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 958 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections …`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RankAndOrderOfVanishing (#7620 at 12317da); ZerosOfEllipticLFunctions (#7622 at a88d793)
sections: 0 finding(s) against 432677686cec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No `Suggested.lean` exists at the design stage, so no `#check` probe applies. No *Needs:* line, citation
or supplier changed.

## Adversarial pass (changed and added text)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1a parenthesis: y(P) = 0, P ≠ 0 ⇒ \|x(P)\| ≤ 1, ρ = 1 | general \|x\| > 1; (0, 0) on y² = x³ + 3x over ℚ₅; char 2, y² = x³ + 1 over 𝔽₂((u)) at (1, 0) | \|x\| > 1: \|ax + b\| ≤ \|x\| < \|x\|³; (0, 0): \|x\| = 0, ρ = 1; (1, 0): 1³ + 1 = 0 in characteristic 2, so y = 0, \|x\| = 1, ρ = 1 | true in every characteristic | parenthesis rewritten |
| 1.1a old parenthesis: order 2 ⇒ ρ = 1 | char 2, y² = x³, P = (u⁻², u⁻³) | y² = x³ = u⁻⁶; ∂_x = −3u⁻⁴ = u⁻⁴ ≠ 0; −y = y so 2P = 0; ρ = 4^(−1/2) = 1/2, \|t\| = \|u\| = 1/2 | false | negative Check added |
| 1.1a (a), (d)–(f) at the char-2 point | n = 1, 2, 3; p = 2 | (a) \|t\| = 1/2 = ρ; (d) n = 2: \|2\| = 0, so ρ⁴ < 0 is impossible; n = 3: 3P = P, ρ unchanged; (e) n odd: nP = P ≠ 0, so no nonzero P with nP = 0; (f) 0 ≤ 1/16 | consistent | none |
| 1.1a (b), (c) at the char-2 point | Q = P; n = 2, 3 | t(P) + t(P) − t(0) = 2u = 0; \|2t(P) − t(0)\| = 0; \|3t(P) − t(P)\| = \|2u\| = 0 | consistent | none |
| Quotient form, old wording | ℚ₅, y² = x³ + 3x, P = (0, 0), Q = (1, 2) | m = 2, τ = 0, P + Q = (3, −6); polynomial sides 0, 0; t-sum 0 + 1/2 + 1/2 = 1; yvY = 0 | false | qualified by y, v, Y ≠ 0; Check added |
| Quotient form, new wording | y² = x³ + 17, P = (−2, 3), Q = (−1, 4) | yvY = 3·4·(−9) = −108; t-sum −2/3 − 1/4 + 4/9 = −17/36; −(−51)/(−108) = −17/36 | true | none |
| (b) route: denominators nonzero | ρ(P), ρ(Q), ρ(P + Q) ≤ r < 1, all nonzero | \|x\| ≥ r⁻² > 1 ⇒ \|y\|² = \|x\|³ ≥ r⁻⁶ > 0; same for v, Y; then \|yvY\| = \|τ\|³ ≥ r⁻⁹ | true | clause added |
| 1.3 Check, density by rational powers | c = 2 archimedean, m = 1, n = 2; c = 1/p over p, m = 1, n = 3; m = 0 | \|√2\| = 2^(1/2) ≈ 1.414; \|p^(−1/3)\|_w = p^(1/3); m = 0 gives 1; the set {\|c\|^q : q ∈ ℚ} is dense in (0, ∞) as \|c\| > 1 | true | label corrected |

## Questions for the author

The review asks which design of EllipticCurveEnvironmentsPartII should be used to resolve its nine
supplier sections. No edit of this package can answer that. Part II has a triage and no design yet. This
design cites it at the ids its triage fixes (Conventions, "Citations of the family's suppliers"), as a
named pointer on each *Needs:* line, with the sections listed in each layer's Dependencies. The section
check accepts that form. When Part II's design is accepted, its ids should be compared with the nine
cited here: 1.1, 1.3, 1.6, 2.7, 2.7a, 2.8, 3.11, 4.14 and 4.15. The review raises no finding on this.

## For the maintainer

- No name that another roadmap cites changed. No section id changed, and the plan's target names are
  unchanged. Only plan test names changed: `two_torsion` became `zero_y`, and `char_two_order_two` and
  `quotient_needs_nonzero_y` were added.
- EllipticCurveEnvironmentsPartII §2.7a (the disc function over every nonarchimedean valued field), as
  its triage plans it, may carry the same reading "order 2 ⇔ y = 0" if it treats points of order 2. When
  its design is written, the characteristic-2 point above is the test.

## Untrusted text

Nothing in the review, the filed text or the library files asked for any action outside this job.

## Beyond the filed text

- The F01 repair changes text of 1.1a, which is beyond the filed text (triage G1, listed in the design
  report): the parenthesis on y = 0 and two Checks ("Points with y = 0", "Order 2 in characteristic 2").
- The F02 Check on y² = x³ + 3x over ℚ₅ is new. It tests the corrected route sentence carried from
  filed §1.
- Plan tests `zero_y` (restated), `char_two_order_two` and `quotient_needs_nonzero_y` (new).

## Doubts about the filed text

- Filed §1, route: "… give −(xvY + uyY − Xyv) = 2amτ − 3bm² …, so t(P) + t(Q) − t(P + Q) =
  −(2amτ − 3bm²)/(yvY)" is false when one of y, v, Y vanishes (F02, instance above). This is corrected,
  not doubted. The statements (a)–(g) of filed §1 are untouched and true.

## Filed text

| Filed § | Where | Row |
| --- | --- | --- |
| §1 | 1.1 (statements), 1.1a route (the key identity) | corrected: F02. Filed: "so t(P) + t(Q) − t(P + Q) = −(2amτ − 3bm²)/(yvY)". Now: "Hence, when y, v and Y are all nonzero, t(P) + t(Q) − t(P + Q) = −(2amτ − 3bm²)/(yvY)", with the nonvanishing proved inside (b). Statements (a)–(g) are the same |
| §3 | 1.3 | same. The Check carrying the filed parenthesis of (a) (n-th roots of c^m) is relabelled "by rational powers of an element of absolute value greater than 1" (C01); the filed text has no "roots of unity" label |
