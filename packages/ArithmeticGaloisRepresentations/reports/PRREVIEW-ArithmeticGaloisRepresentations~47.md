# Review of ArithmeticGaloisRepresentations (pull request #4811 at e402987)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `340fcd3` (0 lines), so this round read the pull request's title and description against the folder's change from the base. Every sentence they give about this folder agrees with the head, and they leave out no change a reader must know of. No finding and no small correction; one format note on untouched text, carried over and not blocking. Nothing is left for a human to decide.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 6167) lists only Ch. VII

§2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9, but the entry gives only "Ch. VII, §§7–8".

## Previous findings

- The previous review (at `340fcd3`) had no finding and no small correction. Its N01 is not repaired: the References entry still reads "J. Neukirch, *Algebraic Number Theory*, Grundlehren 322, Springer, 1999, Ch. VII, §§7–8."; untouched text, repeated as N01.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §3.2 character-conductor comparison `a(χ) = characterConductorExp (χ ∘ artinMap)` through ClassFieldTheory §7.1 (the passage the description's sentence on this folder describes; statement unchanged) | Tame quadratic `χ` over `ℚ_p`, `p` odd: `u = 0`, `a = 1`; `U¹` pro-`p` so `χ∘art` kills `U¹`, not `U⁰`: exponent 1. | Holds |
| same, wild | `ℚ₂(i)/ℚ₂`: upper break 1, `1 + u = 2`, conductor `4 = 2²`. `ℚ₂(√2)`: break 2, `1 + u = 3`, conductor `8 = 2³`. | Holds |
| same, unramified | `u` absent, `a = 0`; `χ∘art` trivial on `U⁰ = O^×`, exponent 0 (the README's `n ≥ 0` branch). | Holds |
| same, order-3 character of `Gal(ℚ₃(ζ₉)/ℚ₃)` | Upper jump 1 (lower jump 2 at index 2: `φ(2) = 1`); `1 + 1 = 2`, conductor `9 = 3²`; lower numbering would give 3. | Holds; excludes lower numbering |

The rows for the untouched statements stand as in the previous review, of `340fcd3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.2 (unchanged since `340fcd3`; re-resolved because the description names it) | ClassFieldTheory §7.1 | yes, "7.1 Local reciprocity and conductor comparisons" at this head | yes: `normResidue_map_unitFiltration` and `map_artinMap_unitFiltration_eq_upper`, every `n ≥ 0`, either characteristic | the supplier states the image without a closure (it is closed), which agrees with the closure wording here |
| §3.2 | RamificationOfCompleteDiscretelyValuedFields §4a.1 | yes, "4a.1 The absolute upper filtration, inertia and wild inertia" | yes | unchanged by this pull request |
| supplier contracts | SubspaceTheorem §§0.1–0.2 | yes, "0.1 Absolute values above a place", "0.2 Conjugate absolute values" (on main) | yes | — |

- What changed since `340fcd3`: nothing in the folder (`README.md`, `Suggested.lean`, 0 lines). ClassFieldTheory, RamificationOfCompleteDiscretelyValuedFields and the lake manifest are unchanged since `340fcd3` as well; SubspaceTheorem changed only in its generated progress and status files.
- Pull request text, title: "Close 78 declared supplier gaps …" describes the folder's change (the one gap token `gap:unit-filtration-reciprocity` becomes citations of ClassFieldTheory §7.1 in six README passages and one docstring sentence). Description, the two passages on this folder: (a) "One sentence of a module docstring in `ArithmeticGaloisRepresentations/Suggested.lean` replaces a gap token by the citation" — the diff of `Suggested.lean` is that one sentence, 0 declarations removed, added or restated; (b) the paragraph on ClassFieldTheory §7.1, the three §1.1 names and the SubspaceTheorem subsection — the README diff is exactly these (37 insertions, 24 deletions; one heading added, `### From TauCetiRoadmap.SubspaceTheorem`; no layer removed, retitled or added). No section removed or renumbered, no headline or declaration removed; SubspaceTheorem is a contract subsection for a supplier §2.1 already consumed, as the description says.
- Library declarations opened at the pins: 3. `exteriorPower.baseChangeEquiv` and `exteriorPower.baseChangeEquiv_tmul_ιMulti` in `Mathlib/LinearAlgebra/ExteriorPower/BaseChange.lean`; `TauCeti.exteriorPower.baseChangeEquiv_symm_map` in `TauCeti/LinearAlgebra/ExteriorPower/BaseChange.lean`. All exist under the names the README and the description give.
- No `gap:` token and no "must provide" contract remains in the folder.
- Seeded sample (1.1, 1.10, 1.16, 1.17, 2.3, 2.6, 3.2, 3.4, 5.2, 5.7, 7.7, 7.9, 7.12, 7.13, 7.14): no changed passage falls in any of them; not re-verified, except the §3.2 comparison computed above.
- Changes outside the folders the pull request owns: none (the diff against the base outside `TauCetiRoadmap/` is empty).
- Dependency check: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean`: 20 `declaration uses sorry` warnings, nothing else. Automatic checks: all passed. No Lean statement changed, so no signature was re-compared and no one-tactic probe was run.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties; nothing shared (as in the previous review; nothing in the folder changed). No open pull request drops an id this README cites, this pull request drops none, and the open pull requests that conflict with this one do so in other folders only.

Source independence: changed passages only; no passage changed since `340fcd3`, so 0 passages compared with 0 sources, none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language (Frobenius polynomials, Weil–Deligne representations, conductors, image conditions) in which Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated; rests on the README's summary and its sources.

## Not verifiable

- The description was read as far as its quotation goes; the quotation is cut near its end, and what lies beyond the cut was not checked.
- That the conflicting open pull requests do not conflict inside this folder is taken from the computed overlap list, not from merging the heads by hand.

## Source issues

- none

## For the human reviewers

- none
