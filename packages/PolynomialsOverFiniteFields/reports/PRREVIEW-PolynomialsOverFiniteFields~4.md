# Review of PolynomialsOverFiniteFields (pull request #7045 at bf967db)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `7b4b437`. Accepted, with no finding. The one changed sentence, in *Scope and ownership*, places the density of factorization patterns modulo primes at PolynomialGaloisGroupsPartIII 7.2; at this head that section states the theorem word for word as 7.2 of SolvingPolynomialEquationsByRadicals did at the merge base, and the folder is unchanged since the head the previous review read. There is one small correction, in text the change does not touch (3.3 names a Tau Ceti declaration and file that the pin does not have), and no format note. Nothing is left for a human to decide beyond the decision already recorded on the dissolved roadmap, which this head applies.

## C01 — Untouched text: 3.3, the Layer 3 *Dependencies*, *From Tau Ceti* and the docstring of `isPermutationPolynomial_dickson_iff` name a Tau Ceti declaration and file that the pin does not have

This text is unchanged by the pull request, so the correction belongs in a separate pull request (another open pull request, of small corrections to fifteen roadmaps, already makes it). An implementer of the Dickson criterion who looks for `Polynomial.dickson_one_eval₂_add` in `TauCeti/Algebra/Polynomial/Dickson.lean` finds neither: the *Needs:* of 3.3 (README line 405), the Layer 3 *Dependencies*, the contract under *From Tau Ceti* (line 802) and `Suggested.lean` line 336 name them, while the pinned Tau Ceti has `Polynomial.dickson_one_eval_add` in `TauCeti/RingTheory/Polynomial/Dickson.lean`, stated inside one commutative ring: if `x * y = a` then `(dickson 1 a n).eval (x + y) = x ^ n + y ^ n`. No ring homomorphism occurs in it, so the contract's mapped form describes no declaration at the pin.

The route of 3.3 still works: Mathlib's `Polynomial.map_dickson` carries `D_k(X, a)` from `𝔽_q` to `𝔽_{q²}`, where the pinned identity applies to `y` and `a/y`. The repair is to name `Polynomial.dickson_one_eval_add` and its file in the four places, add `Polynomial.map_dickson` to the Mathlib needs of 3.3, and state the contract in the single-ring form.

## Previous findings

- The previous review of this folder raised no finding. Its one small correction (C01 above) is in untouched text and stands unchanged, as expected: this pull request is not asked to repair it.

## Verified sound

The diff changes no statement. The rows cover the statement the changed sentence cites, the statement it names beside it, and the statement C01 touches.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed sentence → PolynomialGaloisGroupsPartIII 7.2 | 7.2 at the merge base (old roadmap) against 7.2 at this head | texts identical except the *Needs:* line (`7.1` → `§7.1`; `[Number field arithmetic] 3.10` → `NumberFieldArithmetic §3.10`) | pointer correct | none |
| PolynomialGaloisGroupsPartIII 7.2, `X² + 1` | `p ≡ 1, 3 mod 4`; `p = 2` | group of order 2: types `(1,1)`, `(2)`, proportion `1/2` each; prime densities `1/2`, `1/2`; `p = 2` gives `(X+1)²`, not separable, excluded | holds | none |
| PolynomialGaloisGroupsPartIII 7.2, `X³ − 2` | `p = 5, 7, 31` | `S₃`: `1/6, 1/2, 1/3`; mod 5 `(X−3)(X²+3X+4)` → `(1,2)`; mod 7 cubes are `0, ±1`, no root → `(3)`; `4³ = 64 ≡ 2` mod 31 and `31 ≡ 1 mod 3` → `(1,1,1)` | holds | none |
| PolynomialGaloisGroupsPartIII 7.2, reducible `f` | `f = X(X − 1)` | trivial group, type `(1,1)`, proportion `1`; every `p`: separable, degrees `(1,1)`, proportion `1` | holds | none |
| 6.1, named next to the changed sentence | `(X²+X+1)(X³+X+1)` over `𝔽₂`; `X²+1` over `𝔽₃`, `𝔽₅` | `lcm(2,3) = 6`; `−1` non-square mod 3 → order `2`; `(X−2)(X−3)` mod 5 → order `1` | holds | none |
| 6.1 against 7.2 | `X³ − 2` mod 5, mod 7 | factor degrees `(1,2)`, `(3)`; Frobenius orders `2`, `3` = the `lcm` of 6.1 | agree | none |
| 3.3 Dickson criterion (C01) | `D₃(X,1) = X³ − 3X` on `𝔽₅`; pinned identity over `ℤ` | values `0,3,2,3,2` at `0..4`, not a permutation, `gcd(3,24) = 3`; `D₂(X,6)` at `2+3`: `25 − 12 = 13 = 4 + 9` | criterion holds; pinned identity is the single-ring form | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| *Scope and ownership*, last bullet of *Not owned here* (line 763) | PolynomialGaloisGroupsPartIII 7.2 | yes, at this head: "7.2 The Frobenius density theorem", with `tendsto_card_primes_factorDegrees` in its `Suggested.lean` | yes: the density of factorization patterns modulo `p` of a monic `f ∈ ℤ[X]` separable over `ℚ` | a scope pointer, not a supplier; Part III names 6.1 back in its Scope without using it |

