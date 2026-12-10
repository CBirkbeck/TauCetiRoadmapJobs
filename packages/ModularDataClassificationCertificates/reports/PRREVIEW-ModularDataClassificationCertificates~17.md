# Review of ModularDataClassificationCertificates (pull request #4815 at b6ffc0a)

**Verdict:** needs changes

**Summary.** Needs changes, for two reasons, both in the new section 3.3.5. Its S-unit step is left as an unowned obligation although SubspaceTheorem §8.2, on main, states exactly that finiteness theorem on the same Mathlib carriers (R01); and the fusion bound that 3.3.5 exists for, with the finite-fibre count of 3.3.3, is statable at the pins and absent from `Suggested.lean` (R02). The mathematics of 3.3.3 and 3.3.5 was recomputed and is correct, as are the constant, the 5376 divisors and all twelve rows of the budget table; every finding of the previous review is repaired. There are two small corrections and two format notes, none blocking; the scope questions stay with the human reviewers.

## R01 (P2) — The S-unit finiteness that 3.3.5 rests on is stated by SubspaceTheorem §8.2 on main, and 3.3.5 leaves it as an unowned obligation

The Needs line of 3.3.5 (lines 669–676) lists "proper S-unit finiteness and projective normalization" beside Mathlib's `Set.unit`, says the Mathlib files "supply carriers and valuation identities, not proper equation finiteness", and closes (line 683) with "its native number-field/S-unit assembly is a separate obligation". An implementer reads this as a deep theorem that nobody in the repository plans, so the bound H of 3.3.3–3.3.5 looks conditional on work with no owner; the only citation is to Evertse's paper, and a citation is not a supplier.

The theorem has an owner. SubspaceTheorem §8.2 ("The unit equation in `n` variables", `TauCetiRoadmap/SubspaceTheorem/README.md`, with `finite_setOf_sum_unit_eq_one` in its `Suggested.lean`) proves: for `S : Finset (HeightOneSpectrum (𝓞 K))` and `a : ι → K`, only finitely many `x : ι → Kˣ` with every `x i ∈ S.unit K` satisfy `TauCeti.IsNondegenerateSolution a x`, that is `∑ a i * x i = 1` with no vanishing nonempty subsum (the predicate is in the pinned Tau Ceti, `TauCeti/NumberTheory/UnitEquation/Nondegenerate.lean`). With `ι = Fin r`, `a = 1` and `x_m = d_m²/δ` this is the statement 3.3.5 needs: the sum is 1 and every nonempty subsum is positive in the chosen embedding. It is on the carriers 3.3.5 already names, in affine form, so the coordinate −1, the adjoined infinite places and the projective normalization are not needed for the Lean route.

Cite SubspaceTheorem §8.2 in the Needs line of 3.3.5 in place of "proper S-unit finiteness and projective normalization", name it in "Ownership, references and credits" as the supplier of the unit equation, and drop "proper S-unit finiteness" from the list of what "the conditional S-unit route still needs" (line 659). Evertse's Theorem 1 stays as the source. The description's "proper S-unit … assemblies remain unproved" then names the supplier too.

## R02 (P2) — The fusion bound of 3.3.5 and the fibre count of 3.3.3 are statable at the pins and are not in `Suggested.lean`

The summary announces "finite raw fibres of each fusion key" and "the fixed-field proper S-unit reduction for a numerical fusion bound"; 3.3.5 says "The target is abstract uniform finiteness of the fusion coefficients". `Suggested.lean` states only the last, spectral step (`fusion_bound_of_finite_dimensions`), and its docstring says "number-field/S-unit coverage is separate" without saying that the target is not statable. It is statable: 3.3.5 uses only the spectral conditions, `S²=δC`, a number field with an embedding and a finite set of primes, none of the norm, indicator or Galois carriers. Appended to the file, the following elaborates with `sorry` as its only warning.

