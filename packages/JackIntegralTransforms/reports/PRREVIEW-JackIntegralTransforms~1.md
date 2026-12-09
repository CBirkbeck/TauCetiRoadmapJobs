# Review of JackIntegralTransforms (pull request #4816 at 6274b4d)

**Verdict:** needs changes

**Summary.** Changes are needed: the stated formulas are right (both headline identities, the `d_n` factor and the C-normalization were recomputed and agree with the sources), but three groups of inputs that the proof routes rest on have no owner. The Jack Pieri formula, closed norm and principal evaluation are called "supplied" and MacdonaldPolynomials §3 states none of them (R01); the operator identity of 2.2 is proved in its source only through nonsymmetric Jack polynomials, which the README disclaims without giving another route (R02); and the analytic facts about the Dunkl kernel that 2.2 uses (the type-A exponential bound and the `λ = 0` transform) are not stated (R03). There are three small corrections and three format notes, none blocking; two facts are left for the human reviewers.

## R01 (P1) — The Jack Pieri formula, the closed norm and the principal evaluation are used as supplied, and no supplier states them

An implementer of 1.2 or 2.1 who opens the named supplier finds none of the three inputs, so the route of 2.1 and the adapter of 1.2 cannot start.

In 2.1 the proof is "by its Pieri/differential recurrences" and the *Needs:* line (line 82) reads "supplied Jack basis/Pieri". MacdonaldPolynomials §3 (the only Jack supplier named, in the opening paragraph and in the *Needs:* of 1.2) constructs the monic basis from the Sekiguchi operators, proves regularity and positive-definiteness of the α-form for real α > 0, and the formal degeneration; its §3.1 says explicitly that the construction must not depend on "the downstream DAHA norm or Pieri theorem", and its ownership paragraph gives closed principal evaluation, hook norm products and Pieri to DoubleAffineHeckeAlgebras §3.2, where they are stated for `q,t` only. A search of main and of the open roadmaps finds no Pieri formula for Jack functions anywhere. In 1.2 the same gap appears twice: the identity `Σ_(|λ|=m) C_λ = p₁^m` with the explicit `c_λ = m!/∏(a(s)+1+k l(s))` requires the closed value of `⟨P_λ,P_λ⟩_α` (expand `p₁^m` in the orthogonal basis), and "positive nonzero C_λ(1^n)" requires the evaluation of `P_λ(1^n)` (Forrester–Warnaar (2.43)); §3.1 states that its normalization is "not a claim of coefficient positivity". The *Needs:* line of 1.2 cites §3 for the "norm", which §3 defines but does not evaluate.

