# Review of TruncatedCountingAndTheAbcConjecture (pull request #5542 at f459fbf)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review (§3.3 is now stated at the place at infinity and finitely many primes, with the `p`-adic distance lemma added to §3.2), and the full pass found no false or unsupported statement: all nine theorems and their routes were recomputed, including the new `p`-adic route, the radical bound of §3.3 and the `7`-adic Check. There is one small correction (the pointer to the unconditional Roth theorem is incomplete) and no format note. Two sources, van Frankenhuysen (the source of Layer 3) and Elkies, could again not be read legally; that is left for the human reviewers.

## C01 — The pointer to the unconditional Roth theorem names less than the library and the roadmaps on main have

In §3.3 (line 410) the comparison reads "which Tau Ceti proves unconditionally for real `β` and `S = ∅`", and the Scope (line 500) names only `IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg`. A reader concludes that the complex case and the several-places case are stated nowhere. At the pin, `TauCeti/NumberTheory/DiophantineApproximation/Roth/Theorem.lean` also has `IsAlgebraic.exists_pos_mul_mulHeight₁_rpow_neg_le_norm_sub`, the lower bound for a complex algebraic `α`, which is the case `S = ∅` of §3.3 for every `β ∈ ℂ`; and SubspaceTheorem §3.2 on main states Roth's theorem at finitely many places of a number field (`finite_setOf_prod_min_one_le`, with Ridout's form after it), which is the unconditional counterpart of the several-places inequality.

No statement of this roadmap changes: §3.3 is the conditional inequality with the error term `ψ(d h)`, which neither of them states. The smallest change is in the two sentences: say "for complex algebraic `β` and `S = ∅`" with the second declaration named in the Scope, and add that the unconditional theorem at finitely many places is SubspaceTheorem §3.2.

## Verified sound

Previous review (head `54851d3`), finding by finding:

