# FIX-DESIGN-PairedComplexesAndTheCapacityDeterminant~2

Repair of the design after the review REV-DESIGN-PairedComplexesAndTheCapacityDeterminant (four
findings, three small corrections, two format notes). Files changed: `design/README.md`,
`design/plan.json`. `sources.toml` is unchanged (no source was added or dropped).

## F01 (P2) — applied differently

Old: planned addition to QuiverRepresentationsPartII Layer 0 (plan gap, supplier, contract). New: stated
here as §2.12 (additive extension to `Free ℤ (Paths Q)`, ideal `⟨ρ⟩`, full subcategory, equivalence with
additive functors on the quotient, three Checks); 2.3, 2.8, 4.2 cite it; gap and supplier dropped.
Not QuiverRepresentations Layer 1: its Conventions fix a field and finite quivers; `Q_ℤ` is infinite.

## F02 (P2) — applied

1.2 now cites Tau Ceti `Bicone.isZero_of_total_of_notMem` (zero summands off `S`) and
`isBilimitOfTotalFinset` (bilimit, hence coproduct and product) instead of proving them; the lift and
descent bullet names that bilimit structure; `Bicone.IsBilimit.endRingEquivMatrix` is named as the
library's `Q = P` case, transposed. Needs, From Tau Ceti, Scope updated.

## F03 (P2) — applied

1.3 now states the filed family clause first: an additive `F` carries a bicone with a finite total
identity over `S` to `F(P)` (Mathlib `Functor.mapBicone`) with the same `S` (`Functor.map_sum`), and
matrices entrywise; `Functor.mapBiproduct` on chosen biproducts. Added Check (`S = ∅`, constant functor
at `ℤ`); 1.3 now needs 1.2.

## F04 (P2) — applied

2.6 Check: "single object `σ_0`" → each `σ_j` carries square-zero `d_j`, exactness at `j` is kernel =
image, a single object only for `I = 0`, with the `I = ℤ/2`, `1 = 0` instance (two objects, no map
between them). Same pattern in the 6.1 Check ("the single operator" → `d_j` at `j`); plan tests follow.

## C01 (small correction) — applied

4.6(a) names Tau Ceti `Homotopy.acyclic` for the last step; 4.7 names `HomotopyEquiv.ofKernel` for the
"if" direction with `e = 1_K − r·i`, with one clause on the difference (splitting as data, converse);
Scope names `LinearMap.blockEliminationContraction` as a different carrier. Needs and From Tau Ceti
updated.

## C02 (small correction) — applied

Summary: "states" → "is planned to state", "stand between" → "are planned to stand between"; first
Downstream consumers bullet: "planned to build on … LeadingTermsOfLFunctionsOfAbelianVarieties, which
is planned to state the end goal"; plan summary likewise. Names kept as filed.

## C03 (small correction) — applied

3.2(a) and 3.4: the readings through 2.8 (and, in 3.4, 2.12(c) and 3.5) are marked "a deduction,
remarked only", saying the route does not use those sections. No Needs line changed.

## N01 (format note) — applied

"the filing names among them" → "among them" (Downstream consumers).

## N02 (format note) — applied

Named where used: `IsLimit.conePointUniqueUpToIso` (1.1 comparison), `biproduct.mapIso` (1.2 direct
sums), `Functor.mapBiproduct` (1.3), `Functor.map_smul` (2.2), `NatIso.isIso_app_of_isIso` (2.7); each
added to its Needs line and to From Mathlib.

## Reasons behind F01

- QuiverRepresentationsPartII Layer 0 (§§0.1–0.3: integral intervals, multisegments, maximal
  decomposition) is not the statement's subject; its Conventions put all operator geometry over `ℂ`.
- QuiverRepresentations (`TauCetiRoadmap/RepresentationTheory/QuiverRepresentations`) fixes in its
  Conventions "The coefficient k is a field. Quivers have finite vertex and arrow sets". The statement
  needs arbitrary quivers (`Q_I` for `I = ℤ` has infinitely many vertices), `ℤ`-linear relations and an
  arbitrary preadditive target. An addition at the end of its Layer 1 would have to override that
  roadmap's standing conventions or would not cover `Q_ℤ`; a text on that roadmap's subject would not
  state it that way, so by the brief it is stated in this roadmap.