```lean
open NumberField IsDedekindDomain in
theorem fusion_bound_of_prime_support (K : Type) [Field K] [NumberField K] (φ : K →+* ℂ)
    (P : Finset (HeightOneSpectrum (𝓞 K))) :
    ∃ H : ℕ, ∀ (a : NumericalInput r) (n : Fin r → Fin r → Fin r → ℕ)
      (s : Matrix (Fin r) (Fin r) K) (δ : 𝓞 K),
      (∀ i j, a.S i j = φ (s i j)) → SpectralConditions a →
      (∀ i, (dimensions a i).im = 0) → Function.Involutive a.dual →
      a.S * a.S = dimensionSquared a • chargeMatrix a →
      φ (δ : K) = dimensionSquared a →
      (∀ v : HeightOneSpectrum (𝓞 K), v ∉ P → δ ∉ v.asIdeal) →
      (∀ i j k, verlinde a i j k = (n i j k : ℂ)) → ∀ i j k, n i j k ≤ H := by
  sorry
```

The same holds for the first half of 3.3.3: for a fixed key `n`, the set of matrices `a.S` with `SpectralConditions a` and `verlinde a = n` is finite, of cardinality at most `r ^ r` (the argument of lines 512–521 uses nothing else; a statement with `Set.Finite` and `Set.ncard` elaborates as well). State both under Layer 3, and let the docstring say that only the twist count of 3.3.3 and the equivalence of 3.3.4 need the full predicate.

## C01 — 3.3.5 does not say which field and primes cover FullAdmissible data, though 3.3.1 supplies them

Line 635 says "The fixed K and Σ must cover every allowed input, not one candidate" and stops, and 3.3.4 (lines 568–569) still says "For 3≤r≤12 the remaining input for this abstract route is H". A reader concludes that H is open. By the README's own clauses it is not: for FullAdmissible data of rank at most twelve, N divides C (3.3.1), the entries of S are integers of ℚ(ζ_N) ⊆ ℚ(ζ_C) (1.2, third bullet), and the primes of the norm of D² are those of N (1.2, sixth bullet), so every prime ideal of ℚ(ζ_C) containing δ lies above one of 2, 3, 5, 7, 11, 13, 17, 19, 23. One field and one finite set of primes cover the class. Say so in 3.3.5, and change the sentence of 3.3.4 to name what is then left: the norm-to-ideal-support adapter of line 633 and the supplier of R01.

## C02 — The description does not name the supplier of the unit equation

"The fixed-field, literal norm-to-ideal-support, proper S-unit and finite-normalization assemblies remain unproved" presents the unit equation as this roadmap's open work. After R01 the right text is: "proper S-unit finiteness is SubspaceTheorem §8.2; the fixed-field and norm-to-ideal-support adapters are targets here", and the dependency list gains no entry, since that roadmap is on main.

## N01 — The key set of 3.3.3 is TeX outside a code span, and two letters are used twice in 3.3

Line 509: `{0,…,H}^{(Fin r)^3}` stands in running text; put it in a code span. In 3.3.1–3.3.2 K is the set of 5376 divisors, in 3.3.5 the number field; Σ is both the summation sign and the set of primes in 3.3.5. Another letter for one of each would help. Line 377 points FullAdmissible to "§§1.1–1.2", while 1.2 defines it with the lift predicate of §2.1.

## N02 — One docstring line of `Suggested.lean` runs past 100 characters

Line 13 of the module docstring; "Section3.3.5" in the README summary (line 16) lacks its space.

## Previous findings