The smallest change: add to this roadmap a target (in Layer 1, before 1.2) stating, for real α > 0, the Jack Pieri rule for `e_1` (or the differential recurrences actually used), the closed norm and the evaluation of `P_λ(1^n)`, each with hypotheses and a locator (Stanley's paper, which the supplier already cites, or Macdonald VI.10; I did not open either for the theorem numbers), and repoint the two *Needs:* lines to it; or cite a supplier section that states them for Jack functions, if one is written.

## R02 (P2) — The operator identity `P_λ(D)Δ^(-μ) = (-1)^|λ| [μ]_λ^k P_λ(1/x) Δ^(-μ)` has no route whose inputs are owned

This identity carries the whole of 2.2, and the README leaves an implementer with the instruction "First prove" it and nothing to prove it from.

The cited source proves it (Brennecken–Rösler Theorem 3.3(2)) only by symmetrizing part (1), the statement for nonsymmetric Jack polynomials `E_η` (BrenneckenRoesler2022 line 508). That proof uses, at each step, facts about `E_η`: `Δ^p E_η = E_(η+p)`, the inversion `E_η(1/z) = E_(−η^R)(z^R)`, the raising operator `Φ E_η = E_(Φη)`, the Cherednik eigenvalue of `x_n T_n`, the relation `E_(s_i η) = d E_η + s_i E_η`, and the symmetrization (3.3) (Lemma 3.1 and lines 511–583; the source takes them from Forrester's book and Knop–Sahi). The README (lines 94–96) calls this route "an optional proof adapter requiring its own basis; it is not an assumed supplier", and names no other. No roadmap on main or open states nonsymmetric Jack polynomials (DoubleAffineHeckeAlgebras §2.1 has the `q,t` eigenfunctions only, and no degeneration).

The smallest change: either state the nonsymmetric Jack polynomials of index `1/k` as a target of Layer 1 with the five properties above and their locators, and list it in the *Needs:* of 2.2; or name a proof of the symmetric identity that avoids them, with its locator. "Optional" then goes: the item lives in a layer or is not used.

## R03 (P2) — The kernel facts that 2.2 uses are not stated: "bounds sufficient for the integrals" and "the kernel transform"

Section 1.2 promises "bounds sufficient for the integrals in Layer 2" and 2.2 combines the operator identity "with the kernel transform"; neither phrase is a statement, so the absolute convergence claimed in 2.2 and its last step rest on nothing an implementer can prove or cite.

What the source's proof of Theorem 3.5 actually uses (BrenneckenRoesler2022 lines 233–247 and 598–603) is three results, all taken from Rösler's earlier paper on the Dunkl–Laplace transform, which the README does not cite: (a) for `x` in the positive orthant and `Re z ≥ a` componentwise, `|E_k(−z,x)| ≤ exp(−‖x‖₁ · min_i a_i)`, a bound the source calls special to type A; (b) for measurable `f` with `|f(x)| ≤ C e^(s‖x‖₁)`, the transform exists and is holomorphic on `Re z > s` and `p(−D)(Lf) = L(pf)` for every polynomial `p`; (c) the case `λ = 0` for general `z`: `∫ E_k(−z,x) Δ(x)^(μ−μ₀−1) ω_k(x) dx = Γ_n(k; μ·1) Δ(z)^(−μ)` for `Re μ > μ₀`. Only the diagonal case `z = s·1` of (c) follows from the supplied Laguerre integral (I checked it: SpecialFunctionsGamma 10.3 with `a = μ − μ₀`, `c = k` gives `d_n(k) ∏_j Γ(μ − k(j−1)) s^(−nμ)`). Likewise "existence, uniqueness, coordinate covariance, symmetry, positivity" in 1.2 carry no formulas and only the locator "§2", where the source recalls them without proof.

The smallest change: in 1.2 state (a), (b), (c) and the four identities `E(z,x)=E(x,z)`, `E(sz,x)=E(z,sx)`, `E(σz,σx)=E(z,x)`, `E(z,x+s·1)=e^(s Σ z_i) E(z,x)` as the targets, each with a locator in a primary source (Rösler's Dunkl–Laplace paper for (a)–(c); Dunkl, Opdam or de Jeu for existence; Rösler for positivity), add those works to the references, and replace "the kernel transform" in 2.2 by a reference to (c).

## C01 — The range of `k` is stated three ways

The Conventions fix "real multiplicity k>0" (line 11), then say the analytic assertions "use k≥0" (line 18); 1.2 opens "For k≥0" and its Jack expansion uses `P_λ` at index `1/k`; 2.2 has `k>0`, where the source's Theorem 3.5 has `k ≥ 0`. At `k = 0` the Jack polynomial is `m_λ` (index ∞), which MacdonaldPolynomials §3.1 does not supply (it covers real α > 0). Either state 1.2 and 2.2 for `k > 0` throughout, or keep `k ≥ 0` and say in the Conventions that `P_λ` means `m_λ` at `k = 0` (the formula `c_λ = m!/∏(a(s)+1)` is then the multinomial coefficient, which checks).

## C02 — Kadell's integral is stated for real `a,b`, narrower than its supplier needs

Section 2.1 takes "real a,b,k>0" and calls this "deliberately narrower". For `k` the restriction has a reason (the Jack supplier is regular only for real α > 0). For `a` and `b` it has none: SpecialFunctionsGamma 10.2 supplies `S_n` for complex `a,b` with positive real part, both sides are holomorphic there, and the integrability estimate depends only on `Re a`, `Re b`. Stating the theorem for `Re a > 0`, `Re b > 0`, real `k > 0` costs nothing and is what a consumer (the hypergeometric integrals of Forrester–Warnaar after (2.46)) uses; the sentence on the narrower domain would then say which restriction remains and why.

## C03 — The module docstring of `Suggested.lean` does not say which headline lacks which carrier

It says the kernel and transform "remain explicit prerequisites for the integral headlines" and that "Jack eigenfunctions are supplied by MacdonaldPolynomials". At the pins neither Mathlib nor Tau Ceti has a Jack polynomial (searched both), and a roadmap still in a pull request supplies nothing to a Lean file. So Kadell's integral (2.1) is not statable because the Jack polynomial `P_λ` is missing, and the Laplace identity (2.2) because `P_λ` and the kernel `E_k` are missing. Say exactly that, headline by headline.

## N01 — Process and scope words

"main SpecialFunctionsGamma" and "already supplied by main" (lines 5, 101), "before a native statement of this headline is published" (line 105), "optional proof adapter" (line 95), "These first targets" (line 111), "All sorry goals are pending proofs" (line 114), and the campaign line of the credits describe the state of the work rather than the mathematics; a reader a year on cannot use them. The roadmap name and section alone suffice.

## N02 — `Rat` shadows the rationals inside the namespace, and two declarations have no docstring

`abbrev Rat` makes the name `Rat` mean a fraction field of polynomials in everything written later in this namespace; a name such as `RatFunc` or `PolyFrac` avoids the trap. `Poly` and `Rat` carry no docstring.

## N03 — Three Checks that would pin the conventions

For 1.1: `D_1 x_1 = 1 + k(n−1)` and `D_1 x_2 = −k` (the opposite sign of the reflection term gives `1 − k(n−1)` and `+k`). For 1.2: at `n = 2`, `C_(2) + C_(1,1) = (m_(2) + (2k/(1+k)) m_(1,1)) + (2/(1+k)) e_2 = p₁²`. For 2.2: at `z = s·1`, `λ = 0` the identity is the Laguerre–Selberg integral, and the factor `d_n(k)` is exactly its `∏_j Γ(1+jk)/Γ(1+k)`; without `d_n` the two sides differ already at `n = 2`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 Dunkl operator formula | Source's root-sum form at `ξ = e_i` | Roots `±(e_i−e_j)` each give `1/(x_i−x_j)`; `2·(k/2) = k`. Matches README. | sound |
| 1.1 values | `f = x_1`, `f = x_2` | `D_1 x_1 = 1+k(n−1)`; `D_1 x_2 = −k` | sound; suggested as Check (N03) |
| `exists_unique_dunkl` | `n = 0`, `n = 1`, general | `n=0`: unique function from empty type; `n=1`: sum empty, `D = pderiv`; uniqueness from injectivity of the fraction map, existence is the content | sound, not padding |
| `dunkl_commute` | `n = 2`, `f = x_1`, any complex `k` | `D_2 D_1 x_1 = D_2(1+k) = 0`; `D_1 D_2 x_1 = D_1(−k) = 0` | sound |
| `dunkl_equivariant` | General σ, term by term | `rename σ ∘ rename swap(i,j) = rename swap(σi,σj) ∘ rename σ`; denominator `X_(σi) − X_(σj)`; derivative `∂_(σi)(rename σ f) = rename σ(∂_i f)` | sound |
| 1.2 C-normalization | `n=2`, `m=2` | `c_(2)=1`, `c_(1,1)=2/(1+k)`; sum `= m_(2)+2m_(1,1) = p₁²` | sound |
| 1.2 `c_λ` against source | Lemma 6.1 | Source: `|λ|!/∏((λ_i−j+1)+kℓ)`; README: arm+1 = `λ_i−j+1`. Equal. | sound |
| 1.2 `c_λ` at `k=0` | any λ | `m!/∏λ_i!`, multinomial; `P_λ = m_λ` not supplied | C01 |
| 1.2, 2.1 Jack inputs | Supplier §3 read | No Pieri, no closed norm, no evaluation of `P_λ(1^n)` | R01 |
| 2.1 Kadell | `n=1`, `λ=(m)` | `B(a+m,b) = B(a,b)(a)_m/(a+b)_m`; README ratio `(a)_m/(a+b)_m` | sound |
| 2.1 Kadell | `n=2`, `λ=(1)` and `(1,1)` against Aomoto `m=1,2` | `2S(a+k)/(a+b+2k)` both sides; `S·a(a+k)/((a+b+2k)(a+b+k))` both sides | sound |
| 2.1 against source | Forrester–Warnaar (2.46) | `[α+(n−1)γ]_λ/[α+β+2(n−1)γ]_λ · P_λ(1^n) S_n`; identical with `γ=k` | sound |
| 2.2 Laplace identity | `n=1` | `∫ e^(−zx) x^(λ+μ−1) = Γ(λ+μ) z^(−λ−μ)`; `d_1 = 1`, `P_λ(1/z)=z^(−λ)` | sound |
| 2.2 `d_n` factor | `λ=0`, `z=s·1`, Laguerre integral 10.3 | `∏Γ(μ−k(j−1)) · ∏Γ(1+jk)/Γ(1+k) · s^(−nμ)`; homogeneity `n(μ−μ₀−1)+n+kn(n−1) = nμ` | sound |
| 2.2 against source | Theorem 3.5(2) | `Re μ > μ₀`, `Re z > 0`, `Γ_n(λ+μ) P_λ(1/z) Δ(z)^(−μ)`; source has `k ≥ 0` | sound; C01 |
| 2.2 operator identity | `n=1`, `λ=(1)` | `(x^(−μ))′ = −μ x^(−μ−1)`; README: `(−1)(μ)_1 x^(−1)x^(−μ)` | statement sound; route R02 |
| Conventions `Γ_n`, `d_n`, `[a]_λ^k` | Source (3.7) | Same three formulas | sound |

- Source locators checked against the text: 9 (Brennecken–Rösler §2, (3.7), Theorems 3.3 and 3.5, Lemmas 6.1 and 6.2, Remark 6.6; Forrester–Warnaar (2.46); Macdonald Conjecture (C), Macdonald1987 line 1765).
- Library: searched pinned Mathlib and Tau Ceti for Dunkl operators and Jack polynomials: none. `TauCeti.integral_selberg_aomoto` named by SpecialFunctionsGamma 10.2 is not in the pinned Tau Ceti.
- Cross-roadmap citations resolved: SpecialFunctionsGamma §10.2 and §10.3 (main), MacdonaldPolynomials §3 (open head), AffineHeckePolynomialRepresentations §1.3 (open head); all exist. DoubleAffineHeckeAlgebras §3.2 read for Pieri ownership.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. The eight elaborated signatures were compared with the README: no binder lost; Lean allows `n = 0`, README has `n ≥ 1` (harmless).
- Padding: decided by reading; none of the three theorems restates a definition or follows from one library lemma.
- Overlap check: read DoubleAffineHeckeAlgebras, AffineHeckePolynomialRepresentations, FiniteGelfandPairsAndZonalPolynomials (no close roadmap on main); Jack functions are owned by MacdonaldPolynomials §3 and cited here; rational Dunkl operators and the Dunkl kernel are owned by no other roadmap; nothing shared.
- Downstream use: Kadell's integral (README opening and 2.1), 7 clauses: `λ` of length ≤ n → Mathlib partitions; `P_λ` at index `1/k` → MacdonaldPolynomials §3.1; weight and measure → Mathlib; `S_n` → SpecialFunctionsGamma 10.2; `[a]_λ^k` → Conventions; integrability → 2.1; route input Pieri → none (R01).
- Downstream use: Macdonald's Laplace identity (README opening and 2.2), 8 clauses: `E_k`, `J_k` → 1.2; `P_λ` → MacdonaldPolynomials §3.1; `Γ_n`, branch of `Δ(z)^(−μ)` → Conventions; `ω_k`, measure → Mathlib; convergence → bound (a), unstated (R03); base case → unstated (R03); operator identity → no route (R02). Neither headline is statable at the pins (no Jack polynomial), so no trial statement could be elaborated.

Source independence: 8 passages compared with 3 sources, none shared beyond formulas; largest share BrenneckenRoesler2022, 5 of 7 locators; contents compared with BrenneckenRoesler2022 (sections 2–7): independent (Layer 1 draws on its §2 and §6, 2.1 on another source, 2.2 on its §3).

Research link: 2.2 is Macdonald's Conjecture (C) (manuscript of 1987–88), proved by Brennecken–Rösler (2022, Theorem 3.5) and used there for Laplace identities between Jack-hypergeometric series; 2.1 is Kadell's integral (1997), as surveyed by Forrester–Warnaar (2008, (2.46)). Rests on the README's sources, which I read.

## Not verifiable

- Rösler's paper on the Dunkl–Laplace transform (the source's [R20]), where the bound, the differentiation lemma and the `λ = 0` transform are proved: not cited by the README and not fetched; R03 rests on what Brennecken–Rösler say they take from it.
- Whether Kadell's own proof uses a Pieri formula: Kadell's paper was not read; R01 rests on the README naming Pieri as an input.

## Source issues

- **Misprint** in BrenneckenRoesler2022 at the proof of Theorem 3.3, Case 2 (arXiv v2, p. 11): the source says the eigenvalue of `x_n T_n` is the shifted exponent plus `n − 1`; it should be plus `k(n − 1)`, as in the next display; affects nothing.
- **Misprint** in BrenneckenRoesler2022 at the proof of Theorem 3.3 (arXiv v2, p. 11): the source says "Proposition 3.1" for the inversion and shift properties; it should be Lemma 3.1; affects nothing.
- **Misprint** in BrenneckenRoesler2022 at (3.4) (arXiv v2, p. 8): the source says containment of partitions means `μ_i ≤ η_i`; it should be `μ_i ≤ λ_i`; affects nothing.

## For the human reviewers

- Scope: one of three references (Macdonald, *Hypergeometric functions I*) is an unpublished 1987–88 manuscript posted on arXiv; the README uses it for the name "Conjecture (C)" only, and the proof source is Brennecken–Rösler.
- Licence: Brennecken–Rösler is cited by its arXiv version (v2) alone; the README gives no journal reference, and the numbering was checked against v2 only.