- Ownership, searched by object: `roadmaps grep` for "free preadditive" (no match on main or in any
  open pull request), "quiver with relations" / "quivers with relations" (DonaldsonThomasTheoryDictionary
  and StabilityScatteringDiagrams: finite-dimensional representations and their stacks over a field;
  Modality: matrices over a field), `Quotient.preadditive` (StablePeriodicCurved, another object); board
  packages: no design states the notion. Mathlib has `CategoryTheory.Free`, `Free.lift`, `Free.ext` and
  no relation-satisfying subcategory; Tau Ceti has `TauCeti.QuiverRep` (modules over a ring) and
  `TauCeti.MorphismIdeal` (ideals and quotients), used as inputs. This roadmap is therefore the owner.
- The new section is numbered 2.12 (end of Layer 2): no existing id is renumbered. 2.12 needs Mathlib and
  Tau Ceti only, so 2.3 → 2.12, 2.8 → 2.12 and 4.2 → 2.12 make no cycle (section check: 0 findings).

## Checks run

Dependency check:

```
candidate: PairedComplexesAndTheCapacityDeterminant is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1120 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere (it did not
check names outside the roadmap repository on this host). Every Mathlib and Tau Ceti name the repair
adds was opened at the pins instead: Mathlib `Functor.mapBicone`, `Functor.mapBiproduct`
(`Limits/Preserves/Shapes/Biproducts.lean`, needs `PreservesBiproduct`), `Functor.map_sum`,
`AdditiveFunctor` (`Preadditive/AdditiveFunctor.lean`), `Functor.map_smul`, `Functor.intLinear`
(`Linear/LinearFunctor.lean`), `IsLimit.conePointUniqueUpToIso`, `biproduct.mapIso`,
`NatIso.isIso_app_of_isIso`, `CategoryTheory.Free`, `Free.lift` (target in the source's universes),
`Free.embeddingLiftIso`, `Free.ext` (`Algebra/Category/ModuleCat/Adjunctions.lean`),
`CategoryTheory.Quotient.natTransLift`; Tau Ceti `CategoryTheory.Limits.Bicone.isZero_of_total_of_notMem`,
`CategoryTheory.Limits.isBilimitOfTotalFinset`, `CategoryTheory.Limits.Bicone.IsBilimit.endRingEquivMatrix`
(`Fintype` index, entry `ι_j ≫ φ ≫ π_i`), `TauCeti.MorphismIdeal`, `CategoryTheory.Functor.kerIdeal`,
`TauCeti.MorphismIdeal.lift`, `TauCeti.MorphismIdeal.exists_quotientFunctor_comp_eq_iff`,
`Homotopy.acyclic` (needs `∀ i, K.HasHomology i`), `HomotopyEquiv.ofKernel` (needs `HasKernel p`),
`LinearMap.blockEliminationContraction`.

Plan validator (`design.validate_plan`): `[]`; summary: 6 layers, 40 targets, 47 tests, 0 gaps.
There is no `Suggested.lean` at the design stage, so nothing was elaborated and no `#check` scratch
file applies.

## Adversarial pass on the changed and added statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `1 ⊕ 1` is `conePointUniqueUpToIso` | general; exchanged legs on `ℤ²` | `m = Σ π_k·ι'_k`, `m·π'_l = π_l`; `(x, y) ↦ (y, x)` and `π'_1(y, x) = x = π_1(x, y)` | holds | citation added |
| 1.2 cited clauses | `J = ∅`; `J = {1, 2}`, `S = {1}` | `1_P = 0`, `P` zero; `ι₂ = ι₂·π₁·ι₁ = 0` | agree with the Checks | cited |
| 1.2 `endRingEquivMatrix` | `P = ℤ²` over copies of `ℤ`, `u₁₂ = 1` | ours `(1,2)` entry `ι₁·φ·π₂ = 1`, theirs `(2,1)` entry `ι₁ ≫ φ ≫ π₂ = 1`; `(φψ)` in `End` is `ψ ≫ φ` | transpose, multiplicative | "rows and columns exchanged" |
| 1.3 family clause | `S = ∅`; `S = {1, 2}`; constant functor at `ℤ` | `1_{FP} = F(0) = 0`; `F(π₁)F(ι₁) + F(π₂)F(ι₂) = F(1) = 1`; apex `0 ↦ ℤ`, `1_ℤ ≠ 0` | holds for additive `F` only | Check added |
| 2.6 Check, `1 = 0` | `I = 0`; `I = ℤ/2`, `1 = 0`; lanes `ℚ`, data `(1, −1, −1, 1)` | objects `σ_0`; `σ_0, σ_1`, `Rel j j` only; `d(u, v) = (u + v, −u − v)`, kernel = image = `{(w, −w)}` | corrected clause holds | Check rewritten |
| 6.1 Check | `1 = 0` | prev `j` = next `j` = `j`, short complex `(d_j, d_j)` | degree by degree | reworded |
| 2.12(a) ideal | `ρ = ∅`; `ρ = {1_v}`; loop, `x·x − x` | `⟨∅⟩ = 0`; `⟨1_v⟩` ∋ `u·u'` through `v`; sums `Σ u·r·u'` closed under `+`, `−`, composition | holds | new |
| 2.12 satisfies | loop `x`, `V = ℤ`, `V(x) = 1` | `V̂(x·x − x) = 1 − 1 = 0`; paths act by `1 ≠ 0` | satisfied; "each path acts by zero" excluded | Check |
| 2.12(c) additivity | one vertex, no arrow, `ρ = ∅` | `ℤQ = ℤ`; `F(n) = n²`: `F(mn) = F(m)F(n)`, `F(2) = 4 ≠ 2` | non-additive functor excluded | Check |
| 2.12(c) equivalence | general | restriction of the factorization of `V̂` is `V`; factorization of the restriction of `G` is `G` by `Free.ext` and `Quotient.lift_unique` | holds | new |
| 4.6 `Homotopy.acyclic` | `1_K ≃ 0`, every degree with homology | `homologyMap 1 = homologyMap 0` | holds | citation |
| 4.7 `ofKernel` | general; `L = 0` | `(1 − ri)² = 1 − 2ri + r(ir)i = 1 − ri`; `i·e = i − i = 0`; `x·e = 0 ⇒ x = x·r·i`; `L = 0`: `e = 1_K`, kernel `0` | holds, agrees with the Check | citation |
| 3.4 remark | `Pair(C, I) ≃ Rep(Q_I, ρ_I; C) ≃ (ℤQ_I/⟨ρ_I⟩ ⥤+ C)` | 3.5 applies for abelian `C` | holds | remark only |