- R01 of the review of `c923202` (non-finiteness sentences of 3.3.3) — repaired: 3.3.3 now proves "each fixed fusion key has at most r^r C^(r−1) FullAdmissible raw inputs", and 3.3.4 says "its FullAdmissible raw image for a fixed key is finite".
- R02 (order bound absent from Lean) — repaired: `level_dvd` is in `Suggested.lean` and elaborates; the docstring says "The finite order bound uses only the existing linear congruence-representation carrier."
- C01 (phase of equation (17)) — repaired in the text: "equations (16), (17) and (39) agree on the phase ζ₄^(−α)". Not reread in the source this round (see Not verifiable).
- C02 (3.3.4 formal) — repaired: "This is a bookkeeping lemma assembling independently proved branch statements."
- C03 (description) — repaired: "The open input for this abstract finiteness route is H, not fibre finiteness."
- N01 (process sentences) — repaired: the sentences quoted there are gone.
- N02 (K over two lines) — repaired: K is in a fenced block.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | BraidedFusionAndModularData §1.1 | yes (open new-roadmap pull request, named in the description) | yes: trace S-matrix, symmetry, unit row | |
| 1.3 | BraidedFusionAndModularData §2.2 | yes | yes: Verlinde formula for modular C | |
| 1.3 | BraidedFusionAndModularData §§3.1–3.2 | yes | yes: Gauss sums τ±; `(ST)³=τ⁻S²` in the inverse-twist convention | 1.3 conjugates it, as it says |
| 1.3 | PivotalSpherical Layer 10 | yes (main) | yes: balanced and ribbon structure | |
| 2.1 | BraidedFusionAndModularData §3.2 | yes | yes: the presentation `⟨s,t | (st)³=s², s⁴=1⟩` is a target there | |
| 3.2 | BraidedFusionAndModularData §§1.1, 2.2, 3.1–3.2 | yes | yes, and 3.2 says they supply nothing more | |
| 3.3.1–3.3.4 | no other roadmap | — | — | Needs lines name sections of this README only |
| 3.3.5 | no other roadmap | — | no: the unit equation is named in prose only | SubspaceTheorem §8.2 on main states it (R01) |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.3.1 constant and K | product; divisor count | 2⁶·3³·5²·7·11·13·17·19·23 = 321253732800; 7·4·3·2⁶ = 5376 | as stated | none |
| 3.3.1 square-unit sizes | 2^e, e=1..8; 3^e; 5^e; 7²; 29 | 1,1,1,2,4,8,16,32; 1,3,9,27; 2,10,50; 21; 14 | max exponents 6,3,2,1; p ≤ 23 | none |
| 3.3.1 budget table | enumeration of all 5376 divisors | (8,24),(18,120),(30,168),(34,240),(57,840),(71,840),(87,1680),(124,2520),(155,3360),(196,9240),(263,10920),(298,18480); cost(18480)=12 | all rows agree | none |
| `level_dvd` | r=0; n=1; rank one | GL₀ trivial, order 1, n=1; ZMod 1 trivial; abelianisation ℤ/12, 12 divides C | true in the degenerate cases | none |
| 3.3.3 eigenvector identity | substitute Verlinde, SS†=δI, symmetry | `Σ_k N_ij^k S_mk = (S_mi/d_m)S_mj`; δ ≥ \|d_0\|² = 1 so rows independent; S_mi = λ^(0)_m λ^(m)_i | ≤ r^r matrices; holds under `SpectralConditions` alone | R02 |
| 3.3.5 codegree | conj S = SC⁻¹ = SC from SS†=δI, S²=δC | f_m = Σ_i S_mi·conj(S_mi)/d_m² = δ/d_m² | integral; x_m = 1/f_m a Σ-unit | none |
| 3.3.5 unit equation | subsums of (x_0,…,x_(r−1)) | all x_m > 0, Σ x_m = 1, every nonempty subsum > 0 | nondegenerate in the sense of SubspaceTheorem §8.2 | R01 |
| 3.3.5 triangle bound | row norm, Verlinde | \|S_li\| ≤ √δ; \|N\| ≤ δ⁻¹·δ^(3/2)·Σ 1/\|d_l\| = Σ 1/√x_l | as stated | none |
| `fusion_bound_of_finite_dimensions` | B = ∅; one tuple | vacuous, H = 0; H = ⌈√δ Σ 1/\|d_l\|⌉ depends on the tuple only | true | none |
| 3.3.5 for FullAdmissible | K = ℚ(ζ_C), primes over the nine primes of C | N ∣ C; primes of norm(D²) = primes of N; 𝔭 ∋ δ ⇒ 𝔭 ∣ p ∣ N | one (K, Σ) covers ranks ≤ 12 | C01 |
| 3.3.5 in Lean | probe on `NumberField`, `HeightOneSpectrum (𝓞 K)` | elaborates, `sorry` only | statable, absent | R02 |
| 3.1 rank two | N_11^1 = d − 1/d = n; balancing −1 = θ² + nθd | n=0: d=±1, θ=±i; n=1: θ+θ⁻¹=−d, h=2/5,3/5 or 1/5,4/5; n≥2: \|n·d\| > 2 for a conjugate | exactly eight members | none |
| 3.1 members | (ST)³ − p⁺S² numerically, eight members; non-member d=1, h=1/2 | 0 for all eight; 2.0 for the non-member | members satisfy the core | none |
| `rank_one_classification` | N=0, any N | twists⁰=1; one permutation of Fin 1; (ST)³=1=p⁺S² | iff holds; marked a sanity check | none |
| 2.1 / `lift_relations` | general α | ρs² = (−1)^α δC/D²; (ρsρt)³ phase e^(−2πiα/2)·e^(−2πic/8)·D e^(2πic/8)·δ/D³ = (−1)^α | holds | none |
| `verlinde_associative` | unit rule | n_0i^j = δ⁻¹Σ_l S_li conj(S_lj) = δ_ij | holds | none |
| 1.3 Check | ℤ/3, θ=(1,ω,ω) and inverted | p⁺ = i√3, (ST)³ − p⁺S² = 0; inverted twists: defect 5.196 | as stated | none |
| 1.1 adapters | unitary row, rank one s_uu = −i | D²\|s_uu\|² = 1; −1/(−i)² = 1 | sign needed, as stated | none |
| 2.2 | Prop 4.1, Lemma 5.3, Props 5.2, 5.4 | q−k ≤ (r−k)/4; d_i² = 1 + K g_i; i ∈ Z′_i so g′_i ∣ d_i and ∣ d_i²−1 | as stated (ABPP2023 lines 428, 492–496, 504, 515) | none |

