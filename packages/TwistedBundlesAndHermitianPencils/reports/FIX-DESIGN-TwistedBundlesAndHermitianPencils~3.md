# FIX-DESIGN-TwistedBundlesAndHermitianPencils~3

This round repairs the review REV-DESIGN-TwistedBundlesAndHermitianPencils~2: two findings (F01, F02), no small
corrections and no format notes. Files changed: `packages/TwistedBundlesAndHermitianPencils/design/README.md` (one
paragraph of the GroupSchemesOverABase contract) and `packages/TwistedBundlesAndHermitianPencils/design/plan.json`
(one test of 0.1, and the `detail` of the one `gaps` record). `sources.toml` is unchanged. Before any edit, both findings
were checked against content main (0cd4930), the worker's own addition checker and the section gate.

## F01 (P2) — disputed

I dispute only the demand that the design carry `additions.json` and an addition unit now. The mathematics is not in
dispute. Changes: plan `gaps[0].detail` → the complete §4.10 unit, word for word as the package writes it. The README
contract adds "quasi-compact … of finite type" (needed by 4.5) and a negative control over ℝ for the divisibility clause.

## F02 (P2) — applied

plan.json, the 0.1 test "finite field case": "O(P - Q) on an elliptic curve has infinite order yet is l^n-divisible" →
"has infinite order when P - Q is not torsion, yet is l^n-divisible". This now matches the README's Check in §0.1. A
search of the README and the plan found no other unqualified order claim of this kind.

## Evidence for F01

**What the finding asks for cannot be written in a design round, and need not be.**

- The fix lane may edit only `design/README.md`, `design/plan.json` and `sources.toml` at the design stage (the brief's
  "What you may edit"). The worker's fix lane allows the addition files (`additions.json`, `additions/<slug>.md`) only
  at the package stage.
- The brief of this round lists the statement as a planned one: "The statements the design planned for suppliers:
  `gap:multiplication-by-n-surjective-on-connected-commutative-groups`: supplier GroupSchemesOverABase Layer 4 … (new
  section §4.10 at its end, after §4.9)".
- The worker's package check (`additions.package_problems`) asks for an addition record for each `gaps` entry "of the
  accepted plan", that is, from the package built after the design is accepted. The design's job is that `gaps`
  record. The record is there, with supplier, layer, id, `needs` and now the complete unit.
- Marking the finding not actionable would be wrong as well: the statement has a supplier on main, so it is not left to
  another roadmap.

**The planned addition is checked as far as a design can check it.** A scratch package held the design README, the
plan, an `additions.json` record (`id` 4.10, layer "Layer 4: groups over a field and their ranks") and the unit now in
`gaps[0].detail`. The worker's own functions were run on it against content main (0cd4930):

```text
package_problems: []
apply_package problems: []
supplier: GroupSchemesOverABase units: {'multiplication-by-n-surjective-on-connected-commutative-groups': '4.10'}
supplier_addition problems: [...] problems=[] ...
```

The unit lands after §4.9's Checks and before Layer 4's `### Examples`, with id 4.10. No old line of
GroupSchemesOverABase changes.

**The Needs line has to keep naming the section by its title until the unit is on main.**

- A probe copy of the README had its 0.1 Needs line changed to "GroupSchemesOverABase §§4.6 and 4.10". Against content
  main the section gate gave
  `UNRESOLVED: …README.md:153: GroupSchemesOverABase §4.10: not in the README` (1 blocking finding).
- On a local shared clone of content with the unit applied to GroupSchemesOverABase (a scratch commit, never pushed),
  the same probe gave `sections: 0 finding(s) against 14cbdc5f7532`.

So citing "§4.10" on the Needs line is right only once the unit exists, which happens at the package stage. The design
cites §4.10 by id in the route of 0.1, in Layer 0's Dependencies, in Scope and in the supplier contracts. It names the
section by its title only on the Needs line, the one place the gate resolves against main.

**The id is free.**

- On main (0cd4930), Layer 4 of GroupSchemesOverABase ends at `### 4.9` and its README contains no "4.10".
- `roadmaps grep --readme-only '^### 4\.10 '` finds §4.10 headings at open heads only in other roadmaps
  (FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII, MarcinkiewiczSpaces,
  SchemeAndStackFoundations, ShimuraVarieties, VectorBundlesAndIsocrystalsPartII), none in GroupSchemesOverABase.
- `roadmaps overlaps GroupSchemesOverABase` lists no open pull request that changes it.
- No other board package plans a GroupSchemesOverABase addition: the only `gaps` record naming that supplier is this
  package's.

**Not already stated elsewhere.** On main I searched for "divisible" together with group, connected or multiplication,
and for statements that `[n]` is surjective or étale. The hits are elliptic curves (EllipticCurves; ModularCurves, KM
2.3.1) and abelian schemes (AbelianSchemesAndArithmeticModuli A3.2; NeronModelsAndSemistableAbelianVarieties). None of
them states the result for a connected commutative group scheme over a field. That generality is the one 0.1 needs,
because Pic⁰ may be non-reduced in characteristic p. So the addition stays planned.

**What changed in the unit.** The route's monomorphism step now says "quasi-compact monomorphism of groups of finite
type", because 4.5's `isClosedImmersion_of_mono` assumes quasi-compactness. The source `G_red/Ker [n]` is of finite type
by 4.1, and the target is separated by 4.5. A fourth Check tests the clause "k algebraically closed": over ℝ, `[2]` on
𝔾_m is surjective as a morphism, since ℝ[t^±1] is integral over ℝ[t^±2], while ℝ^×/(ℝ^×)² = {±1} has order 2. The
same text is in the README contract bullet and in `gaps[0].detail`.

