# Review of RulerAndCompassConstructions (pull request #7032 at f094abb)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of 0 changed lines; the round reads the pull request's title and description against the head. Every sentence of the description was checked against the two folders of the change and stands, and the omission the previous review reported (the Escofier locators) is now listed. There is one small correction (three qualifiers added to the proof route of 2.2 are not in the description's list of differences from Layer 6) and one format note carried over, neither blocking. Escofier and Stewart remain unreadable, and the human reviewers still have the licence question on the prior formalisation.

## C01 — The description's list of differences from Layer 6 leaves out three qualifiers that the proof route of 2.2 gained

The description says the four sections were "compared with Layer 6 word by word" and that, apart from ids and headings, "the differences are the corrections listed above". A word-by-word comparison of Layer 6 of `SolvingPolynomialEquationsByRadicals` on main with Layers 1 and 2 at this head shows three differences in the proof route of 2.2 (README lines 151–153) that the list does not name: `φ` is multiplicative "on coprime factors" (main: "`φ` is multiplicative"); `φ(pᵉ) = p^{e−1}(p − 1)` "for `e ≥ 1`" (main: no condition); and "an odd prime `2ʲ + 1`" has `j` a power of `2` (main: "a prime `2ʲ + 1`"). Each is a correction and not a rewording: `φ(4) = 2 ≠ φ(2)φ(2) = 1`; at `e = 0` the formula gives `p − 1` in natural-number arithmetic, not `φ(1) = 1`; and `2 = 2⁰ + 1` is a prime with `j = 0`, not a power of `2`. Every other difference the comparison shows is in the list.

Extend the bullet on the proof route of 2.2, for example: "…and its criterion reads 'every `eᵢ = 1`' where Layer 6 reads 'every odd `eᵢ = 1`', which admits `n = 9`; it also says that `φ` is multiplicative on coprime factors, that the prime-power formula is for `e ≥ 1`, and that the prime `2ʲ + 1` is odd."

## N01 — One line of the README runs to 147 characters

The line of 1.1 that carries "from an arbitrary starting set, here `{0, 1}`" (line 34) is not wrapped; the rest of the file is wrapped at 100. Carried over from the previous review; the folder has not changed since.

## Previous findings