- Downstream use: rank-two classification (3.1, `rank_two_classification`), 4 clauses: raw input → `NumericalInput`; core → `CoreConditions`; integer Verlinde and balancing → `verlinde`, `SourceBalancing`; list → `rankTwoMembers`. All provided.
- Downstream use: fusion bound for a fixed field and primes (3.3.5), 6 clauses: entries in K → Mathlib `NumberField`, a ring homomorphism to ℂ; spectral conditions → `SpectralConditions`; S²=δC → `chargeMatrix`; prime support → `HeightOneSpectrum (𝓞 K)`; unit equation → no provider named (R01: SubspaceTheorem §8.2); bound → `fusion_bound_of_finite_dimensions`. Not stated (R02).
- Downstream use: conditional exhaustiveness for ranks 3–11 (3.2): FullAdmissible → 1.2 with 2.1; lists → Appendix G as a README target; realization and the §VI inputs → explicit hypotheses with BraidedFusionAndModularData §§1.1, 2.2, 3.1–3.2. Not statable at the pins, as the docstring says.
- Source locators checked against the text this round: Evertse Theorem 1 (printed p. 227; c > 0, 0 ≤ d < 1, S containing the infinite primes); Bruillard–Ng–Rowell–Wang §3.2, Theorem 3.19, Algorithm 4.1, Proposition 4.3, Question 4.6; ABPP2023 Propositions 4.1, 5.2, 5.4, Lemma 5.3, the counts; Ng–Wang–Wilson v1 Remark 2.2, Lemma 2.9, Theorem 2.10, Propositions 2.11, 3.2, 4.9–4.11, Theorem 4.7, §§4.1–4.5 with their pages.
- Library and roadmaps opened: `TauCeti.IsNondegenerateSolution` (`TauCeti/NumberTheory/UnitEquation/Nondegenerate.lean`), SubspaceTheorem §§8.1–8.2 and `finite_setOf_sum_unit_eq_one`, DiophantineApproximationAndTranscendence §2.4, Mathlib `Set.unit` through the probe.
- Elaboration: `Suggested.lean` elaborates with seven `sorry` warnings and nothing else; `#check` of the declarations compared with the README: `chargeMatrix` has no `[NeZero r]` binder and needs none. One-tactic probes (`simp`, `infer_instance`) close none of `rawEquivalent_equivalence`, `rank_one_classification`, `fusion_bound_of_finite_dimensions`.
- Dependency check: `depcheck: 30 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the folder.
- Pull request text: adds a new roadmap; the description matches the head (seven omitted proofs, `level_dvd`, 5376, 298, 18480, Evertse at c=1, d=0) except C02; the open supplier is named.
- Overlap check: read BraidedFusionAndModularData, SubspaceTheorem, DiophantineApproximationAndTranscendence (no roadmap on main is close in vocabulary); the categorical S-matrix, Verlinde formula, Gauss sums, projective relations and the `SL₂(ℤ)` presentation are owned by BraidedFusionAndModularData and cited; finiteness of the S-unit equation over a number field is owned by SubspaceTheorem §8.2 and not cited (R01); numerical admissibility, raw equivalence, the lifts, the level bound, the fibre count and the lists are this roadmap's.
- Source independence: 10 passages compared with 4 sources (3.3.5 with Evertse §1 and with Bruillard–Ng–Rowell–Wang §3.2 and §4.1; 2.2 with ABPP2023 §§4–5; 2.1 with Ng–Wang–Wilson §2 and §4), none shared beyond formulas and hypotheses; 3.3.5 argues by codegrees and valuations where its source uses the Cauchy theorem. Largest share Ng–Rowell–Wen, about 90 of 130 locators; its text and contents were not read this round.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023); 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 3.3.5 transfers the S-unit argument of Bruillard–Ng–Rowell–Wang (2016, rank-finiteness) with Evertse (1984) to numerical data; rests on the README and the four texts read.

## Not verifiable

- Ng–Rowell–Wen, arXiv:2308.09670v2 (Propositions II.1 and II.4, equations (14)–(17), (24)–(29), (39), (41), Definition II.5, §VI, Appendix G §1 pp. 208–209): requested from arXiv through the sources service; the text of this very long preprint was not available before the review closed. The locators of 1.1, 1.2, 2.1, 3.1, 3.2 and 3.3.1 into it were not reread this round; the previous review read them at these numbers.
- EGNO Proposition 8.13.8: not read.
- Nobs–Wolfart (Hauptsatz 1 and 2, §6, Satz 8): not read; the README cites it through Ng–Wang–Wilson and owns the statements.
- The published numbering of Ng–Wang–Wilson against arXiv v1; the README ties its locators to v1.
- Ng–Rowell–Wen, Ng–Wang–Wilson, Evertse and Bruillard–Ng–Rowell–Wang are not in the roadmap's source manifest.

Automatic checks set aside as false positives: none (the TeX hit on the key set of 3.3.3 is real and is N01).

## Source issues

- none

## For the human reviewers

- Scope: the lists of Layer 3 come from a computer search; Ng–Rowell–Wen v2 is an arXiv preprint of several hundred pages, mostly tables, and this review could not reread it.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe its tables. The preprint's licence was not examined.
- Scope: 3.3.1 (level bound, budget table), 3.3.3 (fibre count) and 3.3.5 (numerical S-unit reduction) are the roadmap's own derivations; no cited source states them for numerical data. They were recomputed here.
- Scope: 2.1 owns irreducibility and invariance of the selected Weil models, which its source takes from Nobs–Wolfart; that text was not read.
- Scope: the credits line (README line 721) and the description name machine assistance in drafting and source review.
- Not tested: the wording and the arrangement of the README were not compared with Ng–Rowell–Wen, the source with the largest share of the locators, this round.
