# Review of WaveEquationsOnLorentzianManifolds (pull request #10414 at e88039d)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 13 changed lines since `48c660c`. The two bullets of §1.1 the change rewrites were recomputed in rank 0 and rank 1 on Minkowski space and are now true, and their citations of LorentzianGeometry §§1.3 and 4.2 were read on main. One finding: the README's opening still states, for every normally hyperbolic operator, the equivalence that §1.1 now restricts to bundles of nonzero rank, so the two contradict each other. No small corrections and no format notes; one question on the fingerprint record is left to the human reviewers.

## R01 (P2) — The Summary still says that the characteristic hypersurfaces of every normally hyperbolic operator are the null hypersurfaces, which §1.1 now denies in rank 0

A reader of the opening takes away the statement the change was made to correct. The Summary (line 6) reads: "Every normally hyperbolic operator is a connection d'Alembertian plus a potential, and its characteristic hypersurfaces are the null hypersurfaces." The Conventions allow `E` of rank `0`, and §1.1 at this head says that there every symbol is invertible: on `ℝ^{1,1}` with the zero bundle, `{t = x}` is a null hypersurface (`g⁻¹(du, du) = −1 + 1 = 0` for `u = t − x`) and `σ(P)(du)` is the map `0 → 0`, which is invertible, so `{t = x}` is not characteristic. The Summary's statement is then false, with the same witness the description gives for §1.1.

The smallest change is the hypothesis in that sentence, for example "and, on a bundle of nonzero rank, its characteristic hypersurfaces are the null hypersurfaces". The opening is part of every section's fingerprint, so the pull request's record then needs an entry for the whole roadmap as well; `python3 .github/scripts/check_fingerprint_changes.py --base main` prints it.

## Previous findings

The previous report (of another pull request, at `1c0c435`) had no finding. Its two small corrections and two format notes were on text this change does not touch (the locators of §§3.3, 6.3 and 12.1, Layer 10's Dependencies, the source's `n`); the passages stand as they were and were not checked against the sources again.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 characteristic covectors: nonzero rank, `σ(P)(ξ)` invertible iff `g⁻¹(ξ, ξ) ≠ 0` | `ℝ^{1,1}`, rank 1; `ξ = dt`, `dx`, `dt − dx` | `g⁻¹ = −1, 1, 0`; `σ = 1, −1, 0` times `Id`; invertible, invertible, not | true | none |
| §1.1 parenthesis: rank 0, every symbol invertible | zero bundle, `ξ = dt − dx`, `ξ = 0` | `σ` is `0 → 0`, bijective, while `g⁻¹(ξ, ξ) = 0`; the old "exactly when" fails here | true; hypothesis needed | none |
| §1.1 characteristic iff `g⁻¹(du, du) = 0` iff null hypersurface, nonzero rank | `u = t − |x|`, `u = t`, `u = x` on `ℝ^{1,n}`, rank 1 | `g⁻¹(du, du) = 0, −1, 1`; `σ(du) = 0, 1, −1`; characteristic, not, not; LorentzianGeometry §4.2 gives null iff `g⁻¹(du, du) = 0` with `du ≠ 0` | true | none |
| §1.1 optical level sets characteristic, nonzero rank | `u = t − |x|` on `{x ≠ 0}`; rank 0 | `du ≠ 0`, eikonal value `0`, `σ(du) = 0·Id` not invertible in rank 1; invertible in rank 0, so the hypothesis is needed | true | none |
| §1.1 spacelike hypersurfaces nowhere characteristic, any rank | `{t = 0}`, ranks 0 and 1 | `g⁻¹(dt, dt) = −1`, `σ = Id`, invertible in both | true | none |
| Summary: characteristic hypersurfaces of every normally hyperbolic operator are the null ones | zero bundle on `ℝ^{1,1}`, `S = {t = x}` | `S` null (`g⁻¹(du, du) = 0`), `σ(du)` is `0 → 0`, invertible; `S` not characteristic | false in rank 0 | R01 |
| §1.1 Checks (untouched, cite the changed bullets) | `□` on functions, rank 1 | `τ² − |ξ|² = 0` iff `τ = ±|ξ|`; light cone `0`, `{t = 0}` gives `−1` | agree with the new text | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LorentzianGeometry §1.3 | yes (main) | yes | hyperplane trichotomy: `ker ξ` spacelike iff `b⁻¹(ξ, ξ) < 0`, null iff `= 0`, for `ξ ≠ 0` |
| 1.1 | LorentzianGeometry §§4.2–4.3 | yes (main) | yes | §4.2: null hypersurface iff `g⁻¹(du, du) = 0` where `S = {u = c}`, `du ≠ 0`; optical function has `du ≠ 0`; §4.3: `∇_L L = 0` for `L = −grad u` |
| 1.1 | SemiRiemannianFoundations §3.2 | yes (section check) | not reread | used by the untouched bicharacteristics bullet only |
| 1.1 | PseudodifferentialOperators P1.0 | yes (section check) | not reread | used by the untouched local-form bullet only |

