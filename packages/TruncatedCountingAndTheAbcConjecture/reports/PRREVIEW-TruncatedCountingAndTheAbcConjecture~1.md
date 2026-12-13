# Review of TruncatedCountingAndTheAbcConjecture (pull request #5542 at 54851d3)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: §3.3 states Roth's inequality with a type at the archimedean place only, and leaves out the other places of the theorem it cites, for a reason about the library that does not hold (the several-places statement elaborates at the pins with one small definition). Every other statement survived the adversarial pass: the nine sections were recomputed, the three readable sources (Vojta, Billerey, Langevin) support their locators, and the eight theorems elaborate and none closes in one tactic. There are no small corrections and two format notes. Two sources (van Frankenhuysen, Elkies) could not be read, which is for the human reviewers to weigh.

## R01 (P2) — §3.3 keeps only the place at infinity of the theorem it is built to reach, and the reason given for dropping the other places is not true at the pins

The roadmap's third headline is the deduction of Roth's inequality with a type from the abc conjecture with an error function. The scope paragraph (lines 442–446) says of the cited Theorem 4.3 that its other places "are left out: the sum over a finite set of primes `p` of the closeness to points of `ℚ̄_p` has no carrier at the pins that avoids a local instance `Fact p.Prime` for each index". A reader who wants the theorem in the form in which Roth's theorem is used arithmetically (Ridout's form, finitely many places) finds a one-place case in its stead, and the stated obstacle is a matter of Lean encoding, which is no reason to narrow a README target.

The obstacle is also not there. Mathlib has `PadicAlgCl` with its norm (`Mathlib/NumberTheory/Padics/Complex.lean`), and the instance can be passed explicitly from a `Nat.Primes` index. The following elaborates at the pins (`sorry` the only warning), with one definition with a real body:

```lean
noncomputable def padicCloseness (p : Nat.Primes) (x : ℚ) (α : @PadicAlgCl p.1 ⟨p.2⟩) : ℝ :=
  haveI : Fact p.1.Prime := ⟨p.2⟩
  max 0 (-Real.log ‖algebraMap ℚ (PadicAlgCl p.1) x - α‖)
example (ψ : ℝ → ℝ) (S : Finset Nat.Primes) (β : ℂ) (hβ : IsAlgebraic ℚ β)
    (α : ∀ p : Nat.Primes, @PadicAlgCl p.1 ⟨p.2⟩)
    (hα : ∀ p ∈ S, @IsAlgebraic ℚ (@PadicAlgCl p.1 ⟨p.2⟩) _ _ (by
      haveI : Fact p.1.Prime := ⟨p.2⟩; infer_instance) (α p)) :
    ∃ (d : ℕ) (K : ℝ), ∀ s t : ℤ, 0 < t → IsCoprime s t → (s : ℂ) / t ≠ β →
      max 0 (-Real.log ‖(s : ℂ) / t - β‖) + ∑ p ∈ S, padicCloseness p ((s : ℚ) / t) (α p) ≤
        2 * Real.log ((max s.natAbs t.natAbs : ℕ) : ℝ) +
          ψ (d * Real.log ((max s.natAbs t.natAbs : ℕ) : ℝ)) + K := by sorry
```

(with `Monotone ψ`, `AbcConjectureWithError ψ` and the exclusion of `s/t = α_p` added as in §3.3). The route of §3.3 gives it with two changes. First, the `p`-adic companion of §3.2: for nonzero `m ∈ ℤ[x]` of degree `e` with `m(α) = 0`, `α ∈ ℚ̄_p`, and integers `s`, `t ≠ 0`, `log |t^e m(s/t)|_p ≤ −λ_p(s/t, α) + K`; when `|s/t − α|_p < 1` write `m = (x − α)P`, note `|s/t|_p ≤ max(1, |α|_p)` so `|P(s/t)|_p` is bounded, and `|t|_p ≤ 1`; otherwise `λ_p = 0` and the value is a `p`-adic integer. Second, in step 3, take `m` the product of the distinct minimal polynomials of `β` and the `α_p`, and bound `rad(abc) ≤ |G(s, t)| · |F(s, t)| · ∏_{p ∈ S} p |F(s, t)|_p`, which holds because `rad(n) ≤ |n| ∏_{p ∈ S} p^(1 − v_p(n))`. I could not read van Frankenhuysen's text (see "Not verifiable"), so the claim that Theorem 4.3 has this form rests on the README's own description of it; the derivation above does not depend on it.

