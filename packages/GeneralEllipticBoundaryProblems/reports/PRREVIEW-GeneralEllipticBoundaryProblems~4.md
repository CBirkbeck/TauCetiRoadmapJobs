# Review of GeneralEllipticBoundaryProblems (pull request #7134 at 4279a1f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 53 lines by which the folder changed since `78f175a`. All 53 come from merging `main` into the branch: the generated `STATUS.md` and `PROGRESS.md` and the line `core = true` of `metadata.toml`, each identical to the file on `main`. Against `main` the pull request still changes this folder only by deleting the Scope bullet on HalfSpaceElasticityAndHertzContact; no statement, citation, `*Needs:*` line or Lean declaration changes. Accepted, with no finding and no small correction; the two format notes on untouched text are carried over and do not block. Nothing new is left for a human to decide beyond the standing note that the Agmon–Douglis–Nirenberg papers could not be read.

## N01 — Untouched text: two sentences of `README.md` (§5.3's route and the PseudoholomorphicCurveAnalysis contract) say what Tau Ceti proves "after the pin"

Lines 703 and 1435 read "The pinned Tau Ceti does not state this …; Tau Ceti proves it after the pin". The second half dates the text and becomes wrong at the next change of pin; the first half alone would do. This pull request did not write it; it is for a separate change.

## N02 — Untouched text: docstrings of `Suggested.lean` still point at "§1.1's Checks", "§5.3's Checks" and "§6.1's Checks"

The README names the Bitsadze, disc-kernel and parameter-ellipticity statements in the items of §1.1, §5.3 and §6.1, not in their Checks. Pointing at the items would let a reader match each statement to its sentence. For a separate change.

## Previous findings

The previous review (at `78f175a`) had no finding. Its two format notes stand in untouched text and are N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.2 count, `IsLopatinskiiShapiroAt.upperRootCount_eq` (cited by the merged `STATUS.md`) | `p = X − i`, `q = (X)`; `p = X + i`, `ι` empty | `D_t = −i d/dt`: `v′ = −v`, `v = a·e^{−t}`, `D_t v(0) = i·a = c` has one solution, count `1 = 1`; `v′ = v`, only `v = 0` bounded, count `0 = 0` | true | none |
| §1.2 algebraic form, `isLopatinskiiShapiroAt_iff_linearIndependent` (named in `STATUS.md`'s frontier) | `p = X − i` with `q = X`, then `q = X − i` | `X mod (X − i) = i ≠ 0`, independent, condition holds; remainder `0`, dependent, `(D_t − i)v(0) = 0` for every bounded `v`, condition fails for `c ≠ 0` | both directions agree | none |
| `metadata.toml`: `core = true` with `topic = "math.AP"` | what the roadmap builds | elliptic boundary value problems, estimates and Fredholm theory: analysis, a core area | key right | none |
| Deleted Scope bullet (the pull request's one change here) | search of this folder at the head for the deleted roadmap's name | 0 occurrences | nothing refers to it | none |

The rows of the previous review for untouched statements stand as in the previous review, of `78f175a`.

- The diff since `78f175a`: 53 lines added in `STATUS.md` (38), `PROGRESS.md` (14) and `metadata.toml` (1), none removed; all three files are byte-identical to `main`'s. `README.md` and `Suggested.lean` are unchanged, and so are the pins.
- Library declarations opened at the pin: the pinned Tau Ceti (`f98bd9c`) has no file declaring `IsLopatinskiiShapiroAt`, `polyDerivOp`, `upperRootCount` or `isBoundedHalfLineSolution_iff`; the declarations `STATUS.md` links are later than the pin, so `Suggested.lean` restates nothing the pin proves.
- Supplier citations of changed sections: the change adds or alters no `*Needs:*` clause and no citation of another roadmap, so there is no row for the table `| section | cites | found | states what is used? | note |`.
- Seeded sample: none of the sampled targets lies in or is affected by the changed files; they were not checked again. Source locators checked against texts this round: 0.
- Dependency check: `depcheck: 55 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 2c403a8d8899`.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and no error. The two definitions whose elaborated type lacks `[InnerProductSpace ℝ E]` are unchanged from the previous head.
- Outside the folder: against `main` the pull request changes only its nine other roadmap folders and its own fingerprint-change record; the worker's fingerprint report finds no unit of this folder whose fingerprint changes. The head merges cleanly with `main`.
- Pull request's text: the row "the neighbour bullet on HalfSpaceElasticityAndHertzContact is removed" and "No Lean file changes" agree with the head for this folder; the remark that this folder fails a form check on an empty section "in the same way before this change" is right (the comment above the `#check` block, untouched).

Overlap check: read EllipticSystemsAndElasticity, EllipticProblemsOnNonsmoothDomains, PDE (their Scope sections; since `78f175a` the first two changed only by the `core` line); nothing shared. No other open pull request changes this roadmap.

Source independence: changed passages only; the diff adds no passage of the roadmap's own prose (two generated files and one metadata line), so 0 passages compared with 0 sources; largest share Agmon–Douglis–Nirenberg 1964 with the 1959 paper, 15 of about 45 locators, contents not readable; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–5 are the estimates and Fredholm theory of Agmon–Douglis–Nirenberg (1959, 1964); Layer 6 is Agmon (1962) and Agranovich–Vishik (1964), the input to analytic semigroups; §9.2 is Cattabriga (1961), used in Navier–Stokes theory (Galdi 2011). Rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Agmon–Douglis–Nirenberg, Comm. Pure Appl. Math. 12 (1959) and 17 (1964); Agmon, same journal 15 (1962); Agranovich–Vishik, Russian Math. Surveys 19 (1964); all four venues verified in Crossref's records.

## Not verifiable

- Agmon–Douglis–Nirenberg 1959 and 1964, Agmon 1962: behind the publisher's paywall; not needed for the change, which touches no passage that cites them.

Automatic checks set aside as false positives: the section comment above the block of `#check` lines in `Suggested.lean` was read as a header with no declaration under it, though the lines under it pin library declarations.

## Source issues

- none

## For the human reviewers

- **Not tested.** The two Agmon–Douglis–Nirenberg papers carry 15 of about 45 locators of `README.md` and could not be read; the change touches none of those passages, and wording and arrangement were not compared with them.
