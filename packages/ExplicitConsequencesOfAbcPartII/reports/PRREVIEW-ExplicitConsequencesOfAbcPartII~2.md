# Review of ExplicitConsequencesOfAbcPartII (pull request #7201 at 6ac4690)
**Verdict:** accepted

**Summary.** Accepted, with no findings: every route, constant and Check was recomputed and holds, the fifteen sampled locators match the AAC26 files, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and no format note, none blocking: the Downstream consumers sentence, one sentence of the description, and the headline 10.2(b), which a direct argument proves with a far smaller bound. The head is the one the previous review read, so its two small corrections stand; its format note is withdrawn. One licence point is left to the human reviewers.

## C01 — The Downstream consumers sentence lets P or N alone seem to give both Layers 9 and 10

A reader can take the sentence to mean that a proof of P gives asymptotic Fermat, or that a proof of N gives the run bound, and neither route exists. Under Downstream consumers (line 722): "A roadmap that proves S, N or P over number fields with explicit constants obtains Layers 9 and 10 by substitution." Layer 9 needs P (9.1), or S through ExplicitConsequencesOfAbc §3.3 (9.2); Layer 10 needs N, which S gives through ExplicitConsequencesOfAbc §2.3(c). Nothing in either roadmap derives N from P or S from N.

It would be accurate as: "A roadmap that proves P with explicit constants obtains 9.1; one that proves N obtains Layer 10; one that proves S obtains both, through ExplicitConsequencesOfAbc §3.3 (9.2) and §2.3(c)."

## C02 — The description lists the count of elements of bounded height among results "the library lacks"

The description's prose lists "a count of elements of bounded relative height in one number field with the explicit height gap it implies" among the "unconditional results that the library lacks". Its own summary block says "the count of elements of bounded height is the library's, read in one field", and 4.1 of the README agrees: the count is Tau Ceti `TauCeti.finite_setOf_naiveHeight_le` (DiophantineApproximationAndTranscendence §0.3) applied in F, and "no second Northcott argument is made". I opened the declaration: it bounds the set by `d * (2 * ⌊B⌋₊ + 1) ^ (d + 1)`, which is B_TC of 4.1 at B = 2^d·exp(J).

The item would be right as "the explicit height gap that the library's count implies in one number field".

## C03 — The headline 10.2(b) follows from Q(1, K) in three lines, with a much smaller bound, so it does not test Layer 10

`fermatLastTheoremFor_of_abcBound` is one of the two statements of Layer 10 in `Suggested.lean`, and an implementer can prove it without 3.4, 4.2, 4.3 or 10.1. For coprime positive uⁿ + vⁿ = wⁿ, Q(1, K) gives wⁿ ≤ K·rad(uvw)² ≤ K·(uvw)² < K·w⁶, and w ≥ 3, so n < 6 + log K/log 3. With L = log max(1, K) this is Fermat's last theorem for every n ≥ 6 + L/log 3: n ≥ 6 at K = 1 and n ≥ 7 for K ≤ e, against the n ≥ 31 and n ≥ 43 of 10.2 and the Layer 10 Examples. Since 6 + L/log 3 ≤ 31 + 6L + 6L² for every L ≥ 0, the stated headline is a consequence of the direct argument for every K. Nothing in 10.2 is false.

The smallest repair is a sentence in 10.2 saying that (b) is 10.1 read at d = 1, kept as a test of its constants, and that the direct argument gives n ≥ 6 + L/log 3. The alternative is to state that bound as (b). The remark in the Check of 10.3 that 10.2(b) "reaches 31 instead" would then say which of the two is meant.

## Verified sound

Earlier remarks at this head (the folder is unchanged since the previous review): its C01 and C02 are not repaired and are C01 and C02 above; its question on 10.2(b) is C03, now with the computation. Its format note, that the EllipticCurves item should be cited as §8.6, is withdrawn: on main that item is a bold label in a list under Layer 8 with no id of its own, so "EllipticCurves, Layer 8, the item "Asymptotic Fermat from Szpiro"" is the right citation.

