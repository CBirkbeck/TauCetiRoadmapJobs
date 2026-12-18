# Review of ExplicitConsequencesOfAbcPartII (pull request #7201 at 6ac4690)
**Verdict:** accepted

**Summary.** Accepted, with no findings. I recomputed every route and Check, including the constants c_gen, c_disc and g_B and the value C_F(1) = 1002475, which also checks against the Lean definition. The fifteen sampled locators match the AAC26 files, and `Suggested.lean` elaborates with no padding. There are two small corrections (an ambiguous sentence under Downstream consumers, and a sentence of the description that contradicts its own summary block) and one format note, none blocking, plus one question on how strong 10.2(b) is meant to be. The human reviewers have one licence point to decide: `IsBuchiSequence` repeats AAC26's Apache-2.0 definition.

## C01 — The Downstream consumers sentence lets P or N alone seem to give both Layers 9 and 10

A reader can take it to mean that proving P gives asymptotic Fermat, or that proving N gives the run bound. The roadmap has no such route. Layer 9 needs P (9.1) or S through the reduction of ExplicitConsequencesOfAbc §3.3 (9.2). Layer 10 needs N, which S supplies through ExplicitConsequencesOfAbc §2.3(c) (S(d, ε, C) gives N(d, ε, max(C, 2)) for 0 ≤ ε ≤ 1). Nothing in either roadmap derives N from P, or S from N. The sentence at line 722 reads "A roadmap that proves S, N or P over number fields with explicit constants obtains Layers 9 and 10 by substitution." It would be accurate as: "A roadmap that proves P with explicit constants obtains 9.1; one that proves N obtains Layer 10; one that proves S obtains both, through ExplicitConsequencesOfAbc §3.3 (9.2) and §2.3(c)."

## C02 — The description lists the count of elements of bounded height among results "the library lacks"

The prose paragraph lists "a count of elements of bounded relative height in one number field with the explicit height gap it implies" among the "unconditional results that the library lacks". The summary block of the same description says the opposite: "the count of elements of bounded height is the library's, read in one field". README 4.1 agrees with the summary block. It calls the count the library's (DiophantineApproximationAndTranscendence §0.3, Tau Ceti `TauCeti.finite_setOf_naiveHeight_le`), read in one field, and says no second Northcott argument is made. Would replace that item with "the explicit height gap that the library's count implies in one number field".

## N01 — The EllipticCurves item is cited by its name rather than its id

In Scope and ownership (line 747), "EllipticCurves, Layer 8, the item "Asymptotic Fermat from Szpiro"" is the unit `#### 8.6 Asymptotic Fermat from Szpiro` of that README. Citing it as EllipticCurves §8.6 would let the citation check resolve it.

## Questions for the author

- Is 10.2(b) meant mainly to show 10.1 at d = 1, rather than to give the best bound under Q(1, K)? The direct argument is sharper for every K. For coprime uⁿ + vⁿ = wⁿ, Q(1, K) gives wⁿ ≤ K·rad(uvw)² < K·w⁶, and w ≥ 3. So FLT holds for every n ≥ max(2, 6 + log max(1, K)/log 3), which is n ≥ 6 at K = 1, against the headline's n ≥ 31 + 6L + 6L². Nothing in the README is false. But if the headline in `Suggested.lean` is meant as the explicit corollary over ℚ, the sharper form costs three lines. What stopped me is only that the intended purpose is not stated.

## Verified sound