## Checks run

Dependency check, after the edits:

```text
candidate: TwistedBundlesAndHermitianPencils is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 225 edges, 0 problem(s)
```

Section check, after the edits:

```text
sections: 0 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.
- `roadmaps resolve` gives one lead: "896: GroupSchemesOverABase §4.10: GroupSchemesOverABase has no 4.10 (checked
  main)". This is expected: §4.10 is the planned addition, as F01 says. No Lean names were flagged. The resolver did not
  check Mathlib and Tau Ceti names ("no pinned Lake packages on this host"). The one library name the changed text
  mentions, GroupSchemesOverABase's `isClosedImmersion_of_mono`, is declared in `TauCetiRoadmap/GroupSchemesOverABase/Suggested.lean`
  (line 308). The Mathlib classes `AlgebraicGeometry.Surjective` (`Morphisms/UnderlyingMap.lean:57`) and
  `AlgebraicGeometry.Etale` (`Morphisms/Etale.lean:37`) exist at the pin.
- `design.validate_plan` gives `[]`. The design summary reads: 6 layers, 18 targets, 46 tests, 1 gap (1 for suppliers).
  plan.json is still written as `json.dumps(indent=1, ensure_ascii=False)` plus a trailing newline (round-trip
  checked).
- Gate failures listed in the brief: none.
- Lean: this is a design package with no `Suggested.lean`. There was no elaboration and no `#check @name` pass, and no
  declaration names changed.
- Ownership against open pull requests: checked for the one object this round touches (§4.10 of GroupSchemesOverABase),
  as above.

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract bullet / planned §4.10 | GroupSchemesOverABase §4.1 | yes (main, `### 4.1 Quotients`) | yes | quotient of a finite-type group by a closed (normal) subgroup, faithfully flat |
| contract bullet / planned §4.10 | GroupSchemesOverABase §4.5 | yes (main, `### 4.5`) | yes | `exists_reduced_subgroup` over a perfect field; `isClosedImmersion_of_mono` for quasi-compact group monomorphisms |
| contract bullet / planned §4.10 | GroupSchemesOverABase §4.6 | yes (main, `### 4.6`) | yes | identity component quasi-compact, geometrically irreducible, compatible with field extension |
| 0.1 (unchanged Needs) | GroupSchemesOverABase Layer 4 (planned §4.10) | planned, applies as §4.10 (simulation above) | yes, once added | the title form stays on the Needs line until the unit is on main |

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| plan 0.1 test, elliptic curve over ℂ | P = Q; P ⊖ Q of order 2; P ⊖ Q non-torsion | orders of O(P − Q) in Pic⁰(E) ≅ E(ℂ): 1, 2, ∞. The qualified test asserts ∞ only in the third case. E(ℂ) ≅ (ℝ/ℤ)² is divisible, so all three are ℓⁿ-th powers. Pic^τ = Pic⁰ is connected, so m = 1 | pass after the edit; fails before it (P = Q gives order 1) | F02 |
| unit, surjectivity of [n] | 𝔾_m with n = 2, char ≠ 2; 𝔾_a with n = p, char p; constant ℤ/2 with n = 2, char ≠ 2; μ_p over 𝔽_p with p ∤ n; n = ±1; trivial group | images: everything; {0} (n not invertible, excluded); {0} (not connected, excluded); everything ([n] an automorphism of μ_p as n is a unit mod p; here G_red = 1); identity or inversion; trivial | pass; both excluded cases fall outside the hypotheses | none |
| unit, étale when G smooth | 𝔾_m, n invertible; 𝔾_m, n = p in char p; μ_p (not smooth) | d[n] = n ≠ 0, so étale; d[p] = 0, a homeomorphism and not étale; no claim | pass | none |
| unit, n-divisibility of G(k) | k = k̄, E elliptic, n = ℓ; k = ℝ, 𝔾_m, n = 2 | E(k̄)/ℓ = 0; ℝ^×/(ℝ^×)² = {±1} although [2] is surjective as a morphism | pass; the ℝ case shows the hypothesis "k algebraically closed" is needed | new Check |
| unit, closed-image step | G_red/Ker [n] → G_red over k̄ | source of finite type (4.1), target separated (4.5), so the map is quasi-compact; it is a monomorphism, hence a closed immersion by `isClosedImmersion_of_mono` | pass with "quasi-compact" made explicit | wording |
| unit, connected implies finite type | constant ℤ_k (not connected); μ₃ over ℚ | G⁰ is the unit for ℤ_k, and connected G = G⁰ is quasi-compact (4.6); μ₃/ℚ is disconnected, outside the hypothesis | pass | none |

## For the maintainer

- F01 re-raises FIX~2's F05, which was answered "applied differently" in that round, not "not actionable". This round
  answers it "disputed", for the reasons above. Two outcomes settle it: a human decides that planned additions in a
  design's `gaps` are acceptable, as the worker's flow and this round's brief treat them, or the package stage writes
  `additions.json` and `additions/multiplication-by-n-surjective-on-connected-commutative-groups.md` from
  `gaps[0].detail` as written.
- At the port, the 0.1 Needs line can then name "GroupSchemesOverABase §§4.6 and 4.10" directly. The probe above shows
  the section gate accepts that once the unit is applied.
- No name or id that other roadmaps cite changed.
