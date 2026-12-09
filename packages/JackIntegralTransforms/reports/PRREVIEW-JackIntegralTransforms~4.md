# Review of JackIntegralTransforms (pull request #4816 at ce7bb65)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. Both findings of the previous review are repaired: the Jack-inserted Laguerre integral is now a target (2.1a) with the order 2.1 → 2.1a → the `λ = 0` transform → 2.2 stated and acyclic, and `J_(1) = p₁` is corrected. The new route for 2.1 (the Okounkov–Olshanski formula, the Dixon–Anderson integral and the dimension recurrence) agrees with Warnaar's Theorems 3–4 and recomputes at `n = 2`. There is one small correction and two format notes, none blocking; two facts are left for the human reviewers.

## C01 — Opdam's Definition 6.1 is on printed page 350, not in the cited range 351–353

In the Opdam entry of the references the page range was changed to "pp. 351–353". In the Compositio text, Definition 6.1 is on the page numbered 350 (it opens Section 6), Proposition 6.7 is stated on 351, and its proof ends on 352, where Proposition 6.8 begins. A reader who opens page 351 for the definition does not find it. "pp. 350–352" would be right.

## N01 — Remaining process words, spacing and one incomplete reference entry

"The native file" (1.1); the errata sentence at the end of 1.1b with "v2 page12" and "page11" (true, but it would read better as one clause citing the proof of Theorem 3.3, Case 2); "with6.1's" (1.1a), "Opdam1993" (1.2), "1.1,1.1a" (1.1b), "J. Funct. Anal.278 (2020),108506" (references). The Rösler 2020 entry of the references lists Lemmas 3.1, 3.3 and Theorem 5.2 but not Lemma 5.1, which 1.2 and 2.1a now cite.

## N02 — The `λ = 0` transform stands in Layer 1 but is proved after 2.1 and 2.1a

The README says so in 1.2 ("The proof order is §2.1 → §2.1a → this transform → §2.2") and the targets have no cycle, since 2.1 needs only 1.1a and 2.1a only 2.1. A reader who builds layer by layer would be helped if the transform had its own number (say 1.2a) with its own *Needs:* line, so that the rest of 1.2 is visibly independent of Layer 2. Offered, not required.

## Questions for the author

- Do Macdonald VI (10.15) and (10.29) say what 1.1a and 1.2 cite them for (nonnegative monomial coefficients of `P_λ`; coefficient 1 of `p₁^m` in `J_λ`)? The book is behind a paywall; the formulas recompute, the equation numbers were not checked.

## Previous findings

- R01 — repaired: 2.1a states the integral for every `λ` with route from 2.1; 1.2: "The inserted Laguerre integral of §2.1a evaluates every Jack term"; *Needs:* of 1.2 and 2.2 list §2.1–2.1a.
- R02 — repaired: 1.1a now reads "his one-row Pieri at r=1 (J_(1)=p₁=e₁)".
- C01 — repaired: 1.2 defines `L_k f` and "the real-polynomial Dunkl pairing [p,q]_k=(p(D)q)(0)" with symmetry, positivity and Jack orthogonality as targets.
- C02 — repaired: 1.1 extends the operators "to smooth functions on S_n-invariant open sets and to holomorphic functions on complex invariant open sets".
- C03 — repaired: 2.2: "§10.3 supplies z=1, real positive z follows by scaling, and complex Re z>0 follows by §1.2 holomorphic continuation".
- C04 — repaired: the description names SpecialFunctionsGamma §10.2–10.3 as supplier of the scalar integrals.
- N01 — partly repaired: "owner's copy", the "PDF" page ranges and "absent in the pinned compiled libraries" are gone; the rest is N01 here.
- N02 — partly repaired: most locators are spaced; the rest is in N01 here.
- First question (which recurrence proves 2.1) — answered: 2.1 now states the interlacing route and says the one-box Pieri rule alone is not claimed to close it.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1a `J_(1)` | `c_(1) = α·0+0+1` | `c_(1) = 1`, so `J_(1) = P_(1) = p₁ = e₁`; README now says the same | sound |
| 1.1 extension to smooth functions | point on `x_i = x_j` | a ball about it is `s_ij`-invariant; quotient `(f−s_ij f)/(x_i−x_j)` is smooth by Hadamard; orthant is `S_n`-invariant | sound |
| 1.2 `L_k f` | against Rösler 2020 (3.1) | source kernel `E(−x,z)`, README `E_k(−z,x)`; equal by symmetry of `E` stated in 1.2 | sound |
| 1.2 Dunkl pairing | against Brennecken–Rösler (6.2), Lemma 6.1(ii) | `[L_η,L_κ] = |η|! L_η(1) δ`; `C_λ = Σ_(η∈S_nλ) L_η`, so `[C_λ,C_κ] = 0` for `λ ≠ κ` | sound |
| 2.1 constant `A_(λ,n,k)` | `λ = 0`; `n = 2`, `λ = (m)` | telescopes to `Γ(nk)/Γ(k)^n`, the reciprocal Dixon–Anderson constant; `Γ(m+2k)/(Γ(m+k)Γ(k)) = 1/B(m+k,k)` | sound |
| 2.1 Okounkov–Olshanski formula | `n = 2`, `λ = (1)`; `λ = (m)` at `x = (0,1)` | integral `= (x₂−x₁)^(2k−1) B(k,k)(x₁+x₂)/2`, `A = 2/B(k,k)`, product `x₁+x₂`; `A·B(m+k,k) = 1 = P_(m)(0,1)` | sound; Warnaar Theorem 4 |
| 2.1 Dixon–Anderson | `n = 2` | `∫(y−x₁)^(a₁−1)(x₂−y)^(a₂−1) = B(a₁,a₂)(x₂−x₁)^(a₁+a₂−1)` | sound |
| 2.1 recurrence | general; `n = 2`, `λ = 0, (1), (2)` | inner integral `Γ(a)Γ(b)Γ(k)^(n−1)/Γ(a+b+(n−1)k)·∏y^(a+k−1)(1−y)^(b+k−1)∏(y_j−y_i)^(2k−1)`; `2I = S₂`, `S₂·2(a+k)/(a+b+2k)`, `S₂·(a+k)₂/(a+b+2k)₂·2(2k+1)/(k+1)` | sound; equals Kadell with `P_(2)(1,1) = 2(2k+1)/(k+1)` |
| 2.1a Laguerre integral | limit from 2.1, `a = μ−μ₀` | `[a+(n−1)k]_λ = [μ]_λ`; powers `b^(−|λ|−na−kn(n−1))` cancel; scalar `d_n∏Γ(μ−k(j−1))`; Rösler's normalised `C̃_λ` gives the factor `P_λ(1^n)` | sound; Rösler 2020 Lemma 5.1 |
| 2.1a majorant | `b ≥ 2`, `0 ≤ x < b` | `(1−x/b)^(b−1) ≤ e^(−x(b−1)/b) ≤ e^(−x/2)` since `(b−1)/b ≥ 1/2` | sound |
| 2.2, `n = 1` | `z = 1`; `z = s > 0` | `∫x^(λ+μ−1)e^(−x) = Γ(λ+μ)` is the supplied integral at `a = λ+μ`; scaling gives `s^(−λ−μ)` | sound |
| Build order 2.1 → 2.1a → transform → 2.2 | *Needs:* lines | 2.1: 1.1a, suppliers; 2.1a: 2.1; 1.2: 1.1–1.1b, 2.1–2.1a; 2.2: Layer 1, 2.1–2.1a | no cycle |