- R01 (§3.3 only at the place at infinity): repaired. §3.3 now reads "let `S` be a finite set of primes, and for each `p ∈ S` let `α_p ∈ ℚ̄_p` be algebraic over `ℚ`", §3.2 has the case "At a prime", `Suggested.lean` declares `padicCloseness`, `exists_log_norm_homogenized_le_padic` and the several-places `exists_type_of_abcConjectureWithError`, and the Scope sentence about a missing carrier is gone.
- N01 (second name on Billerey's note): repaired, "with the help of M. Pégourié-Gonnard" in the References.
- N02 (no contract entry for the height comparison's roadmap): repaired, `### From TauCetiRoadmap.HeightsRationalPointsAndObstructions` names §0.15.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 radical of `q(q−1)` has degree `d+1` | `(27/4)x²(1−x)`; `x`; `x³−3x`; constant `q` | `q−1 = −(1/4)(27x³−27x²+4)`, roots `0,1,2/3,−1/3`: 4 = 3+1; 2 = 1+1; disc 108−27 = 81, 6 roots ≠ 4; degree 0 ≠ 1 | holds; both controls separate | none |
| 1.2 Belyi triple | `XY(X+Y)`; `X²−2Y²`; `F = 1`; `F = cY`; `ABDt = 0` | `rad(−s(s+t)t) ∣ st(s+t)`; `ABDY² = 2(2Y²−X²)X²Y²`, `c′ = 2`, `G = 2XY`, degree 2 = 2+2−2; degree 3 = 1+2−0; `S = ∅`, `φ = ±M₀`; `rad 0 = 1` | holds | none |
| 1.2 route, steps 3–5 | degree count; `B(1,0)`; prime `p ∣ ABDt` | distinct factors `(d+1)+1 = d+2`; `B(1,0) = −A(1,0) ≠ 0`; `p ∣ c′∏M_j^(e_j)` since `d ≥ 1` | sound | none |
| 2.1 definitions and Checks | `(1,8)`, `(2,3)`, `(1,63)`; Pell points | `rad 72 = 6`; `rad 30 = 30`; `rad(2⁶·3²·7) = 42 < 63`; `9−8 = 289−288 = 9801−9800 = 1` | true | none |
| 2.2 abc ⇔ three-point inequality | `(1,0,1)`; `ε ≥ 1`; `ε₀ = ε/(1+ε)`; `c = 0` | `1 ≤ C·rad(0)^(1+ε) = C`; `(1−ε)h ≤ 0`; `1/(1−ε₀) = 1+ε`; `a = −b = ±1`, max 1 | both directions hold against the pinned definition (zero entries allowed, `c = a + b`) | none |
| 2.3 Langevin | `r ≤ 2`; `X²Y` at `(1,2^k)`; exponent of `h`; exceptional set | `(r−2−ε)h ≤ 0 ≤ N_F`; `(1−ε)k log 2` vs `log 2 + C` fails; `d−(1+δ)(d+2−r)−δr = r−2−δ(d+2)`; `A(x,1)B(x,1)G(x,1) ≠ 0` | holds; squarefree needed | none |
| 2.4 Brownawell–Masser | `n = 2, v = 7`; general `r`; `n = 1`; `ε < 0` | `rad(1·14·49·64) = 14`, `log 14 = 2.639 < log 64 = 4.159`; gap `((1−ε)n−1) r log 2 − C − log(2B_n)`; needs `ε < 0`; `1−ε > 0` still | holds for large `r` | none |
| 3.1 error function | `ψ = 2h`; `r = 6, 18`; `r = 2·3^(k−1)`; `h < 0` | `H ≤ log rad + 2H`; `log(64/42) = 0.421`, `262143 = 3³·7·19·73`, `log(262144/58254) = 1.504`; `v₃(4^m − 1) = 1 + v₃(m) = k`; terms `≥ 3h` | both directions hold | none |
| 3.2 at infinity | `√2` at `(3,2)`; `α = 1/2` at `(1,2)`; another rational root | `0 ≤ 2.1972 − 2.4559 + K`, `K ≥ 0.2587`; `0 ≤ log 2 + K`; `0 ≤ eh − λ + K` with `K ≥ Λ` | holds, junk values covered | none |
| 3.2 at a prime | `p = 7`, `x² − 2`, `(3,1)`; `p ∣ t`; `n = 0`; `|x−α|_p ≥ 1` | `(3−α)(3+α) = 7`, `3+α ≡ 6`: `−log 7 ≤ −log 7 + K`; `|t|_p ≤ 1`; left side `0`, `K ≥ Λ_p ≥ 0`; `log |n|_p ≤ 0` | holds | none |
| 3.3 Roth with a type | `√2`, `S = ∅` at `3/2, 7/5, 17/12`; `S = {7}` at `(3+√2)^k`; radical bound; step 5 | `λ − 2h = 0.259, 0.362, 0.344`; `(11,6), (45,29), (193,132)`, excess `−0.034, 0.208, 0.297 → log √2`; `rad(n)/|n| = ∏ p^(1−v_p(n))`; `d₀h + K₁ ≤ (d₀+1)h` iff `h ≥ K₁` | holds | none |
| 3.3 exclusions | rational root of `m` | root of a linear `m_γ`, so equal to `β` or some `α_p`, excluded; left side finite on the finite exceptional set | no 0 or ∞ value | none |
| Scope, the point `∞` | `y = 1/(x − c)` | `λ_p(y, 0) = log⁺|x − c|_p = log⁺|x|_p` when `|x|_p > 1`; `λ(y, 1/(α−c)) = λ(x, α) + O(1)` for `α ≠ c` | reduction is sound | none |
| §3.3 comparison with Roth (C01) | pinned Tau Ceti; SubspaceTheorem §3.2 | complex `α` lower bound present at the pin; several-places finiteness stated on main | pointer incomplete | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, Scope, contracts | BelyiMaps §10.3 | yes, on main | yes | its Tau Ceti line names `TauCeti.exists_polynomial_aeval_mem_criticalValues_subset` with the statement used |
| 2.3, 3.3, Scope, contracts | HeightsRationalPointsAndObstructions §0.15 | yes, on main | yes | degree-`d` forms without common zero give `h(f x) = d h(x) + O(1)` |
| Scope | HeightsRationalPointsAndObstructions §6.5 | yes | yes | `VojtaConjecture`, untruncated |
| Scope | HeightsRationalPointsAndObstructions §§4.6, 6.4 | yes | yes | Mordell over number fields; genus at least two |
| Scope | PolynomialRemainderSequencesAndResultants §5.1 | yes | yes | Mason–Stothers by distinct roots, no equality case |
| Scope | EllipticCurves, Layer 8 | yes | yes | Szpiro ratio, the conjecture statements, the Frey passage |

- Source locators checked against the text: 14 in three sources (Vojta: Definition 22.4, Conjectures 22.5–22.6, the computation pp. 190–191, (22.7), Example 22.8 pp. 191–192, the Brownawell–Masser page; Billerey: Proposition 1.2, Lemme 1.6, Proposition 1.7, Lemme 1.9, §1.4, the title page; Langevin: §2, §4, Théorème 8).
- Library declarations opened at the pin: 22. Tau Ceti: `AbcConjecture` (with `abcConjecture_iff_nat`, `abcConjecture_iff_forall_finite`), `Polynomial.criticalValues`, `exists_polynomial_aeval_mem_criticalValues_subset`, `Height.exists_logHeight_eval_ge_of_zeroLocus`, the two Roth declarations of C01. Mathlib: `Polynomial.derivative_rootMultiplicity_of_root`, `radical_dvd_self`, `radical_zero`, `Rat.logHeight_eq_max_abs_of_gcd_eq_one`, `Height.mulHeight_smul_eq_mulHeight`, `Int.emultiplicity_pow_sub_pow`, `PadicAlgCl.norm_extends`, `PadicAlgCl.isNonarchimedean`, `Padic.eq_padicNorm`, `Padic.norm_int_le_one`, `IsAlgClosed.splits`, `Polynomial.abc`, `Polynomial.card_roots'`, `IsCompact.exists_bound_of_continuousOn`. All exist with the stated content.
- Cross-roadmap citations resolved: 6, all on main (table above).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (9). One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `exact?`) on a scratch copy: 0 of 9 theorems close. The 13 elaborated types were compared with the README statements: no binder lost, `s / t` is the quotient in `ℚ` (casts at the leaves), generality equal.
- Downstream use: Langevin's theorem (2.3), 6 clauses: abc → `TauCeti.AbcConjecture`; form of degree `r` → `MvPolynomial.IsHomogeneous`; squarefree over `ℚ` → `Squarefree` of the image (Conventions); `h` → Conventions; `N_F` → §2.1 `truncatedCounting`; quantifiers `ε`, `C` → §2.1 `FormAbcInequality`.
- Downstream use: Roth's inequality with a type (3.3), 9 clauses: `ψ` nondecreasing → `Monotone`; error inequality → §3.1 `AbcConjectureWithError`; `β` algebraic → `IsAlgebraic ℚ`; finite set of primes → `Finset Nat.Primes`; `α_p ∈ ℚ̄_p` algebraic → Mathlib `PadicAlgCl`, `IsAlgebraic ℚ`; `λ_∞` → Conventions; `λ_p` → §3.2 `padicCloseness`; `d`, `K` and the reduced fraction → statement (`0 < t`, `IsCoprime`); exclusions `s/t ≠ β, α_p` → statement.
- Overlap check: read RadicalPairs and TameSzpiro (open), SubspaceTheorem (main); nothing shared. Each takes the abc conjecture from Tau Ceti; none states a truncated counting function of a form, Langevin's theorem, the Brownawell–Masser example or an error-function form. SubspaceTheorem owns the unconditional Roth theorem at finitely many places (§3.2), which this roadmap does not state (C01).

Source independence: 12 passages compared with 3 sources (Vojta, Billerey, Langevin), none shared; largest share van Frankenhuysen, 9 of 27 locators, whose text and contents could not be read, so wording and arrangement were not compared with it; contents compared with Billerey: independent (its §§1.1–1.4 are spread over §§1.1, 1.2, 2.3; the order 3.1, 3.2 → 3.3 is forced by the `*Needs:*` line of §3.3).

Research link: Langevin (1999) and Billerey (2009) for the form version of abc; van Frankenhuysen (1999) for abc with an error function implying Roth with a type at finitely many places; Vojta (2011), Conjecture 22.5, whose three-point case is §2.2, and Brownawell–Masser (1986). Rests on the README and on Vojta, Billerey and Langevin as read.

## Not verifiable

- van Frankenhuysen, Mat. Contemp. 16 (1999): §2.2 pp. 49 and 55, §2.4 and (2.6) p. 52, Theorems 4.2–4.3 p. 56, §6.4 pp. 61–63 with (6.9), Lemma 6.2 (i), (ii) p. 64. The journal's archive and the publisher's copy are on hosts the sources service puts in no licence class, and no other legal copy was found. §§3.1–3.3 were checked by their own proofs; the sentences comparing them with the source (its hypothesis (2.6), its `ψ` as a minimum, its closeness and normalisation, minimal polynomial and coprime `s, t` in Lemma 6.2) were not checked.
- Elkies, *The ABC's of number theory* (2007): §6.4 p. 67 and Exercises 6.4.5–6.4.6. The repository's landing page is on a host in no licence class; the paper found on the author's own page is a different one (his 1991 article on abc and Mordell). The Check that cites the exercises was recomputed directly.
- Brownawell–Masser (1986), p. 430: cited after Vojta, who gives that page; the article itself was not read.

## Source issues

- **Misprint** in Vojta, *Diophantine approximation and Nevanlinna theory* (author's copy) at Conjecture 22.6, p. 190: the source says only finitely many coprime triples satisfy the inequality (22.6.1); it should be that only finitely many triples fail it; affects nothing.
- **Misprint** in Vojta, same text, at the display before (22.7), p. 191: the source says the truncated counting function is the sum of `p` over the primes dividing the product; it should be the sum of `log p`; affects nothing.

## For the human reviewers

- Not tested: van Frankenhuysen (1999) has the largest share of the locators (9 of 27) and is the source of all of Layer 3; its text could not be read legally, so wording and arrangement were not compared with it.
- Licence: Billerey's note (2009), the source for the proofs of §§1.2 and 2.3, is an unpublished note on its author's page; Langevin's published article states the result and only sketches the proof.
- Licence: the README names two neighbouring public formalisations (formal-papers, formal-papers-2026, both Apache-2.0) as not used; no declaration of `Suggested.lean` was found to agree with either by name, but their files were not opened.
