# Review of SchnirelmannDensityAndAdditiveBases (pull request #6473 at 84c1ad5)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The six changed lines rewrite the "Prior work" entry on Mann's theorem in the timeless form the previous review suggested, and the description now agrees with the README on that entry; both earlier remarks are repaired and the repair introduces nothing new. Two points remain for the human reviewers, unchanged: Nathanson's book could not be read, and the Lean file was not compared with the author's own public formalisation.

## Previous findings

- C01 — repaired: the description now reads "The README lists it under Prior work. It is not a supplier: 3.2 and 3.3 are stated independently of it", which is what the README's "Prior work" section says.
- N01 — repaired: README lines 498–500 now read "A proof of Mann's theorem has been proposed to Mathlib under the title … It is not a supplier: the targets are 3.2 and 3.3 as stated here", with no number and no sentence about the future.

## Verified sound

The changed passage ("Prior work", README lines 498–500) cites no other roadmap, so there is no new row for the table of supplier citations; the one supplier citation of the roadmap (4.1 to SieveMethodsAndPrimePatterns §1.6) is untouched and stands as in the previous review.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.2 Mann's theorem (cited by the changed entry) | `A = B = {0} ∪ {n ≡ 1 mod 3}`; `A = B = {0,1}` | `σ(A)=1/3` (inf at `n=3`); `A+B` = non-multiples of 3 and 0, `σ=2/3 = min(1, 2/3)`. Second: `σ=0`, bound `0 ≤ σ({0,1,2}) = 0` | holds, with equality | none |
| 3.3 order of a basis and sharpness (cited by the changed entry) | `A = {0} ∪ {1 mod 3}`, `h = 3` and `h = 2` | `3σ = 1`: `3•A` has residues 0, 1, 2 with `3 = 1+1+1`, so `= ℕ`; `2•A`: residue 0 only from `0+0`, so `3 ∉ 2•A` | holds; order 3 is sharp at density 1/3 | none |

The rows for the untouched statements stand as in the previous review, of `2aa6108`.

- The changed sentence checked against the facts: the Mathlib proposal with the quoted title exists and is open; the pinned Mathlib does not prove Mann's theorem (`Mathlib/Combinatorics/Schnirelmann.lean` lists it in its TODO), so 3.2 and 3.3 remain targets and "not a supplier" is right.
- Residue of the old wording: no pull-request number and no "if it is merged" remains in `README.md` or `Suggested.lean`.
- The pull request's text against this head: adds a new roadmap (three files, as it says); 25 `sorry` warnings, as it says; no change outside the folder, as it says; the paragraph on the Mathlib proposal agrees with the README. Nothing to correct.
- Elaboration: `Suggested.lean` elaborates, 25 `sorry` warnings and nothing else (the file did not change since `2aa6108`).
- Dependency check: `depcheck: 39 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head.
- Scope, made in full (the previous report carried no `Scope:` line). Field: additive number theory. Published: venues read in the bibliography of Nathanson's arXiv paper (entries [1], [5], [26], [33] and Mann's 1942 article) and they agree with the README's References. Personal mathematics: the pull request's author owns the repository named under "Prior work"; no statement, notion or constant rests on it, each headline is a classical theorem with a refereed source. Fit: the lowest rung is Mathlib's `schnirelmannDensity` file, whose TODO names Schnirelmann's and Mann's theorems; the sieve input is a section of a roadmap on main.

Overlap check: read CircleMethodThreePrimes (on main and its open revision), SieveMethodsAndPrimePatterns; nothing shared (the three-primes theorem is owned by the former, the sieve bound for `r(n)` by the latter and cited from §1.6).

Source independence: changed passages only: 1 passage (the "Prior work" entry) compared with 1 source (Nathanson's arXiv paper), none shared; it cites no source text. Largest share Nathanson's *Classical Bases*, 9 of 15 locators in the layers, text and table of contents not readable; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline targets are Schnirelmann (1933), Mann (1942) and Dyson (1945); Nathanson's 2024 exposition (arXiv:2407.12253, read) places them at the origin of the Dyson transform and Kneser's theorems, and 4.5 is Nathanson (1987) as the README cites it. Rests on the README and that paper.

Scope: mainstream mathematics — Schnirelmann, Math. Annalen 107 (1933); Mann, Annals of Math. 43 (1942); Artin–Scherk, Annals of Math. 44 (1943); Dyson, J. London Math. Soc. 20 (1945); Nathanson, Classical Bases, Springer 1996. Venues verified in the bibliography of Nathanson's arXiv:2407.12253v4, read.

## Not verifiable

- Nathanson, *Additive Number Theory: The Classical Bases*, Chapter 7 (cited in 1.2, 1.3 and 4.3–4.6): paywalled, no legal copy found; unchanged from the previous review, and the changed passage does not cite it.
- Nathanson, *A generalization of the Goldbach-Shnirel'man theorem* (1987): not readable; cited by the README only through the book.
- Schnirelmann (1933), Mann (1942), Artin–Scherk (1943), Dyson (1945): listed as originals without locators; not opened.

## Source issues

- **Misprint** in Nathanson, *Additive number theory and the Dyson transform* (arXiv:2407.12253v4) at §3, definition of a Dyson triple, condition (ii), and proof of Corollary 2, printed pp. 6–7: the source says the index `ℓ` runs over `1, …, n − 1`; it should be `1, …, h − 1`, as in its equation (7); affects nothing.
- **Misprint** in Nathanson, *Additive number theory and the Dyson transform* (arXiv:2407.12253v4) at the proof of Theorem 2, printed p. 4: the source says `B(M) ≥ βm`; it should be `B(m) ≥ βm`; affects nothing.

## For the human reviewers

- **Not tested.** Nathanson's *Classical Bases* carries the largest share of the locators (9 of 15 in the layers) and could not be read: wording and arrangement were not compared with it.
- **Licence.** README line 494 names the author's own repository `sthubbar/goldbach-lean` (Apache 2.0) with Lean proofs of the same theorems; `Suggested.lean` was not compared with it, nor with the open Mathlib proposal named under "Prior work".
