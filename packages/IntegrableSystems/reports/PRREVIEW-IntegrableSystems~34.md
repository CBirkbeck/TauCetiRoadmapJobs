# Review of IntegrableSystems (pull request #4352 at 36aec1b)
Folder: `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/`
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `22651bd`: the only change in the folder is the *Needs* line of §4.2, which now cites "HamiltonianReduction §R1 and §R3" in place of "Layers 1 and 3"; it arrived with the merge of `main`, which already has the line, so against `main` the folder is still the nine renamed prose lines. Both ids exist at this head and on `main`, and they state what §4.2 uses (the cotangent-lift momentum map and regular reduction). Accepted with no finding, one small correction and two format notes, none blocking; the question of terminology is still left for the human reviewers.

## C01 — Untouched text: §4.1 names a Tau Ceti declaration that the pin has only with the suffix `_iff`

In §4.1 of `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/README.md` (line 658, and again in the supplier contract "From Tau Ceti", line 1341) the unit-mass free-particle generating function is credited to `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction_eq_cotangentGeneratingSource`. A reader who searches the pinned Tau Ceti for it finds nothing: the declaration is `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction_eq_cotangentGeneratingSource_iff`, in `TauCeti/Geometry/Symplectic/Cotangent/GeneratingFunction/Composition/FreeParticle.lean`, and the statement that the function generates the map is `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction` in `TauCeti/Geometry/Symplectic/Cotangent/GeneratingFunction/FreeParticle.lean`. Writing one of these two names would make the pointer resolve. The line is the same on `main`, so this can go in a separate pull request.

## N01 — Four further citations of HamiltonianReduction still say "Layer 1" and "Layer 3"

The *Needs* line of §4.2 now uses the ids R1 and R3, but the statement of §4.2 just above it (line 703, "HamiltonianReduction Layer 3"), the Dependencies of Layer 4 (line 810, "HamiltonianReduction Layer 1"), the scope paragraph (line 1231, "Layers 1 and 3") and the supplier contract "From TauCetiRoadmap.SymplecticGeometry.HamiltonianReduction" (lines 1377–1379) keep the old form, so the README now cites one supplier in two ways. HamiltonianReduction has no heading "Layer 1" or "Layer 3"; "R1" and "R3" (and "§R1.6" for the cotangent lift, "§R3.0a" for the regular reduced space) would make all five searchable. These lines predate this pull request.

## N02 — Untouched text: the Dependencies of Layer 4 name only HamiltonianReduction's first layer

The Dependencies of Layer 4 (line 810) list "HamiltonianReduction Layer 1", while §4.2 of that layer also uses the regular reduced space of R3, as its own *Needs* line says. Adding R3 there would make the layer's list agree with its section.

## Previous findings

- The previous report had no finding (R01, …). Its small correction C01 (untouched text) is not repaired and is written again as C01; its format note N01 is partly repaired (line 712 now reads "HamiltonianReduction §R1 and §R3") and the rest is written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.2: `L` is the cotangent-lift momentum map of SO(2) on ℝ² ∖ {0} (the statement whose *Needs* line changed; HamiltonianReduction §R1.6, `μ(q,p)(ξ) = p(ξ_Q(q))`) | `ξ_Q(q) = ξ(−q₂, q₁)`; polar form `p = p_r e_r + (L/r) e_θ`, `ξ_Q = ξ r e_θ` | `p(ξ_Q) = ξ(q₁p₂ − q₂p₁) = ξL`; polar: `ξ r · L/r = ξL` | both sides `ξL` | none |
| §4.2: the level `L = ℓ` modulo rotations is the regular reduced space of HamiltonianReduction §R3.0a | `dL = (p₂, −p₁, −q₂, q₁)`; SO(2) on `q ≠ 0`; `G_c` for abelian SO(2) | `dL ≠ 0` whenever `q ≠ 0`, so every ℓ is regular; action free, proper (compact group); `G_c = SO(2)`; dimension `4 − 1 − 1 = 2 = dim T*ℝ_(>0)` | hypotheses of §R3.0a hold | none |

The rows for the untouched statements stand as in the previous review, of `22651bd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2 | HamiltonianReduction §R1 | yes: "R1: smooth actions, momentum maps and equivariance", at this head and on `main` | yes: §R1.6 states the general cotangent lift, `μ(q, p)(ξ) = p(ξ_Q(q))`, a group-level momentum map, and names `TauCeti.CotangentBundle.momentMap` | the lifted rotations of SO(n) are a bullet of §R1.6 as well |
| §4.2 | HamiltonianReduction §R3 | yes: "R3: regular reduction and its universal property", at this head and on `main` | yes: §R3.0a constructs `Z/G_c` for a regular value with `G_c` acting freely and properly | hypotheses computed in the table above |

- Source locators checked against the text: 0 (the change touches no statement and no locator; no target of the seeded sample falls in the changed line).
- Library declarations opened at the pin: `TauCeti.CotangentBundle.momentMap` (used in `TauCeti/Geometry/Symplectic/Coadjoint/LieGroup.lean` and the cotangent reduction modules); the search for the name of C01 repeated, with the same result.
- Cross-roadmap citations resolved: 2 (the table above); HamiltonianReduction's list of downstream consumers names this roadmap with "the momentum maps of R1 and the regular quotients of R3", which agrees.
- Record: against `main` the folder differs in the nine renamed prose lines of `README.md` only (line 712 is identical to `main`, where the tree-wide change of citation ids put it); `Suggested.lean` is identical to `main`; no layer, item, heading or declaration removed, renumbered or retitled.
- Automatic checks: text scanners all pass. Dependency check: `depcheck: 24 roadmaps, 102 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: four `sorry` warnings (lines 75, 110, 125, 153), nothing else.
- Files outside the folder: against the merge base, none beyond the other roadmap folders of this pull request and the family index files of `TauCetiRoadmap/SymplecticGeometry/`.
- Pull request text against the head, for this folder: accurate (against `main` the folder's diff is a pure rename of prose, as the description says); no other open pull request changes this roadmap.
- Downstream-use check: not run (incremental re-review; no statement changed).

Overlap check: read BertrandsTheoremAndTheKeplerProblem, CotangentLagrangian, HamiltonianReduction; the cotangent-lift momentum map is owned by HamiltonianReduction §R1.6 and regular reduction by its §R3, both cited here; the §4.2 central-force targets are owned here; the change adds no object.

Source independence: changed passages only: 1 changed line (a supplier citation), no prose and no source to compare; largest share by a rough count Arnold and Sjamaar, 4 each of about 21 locators, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: The headline targets are the Liouville–Arnold theorem, Duistermaat's obstruction to global action–angle coordinates (Duistermaat 1980; Sjamaar 2011), Hamiltonian monodromy (Efstathiou–Giacobbe–Mardešić–Sugny 2017; Zung 2003) and Conley–Zehnder's fixed-point theorem (1983), prerequisites of current work on integrable systems and symplectic topology; rests on the README's summary and references.

## Not verifiable

- Marsden–Ratiu, Ch. 11 (cited in §3.3): no legal copy available; settled as uncertified. Untouched by this change.

## Source issues

- none

## For the human reviewers

- Terminology: the pull request renames "moment map" to "momentum map" in prose while the pinned Tau Ceti declarations keep `IsMomentMap` and `CotangentBundle.momentMap` (README §3.3, lines 616–621). Both terms are in the refereed literature (Marsden–Ratiu: momentum; Cannas da Silva: moment); which the project uses is yours to decide.
