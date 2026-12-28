# FIX-PKG-CrystalsAndSyntomicWindowsPartVI~2

Repair of the review REV-PKG-CrystalsAndSyntomicWindowsPartVI (one finding, F01; three small
corrections C01–C03; four format notes N01–N04). The review's adversarial table calls the finding
R01; its list calls it F01, the id used here.

## F01 (P2) — applied

`Suggested.lean` gains `fibreδ` (the connecting map of a fibre, induced by the third map of Mathlib's
`CochainComplex.mappingCocone.triangle`), `Frame.cupMod`, `Frame.cup` and `Frame.cup_comp_δ`
(`∂(cup x) = cup(∂ x)`, `F` and `K` good), with index equations in place of the suggested `eqToHom`.
The README names them in 0.8(a), 0.8(b), 1.1(c), the Acceptance test bullet and the Mathlib
contract; the docstring lists the headline.

## C01 (small correction) — applied

The Layer 3 Dependencies now list clause (d) of CrystalsAndSyntomicWindows §1.1 for 3.6 and 3.7, and
the contract gains a §1.1(d) bullet (`c_i : GW → ℤ_p`). Part III: following the filed *Needs* of §2
("Part III, Notation and conventions"), its Conventions (good test rings) now stand in Layer 2's
Dependencies and on the *Needs:* line of 2.2.

## C02 (small correction) — applied

Module docstring: "the pins have none of them" now reads: the pins have `CategoryTheory.GrpObj` with
`CategoryTheory.IsCommMonObj` in `Over S`, `TauCeti.AlgebraicGeometry.AbelianScheme` and
`TauCeti.Dagger.weakCompletion`, but no universal vector extensions in cocycle form, models or
packages. The Godement sentence is kept. The Acceptance test bullet is corrected likewise, and the
2.4(e) docstring bullet no longer says the pins lack points.

## C03 (small correction) — not actionable in this package: the family suppliers have no text the section check can resolve, and the merge-order paragraph is pull-request text

A probe copy of the README with `CrystalsAndSyntomicWindows §1.1` signed on 3.6's *Needs:* line gave
the blocking line `UNRESOLVED: …:1104: CrystalsAndSyntomicWindows §1.1: no roadmap has that name`.
The six suppliers are board packages, not on main or in an open pull request. The ids stay in the
Dependencies paragraphs. The port signs them, and its pull request names the additions.

## N01 (format note) — applied

The Conventions gain a *Local letters* bullet with the local meanings of `k` (2.2, 3.6), `F`, `G`,
`H` (2.4(d), frames, a package component), `T` (a probe or lift ring, 0.8(f)), `c` (a package), `d`
(a differential, the package operator), `a` (the support bound of 3.7) and `B` (0.8(f), 3.6(d),
2.2(h)), each checked against its occurrences.

## N02 (format note) — applied

The repeated title line of the module docstring of `Suggested.lean` is removed.

## N03 (format note) — applied

