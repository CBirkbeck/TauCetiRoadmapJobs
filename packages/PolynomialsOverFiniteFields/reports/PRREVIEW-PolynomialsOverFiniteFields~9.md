# Review of PolynomialsOverFiniteFields (pull request #7045 at 378f8e0)
**Verdict:** accepted

**Summary.** An incremental re-review of the 36 lines changed since `ce4dbea`: accepted, with no finding. The two small corrections of the previous review are repaired: the Dickson identity is named as the pinned Tau Ceti has it, in all four places, and the description now says that the folder of SolvingPolynomialEquationsByRadicals is deleted here. The three statements moved from `[Fintype K]` to `[Finite K]` say the same mathematics as before and elaborate. There are no small corrections and two format notes, neither blocking. Nothing is left for a human to decide beyond the recorded decision on the dissolved roadmap, which the head applies.

## N01 — The section of `Suggested.lean` that now assumes `[Finite K]` is still called `PermutationFintype`

`TauCetiRoadmap/PolynomialsOverFiniteFields/Suggested.lean`, lines 346 and 374: the name records the hypothesis the section no longer has. A name such as `PermutationSums` would describe it; nothing depends on it.

## N02 — 3.3 still lists Mathlib's `quadraticChar` among its needs, though no statement uses it any more

In the *Needs:* line of 3.3 (README line 403) and in the binomial bullet (line 414, "that is, `quadraticChar K (a² − 1) = 1`"). Both are true once a `Fintype` and a `DecidableEq` instance are chosen, but the Lean statement is now `IsSquare (a ^ 2 - 1) ∧ a ^ 2 - 1 ≠ 0` and the Conventions no longer mention the character. The need could go, or the bullet could say that the character form is the same condition under those instances.

## Previous findings

- The previous review, of `ce4dbea`, raised no finding (no R item). Its two small corrections:
- C01 — repaired: the description now reads "This pull request deletes the folder `TauCetiRoadmap/SolvingPolynomialEquationsByRadicals/` (its `README.md`, `Suggested.lean` and `metadata.toml`)".
- C02 — repaired: the *Needs:* of 3.3, the Layer 3 *Dependencies*, *From Tau Ceti* and the docstring name `Polynomial.dickson_one_eval_add` in `TauCeti/RingTheory/Polynomial/Dickson.lean`, in the single-ring form, with `Polynomial.map_dickson` added.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.3 binomial family, `isPermutationPolynomial_X_pow_add_C_mul_X_iff`, now `IsSquare (a²−1) ∧ a²−1 ≠ 0` | `q = 3`, all `a`; `q = 5`, `a = 0, 2` | `q=3`: `X²` values `0,1,1`, `a²−1 = 2` non-square; `a = ±1`: `a²−1 = 0`, `X²+X` values `0,2,0`. `q=5`: `X³` bijective, `4 = 2²`; `X³+2X` values `0,3,2,3,2`, `3` non-square | holds; same condition as `quadraticChar = 1` | none |
| 3.2 power sums, `injective_iff_sum_pow`, now with `∑ᶠ` | `q = 2`, the four maps `a` | `t = 0`: sum `= 2 = 0` always; `t = 1`: `a(0)+a(1) ≠ 0` exactly for the two bijections | holds; `∑ᶠ` over a finite type is the finite sum | none |
| 3.2 additive characters, `isPermutationPolynomial_iff_sum_addChar`, now with `∑ᶠ` | `q = 2`, `f = X`, `f = X² + X` | nontrivial `ψ`: `ψ(0)+ψ(1) = 1 − 1 = 0`, `X` bijective; `X²+X` values `0,0`, sum `2 ≠ 0`, not bijective | holds | none |
| Contract `Polynomial.dickson_one_eval_add` (3.3, *From Tau Ceti*) | `n = 0`, `n = 2`, at the pin | `D₀ = 2 = x⁰ + y⁰`; `D₂ = X² − 2a`, `(x+y)² − 2xy = x² + y²`; pinned type `x * y = a → (dickson 1 a n).eval (x + y) = x ^ n + y ^ n` | README states the pinned declaration | none |
| `Polynomial.map_dickson` (need of 3.3, pinned by `#check`) | elaborated type | `map f (dickson k a n) = dickson k (f a) n` for `f : R →+* S` of commutative rings: what the route needs to pass to `𝔽_{q²}` | exists, fits the use | none |
| Dickson criterion 3.3 (cited by the changed docstring) | `q = 2`, `a = 1`, `k = 2, 3` | `q²−1 = 3`. `D₂ = X²` (char 2): bijective, `gcd(2,3) = 1`. `D₃ = X³ − 3X = X³ + X`: values `0,0`, `gcd(3,3) = 3` | holds | none |
| Description: #7019 "makes the same correction in these lines, and the two pull requests merge cleanly" | three-way merge of both files, base `main` | no conflict in `README.md` or `Suggested.lean`; the merged files equal this head's | true | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `ce4dbea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| *Scope and ownership*, last bullet of *Not owned here* (line 763; changed against `main`, unchanged since `ce4dbea`) | PolynomialGaloisGroupsPartIII 7.2 | yes, at this head ("7.2 The Frobenius density theorem") | yes: the density of factorization patterns modulo `p` | a scope pointer, not a supplier |

