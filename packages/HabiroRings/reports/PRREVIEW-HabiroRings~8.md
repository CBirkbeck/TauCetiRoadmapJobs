# Review of HabiroRings (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review of 58 changed lines since `5ec944d`: all 58 lie in `PROGRESS.md` and `STATUS.md`, which a merge of `main` brought in and which are byte-identical to `main`'s; the README, `Suggested.lean` and `metadata.toml` are unchanged. The pull request's own change to this folder is still the single *Needs:* paragraph of §2.7, whose two citations of EnhancedDerivedSheaves resolve at this head. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous review, of `5ec944d`, had no finding, no small correction and no format note; there is nothing to account for.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Left / constructed value | Right / required value | Result / change |
|---|---|---|---|---|
| §2.7 "comparison with derived modules over an Eilenberg–Mac Lane ring is symmetric monoidal" (the statement the pull request's changed *Needs:* paragraph serves; the diff since `5ec944d` changes no statement) | R=ℤ, M=N=ℤ/2 (p=2) | `π_*(Hℤ/2 ∧_{Hℤ} Hℤ/2)`: ℤ/2 in degrees 0 and 1, 0 above | from `0→ℤ→2→ℤ→ℤ/2`: `Tor₀=coker(2 on ℤ/2)=ℤ/2`, `Tor₁=ker(2 on ℤ/2)=ℤ/2`, `Tor_i=0`, i≥2 | Pass; no change |
| same, negative control for the lax restriction along `ℛ→Hℤ[q^{±1}]` | unit of each side | unit of `Mod_{Hℤ[q^{±1}]}` restricts to `Hℤ[q^{±1}]`, with `π₁=0` | unit ℛ of spherical modules has `π₁≠0` (as `π₁𝕊=ℤ/2≠0`) | restriction does not preserve units: lax only, as §2.7 says; no change |

The diff since `5ec944d` changes no statement; the rows for all other statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.7 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, at this head (heading `### E5:spectra-comparison.1 Eilenberg–Mac Lane rings and the module comparison`) | yes: symmetric monoidal `Mod_{HR}(Sp) ≃ D(R)` for every commutative R, under the name *moduleSpectra_equiv_derived* that the citation gives | the pull request's own line; unchanged since `5ec944d` |
| §2.7 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head (heading `### E5:spectra-comparison.2 Comparison with concrete spectra`) | yes: the comparison with concrete spectra, under the name *symmetricSpectra_equiv_spectra* | the pull request's own line; unchanged since `5ec944d` |

- Folder against `5ec944d`: 58 lines changed (40 insertions, 18 deletions), all in `PROGRESS.md` (16) and `STATUS.md` (42); both files, and `Suggested.lean`, are identical to `main`'s at this head, so the 58 lines are `main`'s text, not the pull request's. Against the merge base `47be388`: 1 insertion and 1 deletion, the *Needs:* paragraph of §2.7; no heading, layer, item or Lean declaration removed, added or renamed.
- Cross-roadmap citations resolved at this head: 2 (table above). EnhancedDerivedSheaves' README changed by one line since `5ec944d` (a Tau Ceti file path in its supplier contracts, `Slice/Basic.lean`), outside Layer E5:spectra-comparison.
- Automatic checks: all passed at this head.
- Dependency check: `depcheck: 161 roadmaps, 1112 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` of `TauCetiRoadmap/HabiroRings/Suggested.lean` gives seven `sorry` warnings (lines 37, 51, 95, 106, 133, 144, 165) and nothing else.
- Pull request text against this head: "In the other changed READMEs only citations change" holds for this folder (one *Needs:* paragraph); "EnhancedDerivedSheaves: E5:spectra-comparison → 2" agrees with the two sections §2.7 cites; "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" agrees with the diff against `main` (91, 15, one record file); "2470 sections in 86 roadmaps … 2422 editorial and 48 strengthened" agrees with the record file's totals (85 roadmap entries summing to 2422 sections, 48 section entries, 86 roadmaps named). No sentence is about this roadmap's mathematics.
- `metadata.toml`: `topic = "math.NT"`, `core = true`, right for a number-theory roadmap.

Overlap check: read HabiroCohomologyFoundations, HabiroCohomologyFoundationsPartII, SolidAnalyticRings; nothing shared. One other open pull request changes this folder and the two heads merge cleanly; no id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids.

Source independence: changed passages only; the lines changed since `5ec944d` are generated progress and status text identical to `main`'s and cite no source, so no passage was compared; largest share Q; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap builds Wagner's relative Habiro ring and its spectral completion ([Q], 2025, Appendix B) and compares it with the Habiro ring of a number field of Garoufalidis, Scholze, Wheeler and Zagier ([G], 2024). Rests on the README summary and on [Q].

Scope: mainstream mathematics — number theory; the change adds no section, target or source to a roadmap on `main`. The central completion is Habiro, Publ. RIMS Kyoto Univ. 40 (2004), 1127–1146 (venue read on the article's first page); [Q] and [G] are arXiv preprints building on it; no cited author matches the pull request's author.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kind the pull request's record file under `goals/fingerprint-changes/` gives this roadmap's one changed section was not checked.
- The seeded sample lies in text that neither this pull request nor the change since `5ec944d` touches or affects; this re-review did not verify those targets again.
- The description's entries for other folders were not checked here beyond the totals named above.

## Source issues

- none

## For the human reviewers

- none
