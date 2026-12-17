# Review of CharacterSumsOverFiniteFields (pull request #6701 at 11b3c3e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 60 changed lines since `ecfde0d`. I checked the new section 3.1a with its Checks, its two source citations and the four Tau Ceti declarations it names, the rewritten Dependencies of Layers 3–5, the new scope, supplier and reference entries, and this folder's sentences in the description. The previous review's finding and both of its small corrections are repaired: 3.1a now records the library's theorems and is not a target, and the roadmap supplier it had added is gone. There is no finding and no small correction; one format note, not blocking, and nothing for a human to decide.

## N01 — Section 3.1a is also added by the pull request this one was split from

Both this pull request and the one it is part of add `### 3.1a` to this README, with different text (that one sets the count as a target and names a roadmap supplier for the upper bound). The second to merge renumbers its addition and its citations, or, as the description says, takes this text when it merges `main`. Nothing to change here.

## Previous findings

- R01 (3.1a set Gauss's formula and both bounds as targets although the pinned Tau Ceti proves them): repaired. The section is headed "(not a target)" and reads "Tau Ceti proves all three over every finite field … They are not targets of this roadmap, and nothing in it depends on them"; the four declarations are listed with their modules under `### From Tau Ceti`; the scope entry stands under "Not owned here"; `SieveMethodsAndPrimePatterns` is named nowhere in the README.
- C01 (Layer 3 Dependencies said 3.2 needs Mathlib only): repaired. "3.1 needs Mathlib only, and 3.2 needs 3.1 and Mathlib."
- C02 (the description did not mention the added supplier): repaired. The description now says the section "names those theorems and is not a target" and that this README "drops the SieveMethodsAndPrimePatterns supplier".
- The earlier question on Rosen's exact locator stands as it was: the README cites "Chapter 2", and the book could not be opened (below).

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
|---|---|---|---|
| 3.1a Gauss's formula `n·Π_q(n) = ∑_{d∣n} μ(n/d)q^d` | `q=2,n=4`; `q=3,n=4`; `q=2,n=6`; `q=4,n=2`; `n=1` | `16−4+0=12` / `4·3`; `81−9=72` / `4·18`; `64−8−4+2=54` / `6·9`; `16−4=12` / `2·6`; `q` / `q` | holds |
| 3.1a bounds `q^n − 2q^{⌊n/2⌋} ≤ n·Π_q(n) ≤ q^n` | `q=2,n=1,2,3,6`; `q=3,n=4` | `0≤2≤2`; `0≤2≤4`; `4≤6≤8`; `48≤54≤64`; `63≤72≤81` | holds; `n=3` shows the floor form is stronger than `q^{n/2}` (`4 > 2.34`) |
| 3.1a two-sided form `(q^n−2q^{n/2})/n ≤ Π_q(n) ≤ q^n/n` | `q=2,n=4`; `q=2,n=3`; `q=3,n=4` | `2≤3≤4`; `0.78≤2≤2.67`; `15.75≤18≤20.25` | holds |
| 3.1a route: terms `d<n` "total less than `2q^{⌊n/2⌋}`" | `q=2,n=6`; `q=3,n=4`; `n=1`; general | `2+4+8=14<16`; `3+9=12<18`; empty sum `0<2`; `∑_{d≤m} q^d < q^m·q/(q−1) ≤ 2q^m` | holds, strict |
| 3.1a route: degree identity is the case `λ=1` of 3.1 | `q=3,n=2`; `q=2,n=4` | `1·3+2·3=9` / `|𝔽_9|`; `1·2+2·1+4·3=16` / `|𝔽_16|`; 3.1's Check states `S_n(1)=q^n` | holds |
| 3.1a Check `q=2,n=4` and the wrong variant | as stated | `0·2+(−1)·4+1·16=12`, `Π=3`; the three quartics are the irreducible ones over `𝔽_2`; variant `2−4+0=−2` | true, separates |
| 3.1a Check `n=1` | `q=2,3` | `Π=q` (`X−a`); formula `μ(1)q=q`; bounds `q−2 ≤ q ≤ q` | true |
| 3.1a against Tau Ceti at the pin | generality | README: finite `F`, `n≥1`, formula and lower bound "in `ℤ`" / library: `[Field K] [Finite K]`, every `n`, same forms; `n≠0` only for the degree identity, as the README says | agrees |
| Bary-Soroker–Koukoulopoulos–Kozma, Prop. 8.1, p. 39 | prime field | source: `p^k/k − 2p^{k/2}/k ≤ π_p(k) ≤ p^k/k`, citing Rosen Prop. 2.1 / README's two-sided form "for `F` of prime order" | locator, page and hypothesis correct |
| Layer 3 Dependencies | *Needs:* of 3.1 and 3.2 | 3.1: Mathlib only; 3.2: "3.1, Mathlib's finite-field splitting lemmas" / sentence says the same | consistent |
| Layers 4–5 Dependencies, "3.1, 3.2" for "3.1–3.2" | *Needs:* of 4.5, 4.6, 5.4 | each lists 3.1 and 3.2, none 3.1a | correct |

Witness for the library claims: the following, with only `import TauCeti.FieldTheory.Finite.Irreducible.Count` and `open Polynomial`, elaborates with exit 0 and no message.

```lean
example {K : Type*} [Field K] [Finite K] (n : ℕ) :
    (n * (monicIrreduciblesOfDegree K n).ncard : ℤ) =
        ∑ d ∈ n.divisors, ArithmeticFunction.moebius (n / d) * (Nat.card K : ℤ) ^ d ∧
      n * (monicIrreduciblesOfDegree K n).ncard ≤ Nat.card K ^ n ∧
      ((Nat.card K : ℤ) ^ n - 2 * (Nat.card K : ℤ) ^ (n / 2)) ≤
        n * (monicIrreduciblesOfDegree K n).ncard ∧
      (n ≠ 0 → ∑ d ∈ n.divisors, d * (monicIrreduciblesOfDegree K d).ncard = Nat.card K ^ n) :=
  ⟨natCast_mul_ncard_monicIrreduciblesOfDegree n, mul_ncard_monicIrreduciblesOfDegree_le n,
    pow_sub_two_mul_pow_le_mul_ncard_monicIrreduciblesOfDegree n,
    fun h => sum_divisors_mul_ncard_monicIrreduciblesOfDegree h⟩
```

No changed section cites another roadmap (the changed Dependencies sentence of Layer 3 keeps the citation of `ClassicalArithmeticCompletion` §7.29 from `main`, unchanged), so there is no table of supplier citations.

- **Source locators:** 1 checked against the text (Bary-Soroker–Koukoulopoulos–Kozma, Proposition 8.1, printed p. 39 of arXiv:2007.14567v3: barysoroker2023 lines 2247 and 2263–2266). Rosen, Chapter 2, is uncertified. The targets of the seeded sample (0.1, 0.2, 0.7, 1.2, 1.5, 2.3, 3.1, 4.1, 4.7, 5.6, 6.1, 6.2, 6.4, 7.5, 7.6) all lie in untouched text; the change touches 3.1 only by citing its zeta-function Check, recomputed above.
- **Library declarations opened at the pin:** 5. Tau Ceti `Polynomial.sum_divisors_mul_ncard_monicIrreduciblesOfDegree`, `Polynomial.natCast_mul_ncard_monicIrreduciblesOfDegree`, `Polynomial.mul_ncard_monicIrreduciblesOfDegree_le`, `Polynomial.pow_sub_two_mul_pow_le_mul_ncard_monicIrreduciblesOfDegree` (`TauCeti/FieldTheory/Finite/Irreducible/Count.lean`) and `Polynomial.monicIrreduciblesOfDegree` (`TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean`); both module names are as the README gives them.
- **Cross-roadmap citations resolved:** none added. PolynomialsOverFiniteFields on `main` says of Gauss's identity and of these bounds that they are not its targets, and `SieveMethodsAndPrimePatterns` §0.10 is no longer cited, so the count has one owner, the pinned library.
- **Dependency check:** `depcheck: 40 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Elaboration of `Suggested.lean`:** exit 0, 35 warnings, all `declaration uses sorry`. The diff does not change the file; no `#check` comparison was needed beyond the worker's elaborated signatures.
- **Automatic checks:** all passed at this head; the one note (a bare `import Mathlib`) is not a remark.
- **The folder against `main`:** only `README.md` changes (56 insertions, 4 deletions); 8 layers kept, none retitled, one heading added, none removed, no Lean declaration changed. Nothing outside the pull request's own folders differs from `main`.
- **The description:** its sentences on this folder (one section, 3.1a, not a target, citing Tau Ceti; the README differs from the parent pull request's in 3.1a and drops the Sieve supplier; 45 sections in eight roadmaps) agree with the head.

Overlap check: read HypergeometricMotives, QuadraticCharactersAndReduction, PaleyGraphsAndCharacterSums, PolynomialsOverFiniteFields and KloostermanMomentsAndPotentialAutomorphy; nothing shared in the changed text (the count of monic irreducible polynomials is owned by the pinned Tau Ceti, and each of this roadmap and PolynomialsOverFiniteFields says it is not a target).

Source independence: changed passages only. 3 passages compared with 1 readable source (barysoroker2023: the statement of 3.1a against Proposition 8.1, the route paragraph against its §8, the reference entry), none shared beyond the formula; Rosen could not be read. The arrangement was not compared: the change adds, removes and reorders no layer.

Research link: 3.1a records the prime polynomial theorem that Bary-Soroker, Koukoulopoulos and Kozma (2023, Proposition 8.1) use in their sieve for random integer polynomials; the roadmap's Weil, Kloosterman and Gross–Koblitz layers rest on Weil (1948), Schmidt (1973) and Gross–Koblitz (1979). Rests on the README's References and on barysoroker2023, p. 39.

Scope: mainstream mathematics — the change adds no target; the one new section records Gauss's count of irreducible polynomials, stated in Rosen (Springer GTM 210, 2002, as the README and the article's reference list give it) and in Bary-Soroker–Koukoulopoulos–Kozma (Invent. Math. 233, 2023; arXiv v3 read). No source is the pull request author's own.

## Not verifiable

- Rosen, *Number Theory in Function Fields*, Chapter 2, cited in 3.1a for Gauss's formula: the book is behind the publisher's paywall and is cited by its locator alone.
- The locators of the seeded sample's targets were not reopened: they lie in text this change neither alters nor affects.

## Source issues

- none

## For the human reviewers

- none
