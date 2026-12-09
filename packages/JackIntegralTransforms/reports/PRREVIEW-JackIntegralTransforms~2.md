# Review of JackIntegralTransforms (pull request #4816 at 369d2b1)

**Verdict:** needs changes

**Summary.** Changes are needed, though they are small. The three findings of the previous review are repaired by the new sections 1.1a, 1.1b and the rewritten 1.2, and every formula I recomputed (norm, evaluation, one-box Pieri, the nonsymmetric eigenvalues and swap scalar, the binomial specialization, both headline identities) is right. Two points remain: the proof of the general-`z`, `λ = 0` transform in 1.2 integrates the Jack expansion term by term, which needs the Jack-inserted Laguerre integral for every `λ`, and that integral is neither stated nor listed (R01); and 1.1a asserts `J_(1) = αp₁`, which is false (R02). There are four small corrections and two format notes, none blocking; two facts are left for the human reviewers.

## R01 (P2) — The `λ = 0` transform of 1.2 is proved by termwise integration, and the integral of each term (the Jack-inserted Laguerre integral) is not a target

An implementer of 1.2 who follows the stated route reaches `Σ_λ C_λ(−z)/|λ|! · ∫ C_λ(x)/C_λ(1^n) · e^(−Σx_i) Δ(x)^(μ−μ₀−1) ω_k(x) dx` and has nothing with which to evaluate the integrals for `λ ≠ 0`.

The README (1.2, lines 133–137) says the proof "uses the locally convergent Jack 1F0 binomial formula …, termwise integration near z=1, then holomorphic continuation" and that the binomial formula and the domination estimate "are explicit additional owned inputs here". The source's proof (Rösler 2020, proof of Theorem 5.2; Roesler2020 lines 675–726) has a third input, its Lemma 5.1: for `Re μ > μ₀` and every `λ`, `∫ P_λ(x) e^(−Σx_i) Δ(x)^(μ−μ₀−1) ω_k(x) dx = Γ_n(k;μ·1) [μ]_λ^k P_λ(1^n)` (in this roadmap's convention for `Γ_n`). Only then does the sum become `Σ_λ [μ]_λ^k C_λ(−z)/|λ|!`, to which the binomial formula applies. The source takes this from Macdonald's manuscript, where it is deduced from Kadell's integral by `y = x/b`, `b → ∞`. The supplied Laguerre integral (SpecialFunctionsGamma 10.3) covers `λ = 0` and columns only, and the *Needs:* line of 1.2 names neither this integral nor 2.1. It cannot be taken from 2.2 at `z = 1`, since 2.2 uses the transform being proved.

The smallest change: state the integral above as a target with the route "from 2.1 by `x ↦ x/b`, `b → ∞`, dominated convergence and `Γ(b+x)/Γ(b+y) ∼ b^(x−y)`" (I checked the limit: with `a = μ − μ₀`, `[a+(n−1)k]_λ = [μ]_λ`, `[a+b+2(n−1)k]_λ ∼ b^|λ|`, and the constant is the Laguerre one, `d_n(k)∏Γ(μ−k(j−1))`), locator Rösler 2020 Lemma 5.1, and add it and 2.1 to the *Needs:* of the transform. The order 2.1 → this integral → the transform → 2.2 has no cycle, because 2.1 needs only 1.1a; the sentence of 2.2's *Needs:* then also lists 2.1.

## R02 (P2) — `J_(1) = αp₁` in 1.1a is false: `J_(1) = p₁`

The sentence tells an implementer adapting Stanley's one-row Pieri rule at `r = 1` to divide by `α`, which gives a wrong `e₁` rule.

In 1.1a, line 66: "adapt his one-row Pieri at r=1 (J_(1)=αp₁)". With the README's own definitions, `c_(1)(α) = α·0 + 0 + 1 = 1`, so `J_(1) = c_(1) P_(1) = p₁ = e₁`. The README agrees elsewhere: 1.2 says the coefficient of `p₁^m` in `J_λ` is 1, and MacdonaldPolynomials §3 has `J_(2) = p₁² + αp₂`. (What equals `α` is the norm `⟨p₁,p₁⟩_α`.) The Pieri formula stated in 1.1a is unaffected: at `μ = (1)` it gives `e₁P_(1) = P_(2) + (2α/(1+α))P_(1,1)`, which is `p₁²`.

The smallest change: replace the parenthesis by `(J_(1)=p₁=e₁)`.

## C01 — `L_k` and "the positive Dunkl pairing" are used in 1.2 without a definition

