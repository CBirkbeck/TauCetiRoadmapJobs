# Review of CharacterSumsOverFiniteFields (pull request #6701 at 6e8ac8e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 59 changed lines since `2eed295`. I checked the new section 3.1a with its Checks, its source locators and its supplier lines, the rewritten Dependencies of Layers 3–5, the scope and reference entries, and this folder's line in the description. One finding: 3.1a makes Gauss's formula for the number of monic irreducible polynomials, and both bounds on that number, a target to prove. The pinned Tau Ceti already proves all three for every finite field, so the section restates the library instead of citing it, and it takes a new roadmap supplier for a bound that the same library file proves. There are two small corrections, no format notes, and nothing for a human to decide.

## R01 (P2) — §3.1a sets Gauss's formula and both bounds as targets, but the pinned Tau Ceti already proves them for every finite field

As written, the section sends an implementer to prove again, through the `L`-series of 3.1, a theorem the library already has. The scope section also claims the result as owned here ("Owned here", line 2037). And the section brings in `SieveMethodsAndPrimePatterns` §0.10 as a new supplier for an upper bound that is in the same library file.

The pinned Tau Ceti (`f98bd9c`) has the file `TauCeti/FieldTheory/Finite/Irreducible/Count.lean`. It works over `[Field K] [Finite K]`, for every `n`, with the count `Π_q(n)` taken as the `ncard` of `Polynomial.monicIrreduciblesOfDegree K n`, and declares four results:

- `Polynomial.natCast_mul_ncard_monicIrreduciblesOfDegree`: Gauss's formula `n·Π_q(n) = ∑_{d ∣ n} μ(n/d) q^d`, in `ℤ`.
- `Polynomial.sum_divisors_mul_ncard_monicIrreduciblesOfDegree`: `∑_{d ∣ n} d·Π_q(d) = q^n` for `n ≠ 0`. This is the identity that the route of 3.1a derives from 3.1.
- `Polynomial.mul_ncard_monicIrreduciblesOfDegree_le`: `n·Π_q(n) ≤ q^n`.
- `Polynomial.pow_sub_two_mul_pow_le_mul_ncard_monicIrreduciblesOfDegree`: `q^n − 2q^{⌊n/2⌋} ≤ n·Π_q(n)`. This is stronger than the README's `q^n − 2q^{n/2}`.

I wrote the three claims of 3.1a as one statement against the pinned libraries. It is proved by the first, third and fourth of these declarations, and it elaborates without error. Section 3.1a is new in this change and is not on `main`, so it is not this roadmap's record of its own work. It should cite the library rather than set the result as a target.

The smallest repair has three parts:

- In 3.1a, replace "Prove … and deduce" with a citation of these declarations.
- List them, with their file, under `### From Tau Ceti`.
- Remove the `SieveMethodsAndPrimePatterns` §0.10 entries, which are then unnecessary: the *Needs:* of 3.1a, the clause in the Layer 3 Dependencies, lines 2128–2129 and `### From SieveMethodsAndPrimePatterns`. Likewise remove the "Owned here" bullet, or rewrite it to say the library provides the result.

The author can choose the form. One option keeps 3.1a under its id as a section that is not a target, as 3.6 is, with its statement and Checks. That keeps the id that the FiniteReductiveGroups roadmap cites in its 5.1, while that roadmap is still a pull request. The other option drops the item and records it only under Scope and ownership.

## C01 — The new Layer 3 Dependencies sentence says 3.2 needs Mathlib only, but 3.2's own *Needs:* line lists 3.1

The sentence at lines 837–838 reads "3.1 and 3.2 need Mathlib only, and 3.1a needs 3.1, …". Because it now spells out 3.1a's need of 3.1, a reader takes "Mathlib only" for 3.2 to exclude 3.1. But 3.2 says "*Needs:* 3.1, Mathlib's finite-field splitting lemmas" (line 658). "3.1 needs Mathlib only and 3.2 needs 3.1" would be accurate, whatever becomes of the 3.1a clause under R01.

## C02 — The description's line for this folder does not mention the supplier the change adds

The description says "CharacterSumsOverFiniteFields (1): the number of monic irreducible polynomials." The change also adds `SieveMethodsAndPrimePatterns` §0.10 as a supplier, with a new `### From SieveMethodsAndPrimePatterns` at line 2433 and an entry at line 2128. A reader of the description would not know of that new edge. Accurate text would be "CharacterSumsOverFiniteFields (1): the number of monic irreducible polynomials (3.1a), with SieveMethodsAndPrimePatterns §0.10 as a new supplier for the upper bound". If R01's repair drops that supplier, the line would instead say that 3.1a cites the Tau Ceti declarations.

## Questions for the author

- Rosen's *Number Theory in Function Fields* is cited for Gauss's formula only as "Chapter 2" (line 630). Is the exact locator Proposition 2.1 with its first corollary? Bary-Soroker–Koukoulopoulos–Kozma cite Rosen's Proposition 2.1 for the same count (Proposition 8.1, p. 39). I could not open Rosen: the book is behind the publisher's paywall.