Recomputed Checks and examples that use the changed objects: 1.1 swap (unchanged, holds), 1.2 Checks
(hold), 2.1 Checks (the constant data `(1, 1, −1, −1)` satisfy `ρ_I` in the sense of 2.12), 2.3 Check
(`V → 0`; `0` satisfies every relation, as 2.12 defines it), 2.5 Checks for `I = 0` (unchanged),
4.2/4.3 (relations transported along a split monomorphism, in the sense of 2.12).

## Beyond the filed text

- §2.12 states the filed addition (representations of a quiver with relations in a preadditive
  category) in this roadmap, with the description of the generated ideal, the factorization criterion
  and three Checks.
- The Check of 1.3 and the citations of Tau Ceti `Bicone.IsBilimit.endRingEquivMatrix`,
  `Homotopy.acyclic`, `HomotopyEquiv.ofKernel` and `LinearMap.blockEliminationContraction` as
  comparisons.

## Doubts about the filed text

- The filed home of the addition (QuiverRepresentationsPartII) is corrected under F01; no other new
  doubt. The design report's doubt on the unused smallness hypothesis of filed §5 stands as it was.

## Notes for the maintainer

- No supplier addition remains: the plan's `gaps` and `suppliers` are empty, and no other roadmap is
  asked for anything. QuiverRepresentationsPartII is no longer named by this roadmap.
- Names other roadmaps cite: none changed (the roadmap is not on main). New section id: 2.12.
- Library past the pin: not re-examined for this repair beyond the review's note (the files it opened
  state no target of this roadmap).

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §1 (b) | 1.2: zero summands off `S` and the bilimit property of the bicone | cited: Tau Ceti `CategoryTheory.Limits.Bicone.isZero_of_total_of_notMem`, `CategoryTheory.Limits.isBilimitOfTotalFinset` (F02); the cited statements are the filed ones, over any index type |
| §1 (b), "Additive functors carry such data to such data of the images" | 1.3 (family clause, then the binary instance) | reworded (restored at the filed generality, F03) |
| §1 (b), comparison and direct sums | 1.1, 1.2 | reworded (library names added, N02) |
| §2 (d) | 2.2 | same (a Mathlib name added) |
| §4 (a), (b) | 2.7 | same (a Mathlib name added) |
| §4 ADDITION to QuiverRepresentationsPartII | 2.12, stated in this roadmap; cited by 2.3, 2.8, 4.2 | corrected: F01 (filed: an addition to QuiverRepresentationsPartII; now a section of this roadmap, same statement, for any quiver) |
| §5 (a), (d) | 3.2(a), 3.4 (remarks on the readings) | reworded (C03) |
| §7 (c), (d) | 4.6, 4.7 | same (Tau Ceti comparisons named, C01) |
| §3 (d), §10 (b) | 2.6, 6.1 (Checks only) | same (the statements are unchanged; F04 corrects a Check) |
| Why it matters | Summary, Downstream consumers | reworded ("planned", C02) |
