# Review of ArithmeticGaloisRepresentations (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `7d85c93`. The change replaces the declared gap on unit-filtration reciprocity by citations of ClassFieldTheory §7.1, which is on `main`, is unchanged by this pull request, and states both forms of reciprocity, finite and absolute, at every depth `n ≥ 0` and in either characteristic. The new supplier contract restates both correctly, and the §3.2 comparison `a(χ) = characterConductorExp (χ ∘ artinMap)` holds on every instance computed (`χ_8` and `χ_{−4}` over `ℚ_2`, tame quadratic, unramified, Artin–Schreier in characteristic `p`). No finding. There are four small corrections: one comes from the change, a `*Needs:*` line that omits the identification the new route uses. The other three, and one format note, are carried over from untouched text. Nothing is left for a human to decide.

## C01 — The Characters target of §3.2 now uses RamificationOfCompleteDiscretelyValuedFields §4a.1, but its *Needs:* line does not list it

Before the change, the reciprocity the comparison used was stated in terms of the absolute upper group `G_K^n` of RamificationOfCompleteDiscretelyValuedFields §4a.1, the group §3.0 records and §3.1 uses for breaks. ClassFieldTheory §7.1 states `map_artinMap_unitFiltration_eq_upper` for its own group, `localAbsoluteUpperRamificationGroup`. So the step "`χ ∘ artinMap` is trivial on `U_K^n` iff `χ` is trivial on `G_K^n`" (README line 2365) now also needs the local-field agreement of the two groups. That agreement is the last bullet of RamificationOfCompleteDiscretelyValuedFields §4a.1, and the new supplier contract names it (line 5600: "which RamificationOfCompleteDiscretelyValuedFields §4a.1 identifies on a local field with its own"). The *Needs:* line of the target (lines 2370–2372) lists §§3a.3 and 4a.3 and ClassFieldTheory §7.1, but not §4a.1. §3.0 records only that restriction maps `G_K^u` onto the finite upper groups and that `G_K^0` and `G_K^{0+}` are Tau Ceti's inertia and wild inertia. It does not record the equality with ClassFieldTheory's group. Adding "§4a.1 (on a local field, the agreement of the absolute upper filtration with that of ClassFieldTheory §7.1)" to the line would close this.

## C02 — Untouched text: `AbsoluteValue.toValuation` (`README.md`, §2.1 *Absolute-value places*, line 1176) is in neither library

The sentence gives the valuation of a finite place as "`AbsoluteValue.toValuation`, defined for every nonarchimedean real absolute value", in the indicative, next to names that are library declarations. Neither pinned library has a declaration of that name (Mathlib has only `AddValuation.toValuation`), so a reader who searches for it finds nothing. Saying that the target defines it would settle this. For a separate pull request.

## C03 — Untouched text: four declarations cited as library declarations (`README.md`, §2.1, lines 1210–1211 and 1243–1244) are not at the pins

`NumberField.nonempty_setOf_liesOver_infinitePlace`, `NumberField.exists_smul_eq_of_liesOver_infinitePlace`, `AbsoluteValue.isNonarchimedean_iff_of_liesOver` and `NumberField.isInfinitePlace_iff_of_liesOver` occur nowhere in Tau Ceti or Mathlib at the pins. Either say that they are in Tau Ceti after the pin, or move the pin when the roadmap is next built. For a separate pull request.

## C04 — Untouched text: the supplier SubspaceTheorem (`README.md`, §2.1 *Needs:*, line 1235) appears in no supplier contract

The *Needs:* line consumes SubspaceTheorem §§0.1 and 0.2, and this is the README's only mention of that roadmap. A short `### From TauCetiRoadmap.SubspaceTheorem` under `## Exact supplier contracts`, naming the two sections and what is assumed of each, would close it. For a separate pull request.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 5901) lists only Ch. VII

§2.1 cites Neukirch Ch. I and Ch. II, but the entry gives only "Ch. VII, §§7–8".

