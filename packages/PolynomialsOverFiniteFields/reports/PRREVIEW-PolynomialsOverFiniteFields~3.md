# Review of PolynomialsOverFiniteFields (pull request #7045 at 8ddf6af)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `7b4b437`. Accepted. The one changed sentence, in *Scope and ownership*, now places the density of factorization patterns modulo primes at PolynomialGaloisGroupsPartIII 7.2. At this head, 7.2 states that theorem exactly as SolvingPolynomialEquationsByRadicals 7.2 did at the merge base, and no other roadmap on main or at an open head still cites the old roadmap. The previous review left nothing to repair, and the dependency check and the elaboration are clean. There is one small correction, in text the change does not touch, so it does not block: 3.3 relies on a Tau Ceti declaration that has been renamed and moved at the pin. One question is left for the human reviewers: the pull request deletes the roadmap SolvingPolynomialEquationsByRadicals, and none of the folder reviews covers that deletion.

## C01 — Untouched text: 3.3, the Layer 3 *Dependencies*, *From Tau Ceti* and the docstring of `isPermutationPolynomial_dickson_iff` name a Tau Ceti declaration and file that the pin does not have

This text is unchanged by the pull request, so the correction belongs in a separate pull request. An implementer of the Dickson criterion who looks for `Polynomial.dickson_one_eval₂_add` in `TauCeti/Algebra/Polynomial/Dickson.lean` will find neither the declaration nor the file. Both are named in the *Needs:* of 3.3 (README line 405), the Layer 3 *Dependencies* (line 445), the contract under *From Tau Ceti* (lines 802–804) and `Suggested.lean` line 336. At the Tau Ceti pin `f98bd9c3` the identity is `Polynomial.dickson_one_eval_add`, in `TauCeti/RingTheory/Polynomial/Dickson.lean`. It is stated inside one commutative ring: if `x * y = a` then `(dickson 1 a n).eval (x + y) = x ^ n + y ^ n`. No ring homomorphism is involved, so the contract's mapped form describes no declaration at the pin.

The route of 3.3 still works. Mathlib's `Polynomial.map_dickson` (`map f (dickson k a n) = dickson k (f a) n`) carries `D_k(X, a)` from `𝔽_q` to `𝔽_{q²}`, where the pinned identity applies to `y` and `a/y`. The repair: name `Polynomial.dickson_one_eval_add` and its file in the four places; add `Polynomial.map_dickson` to the Mathlib needs of 3.3; and restate the contract in the single-ring form.

## Verified sound

The diff changes no statement. The rows below cover the statement the changed sentence now cites, the statement it names beside it, and the statement C01 touches.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed sentence → PolynomialGaloisGroupsPartIII 7.2 | old 7.2 (merge base) against new 7.2 (head) | statement, Checks and route identical; only the *Needs:* line differs (`7.1` → `§7.1`, the citation form of NumberFieldArithmetic 3.10) | pointer correct | none |
| PolynomialGaloisGroupsPartIII 7.2, `X² + 1` | `p ≡ 1, 3 mod 4`; `p = 2` | `S₂`: types `(1,1)`, `(2)` at `1/2` each; Dirichlet densities `1/2`, `1/2`; at `p = 2`, `(X+1)²` is inseparable and excluded | holds | none |
| PolynomialGaloisGroupsPartIII 7.2, `X³ − 2` | `p = 5, 7, 31` | `S₃` proportions `1/6, 1/2, 1/3`; mod 5 `(X−3)(X²+3X+4)`, discriminant `3` non-square → `(1,2)`; mod 7 → `(3)`; `4³ ≡ 2` mod 31 → `(1,1,1)` | holds | none |
| PolynomialGaloisGroupsPartIII 7.2, reducible `f` | `f = X(X − 1)` | trivial group, type `(1,1)`, proportion `1`; every `p`: separable, degrees `(1,1)`, proportion `1` | holds | none |
| 6.1, named next to the changed sentence | `(X²+X+1)(X³+X+1)` over `𝔽₂`; `X²+1` over `𝔽₃`, `𝔽₅`; `f = 0` | `lcm(2,3) = 6`; `−1` non-square mod 3 → `2`; `(X−2)(X−3)` mod 5 → `1`; `f = 0`: empty `lcm = 1`, trivial group | holds | none |
| 6.1 against 7.2 | `X³ − 2` mod 5 and mod 7 | factor degrees `(1,2)`, `(3)`; Frobenius orders `2`, `3`, equal to the `lcm` of 6.1 | agree | none |
| 3.3 Dickson criterion (C01) | `D₃(X,1)` on `𝔽₅`; `D₅(X,1)` on `𝔽₃`; pinned identity in `ℤ` | values `0,3,2,3,2`, `gcd(3,24) = 3`; `X⁵+X³+2X` gives `0,1,2`, `gcd(5,8) = 1`; `D₂(X,6)` at `2+3`: `25−12 = 13 = 4+9` | criterion holds; the pinned identity serves after `map_dickson` | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| *Scope and ownership*, last bullet of *Not owned here* (line 763) | PolynomialGaloisGroupsPartIII 7.2 | yes, at this head: "7.2 The Frobenius density theorem", `tendsto_card_primes_factorDegrees` | yes: the density of factorization patterns modulo `p` of a monic `f ∈ ℤ[X]`, separable over `ℚ` | a scope pointer, not a supplier; Part III names 6.1 back in its *Scope* and under *Named, not used* |

