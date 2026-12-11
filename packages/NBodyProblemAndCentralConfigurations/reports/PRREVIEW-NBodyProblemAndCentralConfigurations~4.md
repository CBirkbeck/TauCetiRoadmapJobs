# Review of NBodyProblemAndCentralConfigurations (pull request #4352 at ee83a0b)

**Verdict:** accepted

**Summary.** An incremental re-review of 51 changed lines since `22651bd`. Accepted: no finding. The 51 lines are the generated `STATUS.md` and `PROGRESS.md` that the merge of `main` brought into the folder; they are identical to the files on `main`, and against `main` this pull request still changes one word of the folder ("moment maps" becomes "momentum maps" in the scope sentence about HamiltonianSystems). `README.md` and `Suggested.lean` are unchanged since the previous review, and the file elaborates. Two small corrections and one format note are carried from the previous review, all in text this pull request does not touch and none blocking; nothing new is left for a human to decide.

## C01 — Untouched text: `README.md`, D.4 (lines 140–141 and the Checks at lines 153–155): three sentences hold only when the total mass is not zero

The Conventions admit arbitrary real masses and the junk centre of mass `0` when `Σ mⱼ = 0`, so a reader takes D.4 at that generality and is told things the definition does not satisfy. Masses `1, −2, 1` at `−1, 0, 1` on a line have accelerations `−7/4, 0, 7/4`, so the configuration is central with `lam = −7/4` (centre of mass the junk value `0`); translated to `0, 1, 2` the accelerations are the same but `−lam·xⱼ` is `0, 7/4, 7/2`, so it is not central. Hence "Central configurations are closed under similarity" fails for total mass `0`. Likewise "`n = 2`: every collision-free configuration is central" fails for masses `1, −1` at `0, 1` (acceleration of body `0` is `−1`, while `−lam·(x₀ − 0) = 0`), and the `n = 1` Check uses `x₀ − c = 0`, which needs `m₀ ≠ 0`.

The smallest change, for a separate pull request: add "when the total mass is not zero" to the similarity sentence and to the `n = 1` and `n = 2` Checks. This pull request need not touch it.

## C02 — Untouched text: `Suggested.lean`, `triangular_spectrum_of_gt`, `triangular_spectrum_of_eq`, `not_isLyapunovStable_triangular`: `0 < μ` and `μ < 1` follow from the other hypothesis

`27μ(1 − μ) > 1` (respectively `= 1`) gives `μ(1 − μ) > 0`, which is `0 < μ < 1`. The two binders could be dropped from these three signatures, or kept for uniformity with `triangular_spectrum_of_lt` (where they are needed: `μ = −1` gives `27μ(1 − μ) = −54 < 1`) with a clause in 4.2 saying they are implied. For a separate pull request.

## N01 — Untouched text: `README.md`, lines 109, 579, 655, 689: four sentences report how the text was produced

"both checked as polynomial identities for two bodies", "No open source with complete proofs of the statements of this layer was found", "were checked symbolically", "A grid check is not the proof". Each would read better as mathematics (for 4.2, one evaluated instance such as `μ = ½`: `a = 3/4`, `b = 0`, `c = 9/4`, `k = 27/16`).

## Previous findings

- The previous report (of `22651bd`, accepted) has no finding R01, R02, …: nothing to repair. Its small corrections C01, C02 and its format note N01 lie in text unchanged at this head and are written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Euler's identity `Σ mⱼ⟨xⱼ, aⱼ⟩ = −U`, about every origin (cited by the added status text; used by 2.1) | masses 1, 3 at 0, 2; same shifted to −5, −3 | `a₀ = 3/4`, `a₁ = −1/4`; `0 + 3·2·(−1/4) = −3/2`; shifted `−15/4 + 9/4 = −3/2`; `U = 3/2` | true | none |
| 2.1 Lagrange–Jacobi `Ï = 4T − 2U` (cited by the added status text) | `I = Σ mⱼ‖xⱼ‖²`, no factor ½ | `İ = 2Σ m⟨x,v⟩`; `d/dt Σ m⟨x,v⟩ = Σ m‖v‖² + Σ m⟨x,a⟩ = 2T − U` | true | none |
| 2.4 Sundman `‖C‖² + J² ≤ 2IT` (cited by the added status text) | one body, mass 1, `x = (1,0)`, `v = (a,b)` | `‖C‖² = (a²+b²) − a² = b²`; `J² = a²`; `2IT = a² + b²` | true, with equality | none |
| Scope sentence (`README.md` line 764): HamiltonianSystems develops Noether's theorem and momentum maps abstractly | HamiltonianSystems at its open head | its README line 438 states Noether, `dH(Z_M) = 0 ⇒ {μ_Z, H} = 0`; line 61 defines the map; no n-body content | true; no dependency | none |
| D.4 similarity and Checks | masses 1,−2,1 at −1,0,1 and at 0,1,2; masses 1,−1 at 0,1 | accelerations `−7/4, 0, 7/4` against `0, 7/4, 7/2`; `−1` against `0` | false for total mass `0` | C01 |
| 4.2 hypotheses | `27μ(1−μ) > 1`; `μ = −1` | `μ(1−μ) > 1/27 > 0 ⇒ 0 < μ < 1`; `−54 < 1` | redundant in three signatures | C02 |

