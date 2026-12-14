# Review of ZonalPolynomialsOfMatrixArgument (pull request #5621 at 6472770)

**Verdict:** needs changes

**Summary.** Changes are needed in one place: the prose target that this head adds to 6.2 (the one-box update of `β_κμ`) carries a row hypothesis under which the cited formula is false; the hypothesis that makes it true is on columns, and the description of the product omits its third factor. Both findings of the previous review are repaired: the new routes of the Pieri formula and of the dual Cauchy expansion in 6.1 go through sections that exist on main and state what is used, and their limits were recomputed. There are no small corrections and no format notes. The locators into Forrester, Faraut–Korányi, Muirhead, Gross–Richards and Takemura remain unverified and are flagged to the human reviewers.

## R01 (P2) — The one-box update of `β_κμ` in 6.2 is stated under `κᵣ = μᵣ` for the rows `r < k`, and under that hypothesis formula (3.10) of Koev–Edelman is false

An implementer who takes the prose target as written is asked to prove an identity that fails, and a reader is told the product runs over `r ≤ k` only, which hides the factor that carries the hypothesis.

After the statement of 6.2 (lines 908–913): "`ν` obtained from `μ` by removing the last box of row `k` and `κᵣ = μᵣ` for `r < k`, the ratio `β_κν/β_κμ` is the explicit product over `r ≤ k` of factors in `α`, `κᵣ` and `μᵣ`". Take `κ = (2, 1)`, `μ = (2, 0)`, `k = 1`, `ν = (1, 0)`: both `κ/μ` and `κ/ν` are horizontal strips and the row condition is empty. From (3.9), `β_κμ = (2 + α)/(1 + α)` and `β_κν = 2 + α` (they are also the coefficients of `J_(2)(x₁) x₂` and `J_(1)(x₁) x₂²` in `J_(2,1)(x₁, x₂) = (α + 2)(x₁² x₂ + x₁ x₂²)`), so the ratio is `1 + α`; the right side of (3.10) is `α · (1/α) · 2 = 2`. At `α = 2`: `3` against `2`. In an exact enumeration (`α ∈ {2, 3/2, 1/3}`, two and three rows, parts at most 4) the formula fails in 255 of the 690 cases that satisfy the row condition and holds in all 690 cases that satisfy `κ′ᵣ = μ′ᵣ` for the columns `r < μ_k`. That column condition is what the proof of Lemma 3.2 uses (the boxes of row `k` to the left of the removed box must take the upper hook; KE05 lines 471–503), and it is where the third product of (3.10), over `r ≤ μ_k − 1` with factors in `μ′ᵣ`, comes from. The README's own route sentence ("every hook cancels except those of the boxes in row `k` and in the column of the removed box") already names those boxes.

Replace the hypothesis by "`κ′ᵣ = μ′ᵣ` for the columns `r < μ_k`", and describe the product as it is: the factor `α`, a product over the rows `r ≤ k` in `κᵣ`, one over `r < k` in `μᵣ`, and one over the columns `r < μ_k` in `μ′ᵣ`. The lemma as printed in the arXiv version gives the range as `r ≤ k − 1`, which fails on the same instance (see *Source issues*); do not copy that range.

## Previous findings

- R01 — repaired: "the `q, t` Pieri formula of DoubleAffineHeckeAlgebras §3.2 writes `e_r P_μ(q, t)` as the sum over the vertical `r`-strips"; interpolation polynomials are named only as Forrester's route.
- R02 — repaired: "`ω_(q,t) P_λ(q, t) = Q_λ′(t, q)` of MacdonaldPolynomials §2.1 tends to `ω_α P_λ^(α) = (c′_λ/c_λ) P_λ′^(1/α)`"; `ω_α` is defined, and the constant is derived.
- C01 — repaired: "gives local compactness from Tau Ceti's instance for the local compactness of matrices over a locally compact field"; the file is listed under *From Tau Ceti*.
- C02 — partly repaired: the cost sentence is gone ("The cost of the resulting algorithm is outside this roadmap") and the identity is now the target, but with a wrong hypothesis: R01 above.
- N01 — repaired: the **Checks.** bullet of *Conventions* stands once.
- N02 — repaired: "*Needs:* 1.1, 3.3, 4.4, 5.1; …".
- N03 — repaired: the seven statements carry `omit [MeasurableSpace 𝕜] [BorelSpace 𝕜] in`.

