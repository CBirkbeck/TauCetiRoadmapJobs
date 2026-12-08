# FIX-RT-NormalizedLinksAndModelFunctions~1

Red-team round 1, passes a and b (both "accepted", no P1 or P2 finding): 4 small corrections and
2 format notes in all, and one pair of corrections (a/C01, b/C01) covering the same docstrings, so
6 items in all. Five are applied, and b/N01 is applied differently. Each item has its own section
below.

## RT-NormalizedLinksAndModelFunctions~1a/C01, RT-NormalizedLinksAndModelFunctions~1b/C01 (small correction) — applied

`Suggested.lean` docstrings. `compactSpace`: "Thuillier, Proposition 1.6; Fantini, (2.21)" → Fantini
(2.17), (2.26) and the proof of Thuillier's Proposition et Définition 1.3 (affinoid pieces).
`t2Space`: the Thuillier locator is dropped, and the docstring now points to README 1.6. `NormalizedLink`:
Fantini (3.4) → (3.6). `NormalizedLink.compactSpace`: Fantini (3.6) → the closed-slice argument, plus
de Felipe Lemmas 2.5, 2.6 and Proposition 2.9.

Evidence: Th line 616 (Proposition 1.6 constructs `ρ_X`; it says nothing on compactness or
separation); Th lines 537–541 (`X^ℶ = M(A)` affinoid); Fa line 355 ((2.17): compact for finite
type); Fa line 474 ((2.26)); Fa line 573 ((3.4): freeness); Fa line 582 ((3.6): definition of
`T_𝔛`); dF lines 285, 313, 339, 392. All of these locators were already in `sources.toml`.

## RT-NormalizedLinksAndModelFunctions~1a/C02 (small correction) — applied

2.6: "the height-one valuation `ν̄_{j−1}` of the residue field of the `(j − 1)`-th coarsening" named
no valuation when `r > j`. Now the ring of `ν̄_{j−1}` is the image of the `j`-th coarsening, the
`j`-th coarsening is a composite (LocalFieldsRamificationPartII §5.1), and `ν̄_{j−1}` is the height-one
coarsening of the induced valuation. The reviewer's `𝔸³` example is a third Check.

Evidence: dF line 501 uses `R_{ν_j}/𝔪_{ν_{j−1}}`. LocalFieldsRamificationPartII §5.2 (on main) gives the
residue field of the height-`i` coarsening a valuation of height `d − i`.

## RT-NormalizedLinksAndModelFunctions~1a/C03 (small correction) — applied

Route of 1.5: "continuity is coordinatewise on each `U^ℶ`, glued by 1.2" now gives the gluing step.
`⊔_U U^ℶ → X^ℶ` is a quotient map, and so is its product with the locally compact `ℝ_{>0}` (Mathlib
`Topology.IsQuotientMap.continuous_lift_prod_right`, `Real.continuousAt_rpow_of_pos`, checked at the
pin and added to the Mathlib contract). The 2.3 route cites this for its retraction.

## RT-NormalizedLinksAndModelFunctions~1a/N01 (format note) — applied

The `SameOrbit` docstring cited "(README 1.5)" and now cites "the scaling action of `ℝ_{>0}` of README
1.5 (README 2.3)". I checked the README section numbers of the other 22 docstrings and the module
docstring against the README, and all of them are right.

## RT-NormalizedLinksAndModelFunctions~1b/C02 (small correction) — applied

`CentredSeminorm.compactSpace` loses `[IsLocallyNoetherian X]`. 1.2 now says compactness needs no
Noetherian hypothesis, since the definition and the pieces make sense for every scheme; its route
notes that 1.1 holds for every ring. Witness: for `X = Spec k[x₁, x₂, …]`, `X^ℶ ≅ M₁(A)` is closed in
`[0, 1]^A`, so compact. A quasi-compact `X` is a finite union of such images.

## RT-NormalizedLinksAndModelFunctions~1b/N01 (format note) — applied differently

I left the `*Needs:*` lines unchanged: they list inputs. Since 3.1 needs 2.4, listing 3.1 under 2.4
would also show a false cycle. The forward pointers now say "below" instead: 2.4 (Check), 3.1 (Check)
and 4.3 (fourth bullet), plus the same pattern in 1.2 (fourth bullet, first Check), 1.3 (Check) and
1.5 (Check).

## Checks