Adversarial pass (values computed on each side):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 | 1+8=9 with (3,100,2), ε=1/10; p=q=r=1; gcd ≠ 1 family; p=0 | exponent 217/3000, 9^(217/3000)≈1.172 vs Q's 9/6^1.1≈1.254; exponent −2−3ε; X=2^(4N+1) with abs(ABC)=2; 2^(N−2−2ε) | holds; controls fail as the Checks say | none |
| 2.1 route | g=gcd(Au,Bv), any sign pattern | ord_ℓ g ≤ ord_ℓ of A, B or C; X ≤ K·abs(ABC)^(2+ε)·X^((1+ε)Σ); division valid for either sign of exponent | holds | none |
| 2.2(a) | (3,100,3), abs(ABC)=2 | 203/300; exponent 767/3000; 2^2.1≈4.287<5; 3000/767≈3.91<4; 5K ≥ 5·2^(−0.1)≈4.67 | holds | none |
| 2.2(b),(c) | (2,100,3), (3,100,2) | 3000/217≈13.82<14; K₉=T₃(198), K′₉=T₃(504); source bounds (5·K 9)⁴, (K 9+1)^14 at T₃(36n+180) | holds, matches source | none |
| 3.1 | X²+1, X²−2, X^e−1, e=1,2,6,7 | 4≤16; 8≤64; e^e≤e^(2e); 6^12≈2.18e9 > 2^30; 7^14≈6.8e11 < 2^42 | holds; crossover at e=7 correct | none |
| 3.2 | 2X²+1, 2X³−1, e=1 | disc −8 = disc ℚ(√−2); −432 = 2²·(−108); (e−1)(e−2)+2e−2 = e(e−1) | holds | none |
| 3.3 | ℚ(i), α=i, β=−i; n=1 | one bad c (c=1), bound n(n−1)/2+1 = 2; S={0} suffices at n=1 | holds | none |
| 3.4 | d=1,2,3; ℚ(i), J=0 | c_gen 0, 32, 300; c_disc 7, 180, 1683; four terms sum to d(d−1)(2d³−d²+d+2); c_disc−c_gen = 2d⁶−2d⁵+5d⁴+2d | holds; J ≥ 1 needed | none |
| 4.1 | ℚ, J=1; ℚ(i), J=0 | 7 ≤ 121 ≤ 4107; 5 ≤ 1458 = 1458 | holds | none |
| 4.2 | d=1,2 | g_B(1)=2·4108=8216; λ(1)=log 2/10≈0.0693; Dobrowolski 0.0880 (d=1), 0.01137 vs λ(2)/2≈0.000158 (d=2) | holds; comparisons true | none |
| 4.3 | x=4, s={2,3}; x=1/9 | log 6 ≤ 2·log 6; rad_ℚ(1/9)=log 6, h=log 9 | holds | none |
| 5.1, 5.2 | C=0; i<j lifts | step(0)=4, step(1)=27, M_C(2) ≥ 256; L_j = L_i^[99^(j−i)] ≥ L_i^[99] | holds; `runStep` is the source's step | none |
| 6.1 | X²+1 at v=(2−i), i=7 and i=2; ramified v | (2−i)²(−1−i) = i−7, ord 2; ord_v(i−2)=1 with 5 not powerful outside 4; ord_v p(i) = e_v·ord_ℓ ≥ 2 | holds | none |
| 6.2 | J ≤ 2, J ≤ 4 | left sides ≤ 0, right sides ≥ 0 (log abs D ≥ 0); definitions equal the source's three | holds | none |
| 6.3 | P₃; J=0; g″=(g+2)^(g+2) | 1+3+2=6=3!; J! ≤ g″ ≤ G(g); (J−1−1/(g″+1)) ≥ J−2 | holds | none |
| 6.4 | 2X−1, x=1/2, D=2 | N_(P₂)(1/2)=log 2; h(x−i) ≤ h(x)+log 2J; G+(g/2)log 2g ≤ 2G ≤ G∘G | holds | none |
| 7.1 | r=1,2 | coefficient r+(2r−2)r+r(r−1)=3r²−2r vs J/2−2=3r²+1; 13≤27, 32≤256 | holds | none |
| 7.2 | r=1, B=27 | L=82; 29³=24389 ≥ 164; j+i ≤ 3B < L; 2B+1 ≤ 2B contradiction | holds | none |
| 8.1 | X²+2, X² | f(0)=2 not powerful; X² not separable | holds | none |
| 8.2 | 6², 23², 32², 39² | differences 493, 495, 497; X²+492X+36 gives 36, 529, 1024, 1521; disc 241920 ≠ 0, so G(2) ≥ 5 | consistent with 8.1 | none |
| 8.3 | X²(X+1), r=3; r=1 | e=(2,1)<3; ord_ℓ f(i)=e_k not ≡ 0 mod r; r=1 trivial | holds; source states r ≥ 2 | none |
| 8.4, 8.5 | λ=12; f=X; r=0 | c=3; squarefree c with primes ≤ r divides r!; f(2)=2; one value suffices at r=0 | holds | none |
| 8.6 | x=246, M=4; x=2, y=3, z=6 | 529−36=493=2·246+1 and 36 ≠ 246²; 25=4+9+12 | Checks correct | none |
| 9.1 | chain L₀…L₅ | (R0) at L₀, (R1) L₁, (R2) L₂, (R3) L₃, (R4) at L_j, j ≥ 4; 8.4 with (L₄, L₅) | holds | none |
| 9.2 | constant against source | C′ d (D e H n) + C e H n with C′=T_(100(d+1))(d+n) | matches | none |
| 10.1 | route inequalities | 4σ+log 2+β ≤ 5+5σ; μ(n−R) ≤ (R/2)(1+β); μ ≤ R/(2(Rg+1)) < 1/g | holds | none |
| 10.2(b) | K=1; K ≤ e; direct argument | S₁=L, R=2(5+L+L²), C_F(1)=3R+1; 31 and 43; direct: n ≥ 6+L/log 3 | holds, weaker than direct | C03 |
| 10.3 | d=1, A=0 | S₁=7, R₁=122, g_B(1)=8216, C_F(1)=1002475, confirmed by `norm_num` on `fermatExponentBound 1 0` | holds | none |
| Downstream consumers | P alone, N alone, S | P gives 9.1 only; N gives Layer 10 only; S gives both | ambiguous | C01 |

