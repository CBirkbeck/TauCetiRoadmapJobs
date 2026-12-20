# FIX-DESIGN-RankAndOrderOfVanishingForRationalEllipticCurves~2

Repair of the review `REV-DESIGN-RankAndOrderOfVanishingForRationalEllipticCurves` (one finding F01, four small
corrections C01–C04, two format notes N01–N02). All seven items were checked against the sources and applied;
none is disputed. Files changed: `packages/RankAndOrderOfVanishingForRationalEllipticCurves/design/README.md`,
`design/plan.json`, `sources.toml`.

## F01 (P2) — applied

2.3, first Check: "`RI(E)` and `Lower(E)` exclude an infinite rank" → "`RI(E)` and `Upper(E)` exclude an
infinite rank, since they bound the cardinal above by a natural number. `Lower(E)` does not: at `rk(E) = ℵ₀` it
holds whatever the L-function, while `Upper(E)`, `RI(E)` fail." Plan test "infinite rank" likewise.

## F01 evidence

`Lower(E)`: `m ≤ ord(L, 1) → m ≤ rk(E)` for `m ∈ ℕ`; at `rk = ℵ₀` every `m ≤ ℵ₀` holds. `Upper(E)` needs
`rk ≤ r ∈ ℕ` and `RI(E)` needs `rk = r`: both false at `ℵ₀`. No other place credits `Lower` with this; 5.1 (a)
already credits the upper direction.

## C01 (small correction) — applied

Summary: "taken exactly from the manuscript" → "those of the manuscript's formal library, each stated here under
further hypotheses …, so each follows from the library's unconditional form". Same pattern: 4.1 "manuscript's
form", the Layer 3 opening and the 1.2 note now say "formal library's"; 5.4's attribution and the plan summary
match.

## C01 evidence

- OAI26lib `RankCircuits/Arithmetic.lean`: `Arithmetic` is unconditional, with `EllipticRH` on completions
  (cached file lines 74–76, 59–60).
- `BSD/RADCOM/HasOrder.lean`: `LowerShort` is unconditional (lines 27–29).
- `Analytic/PNT.lean`: `Effective` is the logarithmic `P(1/2)` (lines 29–30).
- `XL/Modularity.lean`: `Modularity` has no newform (lines 20–23).
- OAI26BSD Section 1.1 (line 60) names a newform.

## C02 (small correction) — applied

2.4 (a): "every `W : WeierstrassCurve K`" → "every `W` with `[W.IsElliptic]` (the base of
EllipticCurvePeriodsAndModularParametrizations Layer 3)". The route note adds that 1.2 (a) needs no ellipticity:
for singular `W` its conclusion is (V_τ) at `τ = 3/2`, `z₀ = 1`, `n = frk(W)`. Plan 2.4 hypotheses and statement
likewise.

## C02 evidence

EllipticCurvePeriodsAndModularParametrizations README on main, Layer 3 opening: "Base: `K` a number field,
`W : WeierstrassCurve K` with `[W.IsElliptic]`". `HM_K(W)` itself stays for every `W`, because Mathlib's
`WeierstrassCurve.LFunction` (`AlgebraicGeometry/EllipticCurve/LFunction.lean`, line 66 variable block) needs no
`IsElliptic`. The other §3.7 uses (2.4 (c), 6.3 (b)) are for elliptic `E` already.

## C03 (small correction) — applied

6.2: "(paragraph *Organization of the proof*, OAI26BSD p. 11)" → "(OAI26BSD p. 2, before Theorem 1.2; its
paragraph *Organization of the proof*, p. 11, assigns them to Parts I and II)". Evidence: OAI26BSD line 53 (p. 2),
line 530 (p. 11). References and the `sources.toml` locator add the p. 2 sentence.

## C04 (small correction) — applied

Scope and ownership: "is the subject of another roadmap" → "is outside this roadmap and is stated in no roadmap".
Checked: `roadmaps grep` finds no roadmap on main or in an open pull request that owns it. In this checkout the
board package TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions has only `target.md`, and a board package is
not a roadmap.

## N01 (format note) — applied

