# Review of CharacterSumsOverFiniteFields (pull request #6701 at 74160cd)
**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review: the folder has not changed since `11b3c3e` (0 lines), so the round read the pull request's title and description against this head. Every sentence they make about this folder, and every count they give for the pull request as a whole, agrees with the head. There is no finding and no small correction; one format note is carried from the previous review, not blocking, and nothing is left for a human to decide.

## N01 — Section 3.1a is also added by the pull request this one was split from

Both this pull request and the one it is part of add `### 3.1a` to this README, with different text (that one sets the count as a target and names `SieveMethodsAndPrimePatterns` §0.10 as supplier of the upper bound). The second to merge renumbers its addition and its citations or, as the description says of the shared folders, is rebased onto the first and keeps its text. Nothing to change here.

## Previous findings

- The previous report (of `11b3c3e`) had no finding and no small correction to account for.
- N01 (3.1a added by both pull requests) — stands as a format note, written again above: the parent pull request's head still adds `### 3.1a The number of monic irreducible polynomials` with the Sieve supplier.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
|---|---|---|---|
| 3.1a (cited by the description: "Gauss's formula and both bounds over every finite field") `n·Π_q(n) = ∑_{d∣n} μ(n/d)q^d` | `q=5,n=2`; `q=2,n=5`; `q=3,n=3` | `25−5=20` / `2·10` (10 = 25 monic quadratics − 15 reducible); `32−2=30` / `5·6`; `27−3=24` / `3·8` | holds |
| 3.1a bounds `q^n − 2q^{⌊n/2⌋} ≤ n·Π_q(n) ≤ q^n` | same three | `15≤20≤25`; `24≤30≤32`; `21≤24≤27` | holds |
| Description: "not a target", "names those theorems" | README lines 627, 841, 2197, 2402 | heading "(not a target)"; four declarations present in `TauCeti/FieldTheory/Finite/Irreducible/Count.lean` at the pin, stated for every `n` (the degree identity for `n ≠ 0`) | agrees |
| Description: "drops the SieveMethodsAndPrimePatterns supplier that #3027's version names" | grep of both READMEs | this head: 0 occurrences of `SieveMethodsAndPrimePatterns`; the parent's head: 5 lines, in 3.1a, Layer 3 Dependencies and a `### From SieveMethodsAndPrimePatterns` contract | agrees |
| Description: "it keeps the id that FiniteReductiveGroups cites in #3027" | the parent's FiniteReductiveGroups README | 9 lines citing `CharacterSumsOverFiniteFields §3.1a` there (for instance its *Corollary of:* line for the bound `Π_q(n) ≤ q^n/n`) | agrees |
| Title and description: "45 sections in eight roadmaps", "15 files", "five `Suggested.lean` files", "ten roadmaps" | diff against `main` | per-roadmap counts in the description sum `22+14+2+2+2+1+1+1 = 45` over 8 roadmaps; 15 files changed; `Suggested.lean` of 5 folders changed or new; 8 + GeometryOfNumbersAndQuadraticArithmetic + ReductiveGroupsPartII = 10 | agrees |
| Description: this folder gains one section | diff against `main` | 1 heading added, 0 removed, 0 Lean declarations changed, 8 layers kept; `README.md` only, 56 insertions and 4 deletions | agrees |

The rows for the statements of the folder stand as in the previous review, of `11b3c3e`: no statement changed.

No section changed, so there is no table of supplier citations.

- **Source locators:** none reopened; the folder's text is unchanged since `11b3c3e`, and the targets of the seeded sample (0.2, 0.4, 0.5, 0.6, 0.7, 1.2, 1.4, 1.5, 3.2, 3.4, 4.2, 4.5, 5.3, 5.5, 6.5) all lie in that unchanged text.
- **Library declarations opened at the pin:** 4, in `TauCeti/FieldTheory/Finite/Irreducible/Count.lean`: `sum_divisors_mul_ncard_monicIrreduciblesOfDegree`, `natCast_mul_ncard_monicIrreduciblesOfDegree`, `mul_ncard_monicIrreduciblesOfDegree_le`, `pow_sub_two_mul_pow_le_mul_ncard_monicIrreduciblesOfDegree`. The pins did not change since `11b3c3e`.
- **Cross-roadmap citations resolved:** the parent pull request's citations of §3.1a (above); this folder adds none.
- **Dependency check:** `depcheck: 41 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Elaboration of `Suggested.lean`:** exit 0, 35 warnings, all `declaration uses sorry`.
- **Automatic checks:** all passed at this head; the one note (a bare `import Mathlib`) is not a remark.
- **Outside the folder:** every file the pull request changes lies in one of its own ten roadmap folders; since `11b3c3e` only DeligneLusztigTheory, EtaleDualityAndPerverseSheaves, FiniteGroupInvariants and GeometryOfNumbersAndQuadraticArithmetic changed, each with a review of its own.
- **The pull request's text:** title and description read in full as quoted (the description's generated merge-order block aside); the sentences on other folders were checked only for the counts above.

Overlap check: read HypergeometricMotives, QuadraticCharactersAndReduction, PaleyGraphsAndCharacterSums and PolynomialsOverFiniteFields; nothing shared (the count of monic irreducible polynomials is owned by the pinned Tau Ceti, and this roadmap says it is not a target). The parent pull request conflicts with this one in this README; the description states the order (whichever merges second is rebased onto the first and takes this text of 3.1a).

Source independence: changed passages only: none changed, so 0 passages compared; the arrangement was not compared again, since no layer was added, removed or reordered.

Research link: 3.1a records the prime polynomial theorem that Bary-Soroker, Koukoulopoulos and Kozma (2023, Proposition 8.1) use in their sieve for random integer polynomials; the roadmap's Weil, Kloosterman and Gross–Koblitz layers rest on Weil (1948), Schmidt (1973) and Gross–Koblitz (1979). Rests on the README's References and on barysoroker2023, p. 39.

Scope: mainstream mathematics — the change adds no target; the one new section records Gauss's count of irreducible polynomials, stated in Rosen (Springer GTM 210, 2002, as the README and the article's reference list give it) and in Bary-Soroker–Koukoulopoulos–Kozma (Invent. Math. 233, 2023; arXiv v3 read). No source is the pull request author's own.

## Not verifiable

- Rosen, *Number Theory in Function Fields*, Chapter 2, cited in 3.1a for Gauss's formula: the book is behind the publisher's paywall and is cited by its locator alone.
- The description's sentences about the other nine folders, beyond the counts in the table: each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- none
