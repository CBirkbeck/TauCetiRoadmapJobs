# Review of ArithmeticGaloisRepresentations (pull request #4811 at fd47e42)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `27d4498`, and a check of the pull request's title and description against this head. The change adds RamificationOfCompleteDiscretelyValuedFields §4a.1 to the *Needs:* line of the Characters target of §3.2, which repairs the previous small correction C01; the cited local-field bullet of §4a.1 does give the agreement the line claims, and the title and description agree with the folder at this head. No finding; three small corrections and one format note, all in untouched text and carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `AbsoluteValue.toValuation` (`README.md`, §2.1 *Absolute-value places*, line 1176) is in neither library

The sentence gives the valuation of a finite place as `AbsoluteValue.toValuation`, "defined for every nonarchimedean real absolute value", beside names that are library declarations. Neither pinned library declares it (the only `toValuation` in Mathlib is `AddValuation.toValuation`, `Mathlib/RingTheory/Valuation/Basic.lean`), so a reader who searches finds nothing. Saying that the target defines it would settle this. For a separate pull request.

## C02 — Untouched text: four declarations cited as library declarations (`README.md`, §2.1, lines 1210–1211 and 1243–1244) are not at the pins

`NumberField.nonempty_setOf_liesOver_infinitePlace`, `NumberField.exists_smul_eq_of_liesOver_infinitePlace`, `AbsoluteValue.isNonarchimedean_iff_of_liesOver` and `NumberField.isInfinitePlace_iff_of_liesOver` occur nowhere in Tau Ceti or Mathlib at the pins (searched again at this head; the pins are unchanged). Say that they are in Tau Ceti after the pin, or move the pin when the roadmap is next built. For a separate pull request.

## C03 — Untouched text: the supplier SubspaceTheorem (`README.md`, §2.1 *Needs:*, line 1235) appears in no supplier contract

The *Needs:* line consumes SubspaceTheorem §§0.1 and 0.2, and that is the README's only mention of that roadmap. A short `### From TauCetiRoadmap.SubspaceTheorem` under `## Exact supplier contracts`, naming the two sections and what is assumed of each, would close it. For a separate pull request.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 5903) lists only Ch. VII

§2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9, but the entry gives only "Ch. VII, §§7–8".

## Previous findings

- The previous review (at `27d4498`) had no finding (no R-numbered point). Its small correction C01 is repaired: the *Needs:* line of §3.2 Characters (lines 2370–2374) now lists "RamificationOfCompleteDiscretelyValuedFields §4a.1 (on a nonarchimedean local field, the agreement of the absolute upper filtration with that of ClassFieldTheory §7.1)". The repair introduces no new problem. Its C02, C03, C04 and N01 concern untouched text and unchanged pins; they still hold and are repeated as C01, C02, C03 and N01.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| New *Needs:* item: on a local field, §4a.1's `G_K^u` equals ClassFieldTheory §7.1's `localAbsoluteUpperRamificationGroup K u` | §4a.1 local-field bullet: `G_K^u` = `σ` with every finite restriction in `upperRamificationGroup K M u`, `u ≥ −1`; §7.1 defines the same intersection over `FiniteGaloisIntermediateField`; both on `AlgebraicClosure K` | Equal |
| Same, `K = ℚ_2`, `M = ℚ_2(√2)` | `Gal(M/K)^u = G` for `u ≤ 2`, `1` for `u > 2`: `σ` moving `√2` lies in both groups at `u = 2`, in neither at `u = 3` | Agree |
| Same, `u = −1` and `u = 0` | `u = −1`: every finite upper group is all of `Gal(M/K)`, both sides `G_K`; `u = 0`: both sides inertia | Agree |
| §3.2 Characters, `a(χ) = characterConductorExp (χ ∘ artinMap)`, route through the two cited sections, `χ_8` over `ℚ_2` | Break 2, `a = 1 + 2 = 3`; `χ ∘ artinMap` trivial on `U³`, not on `U²` (5 is not a norm from `ℚ_2(√2)`); least `n` = 3 | 3 = 3 |
| Same, unramified `χ` | Trivial on `G_K^0`, `a = 0`; `𝒪^×` in the kernel, least `n` = 0 | 0 = 0 |
| Depth range used | §7.1 reciprocity holds at integers `n ≥ 0`; §4a.1's agreement at real `u ≥ −1`; the route uses integers `n ≥ 0` only (Hasse–Arf makes `u(χ)` an integer) | Covered |

The rows for untouched statements stand as in the previous review, of `27d4498`.

- Seeded sample: none of the fifteen sampled targets lies in the changed passage (the *Needs:* line of §3.2 Characters) or depends on it; §3.0, which the line cites, is untouched and already records §4a.1 (its paragraph on inertia and wild inertia). Not re-verified. The changed passage carries no source locator; the README flags none as unverified.
- Cross-roadmap citations resolved: 2. RamificationOfCompleteDiscretelyValuedFields §4a.1 (the bullet "on a nonarchimedean local field `K` …", and its route paragraph through §3a.2's agreement); the roadmap is on `main`, not changed by this pull request, second in the merge order. ClassFieldTheory §7.1 (*The absolute upper filtration of a local field*, *Absolute unit-filtration reciprocity*): this pull request has changed ClassFieldTheory's README since `27d4498`, but only in the overview, §11.2, §§13.2–13.3 and Scope and ownership; §7.1 is unchanged.
- Library declarations searched at the pins: the four names of C02 and `AbsoluteValue.toValuation` (absent; `AddValuation.toValuation` in `Mathlib/RingTheory/Valuation/Basic.lean` is the only `toValuation`). Pins unchanged since `27d4498`.
- Record: against the merge base the folder changes 39 lines (35 in `README.md`, 4 in `Suggested.lean`); no layer, heading, item or Lean declaration removed, retitled or added; no `gap:` token remains in the folder.
- Pull request text: the title and the sentences that concern this folder ("One sentence of a module docstring in `ArithmeticGaloisRepresentations/Suggested.lean` replaces a gap token by the citation"; this gap counted among those closed by "sections that `main` already had"; no heading or declaration removed) agree with this head. The new *Needs:* item adds no supplier: §4a.1 was already consumed (§3.0, the supplier contract). Every changed file of the pull request lies under `TauCetiRoadmap/`, in folders the pull request owns. The description as quoted is cut; what follows the cut was not read.
- Dependency check: `depcheck: 36 roadmaps, 167 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean`: 20 `declaration uses sorry` warnings, nothing else. Automatic checks: all passed. No Lean statement changed, so no signature was re-compared.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties (scopes as read in the earlier rounds; the change bears on none of them); the absolute upper filtration is owned by RamificationOfCompleteDiscretelyValuedFields §4a.1 and unit-filtration reciprocity by ClassFieldTheory §7.1, both cited here; nothing shared. No open pull request drops an id this README cites, this pull request drops none, and the open pull requests that conflict with this one do so in other folders only.

Source independence: changed passages only; 1 changed passage (the *Needs:* line of §3.2 Characters) compared with RamificationOfCompleteDiscretelyValuedFields §4a.1 and ClassFieldTheory §7.1 and with no source (it carries no locator), none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language (Frobenius polynomials, Weil–Deligne representations, conductors, image conditions) in which Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated; rests on the README's summary and its sources.

## Not verifiable

- Serre, *Local Fields*, VI §2 (Characters target) is recorded as uncertified and was not read.
- The part of the pull request's description after the cut of the quoted text was not checked.
- That the conflicting open pull requests do not conflict inside this folder is taken from the computed overlap list, not from merging the heads by hand.

## Source issues

- none

## For the human reviewers

- none
