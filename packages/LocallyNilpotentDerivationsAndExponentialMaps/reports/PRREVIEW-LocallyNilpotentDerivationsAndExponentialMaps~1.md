# Review of LocallyNilpotentDerivationsAndExponentialMaps (pull request #7212 at b3cbc18)
**Verdict:** needs changes

**Summary.** Changes are needed, for four findings: the README's definition of "geometrically factorial" omits the factoriality of `A`, which makes its Scope sentence on transcendence degree two false (a Rees algebra over the real circle is a counterexample); §§1.5, 2.2 and 5.3 use the classification of additive polynomials, which AdditivePolynomialsAndWoundUnipotentGroups §1.1 owns, without citing a provider; three results the Summary calls headline theorems (the transcendence-degree-one structure theorem, the Danielewski invariants and the Koras–Russell theorem) can be stated at the pins but are missing from `Suggested.lean`; and a Check in §3.2 leaves out "nontrivial". There are also seven small corrections and three format notes, none of them blocking. Nothing is left for a human to decide.

## R01 (P2) — With the README's definition of "geometrically factorial", the Scope sentence on transcendence degree two is false

The Conventions (line 88–89) define geometrically factorial as "`AlgebraicClosure k ⊗[k] A` is a domain and a `UniqueFactorizationMonoid`". That puts no condition on `A` itself. Scope (line 775–776) then claims that "a geometrically factorial domain of transcendence degree two is a polynomial ring over the invariants of any nontrivial exponential map". Read with the README's own definition, that claim is false. The actual target (§5.2, Kuroda Corollary 2.2, and `bijective_aeval_of_geometricallyFactorial`) correctly assumes that both `A` and `k̄ ⊗ A` are UFDs. The literature's definition (Sai Krishna, Definition 2.4(9): `B ⊗_k L` is a UFD for every algebraic extension `L`, `L = k` included) also contains the factoriality of `A`.

Counterexample. Let `C = ℝ[x, y]/(x² + y² − 1)` and let `P = (x − 1, y)`. `P` is not principal, but `P² = (x − 1)`. Take `A = ⊕ Pⁿ sⁿ ⊆ C[s]`, the Rees algebra, with `φ(s) = s + t`. Then `A` is a domain of transcendence degree two and `A^φ = C`. Over `ℂ`, put `u = x + iy`. Then `x − 1 = (u − 1)²/(2u)` and `y = (u − 1)(u + 1)/(2iu)`, so `Pℂ[u^{±1}] = (u − 1)`. Hence `ℂ ⊗ A = ℂ[u^{±1}][(u − 1)s]`, which is a UFD. But the plinth ideal of `φ` is `P`, which is not principal, so by §2.3 `A` is not a polynomial ring over `A^φ`.

Smallest repair: in the Conventions, define geometrically factorial as "`A` and `AlgebraicClosure k ⊗[k] A` are unique factorisation domains". Alternatively, write that condition out in the Scope sentence.

## R02 (P2) — The classification of additive polynomials is used without a provider, and AdditivePolynomialsAndWoundUnipotentGroups §1.1 already owns it

The opening of §1.5 (line 213–215) states as a fact that the additive polynomials over a domain are the `c t` in characteristic zero and the `∑ cⱼ t^(pʲ)` in characteristic `p`. The first bullet of §2.2 (line 280–282) depends on the same fact: `n` is a power of `p`, and `Dᵢ(s) = 0` unless `i` is a power of `p`. So does the formula for `F` in §5.3. Neither the *Needs:* line of §1.5 (line 226) nor that of §2.2 (line 296) gives a provider. Layer 1's Dependencies say "No other roadmap", and the supplier contracts do not mention it.