## Previous findings

The previous report reviewed this README as it stands in the parent pull request, which is byte-identical to this head apart from a tool's header line. It had no finding and no small correction. Neither of its two format notes is repaired, since the text is unchanged: "*Needs:* 3.1; `SieveMethodsAndPrimePatterns` §0.10 (the upper bound, for the two-sided form); Mathlib's `ArithmeticFunction.moebius`."

- N02 suggested naming the Tau Ceti carrier `Polynomial.monicIrreduciblesOfDegree`. R01 absorbs it: the whole result, not only its carrier, is in Tau Ceti at the pin.
- N01 suggested naming Mathlib's Möbius inversion in the *Needs:* line. It lapses under R01's repair, because the route is no longer a target.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
|---|---|---|---|
| 3.1a Gauss's formula `n·Π_q(n) = ∑_{d∣n} μ(n/d)q^d` | `q=2,n=4`; `q=3,n=4`; `q=2,n=6`; `q=4,n=2`; `n=1` | `16−4+0=12` / three quartics, `4·3`; `81−9=72` / `Π_3(4)=18`; `64−8−4+2=54` / `Π_2(6)=9`; `16−4=12` / `Π_4(2)=6`; `q` / `q` | holds |
| 3.1a lower bound `n·Π_q(n) ≥ q^n − 2q^{n/2}` | `q=2,n=2,3,6`; `q=3,n=4`; `n=1` | `0≤2`; `2.34≤6`; `48≤54`; `63≤72`; `q−2√q≤q` | holds |
| 3.1a route step `∑_{1≤d≤n/2} q^d ≤ 2q^{n/2}` | `q=2,n=6`; `q=3,n=4`; `n=1` | `|−10| ≤ 14 ≤ 16`; `|−9| ≤ 12 ≤ 18`; empty sum `0` | holds (`q/(q−1) ≤ 2`) |
| 3.1a two-sided form `(q^n−2q^{n/2})/n ≤ Π_q(n) ≤ q^n/n` | `q=2,n=4`; `q=3,n=4` | `2 ≤ 3 ≤ 4`; `15.75 ≤ 18 ≤ 20.25` | holds |
| 3.1a Check `q=2,n=4` and wrong variant `μ(d)q^d` | as stated | `12`, `Π=3`: `X⁴+X+1`, `X⁴+X³+1`, `Φ₅` (order of 2 mod 5 is 4); variant `2−4+0=−2` | Check true, separates |
| 3.1a Check `n=1` | `q=2,3` | `Π=2` (`X`, `X+1`), `Π=3`; formula `μ(1)q` | true |
| 3.1 `S_n(1)=q^n` (cited by 3.1a's route) | `q=3,n=2` | `3·1 + 3·2 = 9` / `|𝔽_9| = 9` | holds |
| 3.1a against Tau Ceti `Irreducible/Count.lean` | generality | README: finite `F`, `n≥1`, `q^{n/2}` / Tau Ceti: `[Field K][Finite K]`, all `n`, `q^{⌊n/2⌋}` (stronger) | library covers 3.1a: R01 |
| `SieveMethodsAndPrimePatterns` §0.10 upper bound | `q=2,j=1,2` | `2≤2`, `2≤4`; main states `jΠ_q(j)≤q^j`, `j≥1` | citation valid |
| Bary-Soroker–Koukoulopoulos–Kozma Prop. 8.1, p. 39 | prime field, `k∈ℕ` | `p^k/k − 2p^{k/2}/k ≤ π_p(k) ≤ p^k/k`, citing Rosen Prop. 2.1 / README's two-sided form at `q=p` | locator correct |
| Layer 3 Dependencies: "3.2 needs Mathlib only" | 3.2 *Needs:* line 658 | README sentence: Mathlib only / 3.2: "3.1, Mathlib's …" | inconsistent: C01 |
| Layers 4–5 Dependencies "3.1, 3.2" (was "3.1–3.2") | *Needs:* of 4.5 (953), 4.6 (991), 5.4 (1156) | each lists 3.1, 3.2, none 3.1a | correct |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1a | SieveMethodsAndPrimePatterns §0.10 | yes, on `main` (item "Finite-field irreducible counts for the vector sieve") | yes: `jΠ_q(j) ≤ q^j` for every finite field and `j ≥ 1` | unnecessary given Tau Ceti (R01); Sieve cites nothing of this roadmap, no cycle |

Witness for R01. This statement, with only `import TauCeti.FieldTheory.Finite.Irreducible.Count` and `open Polynomial`, elaborates with exit 0 and no error:

```lean
example {K : Type*} [Field K] [Finite K] (n : ℕ) :
    (n * (monicIrreduciblesOfDegree K n).ncard : ℤ) =
        ∑ d ∈ n.divisors, ArithmeticFunction.moebius (n / d) * (Nat.card K : ℤ) ^ d ∧
      n * (monicIrreduciblesOfDegree K n).ncard ≤ Nat.card K ^ n ∧
      ((Nat.card K : ℤ) ^ n - 2 * (Nat.card K : ℤ) ^ (n / 2)) ≤
        n * (monicIrreduciblesOfDegree K n).ncard :=
  ⟨natCast_mul_ncard_monicIrreduciblesOfDegree n, mul_ncard_monicIrreduciblesOfDegree_le n,
    pow_sub_two_mul_pow_le_mul_ncard_monicIrreduciblesOfDegree n⟩
```

Downstream use: 3.1a, in the form FiniteReductiveGroups 5.1 consumes it (for every finite field and `n ≥ 1`: Gauss's formula and `q^n − 2q^{n/2} ≤ n·Π_q(n) ≤ q^n`). It has four clauses, each with a provider:

- finite field: Mathlib `Field`, `Finite`;
- `Π_q(n)`: Tau Ceti `Polynomial.monicIrreduciblesOfDegree` with `Set.ncard`;
- Gauss's formula: Tau Ceti `Polynomial.natCast_mul_ncard_monicIrreduciblesOfDegree`;
- the bounds: Tau Ceti `Polynomial.mul_ncard_monicIrreduciblesOfDegree_le` and `Polynomial.pow_sub_two_mul_pow_le_mul_ncard_monicIrreduciblesOfDegree`.

- **Source locators:** 1 checked against the text (Bary-Soroker–Koukoulopoulos–Kozma, Proposition 8.1, p. 39, arXiv:2007.14567v3: bsk2023 lines 2263–2266, with reference [35] = Rosen, GTM 210, at line 3983). Rosen is not readable. The other targets of the seeded sample lie in untouched text that the change does not affect.
- **Library declarations opened at the pin:** Tau Ceti `TauCeti/FieldTheory/Finite/Irreducible/Count.lean`, 4 declarations at lines 71, 115, 146 and 163, added by Tau Ceti commit `075d5dc0da`, an ancestor of the pin `f98bd9c`. Mathlib `ArithmeticFunction.moebius` and `ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq` (`Mathlib/NumberTheory/ArithmeticFunction/Moebius.lean`, lines 56 and 265).
- **Cross-roadmap citations resolved:** 1 (Sieve §0.10 on `main`). No folder of this pull request cites 3.1a. FiniteReductiveGroups in the parent pull request cites it in 5.1, in 5.9 and in its supplier table. PolynomialsOverFiniteFields, RiffleShufflesAndFiniteFieldPolynomials and FactorizationOfPolynomials on `main` do not own Gauss's formula; each treats it as a route step or a Check. The open FactorizationStatisticsOfRandomPolynomials already lists the same Tau Ceti file as "already in the library".
- **Dependency check:** `depcheck: 38 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- **Elaboration of `Suggested.lean`:** exit 0, 35 warnings, all `declaration uses sorry`. The file is unchanged by the diff. The two signature leads (`crtFactorLeft`, `crtFactorRight`) keep the coprimality binder, unnamed, in their elaborated types, so no binder is lost.
- **Automatic checks:** all passed at this head. The one note, the bare `import Mathlib`, is not a remark.
- **The folder against `main`:** only `README.md` changes, with 52 insertions and 7 deletions. The 8 layers are all kept, none retitled, no heading removed, no Lean declaration changed. Nothing outside the pull request's folders differs from `main`. The README is identical to its version in the parent pull request, as the description says.
- **Overlap check:** read HypergeometricMotives, PaleyGraphsAndCharacterSums, QuadraticCharactersAndReduction, PolynomialsOverFiniteFields and KloostermanMomentsAndPotentialAutomorphy; none shares the changed object. The count of monic irreducible polynomials is owned by the pinned Tau Ceti (R01), and the upper bound is also stated in `SieveMethodsAndPrimePatterns` §0.10 on `main`.

Source independence: changed passages only. I compared 3 passages with 1 readable source (bsk2023): the statement of 3.1a against Proposition 8.1, the route of 3.1a against bsk2023 §8, and the bsk2023 reference entry. They share nothing beyond the formula, which the mathematics forces. Rosen could not be read. The arrangement was not compared, since the change adds a section inside Layer 3 and adds, removes or reorders no layer.

Research link: 3.1a is the prime polynomial theorem that Bary-Soroker, Koukoulopoulos and Kozma (2023, Proposition 8.1) use throughout their sieve for the irreducibility of random integer polynomials. The roadmap's Weil, Kloosterman and Gross–Koblitz layers rest on Weil (1948), Schmidt (1973) and Gross–Koblitz (1979), as its References give them. This rests on the README and on bsk2023, p. 39.

## Not verifiable

- Rosen, *Number Theory in Function Fields* (GTM 210), Chapter 2, cited for Gauss's formula in 3.1a: the book is behind Springer's paywall, so the locator was not checked against the text.

## Source issues

- none

## For the human reviewers

- none
