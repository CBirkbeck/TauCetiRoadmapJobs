# Review of CommutativityTheoremsForRings (pull request #3401 at 4ccb6fa)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the README's form of the Artin–Zorn theorem (3.2, and the Summary) concludes "hence a field" for a class of rings that contains the one-element ring, where that conclusion is false; the Lean statement is correct and needs no change. All eleven statements, their routes and their Checks were recomputed and otherwise hold; `Suggested.lean` elaborates with `sorry` as its only warning and no theorem closes under a one-tactic probe. There is one small correction and no format note. The three Canadian Journal papers (Kaplansky 1951, Herstein 1953, Herstein 1957) could not be read, so seven of the eleven locators are unverified against the text; that and three scope or licence facts are left to the human reviewers.

## R01 (P2) — The README's Artin–Zorn theorem concludes "hence a field" although its hypotheses admit the one-element ring

A reader of 3.2 takes away a statement that is false in a case the roadmap's own conventions include, and an implementer who tries to add the field conclusion to the Lean statement as the README words it cannot prove it. Layer 3 "works in a `NonAssocRing R`" (Conventions, line 52), and a `NonAssocRing` may have `0 = 1`. For the one-element ring every hypothesis of 3.2 holds (it is finite, alternative, and there is no `a ≠ 0`), yet it is not a field. The same slip is in the route: "so `A` has no zero divisors and is a finite field (`Finite.isDomain_to_isField`)" (line 449) needs `A` nontrivial, since that declaration assumes `IsDomain` (`Mathlib/RingTheory/LittleWedderburn.lean`, line 176). The source excludes the case: Banakh's rings have two distinct elements `0`, `1` (Ban25 line 24033). The Lean theorem `artin_zorn` concludes only associativity and commutativity and is true as it stands.

The smallest change: in the Summary (line 20) and in 3.2 (line 444) write "hence a field when `0 ≠ 1`" (or state once in the Conventions that the field conclusions of Layer 3 assume `0 ≠ 1`), and in the route treat the one-element ring separately before "`A` … is a finite field".

## C01 — The parenthesis in the route of 3.1 does not say which degree "the least one" is

In the route of 3.1 (line 428–429), "every monomial of degree below the least one is a left-normed product" leaves the reader to guess the referent. What is used is: with `d = d₁ + d₂ + d₃` the least total degree of a nonzero associator, every monomial of degree `i < d` lies in `M_(i−1) · M₁` (Ban25 lines 24261–24262), because associators of smaller total degree vanish. Saying "of degree below `d₁ + d₂ + d₃`" and "is a product `s t` with `t ∈ M₁`" would make the step checkable.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `cartan_brauer_hua` | rational quaternions, `K = ℚ(i)`; `D` commutative; route steps | `(1+k) i (1+k)⁻¹ = (i+j)(1−k)/2 = j ∉ ℚ(i)`; `j i j⁻¹ = −i`; `(a₁−a₂) b = a₂ − a` rederived | holds; Check true | none |
| 1.2 `commute_of_commutator_pow_eq_self` | `n = 1`; quaternions; route steps 1–6 | `N((2k)^n) = 4^n ≠ 4`; `s=(n−1)(m−1)+1` gives `λ^s = λ`; `v u v⁻¹ = u − λ` | holds; exponent `≥ 2` in Lean | none |
| 1.3 `kaplansky_field_lemma` | `𝔽₄/𝔽₂`; `𝔽_p(t^(1/p))/𝔽_p(t)`; `ℚ(i)/ℚ`; `K = L` | cubes in `𝔽₄` are `0, 1`; `(1+2i)/(1−2i) = (−3+4i)/5`, root of `5t²+6t+5`; `y = (1−η)(η−ε)⁻¹` | holds; `K = L` excluded in Lean | none |
| 1.4 `kaplansky` | `n = 0`; quaternions `x = 1+i+j`; finite `D` | `x² = −1+2i+2j = 2x−3`; `(1+√−2)²/3 = (−1+2√−2)/3`, root of `3t²+2t+3` | holds; `n ≥ 1` in Lean | none |
| 1.5 `faith` | `K = D`; `ℤ ⊂ ℚ`; quaternions `K = ℚ(i)`; route steps 0–3 | `a⁻¹ = a^(n−1)(a⁻¹)^n`; `b(u₁ⁿ−u₂ⁿ) = aⁿ(a−1)+u₂ⁿ−a u₁ⁿ`; `(a−1)(aⁿ−w)=0` | holds for a proper subring | none |
| 1.6 `infinite_conjugates` | quaternions `a = i`; `Z(D)` finite and infinite | `(1+tk) i (1−tk) = (1−t²) i + 2t j`; `a = (cμ−λ)(1−c)⁻¹` central if `c ≠ 1` | holds | none |
| 2.1 `kaplansky_of_jacobson_eq_bot` | `M₂(𝔽₂)`; 16-element triangular ring; zero ring | `E₁₁ⁿ = E₁₁` not central; `(a+N)² = a + N²`, `N² ∈ 𝔽₂E₁₃` central; radical = strictly upper | holds; Check true | none |
| 2.2 `herstein_commutatorIdeal_nil` | 16-element ring; zero multiplication; route steps 1–4 | commutator ideal `{0, E₁₃}`, `E₁₃² = 0`; `[r,s][s²,s] = [rs²,s²]` is the image of `r` | holds without identity | none |
| 2.3 `herstein_commutator_periodic` | `powSucc c 0`; `M₂(𝔽₂)`; unitization; route steps 1–5 | `E₁₁E₁₂−E₁₂E₁₁ = E₁₂`, `E₁₂² = 0`; `(xe−exe)² = 0`; `(rb−br)a = (ra)b−b(ra) = 0` | holds; `n ≥ 1` on `powSucc` is `k ≥ 2` | none |
| 3.1 `artin` | octonions over `𝔽₃`; nucleus only; Bruck–Kleinfeld form with `A={a}`, `B={b}`, `C=N` | `7·6·5 − 7·6 = 168` basis triples with associator `±2e ≠ 0`; `(A,B,C) = 0` | holds; matches Ban25 line 24227 | C01 |
| 3.2 `artin_zorn` | one-element ring; octonions over `𝔽₃`; associative case | zero ring: hypotheses vacuous, not a field; `(1+i+j)(1−i−j) = 3 = 0` | Lean true; README "hence a field" false at `0 = 1` | R01 |
| `powSucc`, `AlternativeLaws`, `associativeNucleus` | monoid; `Octonion`; `1`, `−1` | `powSucc x n = x^(n+1)` proved in file; laws agree with `left_alternative`, `right_alternative`; `1, −1` nuclear | determine their objects | none |