Conventions: the sentence "Other additions to that layer may take their numbers first, so this
roadmap cites both by their titles, … and never by a number" now reads "This roadmap cites both by
their titles, as …". In `sources.toml`, the `version_note` of KT03 no longer contains "(PR #8015)".

## N04 (format note) — applied

3.7: "derives its identity directly from … to avoid the leading-coefficient formula" → "obtains its
identity from its equation (13.4) and a lemma, without passing through the leading-coefficient
formula"; the Zariski sentence → "works instead with the subsheaf of sections with trivial
reduction, which has a filtration with coherent graded pieces, and so needs no finer topology than
Zariski's".

## Checks

**Elaboration.** `lake env lean packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean`, run from
the content checkout, gives seven warnings, all `declaration uses sorry`: the six old theorems and
`Frame.cup_comp_δ`. There are no errors. The two new imports are
`Mathlib.Algebra.Homology.HomologySequence` (for `ShortComplex.ShortExact.δ`) and
`Mathlib.Algebra.Homology.HomotopyCategory.ShiftSequence` (for the shift sequence of the homology
functor). No `set_option` and no `lemma`. The file has no sorried data: the three new definitions
have real bodies, and the `haveI` stands in the body of `Frame.cupMod`, not in a signature.

**Signatures.** One scratch file held `#check @name` for all 21 declarations (17 old and 4 new) and
was elaborated once; it gave 0 errors. Each elaborated type matches its README statement:

- `fibreδ`: `Y.homology i ⟶ (mappingCocone f).homology j` with `i + 1 = j`.
- `Frame.cupMod`: `F.ar.homology i ⟶ (mappingCocone (n • 𝟙 F.ar)).homology j` with `F.Good`,
  `0 < n` and `i + 2 = j`.
- `Frame.cup`: `F.ar.homology i ⟶ F.ar.homology j`.
- `Frame.cup_comp_δ`: binders `f`, `g`, `har`, `hgeo`, `hSar`, `hSgeo`, `hF`, `hK`, `n`, `hn`,
  `i i' j j'` and four index equations, all in its own signature (the file has no `variable` block).

The 17 old types are unchanged.

**Dependency check** (after the edits):

    depcheck: 179 roadmaps, 1075 edges, 0 problem(s)

**Section check** (after the edits):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 986aaf99e266 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Ownership.** I searched the pinned Tau Ceti `MappingCocone` folder for a named connecting map of the
cocone: there is none, and its lemmas write the `shiftMap` term directly. A search with
`roadmaps grep` for `fibreδ`, `cupMod`, `Frame.cup` and `cup_comp_δ` found nothing on main or in any
open roadmap pull request. Frames and their cup product are this roadmap's Layer 0 (0.8(b)) in the
accepted design.

**Library names in the changed text**, checked at the pins with `#check`:

- `CategoryTheory.GrpObj` (needs `CartesianMonoidalCategory`; `Over S` has one in
  `Mathlib/CategoryTheory/Monoidal/Cartesian/Over.lean`, and `Mathlib/AlgebraicGeometry/Group/Smooth.lean`
  uses `GrpObj (Over.mk f)`);
- `CategoryTheory.IsCommMonObj`;
- `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean:72`);
- `TauCeti.Dagger.weakCompletion` (`TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean:222`);
- `CochainComplex.mappingCocone.triangle`
  (`Mathlib/Algebra/Homology/HomotopyCategory/MappingCocone.lean:301`).

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `fibreδ`, sign | `f : 0 → Y`, `Y = ℤ` in degree `0` | fibre `ℤ` in degree `1`; Tau Ceti `liftCycles_homologyπ_shiftMap_triangle_mor₃`: `[1] ↦ [inr 1]`; `relativeCoordinates_inr_v`: `inr 1 = (0, −1)`; value `−1` | agrees with the first Check of 0.8 | none |
| `fibreδ`, identity | `f = id_Y` | `fibre(id_Y)` acyclic (`acyclic_mappingCocone_id`), so the target is `0` | `δ = 0`, consistent with the long exact sequence (`H(id)` iso) | none |
| `Frame.cupMod`, `Frame.cup` at `n = 1` | any good frame | `ar ⫽ 1`, `W ⫽ 1` acyclic, so `H(ar ⫽ 1) = 0` | cupMod `= 0`, cup `= 0` | none |
| cupMod on a good point frame | `A = B = ℚ`, `r = φ = id`; `i = 0` | `H²(W ⫽ n) = B/(nB + (id − φ)B) = ℚ/ℚ = 0`; `H²(ar) = 0` | cupMod `= 0`, cup `= 0`, as the degrees force | none |
| `Frame.cup_comp_δ`, sign | general; the variant with one fibre `δ` | `∂_W∘δ₁ = ε·δ₁∘∂_geo`, `∂_(W⫽n)∘δ₂ = ε·δ₂∘∂_W` with one `ε` (both are `fibreδ` against `ShortExact.δ` of a sequence of fibres; 0.8(a): `∂(δc) = [(0, e)] = −δ(∂c)`, `ε = −1`); `H(res)`, `H(hs ⫽ n)⁻¹`, `H(π)` commute with `∂` | composite sign `ε² = +1`; a one-`δ` cup would give `ε = −1` | none (the "no sign" of 0.8(b) holds) |
| `Frame.cup_comp_δ`, degenerate | `K = 0`; `F = 0`; split `F → F ⊕ K → K` | `H(0) = 0` on one side of each composite; split: `∂ = 0` | both sides `0` in each case | none |
| `Frame.cup_comp_δ`, indices | `i = 0` | `i′ = 1`, `j = 2`, `j′ = 3 = i′ + 2` | the four equations agree for every `i` | none |
| `Frame.cup_comp_δ`, hypotheses | drop `hF` or `hK`; drop `hSgeo` | `inv H(hs ⫽ n)` needs goodness of the frame it is applied to; `∂_W` needs the sequence of Weil complexes, which needs `geo` short exact | each hypothesis is used | README 0.8(b): "`F` and `K` good (so `G` is good, by (d))" replaces "good frames" (equivalent by 0.8(d)) |
| CrystalsAndSyntomicWindows §1.1(d) in 3.6(b)(v) | the review's `p = 2`, `n = 1`, `P = −T` | `c_1(−T) = −1`, other `c_m = 0`; `z(−1) = −1 ∈ W₁ = k` | the rule reads `c_m` of `P_ik`: clause (d) is used | Dependencies and contract updated |
| C02 claims | `GrpObj` in `Over S`; Tau Ceti names | `#check` succeeds for all four; `GrpObj` needs `CartesianMonoidalCategory`, and `Over S` has it | "the pins have" is true; universal vector extensions, models and packages are not found | docstring and README reworded |
| *Local letters* bullet | each letter against its occurrences | `k`: 2.2(b), 3.6 opening; `F, G, H`: 2.4(d) Check; `G` in the §3.4(e) contract line; `T`: 0.8(f), 2.2(a); `c`: Summary; `d`: Summary, 0.8; `a`: 3.7(f); `B`: 0.8(f)(ii), 3.6(d), 2.2(h) | every claimed use occurs | none |
| N04 rewording | OAI26TCD line 3431–3433 and line 3467–3468 | "sections reducing to zero" = sections with trivial reduction; "filtered by coherent additive groups" = filtration with coherent graded pieces; "derive the identity directly from (13.4) and the next lemma" | same content, no run of four source words | none |

