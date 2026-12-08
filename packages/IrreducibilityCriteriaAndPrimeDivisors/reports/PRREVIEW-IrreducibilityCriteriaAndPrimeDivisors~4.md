# Review of IrreducibilityCriteriaAndPrimeDivisors (pull request #4760 at 9d74323)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 64 lines changed since 269767b, and the change repairs the small correction, both format notes and the question of the previous review without introducing a new problem. The four Mathlib declarations it names exist at the pin with the hypotheses the routes use, and the new argument in step (2) of 7.2 (finitely many integers `c` fail to give a generator) is correct. There are no findings, no small corrections and no format notes; the three questions for the human reviewers stand as before.

## Previous findings

The previous review (at 269767b) had no finding (P1 or P2). Its small correction, format notes and question at this head:

- C01 — repaired: 7.2 reads "the Schwartz–Zippel lemma `MvPolynomial.schwartz_zippel_totalDegree` for the set of the `2N + 1` integers `|a| ≤ N`"; 7.4 names it for the residue field; both `*Needs:*` lines and *From Mathlib* list it.
- N01 — repaired: 3.3 reads "`Polynomial.den_dvd_card_newtonSlopes`, in `TauCeti/NumberTheory/NewtonPolygon/Slopes.lean`) and, from it, … (`Polynomial.den_dvd_natDegree_of_dvd`, in `TauCeti/NumberTheory/NewtonPolygon/Irreducible.lean`)"; both files hold the declarations at the pin.
- N02 — repaired: the `*Needs:*` lines of 6.2, 7.2 and 7.3 now list `Field.exists_primitive_element`, `Field.finite_intermediateField_of_exists_primitive_element` and `MvPolynomial.esymmAlgEquiv`, and *From Mathlib* states what each provides.
- Question (the union in Prasolov's Theorem 5.1.6) — answered in the text: 6.2 reads "The English edition of Prasolov prints the union `M₁ ∪ ⋯ ∪ M_n` of the sets of prime divisors (p. 190); the proof gives the intersection, stated here."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.2 route, zero count of `D` (changed) | `D = t₁t₂`, `r = 2`, `N = 1`; `r = 1`, `D = t(t−1)`; pinned statement | 5 zeros in the 9 points, bound `2·3 = 6`; 2 zeros, bound 2; `#zeros/#Sⁿ ≤ totalDegree/#S` gives `#zeros ≤ deg·(2N+1)^(r−1)` for `r ≥ 1` | sound | none |
| 7.2 route, step (2), generators `β + cθ` (changed) | `H = y² − t` over `ℚ(√2)`; general argument | proper intermediate fields: 4; only `c = 0` fails; in general `β + cθ, β + c'θ ∈ L`, `c ≠ c'` ⇒ `(c − c')θ ∈ L` ⇒ `θ, β ∈ L`, so each proper field excludes at most one `c` | sound | none |
| 7.4 route, nonvanishing on a class (changed) | `t^(p−1) − 1` over `𝔽_p`; `t^p − t`; `r = 2`, `P = t₁t₂`, `p = 3` | `p − 1 < p` zeros; `p` zeros but excluded by `p > deg P`; 5 zeros `≤ 2·3 < 9` | sound | none |
| 7.3 route, symmetric functions over `ℤ` (changed) | `n = 2`, `d = 1`, roots `a₁, a₂`, integer `c` | `R = (y − c + a₁)(y − c + a₂) = y² − (2c − e₁)y + c² − ce₁ + e₂`, in `ℤ[e₁, e₂][y]`; for `x² − t` gives `(y − c)² − t` as the Check says | sound | none |
| 6.2 route, primitive element (changed) | `x² + 1`, `x² − 2` | `ℚ(i, √2) = ℚ(ζ₈)`, finite separable over `ℚ`, the hypotheses of `Field.exists_primitive_element`; common primes `2` and `p ≡ 1 (mod 8)` as the Check says | sound | none |

The rows for the untouched statements stand as in the previous review, of 269767b.

- Library declarations opened at the pin: `MvPolynomial.schwartz_zippel_totalDegree` (`Mathlib/Algebra/MvPolynomial/SchwartzZippel.lean`: nonzero `p` in `Fin n` variables over a domain, a finite set `S`), `Field.exists_primitive_element` (finite-dimensional and separable) and `Field.finite_intermediateField_of_exists_primitive_element` (algebraic, with a primitive element) in `Mathlib/FieldTheory/PrimitiveElement.lean`, `MvPolynomial.esymmAlgEquiv` (`Mathlib/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`, any commutative ring), `Polynomial.den_dvd_card_newtonSlopes` (`TauCeti/NumberTheory/NewtonPolygon/Slopes.lean`), `Polynomial.den_dvd_natDegree_of_dvd` (`TauCeti/NumberTheory/NewtonPolygon/Irreducible.lean`): 6, each as *From Mathlib* and 3.3 describe it.
- Lean file: the change adds four `#check` lines pinning these Mathlib declarations and changes no statement. `Suggested.lean` elaborates at the pins with 38 `sorry` warnings and the `#check` output only; no error, no `set_option`, no sorry'd data.
- Dependency check: `depcheck: 49 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier roadmap and no cross-roadmap citation.
- Automatic checks: all passed at this head. The pull request changes nothing outside the folder.
- Pull request text: read against this head; the supplier paragraph already names the primitive element theorem with the finiteness of the intermediate fields, the Schwartz–Zippel lemma and the fundamental theorem of symmetric polynomials, and the counts (46 theorems, 38 targets) are unchanged. Nothing to correct.
- Source locators: the change adds one printed page, p. 190 of the English Prasolov, for the union in Theorem 5.1.6; not read (below).

Overlap check: read PolynomialDecompositionAndRittTheory, CyclotomicPolynomialsAndMahlerMeasure, PolynomialRemainderSequencesAndResultants, PositivstellensatzAndHilbertSeventeenth, NewtonPolygons, NonnegativePolynomialsAndSumsOfSquares, PadicExtensionFamilies as in the previous review; the change adds no object, so the result stands: the Newton polytope of a polynomial is owned by NonnegativePolynomialsAndSumsOfSquares 1.2 (cited); nothing else shared.

Source independence: changed passages only: 5 passages compared with 1 source (the docstrings of the four Mathlib declarations; the routes of 6.2, 7.2, 7.3, 7.4 and the three *From Mathlib* bullets), none shared; no layer added, removed or reordered, so the arrangement was not compared again; largest share Pólya–Szegő, 17 of 49 locators in the layers, as before. Pólya–Szegő, Schinzel, Mignotte–Ştefănescu, Lang and the English edition of Prasolov could not be read.

Research link: Layer 7 is Theorem 46 of Schinzel (2000, §4.4) on Hilbert's irreducibility theorem; Layer 1 is Ostrowski's theorem on Newton polytopes as in Schinzel §1.10; Layer 4 is Ljunggren's theorem as in Prasolov (2004). This rests on the README's references; of these only Prasolov was read.

## Not verifiable

- Prasolov, English edition, Theorem 5.1.6, p. 190: that it prints the union of the sets of prime divisors. No legal copy of the English edition was found; the Russian third edition (Theorem 21.6, p. 212) prints the intersection, as the previous review recorded.
- Schinzel, §4.4, Lemma 1, p. 298 (cited beside the Schwartz–Zippel lemma in 7.2 and 7.4) and §1.8, Theorem 15 (7.3): no legal copy found; the changed routes were checked mathematically and against the Mathlib declarations only.
- The other texts listed as not verifiable in the previous review (Pólya–Szegő, Mignotte–Ştefănescu, Lang) are untouched by this change.

## Source issues

- none

## For the human reviewers

- Scope: 17 of the 49 source locators of the layers are problems of Pólya–Szegő, and 3.2 is also Prasolov's Problem 2.6; sections 3.2, 5.1, 5.2 and 6.1–6.3 are stated from problem-book exercises (`README.md`, Layers 3, 5, 6).
- Licence: the README says most statements are formalised in `github.com/bjbraams/lean-POLY` (Apache-2.0, the author's own; `POLY/Irreducibility/*.lean`, `POLY/IntegerPolynomial/*.lean`); `Suggested.lean` was not compared with those files.
- Not tested: Pólya–Szegő, the source with the largest share of the locators, was not read, nor were Schinzel, Mignotte–Ştefănescu, Lang or the English Prasolov; wording and contents were compared with the Russian third edition of Prasolov only.
