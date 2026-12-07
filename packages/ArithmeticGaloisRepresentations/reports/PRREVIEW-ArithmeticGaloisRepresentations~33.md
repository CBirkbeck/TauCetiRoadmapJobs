# Review of ArithmeticGaloisRepresentations (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `ffd6ddd`. The change is one cell of the ownership table in `TauCetiRoadmap/ArithmeticGaloisRepresentations/README.md` (line 5350), which re-cites PadicPeriodRings by the section numbers that roadmap has at this head; every cited section exists there, and the new ranges cover the same mathematics as the old ones, so there is no finding and the folder is accepted. Three small corrections and one format note remain, all in untouched text and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `AbsoluteValue.toValuation` (`README.md`, §2.1 *Absolute-value places*, line 1176) is in neither library

The sentence gives the valuation of a finite place as "`AbsoluteValue.toValuation`, defined for every nonarchimedean real absolute value", in the indicative, beside names that are library declarations. Neither pinned library builds a valuation from an `AbsoluteValue`, so a reader who searches for it finds nothing. Saying that the target defines it would settle it. For a separate pull request.

## C02 — Untouched text: four declarations cited as Tau Ceti's (`README.md`, §2.1, lines 1210–1211 and 1243–1244) are not in the pinned Tau Ceti

`NumberField.nonempty_setOf_liesOver_infinitePlace`, `NumberField.exists_smul_eq_of_liesOver_infinitePlace`, `AbsoluteValue.isNonarchimedean_iff_of_liesOver` and `NumberField.isInfinitePlace_iff_of_liesOver` occur nowhere in Tau Ceti or Mathlib at the pins. Either say that they are in Tau Ceti after the pin, or move the pin when the roadmap is next built. For a separate pull request.

## C03 — Untouched text: the supplier SubspaceTheorem (`README.md`, §2.1 *Needs:*, line 1235) appears in no supplier contract

The *Needs:* line consumes SubspaceTheorem §§0.1 and 0.2, and that is the only mention of the roadmap in the README. A short `### From TauCetiRoadmap.SubspaceTheorem` under `## Exact supplier contracts`, naming the two sections and what is assumed of each, would close it. For a separate pull request.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 5902) lists only Ch. VII

§2.1 cites Neukirch Ch. I and Ch. II, while the entry gives "Ch. VII, §§7–8" only.

## Previous findings

- The previous review (of `96d24f3`, on another pull request) had no finding. Its small corrections C02, C03 and C04 and its format note N02 concern text this change does not touch or affect; they stand at this head and are C01, C02, C03 and N01 above. Its C01 concerned that pull request's description and does not apply here; its N01 (line 1178) lies in untouched text and was not re-examined.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| Changed cell (line 5350): PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | Head headings: 1.1–1.9, 2.1–2.8, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 all present (9+8+3+6+3+4 = 33 sections). | Every id resolves |
| Same scope as main's cell "§§1.1–1.5, 2, 4.1–4.3" | Old 1.1–1.4 → new 1.1–1.9; old 1.5 → 3.1–3.3; old 2 → 2.1–2.8; old 4.1 → 5.1–5.6; 4.2 → 6.1–6.3; 4.3 → 7.1–7.4. Old §3 (envelope) and old 1.6 excluded before; new Layer 4 and 0.4–0.6 excluded now. | Same mathematics cited |
| Cited statement, PadicPeriodRings §1.9: `H⁰`, `H¹(G_K, ℂ_p(i))` | `K = ℚ_p`, `γ` a generator: on `K_m` the operator is `χ(γ)^i − 1`; `i = 1`: nonzero, invertible, both groups 0; `i = 0`: zero, `H⁰ = K`, `H¹ = K·log χ`, dimension 1. | Holds |
| Cited statement, PadicPeriodRings §7.4: `0 → ℚ_p → B_cris^{φ=1} → B_dR/B_dR⁺ → 0` | `1`: `φ(1) = 1`, image 0 modulo `B_dR⁺`. `t`: `φ(t) = pt ≠ t`, so `t ∉ B_cris^{φ=1}`; likewise `t⁻¹` (`φ = p⁻¹t⁻¹`). Constants are the kernel. | Consistent |

- Cross-roadmap citations resolved: 33 section ids of PadicPeriodRings at this head (the pull request's own folder), all found; the only mention of PadicPeriodRings in the folder is line 5350; `Suggested.lean` has none.
- Record: against the merge base no layer, heading, item or Lean declaration is removed, retitled or added (7 layers at both); `Suggested.lean` is byte-identical to the merge base.
- Source locators: the changed passage carries none; no target of the seeded sample lies in the changed or affected text; the README flags no locator as unverified.
- Library declarations: the five names of C01 and C02 searched in the pinned Mathlib and Tau Ceti, absent.
- Dependency check: `depcheck: 51 roadmaps, 241 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. PadicPeriodRings is on main and earlier in the merge order.
- Elaboration: `lake env lean` on `Suggested.lean` gives 20 `declaration uses sorry` warnings and nothing else. Automatic checks: all passed.
- Outside the roadmap folders: the pull request changes nothing outside `TauCetiRoadmap/`; its other folders are its own and reviewed separately.
- Pull request text: the title and description concern PadicPeriodRings and state that consumer citations were updated to the new sections; the head agrees for this folder (one cell, no statement, layer or declaration changed).

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties; each cites this roadmap for its Galois-representation objects and leaves period rings to PadicPeriodRings and PadicHodgeTheory, as the changed cell does; nothing shared. The other open pull requests that conflict with this one do so in other folders' files, not in this folder.

Source independence: changed passages only; 1 passage compared (a table cell of section numbers, no prose from any source), 0 sources, none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language (Frobenius polynomials, Weil–Deligne representations, conductors, image conditions) in which Serre's modularity conjecture (Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated; rests on the README's summary and its cited sources.

## Not verifiable

- Nothing in the changed passage; the sources behind PadicPeriodRings §§1.9 and 7.4 (Fontaine–Ouyang, Brinon–Conrad, Colmez–Fontaine) belong to that folder's review and were not read here.

## Source issues

- none

## For the human reviewers

- none
