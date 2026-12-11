# Review of AutomorphicSpectralTheory (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 52 lines changed since `e47c8ec`. Accepted: the previous review had no finding, and the change is a merge of `main` that brings in the two generated files `STATUS.md` and `PROGRESS.md`, identical to those on `main`, and leaves `README.md` and `Suggested.lean` as they were. The description now states the two new sections and the two new suppliers, which repairs the earlier small correction. One small correction (the description's merge order for this folder leaves out one open pull request that conflicts in this README) and one format note remain; neither blocks, and nothing is left for a human to decide.

## C01 — The description's order for this folder does not name #4172, whose head conflicts in this README

Under "Shared folders" the description gives `AutomorphicSpectralTheory`: "#4355 → **this pull request** → #4628 → #5417. Also changed by #4856". The head of #4172 ("Order sections whose stated needs formed a cycle") changes this README as well (32 insertions, 17 deletions against `main`) and does not merge with this head: both rewrite the paragraph under `### Dependencies` of Layer 4 (line 2547), this pull request by adding the sentence on the polynomial bound, #4172 by adding section numbers ("The isometric packet map of §4.2 uses the wave packets of §3.7 …"). Its text of that paragraph is not the one #4355 carries, and its head is not an ancestor of #4355's, so the stated order does not settle it.

Adding #4172 to the line would do, either in the chain or under "Also changed by". The other open pull requests that conflict here need no line of their own: #4186, #4189, #4349 and #4396 carry #4355's text of this README unchanged, and #4629 carries #4628's.

## N01 — In §4.5a (line 2237) "there is `k`" would read better as "there is `k≥0`"

The "In particular" bound `S(1+R²+λ_τ²)^k` is derived for a nonnegative exponent; for the trivial group the sum is finite for `k=−1` too, and the dimension bound then reads `1≤(1+R²)^{−1}`, which fails.

## Previous findings

The previous review (of `e47c8ec`) had no finding. Its small correction and its format note:

- C01 (the description and the two new suppliers) — repaired: "AutomorphicSpectralTheory gains §4.5a (Müller's polynomial bound on the discrete spectrum) and §6.4a (trace class on the cuspidal and discrete spectrum), with PseudodifferentialOperators §6.1 and RepresentationTheory/SmoothBanachRepresentations §6.1 as new suppliers".
- N01 ("there is `k`") — not repaired: "Then there is `k` with `Σ_{τ∈K̂_∞}Σ_π m(π)d(π,τ)(1+λ_π²+λ_τ²)^{−k}<∞`". Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.9 Check, as the new status file cites it | `diag(1/(n+1))` on `ℓ²(ℕ)`; projection of rank `r` | `Σ(n+1)^{−2}=π²/6`, finite: Hilbert–Schmidt; `Σ(n+1)^{−1}` diverges: not trace class; projection: trace `r`, trace norm `r` | agrees with README line 180 | none |
| §0.5 Herglotz form, as the status file cites it | `z=i` in `a+bz+∫((t−z)⁻¹−t/(1+t²))dν` | `(t−i)⁻¹−t/(1+t²)=i/(1+t²)`, purely imaginary; `bi` imaginary; so `Re F(i)=a` | consistent | none |
| §4.5a "In particular" | `k≥0`; trivial `G`, `k=−1` | `k≥0`: count `≤S(1+R²+λ_τ²)^k`; `k=−1`: `1≤(1+R²)^{−1}` fails | holds for `k≥0` | N01 |

The rows of the previous review for untouched statements stand as in the previous review, of `e47c8ec`.