Section 1.2 proves properties of `L_k f` (lines 125–127) and asks to "Construct the positive Dunkl pairing" (line 141), but neither is defined. Say that `L_k f(z) = ∫_(0,∞)^n f(x) E_k(−z,x) ω_k(x) dx` and that the pairing is `[p,q]_k = (p(D)q)(0)` on real polynomials (Brennecken–Rösler §6, before Lemma 6.2), and what is to be proved of it (symmetry, positivity, orthogonality of the `P_λ`), since the Jack expansion of `J_k` rests on it.

## C02 — The Dunkl operators are constructed on polynomials only, and are then applied to entire functions, Laurent polynomials and `Δ(x)^(−μ)`

Section 1.1 constructs `D_i` as endomorphisms of the polynomial ring. Section 1.2 defines `E_k` by `D_i^x E_k(z,x) = z_i E_k(z,x)`, 1.1b extends `E_η` to `η ∈ ℤⁿ` and uses `x_n D_n` there, and 2.2 applies `P_λ(D)` to `Δ(x)^(−μ)` on the orthant with nonzero coordinates. One sentence in 1.1 would settle it: the same formula defines `D_i` on `C¹` (or holomorphic) functions on an `S_n`-invariant open set, the difference quotient extending across `x_i = x_j`, with commutation, equivariance and the product rule for a symmetric factor holding there.

## C03 — For `n = 1` and complex `z`, the Laplace identity is not the integral of SpecialFunctionsGamma §10.3

Section 2.2 says the `n = 1` case is "supplied by SpecialFunctionsGamma §10.3". That section's Laguerre integral at `n = 1` is `∫ t^(a−1) e^(−t) dt = Γ(a)`, which is the case `z = 1` (and real `z > 0` by scaling, as the Checks section says correctly). For `Re z > 0` one needs the complex Gamma–Laplace integral or the continuation of 1.2; say which.

## C04 — The description does not name SpecialFunctionsGamma §10 as a supplier

It says "MacdonaldPolynomials §3 supplies only the monic Jack basis and regularity" and lists that roadmap alone under its dependencies. The README also consumes SpecialFunctionsGamma §10.2–10.3 (the scalar Selberg and Laguerre integrals), which is on main and needs no dependency line, but a reader of the description should learn of it: add "SpecialFunctionsGamma §10.2–10.3 supplies the scalar Selberg, Aomoto and Laguerre integrals".

## N01 — Process words and file-specific page numbers

"The native file" (1.1 and the scope section), "owner's copy used", "absent in the pinned compiled libraries", the two "PDF" page ranges (1.1a and the Opdam reference; a reader holds a different file, the printed pages suffice) and the campaign line of the credits describe the work, not the mathematics. The errata remarks at the end of 1.1b are true (see Source issues) and would read better as one clause.

## N02 — Missing spaces in locators

"Theorems5.4,5.6,5.8,6.1", "printed94–98", "Lemma2.1", "Proposition6.7", "Adv. Math.77 (1989),76–115" and the like, throughout 1.1a–1.2 and the references.

## Questions for the author

