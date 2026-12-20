# FIX-DESIGN-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2

Repair of the review REV-DESIGN-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions (2 findings, 6 small
corrections, 3 format notes). The review's own tables call F01 and F02 "R01" and "R02"; the ids below are
those of its list. Files changed: `packages/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/design/README.md`
and `design/plan.json`; `sources.toml` needed no change. Nothing disputed.

## F01 (P2) — applied

1.2, third bullet: "the weight `Λ_W(n)/n` at `n = N𝔭^j` is `(log N𝔭) N𝔭^(−j/2) b(𝔭^j)`" → "each pair `(𝔭, j)`
with `N𝔭^j = n` contributes `(log N𝔭) N𝔭^(−j/2) b(𝔭^j)` to `Λ_W(n)/n`; over `ℚ` the norm determines the pair".
New Check: over `ℚ(√17)`, two contributions `−log 2`, sum `−2 log 2`. Conventions and 4.1 are over `ℚ` (true).

## F02 (P2) — applied

6.2, second Check: "`Q_1(u) = 2 N^(−1/4) Λ(E, u + 1/2)`" → "`Q_1(u) = Λ(Sym¹E, u + 1/2) = 2 Λ(E, u + 1/2)`"
(ModularityAndLanglandsExtensions §4.17, its `n = 1` Check), adding that `N^(−1/4) Q_1` is the completed
function of `d_E` (5.4) and that for 11a1 the two differ by `11^(1/4) ≈ 1.821`. Plan test `m_one` mirrored.

## C01 (small correction) — applied

5.3: "`T_h[d](x) = −r h² + O_(d,h)(1)`, `r` the order of `d.completed`" → "`|T_h[d](x) + r h²| ≤
4 Σ_(w≠1/2) ord_w/|w − 1/2|²` for all `h > 0`, `x ≥ h`, `r` the order of `d.continuedL`"; route shows it;
new Check (shift `−1/2`). 5.5: bound `8 Σ m_u/u² + π²/6`. Summary: uniform in `h`.

## C02 (small correction) — applied

3.2 gains the bilateral form: for every `a` and every `h > 0`, `T_h[a]` has bilateral transform
`K_h(z) · LSeries a z` (same Fubini argument); its `n = 1` Check adds the bilateral value `h²`. 5.2 route:
"(3.2 for the left side)" → "(the bilateral form of 3.2 …, valid for every `h > 0`)". 4.2 Check: "one-sided".

## C03 (small correction) — applied

1.3, first bullet: the completion-to-`ℚ_p` equality is now cited ("by EllipticCurveModularity Layer R29.4
that polynomial equals the local polynomial over the completion at `v`"); the bullet keeps only
`Λ_E(p^j) = (log p) a_j(E/ℚ_p)` as this roadmap's. Scope lists the transport under R29.4; plan 1.3 mirrored.

## C04 (small correction) — applied

Scope: the nearest statements now include AnalyticNumberTheoryPartI §1.8 (Weil's formula in Mestre's
formalism), with one sentence: a shifted tent is admissible there, so for records with a functional
equation 5.2 is an instance; 5.2 differs (no functional equation, Euler sum, trivial zeros written out,
Tau Ceti records). Edge count unchanged (179).

## C05 (small correction) — applied

5.3 locator: "which is `−T_(E,h)(x)`" → "… when `h ≤ log 2` (the source takes `2h < log 2`; for a larger
width the atoms at `−j log p` also meet the rectangle)"; "Suz22 Theorem 4.1 for the extended Selberg
class" → "the second-primitive formula on the semi-extended Selberg class, no hypothesis on zeros". Same
"semi-extended" fix in 5.6.

## C06 (small correction) — applied

Took the citation option: 4.3's second Check derives `Λ_W = Λ_E + Λ_(E⊗χ)` from the quadratic base change
factorisation of EllipticCurveModularity Layer R29.6 (computed in 1.2's Checks). 1.2's Check cites that
layer too; Layer 4 Dependencies and the R29.6 contract name the Check use. No new edge.

## N01 (format note) — applied differently

"A recent manuscript" → "An unrefereed manuscript (OpenAI, 2026)". Action wording in 5.4, Layer 5
Dependencies, scope and contracts replaced by the unit's title. Not cited as `§3.6`: a probe copy gave
"UNRESOLVED: … ZerosOfLFunctions §3.6: not in the README" (blocking) at the design stage, before the unit exists.

## N02 (format note) — applied

6.2 gains "(OAI26RHE Definition 1.2 and the paragraph after Theorem 1.3, p. 2, …; Theorem 11.17 and the
start of its proof, p. 976, …)", checked in the text (OAI26RHE lines 67–106 and 49617–49624). Plan
locator of 6.2 mirrored.

## N03 (format note) — applied

Parenthetical remarks removed from the Needs lines of 1.1, 1.2, 1.3, 2.2, 4.1 and 6.3 (the supplier
contracts say what is used). ZerosOfLFunctions §2.4 leaves 5.4's Needs (and plan prerequisites): Layer 5
Dependencies says its first Check uses it. Layer 2's forward pointer moved to the layer's opening. 5.4
keeps the addition's title, which identifies it.

## Checks

Dependency check (after the last edit):

```
candidate: TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 179 edges, 0 problem(s)
```

No UPWARD or CYCLE line; the edge count is that of the unedited README (179).

Section check (after the last edit):

```
sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Probe (scratch copy, not submitted) with `ZerosOfLFunctions §3.6` on 5.4's Needs line:
`UNRESOLVED: …/README.md:645: ZerosOfLFunctions §3.6: not in the README` and `sections: 1 finding(s)`.

`roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found nowhere
(Lean names outside TauCetiRoadmap were not checked on this host; the library names I added are none:
the edits introduce no new Lean name).

Plan validator (`design.validate_plan`): `[]`; `design_summary`: 6 layers, 22 targets, 57 tests (55 + 2
new: `weight_sums_over_pairs` in 1.2, `centre_order_on_continuedL` in 5.3), 1 gap (1 for suppliers).
`plan.json` round-trips with `json.dumps(…, ensure_ascii=False, indent=1)`.

A design has no `Suggested.lean`: no elaboration or `#check` was run.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 (Check) | EllipticCurveModularity Layer R29.6 | yes, on main (its subsection "Quadratic base change factorization") | yes: items (1)–(3), the Euler-polynomial identity and `L(E_K, s) = L(E, s) L(E^K, s)` | Check use; layer already on 1.2's Needs |
| 1.3 | EllipticCurveModularity Layer R29.4 | yes, on main | yes: the completion-to-`ℚ_ℓ` transport of `localPolynomial`, stated there as a target | C03 |
| 4.3 (Check) | EllipticCurveModularity Layer R29.6 | yes | yes, as for 1.2 | named in Layer 4 Dependencies |
| 5.4 | ZerosOfLFunctions Layer 3 | layer yes; last unit §3.5, next free id `3.6` | the finite-order unit is the planned addition (`finite-order-cusp-form-completion`) | written at the package stage |
| 5.4 (Check) | ZerosOfLFunctions §2.4 | yes | yes: the analytic conductor of a newform record | moved to Layer 5 Dependencies |
| 6.2 (Check) | ModularityAndLanglandsExtensions §4.17 | yes, on main | yes: `n = 1` Check `Λ(Sym¹E, s) = N^(s/2)·2(2π)^(−s)Γ(s)·L(E, s)` | F02 |
| 6.3 | RiemannHypothesisStatementsAndConsequences §9.3; GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes (resolver) | yes, unchanged | only the remarks were removed |
| Scope | AnalyticNumberTheoryPartI §1.8 | yes, on main | comparison only: Weil's formula with admissible tests (§1.3) | C04 |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 weight per pair | 11a1 over `ℚ(√17)`, `n = 2`; over `ℚ`, `n = 2, 16`; over `ℚ(√5)`, `n = 16` | `Λ_W(2)/2 = −2 log 2 = (−log 2) + (−log 2)`; `Λ_E(16)/16 = −(log 2)/2 = (log 2)·2^(−2)·(−2)`; `Λ_W(16)/16 = −log 2 = (log 4)·4^(−1)·(−2)` | agrees | F01 |
| 6.2 `Q_1` | 11a1 | `Γ_ℂ(s) = 2(2π)^(−s)Γ(s)`, so `Λ(Sym¹E, s) = 2Λ(E, s)`; `11^(1/4) = 1.8212`, `11^(−1/4) = 0.5491`; `N^(−1/4)Q_1 = 2N^(−1/4)Λ(E, u + 1/2)` = OAI26RHE `Λ_1` (line 90) | agrees with 5.4 and the first Check of 6.2 | F02 |
| 5.3 uniform bound | `u = it`; `u = −1`, `h = 1`, `x = 1`; shift `−1/2` | `(2 sin(ht/2)/t)² ≤ 4/t²`, equality at `t = π/h`; `(2 sinh(1/2))²e^(−1) = 1.0862 · 0.3679 = 0.3996 ≤ 4`; Tau Ceti `meromorphicOrderAt_continuedL`: order of `continuedL` = order of `completed` − order of `gammaFactor` | holds with `r` read on `continuedL` | C01, new Check |
| 5.3 Check (shift `−1/2`) | large `h` | centre term `−(r₀ + 1)h²`, so `|T + r₀h²| ≥ h² − C` | the order of `d.completed` fails uniformity | new Check |
| 5.5 bound | pair at `uh = π`, `ux = 0`; trivial zero `n` | `(4/u²)(1 − cos π)·1 = 8/u²` (sharp); `(2 sinh(hn/2))² < e^(hn)`, so `K_h(−n)e^(−nx) < e^(−n(x−h))/n² ≤ 1/n²` | `≤ 8Σ m_u/u² + π²/6` | C01 |
| 3.2 bilateral | `a = 1_{n=1}`, `z = 0`; `a = 1_{n=2}`, `h = 1`, `z = 0` | bilateral `∫τ_h = h² = K_h(0)`; one-sided `h²/2`; for `n = 2`: bilateral `K_1(0) = 1`, one-sided `1 − (1 − log 2)²/2 = 0.9529` | bilateral form needs neither condition | C02 |
| 1.3 transport | 11a1 at `7` (R29.4 Check) | both polynomials `1 + 2T + 7T²`, `a_1 = −2`, `Λ_E(7) = −2 log 7` | consistent | C03 |
| 4.3 Check | 11a1 over `ℚ(√5)`, `n = 2`, `16` | `0 = −2 log 2 + 2 log 2`; `−16 log 2 = −8 log 2 − 8 log 2`; R29.6 item (1) at `ℓ = 2` inert: `P_𝔭(T²) = P_2(E,T)P_2(E^K,T)` | agrees | C06 |
| C04 instance | shifted tent `F(y) = τ_h(x − y)`, `x ≥ h` | `F(0) = 0`; `q(y) = F(y)/y` bounded variation (at `x = h`, `q = 1` on `(0, h]`); `F(−k log p) = 0` for `x ≥ h` | admissible for AnalyticNumberTheoryPartI §1.3 | scope sentence |
| C05 rectangle | `I = (0, h)`, `J = (x, x + h)`, atom `t = −j log p` | overlap `(h − |x + j log p|)₊ = 0` for `x ≥ 0` iff `j log p ≥ h`; holds for all `p^j` iff `h ≤ log 2` | locator corrected | C05 |

## For the maintainer

- The finite-order unit for ZerosOfLFunctions Layer 3 takes the id `3.6` there (last unit §3.5; the
  README mentions no `3.6`). At the package stage the README's citations by title become
  `ZerosOfLFunctions §3.6`; at the design stage that id is UNRESOLVED (probe above).
- No name other roadmaps cite changed; no section was renumbered. Ownership against open pull requests:
  the only new name is AnalyticNumberTheoryPartI §1.8, cited as a comparison in the scope, not as a
  supplier; the earlier rounds' ownership search stands.
- Questions for the author (not findings, no edit): 5.7 keeps the elliptic Riemann hypothesis because its
  `B` is written through the pairs `1 ± iu`; the hypothesis-free identity is 5.6 applied to `d_E`. The
  general newform record (of which `d_E` is the weight-two case) is constructed by no roadmap on main;
  ZerosOfLFunctions §2.4 only describes its analytic conductor.