- **Elaboration**: `lake env lean packages/NormalizedLinksAndModelFunctions/Suggested.lean`, run from
  the content checkout, finished in about 24 s. The only output was nine `declaration uses 'sorry'`
  warnings (lines 135, 142, 180, 186, 193, 203, 242, 263, 290: the nine theorems). There were no errors.
  The file still has a single `import Mathlib` and no `set_option`.
- **Signatures**: I put `#check @name` for all 23 declarations in one scratch file and elaborated it
  once. Each elaborated type matches its README statement. Only `CentredSeminorm.compactSpace`
  changed: it is now `∀ {X : Scheme} [CompactSpace ↥X], CompactSpace (CentredSeminorm X)`, where it
  was `[IsLocallyNoetherian X] [CompactSpace ↥X]` before (b/C02). No binder was lost elsewhere. The
  unnamed topology instance has a private generated name under `module`, so `#check` could not reach
  it; its source and type (no hypotheses) are unchanged.
- **Dependency check** (the brief's command, run after the last edit):

  ```
  depcheck: 46 roadmaps, 172 edges, 0 problem(s)
  ```

  There is no UPWARD, CYCLE or `moved:` line, and the counts are the same as before the round. The
  new citation, LocalFieldsRamificationPartII §5.1, is inside the supplier sections already cited
  (§§5.1–5.2).
- **Citations**: `roadmaps resolve` on the README found no cross-roadmap citation and no Lean name
  missing. It does not check Mathlib names on this host, so I checked the two new Mathlib names by
  hand at the pin: `Mathlib/Topology/CompactOpen.lean` line 600, and
  `Mathlib/Analysis/SpecialFunctions/Pow/Continuity.lean` line 191 (in `namespace Real`).
- **Ownership**: the round adds no construction, so no new ownership question arises. No declaration
  name changed. `roadmaps grep CentredSeminorm` finds no other roadmap (on main or open) that cites
  this roadmap's Lean names.
- **Sources**: every locator added is already recorded in `sources.toml`, so the manifest is
  unchanged and nothing is listed in `needs-references.toml`.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result |
|---|---|---|---|
| `compactSpace` without `IsLocallyNoetherian` | `X = ∅`; `X = Spec k[x₁, x₂, …]`; two copies of that glued off the origin (quasi-compact, not quasi-separated); `⊔_ℕ Spec k` | empty, compact; `X^ℶ ≅ M₁(A)`, closed in `[0,1]^A`; union of two compact images; infinite discrete, excluded by `[CompactSpace X]` | true; Hausdorffness is not claimed there |
| piece `U^ℶ ≅ M₁(A)` for any ring | `q ∈ M₁(A)`, `𝔭 = {q < 1}`; `a/s = b/t` in `A_𝔭` | `q(s) = 1` for `s ∉ 𝔭`; `q(at − bs) = 0` gives `q(at) = q(bs)` by the ultrametric inequality | well defined, no Noetherian input |
| 1.5 joint continuity | line with infinitely many origins (pieces not locally finite); `s = 0`, `t > 0` | gluing via the product of `ℝ_{>0}` with a quotient map; `0^t = 0`, continuous at `(0, t)` | sound |
| 2.6 `π(ν)`, `r = j = 2` (first Check) | lexicographic `ord_u`, then `ord_w` | residue field `k(w)` of height one; `π(ν) = ord_w` on `𝒪/(u)`, value `1` on `𝔪` | unchanged |
| 2.6 `π(ν)`, `j = 2 < r = 3` (new Check) | `ord_u`, `ord_E`, `ord_{w/z=0}` on `𝔸³` | `V₂` centred at the origin; `π(ν)(u) = ∞`, `π(ν)(w) = π(ν)(z) = π(ν)(𝔪) = 1`; last step gives `σ(x)` (`∞` on `𝔪`, `0` on units) | true; separates the right definition from the wrong one |
| 2.6, `j = 1` and `r = 1` | height-one monomial `(1, √2)` | `j = 1 ≤ r`; own class | unchanged |
| docstring locators | Th 1.6, Fa (2.17)/(2.21)/(2.26)/(3.4)/(3.6), dF 2.4/2.5/2.6/2.9 | read at Th l.616, l.537; Fa l.355, l.387, l.474, l.573, l.582; dF l.285, l.313, l.339, l.392 | new locators contain the statements |

## For the maintainer

- `CentredSeminorm.compactSpace` has one fewer instance binder. No other roadmap cites it.
- Neither review's "For the human reviewers" section was acted on: the LogCalabiYauPairs overlap, the
  proposed Part II and ToroidalEmbeddings names, and the licences are human decisions.