- In 2.1, which recurrence is meant by "its Pieri/differential recurrences"? The one-box `e₁` rule of 1.1a relates `P_μ` to all `P_λ` with one more cell, so it does not by itself give a two-term recurrence for the integral; Kadell's and Kaneko's proofs were not available to me, so I could not check that 1.1a suffices as the only Jack input.
- Do Macdonald VI (10.15) and (10.29) say what 1.1a and 1.2 cite them for (nonnegative monomial coefficients of `P_λ`; coefficient 1 of `p₁^m` in `J_λ`)? The book and Stanley's paper are behind paywalls; the mathematics is standard and the formulas recompute, but the equation numbers were not checked.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 Dunkl operator, Checks | `f = x₁`, `x₂`; `n = 2`, `f = x₂²` | `D₁x₁ = 1+k(n−1)`; `D₁x₂ = −k`; `D₁x₂² = −k(x₁+x₂)` | sound |
| `exists_unique_dunkl`, `dunkl_commute`, `dunkl_equivariant` | one-tactic probe (`rfl`, `simp` with the definitions unfolded, `infer_instance`) | none closes; `n = 0` gives the empty family | not padding |
| 1.1a norm | `λ = (1)` | `c′/c = α/1 = ⟨p₁,p₁⟩_α` | sound |
| 1.1a evaluation | `λ = (1)`, `(2)` | `n`; `n(n+α)/(1+α)` both from the formula and from `m_2 + 2/(1+α) m_11` | sound |
| 1.1a Pieri | `μ = (1)` | `ψ′ = 1` for `(2)`; `(2/(1+α))/(1/α) = 2α/(1+α)` for `(1,1)`; sum is `p₁²` | sound |
| 1.1a `J_(1)` | `c_(1) = 1` | README: `αp₁`; computed: `p₁` | R02 |
| 1.1b eigenvalues | `n = 2`, `η = (0,0),(1,0),(0,1),(0,2)` | `E_(1,0) = x₁ + k/(1+k) x₂`, eigenvalues `(1,−k)`; `E_(0,1) = x₂`, `(−k,1)`; `E_(0,2)`: `−k` | sound |
| 1.1b order | `(0,1)` vs `(1,0)` | `w_(1,0) = id < s = w_(0,1)`, so `(0,1) ≺ (1,0)`; matches the expansion | sound |
| 1.1b swap scalar | `η = (0,1)` | formula `−k/(−k−1) = k/(1+k)`; direct: `E_(1,0) − s₁E_(0,1) = k/(1+k) x₂` | sound |
| 1.1b Φ, inversion | `η = (0,0),(0,1),(1,0)` | `Φ1 = z₂`, `Φz₂ = z₁z₂`, `ΦE_(1,0) = z₂² + k/(1+k) z₁z₂ = E_(0,2)`; `E_(1,0)(1/z) = E_(0,−1)(z^R)` | sound |
| 1.1b raising step | general | count `n−j`; `η̄*_n = p−η₁−k(n−j)`; factor `−(μ+η₁−k(j−1))` | sound; source has the sign slip the README reports |
| 1.2 bound | via positive representation | `⟨ξ, Re z⟩ ≥ ‖x‖₁ min a_i` on the convex hull of the orbit | sound; Rösler 2020 Lemma 3.1(2) |
| 1.2 transform lemma | `a = s·1` | `E_k(−x,s·1) = e^(−s‖x‖₁)`; needs `a = (s+ε)·1`; matches Lemma 3.3, Example 3.4 | sound |
| 1.2 `λ = 0` transform | `n = 1`; `z = s·1` | `Γ(μ)z^(−μ)`, `d₁ = 1`; Laguerre constant `d_n∏Γ(μ−k(j−1))` | statement sound; route R01 |
| 1.2 `u_λ` | general; `n = 2`, `m = 2` | `⟨p₁^m,J_λ⟩ = m!α^m`, so `u_λ = α^m m!/c′_λ = m!/∏(a+1+kl)`; `1` and `2/(1+k)` | sound |
| 1.2 binomial from Cauchy | `y = 1^m`; `n = 1` | `Q_λ(1^m) = ∏(m+αa′−l′)/c′_λ = [km]_λ^k u_λ/|λ|!`; `Σ(a)_m w^m/m!` | sound |
| 1.2 majorant | general | `|[a]_λ^k| ≤ (A)_d`; `Σ(A)_d t^d/d! = (1−t)^(−A)` | sound |
| 1.2 central factor | shift by `s·1` | `exp(Σz(Σx+ns)/n) = e^(sΣz)·exp(ΣzΣx/n)` | sound |
| 2.1 Kadell | columns `λ = (1^m)` against Aomoto | `C(n,m)∏_(j≤m)(a+(n−j)k)/(a+b+(2n−1−j)k)` both sides | sound |
| 2.1 → Laguerre limit | `y = x/b`, `b → ∞` | powers of `b` cancel: `|λ|+na+kn(n−1)` both sides | used in R01 |
| 2.2 Laplace identity | `n = 1`; Check at `z = s·1` | `Γ(λ+μ)z^(−λ−μ)`; `J_k(−s·1,x) = e^(−sΣx)` | sound; C03 |