Adversarial pass (values computed on each side):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 | 1+8=9, (3,100,2), ε=1/10; p=q=r=1; gcd≠1 family; p=0; u=0 | 9^(217/3000)≈1.172 ≤ K, Q gives K ≥ 9/6^1.1≈1.254; p=q=r=1: LHS ≤ 2^(−2−3ε) < 2^(−ε) ≤ K | holds; the negative controls fail as the Checks say | none |
| 2.1 route | g = gcd(Au,Bv) | ord_ℓ g ≤ ord_ℓ of A, B or C, so g ≤ abs(ABC); radical ≤ abs(ABC)·X^(1/p+1/q+1/r) | holds; needs only 1+ε ≥ 0 and K > 0 | none |
| 2.2(a) | n, n+2 3-full; (3,100,3) | 203/300; exponent 767/3000 > 750/3000; 2^2.1≈4.287 < 5; 3000/767≈3.91 < 4; 5K ≥ 5·2^(−0.1)≈4.67 | holds | none |
| 2.2(b) | m = n±1; (2,100,3) or (3,100,2) | exponent 217/3000; 3000/217≈13.82; n ≤ max(1,K)^14 ≤ (K+1)^14 | holds | none |
| 2.2(c) | K₉, K′₉ | 12·9+90 = 198; 36·9+180 = 504; source bounds (5·K 9)^4 and (K 9+1)^14 with K = T₃(36n+180) | matches the source | none |
| 3.1 | X²+1, X²−2, X^e−1, e = 1..7 | 4 ≤ 16; 8 ≤ 64; e^e ≤ e^(2e); (b) smaller iff e² > 2^(e−1), i.e. 2 ≤ e ≤ 6 | holds | none |
| 3.2 | 2X²+1, 2X³−1, X²+1, e=1 | disc −8 = disc ℚ(√−2); −432 = 2²·(−108); (e−1)(e−2)+2e−2 = e(e−1) | holds | none |
| 3.3 | ℚ(i) with α=i, β=−i; ℚ(√2,√3) | only c = 1 is bad; S needs n(n−1)/2+1 = 2 elements; √2+√3 has degree 4 | holds | none |
| 3.4 | d = 1, 2, 3; ℚ(i) with J = 0 | c_gen = 0, 32, 300; c_disc = 7, 180, 1683; c_disc − c_gen = 2d⁶−2d⁵+5d⁴+2d; four terms sum to c_gen | holds; J ≥ 1 needed (log 4 > 0) | none |
| 4.1 | ℚ, J=1; ℚ(i), J=0 | 7 ≤ 121 ≤ 4107; 5 ≤ 1458 = 1458; e^J ≤ 9^(dJ) for d ≥ 1 | holds | none |
| 4.2 | d = 1, 2 | g_B(1) = 8216; λ(1) = log 2/10 ≈ 0.069; Dobrowolski gap 0.088 (d=1), 0.0114 vs λ(2)/2 ≈ 0.00016 (d=2) | holds, comparisons true | none |
| 4.3 | x=4, s={2,3}; x=2, s={2} | log 6 ≤ 2·log 6; log 2 ≤ 2·log 2; Σ abs(ord_v z)·log N(v) = d(h_fin z + h_fin 1/z) | holds | none |
| 5.2 | C = 0; Lean body | step(0) = 4, step(1) = 27, M_C(2) ≥ 256; `runStep` equals the source's step function | holds | none |
| 6.1 | X²+1 at v = (2−i): p(7) = 50, p(2) = 5 | i−7 = (2−i)²(−1−i), ord 2; i−2 has ord 1, and 5 is not powerful outside 4 | consistent | none |
| 6.4 | 2X−1, x=1/2, D=2, J=2 | N_(P₂)(1/2) = log 2 = log abs(D); G(g)+(g/2)log 2g ≤ 2G(g) ≤ G(G(g)) | holds | none |
| 7.1 | r = 1, 2 | coefficient 3r²−2r vs J/2−2 = 3r²+1; 6r²+r+6 ≤ (r+2)^(r+2): 13 ≤ 27, 32 ≤ 256 | holds | none |
| 7.2 | r = 1, B = 27, L = 82 | 29³ = 24389 ≥ 164; roots at distance ≤ B from bL and from bL+2B+1 | holds | none |
| 8.1 | X²+2, X² | f(0) = 2 is not powerful; X² has disc 0 and is excluded | holds | none |
| 8.2 | 6², 23², 32², 39² | differences 493, 495, 497; X²+492X+36 has disc 241920 ≠ 0, so G(2) ≥ 5 | consistent with 8.1 | none |
| 8.3 | X²(X+1), r = 3 | e = (2, 1) < 3; ℓ exactly dividing g(i) gives ord_ℓ f(i) = e_k, not ≡ 0 mod r | holds | none |
| 8.4 | λ = 12; c = −1; f = X | c = 3; a squarefree c is a product of primes ≤ r, so c divides r!; f(2) = 2 is not a square | holds | none |
| 8.6 | x = 246, M = 4; x=2, y=3, z=6 | 23²−6² = 493 = 2·246+1 but 36 ≠ 246²; 25 = 4+9+12 | Checks correct | none |
| 9.1 | chain L₀…L₅ against the source | (R4) at every L_j for j ≥ 4, as in the source's run-bound chain (P5/NFB/CorollariesCondition3.lean) | matches | none |
| 9.2 | constant | C₅(d, D_pol(e,H,n)) + C_pol(e,H,n) = the source's constant (tower(100(d+1))(d+n) at D, plus Ψ) | matches | none |
| 10.1 | route inequalities | 4σ+log 2+β ≤ 5+5σ+Sσ; μ(n−R) ≤ (R/2)(1+β); μ ≤ R/(2(Rg+1)) < 1/g | holds | none |
| 10.2(b) | K = 1; K ≤ e | n ≥ 31; n ≥ 43; the direct argument gives n ≥ 6 + log max(1,K)/log 3 | holds, weaker than classical | question |
| 10.3 | d = 1, A = 0 | S₁ = 7, R₁ = 122, g_B(1) = 8216, C_F(1) = 1002475, confirmed by `norm_num` on `fermatExponentBound 1 0` | holds; ∑ parses as (ΣB)+1 | none |
| Downstream consumers | P alone, N alone, S | P gives 9.1 only; N gives Layer 10 only; S gives both via ECA §3.3 and §2.3(c) | ambiguous | C01 |