## Previous findings

- The previous review of this folder had no finding. Its small corrections C01, C02, C03 and its format note N01 concern text this change does not touch, and the pins are unchanged since the merge base. They still apply at this head and are repeated above as C02, C03, C04 and N01; N01's line moved from 5902 to 5901.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §3.2 Characters, `a(χ) = characterConductorExp (χ ∘ artinMap)`, `χ_8` over `ℚ_2` | Break 2, `a = 3`. `5 ∈ U²`, `(5,2)_2 = −1`, not a norm; units that are norms are `≡ ±1 mod 8 ⊇ U³`; least `n` is 3 | 3 = 3 |
| Same, `χ_{−4}` (`ℚ_2(i)`) | Units that are norms are `≡ 1 mod 4 = U²`; `−1 ∈ U¹` is not a norm; least `n` is 2; break 1, `a = 1 + 1` | 2 = 2 |
| Same, tame quadratic `ℚ_p(√p)`, `p` odd | `U¹` are squares, hence norms; a non-square unit `u` has `(u,p)_p = −1`; least `n` is 1; break 0 | 1 = 1 |
| Same, unramified or trivial `χ` | `𝒪^× ⊆` norms, so least `n` is 0; `G^0 = I_K ⊆ ker χ` | 0 = 0 |
| Same, `F_p((t))`, `y^p − y = t⁻¹` | Break 1; `U¹` maps onto `Gal`, `U²` to 1; least `n` is 2 | 2 = 2 |
| Contract: finite reciprocity (`normResidue_map_unitFiltration`, ClassFieldTheory `Suggested.lean` on main) | `ℚ_2(√2)`: `G² = G`, `G³ = 1`; `U² → G`, `U³ → 1`. `ℚ_5(√5)`, `n = 0`: `G⁰ = G`, unit 2 has `(2,5)_5 = −1`. `L = K`: both trivial | Holds |
| Contract: "closure of `artinMap(U_F^n)`" against §7.1's image | `U(K,n)` is compact (`isCompact_unitFiltration`), `artinMap` is continuous (`continuous_artinMap`), `G^ab` is Hausdorff, so closure = image. With `Kˣ` in place of `U^n` the image is dense and not closed | Holds, `n ≥ 0` needed |
| Contract: "§4a.1 identifies on a local field with its own" | §4a.1's local-field bullet: `G_K^u` = σ with every finite restriction in `upperRamificationGroup K M u`; ClassFieldTheory's definition is the same infimum over the same Tau Ceti structures | Equal |
| `Suggested.lean` docstring, the changed sentence | §7.1 states both theorems; at the pin Tau Ceti has only depth 0 (`map_artinMap_unitFiltration_zero`); the §3.2 comparison is not among the README's headlines | True |
| Seeded §3.2 locators | Serre 1987 §1.2: starts p. 180, (1.2.1)–(1.2.2) on p. 181; (4.9.1)–(4.9.2) on p. 215. Serre 1961 n° 3.7: (28)–(29) on p. 137, (33) `f(χ) = 1 + φ(c)` on p. 138 | All match |

