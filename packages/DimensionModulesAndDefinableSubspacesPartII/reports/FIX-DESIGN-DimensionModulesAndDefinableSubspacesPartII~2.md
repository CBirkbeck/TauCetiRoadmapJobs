# FIX-DESIGN-DimensionModulesAndDefinableSubspacesPartII~2

This round repairs the findings of the single review REV-DESIGN-DimensionModulesAndDefinableSubspacesPartII (head 0c95bef). The review has one finding, F01 (P2). Its summary calls the same finding "R01". It also has two small corrections (C01, C02) and two format notes (N01, N02). All five were verified and applied, and none is disputed. Files changed: `design/README.md` and `design/plan.json`. `sources.toml` is unchanged, because no source was added or re-cited.

## F01 (P2) — applied

12.5, Checks, "Members must be kept": "sends O^ι to (π·O)^ι, outside the lattices between (π^n·O)^ι and O^ι" → "For n ≥ 1 it sends the least member (π^n·O)^ι, for ι nonempty, to (π^(n+1)·O)^ι, which does not contain (π^n·O)^ι …; in arity one its value −n − 1 is below val ⊥₁ = −n". Same in `plan.json`, 12.5.

### Evidence

False for n ≥ 1: π^n·O ⊆ π·O ⊆ O makes (π·O)^ι a member; n = 0 gives m = 0, outside 12.3. New witness: π·(π^n·O) = π^(n+1)·O ⊉ π^n·O, and val −n − 1 < −n = val ⊥₁. Arity ∅ has only 0, hence "ι nonempty". Base §7.3, Checks: A ↦ π·A is exact.

## C01 (small correction) — applied

Scope, LatticeSystemsWithRealScalingAndPlaces bullet: "Its reduction over ℚ (§9.3(b)) is a localisation, not a subquotient" → "Its coefficients ℚ (§9.3(b)), on the same family, are not a change of scalars of 12.3: … the annihilator is 0, and there is no ring map ℚ → ℤ; the ℚ-structure comes from the nonzero integers acting bijectively."

### Evidence

Checked at the head of LatticeSystemsWithRealScalingAndPlaces: §9.3(b) puts ℚ-coefficients on the M of §9.1, the closed S between scale_1(o^ι) and o^ι, which is the subquotient of the 12.4 Check. Its route gives q·o = o, and scale_1(o) ⊊ o (rel = 1), so 𝔞 = 0; a ring map ℚ → ℤ would invert 2. The phrase occurs nowhere else.

## C02 (small correction) — applied

12.1, Checks, "Length zero": "In the field calculus of K, the family {(K^n)^ι}" → "In the field calculus of K^n, the family {(K^n)^ι}". The `plan.json` test "length zero" now names the field calculus of K^n.

### Evidence

Base Conventions: the field calculus of K^n (n ≥ 1) has the K-subspaces of (K^n)^ι with val = dim_K; "of K" is n = 1. Recomputed: one member (K^n)^ι per arity, m = n − n = 0, 𝔞 = K, as 12.1(c) says. The other field-calculus Checks (9.1, 9.2, 10.1, 10.2, 10.4, 11.1, 12.5) name the right space.

## N01 (format note) — applied

The two Downstream bullets naming no consumer moved into Scope, "Outside this roadmap", whose bullet "Convex log volumes, …, lattice systems at a place and log volumes at a place, which belong to the planned roadmaps named under Downstream consumers" became three: log volumes (kept with the consumers); lattice systems at a place (base §1.2 only); the source's further constructions.

## N02 (format note) — applied

