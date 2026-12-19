# Review of LocallyNilpotentDerivationsAndExponentialMaps (pull request #7280 at dea87c1)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 82 changed lines since `7bd4391`. One finding remains, so changes are needed. The Summary lists three headline results that can be stated at the pins: the structure theorem in transcendence degree one (3.1), the invariants of the Danielewski surfaces (4.5) and the invariant of the Koras–Russell cubic (4.6). The previous review asked for them in `Suggested.lean`, and this change only adds a docstring sentence calling them README-only. The other three blocking findings of the previous review are repaired: the definition of geometrically factorial, the provider for the classification of additive polynomials, and "nontrivial" in the Check of 3.2. So is the filtered form of 4.2, which now matches Crachiola 2006, Theorem 2.6. There are three small corrections (one on the pull request's description, two on untouched text) and two format notes. Nothing is left for a human to decide.

## R01 (P2) — Three results the Summary lists as headline theorems can be stated at the pins, but the revised docstring calls them README-only instead of stating them

`Suggested.lean` is the acceptance test for the headline theorems. A statable headline left out of it is never tested, and the README and the Lean file now disagree about what the headlines are. The Summary still opens its list with "The headline theorems are these." That list includes the Curves bullet, whose first sentence is the theorem of 3.1, and the Examples bullet, which covers 4.5 and 4.6. The new module docstring (lines 12–15) instead says that "the structure theorem in transcendence degree one (README 3.1), the invariants of the Danielewski surfaces (README 4.5) and of the Koras–Russell cubic (README 4.6) … are specified in `README.md` only". It does not claim they cannot be stated, and they can. Appended to the file at this head, the declarations below elaborate with only `sorry` warnings (15 in all, 12 of them from the file itself). The corollary of 4.6 (no `k`-algebra isomorphism onto `MvPolynomial (Fin 3) k`, over every field) also elaborates once the generator set of the ideal is given its type. This is the previous review's R03, not repaired.

```lean
theorem invariants_eq_integralClosure_of_trdeg_one {k A : Type*} [Field k] [CommRing A]
    [IsDomain A] [Algebra k A] (h : Algebra.trdeg k A = 1) (φ : ExponentialMap k A)
    (hφ : φ.invariants ≠ ⊤) : φ.invariants = integralClosure k A ∧
      ∃ s : A, Function.Bijective (aeval s : φ.invariants[X] →ₐ[φ.invariants] A) := sorry
open MvPolynomial in
theorem makarLimanov_danielewski {k : Type*} [Field k] {n : ℕ} (hn : 2 ≤ n) (h : k[X])
    (h0 : h.eval 0 ≠ 0) : makarLimanov k (MvPolynomial (Fin 3) k ⧸ Ideal.span
      {X 0 ^ n * X 1 - X 2 ^ 2 - Polynomial.aeval (X 0) h * X 2}) =
      Algebra.adjoin k {Ideal.Quotient.mk _ (X 0)} := sorry
open MvPolynomial in
theorem makarLimanov_korasRussell {k : Type*} [Field k] [IsAlgClosed k] :
    makarLimanov k (MvPolynomial (Fin 4) k ⧸ Ideal.span {X 0 + X 0 ^ 2 * X 1 + X 2 ^ 2 + X 3 ^ 3})
      = Algebra.adjoin k {Ideal.Quotient.mk _ (X 0)} := sorry
```

The smallest change is to state these three in `Suggested.lean`, under their layers, with the 4.6 corollary if wanted. The docstring would then say again that the file states the roadmap's headline theorems. If the author sees the Danielewski and Koras–Russell bullet as illustrations rather than headlines, that bullet could instead move out of the Summary's list (a sentence after it would do). The 3.1 statement would still belong in the file, since it is half of the Curves headline.

## C01 — For this roadmap, the pull request's description omits a finding left open and a supplier added

The description lists four blocking corrections for this roadmap, and its "Left open" list does not mention it. A reader therefore concludes that every blocking finding here was corrected, but the request for the missing headline statements was answered only by a docstring change (R01). The description also never says that AdditivePolynomialsAndWoundUnipotentGroups §1.1 becomes a supplier. It is now cited on the *Needs:* line of 1.5, in the Dependencies of Layer 1 and in a new subsection of the supplier contracts.

Text that would be right, added under "Left open" (unless R01 is repaired in this pull request): "`LocallyNilpotentDerivationsAndExponentialMaps`: the structure theorem of 3.1 and the invariants of 4.5 and 4.6, which the Summary lists as headline theorems, are not stated in `Suggested.lean`; its docstring now names them." And after the list of blocking corrections: "`LocallyNilpotentDerivationsAndExponentialMaps` now cites AdditivePolynomialsAndWoundUnipotentGroups §1.1 for the classification of additive polynomials."