The roadmap that owns this result is on main. AdditivePolynomialsAndWoundUnipotentGroups §1.1 proves that when `p = 0` in `R`, a polynomial is additive exactly when it is a p-polynomial (`isAdditivePolynomial_iff_isPPolynomial`). Its third bullet proves that if `xⁿ` with `n ≥ 2` is additive over a nonzero ring, then `n` is a power of a prime `ℓ` and `ℓ = 0`. That bullet also settles the characteristic-zero domain case: over a domain, `cₙ·binom(n, i) = 0` with `cₙ ≠ 0` forces `binom(n, i) = 0`. The pinned Tau Ceti has the power-series form as well, `PowerSeries.subst_X_add_X_eq_add_iff` and `PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero` (in `TauCeti/RingTheory/FormalGroup/AdditiveSeries.lean`).

Repair:
- Cite `AdditivePolynomialsAndWoundUnipotentGroups §1.1` on the *Needs:* lines of §1.5 and §2.2.
- Name it in the Dependencies of Layers 1 and 2.
- Add a `### From TauCetiRoadmap.AdditivePolynomialsAndWoundUnipotentGroups` entry.
- Turn the sentence in §1.5 into a citation instead of an unsourced claim.

## R03 (P2) — Three headline results the Summary lists can be stated at the pins but are missing from `Suggested.lean`

Line 13 says "The headline theorems are these." The list that follows includes:
- the curves result: a domain of transcendence degree one with a nontrivial exponential map is a polynomial ring over the algebraic closure of `k` in it (§3.1, line 22–24);
- the Danielewski invariants `ML = k[x]` for `n ≥ 2` (§4.5);
- the Koras–Russell theorem: `ML = k[x]` over an algebraically closed field, and `R ≇ k^[3]` over every field (§4.6).

None of these is in `Suggested.lean`, and its module docstring does not say that any of them cannot be stated. All three can be stated against the file's own definitions. The following statements elaborate at the pins, together with a Danielewski analogue over `MvPolynomial (Fin 3) k ⧸ Ideal.span {X 0 ^ n * X 1 - X 2 ^ 2 - aeval (X 0) h * X 2}`; the only warnings are `sorry` warnings:

```lean
open MvPolynomial in
theorem makarLimanov_korasRussell {k : Type*} [Field k] [IsAlgClosed k] :
    let R := MvPolynomial (Fin 4) k ⧸ Ideal.span {X 0 + X 0 ^ 2 * X 1 + X 2 ^ 2 + X 3 ^ 3}
    makarLimanov k R = Algebra.adjoin k {Ideal.Quotient.mk _ (X 0)} := sorry
theorem invariants_eq_integralClosure_of_trdeg_one {k A : Type*} [Field k] [CommRing A]
    [IsDomain A] [Algebra k A] (h : Algebra.trdeg k A = 1) (φ : ExponentialMap k A)
    (hφ : φ.invariants ≠ ⊤) : φ.invariants = integralClosure k A ∧ ∃ s : A,
      Function.Bijective (aeval s : (integralClosure k A)[X] →ₐ[integralClosure k A] A) := sorry
```

The README also gives the tensor-product theorem of §4.4, the main theorem of Crachiola and Makar-Limanov 2005, a Lean name (`makarLimanov_tensorProduct_of_trdeg_one`). It can be stated in the same way.

Repair: state these in `Suggested.lean`. If the Examples are meant as illustrations rather than headlines, an alternative is to move that bullet out of the Summary's list of headline theorems.

## R04 (P2) — The third Check of §3.2 is false for the trivial exponential map

The Check at line 390–391 says that the ring of invariants of an exponential map on an integrally closed `A ⊆ MvPolynomial σ k` with `Algebra.trdeg k A = 2` satisfies the hypotheses of §3.2. For the trivial map, the ring of invariants is `A` itself, of transcendence degree `2`, not `1`. Repair: write "a nontrivial exponential map".

## C01 — `nonempty_algEquiv_mvPolynomial_fin_two_of_mvPolynomial` asks an implementer for nothing

It follows in one step from the previous theorem:
`exact nonempty_algEquiv_mvPolynomial_fin_two (((MvPolynomial.uniqueAlgEquiv A (Fin 1)).symm.restrictScalars k).trans e)` closes it at the pins, and `Fin (1 + 2)` is `Fin 3` by definition. Either mark it as a sanity check of the vocabulary, or keep the second bullet of §5.5 in the README only.

## C02 — Several names do not match between the README and `Suggested.lean`