## Verified sound

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | SpecialFunctionsGroupModels §5.1 | yes (main) | yes | unchanged citation; section heading present |
| 2.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes (open pull request, new roadmap) | yes | `map_invMeasure`: congruence and inversion |
| 5.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1 | yes | yes | `integrable_vectorPower_iff` is the integrability criterion |
| 6.1 | MacdonaldPolynomials §2.1 | yes (main) | yes | `ω_{q,t}(p_r) = (−1)^(r−1)(1−q^r)/(1−t^r) p_r`, `ω_{q,t} P_λ(q,t) = Q_λ′(t,q)`, exponential Cauchy kernel |
| 6.1 | MacdonaldPolynomials §3.1 | yes | yes | monic triangular `P_λ^(α)`, `J = c P`, α-Hall form |
| 6.1 | MacdonaldPolynomials §3.2 | yes | yes | `q = exp(αh)`, `t = exp(h)`: every coefficient of `P_λ` tends to that of `P_λ^(α)`; ratio for power sums tends to `α` |
| 6.1 | DoubleAffineHeckeAlgebras §3.2 | yes (main) | yes | `e_r P_μ = Σ ψ′ P_λ` over vertical strips, `ψ′ = ∏_(C∖R) b_λ(s)/b_μ(s)`, `b_λ = ∏ b_λ(s)`, `Q_λ = b_λ P_λ` |
| 6.1 | JackIntegralTransforms §1.1a | yes (main) | yes | `c_λ = ∏(αa + l + 1)`, `c′_λ = ∏(α(a+1) + l)`, norm `c′/c` |
| Downstream consumers, Beyond | BesselFunctionsOfMatrixArgumentAndHankelTransforms | yes (open pull request, new roadmap) | n/a (consumer) | it cites §§3.1, 3.3, 4.2, 4.4, 5.1–5.4; its Layer 4 is the Hankel transform, Layer 5 the Laguerre polynomials |

Adversarial table:

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 6.2 one-box update of `β_κμ` (new prose target) | `κ = (2,1)`, `μ = (2,0)`, `k = 1`; 966 strip pairs, three `α` | ratio `1 + α` (`3` at `α = 2`), formula `2`; row hypothesis: 255 of 690 fail; column hypothesis `r < μ_k`: 0 of 690 fail | false as stated | R01 |
| 6.1 route: limit of `b_λ(s)` | `q = e^(αh)`, `t = e^h`; box `a = 0, l = 1` | `(1 − q^a t^(l+1))/(1 − q^(a+1) t^l) → (αa + l + 1)/(α(a+1) + l)`; `2/(α+1)` | matches `pieriCoeff` (lower over upper hook) | none |
| 6.1 route: Pieri coefficient | `α = 2`, `μ = (1)`, `λ = (1,1)` | `b_λ/b_μ` at box `(1,1)`: `(2/3)/(1/2) = 4/3`; README Check `4/3` | holds | none |
| 6.1 route: `ω_α P_λ = (c′_λ/c_λ) P_λ′^(1/α)` | `λ = (2)`; general box | `ω_α(p₁² + αp₂)/(1+α) = α²(p₁² − p₂)/(1+α) = (2α²/(1+α)) P_(1,1)`; `c′/c = 2α²/(1+α)`; `b_λ′(t,q)` per box `→ (l + α(a+1))/(l + 1 + αa)` | holds | none |
| 6.1 route: second limit | `h ↦ αh`, `q ↔ t` | first parameter `e^(αh·β) = e^h` gives `β = 1/α` | holds | none |
| 6.1 route: kernel under `ω_α` | exponent of `p_r(x) p_r(y)` | `1/(rα) ↦ (−1)^(r−1)/r`, product `∏(1 + xₖ yₗ)`; `(1−t^r)/(1−q^r) → 1/α` | holds | none |
| 6.1 route: sign against Forrester's convention | `ω_β p_r = β p_r` assumed | `(−1)^k ω_(−α)` gives `(−1)^(r−1) α p_r`; unsigned `ω_(−α)` gives `∏(1 − xₖ yₗ)`, as the statement's locator note says | consistent within the README | none (source unread) |
| 2.1 local compactness | instance at the pin | `LocallyCompactSpace (Matrix m n α)` for finite `m`, `n`, locally compact `α` | as the route says | none |
| `etr` docstring | definition body | `Real.exp (−Re tr X)`; docstring now `exp(−tr X)` | agrees | none |

