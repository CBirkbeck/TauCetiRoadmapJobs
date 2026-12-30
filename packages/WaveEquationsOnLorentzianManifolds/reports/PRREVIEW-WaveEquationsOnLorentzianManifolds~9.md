# Review of WaveEquationsOnLorentzianManifolds (pull request #10414 at 3b1012d)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review at an unchanged head, whose object is the pull request's title and description. The folder has not changed since the previous review, and the description now states the change to the Summary and the record's entry for the whole roadmap, so the previous small correction is repaired; no sentence of the title or description is contradicted by the head. No finding, no small correction, no format note; the question on the fingerprint kind of §1.1 stays with the human reviewers.

## Previous findings

- C01 (the previous report had no finding; this was its one small correction) — repaired: the description now says "The Summary's sentence on characteristic hypersurfaces gains the same hypothesis", and that the record has an editorial entry for the whole roadmap.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1, characteristic covectors, as the description cites it: in nonzero rank `σ(P)(ξ)` is invertible exactly when `g⁻¹(ξ, ξ) ≠ 0` | `ℝ^{1,1}`, rank 1, `ξ = dt − dx`, `dt`, `dx`; rank 0, `ξ = dt − dx` | `g⁻¹(ξ, ξ) = 0, −1, 1`; `σ` is `0`, `±1`, `∓1` times `Id`: singular, invertible, invertible. Rank 0: `σ` is `0 → 0`, invertible while `g⁻¹ = 0` | true with the hypothesis; false without it, as the description says | none |
| Description: in rank 0 "no hypersurface is characteristic" | rank 0, `S = {t − x = c}` and `S = {t = c}` | `σ(du)` is `0 → 0`, invertible at every point of both; the definition asks for non-invertibility at every point | true; agrees with §1.1's "In any rank, spacelike hypersurfaces are nowhere characteristic" | none |
| Description: "The Summary's sentence … gains the same hypothesis" | the diff against the merge base | Summary reads "on a bundle of nonzero rank its characteristic hypersurfaces are the null hypersurfaces"; §1.1 carries "If `E` has nonzero rank" twice | true | none |

The rows for the other statements stand as in the previous review, of `3b1012d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LorentzianGeometry §1.3 | yes (main) | yes, as in the previous review | heading "1.3 Causal type of subspaces" present |
| 1.1 | LorentzianGeometry §§4.2–4.3 | yes (main) | yes | §4.2 reread: null hypersurface as `{u = c}`, `du ≠ 0`, `g⁻¹(du, du) = 0`; optical functions with the eikonal equation |
| 1.1 | SemiRiemannianFoundations §3.2 | yes (main) | not reread | heading present; used by a bullet the pull request does not change |
| 1.1 | PseudodifferentialOperators P1.0 | yes (main) | not reread | heading present; used by a bullet the pull request does not change |

- Change read: 0 lines in the folder since the previous review; nothing outside the folder but the pull request's own fingerprint record. Against the merge base the pull request changes one sentence of the Summary and two bullets of §1.1 (12 insertions, 11 deletions); no heading, layer or Lean declaration is removed, added or restated.
- Title and description against the head: title names §1.1 and the nonzero rank (true); four sentences of the description checked, none contradicted; nothing a reader must know is left unstated (a revision of a roadmap on main, no section or declaration removed, no supplier added or dropped).
- Fingerprint record: 61 transitions, all recorded and read as `editorial`, none unclassified, no problem with the record file. 60 come from the opening alone; §1.1 gains a hypothesis in two statements, which the repository's rule on changing a section does not list under `strengthened` (see the human reviewers' bullet).
- Seeded sample: none of its 15 targets lies in a changed passage (there is none), and the description adds no locator; no source was opened.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 162 roadmaps, 1126 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/Suggested.lean` exits 0 with 20 `sorry` warnings and no error; no declaration changed, so the signature comparison and the padding probe were not rerun.
- `metadata.toml`: `topic = "math.AP"`, `core = true`.
- Filed text: none found.

Overlap check: read LorentzianGeometry, EinsteinEvolutionAndBlackHolesDictionary, CompressibleEulerEquationsPartII; nothing shared with the changed passages. The equivalence of characteristic and null hypersurfaces is owned here (LorentzianGeometry §4.2 owns the null hypersurfaces it is stated against); the other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only. 0 passages changed since the previous review; the pull request's own passages (the Summary sentence, two bullets of §1.1) add no locator and their new words are a rank hypothesis, compared with 0 sources; largest share Bär–Ginoux–Pfäffle; no layer added, removed or reordered, so the contents were not compared.

Research link: the README builds the theory of normally hyperbolic operators of Bär, Ginoux and Pfäffle (2007) and Friedlander (1975), from Riesz distributions to Green operators, used for quantum fields on curved spacetimes (Dimock 1982; Sanders, Dappiaggi and Hack 2014). Rests on the README's opening and References.

Scope: mainstream mathematics — the change is a correction of §1.1 and adds no section, target or source; the headline targets are those of Bär, Ginoux and Pfäffle (European Mathematical Society, 2007) and Friedlander (Cambridge University Press, 1975), venues as the README's References give them, not reopened for this change.

## Filed text

Filed text: none found.

## Not verifiable

- The description's "as in Tau Ceti's proof", with its link to a Tau Ceti pull request: the pinned Tau Ceti has no declaration on normally hyperbolic operators or their characteristic covectors, so the hypothesis of the library's theorem could not be read at the pin.

## Source issues

- none

## For the human reviewers

- **Fingerprint kind.** The record calls the change to §1.1 `editorial` although two statements gain a hypothesis (nonzero rank); each new statement follows from the old, false-in-rank-0 one, so I let it stand. `goals/fingerprint-changes/WaveEquationsOnLorentzianManifolds-8c11b138.toml`.