- Previous review of this roadmap: no finding, small correction or format note, so nothing was left to repair.
- Step 0: the change adds no section, target or source, so it passes without further checks. The pull request's author matches no cited author or repository owner (lean-POLY is the original roadmap author's).
- Library declarations opened at the pin: `Polynomial.dickson_one_eval_add` (`TauCeti/RingTheory/Polynomial/Dickson.lean`), `Polynomial.map_dickson` (`Mathlib/RingTheory/Polynomial/Dickson.lean`), `TauCeti.FiniteField.sum_pow_of_lt`, `Polynomial.monicIrreduciblesOfDegree`, `TauCeti.NumberField.fullCycleType_galActionHom_restrict_eq_factorDegrees`; `TauCeti/FieldTheory/GaloisGroups/FrobeniusOrbits.lean` exists. `Polynomial.dickson_one_eval₂_add` and `TauCeti/Algebra/Polynomial/Dickson.lean` do not exist.
- Citations of the deleted roadmap: none in this head outside the generated top-level list; on main, only this README (the line repointed here); at the open heads, only #5417's copy of main's line 763. #5417 changes only this roadmap's `metadata.toml` (one line) and merges cleanly with this head.
- Dependency check: `depcheck: 39 roadmaps, 129 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration of `Suggested.lean`: 37 `sorry` warnings, no error and no other warning. No declaration changed, so the elaborated signatures (none lost a binder) were not re-probed.
- Pull request text against the folder's change: "The one citation of the old roadmap elsewhere, in `PolynomialsOverFiniteFields`, points at 7.2" is true at this head.

Overlap check: read FactorizationStatisticsOfRandomPolynomials (open; it consumes 1.2 only) and PolynomialGaloisGroupsPartIII (this head; it names 6.1 and does not use it). FactorizationOfPolynomials, PolynomialDecompositionAndRittTheory and CharacterSumsOverFiniteFields (main) still name this roadmap as owner of the density bound, the order of a polynomial and the 3.3 criterion. The change shares no object with any of them.

Source independence: changed passages only; 1 passage compared (the changed sentence), with 0 sources, since it cites none. The largest share of the README's citations is Lidl–Niederreiter, 49 of the 54 source names in the text before the references. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: 6.1 is the finite-field fact beside the Frobenius density theorem, PolynomialGaloisGroupsPartIII 7.2 (Chebotarev; Stevenhagen–Lenstra 1996, as cited there). 1.2 is consumed by FactorizationStatisticsOfRandomPolynomials 3.1. The README names exceptional polynomials and Carlitz's conjecture as beyond it, without authors. This rests on the README and the cited roadmaps.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets rest on Lidl–Niederreiter, *Finite Fields*, 2nd ed., Cambridge University Press 1997; von zur Gathen–Gerhard, *Modern Computer Algebra*, 3rd ed., Cambridge University Press 2013; and Lang, *Algebra*, Springer GTM 211, 2002. Publishers confirmed by DOI resolution.

## Not verifiable

- The seeded sample (1.1 to 6.1) lies in text the change neither touches nor affects, so its locators were not re-read. They are in Lidl–Niederreiter, von zur Gathen–Gerhard, Lang, Prasolov and Pohst–Zassenhaus; as in the previous review, no legal copy is recorded or known.
- 6.1's locators (Lang, Chapter V, Theorem 5.5; Prasolov, Theorem 5.4.5; Pohst–Zassenhaus, (9.40)), which sit next to the changed sentence: no legal copy (Springer and Cambridge University Press books).

Automatic checks set aside as false positives:
- The rule asking for `[Finite K]` rather than `[Fintype K]` flagged the variable line of the last section of Layer 3 in `Suggested.lean`. Its three statements sum over `K` or use `quadraticChar`, and both need `Fintype`.
- The rule that nothing outside the reviewed folders changes flagged the three files of SolvingPolynomialEquationsByRadicals. The pull request deletes them as the counterpart of the sections it moves into PolynomialGaloisGroupsPartIII and RulerAndCompassConstructions; keeping them would give every moved section two owners. Whether to retire that roadmap goes to the human reviewers.

## Source issues

- none

## For the human reviewers

- **Deleted roadmap.** The pull request deletes `TauCetiRoadmap/SolvingPolynomialEquationsByRadicals/` (on main since 2026-12-16), and no folder review covers it. A maintainer asked for the split on #4777; its 5.1 and 5.4 are not carried.
- **Not tested.** Lidl–Niederreiter carries 49 of the README's 54 source names. Its text was not read, so wording and arrangement were not compared with it; the changed sentence cites no source.
- **Licence.** Unchanged by this pull request: *Prior formalization* names lean-POLY (Apache-2.0), by the roadmap's original author, which shares declaration names with `Suggested.lean`.