## C02 — Untouched text: `Suggested.lean`, `nonempty_algEquiv_mvPolynomial_fin_two_of_mvPolynomial` asks an implementer for nothing

This theorem follows in one step from the theorem before it. `exact nonempty_algEquiv_mvPolynomial_fin_two (((MvPolynomial.uniqueAlgEquiv A (Fin 1)).symm.restrictScalars k).trans e)` closes it at the pins (`Fin (1 + 2)` is `Fin 3` by definition). Either mark it as a sanity check of the vocabulary, or keep the second bullet of 5.5 in the README only.

## C03 — Untouched text: README 1.3, 2.1 and 5.5 never name four declarations of `Suggested.lean`

The README now uses the Lean file's name for the factorial-closedness predicate. Four declarations are still named nowhere in the README:
- `exists_toAlgHom_eq_taylorExpPolynomial` (1.3);
- `ExponentialMap.isFactoriallyClosed_invariants` (the second bullet of 2.1);
- `nonempty_algEquiv_mvPolynomial_fin_two_of_mvPolynomial` (5.5);
- `nonempty_algEquiv_of_polynomial_algEquiv_of_ufd` (5.5).

A reader cannot match these statements to their items. Name each declaration in its item.

## N01 — The new Names convention (Conventions, lines 99–101) makes a reader search four places to tell a proposed name from a declared one

To classify a backticked name, a reader must search Mathlib, Tau Ceti, `Suggested.lean` and the supplier contracts. House style instead writes an undeclared proposed name in prose. The names in 4.4, 5.1 and 5.2 that read as declared theorems would be written in prose, or stated in `Suggested.lean`; `makarLimanov_tensorProduct_of_trdeg_one` (line 513) is one example.

## N02 — Untouched text: References, the entries for Kojima (Colloq. Math.) and for Saha (arXiv:2603.26289) still give no year

## Verified sound

Previous findings, against this head:

| previous | passage at this head | status |
|---|---|---|
| R01 | Conventions: "`A` and `AlgebraicClosure k ⊗[k] A` are domains and `UniqueFactorizationMonoid`s" | repaired |
| R02 | 1.5: "(AdditivePolynomialsAndWoundUnipotentGroups §1.1, for `p = 0` applied over the fraction field of `B`)"; *Needs:* line; Layer 1 Dependencies; new contract | repaired; 2.2 and 5.3 reach it through 1.5 |
| R03 | docstring: "… are specified in `README.md` only" | not repaired: R01 |
| R04 | 3.2 Check: "a nontrivial exponential map on a domain" | repaired |
| C01 | `Fin 1` variant unchanged | untouched: C02 |
| C02 | `IsFactoriallyClosed` now consistent; four declarations unnamed | partly: C03 |
| C03 | `Nat.Prime.emultiplicity_choose` | repaired |
| C04 | "exhaustive (`⋃ Aₙ = A`) and separated (`⋂ Aₙ = 0`)" | repaired |
| C05 | "automorphisms of `k[x, y]` beyond §5.3" | repaired |
| C06 | "by Bhatwadekar and Gupta and by Kuroda" | repaired |
| C07 | new Check for `n = 1` and `n = 2`, `h = 1` | repaired |
| N01 | Names convention added | partly: N01 |
| N02 | preamble rewritten; years missing | partly: N02 |
| N03 | "`φ̄(a) = ∑ᵢ aᵢ x^(iτ) tⁱ`" | repaired |