- Downstream use: `a(χ) = characterConductorExp (χ ∘ artinMap)` for a nonarchimedean local field `K` and a finite-order character `χ` of `G_K`. 7 clauses: `K` → Tau Ceti `IsNonarchimedeanLocalField`; `χ` → Mathlib `Field.absoluteGaloisGroup`; `a(χ)` → §3.2 Artin conductor over the §3.1 breaks; `artinMap` → Tau Ceti `artinMap` (ClassFieldTheory Layer 7); `characterConductorExp` → Tau Ceti (`ClassFieldTheory/Local/Conductor/Basic.lean`, least `n` with `U(K,n) ≤ ker`); reciprocity at every depth → ClassFieldTheory §7.1 `map_artinMap_unitFiltration_eq_upper`; agreement of the two absolute groups → RamificationOfCompleteDiscretelyValuedFields §4a.1 (missing from the *Needs:* line, C01).
- Source locators: the 4 locators of §3.2 in the seeded sample were checked against serre-1987-modular-galois lines 82–107 and 1564–1598, and serre-1961-corps-locaux lines 1284–1327. Serre, *Local Fields* VI §2 is uncertified. The changed passages carry no locator of their own. The README flags no locator as unverified.
- Library declarations opened at the pins: Tau Ceti `artinMap` and `continuous_artinMap` (`ClassFieldTheory/Local/ArtinMap.lean`); `characterConductorExp` (`Local/Conductor/Basic.lean`); `unitFiltration` and `isCompact_unitFiltration` (`LocalField/UnitFiltration/Basic.lean`); `map_artinMap_unitFiltration_zero` (`Local/Unramified.lean`); `normResidue` (`Local/Reciprocity.lean`); `conductorExponent_fixedField_ker`. `normResidue_map_unitFiltration`, `map_artinMap_unitFiltration_eq_upper` and `localAbsoluteUpperRamificationGroup` are absent from Tau Ceti at the pin and declared in ClassFieldTheory's `Suggested.lean` on `main`.
- Cross-roadmap citations resolved: ClassFieldTheory §7.1, byte-identical on `main` and at this head (this pull request adds only §§11.2, 13.2, 13.3 there); RamificationOfCompleteDiscretelyValuedFields §4a.1. No `gap:` token is left in this folder, and no roadmap at this head still has `gap:unit-filtration-reciprocity`. ClassFieldTheory does not cite this roadmap.
- Record: against the merge base no layer, heading, item or Lean declaration is removed, retitled or added (7 layers at both). `main` has not changed this folder since the merge base. The pins are unchanged.
- Pull request text: the description's sentence on `Suggested.lean` (one docstring sentence, no other Lean change), its classification of this gap as one of "sections that `main` already had", and "Every cited roadmap is on `main`" all agree with this head.
- Dependency check: `depcheck: 48 roadmaps, 190 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. Elaboration: `lake env lean` on `Suggested.lean` gives 20 `declaration uses sorry` warnings and nothing else. Automatic checks: all passed.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII and NeronModelsAndSemistableAbelianVarieties. Each cites this roadmap for conductors or image conditions, and none states unit-filtration reciprocity or the character-conductor comparison. Unit-filtration reciprocity is owned by ClassFieldTheory §7.1. ClassFieldTheory's finite-level "character conductors" paragraph is consumed there under Tau Ceti's `conductorExponent_fixedField_ker`. This roadmap's §3.2 comparison is about the representation-theoretic `a(χ)` on `G_K`, a different object, so nothing is owned twice. No open pull request drops an id this README cites, and this pull request drops no id of this roadmap. The open pull requests that conflict with this one do so only in other folders.

Source independence: changed passages only. 6 changed passages (§3.2 route and *Needs:*, Layer 3 Dependencies, the scope bullet, the scope paragraph, the ClassFieldTheory contract, the module docstring) carry no source locator and paraphrase ClassFieldTheory §7.1 in new words. The §3.2 locators were compared with 2 sources (serre-1961-corps-locaux, serre-1987-modular-galois), and no wording is shared. The arrangement was not compared, because no layer was added, removed or reordered.

Research link: the roadmap supplies the Galois-representation language (Frobenius polynomials, Weil–Deligne representations, conductors, image conditions) in which Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated. The conductor comparison of §3.2 is Serre 1961 n° 3.7, Proposition 10, in the local-field setting. This line rests on the README's summary and the sources read.

## Not verifiable

- Serre, *Local Fields*, XV §2 Theorem 2 and VI §2, behind ClassFieldTheory §7.1 and the Characters target, are recorded as uncertified and were not read.
- That no open pull request conflicts in this folder is taken from the computed overlaps; I did not merge the heads by hand.

## Source issues

- none

## For the human reviewers

- none