The README calls the predicate `Subring.IsFactoriallyClosed` (line 83, 255), but the Lean file declares `IsFactoriallyClosed` in the roadmap namespace. Four Lean declarations appear nowhere in the README: `exists_toAlgHom_eq_taylorExpPolynomial`, `ExponentialMap.isFactoriallyClosed_invariants`, `nonempty_algEquiv_mvPolynomial_fin_two_of_mvPolynomial` and `nonempty_algEquiv_of_polynomial_algEquiv_of_ufd`. A reader therefore cannot match §§1.3, 2.1 and the second half of §5.5 to their formal statements. Name each declaration in its README item.

## C03 — The *Needs:* line of §2.2 cites a Mathlib declaration the pin does not have

`Nat.Prime.multiplicity_choose` (line 296) does not exist at the pinned Mathlib. Kummer's theorem there is `Nat.Prime.emultiplicity_choose`, in `Mathlib/Data/Nat/Multiplicity.lean`.

## C04 — The filtered form in §4.2 needs a separated filtration

"Top parts" (line 442–445) are only defined for elements that lie in some `Aₙ` but not in all of them. As written, the filtration is only required to be exhaustive. Example: on `k[x, y]`, take `Aₙ = k[x]_{≤n} + yA`. Then `gr A = k[x̄]` is a domain and the top part of `x` generates it. But for `φ(x) = x + yt` the number `τ` is not defined, because `D₁(x) = y` has no top part. Add "separated (`⋂ Aₙ = 0`)". Crachiola 2006 assumes this tacitly too (see Source issues).

## C05 — The Scope sentence "This roadmap states nothing about automorphisms beyond §5.3" (line 787–788) is too broad

§1.2 builds automorphisms `φ.evalAt r`, §4.1 states the invariance of `ML` under automorphisms, §4.4 says which isomorphisms map `A₁` onto `A₂`, and §4.5 states that every automorphism of a Danielewski surface with `n ≥ 2` maps `x` to `μx`. Write "nothing about automorphisms of `k[x, y]`".

## C06 — The Summary credits Kojima with cancellation over arbitrary fields, but the References lack that paper

The only Kojima entry in References (line 880–881) is the Colloq. Math. paper on exponential maps of `k[x, y]`, which §5.3 cites. The Summary's attribution at line 33–34 refers to a different paper: according to Sai Krishna's introduction (§1, reference [16]), cancellation of `k[2]` over any field is due to Bhatwadekar and Gupta and to H. Kojima, *Notes on the kernels of locally finite higher derivations in polynomial rings*, Comm. Algebra 44 (2016), 1924–1930. Add that entry, or drop Kojima from the parenthesis.

## C07 — The second Check of §4.5 does not test `ML`

For `n = 2`, `h = 1`, the swap `x ↦ y`, `y ↦ x` (line 554–555) does not even define an endomorphism of `R`: it sends `x²y − z² − z` to `xy² − z² − z`, which is not in the ideal. So "not an automorphism" says nothing about `ML(R) = k[x]`. A Check that does test it: for `n = 1`, `h = 1` the swap is an automorphism, while for `n = 2` no automorphism maps `x` outside `k[x]`.

## N01 — Many backticked names of this roadmap's own are declared nowhere

Examples: `ExponentialMap.ofCoeff`, `ExponentialMap.trivial`, `ExponentialMap.ofDerivation`, `ExponentialMap.shift`, `φ.derivation`, `φ.evalAt`, `φ.congr`, `φ.minDegree`, `φ.degree`, `φ.plinthModule`, `φ.plinthIdeal`, `φ.homogenize`, `derksen`, `makarLimanov_tensorProduct_of_trdeg_one`, `bijective_aeval_of_residue_condition`, `bijective_aeval_of_ufd_of_isAlgClosed` and `bijective_aeval_of_baseChange`. Write them as proposed names in prose, or declare the ones the Lean statements need.

## N02 — The preamble of References (line 852–853) describes how the author worked

The sentence "the quoted paper was not consulted directly" is process narrative. A timeless form would be: "Locators marked 'as quoted by' are those the quoting paper gives." The Kojima and Saha entries also lack a year.