| target | instances tried | README / Lean side | computed / source side | result |
|---|---|---|---|---|
| Summary, Surfaces: form on `k[x, y]` | `D = ∂x + 2x∂y` on ℚ[x,y]; `y ↦ y+t+xtᵖ` on 𝔽_p[x,y] | `g ↦ g + c(f)t` (char 0); `g ↦ g + ∑ cⱼ(f)t^(pʲ)` (char p) | `f = y−x²`, `g = x`, `φ(g) = g+t`; `F = t + f tᵖ`; agrees with 5.3 | holds |
| Summary, cancellation credit | Kuroda Thm 1.2 | "by Kuroda for arbitrary fields" | Kuroda p. 2: any field, `A`, `k̄⊗A` UFDs, trdeg 2; plane named explicitly; unknown factor `≅ P/(x)` finitely generated domain | holds |
| Summary, Danielewski `h(0) ≠ 0` | `n = 1, h = 0` (`xy = z²`); source | `ML = k[x]` for `n ≥ 2`, `h(0) ≠ 0` | Crachiola (Danielewski) §3 assumes `n ≥ 2`, `h(0) ≠ 0`; Cor 3.2 `AK = k[x]`; `deg h < n` WLOG by `Y ↦ Y + h₀X^(d−n)Z` | holds |
| Conventions, geometrically factorial | Rees algebra `⊕Pⁿsⁿ` over `ℝ[x,y]/(x²+y²−1)` | `A` and `k̄⊗A` UFDs | `A^φ = C` factorially closed, `C` not a UFD, so `A` not a UFD: excluded; Kuroda Cor 2.2 and Lean line 124 agree | repaired |
| Conventions, `IsFactoriallyClosed` | Lean declaration | predicate on `Subring A` | `Suggested.lean` line 58: `IsFactoriallyClosed (B : Subring A)` | agrees |
| 1.5 additive polynomials | ℤ: `2t`, `t²`; 𝔽_p[x]: `t + xtᵖ`, `t^(2p)`, `p` odd | `c t` (char 0); `∑ cⱼ t^(pʲ)` (char p) | `t²`: cross term `2st`; `binom(2p,p) ≡ 2`; via ℚ the coefficient `c` of `t` lies in ℤ | holds |
| 2.2 *Needs:* | pin | `Nat.Prime.emultiplicity_choose` | `Mathlib/Data/Nat/Multiplicity.lean`, namespace `Nat.Prime` | repaired |
| 3.2 Check, `k[x, 1/x]` | units | not isomorphic to a subalgebra of `k[σ]` | units of `MvPolynomial σ k` are `kˣ`; image of `x` would be a unit outside `k` | holds |
| 3.2 Check, nontrivial | trivial `φ`; `y ↦ y+t` on `k[x,y]` | invariants meet 3.2's hypotheses | trivial: trdeg 2 ≠ 1; nontrivial: `k[x]`, trdeg 1, integrally closed | repaired |
| 4.2 filtered form | `Aₙ = k[x]_{≤n} + yA`; `k[x,y]` by total degree, `y ↦ y + xt` | exhaustive, separated, `gr A` domain, monomial spanning | first excluded (`y ∈ ⋂ Aₙ`); second `τ = 0`, `φ̄ = φ`; Thm 2.6 hypotheses equivalent; `D̄ᵢ` agrees with the source's `S(a)` | holds |
| 4.3 route, `x^(iτ)` | `τ = 1/2` | `aᵢ = 0` unless `iτ ∈ ℤ` | odd `i`: degree `iτ ∉ ℤ`, so `D̄ᵢ(a) = 0`; mod `x − 1`: `∑ aᵢ tⁱ`, nontrivial | holds |
| 4.5 Check | `n = 1, h = 1`; `n = 2, h = 1` | exchange is an automorphism; `ML ⊆ k`; none sends `x ↦ y` | `xy − z² − z` fixed; `xy² − z² − z ≡ xy(y−x) ≠ 0`; `k[x] ∩ k[y] = k` by normal form | holds |
| Scope, automorphisms | 1.2, 4.1, 4.5 | nothing on `Aut k[x,y]` beyond 5.3 | 1.2 and 4.1 general; 4.5 on Danielewski surfaces | holds |
| Contract, AdditivePolynomials §1.1 | its README and Lean file | `p = 0` gives p-polynomials; ℚ-algebra gives `c·x` | §1.1 statement and first bullet; `isAdditivePolynomial_iff_isPPolynomial` with `(hp : (p : R) = 0)` | holds |
| Contract, `DirectSum.decompose` | pin | `Mathlib/Algebra/DirectSum/Decomposition.lean` | `def decompose` in namespace `DirectSum` there | holds |
| 3.1 headline (R01) | Lean probe; trdeg | absent; docstring "README only" | elaborates; `A^φ` trdeg 0 and algebraically closed, so `= L`, a field; slice coefficient a unit | R01 |
| 4.5 headline (R01) | Lean probe | absent | elaborates; Crachiola (Danielewski) Cor 3.2 | R01 |
| 4.6 headline (R01) | Lean probe; corollary over every field | absent | both elaborate (corollary with typed generator set); Crachiola 2006 Thm 3.1 needs `k` algebraically closed, as stated | R01 |
| 5.5 `Fin 1` variant (C02) | one-tactic probe | restatement | one `exact` closes it; 11 `sorry` warnings left | padding |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes, on main | yes: p-polynomial criterion when `p = 0`; `c·x` over a nonzero ℚ-algebra | char 0 through `Frac B` |
| 3.2 | PolynomialDecompositionAndRittTheory §2.1 | yes, on main | yes: `exists_polynomial_eq_adjoin` gives `Frac B = k(y)`, `y` polynomial; `mem_adjoin_polynomial_iff` gives `k(y) ∩ k[u] = k[y]` | any field `F`; covers `k` |
| Layer 1 Dependencies | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes | yes | — |
| Supplier contracts | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes | yes; `isAdditivePolynomial_iff_isPPolynomial` declared in its `Suggested.lean` | — |