- Folder against the head of the previous review: no difference; since that head the pull request changed only PolynomialGaloisGroupsPartIII (a Scope bullet on Multiquadratic and its link, 3 lines) and RulerAndCompassConstructions.
- Library declarations opened at the pin: `Polynomial.dickson_one_eval_add` (`TauCeti/RingTheory/Polynomial/Dickson.lean`) exists; `Polynomial.dickson_one_eval₂_add` and `TauCeti/Algebra/Polynomial/Dickson.lean` do not.
- Citations of the dissolved roadmap at this head: none in any roadmap file; only the generated top-level list and two issue-template dropdowns name it, as the description says.
- Dependency check: `depcheck: 40 roadmaps, 132 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration of `Suggested.lean`: 37 `declaration uses 'sorry'` warnings, no error, no other warning. No declaration changed, so the signatures were not re-probed and no one-tactic probe was repeated.
- Pull request text: "The one citation of the old roadmap elsewhere, in `PolynomialsOverFiniteFields`, points at 7.2" is true at this head; the folder's change (one sentence, no section, target or declaration) is described.
- Record against the merge base: 6 layers, none removed, retitled or added; no heading or Lean declaration removed.

Overlap check: read FactorizationStatisticsOfRandomPolynomials (open; consumes 1.2 only), PolynomialGaloisGroupsPartIII (this head; names 6.1, does not use it), FactorizationOfPolynomials, PolynomialDecompositionAndRittTheory and CharacterSumsOverFiniteFields (main); nothing shared with what the change touches. The two other open pull requests that change this folder merge cleanly with this head.

Source independence: changed passages only; 1 passage compared (the changed sentence), with 0 sources, since it cites none. The largest share of the README's source names is Lidl–Niederreiter, whose text was not read. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: 6.1 is the finite-field statement beside the Frobenius density theorem, PolynomialGaloisGroupsPartIII 7.2 (Chebotarev; Stevenhagen–Lenstra 1996, as cited there); 1.2 is consumed by FactorizationStatisticsOfRandomPolynomials. Rests on the README and the cited roadmaps.

Scope: mainstream mathematics — the change adds no section, target or source, so the check was not repeated. The headline targets rest on Lidl–Niederreiter, *Finite Fields*, 2nd ed., Cambridge University Press 1997; von zur Gathen–Gerhard, *Modern Computer Algebra*, Cambridge University Press 2013; Lang, *Algebra*, Springer 2002, as verified in the previous review by DOI resolution.

## Not verifiable

- The seeded sample (1.1 to 6.1) lies in text the change neither touches nor affects; its locators are in Lidl–Niederreiter, von zur Gathen–Gerhard, Lang, Prasolov and Pohst–Zassenhaus, of which no legal copy is recorded, so they were not read.

Automatic checks set aside as false positives:
- The rule asking for `[Finite K]` rather than `[Fintype K]` beside a field flagged the variable line of the last section of Layer 3 in `Suggested.lean`: its statements sum over `K` or use the quadratic character, which need `Fintype`; the text is untouched.
- The rule that nothing changes outside the pull request's roadmap folders flagged the three deleted files of SolvingPolynomialEquationsByRadicals: the human reviewers decided that removal.

## Source issues

- none

## For the human reviewers

- The decision to dissolve SolvingPolynomialEquationsByRadicals was applied: this folder's one change repoints its citation of the old 7.2 to PolynomialGaloisGroupsPartIII 7.2, and nothing beyond it.
- **Not tested.** Lidl–Niederreiter carries most of the README's locators and its text could not be read; the changed sentence cites no source.