Supplier citations of the two sections this pull request adds, resolved again at this head and on `main`:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.5a | PseudodifferentialOperators §6.1 | yes, "6.1 Ellipticity and parametrices" (README line 1429) | yes: one two-sided parametrix modulo smoothing, proper support preserved | on main; earlier in the merge order |
| §4.5a | AnalyticNumberTheoryPartI §0.23 | yes, "0.23 Finite-order Hadamard factorization" (line 533, at this head and on main) | yes | this pull request changes that folder but not this heading |
| §4.5a | ArithmeticLocallySymmetricSpaces (through §§4.4–4.5) | internal sections, unchanged | as in the previous review | none |
| §6.4a | RepresentationTheory/SmoothBanachRepresentations §6.1 | yes, "6.1 Prescribed-support factorization" (line 348) | yes: `dixmierMalliavin_function`, every `φ∈D(G)` a finite sum `Σf_j*h_j` (line 377) | on main |
| §6.4a | OperatorTheory/OperatorIdeals OI-B30, OI-B41 | yes (lines 572, 619) | yes: trace-class and Hilbert–Schmidt families | on main |

- Change read: `STATUS.md` (38 lines) and `PROGRESS.md` (14 lines), both new in the folder and both byte-identical to `main` (the folder's diff against `origin/main` is `README.md` alone, 43 insertions and 3 deletions, as at `e47c8ec`). `README.md` and `Suggested.lean` are unchanged since `e47c8ec`. The seeded sample (15 targets) does not fall in the changed passages.
- Record: against the merge base (`d2ef351`) the head removes no heading and adds two (§4.5a, §6.4a); 8 layers before and after.
- Cross-roadmap citations resolved: 5 (table above), on main at `5f966a7` and at this head.
- Automatic checks: all passed; a run by hand reports only the pull request's own other folders as changes outside the folder. Dependency check: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: the merge moved the toolchain and the pins; `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 42, 84) and nothing else.
- Other changes of the pull request: every changed file lies in a roadmap folder named as the pull request's own; nothing outside `TauCetiRoadmap/`.
- Other open pull requests: ten change this README; merge trees computed for #4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629, #4856 (each conflicts in the Layer 4 Dependencies paragraph or nearby); #5417 does not change the file. No id cited here is dropped by one, and this pull request drops none. The pull request's live head has moved past `a918dfc` without changing this folder.
- Pull request text: title and description read against this head; the sentence on §§4.5a and 6.4a is right (two sections, two new suppliers, §0.23 of an existing supplier).

Overlap check: read AutomorphicSpectralTheoryPartII (main and open), AutomorphicLFunctionsAndLocalFactors and AutomorphicFormsOnReductiveGroups (main and this head); the change adds no object. Shared object as in the previous review: the polynomial count of the discrete spectrum, owner AutomorphicSpectralTheory (on main, earlier); Part II should cite it.

Source independence: changed passages only; the 2 changed files are generated status and progress text that cites no source, so 0 passages compared with 0 sources; largest share Yu22, 63 of 310 bracketed locators; no layer added, removed or reordered, so the contents were not compared.

Research link: §§4.5a and 6.4a are Müller's bound on the discrete spectrum and the trace-class theorem (Müller 1989, 1998; Ji 1998), which Finis, Lapid and Müller (2011, §5.1) use for the absolute convergence of the spectral side of Arthur's trace formula, built in Layer 6. Rests on the README and [FLM11] Remark 3 and §5.1.

## Not verifiable

- [Mül98] Corollary 0.3 (Geom. Funct. Anal. 8, 1998): settled as uncertified (paywalled); its content was read only as [FLM11] applies it at the end of §5.1, p. 14.

Automatic checks set aside as false positives: the citation resolver reports four Lean names as found nowhere (`Modular.automorphic_green`, `Modular.green_kernel_continuation`, `SpecialFunctions.legendre_q`, `SpecialFunctions.point_pair_invariant`) although `Suggested.lean` declares them inside nested namespaces, and two (`LocallySymmetric.FrankeInput`, `LocallySymmetric.realPoints_lieGroup`) that are proposed names of ArithmeticLocallySymmetricSpaces' README; all six are in untouched text. A run of the checks by hand counts the pull request's own other roadmap folders as changes outside this folder.

## Source issues

- none

## For the human reviewers

- none