- Source locators checked against the text: 6 (HMM13 line 93 and lines 1135–1161; BD12 lines 18–19; Ban25 lines 24128–24137, 24189–24194, 24227–24280, 24283–24295; printed pages 480–484 agree).
- Library declarations opened at the pin: 22 Mathlib (for example `Mathlib/RingTheory/LittleWedderburn.lean` 169, 176; `Mathlib/FieldTheory/JacobsonNoether.lean` 57, 112; `Mathlib/RingTheory/SimpleModule/Basic.lean` 119, 520, 561, 573; `Mathlib/GroupTheory/Index.lean` 806, 950), 2 Tau Ceti (`TauCeti/Algebra/Octonion/Basic.lean` 672, 684); all exist with the stated content.
- Duplication by object: no Cartan–Brauer–Hua, Kaplansky, Faith, Herstein, Artin or Artin–Zorn statement, no alternative-ring class and no nucleus in pinned Mathlib or Tau Ceti; `Mathlib/RingTheory/LittleWedderburn.lean` line 32 names Artin–Zorn as not yet formalised. No roadmap on main or open states them.
- Cross-roadmap citations resolved: 0 (the README names no supplier roadmap).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Elaboration: `sorry` the only warning (11); one-tactic probe (`simp_all`, `rfl`, `infer_instance`) closes none of the 11; the 14 elaborated types compared with the README, no binder lost, nothing changed.
- Pull request text read against the head: no sentence contradicted.
- Overlap check: read SemisimpleAlgebras (main), SemisimpleAlgebras (open revision); nothing shared.

Source independence: 8 passages compared with 3 sources, none shared (longest common run 6 words, in a forced phrase); largest share Ban25 and Herstein 1957, 7 of about 29 locators each; contents compared with Ban25 (Layer 3 uses two results of its §30.3 only): independent; Herstein 1957, Herstein 1953 and Kaplansky 1951 could not be read.

Research link: Hazrat–Mahdavi-Hezavehi–Motiee (2013) and Bien–Dung (2013) build on Cartan–Brauer–Hua, Kaplansky's and Faith's theorems and Herstein's conjugates theorem; Bien–Dung generalise Faith's theorem toward Herstein's open conjecture on radical subnormal subgroups. Rests on the sources read (HMM13 §1 and §5, BD12 §1).

## Not verifiable

- Kaplansky 1951 (1.1, 1.3, 1.4, 2.1, the Example of Layer 2): the publisher's page is on a host the sources service does not class as open; no other legal copy sought.
- Herstein 1953 (2.2, Theorems 1–4, p. 240): same.
- Herstein 1957 (1.2, 2.3; Theorem 1, Lemmas 2–3, Theorems 4–6, pp. 583–586): same.
- The README's description of the two public Lean developments (atlas-lean, lean-pool): the repositories were not opened.

## Source issues

- **Misprint** in Ban25 at the proof of Theorem 30.3.1, printed p. 484: the source normalises to the first and second monomials being `a` and `b`, and later writes the associator with the second monomial repeated; it should be the first and third monomials, and the associator of all three; affects nothing.
- **Misprint** in Ban25 at the opening of §30.3, printed p. 483: the source announces that every finite alternative ring is a field; it should say every finite alternative divisible ring, as Theorem 30.3.3 does; affects nothing.

## For the human reviewers

- **Not tested.** Herstein 1957 shares the largest count of locators (7 of about 29) and could not be read; nor could Kaplansky 1951 and Herstein 1953. Wording and theorem numbers of 1.1–1.4, 2.1–2.3 were not compared with them.
- **Licence.** `README.md` line 492 records that atlas-lean carries a notice restricting use for machine-learning models; the README says no statement is taken from it. The repository was not opened in this review.
- **Scope.** 3.1 and 3.2 cite only an arXiv preprint of a book (Ban25, version 16); the other sources are refereed papers of 1951–1957 and two arXiv papers of 2013.
