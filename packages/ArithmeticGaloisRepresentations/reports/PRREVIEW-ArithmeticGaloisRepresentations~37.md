# Review of ArithmeticGaloisRepresentations (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `7d85c93`. The folder is byte-identical to the head the previous review read; the change replaces the declared gap on unit-filtration reciprocity by citations of ClassFieldTheory §7.1, which is on `main`, is not altered by this pull request, and states the finite and the absolute form at every depth `n ≥ 0` in either characteristic. The restated contract and the §3.2 comparison `a(χ) = characterConductorExp (χ ∘ artinMap)` hold on every instance recomputed (`χ_8`, `χ_{−4}` over `ℚ_2`, tame quadratic, unramified, Artin–Schreier). No finding; four small corrections (one in changed text, three in untouched text) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The Characters target of §3.2 uses RamificationOfCompleteDiscretelyValuedFields §4a.1, but its *Needs:* line does not list it

ClassFieldTheory §7.1 states `map_artinMap_unitFiltration_eq_upper` for its own group `localAbsoluteUpperRamificationGroup`, while the step "`χ ∘ artinMap` is trivial on `U_K^n` iff `χ` is trivial on `G_K^n`" (README line 2366) is about the absolute upper group of §3.0 and §3.1, that of RamificationOfCompleteDiscretelyValuedFields §4a.1. The route therefore also needs the local-field agreement of the two groups, which is the local-field bullet of §4a.1 and which the new supplier contract names (line 5600). The *Needs:* line of the target (lines 2370–2372) lists §§3a.3 and 4a.3 and ClassFieldTheory §7.1, not §4a.1, and §3.0 does not record that agreement. Adding "§4a.1 (on a local field, the agreement of the absolute upper filtration with that of ClassFieldTheory §7.1)" to the line closes it.

## C02 — Untouched text: `AbsoluteValue.toValuation` (`README.md`, §2.1 *Absolute-value places*, line 1176) is in neither library

The sentence gives the valuation of a finite place as `AbsoluteValue.toValuation`, "defined for every nonarchimedean real absolute value", beside names that are library declarations. Neither pinned library declares it (the only `toValuation` in Mathlib is `AddValuation.toValuation`), so a reader who searches finds nothing. Saying that the target defines it would settle this. For a separate pull request.

## C03 — Untouched text: four declarations cited as library declarations (`README.md`, §2.1, lines 1210–1211 and 1243–1244) are not at the pins

`NumberField.nonempty_setOf_liesOver_infinitePlace`, `NumberField.exists_smul_eq_of_liesOver_infinitePlace`, `AbsoluteValue.isNonarchimedean_iff_of_liesOver` and `NumberField.isInfinitePlace_iff_of_liesOver` occur nowhere in Tau Ceti or Mathlib at the pins. Say that they are in Tau Ceti after the pin, or move the pin when the roadmap is next built. For a separate pull request.

## C04 — Untouched text: the supplier SubspaceTheorem (`README.md`, §2.1 *Needs:*, line 1235) appears in no supplier contract

The *Needs:* line consumes SubspaceTheorem §§0.1 and 0.2, and that is the README's only mention of that roadmap. A short `### From TauCetiRoadmap.SubspaceTheorem` under `## Exact supplier contracts`, naming the two sections and what is assumed of each, would close it. For a separate pull request.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 5901) lists only Ch. VII

§2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9, but the entry gives only "Ch. VII, §§7–8".

## Previous findings

- The previous review (at `dbb3079`) had no finding. Its small correction C01 lies in changed text and is not repaired: the *Needs:* line at lines 2370–2372 is unchanged; repeated as C01. Its C02, C03, C04 and N01 concern untouched text and unchanged pins; they still hold and are repeated. Since that head only `TauCetiRoadmap/AnalyticNumberTheoryPartI/README.md` changed (2 lines), outside this folder.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §3.2 Characters, `a(χ) = characterConductorExp (χ ∘ artinMap)`, `χ_8` over `ℚ_2` | Upper break 2, `a = 1 + 2 = 3`; norms from `ℚ_2(√2)` among units: `≡ ±1 mod 8`, contains `U³`, not `U²` (5); least `n` = 3 | 3 = 3 |
| Same, `χ_{−4}` | Unit norms from `ℚ_2(i)`: `≡ 1 mod 4 = U²`; `−1 ∈ U¹` not a norm; least `n` = 2; break 1 | 2 = 2 |
| Same, tame quadratic `ℚ_p(√p)`, `p` odd | `U¹ ⊆` squares; non-square unit is not a norm; least `n` = 1; break 0, `a = 1` | 1 = 1 |
| Same, unramified or trivial `χ` | `𝒪^×` in the kernel, least `n` = 0; `χ` trivial on `G^0`, `a = 0` | 0 = 0 |
| Same, `F_p((t))`, `y^p − y = t⁻¹` | Break 1, `a = 2`; `U¹` onto `Gal`, `U²` to 1; least `n` = 2 | 2 = 2 |
| Route step "trivial on `G_K^n` iff `n ≥ 1 + u(χ)`" | Integer `u` (Hasse–Arf): trivial on `G^n` iff `n > u` iff `n ≥ u + 1`; `u = 2`: `n = 2` no, `n = 3` yes | Holds |
| Contract: finite reciprocity (`normResidue_map_unitFiltration`) | `ℚ_2(√2)`: `G² = G`, `G³ = 1`; `U²` onto `G`, `U³` to 1. `L = K`: both sides trivial. `n = 0`, unramified: both trivial | Holds |
| Contract: "closure of `artinMap(U_F^n)`" against §7.1's image | `U(K,n)` compact, `artinMap` continuous, target Hausdorff: closure = image (ClassFieldTheory §7.1 says "Neither side needs a closure") | Agrees |
| Contract: "§4a.1 identifies on a local field with its own" | §4a.1 local-field bullet: `G_K^u` = `σ` with every finite restriction in `upperRamificationGroup K M u`; ClassFieldTheory's definition is the same intersection | Equal |
| `Suggested.lean` docstring, changed sentence | §7.1 states both theorems on `main`; pinned Tau Ceti has only `map_artinMap_unitFiltration_zero`; comparison is not a Lean headline | True |
| Serre 1961 n° 3.7 (33), p. 138 | serre-1961-corps-locaux lines 1301–1327: running head 138, (33) `f(χ) = 1 + φ(c)` | Matches |