- Source locators checked against the text: 17 (Brennecken–Rösler §3 definitions, (3.3), (3.7), Lemmas 3.1, 3.4, 6.1, 6.2, Theorems 3.3 with its proof and 3.5; Rösler 2020 Lemmas 3.1, 3.3, Example 3.4, Theorem 5.2 with its proof; Rösler 1999 Theorems 1.1–1.2, Proposition 5.1, Corollary 5.3; Baker–Forrester Lemmas 2.1–2.2; Opdam Definition 6.1, Proposition 6.7, formulas partly lost in the scan; Forrester–Warnaar (2.46)).
- Library: pinned Mathlib and Tau Ceti searched for Dunkl operators and Jack polynomials: none; neither headline is statable, so no trial statement could be elaborated; the module docstring says which carrier each lacks.
- Cross-roadmap citations resolved: SpecialFunctionsGamma §10.2, §10.3 (main); MacdonaldPolynomials §3 (open head; `J_(2) = p₁²+αp₂` there); AffineHeckePolynomialRepresentations §1.3 (open head).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: three `sorry` warnings and nothing else. The eight elaborated signatures were compared with 1.1: no binder lost.
- Previous findings: R01 repaired (1.1a: "This roadmap owns these Jack-specific targets"); R02 repaired (1.1b: "required proof inputs of §2.2, not an optional DAHA adapter"); R03 partly (bound, transform lemma, `λ = 0` transform and the four identities are stated with primary locators; the transform's route is R01 here); C01–C03 and N02–N03 repaired; N01 partly (N01 here).
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, AffineHeckePolynomialRepresentations (no close roadmap on main); the `q,t` evaluation, Pieri and norm stay with DoubleAffineHeckeAlgebras §3.2, the Jack basis with MacdonaldPolynomials §3, the `α = 2` norm with FiniteGelfandPairsAndZonalPolynomials §3.2; the Jack norm, evaluation and Pieri for general `α`, the nonsymmetric Jack polynomials and the Dunkl kernel are stated by no other roadmap and are owned here; nothing shared.
- Downstream use: Kadell's integral (2.1), 7 clauses: `λ`, length ≤ n → Mathlib partitions; `P_λ` at `α = 1/k` → MacdonaldPolynomials §3.1; weight, measure → Mathlib; `S_n` → SpecialFunctionsGamma 10.2; `[a]_λ^k` → Conventions; `P_λ(1^n)` → 1.1a; integrability → 2.1.
- Downstream use: Macdonald's Laplace identity (2.2), 8 clauses: `E_k`, `J_k` → 1.2 (operators beyond polynomials: C02); `P_λ` → MacdonaldPolynomials §3.1; `Γ_n`, branch of `Δ(z)^(−μ)` → Conventions; `ω_k`, measure → Mathlib; convergence → bound of 1.2; operator identity → 1.1b; differentiation → transform lemma of 1.2; base case → `λ = 0` transform of 1.2, route incomplete (R01).

Source independence: 11 passages compared with 5 sources, none shared beyond formulas; largest share BrenneckenRoesler2022, about 10 of 35 locators; contents compared with BrenneckenRoesler2022 (sections 2–7): independent (1.1b and 2.2 draw on its §3, 1.2 on its §2 and §6 and on Rösler 2020, 1.1a and 2.1 on other sources). Macdonald's book and Stanley's paper could not be read.

Research link: 2.2 is Macdonald's Conjecture (C) (manuscript of 1987–88), proved by Brennecken–Rösler (2022, Theorem 3.5) on the Dunkl–Laplace transform of Rösler (2020) and used there for Jack-hypergeometric series; 2.1 is Kadell's integral (1997) as in Forrester–Warnaar (2008, (2.46)). Rests on the README's sources, which I read.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, VI.10 (10.3)–(10.4), (10.15)–(10.16), (10.20)–(10.22), (10.29): paywalled book, no legal copy found; the formulas were recomputed, the equation numbers not checked.
- Stanley 1989, Theorems 5.4, 5.6, 5.8, 6.1: the publisher's page is paywalled; statements recomputed, theorem numbers not checked.
- Opdam 1993, Proposition 6.7: the displayed characterizing properties are lost in the scan's text; the statement's existence, uniqueness and holomorphy clauses were read.
- Kadell's original proof: not read; see the first question.

## Source issues

- **Misprint** in BrenneckenRoesler2022 at the proof of Theorem 3.3, Case 2 (arXiv v2, p. 12): the source says the last entry of the shifted reversed composition is `p + η₁` and carries this through three displays; it should be `p − η₁`, which is what the final line uses; affects nothing.
- **Misprint** in BrenneckenRoesler2022 at the proof of Theorem 3.3, Case 2 (arXiv v2, p. 11): the source says the eigenvalue of `x_n T_n` is the shifted exponent plus `n − 1`; it should be plus `k(n − 1)`, as in the next display; affects nothing.
- **Misprint** in BrenneckenRoesler2022 at the proof of Theorem 3.3 (arXiv v2, p. 11): the source says "Proposition 3.1" for the inversion and shift properties; it should be Lemma 3.1; affects nothing.
- **Misprint** in BrenneckenRoesler2022 at (3.4) (arXiv v2, p. 8): the source says containment of partitions means `μ_i ≤ η_i`; it should be `μ_i ≤ λ_i`; affects nothing.

## For the human reviewers

- Scope: one reference (Macdonald, *Hypergeometric functions I*) is an unpublished 1987–88 manuscript on arXiv, used for the name "Conjecture (C)" only; the proof sources are refereed or arXiv papers of 1989–2022.
- Licence: Rösler 2020 is cited through a PDF on the author's university page ("revised January 3, 2020"); I read arXiv:1905.09493v2 instead, where Lemmas 3.1, 3.3 and Theorem 5.2 carry the same numbers.