## N03 — In the route of §4.3 (line 480), `∑ᵢ aᵢ (x^τ t)ⁱ` treats `τ` as an integer, which it need not be

Write `∑ᵢ aᵢ x^(iτ) tⁱ`.

## Questions for the author

- Kuroda's Theorem 1.2, which the README cites, proves cancellation for finitely generated `A` over any field when `A` and `k̄ ⊗ A` are UFDs of transcendence degree two. The factorial-surface target in §5.5 is restricted to algebraically closed `k`. Is that restriction deliberate, because Kuroda's route goes through Abhyankar–Eakin–Heinzer's Theorem 3.3 over arbitrary fields, which the Scope excludes? If so, would one sentence in the Scope saying so help?

## Verified sound

| target | instances tried | README / Lean side | computed / source side | result |
|---|---|---|---|---|
| 1.1 exponential maps | `x ↦ x+t+t²` on ℚ[x]; `y ↦ y+t+xtᵖ` on 𝔽_p[x,y]; Lean `comp'` | `comp'` reads `φ_s∘φ_t = φ_{s+t}` | `φ_sφ_t(x) − φ_{s+t}(x) = −2st`; `sⁱtʲ`-coefficient gives `DᵢDⱼ = binom(i+j,i)D_{i+j}` (Kuroda (E2)) | holds |
| 1.3 characteristic zero | `D = y∂x + z∂y` on ℚ[x,y,z] | `x ↦ x+yt+zt²/2`, `y²−2xz` invariant | `D(y²−2xz) = 2yz − 2zy = 0`; CML05 §2 says `φ = exp(tD₁)` | holds |
| 1.4 constructions | `(x)`, `(y)` under `y ↦ y+t`; `k[x,1/x]`; `Frac A` | `(x)` stable, `(y)` not; no extension to `k[x,1/x]` | `φ(y) = y+t ∉ (y)[t]`; `x` a unit, not invariant; Crachiola 2006 Lemma 2.5: `Frac(A)^φ = Frac(A^φ)` | holds |
| 1.5 polynomial ring over `B` | `B = ℤ/4`, `x ↦ x(1+2t)`; domain case | not of the form `x + f(t)` off domains | `(1+2s)(1+2t) ≡ 1+2(s+t) mod 4`; over a domain `d² = d` forces `d = 1`, then `a = 1` | holds; classification uncited (R02) |
| 2.1 factorial closedness | `k[xy] ⊆ k[x,y]`; units | algebraically closed, not factorially closed; `Aˣ ⊆ B` | weight-0 argument gives `k(xy) ∩ k[x,y] = k[xy]`; `xy ∈ k[xy]`, `x ∉`; CML05 Lemma 2.1(a)–(c) match | holds |
| 2.2 local slices | `ℚ[x,y,z]/(xy−z²+1)`, `Dz = x`, `Dy = 2z`; Lean slice theorem | `A[1/x] = ℚ[x,1/x][z]`; Lean has no domain hypothesis | `D(xy−z²+1) = 2xz−2zx = 0`; Kuroda Thm 4.1: any commutative ring; injectivity from the `t^(nm)` coefficient `b_m` | holds |
| 2.3 plinth ideal | same `D` | plinth ideal `xℚ[x]` | the `x⁻¹`-part of an element of `A` is divisible by `z²−1`, so `c(0) ≠ 0` is impossible; Kuroda §2 `pl(σ)` | holds |
| 3.1 transcendence degree one | `ℚ(i)[x]` over ℚ | `A^φ = L`, `ML = ℚ(i)` | CML05 Lemma 2.3 over any field gives `ML ∈ {ℚ, A}`, which is false; the README's `L` version and Sai Krishna Lemma 2.7 hold | holds |
| 3.2 normal subalgebras | `k[x²,x³]`; `σ` infinite; trivial `φ` in Check | Lean allows any `σ` | Kronecker substitution has distinct exponents in base `d`; Saha Thm 2.4 "any field"; trivial `φ` has trdeg 2 | statement holds; Check false (R04) |
| 4.2 homogenisation | `y ↦ y+t+xtᵖ`, weights `α, β`; `x ↦ x+t` | `−τ = min(β, (β−α)/p)`; `τ = −1` | Crachiola 2006 Ex. 2.7: `grdeg U = min(β, (β−α)/p)`, same three cases; filtered form needs separation | holds; C04 |
| 4.5 Danielewski | `n ≥ 2`, `h(0) ≠ 0`; `n = 1` | given map; `ML = k[x]` / `k` | relation preserved (`2zxⁿt`, `x²ⁿt²` cancel); `φ_sφ_t(y)` depends on `s+t`; Crachiola Thm 3.1 assumes `deg h < n`, WLOG | holds |
| 4.6 Koras–Russell | both exponential maps | invariants `⊇ k[x,w]`, `k[x,z]` | `x²y+z²` and `x²y+w³` preserved; the source uses `U = −s`; Thm 3.1 needs `k` algebraically closed, as the README says | holds; not in Lean (R03) |
| 5.1 Nakai criterion | `k[x,y]`, `s = xy`, `c = x` | route replaces `s` by `y` | `s̄ = 0` in `A/xA`, `μ = 0`, `s₁ = y`; route steps checked; no finite generation, per Kuroda §2 and Sai Krishna Thm 2.9 | holds |
| 5.2 descent | ℝ-sphere; Rees algebra over the circle | Lean assumes `A` and `k̄⊗A` UFDs | `uv = (1−z)(1+z)` in `ℂ⊗A`; Kuroda Cor 2.2 has the same hypotheses; the Conventions' definition admits the Rees counterexample | Lean holds; R01 |
| 5.3 plane | `D = ∂x + 2x∂y`; `y ↦ y+t+xtᵖ` | `f = y−x²`, `g = x`; `F = t + ftᵖ` | `D(y−x²) = 0`, `Dx = 1`; Kuroda §1 attribution (Rentschler, Miyanishi, Kojima); Saha Lemma 2.6 | holds |
| 4.3 rigidity (Lean) | `A = k`; `A = k[u]`; route inequality | `ML(A[x]) = A` for rigid finitely generated `A` | `ML(k[x]) = k`; `ML(k[u][x]) = k ≠ k[u]`; `m ≥ 1` gives LHS `≥ 0 > −j`; Sai Krishna Thm 2.8, Saha Thm 2.3 | holds |
| 4.4 curve cancellation (Lean) | `n = 0`; `A₁ ≅ k[x]` | finitely generated, trdeg 1, `k` algebraically closed | trivial for `n = 0`; CML05 Cor 3.1, 3.2 have the same hypotheses | holds |
| 5.4 characterisation (Lean) | `xy = z²−1`; `k[x,1/x][y]` | iff `ML = ⊥` | `ML = ℂ` but not a UFD; `ML ⊇ k[x^{±1}]` (units); Sai Krishna Thm 3.2 route | holds |
| 5.5 plane cancellation (Lean) | `A = k[u,v]`; route | any field, any `A` | `A ≅ P/(x)` finitely generated, trdeg 2; not rigid since `ML(P) = k ≠ A`; Saha Thm 1.1 attributes any field to Bhatwadekar–Gupta | holds |
| 5.5 `Fin 1` variant | one-tactic probe | restatement | closes by `exact` with `MvPolynomial.uniqueAlgEquiv` | padding (C01) |
| 5.5 factorial surfaces (Lean) | rigid case | `A ≅ A'` | `A ⊆ A'` algebraic and `A` algebraically closed in `A[x]` give `A = A'`; Kuroda §1 quotes Crachiola 2009 Cor 3.2 with the same hypotheses | holds |
| R03 headlines | Lean probe | absent | Koras–Russell, Danielewski and trdeg-one statements elaborate with only `sorry` warnings | R03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | PolynomialDecompositionAndRittTheory §2.1 | yes, on main | yes: `exists_polynomial_eq_adjoin`, `mem_adjoin_polynomial_iff` | field `Frac B` between `k` and `k(u)` |
| 4.4 | PolynomialDecompositionAndRittTheory §2.1 | yes, on main | yes: polynomial generator of `Frac A ⊆ k(x)` | — |
| Layer 3 Dependencies | PolynomialDecompositionAndRittTheory §2.1 | yes | yes | — |
| Layer 4 Dependencies | PolynomialDecompositionAndRittTheory §2.1 | yes | yes | — |