- Downstream use: `a(χ) = characterConductorExp (χ ∘ artinMap)` for a nonarchimedean local field `K` and finite-order `χ` of `G_K`, 7 clauses: `K` → Tau Ceti `IsNonarchimedeanLocalField`; `χ` → Mathlib `Field.absoluteGaloisGroup`; `a(χ)` → §3.2 over §3.1 breaks; `artinMap` → Tau Ceti (ClassFieldTheory Layer 7); `characterConductorExp` → Tau Ceti `ClassFieldTheory/Local/Conductor/Basic.lean`; reciprocity at every depth → ClassFieldTheory §7.1; agreement of the two absolute groups → RamificationOfCompleteDiscretelyValuedFields §4a.1 (C01).
- Seeded sample: none of the fifteen sampled targets lies in a passage the change adds, alters or affects (the change touches §3.2 Characters, Layer 3 Dependencies, the scope and the ClassFieldTheory contract; §3.3 does not use the comparison); they were not re-verified. Source locators checked: 1 (Serre 1961 n° 3.7 (33), p. 138). The changed passages carry no locator of their own; the README flags none as unverified.
- Library declarations opened at the pins: `characterConductorExp` (`TauCeti/NumberTheory/ClassFieldTheory/Local/Conductor/Basic.lean`), `map_artinMap_unitFiltration_zero` (`Local/Unramified.lean`); `map_artinMap_unitFiltration_eq_upper`, `normResidue_map_unitFiltration`, `localAbsoluteUpperRamificationGroup` absent at the pin and declared in `TauCetiRoadmap/ClassFieldTheory/Suggested.lean`; the four names of C03 and `AbsoluteValue.toValuation` absent.
- Cross-roadmap citations resolved: 2 (ClassFieldTheory §7.1, heading and both named statements, unchanged between the merge base, `main` and this head: this pull request only inserts new units elsewhere in that README; RamificationOfCompleteDiscretelyValuedFields §4a.1, local-field bullet). No `gap:` token remains in the folder.
- Record: no layer, heading, item or Lean declaration removed, retitled or added against the merge base; `main` has not changed this folder, ClassFieldTheory or RamificationOfCompleteDiscretelyValuedFields since the merge base; pins unchanged.
- Signatures: the one flagged lost binder (`ResidualImage.isEnormous_symPower`, `[Fintype n]`, `[DecidableEq n]`) is no loss: the statement indexes by `Fin n` with `n : ℕ`. No declaration changed.
- Pull request text: "One sentence of a module docstring in `ArithmeticGaloisRepresentations/Suggested.lean` replaces a gap token by the citation", the count of this gap among those "of sections that `main` already had", and "Every cited roadmap is on `main`" agree with this head. All changed files lie under `TauCetiRoadmap/`, in the folders the pull request owns.
- Dependency check: `depcheck: 48 roadmaps, 190 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Elaboration of `Suggested.lean`: 20 `declaration uses sorry` warnings, nothing else. Automatic checks: all passed.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties (scopes as read in the previous round; unchanged on `main` for this object); unit-filtration reciprocity is owned by ClassFieldTheory §7.1 and cited here; the representation-theoretic comparison of §3.2 is owned here only; nothing shared. No open pull request drops an id this README cites; this pull request drops none; the open pull requests that conflict with this one do so in other folders only, and the description states the rebase order.

Source independence: changed passages only; 6 changed passages (the §3.2 route and *Needs:*, Layer 3 Dependencies, the scope bullet, the scope paragraph, the ClassFieldTheory contract, the module docstring) compared with 1 source (serre-1961-corps-locaux) and with ClassFieldTheory §7.1, none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language (Frobenius polynomials, Weil–Deligne representations, conductors, image conditions) in which Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated; rests on the README's summary and its sources.

## Not verifiable

- Serre, *Local Fields*, VI §2 (Characters target) and XV §2 (behind ClassFieldTheory §7.1) are recorded as uncertified and were not read.
- That the conflicting open pull requests do not conflict inside this folder is taken from the computed overlap list, not from merging the heads by hand.

## Source issues

- none

## For the human reviewers

- none
