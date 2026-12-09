# Review of IntegrableSystems (pull request #4352 at 22651bd)
Folder: `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/`
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `2279c5e`: the only change in the folder is one import of `Suggested.lean`, now `TauCeti.Geometry.Symplectic.Cotangent.Bundle.Legendre.Basic`, which arrived with the merge of `main` (the pin bump) and makes the file identical to the one on `main`. The file builds at the pins with four `sorry` warnings and nothing else, and no statement changed. Accepted with no finding, one small correction and one format note, both about untouched text; the question of terminology is still left for the human reviewers.

## C01 — Untouched text: §4.1 names a Tau Ceti declaration that the pin has only with the suffix `_iff`

In §4.1 of `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/README.md` (line 658) the unit-mass free-particle generating function is credited to `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction_eq_cotangentGeneratingSource`. A reader who searches the pinned Tau Ceti for it finds nothing: the declaration is `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction_eq_cotangentGeneratingSource_iff`, in `TauCeti/Geometry/Symplectic/Cotangent/GeneratingFunction/Composition/FreeParticle.lean`, and the statement that the function generates the map is `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction` in `TauCeti/Geometry/Symplectic/Cotangent/GeneratingFunction/FreeParticle.lean` (with hypotheses `m ≠ 0`, `t ≠ 0`). Writing one of these two names would make the pointer resolve. The line is the same on `main`, so this is for a separate pull request.

## N01 — Untouched text: the citations of HamiltonianReduction say "Layer 1" and "Layer 3", while that roadmap's layers carry the ids R1 and R3

As in the previous review: the *Needs* line of §4.2 (line 712), the scope paragraph and the supplier contract "From TauCetiRoadmap.SymplecticGeometry.HamiltonianReduction" cite "Layers 1 and 3"; the headings there are R1 and R3. The titles agree, so the citations can be followed; "R1", "R3" (and "§R1.6" for the cotangent lift) would be searchable. It predates this pull request.

## Previous findings

- The previous report had no finding (R01, …) and no small correction; its one format note, N01, concerns untouched text and is written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `mfderiv_legendreMap_lagrangianVectorField` (§3.1), the statement the changed import supplies `TauCeti.legendreMap` for | `L = ½mv² − V(q)` on ℝ, `m ≠ 0`; `ω = −dλ`, `ι_(X_H)ω = dH` | `FL(q,v) = (q, mv)`, bijective; `X_L = (v, −V′/m)`; `D FL·X_L = (v, −V′)`; `H = p²/2m + V`, `X_H = (p/m, −V′) = (v, −V′)` | equal; `m = 0` excluded by regularity | none |
| Changed import `…Cotangent.Bundle.Legendre.Basic` | module at the pin | declares `legendreMap`, `lagrangianEnergy`, `fiberHessian`, `IsRegularLagrangian`, `cartanForm`; the file `Legendre.lean` no longer exists, `Legendre/` has six modules | the import resolves; the old one would not | none |

The rows for the untouched statements stand as in the previous review, of `2279c5e`.

- Source locators checked against the text: 0 (the change touches no prose, statement or locator; no target of the seeded sample falls in the changed line).
- Library declarations opened at the pin: `TauCeti.legendreMap`, `TauCeti.IsRegularLagrangian`, `TauCeti.isInvertible_mfderiv_legendreMap_iff` (`TauCeti/Geometry/Symplectic/Cotangent/Bundle/Legendre/Basic.lean`); `TauCeti.freeParticleGeneratingFunction`, `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction` (`…/GeneratingFunction/FreeParticle.lean`); `…_eq_cotangentGeneratingSource_iff` (`…/GeneratingFunction/Composition/FreeParticle.lean`). Every other backticked `TauCeti.*` name of the README and the Lean file was searched for at the pin and found.
- Cross-roadmap citations resolved: HamiltonianReduction R1 and R3 at this head (cited as Layers 1 and 3, N01); no other citation is affected by the change.
- Record: against `main` the folder differs only in the nine prose lines of `README.md` reviewed before; `Suggested.lean` is identical to `main`; no layer, item, heading or declaration removed, renumbered or retitled.
- Automatic checks: text scanners all pass on a fresh run. Dependency check: `depcheck: 36 roadmaps, 157 edges, 0 problem(s)`. Targeted build of the `Suggested` module: completed, four `sorry` warnings (lines 75, 110, 125, 153), nothing else.
- Files outside the folder: against the merge base, none beyond the other roadmap folders of this pull request and the family index files of `TauCetiRoadmap/SymplecticGeometry/`.
- Pull request text against the head, for this folder: accurate (a prose-only rename; "Only comments change in the Suggested.lean files" holds here, where the file does not differ from `main`); the conflicts with the two open tree-wide pull requests lie in other folders and the description states the order.
- Downstream-use check: not run (incremental re-review; no statement changed).

Overlap check: read BertrandsTheoremAndTheKeplerProblem, CotangentLagrangian, HamiltonianReduction; the cotangent-lift momentum map is owned by HamiltonianReduction §R1.6 and cited here; the §4.2 central-force targets are owned here and cited by BertrandsTheoremAndTheKeplerProblem; the change adds no object.

Source independence: changed passages only: 1 changed line (an import), no prose and no source to compare; largest share by a rough count Arnold and Sjamaar, 4 each of about 21 locators, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: The headline targets are the Liouville–Arnold theorem, Duistermaat's obstruction to global action–angle coordinates (Duistermaat 1980; Sjamaar 2011), Hamiltonian monodromy (Efstathiou–Giacobbe–Mardešić–Sugny 2017; Zung 2003) and Conley–Zehnder's fixed-point theorem (1983), prerequisites of current work on integrable systems and symplectic topology; rests on the README's summary and references.

## Not verifiable

- Marsden–Ratiu, Ch. 11 (cited in §3.3): no legal copy available; settled as uncertified. Untouched by this change.

Automatic checks set aside as false positives: the reported build failure was a compiled Tau Ceti module missing from the shared library build, not a defect of the file (after building the imported modules the file builds with `sorry` as the only warning); the reported changes outside the folder are the other roadmap folders of this same pull request, each with a review of its own.

## Source issues

- none

## For the human reviewers

- Terminology: the pull request renames "moment map" to "momentum map" in prose while the pinned Tau Ceti declarations keep `IsMomentMap` and `CotangentBundle.momentMap` (README §3.3, lines 616–621). Both terms are in the refereed literature (Marsden–Ratiu: momentum; Cannas da Silva: moment); which the project uses is yours to decide.