## Beyond the filed text

- Lean declarations `fibreδ`, `Frame.cupMod`, `Frame.cup`, `Frame.cup_comp_δ`: the acceptance test of
  the filed §1(c) cup clause in the general form 0.8(b).
- The README's 0.8(b) states the cup clause for `F` and `K` good. This is equivalent to "good frames"
  by 0.8(d).
- The Conventions bullet *Local letters*.
- The Mathlib contract bullet for `CochainComplex.mappingCocone.triangle`.
- The supplier contract bullet for CrystalsAndSyntomicWindows §1.1(d).

## Filed text

| filed section | where | status |
|---|---|---|
| §1 (b), (c) (cup product; `δ(cup x) = cup(δ x)` for good frames) | 1.1(b), (c); general form 0.8(b) | same (1.1(c) only names `Frame.cup_comp_δ`; 0.8(b) is the general form beside it, with `F` and `K` good, which is equivalent by 0.8(d)) |
| §2 (a) (Needs: "Part III, Notation and conventions (good test rings)") | 2.2 *Needs:* and Layer 2 Dependencies | same: the filed citation is now carried on the *Needs:* line and in the Dependencies, not only in the Conventions |
| §6, §7 (coefficients of `P`, `V` in `ℤ_p`) | 3.6, 3.7 Dependencies | same statements; only the dependency lists change |
| §7 (the manuscript notes) | 3.7, *What the formal library says…* and *What this roadmap does not compare* | reworded (N04); same content |

## Doubts about the filed text

None.

## For the maintainer

- New Lean names: `fibreδ`, `Frame.cupMod`, `Frame.cup`, `Frame.cup_comp_δ`. No name is renamed or
  removed, and no section id changes.
- The consumers that use the cup product (the FunctionFieldLeadingTerms parts and
  AbelianDualityOnTori) cite 0.8(b) and 1.1(b)–(c), whose ids and statements are unchanged.
- The port has to do two things this package cannot. First, sign the family suppliers' ids on the
  *Needs:* lines once those roadmaps have text the section check can read; signing them now gives
  `UNRESOLVED`. Second, cite the sections that RankGapsOnThickCrosses adds to
  SchemeAndStackFoundations Layer 2 and the section that CrystalsAndSyntomicWindowsPartII plans for
  ReductiveGroupsPartII Layer RG2.3 by the ids they then have, and name both roadmaps in its
  merge-order paragraph (C03).
- The review's question for the author, on the status of 3.7(g) through CrystalsAndSyntomicWindows
  §3.4 and AbelianDualityAndLifting §3.5(c), is not a finding. The status of 3.7(g) is unchanged:
  "T1 given (f) and its five homes".
- Ownership against open pull requests was checked with `roadmaps grep` for the new names only. The
  rest of the ownership was not re-examined in this round.