Layer 2 Dependencies: "2.4 needs …, EllipticCurves Layer 6 and EllipticCurves §7.3." → "…, EllipticCurves Layer 6,
EllipticCurves §7.3 and EllipticCurveModularity Layer R29.6.", matching the needs line of 2.4. A script compared
every layer's Dependencies with its sections' needs lines, and no other layer differs.

## N02 (format note) — applied

5.3 needs line: "§§2.2, 4.1 and 5.1" → "§§2.2, 4.1, 5.1 and 5.2"; Layer 5 Dependencies and plan 5.3
(`target:5.2`) likewise; 5.2 does not need 5.3, so no cycle. A script compared each section's prose with its
needs line: the only other hit, 2.3's pointer to 2.4, is a Check remark, not a need.

## Checks run

- Dependency check (`gate --candidate … --only RankAndOrderOfVanishingForRationalEllipticCurves`):

```
candidate: RankAndOrderOfVanishingForRationalEllipticCurves is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 177 edges, 0 problem(s)
```

  No UPWARD or CYCLE line.
- Section check (`gate --sections …`):

```
sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `design.validate_plan` on the edited `plan.json`: `[]`. The design summary is unchanged: 6 layers, 16 targets,
  37 tests and 2 gaps, both owned by this roadmap as §§2.1 and 4.1. `plan.json` keeps its `indent=1` format, checked
  by a round trip.
- No `Suggested.lean` at the design stage, so there was nothing to elaborate and no `#check` pass.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | EllipticCurvePeriodsAndModularParametrizations Layer 3 (base) | yes | yes | `[W.IsElliptic]` over a number field |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §§3.3, 3.4, 3.7 | yes | yes | continuation, analytic rank, weak assertion |
| 2.4 (Dependencies) | EllipticCurveModularity Layer R29.6 | yes | yes | *Continuation and the functional equation* (main README line 1305) |

5.3's new need (§5.2) is internal to this roadmap.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.3 Check on infinite rank | `rk = ℵ₀`; `rk = 2`, order 2; `rk = 1`, order 2 | `ℵ₀`: Lower T, Upper F, RI F; `2,2`: T, T, T; `1,2`: Lower F at `m = 2`, Upper T, RI F | consistent with Upper ∧ Lower ⇒ RI | Check rewritten |
| 2.4 (a) | 11a1 (elliptic); `y² = x³` (Δ = 0) | 11a1: §3.7 rank `0 = frk = 0`; cusp: §3.7 undefined, (V_3/2) at `1` still holds | holds for elliptic `W` | hypothesis added |
| Summary C01 | library `Arithmetic` ⇒ 5.3; `LowerShort` ⇒ 5.4 | `RankBound = RB`, `Radial = Rad`, `ZF` from `Rad` by 5.1 (a); `HasOrder W a` = 5.4's premise, same `Fin a` conclusion | each library form implies the roadmap's | wording |
| 5.4 attribution | 37a1 → `y² = x³ − 16x + 16`, `a = 1` | Thm 1.3 at `m = 1`: `c₀ = 0` gives one point mod torsion, `(0, 0) ↦ (0, 4)` | follows | wording |
| 4.1 logarithmic form | `x = 0`; `σ = 1/2` | `W(0) = 0`, `abs(0 − 1) = 1 ≤ C`; `Effective`: `C·e^(x/2)(1 + x)²` = `C·y^(1/2)(1 + log y)²` | matches `P(1/2)` | wording |
| 6.2 locator | OAI26BSD p. 2 vs p. 11 | independence sentence at line 53 (p. 2); line 530 (p. 11) assigns the Parts | p. 2 correct | locator |
| 5.3 needs | edge 5.3 → 5.2 | 5.2 needs 2.2, 5.1 and R29.6, not 5.3 | no cycle (gate 0) | need added |

## For the maintainer

- No Lean name, section id or citation other roadmaps use has changed. The two gap records are unchanged: §§2.1 and
  4.1 are this roadmap's own sections.
- Ownership against open pull requests was checked with `roadmaps grep` and the overlap report, which lists no
  shared roadmap and no dropped id.
- The review's notes for human reviewers are unchanged: who owns the Euler product, the L-function and the zeros
  equivalence between this roadmap and the TentSums board package; and 6.3 (b) resting on
  GeneralizedRiemannHypothesisFromWindowBounds §5.2.
- No suspicious instructions were found in the review or the sources.
