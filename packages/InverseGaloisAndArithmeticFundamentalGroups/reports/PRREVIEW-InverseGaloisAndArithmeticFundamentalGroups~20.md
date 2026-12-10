# Review of InverseGaloisAndArithmeticFundamentalGroups (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 37 lines changed since `a1addea`. All 37 lie in the two generated progress files of the folder (`PROGRESS.md`, `STATUS.md`), which arrived by merging main and are identical to main's; `README.md`, `Suggested.lean` and `metadata.toml` are unchanged, so no statement, locator or supplier citation of the roadmap changed. The previous review had no findings and no open corrections. No findings, no small corrections, no format notes, and nothing for a human to decide.

## Previous findings

The previous review (of `a1addea`) had no findings (R), no small corrections and no format notes; there is nothing to account for.

## Verified sound

| Statement | Instances tried | First side computed | Second side computed | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §IG.2.8 root-avoidance form of Hilbertianity (cited by the new progress entry and status text) | `Y − T`; `(Y² − T)(Y² − T − 1)` over `ℚ`; `Y² − T` over `ℂ`; `K = 𝔽_q` | README: finite families with no root in `L(T)`, positive degree, separable; the reducible quartic qualifies, root-free at `t = 2, 5, 6, …` | Pinned `TauCeti.isHilbertian_iff_forall_exists_notMem_forall_eval_ne_zero`: irreducible, separable, degree ≥ 2; excludes `Y − T` (root `y = t` always); fails for `ℂ` and for finite `K` (`A = K`) | README form is the wider one, as the status text says; both false for `ℂ`, `𝔽_q`; no contradiction | None |
| §IG.2.4 "Rational function fields are Hilbertian" (cited by the status frontier) | `K = 𝔽_q`, `K = ℂ` | Status: `K(T)` Hilbertian for every field `K` | README line 1757: every field `K`, no hypothesis on characteristic or on `K` | Same generality | None |

The rows of the previous reviews for all other statements stand as in the previous review, of `a1addea`; the diff changes no statement.

- Changed files: `PROGRESS.md` (+7) and `STATUS.md` (+15, −15), both byte-identical to main's at `cf0d268`; against the merge base `428e90c` the folder still changes `README.md` only (113 insertions, 6 deletions; 2 headings added, none removed; the same 7 layer ids and titles; no Lean declaration added, removed or restated).
- Source locators checked against the text: 0. None of the 15 sampled targets lies in a changed passage, and the README flags no locator as unverified; the changed text carries no source locator.
- Library declarations opened at the pin: 1, `TauCeti.isHilbertian_iff_forall_exists_notMem_forall_eval_ne_zero` (`TauCeti/FieldTheory/Hilbertian/RootFree.lean`), the declaration the new progress entry links; its hypotheses are `Irreducible p ∧ p.Separable ∧ 2 ≤ p.natDegree`, as the entry says.
- Cross-roadmap citations resolved: 0 new. No changed section cites another roadmap, so there is no table of supplier citations; the citations of §IG.1.5 and §IG.5.9 from MappingClassGroupsAndCanonicalRepresentations and AlgebraicTopologyPartII at this head still resolve to headings this README has.
- Overlap check: read EtaleCohomologyFoundations, ArithmeticStatisticsPartVIII, InductionRestrictionPartII; nothing shared. No id this README cites is dropped or defined only by an open revision, this pull request drops no id of this roadmap, and the open heads that conflict with this pull request do so in other folders only.
- Dependency check: `depcheck: 33 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes no file outside the roadmap folders it owns (the three-dot diff against main, with those folders excluded, is empty).
- Elaboration: `lake env lean` on `Suggested.lean` gave 0 errors and 18 `sorry` warnings; no `set_option`; the file is unchanged since `a1addea`, so the 36 signatures stand.
- Pull request text: the title, the "New sections" row (§IG.1.5, §IG.5.9) and the sentence that the guide to the build and the introductions of Layers IG.1 and IG.5 name the new units agree with this head; the change since `a1addea` alters nothing they describe.

Source independence: changed passages only; 2 passages (the new progress entry and the rewritten status prose) compared with 0 sources, since they cite none and are generated from the library, none shared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers IG.3–IG.5 state Wood's lifting invariant and the Hurwitz-space results of Ellenberg–Venkatesh–Westerland (2016) and Liu–Wood–Zureick-Brown used for Cohen–Lenstra heuristics over function fields; §IG.1.5 is the tame specialization input that MappingClassGroupsAndCanonicalRepresentations takes for the Klevdal–Patrikis integrality route. Rests on the README's summary and that consumer's contract.

## Not verifiable

- none: the changed text carries no source locator.

Automatic checks set aside as false positives: a hand run of the checks, which is not told which other roadmap folders belong to this pull request, reported 42 files of those folders as changes outside the roadmap folder; they are the pull request's own folders, each with its own review, and the diff with them excluded is empty.

## Source issues

- none

## For the human reviewers

- none