The rows of the previous review, of `43b436f`, stand for every statement not listed here.

- Source locators checked against the text: 2, in Koev–Edelman, arXiv:math/0505344v1: (3.9) (KE05 lines 389–394) and Lemma 3.2 with (3.10) and its proof (KE05 lines 403–504); page 838 agrees with page 6 of an article that begins on p. 833.
- Library declarations opened at the pin: the `LocallyCompactSpace (Matrix m n α)` instance in `TauCeti/Topology/Instances/Matrix.lean`.
- Cross-roadmap citations resolved: 9 rows above, all found.
- Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. DoubleAffineHeckeAlgebras, the supplier this head adds, is on main and cites neither this roadmap nor its consumers.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings and nothing else; no `set_option`; the diff changes two docstrings and adds seven `omit … in` lines, no statement. The automatic checks all passed.
- The pull request changes nothing outside the folder against its merge base. Title and description agree with the head: they name MacdonaldPolynomials §§2.1, 3.1, 3.2 and DoubleAffineHeckeAlgebras §3.2 as suppliers of 6.1, the Tau Ceti matrix instance, the Bessel roadmap as a consumer, and 35 statements with 35 owned definitions.

Overlap check: read HypergeometricFunctionsOfMatrixArgument, BesselFunctionsOfMatrixArgumentAndHankelTransforms, GaussAndConfluentFunctionsOfMatrixArgument, GammaBetaAndLaplaceIntegralsOnMatrixCones, RieszDistributionsAndFractionalIntegralsOnMatrixCones, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, JackIntegralTransforms (the scope of the Bessel roadmap and the cited sections of MacdonaldPolynomials and JackIntegralTransforms read again at this head; the others as in the previous review); nothing shared: the `q, t` Pieri formula and `b_λ` stay with DoubleAffineHeckeAlgebras §3.2, the involution and Cauchy kernel with MacdonaldPolynomials §2.1, and 6.1 owns only their Jack limits in finitely many variables; Laguerre polynomials and the Hankel transform are the Bessel roadmap's.

Source independence: changed passages only; 3 passages compared with 1 source (Koev–Edelman: the new sentence on Lemma 3.2, its route sentence, the hook sentence of the Pieri route), none shared; largest share Faraut–Korányi, about 26 of about 56 locators; its text and contents page could not be read; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The targets are the zonal-polynomial theory of Gross–Richards (1987) and Faraut–Korányi (1994) and the branching formula of Koev–Edelman (2006) and Forrester (2010), used for hypergeometric functions of matrix argument and noncentral Wishart and latent-root laws (Muirhead 1982); rests on the README's sources and downstream consumers, and on Koev–Edelman as read.

## Not verifiable

- Forrester, *Log-Gases and Random Matrices* (6.1): no legal copy. Not checked: that his `ω_(−α)` of (12.181), p. 583, is `p_r ↦ −α p_r`, which the new parenthesis "on degree `k` it is `(−1)^k` times Forrester's `ω_(−α)`" needs; that he finds the Pieri coefficients from interpolation polynomials at (12.197)–(12.200) and the involution from an eigen-equation in Propositions 12.8.1–12.8.2.
- Faraut–Korányi (*Beyond this roadmap*: Laurent expansions in §XII.3, Laguerre polynomials and Hankel transform in §XV.4): no legal copy.
- Koev–Edelman was read in the arXiv version; whether the printed Lemma 3.2 has the same range of `r` was not seen.
- Of the fifteen sampled targets, the diff touches 5.4 (its `*Needs:*` line) and 6.1 (its route); neither change adds a locator that could be read.

## Source issues

- **Misprint** in Koev–Edelman (arXiv:math/0505344v1) at Lemma 3.2, p. 838: the source says the column lengths of `κ` and `μ` agree for indices up to `k − 1`, and in the proof at index `k`; it should be for the columns up to `μ_k − 1`, and at column `μ_k`, as the proof's products use; affects a stated result.

## For the human reviewers

- Not tested: Faraut–Korányi has the largest share of the locators (about 26 of 56) and could not be read, nor could Muirhead, Gross–Richards, Forrester or Takemura; wording and arrangement were compared with Koev–Edelman only.
- Licence: the README (*Prior formalization*) says the author's lean-SFMAT (Apache 2.0, commit `2e824fb`) states these targets for real symmetric matrices; `Suggested.lean` was not compared with that repository.
