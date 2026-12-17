# Review of SolvingPolynomialEquationsByRadicals (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `cb36662`. The change renames two citations, and both new names, `Polynomial.natCard_gal_dvd_factorial_natDegree` and `Polynomial.isSolvable_gal_of_natDegree_le_four`, resolve at the pinned Tau Ceti. The old `TauCeti.`-prefixed names do not resolve, and every other `TauCeti.*` name in the folder resolves under the namespace it is cited with. The statements that cite the two theorems (1.2's comparison, the `n ≤ 4` Check of 5.3, the *Scope* bullet and the Abel–Ruffini docstring) stay true with the hypotheses the pinned declarations carry, and `Suggested.lean` elaborates with `sorry` as its only warning. There are no findings, one small correction (the description's count of changed READMEs is from the earlier commit) and no format notes. Nothing is left for a human to decide.

## C01 — The description counts 14 changed READMEs; at this head the pull request changes 15

A reader of the "Checks run on the branch" paragraph would conclude that the section checks ran on every README the pull request changes. The paragraph reports them "in the 14 changed READMEs", but at this head the pull request changes 15. The fifteenth is this roadmap's README, changed only in the last commit, which renames the two citations. The first commit touches 14 READMEs and only this roadmap's `Suggested.lean`; the last commit adds the README lines. Rerun the section checks at the head and write "in the 15 changed READMEs", or say that this roadmap's README was checked after the others.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 degree bound, comparison with `Polynomial.natCard_gal_dvd_factorial_natDegree` | `X³ − 2`/ℚ; `(X² − s)(X² − t)`/𝔽₂(s,t); `f = 0` | 6 = 3!, \|Gal\| = 6; [L:K] = 4 ∣ 24 but \|Gal\| = 1 ≠ 4; 1 ∣ 0! = 1 | identification needs separability, which the text states | none |
| pinned `Polynomial.natCard_gal_dvd_factorial_natDegree` | `#check @` both names | Polynomial name: any field, any `p`, `Nat.card p.Gal ∣ p.natDegree!`; `TauCeti.` name: unknown identifier | rename correct; no separability hypothesis | none |
| 5.3 Check `n ≤ 4`, characteristic 0 | n = 4 and 5 over ℚ(a); n = 0; n = 2 in characteristic 2 | S₄ ⊳ A₄ ⊳ V₄ ⊳ 1 solvable; S₅ not; empty root set; Artin–Schreier root not radical | characteristic 0 is needed and stated | none |
| pinned `Polynomial.isSolvable_gal_of_natDegree_le_four` | `#check @` both names | `{p} (natDegree ≤ 4) : IsSolvable p.Gal`; `TauCeti.` name: unknown identifier | rename correct; covers the generic polynomial of degree n ≤ 4 | none |
| Abel–Ruffini docstring (rewrapped with the rename) | elaborated signature; n = 4 against n = 5 | binder `5 ≤ n` present; S₄ solvable against S₅ not | docstring's contrast true | none |
| `kummerField_le_kummerField_iff` docstring (rewrapped, words unchanged) | F = ℚ, n = 2: B = ⟨2⟩, B' = ℚ^{×2}; B = ⟨4⟩, B' = 1 | ℚ(√2) ⊄ ℚ and B ⊄ B'; both fields ℚ but B ⊄ B' | the hypothesis `F^{×n} ⊆ B'` is needed; signature has it, `NeZero n`, roots of unity | none |
| PolynomialGaloisGroupsPartIII §3.2, as used by 5.3 | all-roots form, applied to the generic polynomial | characteristic 0 and any `q`: solvable ↔ every root in `solvableByRad`; F(a) has characteristic 0 when F does | covers the use | none |
| sample 1.2: Milne, Proposition 2.7, p. 29 | v5.10, printed page 29 | source: `[E_f : F] ≤ (deg f)!`; README: "the weaker bound `[L : K] ≤ n!`" | agrees | none |
| sample 5.3: Milne, Theorem 5.34, p. 77 | v5.10, printed page 77 | source: characteristic 0, solvable by radicals ↔ Galois group solvable; cited for Galois's theorem | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 *Needs*, clause for the Checks | PolynomialGaloisGroupsPartIII §3.2 | yes, on main ("Polynomial forms") | yes: all-roots form, characteristic 0, any `q` | Tau Ceti form `TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad` |
| 5.3 Check `n ≤ 4` | PolynomialGaloisGroupsPartIII §3.2 | yes | yes | applied over F(a), characteristic 0 |
| *Scope*, *Not owned here*, first bullet | PolynomialGaloisGroupsPartIII §§3.1–3.3 and its 3.2 | yes, all three headings on main | yes | prime-degree form is the third bullet of §3.2 |
| `Suggested.lean`, docstring of `notMem_solvableByRad_of_mem_rootSet_genericPolynomial` | PolynomialGaloisGroupsPartIII 3.1–3.2 | yes | yes | — |

