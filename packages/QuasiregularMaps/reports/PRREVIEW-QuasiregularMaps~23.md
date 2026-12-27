# Review of QuasiregularMaps (pull request #9427 at cdd9526)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `d163a5c`. I recomputed the corrected locality statement of §2.5 and its new Check against the definition of §2.1, opened the two supplier sections and the library declarations §2.5 cites, read every passage that cites §2.5, and reran the dependency check, the section check and the elaboration of the unchanged `Suggested.lean`. The correction is right: the old equivalence failed exactly for `M = ∅` and `K < 1`, and the hypothesis `K ≥ 1` removes that case and no other. Accepted, with no findings, small corrections or format notes, and nothing left for a human to decide.

## Previous findings

The previous report read this same head and raised no finding, small correction or format note, so there is nothing to check as repaired.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.5 locality, new form (`K ≥ 1`) | `M = ∅`, `K = 1`; shear `(x, y + x³/3)` of `ℝ²`, `K = 2`; `z ↦ z²` on `ℂ`, `K = 1` | `∅`: left true (§2.1, maps out of `∅` are `1`-qr), right vacuous; shear: `q_O = ((1+√5)/2)² ≈ 2.62 > 2` near `x = 1`, both false; `z²`: `q_O = 1` off `0`, both true | Pass | none |
| §2.5 locality, old form (every real `K`) | `M = ∅`, `K = 0` and `K = 1/2` | left false (`1 ≤ K` is a clause of §2.1); right vacuously true; so the old iff failed, and only with `M = ∅`, `K < 1` | Repaired by the change | none |
| "`1 ≤ K` is automatic when `M` is non-empty" | `M = ℝ`, `f = id`, `K = 1/2`, `K = 1` | `K = 1/2`: left false; right needs a non-empty `U` with `id\|_U` `1/2`-qr, false by §2.1; `K = 1`: `‖D id‖ = J = 1`, both true | Pass | none |
| New Check (`M = ∅`, `K = 0`) | as stated | neighbourhood condition quantifies over no point: true; `0`-quasiregular needs `1 ≤ 0`: false for every map | Pass | none |
| Cover formula (rewrapped, words unchanged) | empty cover of `∅`; shear with strips `{\|x\| < k}`; `z²` with the one-set cover | `1 = max(1, 0)`; `sup_k ((k² + √(k⁴+4))/2)² = ∞ = K_O(f)`; `1 = max(1, 1)` | Pass | none |
| §2.1 (sample), the clause `1 ≤ K` that the change cites | the three sources at their locators; identity `(M, o) → (M, −o)`, `K = −1` | all three sources require `K ≥ 1`; `‖D id‖ⁿ = 1 ≤ (−1)(−1) = 1` holds, so only the clause rejects it | Pass | none |
| §2.2 (sample), bullet `K_O(f\|_U) ≤ K_O(f)` citing §2.5 | `z²` on `{Re z > 0}`; shear on `{\|x\| < 1}` | `1 ≤ 1`; `((1+√5)/2)² ≈ 2.62 ≤ ∞` | Pass | none |

Of the seeded sample, only §2.1 and §2.2 lie in passages the change affects (§2.5 rests on both, and §2.2 cites §2.5). The other thirteen sampled targets are untouched, and none depends on the locality sentence.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | DifferentialGeometry 12.1 | yes | yes | item 12.1 Metrics gives the metric of an `Opens` through Tau Ceti's `restrictOpenTangentSpace`; the citation is unchanged by this pull request |
| 2.5 | SobolevMapsBetweenManifolds §4.5 | yes | yes | restriction to an open `U` and locality over an open cover (`IsSobolevMap.of_locally`), with gluing of the weak differentials |

Downstream use: locality of §2.5 for `K ≥ 1`, 5 clauses: `K`-quasiregular → §2.1; restricted metric on `U` → DifferentialGeometry 12.1; restricted orientation → `TauCeti.Manifold.Orientation.restrict`; class membership from a cover → SobolevMapsBetweenManifolds §4.5; null sets over a countable subcover → `TauCeti.IsNullSet.iUnion`.

- Sources, 3 locators opened: HeikkilaPankka2025 (1.1), p. 1 (lines 22–25: `K ⩾ 1`, `n ≥ 2`); Prywes2019 §1, p. 1 (lines 23–26: `K ≥ 1`); MartioRickmanVaisala1969 2.20, printed p. 14 (lines 409–412: `K ≥ 1`, least constant is the outer dilatation). The change adds no locator.
- Library at the pin, 4 declarations opened: `TauCeti.IsNullSet.iUnion` (`TauCeti/Geometry/Manifold/Measure.lean`), `TauCeti.Manifold.Orientation.restrict` (`TauCeti/Geometry/Manifold/Orientation/OpenSubset.lean`), `restrictOpenTangentSpace` (used in `TauCeti/Geometry/Manifold/Riemannian/Cone.lean`), `TauCeti.IsQuasiregularOn` (`TauCeti/Analysis/Quasiregular/Euclidean.lean`, Euclidean domains only). The pin has no locality theorem for manifold quasiregularity, so §2.5 owes no `*In Tau Ceti:*` line.
- Citations of §2.5: none from another roadmap on main; inside the README, §2.2 (restriction inequality), §4.3 (the shear Check) and the Layer-level note on DifferentialGeometry 12.1. None uses the locality sentence, and none for `K < 1`.
- Dependency check: `depcheck: 165 roadmaps, 943 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d163a5cce7e5 (CYCLE, UNRESOLVED and HELD block)`. Every other automatic check passed; supplier gaps: none.
- Elaboration of `Suggested.lean` (unchanged by the pull request): five `sorry` warnings, nothing else. No declaration there states §2.5, as the description says.
- Record and fingerprints: no layer, heading or item removed or retitled against the merge base; `core = true` present; outside the folder only the pull request's own fingerprint record. One unit changes, §2.5, recorded and read as `strengthened`; the kind stands, since a hypothesis was added to a statement that was false and a Check was added, which is no rewording.
- Overlaps: two other open pull requests change this folder and both merge cleanly with this head; neither touches the locality sentence of §2.5.
- Filed text: none found.

Overlap check: read SobolevMapsBetweenManifolds, PlanarQuasiconformalMaps, TeichmullerGeometry, HarmonicMapsDictionary; nothing shared. Locality of the Sobolev class is SobolevMapsBetweenManifolds §4.5, which §2.5 cites; none of them states locality of quasiregularity.

Source independence: changed passages only; 2 passages (the locality sentence, the new Check) compared with 3 sources (HeikkilaPankka2025 §1, Prywes2019 §1, MartioRickmanVaisala1969 2.20), none shared; largest share MartioRickmanVaisala1969; contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 2 and 7 state the definition under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the cohomology of closed quasiregularly elliptic manifolds, answering Gromov's question; from the README's sources and HeikkilaPankka2025 §1, pp. 1–2, read.

Scope: mainstream mathematics — Martio–Rickman–Väisälä, Ann. Acad. Sci. Fenn. Ser. A I 448 (1969), read on its title page; Prywes, Ann. of Math. 189 (2019), and Heikkilä–Pankka, Ann. of Math. 201 (2025), confirmed on the journal's article pages; Rickman, Springer Ergebnisse 26 (1993). The change adds no target or source.

## Filed text

Filed text: none found.

## Not verifiable

- The description's two statements about the origin of the correction (the library commit it names and the board issue that confirmed the report): neither was opened. No statement of the roadmap rests on them.
- Rickman1993, Ch. I, cited by the unchanged route of §2.5, is recorded as uncertified; its text was not read.

## Source issues

- none

## For the human reviewers

- none
