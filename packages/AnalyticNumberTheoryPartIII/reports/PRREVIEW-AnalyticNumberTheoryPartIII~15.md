# Review of AnalyticNumberTheoryPartIII (pull request #3027 at 96d16ca)

**Verdict:** accepted

**Summary.** Accepted with no findings. This is an incremental re-review of the 51 lines changed since `a918dfc`: all of them are in the two generated progress files (`PROGRESS.md`, `STATUS.md`), brought in by merging main; `README.md` and `Suggested.lean` are unchanged, and the pull request's own change to this folder against main is still §8.2a and one docstring sentence. The file elaborates and the description's two sentences on this folder agree with the head. One small correction (the items of Layer 13 that the pinned Tau Ceti now proves carry no declaration names and are still stated with `sorry`) and one carried format note (Robinson's page), neither blocking; one licence question remains for the human reviewers.

## C01 — 13.1 and 13.2 are proved at the Tau Ceti pin, but the README does not name the declarations and `Suggested.lean` still states them with `sorry`

The progress files merged from main report Layer 13 as done, and the pin (`f98bd9c`) confirms it: `Nat.factorialFactorCount_sq_sub_isLittleO` and `Nat.factorialFactorCount_self_sub_isLittleO` (`TauCeti/NumberTheory/FactorialFactorization/Asymptotics.lean`) have the same statements as the two asymptotics of 13.1, and `TauCeti.EvenGoldbachUpTo`, `TauCeti.OddGoldbachUpTo` and `TauCeti.oddGoldbachUpTo_of_primeGaps` (`TauCeti/NumberTheory/Goldbach.lean`) are word for word the two definitions and the interval transfer of 13.2. A reader of the README (13.1 from line 1200, 13.2 from line 1298) cannot tell these items from open ones, and an implementer who takes `Suggested.lean` as the list of open statements would prove them again.

The text is main's and this pull request does not touch it, so this does not block and may equally be done in a separate change. The smallest repair would be a line `*In Tau Ceti:*` with these names after the statements of 13.1 and 13.2; the five `sorry` restatements of Layer 13 could then leave `Suggested.lean`. Landau's lemma 8.3 is different: the library's uniform form (`TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le`) has a constant depending on three radii, not on the two ratios, so the statement of 8.3 with `C M / R` remains a target.

## N01 — Give Robinson's page

8.2a (line 543) and the References (line 1776) cite `robinson1944` as "the theorem of its title". The paper states the classical theorem only in its opening paragraph, p. 795 (`robinson1944` line 11); "p. 795" would be the exact locator.

## Previous findings

- none: the previous report (of `a918dfc`) raised no finding (no R01).
- Its format note N01 — not repaired: line 543 still reads "the theorem of its title"; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (left vs right) | Result | Change |
|---|---|---|---|---|
| 13.1, `factorialFactorCount` against the pin's `Nat.factorialFactorCount` (cited by the changed status text) | `n = 0`; `B < n` prime gap (`B = 2, n = 3`); factor `0` | `0! = 1`: empty product, count `0` on both sides. `B = 2, n = 3`: no factorization, `sInf ∅ = 0` both. Pin drops `1 ≤ a`, but a factor `0` gives product `0 ≠ n!` | same function | C01 |
| 13.1, the two asymptotics against the pin | statements set side by side | both: `count(n²,n) − (n/2 − n/(2 log n)) =o n/log n`; `count(n,n) − (n − n/log n) =o n/log n`; `n = 2`, `B = 4`: `2! = 2`, count 1 | identical statements | C01 |
| 13.2, `oddGoldbachUpTo_of_primeGaps` against the pin | hypotheses and conclusion compared; `Δ = 1, x₀ = 0` | both: gap hypothesis at naturals `x ≥ x₀`, even range to `H`, odd range to `x₀ + 4`, conclusion `(H − 4)Δ + 4`. `Δ = 1`: interval `(0, x]`, fails at `x = 0, 1` on both sides | identical statements | C01 |
| 8.3, Landau's lemma against the pin's uniform form | scaling `R → 2R` with ratios fixed | README bound `C M / R` halves with `C` fixed; the pin's `A(r, r′, R) log M` has `A = 4(r′+r)/(r′−r)² + …`, homogeneous of degree −1 but stated per triple of radii | 8.3 not yet realised as stated | none |
| Description: "gains §8.2a …"; "only the module docstring changes" | folder diff against main at this head | 68 insertions, 8 deletions, in `README.md` and `Suggested.lean` only; headings: 1 added (8.2a, line 535), 0 removed; 0 Lean declarations added or removed | true | none |

The rows for the untouched statements stand as in the previous review, of `a918dfc`.

- The change since `a918dfc`: `PROGRESS.md` +7, `STATUS.md` +26 −18, both generated and identical to main's (the folder's diff against main is `README.md` and `Suggested.lean` only, unchanged from the previous review). No layer added, removed or reordered; no statement changed; the Lake pins are unchanged.
- Seeded sample in the changed passages: none of the sampled sections changed. The changed status text names 8.3, 13.1 and 13.2; those were compared with the pin (rows above).
- Library declarations opened at the pin (`f98bd9c`): 6 (`Nat.factorialFactorCount`, `FactorialFactorization/Basic.lean`; the two asymptotics, `FactorialFactorization/Asymptotics.lean`; `TauCeti.EvenGoldbachUpTo`, `TauCeti.OddGoldbachUpTo`, `TauCeti.oddGoldbachUpTo_of_primeGaps`, `NumberTheory/Goldbach.lean`; `TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le`, `Analysis/Complex/LocalLogDeriv.lean`).
- Cross-roadmap citations: the changed passages are generated files and no section of the README changed, so there is no citation table. The inbound citations still resolve: 8.2a at line 535, 8.3 at line 581.
- Automatic checks: all passed. Dependency check: `depcheck: 24 roadmaps, 106 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. Against main the pull request changes no file outside `TauCetiRoadmap/`.
- Elaboration of `Suggested.lean`: 29 "declaration uses `sorry`" warnings and nothing else; no `set_option`, no `lemma`.
- The pull request's text: its two sentences on this folder (the gain of §8.2a; the docstring-only change of `Suggested.lean`) agree with the head. The progress files are main's and are rightly not described as this pull request's change.
- Overlaps: one other open pull request touches this roadmap (the marking of core roadmaps) and merges cleanly; no dropped id. The id AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 is added by this pull request and by another open one (the second to merge renumbers its addition and its citations); this README does not cite it, and it belongs to that folder's review.

Overlap check: read ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences and ZeroFreeRegionsAndPrimesInShortWindows; one object is shared, Hadamard's three-circles theorem, owned here (8.2a) and cited by RiemannHypothesisStatementsAndConsequences.

Source independence: changed passages only: the change adds no prose of the roadmap (two generated progress files), so 0 passages were compared; largest share of locators `kontorovichtao-pntplus`, about 42 of 109; no layer added, removed or reordered, so the contents comparison stands as before: independent.

Research link: 10.2–10.3 are the contour route from a zero-free region to a prime number theorem with error term, Ingham's theorem as refined by Pintz (Platt–Trudgian 2020, lines 21–56). 13.1 is Erdős problem 392 (Alexeev et al. 2025, §1). 13.2 is Helfgott–Platt's (2013) prime ladder. Titchmarsh Ch. XIV uses 8.2a. This rests on the README and on these sources.

## Not verifiable

- `titchmarsh1986`, Chapter XIV (8.2a): settled as uncertified; not opened.
- The other uncertified sources (`montgomeryvaughan2007`, `brown1967`, `iwanieckowalski2004`, `tenenbaum2015`, `apostol1976`, `hardy1949`, `katznelson2004`): untouched; as in the previous review.
- The prose of the generated progress files beyond the declarations opened above (their other links into the library) was not checked link by link.
- The description's counts for the pull request as a whole concern other folders and were not recounted here.

## Source issues

- none

## For the human reviewers

- **Licence.** Sections 7.4, 8.1a, 8.1b, 13.1 and 13.2 cite six files of the IEANTN Lean project (stated Apache-2.0, commit `466b41b`). The Goldbach predicates of 13.2 share their one-sentence statements with `ieantn-goldbach-vocabulary` lines 25 and 38, but differ in name and carrier (`ℝ` against `ℕ`).
- **Licence.** 7.3 cites `PrimeNumberTheoremAnd/LaplaceInversion.lean` of the project's fork (commit `88fda43`, stated Apache-2.0, text from main). The file opens with its imports, with no copyright header; the two Lean statements here differ from it in name and form.