The rows for the statements the change does not touch stand as in the previous review, of `369d2b1`.

- Source locators checked against the text: 9 (Warnaar Theorems 3 and 4 and the proof of Theorem 3, Warnaar2007 lines 136–321; Okounkov Theorem I (3.2) and Proposition 3.10, Okounkov1998 lines 288, 633; Rösler 2020 (3.1), Lemma 5.1, Theorem 5.2, Roesler2020 lines 323–329, 650–665; Brennecken–Rösler Dunkl pairing and (6.2), BrenneckenRoesler2022 lines 926–938; Opdam Definition 6.1 and Proposition 6.7 with printed pages, Opdam1993 lines 521–560).
- Library: `Suggested.lean` is unchanged since `369d2b1`; elaboration gives three `sorry` warnings and nothing else; the eight signatures stand as compared before.
- Cross-roadmap citations resolved: SpecialFunctionsGamma §10.2, §10.3 (main; the Laguerre integral and its `t ↦ t/b` route are there); MacdonaldPolynomials §3 (open head; §3.1 gives the operator characterization 2.1 appeals to).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. No file outside the folder is changed.
- Pull request text: title and description read against the head; the description states the new proof order, the supplier of the scalar integrals and that only the README changed; nothing contradicted.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, SpecialFunctionsGamma; the Okounkov–Olshanski formula, the Dixon–Anderson interlacing integral, Kadell's integral and the Dunkl pairing are stated by no other roadmap, open or on main, and are owned here; nothing shared.
- Duplication: the new 2.1a does not restate SpecialFunctionsGamma 10.3, which has only the insertions `t₁⋯t_m`.

Source independence: changed passages only; 5 passages compared with 4 sources (Warnaar, Okounkov, Rösler 2020, Brennecken–Rösler), none shared beyond formulas; the change adds no layer, so the arrangement stands as compared before (largest share BrenneckenRoesler2022; independent).

Research link: 2.2 is Macdonald's Conjecture (C) (manuscript of 1987–88), proved by Brennecken–Rösler (2022, Theorem 3.5) on the Dunkl–Laplace transform of Rösler (2020) and used there for Jack-hypergeometric series; 2.1 is Kadell's integral (1997) as in Forrester–Warnaar (2008, (2.46)). Rests on the README's sources, which I read.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, VI.10 equation numbers: paywalled book; the formulas were recomputed, the numbers not checked.
- Stanley 1989, Theorems 5.4, 5.6, 5.8, 6.1: paywalled; statements recomputed, theorem numbers not checked.
- Kadell's original proof: not read; no longer needed, since 2.1 now follows Warnaar's proof, which was read in full.
- The Jack limit of Okounkov's Theorem I: the source asserts it in one sentence after (3.2) and proves the `q`-statement only; the README makes the Jack statement its own target, so nothing rests on the limit.

## Source issues

- none

## For the human reviewers

- Scope: one reference (Macdonald, *Hypergeometric functions I*) is an unpublished 1987–88 manuscript on arXiv, used for the name "Conjecture (C)" only; the proof sources are refereed or arXiv papers of 1989–2022.
- Licence: Rösler 2020 is cited through a PDF on the author's university page ("revised January 3, 2020"); I read arXiv:1905.09493v2 instead, where Lemmas 3.1, 3.3, 5.1 and Theorem 5.2 carry the same numbers.