Conventions, "Formal statements": "… with identical bodies, and states" → "… with identical bodies, in this roadmap's own namespace, so that no declaration has the fully qualified name of one of that roadmap, and states". The `plan.json` names stay: they are relative to `TauCetiRoadmap.DimensionModulesAndDefinableSubspacesPartII`, the base's to `TauCetiRoadmap.DimensionModulesAndDefinableSubspaces`.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 12.5 Check, members must be kept | n = 1, 2; arity one and arity ∅; n = 0 | π·(π·O) = π²·O, val −2 < −1 = val ⊥₁; π·(π²·O) = π³·O, val −3 < −2; arity ∅: the only object 0 is fixed; n = 0: m = 0, outside 12.3 | new witness holds for n ≥ 1 and ι ≠ ∅ | F01 |
| 12.5 Check, old witness | n = 1 | (π·O)^ι lies between (π·O)^ι and O^ι, a member | old text false | replaced |
| 12.1 Check, length zero | n = 1, 2 over K | m = val K^n − val K^n = 0; 𝔞 = K; one member per arity; t(K^n)^ι + (K^n)^κ = (K^n)^κ, (K^n)^ι ∩ t⁻¹(K^n)^κ = (K^n)^ι | holds, as 12.1(c) predicts | C02 |
| Scope, ℚ coefficients | R = ℤ, trivial scalar condition; scalar condition at P = 2 | q ≠ 0: q·o = o ⊄ scale_1(o) (rel(o, scale_1 o) = 1), so 𝔞 = 0 and R/𝔞 = ℤ, with no ring map ℚ → ℤ; at P: P·o = scale_1(o), 𝔞 = Pℤ, ℓ = id of 𝔽_P (12.4 Check) | holds | C01 |
| Scope, lattice systems at a place | base §1.2 | "complete in arity ι" is defined in base §1.2 | holds | N01 |
| Conventions, namespace | fully qualified names | `TauCetiRoadmap.DimensionModulesAndDefinableSubspacesPartII.X` ≠ `TauCetiRoadmap.DimensionModulesAndDefinableSubspaces.X` for every X | holds | N02 |

## Citations touched this round

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.5, Checks | DimensionModulesAndDefinableSubspaces §7.3 | yes (accepted design on the board) | yes | Checks: A ↦ π·A is exact and lowers values of arity ι by #ι |
| Scope | LatticeSystemsWithRealScalingAndPlaces §9.3(b) | yes (head of its open pull request) | yes | ℚ-structure under the trivial scalar condition, on the M of §9.1 |
| Scope | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | completeness in an arity |

## Checks run

- `plan.json` validator (`design.validate_plan`): `[]`. Design summary: "5 layers, 21 targets, 56 tests, 0 gaps", the same counts as before. The file keeps its indent-2 format with a trailing newline.
- Dependency check (`gate --candidate`, job ORDER.txt):

```
candidate: DimensionModulesAndDefinableSubspacesPartII is not in the merge order yet; checked as if placed after RealisationOfMatrixRankFunctionals (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 181 edges, 0 problem(s)
```

  It reports no UPWARD and no CYCLE line. I also ran it against a scratch copy of the board main's ORDER, which lists the base after RealisationOfMatrixRankFunctionals: "checked as if placed after DimensionModulesAndDefinableSubspaces", "depcheck: 52 roadmaps, 182 edges, 0 problem(s)".
- Section check (`gate --sections`): "sections: 61 finding(s)". All 61 are `UNRESOLVED: … <Supplier> §x.y: no roadmap has that name`. They split as DimensionModulesAndDefinableSubspaces 56, ContinuousRankLatticesAndFiltrations 3 and RealisationOfMatrixRankFunctionals 2. The check found no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The unedited README gives the identical 61 lines. These lines are structural: the check clones main only, and none of these suppliers is on main. The base is an accepted board design and the other two are open pull requests. Every cited section exists there, as the review's table confirms. No citation can clear them, and none was edited for this.
- `roadmaps resolve`: as before, it reports one lead, "DimensionModulesAndDefinableSubspaces §8.1: no roadmap … on main or in an open pull request". This is the same structural cause, and base §8.1 (labelled formulas) exists in the accepted design.
- There is no `Suggested.lean` at the design stage, so no elaboration or `#check` comparison was run.

## For the maintainer

- No Lean name, section id or supplier citation changed. The consumers in `plan.json` are unchanged.
- Ownership against open pull requests: this round added no construction. The only cross-roadmap claims it changed were checked at the open head of LatticeSystemsWithRealScalingAndPlaces and in the accepted base design.
- The scope question in the review's human section (LSABC26 as the only source) is not a finding and was left as it is.
