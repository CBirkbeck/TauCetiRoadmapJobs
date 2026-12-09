# Review of NBodyProblemAndCentralConfigurations (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `29845f9`. Accepted: no finding. The change is one word in the scope section ("moment maps" becomes "momentum maps" in the sentence about HamiltonianSystems); the sentence was read against that roadmap at its open head, the statements of Layer 1 that it cites were recomputed, the layers and Lean declarations were compared with the merge base (none removed, retitled or changed), and `Suggested.lean` elaborates. There are two small corrections and one format note, all in text this pull request does not touch and none blocking; nothing is left for a human to decide beyond the two standing notes on the kind of sources.

## C01 — Untouched text: `README.md`, D.4 (lines 140–141 and the Checks at lines 153–155): three sentences hold only when the total mass is not zero

The Conventions admit arbitrary real masses and the junk centre of mass `0` when `Σ mⱼ = 0`, so a reader takes D.4 at that generality and is told things the definition does not satisfy. Masses `1, −2, 1` at `−1, 0, 1` on a line have accelerations `−7/4, 0, 7/4`, so the configuration is central with `lam = −7/4` (centre of mass the junk value `0`); translated to `0, 1, 2` the accelerations are the same but `−lam·xⱼ` is `0, 7/4, 7/2`, so it is not central. Hence "Central configurations are closed under similarity" fails for total mass `0`. Likewise "`n = 2`: every collision-free configuration is central" fails for masses `1, −1` at `0, 1` (acceleration of body `0` is `−1`, while `−lam·(x₀ − 0) = 0`), and the `n = 1` Check uses `x₀ − c = 0`, which needs `m₀ ≠ 0`.

The smallest change, for a separate pull request: add "when the total mass is not zero" to the similarity sentence and to the `n = 1` and `n = 2` Checks. This pull request need not touch it.

## C02 — Untouched text: `Suggested.lean`, `triangular_spectrum_of_gt`, `triangular_spectrum_of_eq`, `not_isLyapunovStable_triangular`: `0 < μ` and `μ < 1` follow from the other hypothesis

`27μ(1 − μ) > 1` (respectively `= 1`) gives `μ(1 − μ) > 0`, which is `0 < μ < 1`. The two binders could be dropped from these three signatures, or kept for uniformity with `triangular_spectrum_of_lt` (where they are needed: `μ = −1` gives `27μ(1 − μ) = −54 < 1`) with a clause in 4.2 saying they are implied. For a separate pull request.

## N01 — Untouched text: `README.md`, lines 109, 579, 655, 689: four sentences report how the text was produced

"both checked as polynomial identities for two bodies", "No open source with complete proofs of the statements of this layer was found", "were checked symbolically", "A grid check is not the proof". Each would read better as mathematics (for 4.2, one evaluated instance such as `μ = ½`: `a = 3/4`, `b = 0`, `c = 9/4`, `k = 27/16`).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Scope sentence (line 764): HamiltonianSystems develops Noether's theorem and momentum maps abstractly | HamiltonianSystems at its open head | Layer 3 "infinitesimal symmetries and moment maps" states Noether: `dH(Z_M) = 0 ⇒ {μ_Z, H} = 0`; no n-body content there | true; no dependency | none |
| 1.1 momentum (cited by line 764: proved on the equations of motion) | masses 1, 3 at 0, 2 on a line | `a₀ = 3·2/8 = 3/4`, `a₁ = −1·2/8 = −1/4`; `Σ mⱼaⱼ = 3/4 − 3/4 = 0` | true | none |
| 1.3 angular momentum (same) | masses `m₀, m₁` at `(1,0)`, `(0,2)`; `a = e₁`, `b = e₂` | `(i,j) = (0,1)` term `0·0 − 2·1 = −2`; `(1,0)` term `1·2 − 0·0 = 2`; sum `0` | true | none |
| 1.2 energy, Check of Layer 1 | circular two-body solution, unit masses, radius ½, angular speed √2 | speed `√2/2`; `T = ½·2·½ = ½`, `U = 1`, `H = −½`; `C = 2·½·(√2/2) = √2/2`; centripetal `2·½ = 1 = 1/1²` | true | none |
| D.4 similarity and Checks | masses 1,−2,1 at −1,0,1 and at 0,1,2; masses 1,−1 at 0,1 | accelerations `−7/4, 0, 7/4` against `0, 7/4, 7/2`; `−1` against `0`; `lam·I = −7/2 = U` | false for total mass `0` | C01 |
| 4.2 hypotheses | `27μ(1−μ) > 1`; `μ = −1` | `μ(1−μ) > 1/27 > 0 ⇒ 0 < μ < 1`; `−54 < 1` | redundant in three signatures | C02 |

- Source locators checked against the text: 0 this round; the changed line carries no locator, and no sampled target lies in changed or affected text.
- Library declarations opened at the pin: 2 (`TauCeti.angularMomentum`, `TauCeti/Geometry/Symplectic/Hamiltonian/CentralForce.lean`; `IsMomentMap.poissonBracket_eq_zero_iff`, `TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`); both exist.
- Cross-roadmap citations resolved: HamiltonianSystems (open new roadmap, Layer 3); LyapunovStabilityOfODEs 1.1, 1.2, 5.3 (main); SymplecticGeometry, IntegrableSystems §I4 (this head: Layer 4, kept by that README's "Earlier numbering" line); RestrictedThreeBody (open head).
- Record against the merge base: 4 layers, none removed, retitled or added; no heading and no Lean declaration changed.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` (unchanged by this pull request) elaborates with 21 `sorry` warnings and nothing else. No change outside the folders the pull request declares as its own.
- The pull request's text agrees with the head for this folder: one prose rename, "moment of inertia" kept (Layer 2's title and D.4), no Lean change.
- Previous review (accepted, no finding): nothing to repair; its small remarks lie in untouched text and are carried above as C01, C02, N01.
- Overlap check: read RestrictedThreeBody, BertrandsTheoremAndTheKeplerProblem, LyapunovStabilityOfODEs, IntegrableSystems (SymplecticGeometry), HamiltonianSystems; nothing shared: Lyapunov stability is owned by LyapunovStabilityOfODEs, the restricted Hamiltonian by RestrictedThreeBody, the Kepler problem by IntegrableSystems (which lists the n-body problem as not treated), Noether's theorem and momentum maps by HamiltonianSystems and IntegrableSystems 3.3.

Source independence: changed passages only: 1 passage compared with 0 sources (the changed sentence cites none and is the roadmap's own scope statement), none shared; largest share Moeckel2014, 12 of 18 locators counted in the layers; contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 3 is the base of the theory of central configurations whose Morse-theoretic and finiteness questions Moeckel (2014) surveys; Layer 2 is Sundman's total collapse theorem as in Volchan (2008) and the bounded-motion criterion of Montgomery (2014). Rests on the README's summary and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for retired roadmap names flagged HamiltonianSystems in the scope section; the sentence names it as a neighbouring roadmap this one does not depend on, not as a supplier, and that roadmap exists as an open pull request.

## Source issues

- none

## For the human reviewers

- **Scope.** Unchanged by this pull request: the sources are lecture notes on authors' pages (Moeckel, Tong) and arXiv articles; the results are classical (Euler, Lagrange, Moulton, Sundman, Routh). No refereed monograph is cited (`README.md`, References).
- **Scope.** The description says the Lean names (`IsMomentMap` and others) keep "moment" until Tau Ceti renames them; this folder names none of them, so nothing here depends on that decision.
