# Review of BastianiCalculus (pull request #8212 at dfb3233)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the false parenthesis on `Ring.inverse` in §2.4) is repaired, and so are its two small corrections and its format note; the repairs introduce no new problem. This was an incremental re-review of the 52 lines changed since `79f9168`; there are no small corrections and no format notes. One fact is left for the human reviewers: most locators point into an unpublished book manuscript.

## Previous findings

- R01 — repaired: "`Ring.inverse` on a complete normed algebra is `LC.ContDiffAt` at every unit, by Mathlib's `contDiffAt_ringInverse` (it need not be continuous at a non-unit: on `ℝ` it is not continuous at `0`)". True: `Ring.inverse (1/n) = n`.
- C01 — repaired: the Summary now reads "with parameters in a locally convex set with dense interior", the hypothesis of §6.1 and of `LC.exists_contDiffOn_localInverse_param`.
- C02 — repaired: §6.2 assumes only that the coordinates are continuous and says so; `rightShift_ode_no_solution` no longer carries the continuity of the shift. The statement holds without it (row below).
- N01 — repaired: §2.2 says "the counterpart of Mathlib's `contDiffWithinAt_infty`" and "the counterpart of `contDiffOn_infty`"; the Lean theorem is renamed `contDiffOn_infty`; the source files named for the port are the right ones.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.4 `Ring.inverse` parenthesis | `ℝ` at `0`; `C([0,1], ℝ)` at `t − 1/2` | `Ring.inverse (1/n) = n`, unbounded; constant `0` on the ball of radius `1/2` | "need not be continuous" is exact | none |
| §6.2 `rightShift_ode_no_solution` without continuity of `S` | coordinates of a solution `γ` on `(−ε, ε)` | `γ₀' = 0`, `γ₀(0) = 1`; `γₙ₊₁' = γₙ`, `γₙ₊₁(0) = 0`; so `γₙ(ε/2) = (ε/2)ⁿ/n! ≠ 0` for all `n` | infinite support, no solution; only `heval` used | none |
| §2.2 `contDiffOn_infty` (renamed) | `s = ∅`; `f = abs` on `ℝ` | both sides true; both sides false (already `n = 1` fails) | statement unchanged by the rename | none |
| Summary, third headline | against §6.1 and the Lean signature | parameter set `U`: locally convex, dense interior, in all three | agree | none |

The rows for the untouched statements stand as in the previous review, of `79f9168`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | LocallyConvexDuality §3.2 | yes, on main | yes: the locally convex direct sum topology, with continuous coordinate projections | cited in prose as an instance; the `*Needs:*` line of 6.2 names no other roadmap |

Dependency check: `depcheck: 179 roadmaps, 1067 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.

Overlap check: read LocallyConvexDuality, HolderMapsBetweenManifolds, SobolevPolynomialApproximation (the results-and-headings list is empty); Banach disks and direct sums are LocallyConvexDuality's and are cited; nothing else shared. The change adds no object.

Source independence: changed passages only: 4 passages compared with 1 source (GN26, at Example 2.4.2 and 2.3.34), none shared; largest share GN26, 79 of 94 bracketed citations; no layer added, removed or reordered, so the contents were not compared again.

Research link: the manuscript GN26 and Bertram–Glöckner–Neeb (2004) build infinite-dimensional Lie theory on this calculus, which goes back to Bastiani (1964); the parameter-dependent inverse function theorems are from GN26 §2.3. Rests on GN26 and the README's opening.

Scope: mainstream mathematics — Bastiani, J. Anal. Math. 13 (1964), 1–114; Bertram–Glöckner–Neeb, Expo. Math. 22 (2004), 213–282, both verified in their Crossref records. GN26 is an arXiv book manuscript, counted together with these.

- Source locators checked against the text: none new; the change alters no locator.
- Library declarations opened at the pin: 20 named in §2.2 and the supplier lists, among them `contDiffWithinAt_infty`, `contDiffOn_infty`, `contDiffWithinAt_nat` (`Mathlib/Analysis/Calculus/ContDiff/Defs.lean`), `hasFTaylorSeriesUpToOn_succ_iff_left`, `hasFTaylorSeriesUpToOn_top_iff` (`Mathlib/Analysis/Calculus/ContDiff/FTaylorSeries.lean`), `contDiffWithinAt_singleton` (`Mathlib/Analysis/Calculus/ContDiff/Basic.lean`); `contDiffWithinAt_top` and `contDiffOn_top` do not exist there, as the previous review said.
- Cross-roadmap citations resolved: 1 (LocallyConvexDuality §3.2), on main.
- Elaboration: `Suggested.lean` elaborates with 77 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on the two changed theorems: neither closes.
- `metadata.toml`: `topic = "math.FA"`, `core = true`. No change outside the folder. No fingerprint changes (the roadmap is new).
- The pull request's title and description agree with the head; the change touches nothing they describe.
- Filed text: none found.

## Filed text

Filed text: none found.

## Not verifiable

- [Ham82, I.5.5], [BGN04], [KM97], [Bas64], [Hn23]: not opened, as in the previous review; the change touches none of their citations.

Automatic checks set aside as false positives: the check that every backticked name the README presents as the roadmap's own is declared in the Lean file listed pinned Mathlib declarations that the README names as the originals to port (among them `contDiffWithinAt_infty`, `contDiffWithinAt_singleton`, `hasFTaylorSeriesUpToOn_succ_iff_left`, `IsOpen.contDiffOn_iff`, `contDiffAt_ringInverse`, `contDiffGroupoid_prod`); I found each of the listed names in Mathlib at the pin.

## Source issues

- none

## For the human reviewers

- 79 of the README's 94 bracketed citations are to GN26, an unpublished book manuscript (arXiv:2602.12362). Its central notions are in refereed sources (Bas64, BGN04), but most numbered locators can be checked only against the manuscript.