The smallest change: state §3.3 for a finite set of places (the place at infinity and finitely many primes, one algebraic point at each), add the `p`-adic case to §3.2, keep the present one-place statement as the case `S = ∅`, and replace the scope sentence. In `Suggested.lean` either state the several-places theorem with a definition like the one above, or keep the present statement and say in the module docstring which theorem is not stated; the sentence "Every numbered theorem of the README is stated" should then stay true.

## N01 — Billerey's note carries a second name

The title page of the note reads "avec l'aide de Manuel Pégourié-Gonnard"; the reference entry could say so.

## N02 — the supplier contracts have no entry for the height comparison's roadmap

The scope paragraph attributes the comparison of heights under forms to HeightsRationalPointsAndObstructions §0.15, but `## Exact supplier contracts` lists only BelyiMaps beside Mathlib and Tau Ceti. A `### From TauCetiRoadmap.HeightsRationalPointsAndObstructions` entry naming §0.15 (used in §§2.3, 3.3 through the Tau Ceti declaration) would make the list match the scope.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 radical of `q(q−1)` has degree `d+1` | `(27/4)x²(1−x)`; `4x(1−x)`; `x²+1`; `x`; `x³−3x`; constant | roots 4 = 3+1; `{0,1,1/2}` 3 = 2+1; `{±i,0}` 3 = 2+1; 2 = 1+1; 6 ≠ 4 (critical values ±2); degree 0 ≠ 1 | holds; both controls separate | none |
| 1.2 Belyi triple | `XY(X+Y)`; `X²−2Y²` at `(2,1)`; `F = Y`; `F = 1`; `(s,t) = (0,0)` | `rad(−s(s+t)t) ∣ st(s+t)`; `rad(−2·4·2) = 2 ∣ 2·4 = 8`; `G = X(X−Y)`, degree 2 = 1+2−1; degree 3 = 1+2−0; `rad(0) = 1` | holds | none |
| 1.2 route, steps 3–5 | degrees of the `M_j`; `B ≠ 0` | distinct factors total `(d+1)+1 = d+2`; `B = 0` would give `A(1,0) = 0` | sound | none |
| 2.1 definitions | `XY(X+Y)` at `(1,8)`, `(2,3)`, `(1,63)`; Pell points | `rad 72 = 6`; `rad 30 = 30`; `rad(63·64) = 42`; `9−8 = 289−288 = 9801−9800 = 1` | Checks true | none |
| 2.2 abc ⇔ three-point inequality | triple `(1,−1,0)`; `(1,63,64)`; `ε ≥ 1`; `ε₀ = ε/(1+ε)` | `1 ≤ C·rad(0)^(1+ε) = C`; `64 ≤ C·42^(1+ε)` vs `(1−ε)log 63 ≤ log 42 + C`; left side `≤ 0`; `1/(1−ε₀) = 1+ε` | both directions hold | none |
| 2.3 Langevin | `r ≤ 2`; `X²Y` at `(1,2^k)`; Pell with `δ > 0`; exponent of `h` | `(r−2−ε)h ≤ 0 ≤ N_F`; `(1−ε)k log 2` vs `log 2 + C` fails; `δh` unbounded vs `C`; `d−(1+δ)(d+2−r)−δr = r−2−δ(d+2)` | holds; hypothesis needed | none |
| 2.3 height step in Lean | `K = ℚ`, `σ = ι = Fin 2`, `S = ∅`, forms `![A, B]` mapped to `ℚ` | a probe statement elaborates against `Height.exists_logHeight_eval_ge_of_zeroLocus` | interface fits | none |
| 2.4 Brownawell–Masser | `n=2`: `v=3`, `7`, `31` at `ε = 0.4`, `C = 0`; `ε = 1/2`; `n = 1` | `log 6 = 1.79 > 1.66`; `log 14 = 2.639 > 2.495`; `log 62 = 4.127 < 4.159`; `log 2v > r log 2`, no violation; needs `ε < 0` | holds for large `r`; strictness of `ε < 1 − 1/n` consistent | none |
| 3.1 error function | `ψ = 2h`; `r = 6`, `18`; `(1,1,2)`; infimum bound | `H ≤ log rad + 2H`; `log(64/42) = 0.421`, `log(262144/58254) = 1.504`; `0 ≤ ψ(log 2)`; `3h/n + K_n ≥ min(3h, 0)` | both directions hold | none |
| 3.2 distance lemma | `√2`, `(3,2)`; `(−3,−2)`; `α = 1/2` at `(1,2)`; `(x²−2)(x−5)` at `5/1` | `0 ≤ 2.1972 − 2.4559 + K`, so `K ≥ 0.2587`; same; `0 ≤ log 2 − 0 + K`; `0 ≤ 3 log 5 − 0 + K` | holds, junk values covered | none |
| 3.3 Roth with a type | `√2` at `3/2, 7/5, 17/12`; `α = 0`; `α = i`; step 5 | `λ − 2h = 0.259, 0.362, 0.344`; `λ = log(t/|s|) ≤ h`; `λ = 0`; `d₀h + K₁ ≤ (d₀+1)h` iff `h ≥ K₁` | holds at the infinite place | R01: other places |
| 3.3, several places | `p`-adic 3.2; radical bound | `|t^e m(s/t)|_p ≤ M·|s/t − α|_p`; `rad(n) ≤ |n| ∏_{p∈S} p^(1−v_p(n))` | statable and derivable | R01 |