- Source locators checked against the text: 7 (Crachiola 2006, Theorem 2.6, the paragraph before it and Example 2.7; Kuroda, Theorem 1.2, Corollary 2.2; Crachiola on Danielewski surfaces, §3, Theorem 3.1, Corollary 3.2).
- Library declarations opened at the pin: Mathlib `Nat.Prime.emultiplicity_choose`, `DirectSum.decompose`, `GradedAlgebra`, `Subalgebra.toSubring`; the supplier's `isAdditivePolynomial_iff_isPPolynomial`, `IsAdditivePolynomial`, `IsPPolynomial`.
- Cross-roadmap citations resolved: AdditivePolynomialsAndWoundUnipotentGroups §1.1, 3 uses. The citations of §§1.4, 1.5, 4.2, 5.3 and 5.5 in AutomorphismsOfTheAffinePlane are unaffected, since no id changes.
- Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and no error. The diff changes only its docstring, so no signature changed. The probe file with the R01 statements gives 15 warnings and no error.
- No file changed outside the folders the pull request names. `metadata.toml` has `topic = "math.AC"` and `core = true`.
- Overlap check: read AutomorphismsOfTheAffinePlane (the one closest roadmap, on main), AdditivePolynomialsAndWoundUnipotentGroups and PolynomialDecompositionAndRittTheory. The classification of additive polynomials is owned by AdditivePolynomialsAndWoundUnipotentGroups §1.1 and now cited. Lüroth's theorem in polynomial form is owned by PolynomialDecompositionAndRittTheory §2.1 and cited. The exponential maps on `k[x, y]` and homogenisation are owned here and consumed by AutomorphismsOfTheAffinePlane. No other open pull request states exponential maps, `ML`, Danielewski surfaces or the Koras–Russell cubic; the only search hits are Riemannian exponential maps.
- Source independence: changed passages only. 9 passages compared with 3 sources: the filtered form of 4.2, the cancellation credit, the Danielewski hypotheses, the 4.5 Check, the 1.5 citation, the 3.2 Checks, the geometric factoriality convention, the new contract and the docstring. Nothing is shared beyond forced formulas and standard terms. Largest share: Kuroda, 20 of about 59 source mentions. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers 4 and 5 are the exponential-map proof of cancellation for the plane (Crachiola and Makar-Limanov 2008; Bhatwadekar and Gupta 2015; Kuroda 2017) and the Makar-Limanov computations that Sai Krishna (arXiv 2023) uses toward characterising affine three-space in positive characteristic. This rests on the README's motivation and Kuroda §1.

Scope: mainstream mathematics — headline targets stated in J. Algebra 284 (2005) and 320 (2008), Proc. Amer. Math. Soc. 134 (2006), J. Algebraic Geom. 15 (2006), J. Pure Appl. Algebra 213 (2009), J. Algebra Appl. 14 (2015), Osaka J. Math. 54 (2017); venues verified from Kuroda's and Sai Krishna's reference lists and arXiv headers.

## Not verifiable

- Nothing in the changed passages. The paywalled sources the previous review listed (Crachiola–Makar-Limanov 2008, Crachiola 2009, Bhatwadekar–Gupta 2015, Freudenburg 2017) are cited only by untouched text, which this review did not recheck.

Automatic checks set aside as false positives: the citation resolver reported the Lean name of the slice theorem as found nowhere, but this roadmap's own `Suggested.lean` declares it (line 73), and the resolver does not search that file.

## Source issues

- **Gap** in Crachiola 2006 (Proc. Amer. Math. Soc. 134; arXiv math/0406414) at the paragraph before Theorem 2.6, p. 5: the source asserts that every nonzero element lies in some `Aᵢ ∖ Aᵢ₋₁` of the filtration; it should assume the filtration separated (`⋂ Aᵢ = 0`); affects a stated result.
- **Gap** in Crachiola 2006 (J. Algebraic Geom. 15; arXiv math/0406415) at the paragraph before Theorem 2.3, p. 6: the source makes the same assertion about the filtration; it should assume the filtration separated; affects a stated result.

## For the human reviewers

- none
