# Review of IntegrableSystems (pull request #4352 at 2279c5e)
Folder: `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `109d9bc`. The change replaces "moment map" by "momentum map" in nine lines of prose of `README.md` (§3.3, the Layer 3 dependencies, §4.2, the scope paragraph and two supplier contracts) and touches no statement, hypothesis, locator, Lean identifier or heading; the two statements the changed lines carry (Noether's theorem in §3.3 and the angular momentum as a cotangent-lift momentum map in §4.2) were recomputed, their citations opened, and nothing was found wrong. Accepted with no finding, no small correction and one format note about untouched text; one question of terminology is left for the human reviewers.

## N01 — Untouched text: the citations of HamiltonianReduction say "Layer 1" and "Layer 3", while that roadmap's layers carry the ids R1 and R3

In `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/README.md`, the *Needs* line of §4.2 (line 712), the scope paragraph (line 1231) and the supplier contract "From TauCetiRoadmap.SymplecticGeometry.HamiltonianReduction" (lines 1377–1379) cite "Layers 1 and 3"; the headings there are "R1: smooth actions, momentum maps and equivariance" and "R3: regular reduction and its universal property". The titles agree (also after this rename), so the citations resolve; writing "R1" and "R3" (and "§R1.6" for the cotangent lift) would let a reader search for them. This predates the pull request and is for a separate one.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3, Hamiltonian Noether identity `{⟨μ, ξ⟩, H} = −dH(ξ_(T*Q))` | README conventions `ι_(X_f)σ = df`, `{f, g} = df(X_g)` | `{μ_ξ, H} = dμ_ξ(X_H) = σ(ξ_M, X_H) = −σ(X_H, ξ_M) = −dH(ξ_M)`; pin: bracket zero iff `mvfderiv f (a Z) = 0` | sign and direction agree with `TauCeti.SmoothTwoForm.IsMomentMap.poissonBracket_eq_zero_iff` | none |
| §3.3, Noether quantity `J_ξ = ⟨FL(v), ξ_Q(πv)⟩` equals cotangent-lift momentum map ∘ FL | pinned body of `TauCeti.CotangentBundle.momentMap` | pin: `ξ ↦ z.2 (fundamentalVectorField ξ z.proj)`; at `z = FL(v)`: `FL(v)(ξ_Q(πv))`; `L = ½mv²`, translation: `J = mv`, `d/dt = mv̇ = 0` | equal | none |
| §3.3 Check (Galilean boost) | `L = ½mv²`, `ξ_Q = t` | `δL = mv = d(mq)/dt`, `J = mvt − mq`, `dJ/dt = mv̇t + mv − mv = mv̇t = 0` on solutions; without `B_ξ`: `mv ≠ 0` | true, discriminating | none |
| §4.2, `L = q₁p₂ − q₂p₁` is the momentum map of the cotangent lift of the rotation action of SO(2) | generator of counter-clockwise rotation | `ξ_Q(q) = (−q₂, q₁)`; `μ(q, p)(ξ) = p(ξ_Q(q)) = −p₁q₂ + p₂q₁ = L`; at `q = (1, 0)`, `p = (0, 1)`: both sides 1; clockwise generator gives −1 | equal for the counter-clockwise generator | none |
| Supplier contract: cotangent-lift momentum map `μ(q, p)(ξ) = p(ξ_Q(q))` from HamiltonianReduction Layer 1 | HamiltonianReduction README at this head, §R1.6 "The general cotangent lift" | same formula there, with *In Tau Ceti:* `TauCeti.CotangentBundle.momentMap`, `…isEquivariantMomentMap_momentMap` | citation resolves; title of R1 at this head is "smooth actions, momentum maps and equivariance", as quoted | none |
| §3.3 locator: Cannas da Silva, Thm. 24.1, p. 147 | `cds` line 197 (contents: 24.1 on p. 147), lines 5746–5764 | printed page 146 precedes; Theorem 24.1 (Noether): invariance of `f` against constancy of `μ` along the flow of `f`; proof computes `L_(v_f) μ_X = −L_(X#) f` | supports the Hamiltonian form as cited (direction used here: invariant ⇒ conserved) | none |

- Source locators checked against the text: 1 (`cds` Thm. 24.1, p. 147); of the seeded sample, §3.3 and §4.2 fall in the changed passages, the others lie in untouched, unaffected text.
- Library declarations opened at the pin: `TauCeti.SmoothTwoForm.IsMomentMap` and `…IsMomentMap.poissonBracket_eq_zero_iff` (`TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`), `TauCeti.CotangentBundle.momentMap` and `TauCeti.CotangentBundle.isEquivariantMomentMap_momentMap` (`TauCeti/Geometry/Symplectic/Cotangent/Bundle/MomentMap.lean`): all four exist under the names the README keeps.
- Cross-roadmap citations resolved: HamiltonianReduction R1 (§R1.6) and R3 at this head; BertrandsTheoremAndTheKeplerProblem cites §4.2 of this roadmap and is unaffected (no id or heading changes).
- Record: no layer, item, heading or Lean declaration removed, renumbered or retitled; `Suggested.lean` unchanged; no remaining "moment map" in the folder outside Lean identifiers.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else.
- Files outside the folder: none beyond the other roadmap folders of this pull request and the family index files of `TauCetiRoadmap/SymplecticGeometry/`.
- Pull request text against the head, for this folder: accurate (prose only, Lean identifiers and paths kept, no heading renamed here, cited titles untouched); the conflicts with two other open pull requests lie in GaugeQuiltFieldTheory and GeometricQuantization, not here, and the description states the order.
- Downstream-use check: not run (a review of a change; no statement changed).

Overlap check: read BertrandsTheoremAndTheKeplerProblem, CotangentLagrangian, HamiltonianReduction; the cotangent-lift momentum map is owned by HamiltonianReduction §R1.6 and cited here; the §4.2 central-force targets are owned here and cited by BertrandsTheoremAndTheKeplerProblem; the change adds no object.

Source independence: changed passages only: 9 changed lines compared with 1 source (`cds`, Thm. 24.1), none shared (the source's own term is "moment map"; Marsden–Ratiu, cited in §3.3, is uncertified and was not read); largest share by a rough count Arnold and Sjamaar, 4 each of about 21 locators; arrangement not compared (no layer added, removed or reordered).

Research link: The headline targets are the Liouville–Arnold theorem, Duistermaat's obstruction to global action–angle coordinates (Duistermaat 1980; Sjamaar 2011), Hamiltonian monodromy (Efstathiou–Giacobbe–Mardešić–Sugny 2017; Zung 2003) and Conley–Zehnder's fixed-point theorem (1983), prerequisites of current work on integrable systems and symplectic topology; rests on the README's summary and references.

## Not verifiable

- Marsden–Ratiu, Ch. 11 (cited in §3.3 for the Lagrangian form with a boundary term): no legal copy in the sources cache; settled as uncertified. The cited passage's statement is unchanged by this pull request.

## Source issues

- **Gap** in cds at Theorem 24.1, printed page 147: the source says invariance of a function under the group is equivalent to the momentum map being constant along its Hamiltonian flow; it should assume the group connected for the converse (the proof is infinitesimal; for a finite group the momentum map is zero and the converse fails); affects nothing.

## For the human reviewers

- Terminology: the pull request renames "moment map" to "momentum map" in prose while the pinned Tau Ceti declarations keep `IsMomentMap` and `CotangentBundle.momentMap` (README §3.3, lines 616–621). Both terms are in the refereed literature (Marsden–Ratiu: momentum; Cannas da Silva: moment); which the project uses is yours to decide.