Supplier citations of the sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | BelyiMaps §10.3 | yes, on main | yes | polynomial Belyification over `ℚ`, with its Tau Ceti line naming `TauCeti.exists_polynomial_aeval_mem_criticalValues_subset` |
| Scope (for 2.3, 3.3) | HeightsRationalPointsAndObstructions §0.15 | yes, on main | yes | degree-`d` forms without common zero give `h(f x) = d h(x) + O(1)` |
| Scope | HeightsRationalPointsAndObstructions §6.5 | yes | yes | `VojtaConjecture`, untruncated form |
| Scope | HeightsRationalPointsAndObstructions §§4.6, 6.4 | yes | yes | Mordell over number fields |
| Scope | PolynomialRemainderSequencesAndResultants §5.1 | yes | yes | Mason–Stothers by distinct roots; no equality case there |
| Scope | EllipticCurves, Layer 8 | yes | yes | Szpiro ratio, the three conjectures, Frey-curve passage |

- Source locators checked against the text: 14 (Vojta: Definition 22.4, Conjectures 22.5–22.6, the computation pp. 190–191, (22.7), Example 22.8 pp. 191–192, the Brownawell–Masser attribution; Billerey: Proposition 1.2, Lemme 1.6, Proposition 1.7, Lemmes 1.8–1.9, §1.4; Langevin: §2, §4, Théorème 8).
- Library declarations opened at the pin: 17 (`TauCeti.AbcConjecture`, `abcConjecture_iff_nat`, `abcConjecture_iff_forall_finite`, `Polynomial.criticalValues`, `TauCeti.exists_polynomial_aeval_mem_criticalValues_subset`, `Height.exists_logHeight_eval_ge_of_zeroLocus`, `IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg`, `Polynomial.abc`, `Polynomial.derivative_rootMultiplicity_of_root`, `IsAlgClosed.splits`, `Polynomial.IsPrimitive`, `Rat.logHeight_eq_max_abs_of_gcd_eq_one`, `Height.mulHeight_smul_eq_mulHeight`, `Int.emultiplicity_pow_sub_pow`, `Nat.choose_pos`, `Polynomial.card_roots'`, `IsCompact.exists_bound_of_continuousOn`); all exist with the stated content.
- Cross-roadmap citations resolved: 6, all on main (table above).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (8). One-tactic probe (`simp`, `rfl`, `exact?`) on a copy of the file: 0 of 8 theorems close. `#check @name` on the five theorems with binders: each elaborated type equals its README statement, no binder lost.
- Downstream use: Langevin's theorem (2.3), 6 clauses: abc → `TauCeti.AbcConjecture`; form of degree `r` → `MvPolynomial.IsHomogeneous`; squarefree over `ℚ` → `Squarefree` of the image (Conventions); `h` → Conventions; `N_F` → §2.1; quantifiers `ε`, `C` → §2.1 `FormAbcInequality`.
- Downstream use: Roth's inequality with a type (3.3), 7 clauses: `ψ` nondecreasing → `Monotone`; error inequality → §3.1; `α` algebraic → `IsAlgebraic ℚ`; `λ` → Conventions; `h` → Conventions; `d`, `K` → statement; reduced fraction → `0 < t`, `IsCoprime`; the finite places of the cited theorem → no provider (R01).
- Overlap check: read TameSzpiro (open, closest in vocabulary), and on main HeightsRationalPointsAndObstructions, EllipticCurves, PolynomialRemainderSequencesAndResultants, BelyiMaps, DiophantineApproximationAndTranscendence; nothing shared (each takes the abc conjecture from Tau Ceti; none states a truncated counting function, Langevin's theorem, the Brownawell–Masser example or an error-function form). Ownership against the open pull requests whose files were not provided was checked by search only.

Source independence: 12 passages compared with 3 sources (Vojta, Billerey, Langevin), none shared (the routes differ: multiplicity count against Riemann–Hurwitz in 1.1, the Tau Ceti height comparison against Mahler's lemma in 2.3, the explicit points `2^r − 1` in 2.4); largest share van Frankenhuysen, about 7 of 23 locators, whose text and contents could not be read: wording and arrangement were not compared with it; contents compared with Billerey: independent (its §§1.1–1.4 are spread over §§1.1, 1.2, 2.3, with Layer 3 and §2.4 from elsewhere).

Research link: Langevin (1999) and Billerey (2009) for the form version of abc; van Frankenhuysen (1999) for abc with an error function implying Roth with a type; Vojta (2011), Conjecture 22.5, whose three-point case on the line is §2.2, and Brownawell–Masser (1986) for the hyperplane example. Rests on the README and on Vojta, Billerey and Langevin as read.

## Not verifiable

- van Frankenhuysen, Mat. Contemp. 16 (1999): (6.9) p. 62; §2.4 and (2.6) p. 52; Theorem 4.3 p. 56; §6.4 pp. 61–63; Lemma 6.2 (i) p. 64. The journal archive's host and the publisher's copy are in no licence class of the sources service, and no other legal copy was found. The statements of §§3.1–3.3 were checked by their own proofs here, not against the source; so the remarks that 3.2 and 3.3 generalise the source were not checked.
- Elkies, *The ABC's of number theory*: §6.4 p. 67 and Exercises 6.4.5–6.4.6. The repository's landing page could not be fetched by the sources service. The Check that cites the exercises was recomputed directly.
- Brownawell–Masser, p. 430: cited after Vojta, who gives that page; the article itself was not read.

## Source issues

- **Misprint** in Vojta, *Diophantine approximation and Nevanlinna theory* (author's copy) at Conjecture 22.6, p. 190: the source says only finitely many coprime triples satisfy the inequality (22.6.1); it should be that only finitely many triples fail it (or that all satisfy it with the constant); affects nothing.
- **Misprint** in Vojta, same text, at the display before (22.7), p. 191: the source says the truncated counting function is the sum of `p` over the primes dividing the product; it should be the sum of `log p`; affects nothing.

## For the human reviewers

- Not tested: van Frankenhuysen (1999) has the largest share of the locators (about 7 of 23) and is the source of all of Layer 3; its text could not be read legally here, so wording and arrangement were not compared with it.
- Licence: Billerey's note (2009), the source for the proofs of §§1.2 and 2.3, is an unpublished note on its author's page; Langevin's published article states the result and only sketches the proof.
- Licence: the README names two neighbouring public formalisations (formal-papers, formal-papers-2026, both Apache-2.0) as not used; no declaration of `Suggested.lean` was found to agree with either, but their files were not opened.
