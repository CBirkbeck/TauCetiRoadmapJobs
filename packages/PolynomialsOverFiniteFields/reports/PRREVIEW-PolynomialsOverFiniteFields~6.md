# Review of PolynomialsOverFiniteFields (pull request #7019 at 4f5790e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `cb36662`. Accepted, with no finding, no small correction and no format note; the head is the one the previous review read, and every check was made again on it. The four places that named the Dickson identity name `Polynomial.dickson_one_eval_add` in `TauCeti/RingTheory/Polynomial/Dickson.lean`, and the contract states it inside one commutative ring, as the pinned declaration does. The route of 3.3 works with it after Mathlib's `Polynomial.map_dickson` (the step elaborates at the pins from the two declarations), the Dickson criterion holds on every case recomputed over 𝔽₂, 𝔽₃ and 𝔽₅, and the dependency check and the elaboration are clean. For the human reviewers there is only a note that the main source, Lidl–Niederreiter, could not be read.

## Verified sound

The diff changes no theorem statement. The rows cover the contract it rewrites, the Mathlib declaration it adds to the *Needs:* of 3.3, the route step of 3.3 that relies on both, and the Dickson criterion whose docstring it edits.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| *From Tau Ceti*: `dickson_one_eval_add` (changed) | `n = 0`, `2`, `3` in `ℤ`; characteristic 2 | `D₀ = 2 = x⁰ + y⁰`; `D₂(5, 6) = 25 − 12 = 13 = 2² + 3²`; `D₃(3, 2) = 27 − 18 = 9 = 1 + 8`; char 2: `D₂ = X²`, `(x + y)² = x² + y²` | contract matches the pinned type `x * y = a → eval (x + y) (dickson 1 a n) = x ^ n + y ^ n` | none |
| *Needs:* of 3.3: `Polynomial.map_dickson` (added) | `k = 1`, `n = 2` | `map f (X² − 2a) = X² − 2 f(a) = D₂(X, f a)`; pinned type `map f (dickson k a n) = dickson k (f a) n` | holds | none |
| Route of 3.3: `D_k(y + a/y, a) = y^k + (a/y)^k` in `𝔽_{q²}` (affected) | Lean probe, any extension `L/K`, `y ≠ 0` | closes by `aeval_def`, `eval_map`, `map_dickson`, then `dickson_one_eval_add` with `y · (a/y) = a` | route works with the cited pair | none |
| Route of 3.3, second set | `𝔽₉ = 𝔽₃(i)`, `a = 1`, `y = i`, `k = 3` | `i^(3+1) = 1 = a`; `y + 1/y = i − i = 0`; `D₃(0, 1) = 0 = i³ + i⁻³ = −i + i` | holds | none |
| 3.3 Dickson criterion over 𝔽₂ (docstring changed) | `a = 1`, `k = 2, 3` | `D₂ = X²`: `0, 1`, bijective, `gcd(2, 3) = 1`; `D₃ = X³ + X`: `0, 0`, `gcd(3, 3) = 3` | holds both ways | none |
| 3.3 Dickson criterion over 𝔽₃ | `a = 1`, `k = 2, 4, 5` | `X² + 1`: `1, 2, 2`, `gcd(2, 8) = 2`; `D₄ = X⁴ − X² + 2`: `2, 2, 2`, gcd 4; `D₅ = X⁵ + X³ + 2X`: `0, 1, 2`, gcd 1 | holds both ways | none |
| 3.3 Dickson criterion over 𝔽₅ | `a = 1`, `k = 3, 7` | `D₃ = X³ − 3X`: `0, 3, 2, 3, 2`, `gcd(3, 24) = 3`; `D₇ = X⁷ + 3X⁵ + 4X³ + 3X`: `0, 1, 2, 3, 4`, gcd 1 | holds both ways | none |
| 3.3 Dickson criterion, `k = 0` and `a = 0` | any `q`; 𝔽₂, `k = 3` | `D₀ = 2` constant, `Nat.Coprime 0 (q² − 1)` needs `q² − 1 = 1`, false; `D₃(X, 0) = X³` permutes 𝔽₂, `gcd(3, 3) = 3` | both Checks true; `a ≠ 0` needed | none |
| 3.3 Dickson criterion, Lean against README | elaborated type | `[Field K] [Finite K] (k : ℕ) {a : K}`, `a ≠ 0`, `Nat.card K ^ 2 − 1` (no truncation for `q ≥ 2`); README: `a ≠ 0`, every `k`, over `𝔽_q` | same generality | none |
| 3.3 monomials (seeded target, same section) | `k = 3` over 𝔽₂, 𝔽₅, 𝔽₇, 𝔽₈ | `gcd(3, 1) = gcd(3, 4) = gcd(3, 7) = 1`; `gcd(3, 6) = 3`, and in 𝔽₇ `2³ = 1 = 1³` | Checks true | none |
| Layer 3 *Dependencies* path (changed) | pinned Tau Ceti tree | `TauCeti/RingTheory/Polynomial/Dickson.lean` exists; `TauCeti/Algebra/Polynomial/Dickson.lean` and `dickson_one_eval₂_add` absent | path correct | none |

No changed section cites another roadmap. The changed *Needs:* line cites only the libraries and the roadmap's own 3.1:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 *Needs:* (changed) | Tau Ceti `Polynomial.dickson_one_eval_add` | yes, `TauCeti/RingTheory/Polynomial/Dickson.lean` | yes: `x y = a` gives `D_n(x + y, a) = xⁿ + yⁿ` in one commutative ring | library declaration |
| 3.3 *Needs:* (changed) | Mathlib `Polynomial.map_dickson` | yes, `Mathlib/RingTheory/Polynomial/Dickson.lean` | yes: carries `D_k(X, a)` from `𝔽_q` to `𝔽_{q²}` | library declaration |
| 3.3 *Needs:* (changed line, item kept) | Mathlib `FiniteField.finrank_extension` | yes, `Mathlib/FieldTheory/Finite/Extension.lean` | yes: an extension of degree 2 | library declaration |
| 3.3 *Needs:* (item kept) | 3.1 | this README | yes: the predicate `IsPermutationPolynomial` | own section |