- Diff: 13 insertions and 13 deletions in two files. No heading, layer or declaration was removed or retitled (7 layers at the merge base and at the head), and `main` has not changed the folder since `cb36662`. The pull request changes nothing outside the folders it names.
- Library at the pin: `TauCeti/FieldTheory/GaloisGroups/Degree.lean` declares both renamed theorems inside `namespace Polynomial` (lines 44–100; declarations at lines 80 and 92). Namespaces were checked for all 24 `TauCeti.*` names in the folder, 16 by `#check` and 8 by reading their files (`Kummer/IntermediateField.lean`, `AbelRuffini.lean`, `Multiquadratic/SquareClass/Basic.lean`, `Frobenius/CycleType.lean`, `Resolvent/Quartic/Basic.lean`, `Depression.lean`). All resolve as cited, and so do `Polynomial.HasFullSymmetricGaloisGroup` and its two lemmas and `Irreducible.notMem_solvableByRad_of_prime_degree`.
- Source locators: 2 checked against Milne v5.10 (Proposition 2.7, p. 29; Theorem 5.34, p. 77). Lang, Chapter V, Exercise 8 is not verifiable (below).
- Cross-roadmap citations resolved: 4, all to PolynomialGaloisGroupsPartIII on main.
- Automatic checks: all passed. Dependency check: `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gave 19 warnings "declaration uses `sorry`" and no error; the other output comes from `#check` lines that pin library declarations. The elaborated signatures of the three declarations whose docstrings changed keep their binders (`5 ≤ n`; `NeZero n` and `HasEnoughRootsOfUnity F n`; `IsSplittingField K L f`).
- Overlap check: read PolynomialGaloisGroups, PolynomialGaloisGroupsPartIII, NumberFieldArithmetic, Chebotarev and CyclotomicPolynomialsAndMahlerMeasure. The two objects the change touches (the order of `Gal(f)` divides `n!`, and solvability in degree at most four) are Tau Ceti declarations that no roadmap claims as a target. Nothing is shared.
- Source independence: changed passages only; 3 passages compared with 1 source (Milne v5.10). The changed lines are declaration names and one rewrap, and they share nothing with the source beyond the formula `[L : K] ≤ n!`. Largest share of locators: Stewart, about 21 of 64 locator mentions. Contents were not compared, because no layer was added, removed or reordered.
- Research link: 7.2's density of factorization patterns is the polynomial form of Chebotarev's theorem (Frobenius; Stevenhagen–Lenstra, 1996), and 5.3's group `Sₙ` is the first level of Odoni's theorem, which Arithmetic dynamics 5.59 uses. This rests on the README's motivation and its references.
- Scope: mainstream mathematics — classical Galois theory. Headline sources: Lang, *Algebra* (Springer GTM 211, 2002; the DOI resolves to Springer), Stewart, *Galois Theory* (CRC Press, 2015) and Escofier, *Galois Theory* (Springer GTM 204, 2001), the last two as the References give them and not opened; Stevenhagen–Lenstra, Math. Intelligencer 18 (1996).

## Not verifiable

- Lang, *Algebra*, Chapter V, Exercise 8, p. 253 (the divisibility in 1.2): Springer's book is paywalled, the sources service found no legal copy, and I did not look further.

## Source issues

- none

## For the human reviewers

- none