Supplier citations:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ExplicitConsequencesOfAbc §2.2(c) | yes (open head) | yes, Q ⇒ Q± for all ε, K | |
| 2.2 | ExplicitConsequencesOfAbc §2.1(b), §2.2(a), (b) | yes | yes, K_n ≤ K′_n; monotonicity; K ≥ 2^(−ε) | |
| 3.2, 7.1 | DiophantineApproximationAndTranscendence §0.2 | yes (main) | yes, log M = d·h | |
| 3.4 | ExplicitConsequencesOfAbc §1.1(c) | yes | yes, height of sum and product | |
| 4.1 | DiophantineApproximationAndTranscendence §0.2, §0.3 | yes | yes, H ≤ 2^d·M; count d(2⌊B⌋+1)^(d+1) | |
| 4.2 | ExplicitConsequencesOfAbc §1.1 | yes | yes, h ≥ h_fin | |
| 4.2, 10.3 | ClassicalArithmeticCompletion §6.6, §6.49, §6.60 | yes (main) | yes, comparison only | §6.60 is for d ≥ 2 |
| 4.2 | HeightsAndUnits 1.3 | yes (Completed) | yes, ineffective gap | comparison only |
| 4.3 | ExplicitConsequencesOfAbc §1.1–§1.3 | yes | yes, h_fin, norm sums, rad_F | |
| 6.2, 6.3, 9.1 | ExplicitConsequencesOfAbc §3.1 | yes | yes, P(C) and N_f | |
| 6.4 | ExplicitConsequencesOfAbc §1.1(c), §1.2 | yes | yes, 1.2(a), (b) | |
| 9.2 | ExplicitConsequencesOfAbc §2.1, §2.3, §3.2, §3.3 | yes | yes, C₅, S, D_pol, C_pol, reduction | |
| 10.1 | ExplicitConsequencesOfAbc §1.1(c), §2.3 | yes | yes, N with discriminant outside | |
| 10.2 | ExplicitConsequencesOfAbc §2.2(a), §2.3(e) | yes | yes, S(1)⇔N(1)⇔Q(ε, e^C) | |
| 10.3 | ExplicitConsequencesOfAbc §2.1, §2.3 | yes | yes, A₅ = T₂(2500·2^d·(n+2)) | |

Downstream use: 10.3 (asymptotic Fermat with coefficients, for a roadmap proving N), 9 clauses: number field of degree ≤ d → Mathlib `NumberField`, `Module.finrank`; a, b ≠ 0, x, y, n → native; h → Mathlib `NumberField.absLogHeight₁`; C_F(d) → `fermatExponentBound` (10.3, with c_disc of 3.4 and g_B of 4.2(a)); N(e, 1, A(e)) → `DiscrOutsideAbcBound` (ECA §2.3); rad_F → `logRadical` (ECA §1.3); disc F → Mathlib `NumberField.discr`; root of unity → Mathlib `IsOfFinOrder`; A ≥ 0 → hypothesis. Instantiated at F = ℚ, a = b = 1 in a probe file: it elaborates; the glue needs h(1) = 0, for which the pinned Mathlib has no simp lemma.

Downstream use: 10.2(b) to Tau Ceti `TauCeti.AsymptoticFermat`, 3 clauses: Q(1, K) → `AbcBound` (ECA §2.2); FLT for n → Mathlib `FermatLastTheoremFor`; asymptotic Fermat → `TauCeti.asymptoticFermat_iff`. A one-line probe proof elaborates.