The rows of the other statements stand as in the previous review, of `22651bd`: `README.md` and `Suggested.lean` are byte-for-byte unchanged since then.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, Hamiltonian systems (line 764) | HamiltonianSystems, Layer 3 | yes, at its open head | yes: Noether's theorem and the map are there; named as a neighbour, not a supplier | no dependency |
| 4.4 (unchanged; named by the added status text) | LyapunovStabilityOfODEs 1.1, 1.2, 5.3 | yes, on main (lines 82, 101, 519) | yes: forward solutions, Lyapunov stability, instability from the linearization | none |

- Source locators checked against the text: 0 this round; the added lines carry no locator and no sampled target lies in changed text.
- Library declarations opened at the pin: 1 (`TauCeti.angularMomentum`, `TauCeti/Geometry/Symplectic/Hamiltonian/CentralForce.lean`); the pinned Tau Ceti has no `NBody` module, so the declarations the status file links to are not at this branch's pin and no item of the README can name them yet. The pins did not change since `22651bd`.
- Cross-roadmap citations resolved: HamiltonianSystems (open new roadmap); LyapunovStabilityOfODEs 1.1, 1.2, 5.3 (main); IntegrableSystems §I4 (this head, kept by its "Earlier numbering" line); RestrictedThreeBody (open head).
- Record against the merge base: 4 layers, none removed, retitled or added; no heading and no Lean declaration changed. Against the tip of `main` the folder differs in the one README line only; `STATUS.md` and `PROGRESS.md` equal main's.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else. No change outside the folders the pull request declares as its own.
- The pull request's text agrees with the head for this folder: one prose rename, "moment of inertia" kept, no Lean change; the generated status files come from `main` and need no mention.
- Overlap check: read RestrictedThreeBody, BertrandsTheoremAndTheKeplerProblem, LyapunovStabilityOfODEs, IntegrableSystems (SymplecticGeometry), HamiltonianSystems; nothing shared: Lyapunov stability is owned by LyapunovStabilityOfODEs, the restricted Hamiltonian by RestrictedThreeBody, the Kepler problem by IntegrableSystems, Noether's theorem and momentum maps by HamiltonianSystems and IntegrableSystems.

Source independence: changed passages only: 2 generated files (51 lines) compared with 0 sources (they cite none and describe library declarations), none shared; largest share Moeckel2014, 12 of 18 locators counted in the layers; contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 3 is the base of the theory of central configurations whose Morse-theoretic and finiteness questions Moeckel (2014) surveys; Layer 2 is Sundman's total collapse theorem as in Volchan (2008) and the bounded-motion criterion of Montgomery (2014). Rests on the README's summary and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for retired roadmap names flagged HamiltonianSystems in the scope section; the sentence names it as a neighbouring roadmap this one does not depend on, not as a supplier, and that roadmap exists as an open pull request.

## Source issues

- none

## For the human reviewers

- **Scope.** Unchanged by this pull request: the sources are lecture notes on authors' pages (Moeckel, Tong) and arXiv articles; the results are classical (Euler, Lagrange, Moulton, Sundman, Routh). No refereed monograph is cited (`README.md`, References).
- **Scope.** The description says the Lean names (`IsMomentMap` and others) keep "moment" until Tau Ceti renames them; this folder names none of them, so nothing here depends on that decision.