- Downstream use: cancellation for the plane (§5.5; Summary headline; consumed by AutomorphismsOfTheAffinePlane), 6 clauses: field `k` → Mathlib `Field`; `k`-algebra `A` → Mathlib; `A[x]` → `Polynomial`; `k[x₁,x₂,x₃]` → `MvPolynomial (Fin 3) k`; isomorphism → `AlgEquiv`; route → §§2.1, 3.2, 4.1, 4.3, 5.2 and PolynomialDecompositionAndRittTheory §2.1.
- Downstream use: exponential maps on the plane (§5.3; consumed by AutomorphismsOfTheAffinePlane §2.1), 5 clauses: `φ` → `ExponentialMap` (`Suggested.lean`); nontrivial → `invariants ≠ ⊤`; coordinates → `AlgEquiv` of `MvPolynomial (Fin 2) k`; `k[f]` → `Algebra.adjoin`; form of `φ(g)` → §1.5, whose additive classification has no cited provider (R02).
- Downstream use: homogenisation (§4.2; consumed by AutomorphismsOfTheAffinePlane §2.1 for weights `(p, q)`), 4 clauses: domain → Mathlib `IsDomain`; ℤ-grading → Mathlib `GradedAlgebra`; finitely many homogeneous generators `x, y`; `φ̄` and invariance of top forms → §4.2. All provided.
- Locators checked against the text: 48, in Kuroda (Thms 1.1, 1.2, 2.1, 4.1; Cors 2.2, 4.4; §2 plinth ideal), Crachiola–Makar-Limanov 2005 (Lemmas 2.1–2.3, 4.1–4.5; Cors 3.1–3.3; Remark 2), Crachiola 2006 (Lemmas 2.5, 3.3; Thms 2.6, 3.1; Ex. 2.7; Cor. 3.2), Crachiola on Danielewski surfaces (Thm 3.1, Cor 3.2, Lemma 4.1), Sai Krishna (Remarks 2.5, 2.11; Cor 2.6; Lemma 2.7; Thms 2.8, 2.9, 3.1, 3.2, 5.2; Cors 5.5, 5.6; Q 5.7) and Saha (Lemma 2.2; Thms 2.3–2.5; Lemma 2.6).
- Library declarations opened at the pin: 32 Mathlib (e.g. `Polynomial.CAlgHom`, `AlgHom.equalizer`, `Algebra.trdeg`, `Module.FaithfullyFlat`, `RatFunc.Luroth`, `MvPolynomial.uniqueAlgEquiv`; `Nat.Prime.multiplicity_choose` absent) and 9 Tau Ceti (`Derivation.taylorExpPolynomial`, `coeff_taylorExpPolynomial`, `taylorExp`, `taylorExpAt`, `taylorExpAt_add`, `taylorExpAtEquiv`, `exists_iterate_eq_zero_of_adjoin_eq_top`, `PowerSeries.subst_X_add_X_eq_add_iff`, `…_of_natCast_eq_zero`).
- Cross-roadmap citations resolved: PolynomialDecompositionAndRittTheory §2.1 (main), 4 uses; AutomorphismsOfTheAffinePlane's citations of §§1.4, 1.5, 4.2, 5.3, 5.5 match this README.
- Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` reports only 12 `sorry` warnings. The elaborated types of all 17 declarations were compared with the README: no binder lost, and the generality is equal. The Lean form of §5.3 omits the additivity of `F`, which follows from the axioms.
- Overlap check: read AutomorphismsOfTheAffinePlane, AdditivePolynomialsAndWoundUnipotentGroups and PolynomialDecompositionAndRittTheory; the three closest-roadmap lists are empty. Shared objects: the classification of additive polynomials, owned by AdditivePolynomialsAndWoundUnipotentGroups §1.1 (R02), and the polynomial form of Lüroth's theorem, owned by PolynomialDecompositionAndRittTheory §2.1 (cited). No open pull request outside this one mentions exponential maps, the Makar-Limanov invariant, Danielewski or Koras–Russell.
- Source independence: 22 passages compared with 6 sources (15 sampled locators; the Checks of 1.1, the plinth definition, the routes of 3.2, 4.4 and 5.1, and the docstrings of `ExponentialMap` and `bijective_aeval_of_slice`), none shared beyond forced formulas; largest share Kuroda, about 20 of 60 locator mentions; contents compared with Kuroda (§§1–4): independent.

Research link: Layers 4 and 5 are the exponential-map proof of Zariski cancellation for the plane (Crachiola and Makar-Limanov 2008; Bhatwadekar and Gupta 2015; Kuroda 2017) and the Makar-Limanov invariant computations that Sai Krishna (arXiv 2023) uses toward characterising affine three-space in positive characteristic; README, Kuroda §1, Sai Krishna §1.

Scope: mainstream mathematics — headline targets stated in J. Algebra 284 (2005) and 320 (2008), Proc. Amer. Math. Soc. 134 (2006), J. Algebraic Geom. 15 (2006), J. Pure Appl. Algebra 213 (2009), J. Algebra Appl. 14 (2015), Osaka J. Math. 54 (2017); venues verified from Kuroda's and Sai Krishna's reference lists and arXiv headers.

## Not verifiable

- Crachiola and Makar-Limanov 2008 (J. Algebra 320): Lemma 2.2(a)–(e), the homogenisation in §2 and the sign of its `τ`, Theorem 3.1, Corollary 3.2. Behind a publisher paywall; checked only as quoted by Kuroda, Sai Krishna and Saha.
- Crachiola 2009 (J. Pure Appl. Algebra 213): Theorem 3.1, Corollary 3.2. Behind a paywall; checked as quoted by Kuroda §§1–2 and Sai Krishna Theorem 2.9.
- Bhatwadekar and Gupta 2015: Theorems 2.1–2.7, Lemma 2.4. The publisher page refused access and no open copy was found; the attribution of cancellation over every field is confirmed by Saha §1 and Sai Krishna §1.
- Freudenburg 2017: Theorem 2.24, the discussion after Example 2.27 (Dubouloz), Theorems 10.5, Corollary 10.6, Remark 10.8. Behind a publisher paywall.
- Abhyankar–Eakin–Heinzer (2.6) and Theorem 3.3; Derksen–Hadas–Makar-Limanov; Kojima; Miyanishi 1971 and 1975; Rentschler. The README marks these as quoted; checked against the quoting texts only.

Automatic checks set aside as false positives: the citation resolver reported the Lean name of the slice theorem as found nowhere, but it is declared in this roadmap's own `Suggested.lean`, which the resolver does not search.

## Source issues

- **Error** in Crachiola–Makar-Limanov 2005 (arXiv version) at Lemma 2.3, p. 6: the source says that a transcendence-degree-one domain over any field has AK equal to `k` or to `A`; it should assume `k` is algebraically closed in `A` (`ℚ(i)[x]` over ℚ has AK `ℚ(i)`); affects a stated result.
- **Error** in Crachiola 2006 (arXiv version) at Lemma 2.4, p. 4: the source repeats that statement over any field; it should assume `k` is algebraically closed in `A`; affects a stated result.
- **Gap** in Crachiola 2006 (arXiv version) at Sublemma 3.4, p. 8: the source applies Lemma 2.4 over `k(y, z)` without checking that this field is algebraically closed in the domain; it should note this, which holds because the plane cubic is geometrically integral; affects the proof.
- **Gap** in Crachiola 2006 (arXiv version) at the paragraph before Theorem 2.6, p. 5: the source asserts that every nonzero element lies in some `Aᵢ ∖ Aᵢ₋₁`; it should add that the filtration is separated (`⋂ Aᵢ = 0`); affects a stated result.

## For the human reviewers

- none