- Source locators checked against the text: 0 (the changed passages give no new locator; those in the changed docstrings are unchanged).
- Library declarations opened at the pin: `Polynomial.dickson_one_eval_add` (`TauCeti/RingTheory/Polynomial/Dickson.lean`), `Polynomial.map_dickson` (`Mathlib/RingTheory/Polynomial/Dickson.lean`); `TauCeti/Algebra/Polynomial/Dickson.lean` does not exist, and the head no longer names it.
- Elaborated signatures of the three restated theorems read: each carries `[Field K] [Finite K]` and no `Fintype` or `DecidableEq`; README and Lean agree in generality.
- Elaboration of `Suggested.lean`: 37 `declaration uses sorry` warnings, no error, no other warning. The restated binomial criterion is not a one-tactic statement (decided by reading: it is Lidl–Niederreiter's Theorem 7.11).
- Folder against `main`: 37 lines, no heading and no layer removed, retitled or added; no declaration removed or added; `metadata.toml` has `core = true`, as on `main`.
- Dependency check: `depcheck: 46 roadmaps, 153 edges, 0 problem(s)`; no upward or cyclic edge.
- Description read against the head: the paragraph on this folder (the citation of 7.2, the Dickson correction in four places, the three `[Finite K]` statements, the build) holds sentence by sentence.

Overlap check: read FactorizationOfPolynomials (main and open), FactorizationStatisticsOfRandomPolynomials (open), PolynomialDecompositionAndRittTheory and CharacterSumsOverFiniteFields (main); nothing shared with what the change touches. The other open pull request that changes this folder makes the same Dickson correction and merges cleanly with this head.

Source independence: changed passages only; 4 changed passages (the Conventions sentence, the *Needs:* line of 3.3, the Tau Ceti contract, the Dickson docstring) describe library declarations and restate no source, so they were compared with 0 sources. The largest share of the README's locators is Lidl–Niederreiter, whose text was not read. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: 6.1 is the finite-field statement beside the Frobenius density theorem, PolynomialGaloisGroupsPartIII 7.2 (Chebotarev; Stevenhagen–Lenstra 1996, as cited there); 1.2 is consumed by FactorizationStatisticsOfRandomPolynomials. Rests on the README and the cited roadmaps.

Scope: mainstream mathematics — the change adds no section, target or source, so the check was not repeated. The headline targets rest on Lidl–Niederreiter, *Finite Fields*, 2nd ed., Cambridge University Press 1997; von zur Gathen–Gerhard, *Modern Computer Algebra*, Cambridge University Press 2013; Lang, *Algebra*, Springer 2002, as verified in an earlier review by DOI resolution.

## Not verifiable

- The seeded sample (1.1 to 6.1) lies in text whose statements and locators did not change, apart from the hypotheses of 3.2 and 3.3 checked above; its locators are in Lidl–Niederreiter, von zur Gathen–Gerhard, Lang, Prasolov and Pohst–Zassenhaus, of which no legal copy is recorded, so they were not read.
- The description's sentences about scripts run on the stacked branch report runs that were not repeated here.

Automatic checks set aside as false positives: the rule that nothing changes outside the pull request's roadmap folders flagged the three deleted files of SolvingPolynomialEquationsByRadicals; the human reviewers decided that removal.

## Source issues

- none

## For the human reviewers

- The decision to dissolve SolvingPolynomialEquationsByRadicals was applied: this folder's citation of the old 7.2 points to PolynomialGaloisGroupsPartIII 7.2; its other changes are the two corrections the description names.
- **Not tested.** Lidl–Niederreiter carries most of the README's locators and its text could not be read; the changed passages restate no source.