Supplier citations:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ExplicitConsequencesOfAbc §2.2(c) | yes (open head) | yes, Q ⇒ Q± for all real ε, K | |
| 2.2 | ExplicitConsequencesOfAbc §2.1(b), §2.2(a), (b) | yes | yes, K_n ≤ K′_n; monotonicity; K ≥ 2^(−ε) | |
| 3.2, 7.1 | DiophantineApproximationAndTranscendence §0.2 | yes (main) | yes, log M = deg·h | |
| 3.4 | ExplicitConsequencesOfAbc §1.1(c) | yes | yes, heights of sums and products | |
| 4.1 | DiophantineApproximationAndTranscendence §0.2, §0.3 | yes | yes, H ≤ 2^d·M; count d(2⌊B⌋+1)^(d+1) | |
| 4.2 | ExplicitConsequencesOfAbc §1.1 | yes | yes, h = h_fin + h_∞ | |
| 4.2, 10.3 | ClassicalArithmeticCompletion §6.6, §6.49, §6.60 | yes (main) | yes, comparison only | §6.60 is for degree ≥ 2 |
| 4.2 | HeightsAndUnits §1.3 | yes (Completed) | yes, ineffective gap | comparison only |
| 4.3 | ExplicitConsequencesOfAbc §1.1–§1.3 | yes | yes, h_fin, norm sums, rad_F | |
| 6.2, 6.3, 9.1 | ExplicitConsequencesOfAbc §3.1 | yes | yes, P(C) and N_f | |
| 6.4 | ExplicitConsequencesOfAbc §1.1(c), §1.2 | yes | yes, 1.2(a), (b) | |
| 9.2 | ExplicitConsequencesOfAbc §2.1, §2.3, §3.2, §3.3 | yes | yes, C₅, S, D_pol, C_pol, the reduction | |
| 10.1 | ExplicitConsequencesOfAbc §1.1(c), §2.3 | yes | yes, N with the discriminant outside | |
| 10.2 | ExplicitConsequencesOfAbc §2.2(a), §2.3(e) | yes | yes, S(1) ⇔ N(1) ⇔ Q(ε, e^C) | |
| 10.3 | ExplicitConsequencesOfAbc §2.1, §2.3 | yes | yes, A₅(d, n) = T₂(2500·2^d·(n+2)) | |

Downstream use: 10.3 (asymptotic Fermat with coefficients, for a roadmap that proves N), 9 clauses: number field of degree ≤ d → Mathlib `NumberField`, `Module.finrank`; a, b ≠ 0, x, y, n → native; h → Mathlib `NumberField.absLogHeight₁`; C_F(d) → `fermatExponentBound` (10.3, with c_disc of 3.4 and g_B of 4.2(a)); N(e, 1, A(e)) → `DiscrOutsideAbcBound` (ExplicitConsequencesOfAbc §2.3); rad_F → `logRadical` (§1.3 there); disc F → Mathlib `NumberField.discr`; root of unity → Mathlib `IsOfFinOrder`; A ≥ 0 → hypothesis. A probe at F = ℚ, a = b = 1, universe 0 elaborates.

Downstream use: 10.2(b) to Tau Ceti `TauCeti.AsymptoticFermat`, 3 clauses: Q(1, K) → `AbcBound` (ExplicitConsequencesOfAbc §2.2); Fermat for n → Mathlib `FermatLastTheoremFor`; asymptotic Fermat → `TauCeti.AsymptoticFermat` (∃ N, ∀ n ≥ N). A three-line probe proof from the headline elaborates.

Downstream use: 9.1(b) to Büchi's problem, 4 clauses: P(C) → `PolynomialValueBound` (ExplicitConsequencesOfAbc §3.1, N_f as `logCountingFunction`); M_C → `runBound` (5.2); the sequence and recurrence → native; the formal-conjectures form → the second statement of 8.2 (README).

