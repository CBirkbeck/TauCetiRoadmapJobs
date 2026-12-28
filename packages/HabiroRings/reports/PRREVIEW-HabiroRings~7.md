# Review of HabiroRings (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `ff00df2`: the folder is identical to the one the previous review accepted, and this round read the pull request's title and description against this head. Nothing in them is contradicted by the folder's change, which against `main` is still the single *Needs:* paragraph of §2.7, now naming EnhancedDerivedSheaves §§E5:spectra-comparison.1 and E5:spectra-comparison.2. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous review, of `ff00df2`, had no finding, no small correction and no format note; there is nothing to account for.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Left / constructed value | Right / required value | Result / change |
|---|---|---|---|---|
| §2.7 "comparison with derived modules over an Eilenberg–Mac Lane ring is symmetric monoidal" (the statement the pull request's changed *Needs:* paragraph serves) | R=ℤ, M=N=ℤ/p | `π_*(Hℤ/p ∧_{Hℤ} Hℤ/p)`: ℤ/p in degrees 0 and 1, 0 above | `Tor₀^ℤ(ℤ/p,ℤ/p)=ℤ/p`, `Tor₁^ℤ=ker(p on ℤ/p)=ℤ/p`, `Tor_i=0` for i≥2 (resolution `ℤ →p ℤ`) | Pass; no change |

The diff since `ff00df2` changes no statement; the rows for all other statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.7 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, at this head (heading `### E5:spectra-comparison.1 Eilenberg–Mac Lane rings and the module comparison`) | yes: symmetric monoidal `Mod_{HR}(Sp) ≃ D(R)` for commutative R (HA Theorem 7.1.2.13, p. 1212) | the pull request's own line; unchanged since `ff00df2` |
| §2.7 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head (heading `### E5:spectra-comparison.2 Comparison with concrete spectra`) | yes: the comparison with concrete spectra that carries `symmetricSpectra_equiv_spectra` | the pull request's own line; unchanged since `ff00df2` |

- Folder against `ff00df2`: 0 lines changed (README, `Suggested.lean`, `metadata.toml` identical). Against the merge base `b25317f`: 1 insertion and 1 deletion, both the *Needs:* paragraph of §2.7; no heading, layer, item or Lean declaration removed, added or renamed.
- Cross-roadmap citations resolved at this head: 2 (table above), the two the pull request's line adds; EnhancedDerivedSheaves did not change since `ff00df2`.
- Automatic checks: all passed at this head.
- Dependency check: `depcheck: 167 roadmaps, 1139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` of `TauCetiRoadmap/HabiroRings/Suggested.lean` gives seven `sorry` warnings (lines 37, 51, 95, 106, 133, 144, 165) and nothing else.
- Pull request text against this head: "In the other changed READMEs only citations change" holds for this folder (one *Needs:* paragraph); "EnhancedDerivedSheaves: E5:spectra-comparison → 2" agrees with the two sections §2.7 now cites; "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" agrees with the diff against `main` (91, 15, one record file); "2421 editorial and 48 strengthened" agrees with the record file's totals (2421 and 48, sum 2469). The title describes the pull request as a whole; no sentence is about this roadmap's mathematics.
- `metadata.toml`: `topic = "math.NT"`, `core = true`, right for a number-theory roadmap.

Overlap check: read HabiroCohomologyFoundations, HabiroCohomologyFoundationsPartII, SolidAnalyticRings; nothing shared. One other open pull request changes this folder and the two heads merge cleanly; no id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; no passage changed since `ff00df2`, so none was compared; largest share Q; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap builds Wagner's relative Habiro ring and its spectral completion ([Q], 2025, Appendix B) and compares it with the Habiro ring of a number field of Garoufalidis, Scholze, Wheeler and Zagier ([G], 2024). Rests on the README summary and on [Q].

Scope: mainstream mathematics — number theory; the change adds no section, target or source to a roadmap on `main`. The central completion is Habiro, Publ. RIMS Kyoto Univ. 40 (2004), 1127–1146 (venue read on the article's first page); [Q] and [G] are arXiv preprints building on it; no cited author matches the pull request's author.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made (the head conflicts with the branch it merges into), so the kinds given in the pull request's record file under `goals/fingerprint-changes/` were not checked.
- The seeded sample lies in text that neither this pull request nor the change since `ff00df2` touches or affects; this re-review did not verify those targets again.
- The description's counts for the whole tree (thirty-nine layers divided, 86 roadmaps, the per-roadmap entries for other folders) concern other folders and were not checked here beyond the totals named above.

## Source issues

- none

## For the human reviewers

- none
