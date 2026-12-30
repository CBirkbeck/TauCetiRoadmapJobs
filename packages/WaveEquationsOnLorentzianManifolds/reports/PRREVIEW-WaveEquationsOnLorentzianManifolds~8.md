# Review of WaveEquationsOnLorentzianManifolds (pull request #10414 at 3b1012d)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 10 lines changed since `e88039d`, all in one sentence of the README's opening. That sentence now carries the hypothesis of nonzero rank, so it agrees with §1.1 and the previous finding is repaired; no new problem came with the repair. One small correction, on the pull request's description, which does not block; the question on the fingerprint kind of §1.1 stays with the human reviewers.

## C01 — The description speaks of §1.1 only, while the pull request also changes the roadmap's opening

A reader of the description expects a change to one section, and then finds a fingerprint record with an entry for the whole roadmap (60 sections) that the text does not account for. The description says "In §1.1 the statements on characteristic covectors and hypersurfaces are false for bundles of rank 0" and "This adds the hypothesis that the rank is nonzero"; at this head the same hypothesis is also added to the Summary's sentence on characteristic hypersurfaces (README line 6–7).

One more sentence in the description would do, for example: "The Summary's sentence on characteristic hypersurfaces gains the same hypothesis; since the opening is part of every section's fingerprint, the record has an editorial entry for the whole roadmap."

## Previous findings

- R01 — repaired: "Every normally hyperbolic operator is a connection d'Alembertian plus a potential, and on a bundle of nonzero rank its characteristic hypersurfaces are the null hypersurfaces." The record gained the entry for the whole roadmap, read as `editorial`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary: on a bundle of nonzero rank the characteristic hypersurfaces are the null hypersurfaces | `ℝ^{1,1}`, rank 1, `u = t − x`, `u = t`, `u = x`; rank 0, `u = t − x` | `g⁻¹(du, du) = 0, −1, 1`; `σ(du) = 0, 1, −1` times `Id`: characteristic and null, neither, neither. Rank 0: `σ` is `0 → 0`, invertible; excluded by the hypothesis | true; agrees with §1.1 | none |
| Summary against §1.1 (lines 129–138) | the same sentence read against both bullets | both carry "nonzero rank"; §1.1 keeps "In any rank, spacelike hypersurfaces are nowhere characteristic", which the Summary does not contradict (`{t = 0}`: `g⁻¹ = −1`, invertible in ranks 0 and 1) | consistent | none |
| Summary: every normally hyperbolic operator is a connection d'Alembertian plus a potential (same sentence, untouched clause) | rank 0 | the zero operator on the zero bundle is `□^∇ + B` with both zero; no rank hypothesis needed | true | none |

The rows for the other statements stand as in the previous review, of `e88039d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LorentzianGeometry §1.3 | yes (main) | yes | `b⁻¹(ξ, ξ)` trichotomy for `ξ ≠ 0`; heading "1.3 Causal type of subspaces" |
| 1.1 | LorentzianGeometry §§4.2–4.3 | yes (main) | yes | §4.2 null hypersurfaces and optical functions (`du ≠ 0`, eikonal); §4.3 `∇_L L = 0` |
| 1.1 | SemiRiemannianFoundations §3.2 | yes (main) | not reread | heading present; used by the untouched bicharacteristics bullet only |
| 1.1 | PseudodifferentialOperators P1.0 | yes (main) | not reread | heading present; used by the untouched local-form bullet only |

- Change read: 5 insertions and 5 deletions, one sentence of the Summary (the following lines are only rewrapped, word for word); no section, target, source, heading or Lean declaration added or removed; nothing changes outside the folder but the pull request's own fingerprint record.
- Record against the merge base: 12 layers, every heading and every Lean declaration stand; the pull request's own text is the Summary sentence and two bullets of §1.1.
- Fingerprint record: 61 transitions, all recorded and read as `editorial`, none unclassified. The 60 that come from the opening alone change no section's own text; §1.1 is as the previous review read it (see the human reviewers' bullet).
- Seeded sample: none of its 15 targets lies in the changed sentence; the sentence adds no locator, so no source was opened.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 162 roadmaps, 1132 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 48c660cd03f8`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/Suggested.lean` gives 20 `sorry` warnings and no error; no declaration changed, so the signature comparison and the padding probe were not rerun.
- Pull-request text: no sentence of the title or description is contradicted by the head; one change is left unstated (C01). `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read LorentzianGeometry, EinsteinEvolutionAndBlackHolesDictionary, CompressibleEulerEquationsPartII; nothing shared with the changed passage. The equivalence of characteristic and null hypersurfaces is owned here (LorentzianGeometry §4.2 owns the null hypersurfaces it is stated against); the other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only. 1 passage (the Summary sentence) compared with 0 sources: it adds no locator and its new words are a rank hypothesis; largest share Bär–Ginoux–Pfäffle; no layer added, removed or reordered, so the contents were not compared.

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
