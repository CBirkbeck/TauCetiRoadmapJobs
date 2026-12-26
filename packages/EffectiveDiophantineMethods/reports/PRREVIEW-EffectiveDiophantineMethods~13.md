# Review of EffectiveDiophantineMethods (pull request #7885 at 5675703)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review accepted, so this round reads the pull request's title and description against the change and reruns the checks. The description now names every edit of the change (the two new Layer 0 sections, the Scope sentence, the Provenance passage and the new reference), and each of its sentences about §0.12 and §0.13 agrees with the head; the previous small correction is repaired. There is no finding. Accepted with one format note on untouched text, carried from the previous review; nothing is left for a human to decide.

## N01 — Untouched text: README §1.3, proof sketch (line 948): a code span still ends inside "i.e."

The span reads "`…cC·exp(−δX), i.e`. `X < (1/δ)log(cC/μ)`". It would read "`… < cC·exp(−δX)`, i.e. `X < (1/δ)log(cC/μ)`". The pull request does not touch §1.3; this is for a separate change.

## Previous findings

The previous review, of this same head, had no finding, one small correction and one format note.

- C01 — repaired: the description now reads "The other edits name the new sections under Scope and ownership, say in Provenance what the surveyed formalization has of them, and add Milne's course notes to the References."
- N01 — not repaired: line 948 still has "`… cC·exp(−δX), i.e`. `X < …`"; untouched text, carried above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §0.12(b), as the description states it ("killed by every ring homomorphism … product greater than B, is zero") | `ℚ(i)`, `S = {5, 13}`, `P = 65`, `α = 33 + 56i` | `|α| = 65`; `i ↦ 2`: `145 ≡ 0 (5)`; `i ↦ 3`: `201 ≡ 1 (5)`; `i ↦ 8`: `481 = 13·37 ≡ 0`; `i ↦ 5`: `313 ≡ 1 (13)` | true: one homomorphism per prime kills a nonzero `α`; all `d` and `B < P` are needed, as stated |
| §0.12(a), "a form with norms of arbitrary prime ideals" | same `α`, `T` = the two primes found above | `∏N(𝔭) = 5·13 = 65 ≤ N(α) = 33² + 56² = 4225 = ∏B_σ` | consistent with `α ≠ 0` |
| §0.13(c), "a finite system of polynomial identities … proved by finite field computations" | `ℚ`, `x = 1/3`, `g = 3X − 1` and `g = 9X² − 1`, `S = {11}` | `D = 3`, `B = 1/3`; `3·(3·1/3 + 1) = 6 < 11`; `9·(9/9 + 1) = 18 > 11`: second needs larger `P`; `3·4 − 1 = 11 ≡ 0`; `g(x) = 0` | true; each polynomial needs its own inequality, as the section says |
| Description against the change | each sentence against the diff from the merge base | 2 headings added (§§0.12, 0.13), 0 removed; other hunks: Provenance, Scope and ownership, one reference; no fingerprint of an existing unit changes; no Lean declaration changes | every sentence holds; no change left unstated |

The rows of the previous review for the statements of §§0.12–0.13, the Provenance sentence and the Scope sentence stand as in the previous review, of `5675703`.

The changed sections cite no other roadmap on their Needs lines (§0.12 cites §0.6; §0.13 cites §§0.1, 0.4, 0.12; the rest is Mathlib), so the table of supplier citations has no row:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |

- **Source locators.** None new at this head; the 5 Milne locators stand as checked in the previous review. The seeded sample (§§0.1, 1.1, 2.4, 2.27, 3.10, 3.11, 3.15, 4.7, 4.11, 4.15, 5.4, 5.19, 5.23, 6.3, 6.5) lies in text the folder's change since `5675703` (none) does not touch; the README flags no locator as unverified in the pull request's passages.
- **Library declarations.** None added since the previous review; none reopened.
- **Cross-roadmap citations.** None in the pull request's sections. One other open pull request changes this roadmap (a revision specifying braid-computation suppliers); the two heads merge cleanly, so no order is needed.
- **Record.** No layer, item or id removed, renumbered or retitled against the merge base `1fa9a99`; §§0.12–0.13 are new ids at the end of Layer 0. Nothing changes outside the folder; no fingerprint changes; `metadata.toml` has `core = true`.
- **Automatic checks.** All passed. Dependency check: `depcheck: 155 roadmaps, 809 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1fa9a990374e`. Elaboration of `Suggested.lean`: 12 `declaration uses sorry` warnings and nothing else.
- **Not rerun.** The downstream-use check, the one-tactic probe and the `#check` comparison (an incremental re-review; `Suggested.lean` is unchanged since the merge base).
- Filed text: none found.

Overlap check: read ComputationalNumberTheory, DiophantineApproximationAndTranscendence and HeightsRationalPointsAndObstructions (on main; the open revisions that touch them merge cleanly with this change); nothing shared: the vanishing criterion of §0.12 and the pairs of §0.13 have no other owner, and Kummer–Dedekind, the fundamental identity and the house bounds are Mathlib's, cited by name.

Source independence: changed passages only; the folder has no changed passage since `5675703`, so 0 passages compared at this head; the previous review's comparison stands (5 passages with 1 source, Milne, none shared; largest share of the pull request's locators Milne, 5 of 5); arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap's targets are the exact steps behind the solutions of Thue, Thue–Mahler and S-unit equations by Tzanakis and de Weger (1989, 1992) and de Weger (1989), with Matveev's and Yu's bounds; §§0.12–0.13 add an exact identity test in number fields. Rests on the README's Summary and §0.13(c).

Scope: mainstream mathematics — §§0.12–0.13 rest on classical algebraic number theory (norms of ideals, Σef = n, Kummer–Dedekind): Neukirch, Algebraic Number Theory (Springer, Grundlehren 322, 1999), venue read from Mathlib's bibliography at the pin; Milne's course notes (v3.08, 2020, author's page, read) give the locators.

## Filed text

Filed text: none found.

## Not verifiable

- Neukirch was not opened (paywalled); its venue was read from Mathlib's bibliography, and the README cites no locator in it.
- The description's sentence on who wrote and checked the text is not a statement about the change and was not checked.

## Source issues

- none

## For the human reviewers

- none