- Previous review: it had no finding, small correction or format note, so there is nothing to check as repaired; the head has not moved since.
- Step 0: the change adds no section, target or source; it repairs a citation, so it passes without more. The pull request's author matches no cited author or repository owner (lean-POLY is bjbraams's). The cited Tau Ceti file names Chris Birkbeck as its author. It is a pinned library declaration of a classical identity, not the source of a headline.
- The record is kept. Between the README at the merge base and this head, no layer, heading or item is removed or renumbered; only the 3.3 *Needs:* line, the Layer 3 *Dependencies* and one *From Tau Ceti* bullet change. The folder on main is identical to the merge base.
- Library declarations opened at the pins, each with `#check`: `Polynomial.dickson_one_eval_add`, `Polynomial.map_dickson`, `FiniteField.finrank_extension`. Neither `Polynomial.dickson_one_eval₂_add` nor `TauCeti/Algebra/Polynomial/Dickson.lean` exists at the Tau Ceti pin.
- The old name: no mention is left in the folder (README, `Suggested.lean`, `STATUS.md`, `PROGRESS.md`). Outside the folder, PolynomialDecompositionAndRittTheory on main still names it (README lines 336, 341, 971 and 1042; `Suggested.lean` line 44), which this pull request does not touch.
- Other open pull requests that change this folder both merge cleanly with this head. #7045 changes only the *Scope and ownership* pointer at line 763, and #5417 changes none of this head's changed lines.
- Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration of `Suggested.lean`: 37 `sorry` warnings, no errors and no other warnings. No declaration changed (the one edit is in a docstring), and no elaborated signature has lost a binder.
- The pull request's text matches the diff. Its PolynomialsOverFiniteFields row describes four places corrected (the 3.3 *Needs:*, the Layer 3 *Dependencies*, the *From Tau Ceti* bullet and the docstring), the single-ring contract, and `map_dickson` added to the needs. "Nothing here changes what a target states" holds for this folder.

Overlap check: read FactorizationOfPolynomials, PolynomialDecompositionAndRittTheory and CharacterSumsOverFiniteFields (main), and FactorizationStatisticsOfRandomPolynomials and CharacterSumsOverFiniteFields (open). PolynomialDecompositionAndRittTheory names this roadmap's 3.3 as the owner of the Dickson permutation criterion and owns Dickson polynomials in decomposition; the evaluation identity is a Tau Ceti declaration, and its targets are placed in [CurvesOverFiniteFields] 1.4 and [ArithmeticDynamics] 6.25 by untouched text. FactorizationStatisticsOfRandomPolynomials consumes 1.2 only. The change shares no object with any of them.

Source independence: changed passages only; 4 passages compared (the 3.3 *Needs:* line, the Layer 3 *Dependencies*, the *From Tau Ceti* bullet, the docstring of `isPermutationPolynomial_dickson_iff`) with 1 source (Lidl–Niederreiter, not readable). None of them cites or paraphrases a source passage: each describes a library declaration. Largest share Lidl–Niederreiter, 49 of the 54 source names in the README before its references. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: PolynomialDecompositionAndRittTheory, which treats Dickson polynomials in Ritt's decomposition theory (its Layers 4–7), names 3.3 as the owner of the Dickson permutation criterion. FactorizationStatisticsOfRandomPolynomials (open) consumes 1.2, and the README names exceptional polynomials and Carlitz's conjecture, without authors, as beyond it. This rests on the README and those roadmaps.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets rest on Lidl–Niederreiter, *Finite Fields*, Cambridge University Press 1997 (its DOI resolves to Cambridge Core), von zur Gathen–Gerhard, *Modern Computer Algebra*, Cambridge University Press 2013, and Lang, *Algebra*, Springer GTM 211, 2002 (the latter two as the README gives them).

## Not verifiable

- The locators of 3.3 (Lidl–Niederreiter, Theorems 7.8(ii) and 7.10, p. 351; Theorem 7.11, p. 352; Theorem 7.16, p. 356) could not be read. The DOI 10.1017/CBO9780511525926 resolves to Cambridge Core, which is paywalled, and no legal copy is recorded or known. The statements were recomputed instead (table above).
- The rest of the seeded sample (1.1, 1.2, 2.1–2.4, 3.1, 3.2, 4.1–4.3, 5.1, 5.2, 6.1) lies in text the change neither touches nor affects, so it was not re-read.

Automatic checks set aside as false positives:
- The rule that a backticked name shaped like this roadmap's own declarations must be declared in `Suggested.lean` flagged `Polynomial.map_dickson`. It is Mathlib's declaration (`Mathlib/RingTheory/Polynomial/Dickson.lean`), and both places that name it call it Mathlib's. The scanner read its `Polynomial.` prefix, which this roadmap's own names share, as a claim.
- The rule asking for `[Finite K]` rather than `[Fintype K]` flagged the variable line of the last section of Layer 3 in `Suggested.lean`, which the change does not touch. Its three statements sum over `K` or use `quadraticChar`, and both need `Fintype`, as the README's *Conventions* say.

## Source issues

- none

## For the human reviewers

- Not tested: Lidl–Niederreiter, the source of 49 of the README's 54 source names, could not be read (Cambridge Core, paywalled). The four changed passages cite no source passage, so the wording comparison did not depend on it.