- none: the previous report, of this same head, raised no finding. Its small correction (the Escofier locators missing from the description's list) is repaired: the list now has a bullet giving the page ranges, §5.5(2) and both statements of setting. Its format note stands as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 proof route, "multiplicative on coprime factors" (description, C01) | `(2, 2)`, `(3, 5)` | `φ(4) = 2`, `φ(2)φ(2) = 1`; `φ(15) = 8 = 2·4` | qualifier needed; README has it, description's list does not | C01 |
| 2.2 proof route, `φ(pᵉ)` "for `e ≥ 1`" | `p = 3`, `e = 0, 1, 2` | formula in `ℕ`: `2, 2, 6`; `φ`: `1, 2, 6` | fails at `e = 0` only; matches `Nat.totient_prime_pow` (`0 < n`) | C01 |
| 2.2 proof route, "an odd prime `2ʲ + 1`" | `j = 0, 1, 2, 3, 4` | `2, 3, 5, 9, 17`; `j = 0` prime, `0` not a power of `2` | "odd" needed; `Nat.pow_of_pow_add_prime` asks `n ≠ 0` | C01 |
| description: Layer 6's "every odd `eᵢ = 1`" admits `n = 9` | `n = 9 = 3²`, `n = 15` | `e = 2` is even, so the old wording puts no condition on it; `φ(9) = 6`, not a power of `2`; `φ(15) = 8` | description's sentence true | none |
| description: 2.1 drops "finite", "which the degree forces" | `k = 0`; an infinite extension | `finrank = 2⁰ = 1 > 0`; `Module.finrank` of an infinite-dimensional space is `0 ≠ 2ᵏ` | sentence true; `[FiniteDimensional ℚ L]` absent at Lean line 111–112 | none |
| description: first Check of 2.2 keeps the list in `[3, 40]` | all `n` in `[3, 40]` | `φ(n)` a power of `2` for 16 values: `3, 4, 5, 6, 8, 10, 12, 15, 16, 17, 20, 24, 30, 32, 34, 40`; e.g. `φ(7) = 6`, `φ(25) = 20`, `φ(35) = 24` | list agrees; count to `100000` absent at head | none |

The rows for the untouched statements stand as in the previous review, of `f094abb`.

- Folder change since the previous review: 0 lines. Nothing changed outside the two folders the pull request owns.
- Description against the head, sentence by sentence: the section table (6.1–6.4 to 1.1, 1.2, 2.1, 2.2); the seven correction bullets (each located at README lines 34, 43–44, 72–77, 100–105, 125–127, 150–159, 182–189, 211–213 and Lean lines 52, 81–82, 88–92, 99, 111–112, 148–154); two definitions, six targets, one derived statement, six imports, topic `math.NT`; in `SolvingPolynomialEquationsByRadicals`, each removal the description lists is in the diff against main, six imports and nine declarations leave its Lean file, the Multiquadratic contract stays, Layers 5 and 7 are adjacent and no id 6 is reused, and the only changes in the remaining layers are the Escofier citations of 2.2, 5.2 and 5.3. All stand; C01 is the one omission.
- "No other roadmap … cites 6.1–6.4": searched main and the open heads for constructibility, Gauss–Wantzel and citations of the old roadmap; the only citation of it elsewhere is of its 7.2, from PolynomialsOverFiniteFields.
- Word-by-word comparison made: Layer 6 on main against Layers 1 and 2 at the head, and the nine Lean declarations; differences are ids, headings, Dependencies, the listed corrections and the three qualifiers of C01.
- Elaboration of `TauCetiRoadmap/RulerAndCompassConstructions/Suggested.lean`: six `declaration uses 'sorry'` warnings (lines 83, 93, 100, 111, 119, 128), nothing else; the seven `#check` lines print their declarations (`Nat.totient_prime_pow` with `0 < n`, `Nat.totient_mul` with `m.Coprime n`, `Nat.pow_of_pow_add_prime` with `n ≠ 0`).
- Automatic checks: all passed on this head. Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Source locators checked against the text: none this round (no locator changed).
- Cross-roadmap citations resolved: no section changed; the one citation is below.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope; supplier contracts | Multiquadratic, Layer 0 | yes (Completed) | yes: multiquadratic fields with radicands in the base | unchanged passage; boundary only, no *Needs:* edge |

Overlap check: read SolvingPolynomialEquationsByRadicals (at this head, Layer 6 removed) and Multiquadratic (Completed); PolynomialGaloisGroupsPartIII (open) as read in the earlier reviews, and its README at its present head names neither constructibility nor the old roadmap; constructibility is owned by this roadmap alone; Multiquadratic owns fields with radicands in the base, not restated here.

Source independence: changed passages only: no passage of the folder changed, 0 passages compared with 0 sources; largest share Stewart, 15 of 27 locators, text not readable; arrangement not compared again (no layer added, removed or reordered).

Research link: Gauss–Wantzel is the constructibility part of Gauss's cyclotomy (Disquisitiones Arithmeticae, 1801, last section), the origin of cyclotomic fields; this rests on a source I read, Milne FT, Notes after Remark 5.13, not on the README.

Scope: mainstream mathematics — classical Galois theory; headline targets in Stewart, *Galois Theory*, 4th ed., Chapman and Hall/CRC, 2015, and Escofier, *Galois Theory*, GTM 204, Springer, 2001; publishers verified from the Crossref records of DOIs 10.1201/b18187 and 10.1007/978-1-4613-0191-2. No cited author or repository owner matches CBirkbeck.

## Not verifiable

- Escofier, *Galois Theory*, §5.1 pp. 79–80, §5.5 and §5.5(2) pp. 83–84, §5.7 pp. 85–87, and the statements of setting (arbitrary starting set; real coordinates), which the description now repeats: paywalled (Springer), no legal copy found.
- Stewart, *Galois Theory*, 4th ed.: every locator, the term "Pythagorean closure", and the claim that the printed Theorem 20.13 leaves out `3`. No legal open copy.
- The description's sentences that the `Suggested.lean` of `SolvingPolynomialEquationsByRadicals` builds with "the import notices the old file already gave", and that the repository's section, goal, topic and id scripts pass: not run here (the other folder has its own review).
- The description's sentence that the second pull request "moves the rest and removes the old roadmap": only its README for PolynomialGaloisGroupsPartIII and the list of folders it changes were read at its present head, not its full change.

## Source issues

- **Misprint** in MilneFT at Theorem 3.24, proof, p. 44: the source writes the smaller field `Eᵢ` as the larger `Eᵢ₋₁` with a square root adjoined; it should be `Eᵢ₋₁ = Eᵢ[√aᵢ]` with `aᵢ ∈ Eᵢ`; affects nothing.
- **Gap** in MilneFT at Theorem 5.12, proof, p. 67: the source applies 1.38 and 3.24, stated for real numbers and subfields of `ℝ`, directly to `ζ = e^{2πi/n}`; it should apply them to `cos(2π/n)` and `ℚ[cos 2π/n]`; affects the proof.

## For the human reviewers

- Decision on Layer 6 of `SolvingPolynomialEquationsByRadicals`: applied at this head. 6.1–6.4 are 1.1, 1.2, 2.1, 2.2 here; the old roadmap loses Layer 6 with its entries and nine declarations, and its other layers keep their numbers.
- Licence: `constructibleField` (body) and `Nat.totient_eq_two_pow_iff` (name, binders `k`, `s`, `m`, statement) agree with lean-POLY, `POLY/Galois/Constructible.lean` (Apache-2.0), which the README's *Prior formalization* section credits.
- Not tested: Stewart (15 of 27 locators) and Escofier could not be read legally, so wording and arrangement were not compared against them, and the Escofier page ranges are unverified.
