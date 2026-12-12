# Review of MacdonaldParkingFunctions (pull request #5348 at 3c7cd8b)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The folder is unchanged since the previous review of this head; this round read the pull request's title and description against the head, and they now describe the change correctly: a new roadmap folder (README, `Suggested.lean`, `metadata.toml`), no roadmap on main revised, and a last commit that alters one README sentence. The Garsia–Haiman–Tesler locators still could not be read; that, a licence question and a credit question are left to the human reviewers.

## Previous findings

- R (none) — the previous review, of this same head, carried no finding.
- C01 — repaired: the description now opens "Adds the new MacdonaldParkingFunctions roadmap folder (README, Suggested.lean and metadata.toml) … it revises no roadmap on main", before the account of the last commit.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `parkingPolynomial_two` (cited by the description's "ordinary parking-function specialization"; no statement changed) | n=2, both area sequences | a=(0,0): any word, one attack (0,1): `Σx_i²+(1+q)Σ_{i<j}x_ix_j`; a=(0,1): w₁<w₀ forced, no attack, area 1: `t·Σ_{i<j}x_ix_j`; sum `Σx_i²+(1+q+t)Σ_{i<j}x_ix_j` | equals the stated right side | none |
| `parkingPolynomial_qt_symm` at n=1, 2 | swap of q and t on the values above | n=1: `Σx_i`, no q or t; n=2: coefficient `1+q+t` fixed by the swap | holds | none |
| Description: "Adds the new … folder (README, Suggested.lean and metadata.toml) … revises no roadmap on main" | diff of the head against the merge base | three files added, 527+83+1 lines, 0 deletions; no file changed outside the folder | true | none |
| Description: "consumes the existing symmetric-function, Schur–Weyl, Macdonald, DAHA and finite-combinatorics suppliers" | the README's table of inputs | SymmetricFunctions, RepresentationTheory/SchurWeyl §7.5, MacdonaldPolynomials, DoubleAffineHeckeAlgebras, DAHAQuantumInvariants §1.2, Mathlib | true | none |
| Description: latest change "README only … Suggested.lean and metadata remain unchanged" | diff of the last commit | one README line: "It does not change…" → "Neither changes the rule that a bracket fixes the outer F coefficients."; other files identical | true | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `3c7cd8b`.

- Changed passages: none in the folder (0 lines since the previous review); no changed section cites another roadmap, so there is no table of supplier citations this round.
- Seeded sample (§§1.1, 1.2, 2.1, 2.1a, 2.2, 2.3): untouched; nothing to check again.
- Pull request text: title and four paragraphs of the description read against the head; five claims checked (rows above); the CI link was not opened.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: four `sorry` warnings (lines 58, 63, 68, 76), nothing else.
- Automatic checks: every check passed; the bare `import Mathlib` is noted and not raised.
- Supplier folders confirmed on main: SymmetricFunctions, MacdonaldPolynomials, DoubleAffineHeckeAlgebras, DAHAQuantumInvariants, SchemeAndStackFoundations; no cross-roadmap citation of the README is unresolved.
- Overlap check: read MacdonaldPolynomials, DAHAQuantumInvariants, FiniteGelfandPairsAndZonalPolynomials, SymmetricFunctions, DoubleAffineHeckeAlgebras; shared object `J_μ`, owner DAHAQuantumInvariants §1.2, cited; `Htilde_μ`, nabla, the parking carriers and the shuffle theorems are owned here only. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 0 passages changed, so none compared; largest share Carlsson–Mellit, as in the previous review; no layer added, removed or reordered, so the contents were not compared again. GHT could not be read.

Research link: The endpoint is the compositional shuffle theorem of Carlsson–Mellit (2018), conjectured by Haglund–Morse–Zabrocki (2012), refining the shuffle formula of Haglund–Haiman–Loehr–Remmel–Ulyanov (2005) for the diagonal coinvariant character of Haiman (2002); rests on the README and on Carlsson–Mellit §§1–2.

## Not verifiable

- Garsia–Haiman–Tesler, SLC B42m: the printed pages (pp. 1–2 for (I.1), p. 9 for (1.8)) and what (I.1), (1.8), (I.7)–(I.8), (1.10), (1.12), Propositions 1.4–1.5 and Theorems 1.2, 2.1 and 4.2 state. The sources service does not classify the journal's host and finds otherwise only a paywalled copy (untouched by this change).
- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Ch. VI, p. 362, Example 2: no legal copy readable here (untouched by this change).
- The description's statement that the build succeeded in CI: the linked run was not opened; the local elaboration of `Suggested.lean` succeeds.

## Source issues

- none

## For the human reviewers

- Licence: Garsia–Haiman–Tesler is cited from the Séminaire Lotharingien de Combinatoire site (README, Sources and credits); the sources service does not classify that host, so its locators, including printed pp. 1–2 and p. 9, are unchecked.
- Not tested: Macdonald, Ch. VI, p. 362, Example 2 (README line 344) could not be read; the one-row coefficient was checked by computation for n=2 only.
- Credit: the README's authorship paragraph (end of Sources and credits, line 525) names a drafting tool beside the author; whether that line stays is for the project to decide.
