# Review of PolynomialsOverFiniteFields (pull request #7019 at 2d49d2d)
**Verdict:** accepted

**Summary.** Accepted, with no finding, one small correction and no format note. The folder is byte for byte as the review of `4905b70` read it, so this round read the pull request's title and description, which changed since, against the head: every sentence of the description that bears on this folder holds, but the new title counts this roadmap among those corrected from "their last reviews", which the description's own row for it denies. For the human reviewers there is only the note that the main source, Lidl–Niederreiter, could not be read.

## C01 — The title says the corrections of fifteen roadmaps come from their last reviews; for this roadmap the description says otherwise

The title reads "apply the non-blocking small corrections of their last reviews to fifteen roadmaps". The description's first paragraph speaks of "fourteen merged roadmaps", and its row for PolynomialsOverFiniteFields says the Dickson correction was "found by a review of another pull request, not by this roadmap's last review". A reader of the title alone takes all fifteen changes for items their own reviews listed, and the fifteenth is not one.

A title that agrees with the description: "Maintenance: apply non-blocking small corrections to fifteen roadmaps (fourteen from their last reviews)".

## Previous findings

- none: the review of `4905b70` had no finding, small correction or format note, and the folder has not changed since.

## Verified sound

The folder's diff since `4905b70` is empty, so no statement changed. The rows are for the statements the description's row for this folder cites.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| *From Tau Ceti*: `Polynomial.dickson_one_eval_add`, "in a commutative ring, if `x y = a` then `D_n(X, a)` at `x + y` is `xⁿ + yⁿ`" | `ℤ`, `x = 2`, `y = 5`, `a = 10`, `n = 2, 3` | `D₂ = X² − 2a`: `49 − 20 = 29 = 4 + 25`; `D₃ = X³ − 3aX`: `343 − 210 = 133 = 8 + 125`; pinned type `x * y = a → …`, one ring `R` | holds; README, docstring and description agree with the pin | none |
| 3.3 Dickson criterion, whose docstring the pull request edits: `D_k(X, a)` permutes `𝔽_q` iff `gcd(k, q² − 1) = 1`, `a ≠ 0` | `q = 3`, `a = 1`, `k = 2` and `k = 5` | `k = 2`: gcd `2`; `X² + 1` gives `1, 2, 2`, not injective. `k = 5`: gcd `1`; `X⁵ + X³ + 2X` gives `0, 1, 2` | both sides agree in each case | none |

The rows of the earlier reviews stand for every other statement, as in the previous review, of `4905b70`.

- The pull request's text against the head. The description on GitHub is the text reviewed (same title, same head `2d49d2d`, 9,289 characters, not cut). The branch changes 18 files against the merge base `cb36662`: 15 README files in 15 roadmap folders and 3 Lean files (GraphDirectedSystemsAndSchiefsTheorem, PCurvature, PolynomialsOverFiniteFields); the table has 15 rows. Nothing outside the fifteen folders changes.
- The row for this folder: four mentions corrected (the *Needs:* of 3.3, the Layer 3 *Dependencies*, the *From Tau Ceti* bullet, the docstring of `isPermutationPolynomial_dickson_iff`), the contract in the single-ring form, and `Polynomial.map_dickson` in the needs of 3.3: each is in the diff against the merge base (16 lines, 8 in and 8 out). The old name and the old path occur nowhere in the folder.
- "Nothing here changes what a target states", for this folder: 0 headings and 0 Lean declarations removed, added or restated. "The edits of the `Suggested.lean` files of GraphDirectedSystemsAndSchiefsTheorem and PolynomialsOverFiniteFields are all inside docstrings": this folder's one hunk is in the docstring of `isPermutationPolynomial_dickson_iff`; the other file's hunks lie in the module docstring and three declaration docstrings.
- Library declarations opened at the pins: `Polynomial.dickson_one_eval_add` (`TauCeti/RingTheory/Polynomial/Dickson.lean`, `{x y a : R} (h : x * y = a) (n : ℕ)`), `Polynomial.map_dickson` (`Mathlib/RingTheory/Polynomial/Dickson.lean`); `TauCeti/Algebra/Polynomial/Dickson.lean` is absent at the pin, as the description says.
- Dependency check: `depcheck: 51 roadmaps, 176 edges, 0 problem(s)`; no upward or cyclic edge.
- Section check on this README: `sections: 0 finding(s) against cb366628780b (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 37 `sorry` warnings, no error, no other warning.
- No other open pull request changes this folder, and none drops an id it cites.

Overlap check: read FactorizationOfPolynomials, PolynomialDecompositionAndRittTheory and CharacterSumsOverFiniteFields (main), and FactorizationStatisticsOfRandomPolynomials and CharacterSumsOverFiniteFields (open); nothing shared. The folder is unchanged since the previous review, whose account of each stands.

Source independence: changed passages only; the folder has none since `4905b70`, so 0 passages were compared. Largest share Lidl–Niederreiter (not readable), 49 of the 54 source names in the README before its references. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: PolynomialDecompositionAndRittTheory, which treats Dickson polynomials in Ritt's decomposition theory (its Layers 4–7), names 3.3 as the owner of the Dickson permutation criterion. FactorizationStatisticsOfRandomPolynomials (open) consumes 1.2, and the README names exceptional polynomials and Carlitz's conjecture, without authors, as beyond it. This rests on the README and those roadmaps.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets rest on Lidl–Niederreiter, *Finite Fields*, Cambridge University Press 1997 (its DOI resolves to Cambridge Core), von zur Gathen–Gerhard, *Modern Computer Algebra*, Cambridge University Press 2013, and Lang, *Algebra*, Springer GTM 211, 2002 (the latter two as the README gives them).

## Not verifiable

- The seeded sample (1.1, 1.2, 2.1–2.4, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 6.1) lies in text that has not changed since the previous review, so it was not re-read; its main source, Lidl–Niederreiter, is paywalled (Cambridge Core) and no legal copy is known.
- The description's sentences about the other fourteen folders were checked only where they bear on this one (the counts of folders and files, the Lean files, the absence of changes outside the fifteen folders); each of those folders has a review of its own.
- The section check was run on this README only, not on the other fourteen; `gen_goals.py --validate`, `check_roadmap_topics.py` and `roadmap_ids.py`, which the description reports as passing, were not run again.

Automatic checks set aside as false positives:
- The rule that a backticked name shaped like this roadmap's own declarations must be declared in `Suggested.lean` flagged `Polynomial.map_dickson`. It is Mathlib's declaration, and both places that name it call it Mathlib's; the roadmap's own names share its `Polynomial.` prefix.
- The rule asking for `[Finite K]` rather than `[Fintype K]` flagged the variable line of the last section of Layer 3 in `Suggested.lean`. Its three statements sum over `K` or use `quadraticChar`, and both need `Fintype`, as the README's *Conventions* say.

## Source issues

- none

## For the human reviewers

- Not tested: Lidl–Niederreiter, the source of 49 of the README's 54 source names, could not be read (Cambridge Core, paywalled). This round compared no wording, since the folder did not change.