- Locators checked against the text: the 15 sampled targets (2.1, 3.2, 3.4, 4.2, 5.2, 6.1, 6.2, 6.3, 8.1, 8.3, 8.6, 9.2, 10.1, 10.2, 10.3) plus 2.2, 4.1 and 4.3, in 17 AAC26 files; the README flags no locator as unverified.
- Library declarations opened at the pins: Tau Ceti `NumberTheory/Height/Counting.lean` (`finite_setOf_naiveHeight_le`), `NumberTheory/EffectiveBounds/UnitHeight.lean` (`unitHeightLowerBound`, `unitHeightLowerBound_le_logHeight₁_of_isIntegral`), `NumberTheory/AsymptoticFermat.lean`, `Analysis/Polynomial/NearestRoot.lean`, `Analysis/Matrix/DeterminantBound.lean`, `RingTheory/Polynomial/Resultant/Discriminant.lean`, `NumberTheory/NumberField/Index/Discriminant.lean`, `AlgebraicGeometry/EllipticCurve/FreyCurve/Szpiro.lean`; Mathlib `RingTheory/Polynomial/Resultant/Basic.lean` (`discr_C`, `discr_of_degree_eq_one`).
- Cross-roadmap citations resolved: ExplicitConsequencesOfAbc at its open head (§1.1–§1.3, §2.1–§2.3, §3.1–§3.3, and its two mentions of this Part II); on main DiophantineApproximationAndTranscendence §0.2–§0.3, ClassicalArithmeticCompletion §6.6, §6.49, §6.60, HeightsAndUnits §1.3, EllipticCurves Layer 8, LogicAndDefinabilityInNumberTheory §4.15–§4.16, HabiroCohomologyFoundations §5.26.
- Parent's Lean bodies: `AbcBound` and `logRadical` are the parent file's, character for character; the parent file states neither N nor P, as the Conventions say.
- Automatic checks: all passed. Dependency check: `depcheck: 41 roadmaps, 135 edges, 0 problem(s)`. No change outside the folder.
- Elaboration: `sorry` warnings only, on the 13 theorems. One-tactic probe (`simp`, `rfl`, `trivial`, `simp_all`, `omega`): none of the 13 closes.
- Signatures: the 24 elaborated types compared with the README; they agree (casts in 2.1 and 3.4 are at the leaves, in ℝ), and no binder is lost.
- Duplication: nothing in the pinned Mathlib or Tau Ceti states k-full numbers, Büchi sequences, a discriminant bound by the Mahler measure in the forms of 3.1, or Fermat from an abc bound.

Overlap check: read ExplicitConsequencesOfAbc (the parent; its scope hands k-full numbers, polynomial values, Büchi sequences and asymptotic Fermat to this Part II and keeps heights, radicals, predicates and constants, cited here) and CyclotomicPolynomialsAndMahlerMeasure on main (owns the discriminant of Φₙ and polynomials of Mahler measure one; leaves Dobrowolski's bound to others); nothing shared.

Source independence: 20 passages compared with 1 source (AAC26, whose text is Lean code: the statements at the 18 locators above, the Conventions' source paragraph and the module docstring), none shared beyond formula-forced definitions, which the Conventions name; largest share AAC26, all 30 locator blocks; contents compared with AAC26's directory layout: independent, the layers follow the dependency lines 1 → 2, 3–4 → 10, 5–7 → 8 → 9.

Research link: the headline targets are the explicit consequences of abc-type predicates in Alpöge–Anonymous–Claude (AAC26, 2026): Büchi's problem, powerful and square values, asymptotic Fermat over number fields of bounded degree. The line from abc to Fermat for large exponents goes back to Oesterlé 1988. Rests on the README and the AAC26 statement files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets … Alpöge–Anonymous–Claude proofs") meets the published, personal and fit tests: AAC26 further/statements and project 05 carry 2.1, 2.2, 3.4 (c_disc), 9.1 and 10.3. Field: number theory. 10.2(b) and c_gen are corollaries proved here. Oesterlé, Astérisque 161–162 (SMF 1988), exp. 694, derives FLT for large exponents from Szpiro/abc. CBirkbeck matches no AAC26 author.

## Not verifiable

- none: every file of the sample is in the sources cache, and every library name was opened at the pins.

## Source issues

- none

## For the human reviewers

- Licence: `IsBuchiSequence` in `Suggested.lean` has the name, binders and body of AAC26 further/statements/BuchiSquaringDefinable.lean; `IsKFull`, `IsPowerfulOutside`, `runStep` and `runBound` repeat source bodies under other names. The README gives AAC26's licence as Apache 2.0.