Downstream use: 9.1(b) to Büchi's problem, 4 clauses: P(C) → `PolynomialValueBound` (ECA §3.1, N_f as `logCountingFunction`); M_C → `runBound` (5.2); sequence and recurrence → native; the formal-conjectures form → 8.2's second statement (README), a two-step argument.

- Locators checked: the 15 sampled targets plus 2.1, 4.1, 5.1 and 10.2(a), against 30 AAC26 files (9 further/statements, 1 formal-conjectures, 20 project-05). Also Oesterlé 1988, exp. 694, p. 168, for the scope check.
- Library declarations opened at the pins: Tau Ceti `TauCeti/NumberTheory/EffectiveBounds/UnitHeight.lean:45, 61`, `Height/Counting.lean:56`, `NumberField/Index/Discriminant.lean:58`, `Index/Basic.lean:182`, `RingTheory/Polynomial/Resultant/Discriminant.lean:267, 558, 800`, `Analysis/Matrix/DeterminantBound.lean:136`, `Analysis/Polynomial/NearestRoot.lean:151`, `NumberTheory/AsymptoticFermat.lean:40`, `Height/Kronecker.lean:129`, `Height/NumberField.lean:417`.
- Mathlib declarations opened at the pin: `RingTheory/Polynomial/Resultant/Basic.lean:878, 935, 939, 944, 978`, `Analysis/Polynomial/MahlerMeasure.lean:226, 244`, `Algebra/GCDMonoid/Nat.lean:131`. Every name in the supplier contracts was found in its stated file.
- Cross-roadmap citations resolved: ExplicitConsequencesOfAbc at its open head (§1.1–§1.3, §2.1–§2.3, §3.1–§3.3); DiophantineApproximationAndTranscendence §0.2–§0.3; ClassicalArithmeticCompletion §6.6, §6.49, §6.60; HeightsAndUnits 1.3; EllipticCurves §8.6; LogicAndDefinabilityInNumberTheory §4.15–§4.16; HabiroCohomologyFoundations §5.26.
- Automatic checks: all passed. The dependency check reports `depcheck: 41 roadmaps, 135 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` warnings only, on the 13 theorems.
- One-tactic probe: no theorem closed.
- `#check @name`: I compared the 24 elaborated types with the README, and they agree. In 10.3, the universe of `DiscrOutsideAbcBound` and that of F are tied.

Overlap check: read ExplicitConsequencesOfAbc (the parent; its Scope and ownership names this Part II as the owner of k-full numbers, polynomial values, Büchi sequences and asymptotic Fermat) and CyclotomicPolynomialsAndMahlerMeasure (main, and the meta revision); nothing shared. The parent's predicates, heights and constants are owned by ExplicitConsequencesOfAbc and cited here. No roadmap, open or on main, owns powerful numbers, Büchi sequences, Mahler-measure discriminant bounds or abc ⇒ Fermat, and Mathlib and Tau Ceti have none of them at the pins.

Source independence: 22 passages compared with 2 sources. These are AAC26 at every sampled locator, plus an 8- and 10-word shared-run scan of all cached AAC26 files, and Oesterlé 1988. No prose is shared beyond formula-forced statements of about a dozen words. The largest share is AAC26, with 30 of 30 locator blocks. Contents compared with AAC26's repository README and directory layout: independent; the layer order follows the dependency lines.

Research link: the headline targets are the explicit consequences of abc-type predicates in Alpöge–Anonymous–Claude (AAC26, 2026): Büchi's problem in its formal-conjectures form, powerful and square values, and asymptotic Fermat over number fields. The line from abc to asymptotic Fermat goes back to Oesterlé 1988 (Astérisque 161–162). This rests on the README and on AAC26 further/statements, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets … Alpöge–Anonymous–Claude proofs") meets the published, personal and fit tests: AAC26 further/statements and project 05 carry 2.1, 2.2, 3.4 (c_disc), 9.1 and 10.3. Field: number theory. 10.2(b) and c_gen are corollaries proved here. Oesterlé, Astérisque 161–162 (SMF 1988), exp. 694, derives FLT for large exponents from Szpiro/abc. CBirkbeck matches no AAC26 author.

## Not verifiable

- none: every file of the sample is in the sources cache, and every library name was opened at the pins.

## Source issues

- none

## For the human reviewers

- Licence: `IsBuchiSequence` in `Suggested.lean` has the same name, binders (M, x, u) and body as AAC26 further/statements/BuchiSquaringDefinable.lean. `runStep` and `runBound` repeat the bodies of the source's step and run-bound definitions under other names. The README's reference entry gives AAC26's licence as Apache 2.0.