- Record: against the merge base 7 insertions and 6 deletions, all in two bullets of §1.1; all 12 layers, every heading and every Lean declaration stand; nothing changes outside the folder but the pull request's own fingerprint record.
- Fingerprint record: one unit, §1.1, recorded `editorial`. Read at the merge base and at the head: the two equivalences and the optical statement gain the hypothesis of nonzero rank (each new statement follows from the old one), the spacelike statement is unchanged, and the one sentence with no earlier counterpart is that a map `0 → 0` is invertible. Nothing more is asked, so the kind was left to stand; see the question for the human reviewers.
- Seeded sample: none of its 15 targets lies in the changed or affected passages; no source locator is added or changed, so none was opened.
- Library declarations: the pinned Tau Ceti has no `NormallyHyperbolic` module under `TauCeti/Geometry/Manifold/DifferentialOperator`, so the item is not one the pin proves; `Suggested.lean` states none of the changed bullets.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 158 roadmaps, 1092 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 48c660cd03f8`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/Suggested.lean` exits 0 with 20 `sorry` warnings and no error; no declaration changed, so the signature comparison and the padding probe were not rerun.
- Pull-request text: the title and description name §1.1, the hypothesis added and the rank-0 witness; no sentence is contradicted by the head. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read LorentzianGeometry, EinsteinEvolutionAndBlackHolesDictionary, CompressibleEulerEquationsPartII; nothing shared with the changed passages. The equivalence of characteristic and null hypersurfaces is owned here (LorentzianGeometry §4.2 owns the null hypersurfaces it is stated against); the other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only. 2 passages (the two rewritten bullets of §1.1) compared with 0 sources: they add no locator and their new words are a rank hypothesis; largest share Bär–Ginoux–Pfäffle; no layer added, removed or reordered, so the contents were not compared.

Research link: the README builds the theory of normally hyperbolic operators of Bär, Ginoux and Pfäffle (2007) and Friedlander (1975), from Riesz distributions to Green operators, used for quantum fields on curved spacetimes (Dimock 1982; Sanders, Dappiaggi and Hack 2014). Rests on the README's opening and References.

Scope: mainstream mathematics — the change is a correction of §1.1 and adds no section, target or source; the headline targets are those of Bär, Ginoux and Pfäffle (European Mathematical Society, 2007) and Friedlander (Cambridge University Press, 1975), venues as the README's References give them, not reopened for this change.

## Filed text

Filed text: none found.

## Not verifiable

- The description's "as in Tau Ceti's proof": the pinned Tau Ceti has no declaration on normally hyperbolic operators, so the hypothesis of the library's theorem could not be read at the pin.

## Source issues

- none

## For the human reviewers

- **Fingerprint kind.** The record calls the change to §1.1 `editorial` although two statements gain a hypothesis (nonzero rank); each new statement follows from the old, false-in-rank-0 one, so I let it stand. `goals/fingerprint-changes/WaveEquationsOnLorentzianManifolds-8c11b138.toml`.
