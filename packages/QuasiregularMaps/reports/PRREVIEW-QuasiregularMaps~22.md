# Review of QuasiregularMaps (pull request #9427 at cdd9526)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `d163a5c`. I checked the corrected locality statement of §2.5 and its new Check against the definition of §2.1, the supplier citations of §2.5, everything in the README and in other roadmaps that cites §2.5, the fingerprint record, the automatic checks, the elaboration of the unchanged `Suggested.lean`, and the pull request's title and description. The correction is right: `M = ∅` with `K < 1` was the only counterexample to the old sentence, adding `K ≥ 1` removes it, and nothing uses the sentence for `K < 1`. Accepted, with no findings, small corrections or format notes, and nothing left for a human to decide.

## Previous findings

The previous report on this folder reviewed a different pull request (#7280, at `cc81feb`) and had no findings. Neither of its two remarks applies to this head. Its C01 was about that pull request's own description. Its N01 was about bare names, such as `minimalStretch`, `IsQuasiregularOn` and `formalDeriv`, in text that pull request writes after deleting those declarations from `Suggested.lean`. On this head (main's text) the same names are declared in `Suggested.lean` (lines 64, 79, 126), so they are claims that hold.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.5 locality, new form (`K ≥ 1`) | `M = ∅`, `K = 1`; shear of `ℝ²`, `K = 2`; `z ↦ z²` on `ℂ`, `K = 1` | `∅`: left true (§2.1 bullet), right vacuous; shear: `q_O` at `(1,0)` is `((1+√5)/2)² ≈ 2.62 > 2`, both false; `z²`: both true | Pass | none |
| §2.5 locality, old form (any real `K`), what the change repairs | `M = ∅`, `K = 0` | left false (`1 ≤ K` is a clause of §2.1), right vacuously true; the new hypothesis excludes exactly this | Repaired | none |
| "`1 ≤ K` is automatic when `M` is non-empty" | `M = ℝ`, `f = id`, `K = 1/2` and `K = 1` | `K = 1/2`: left false by §2.1, right needs one `U` with `f\|_U` `1/2`-qr, false; `K = 1`: `‖id‖ = J = 1`, both true | Pass | none |
| New Check (`M = ∅`, `K = 0`) | as stated | neighbourhood condition quantifies over no point: true; §2.1 would need `1 ≤ 0`: false | Pass | none |
| Cover formula (rewrapped, words unchanged) | empty cover of `∅`; shear, strips `{\|x\| < k}`; `z²` on `ℂ`, one set | `1 = max(1, 0)`; `sup_k ((k² + √(k⁴+4))/2)² = ∞ = K_O`; `1 = max(1, 1)` | Pass | none |
| §2.1 (sample), the clause `1 ≤ K` the change cites | sources at their locators; identity `(M,o) → (M,−o)`, `K = −1` | HeikkilaPankka2025 (1.1), p. 1: `K ⩾ 1`; Prywes2019 §1, p. 1: `K ≥ 1`; MRV 2.20, p. 14: `K ≥ 1`; `1 ≤ (−1)(−1)` rejected only by the clause | Pass | none |
| §2.2 (sample), bullet `K_O(f\|_U) ≤ K_O(f)` citing §2.5 | `z²` on `{Re z > 0}`; shear on `{\|x\| < 1}` | `1 ≤ 1`; `((1+√5)/2)² ≈ 2.62 ≤ ∞` | Pass | none |

Of the seeded sample, only §2.1 and §2.2 fall in the passages the change affects: §2.5 cites them. The other thirteen are untouched and none depends on §2.5.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | DifferentialGeometry 12.1 | yes | yes | metrics on `Opens` through Tau Ceti's `restrictOpenTangentSpace`, for `C^n` metrics with any `n : ℕ∞ω`; this citation is unchanged |
| 2.5 | SobolevMapsBetweenManifolds §4.5 | yes | yes | restriction to open `U` and locality for open covers (`IsSobolevMap.of_locally`) |

Downstream use: locality of §2.5 for `K ≥ 1`, 5 clauses: `K`-quasiregular → §2.1; restricted metric on `U` → DifferentialGeometry 12.1; restricted orientation → `TauCeti.Manifold.Orientation.restrict`; membership from a cover → SobolevMapsBetweenManifolds §4.5; null sets over a countable subcover → `TauCeti.IsNullSet.iUnion`.

- Sources: HeikkilaPankka2025 (1.1) (lines 22–25), Prywes2019 §1 (lines 22–26) and MartioRickmanVaisala1969 2.20 (lines 409–412, printed p. 14) opened for the clause of §2.1 that the change cites. The change adds no locator.
- Library at the pin: `TauCeti.IsNullSet.iUnion` (countable index, `TauCeti/Geometry/Manifold/Measure.lean`), `TauCeti.Manifold.Orientation.restrict` (`…/Orientation/OpenSubset.lean`), `Bundle.RiemannianMetric.restrictOpenTangentSpace` (`…/Riemannian/Restriction/Basic.lean`), and `TauCeti.IsQuasiregularOn`, whose first clause is `1 ≤ K`. The pin has no manifold quasiregularity, so no `*In Tau Ceti:*` line is owed.
- Citations: no roadmap on main or at an open head cites QuasiregularMaps §2.5. Inside the README, §2.2 cites it for the restriction inequality and §4.3 for the shear Check, and the change touches neither. Nothing cites the locality sentence for `K < 1`.
- Automatic checks: every check passed, supplier gaps none. Dependency output `depcheck: 164 roadmaps, 920 edges, 0 problem(s)`. Section output `sections: 0 finding(s) against d163a5cce7e5 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged): five `sorry` warnings, nothing else.
- Record and fingerprints: no heading, layer or item is removed or retitled against the merge base, `core = true` is present, and nothing changes outside the folder except its fingerprint record. Only §2.5 changes, and it is recorded and read as strengthened. That kind stands: the change adds a hypothesis to a false statement and adds a Check, so it is not a rewording.
- Overlaps: #6810 and #7280 also change this folder. Both keep the old locality sentence and merge cleanly with this head. #7280's removal of the `Suggested.lean` definitions that the pin now has is that pull request's change and is not restated here.
- Filed text: none found.

Overlap check: read SobolevMapsBetweenManifolds, PlanarQuasiconformalMaps, TeichmullerGeometry, HarmonicMapsDictionary; nothing shared. None of them states locality of quasiregularity, and locality of the Sobolev class is SobolevMapsBetweenManifolds §4.5, which is cited.

Source independence: changed passages only; 2 passages (the locality sentence and the new Check) compared with 3 sources (HeikkilaPankka2025 §1, Prywes2019 §1, MartioRickmanVaisala1969 2.20), none shared; largest share MartioRickmanVaisala1969; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 2 and 7 state the definition under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the cohomology of closed quasiregularly elliptic manifolds, answering Gromov's question; from the README's sources and HeikkilaPankka2025 §1, pp. 1–2, read.

Scope: mainstream mathematics — Martio–Rickman–Väisälä, Ann. Acad. Sci. Fenn. Ser. A I 448 (1969), read on its title page; Prywes, Ann. of Math. 189 (2019), and Heikkilä–Pankka, Ann. of Math. 201 (2025), confirmed on the journal's article pages; Rickman, Springer Ergebnisse 26 (1993). The change adds no target or source.

## Filed text

Filed text: none found.

## Not verifiable

- The description's statement that the error report was confirmed on the jobs board (its issue 47265): the board issue was not opened. The library commit `eeb26446` it names exists, titled "restriction and locality of quasiregular maps", and is later than the pin.
- Rickman1993, cited by the unchanged route of §2.5, is settled as uncertified, and its text was not read.

## Source issues

- none

## For the human reviewers

- none
