# Review of InfinitelyDivisibleLawsAndTriangularArrays (pull request #3509 at 195fd2f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 324 changed lines since `4fb50d2`. Accepted: the new §6.4 (mass function, integration by parts, continuity theorem for Laplace transforms, Karamata's Tauberian theorem, the Hardy–Littlewood–Karamata theorem) was recomputed statement by statement, including the claim that the headline needs no measurability of `L` and the Hamel-basis counterexample for the form at the origin, and no finding results; the four new Lean statements agree with the README and elaborate. There is one small correction (the prose API of the mass function) and no format note. Left to the human reviewers: Korevaar's book, which carries most of the new locators, could not be read, and the Lean statements were not compared with the cited prior formalization.

## C01 — The mass function is nondecreasing and right-continuous only where it is finite, and the prose target does not say so

In the first "Target in prose" of §6.4 (README line 699) the condition "when the kernel is integrable at `1/x`" reads as attached to the finiteness bound only, so the bullet seems to assert monotonicity and right-continuity for every measure on `ℝ≥0`. For the real-valued `massFunction` of `Suggested.lean` (`μ.real {p | p ≤ x}`) that fails: with `μ = δ₀ + ∞ · δ₂`, `U 1 = 1` and `U 2 = 0`, because the real value of an infinite mass is `0`. An implementer would have to guess the hypothesis. Would it suit to state it: "if the kernel is integrable at some `t > 0`, then `U` is finite, nondecreasing and right-continuous, and `U x ≤ e · ∫ e^{-p/x} dμ` for `x > 0` when the kernel is integrable at `1/x`"? Monotonicity on `(-∞, x]` needs only `μ [0, x] < ∞`.

## Previous findings

- none to account for: the previous review, of an earlier pull request for this roadmap, raised no finding, no small correction and no format note. Its two questions (Durrett's printed page numbers; the wording of Kallenberg's Theorem 6.17) lie in text this change does not touch and stand as they were.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `massFunction` (6.4) | `δ₀`; counting measure on `ℕ`; `δ₀ + ∞·δ₂` | `U(-1) = 0`, `U 0 = 1`; `U 1 = 2` (variant `[0, x)` gives 1); `U 1 = 1`, `U 2 = 0` (junk) | definition as stated; junk value only for infinite mass | C01 |
| `laplaceTransform_eq_mul_integral_massFunction` | counting measure, `t = 0.7`; `δ₁`, `t = 2` | both sides `1.9864338636`; `e⁻² = 0.135335 = 2∫₁^∞ e^{-2v} dv`; Tonelli on `e^{-tp} = t∫_p^∞ e^{-tv} dv` | true | none |
| `tendsto_massFunction_of_tendsto_laplaceTransform` | `δ_{1+1/k}` at `v = 1, 2`; `F = 0`; `v = 0`, `v < 0` | `v=1`: masses `0` vs `ν{1} = 1` (excluded); `v=2`: `1, 1`; `F a = 0`: `μ_k[0,v] ≤ e^{av}F_k(a) → 0`; sandwich `e^{-av}ν[0,v] ≤ lim ≤ e^{av}ν[0,v]` | true; route's inputs exist at the pin | none |
| `tendsto_laplaceTransform_div_iff` | `dμ = p dp`; `(1 + log p) dp` on `[1,∞)`; `μ = 0`; `c < 0`; `e^p dp`; `ρ = -1`; `-1 < ρ < 0`; non-measurable `L`, both halves, `c = 0` and `c > 0` | `s⁻²` vs `x²/2 = x²/Γ(3)`; quotients `1.0612, 1.0306, 1.0204`; `c<0`: both sides false; junk `0` vs `e^x − 1 → ∞`; `Γ(0) = 0` gives right side true, left false; dyadic bound `U(xv) ≤ ε(2v)^{ρ+1}φ(x)` uses ratio `2` only | true as stated, without measurability | none |
| Form at the origin (prose) | `μ = δ₁`, `ρ = 0`, `c = 0`, `L u = 1/(log u + n(log u))` | `L(λu)/L(u) → 1` since denominators differ by `≤ |log λ| + n(log λ)`; `n` unbounded on `[log k, log(k+1)]`; `e^{-s}/L(s) ≥ e^{u_k}`; mass side `0` | counterexample correct; measurability needed for `c = 0` only | none |
| `tendsto_tsum_mul_pow_div_iff` | `a n = n`; `a n = 1/(n+1)`, `L = log`; `a n = (-1)^n` | `x → 1`, `S_n/n² = 0.5000005 → 1/Γ(3)`; `H_{n+1}/log n = 1.04178, 1.02785`; `1/(1+x) → 1/2` vs sums `1, 0` | true; agrees with Flajolet–Sedgewick VI.13 (`c = 1`, Tauberian half) | none |
| Monotone coefficients (prose) | bounds as `λ ↓ 1` | `c(λ^ρ−1)/((λ−1)Γ(1+ρ))` and `c(1−λ^{-ρ})/((1−1/λ)Γ(1+ρ))` both `→ cρ/Γ(1+ρ) = c/Γ(ρ)` | true for `ρ > 0` | none |
| Ratio corollary (prose) | `c > 0` | quotient of the two limits: `c / (c/Γ(1+ρ)) = Γ(1+ρ)` | true | none |
| Renewal example | `1 − F = x^{-α}L`, `0 < α < 1` | `1 − F̂(s) = s · Γ(2−α)s^{α−1}L(1/s)/(1−α) = Γ(1−α)s^αL(1/s)`; Tauberian with `ρ = α`, `1/L`: `U x ~ x^α/(Γ(1−α)Γ(1+α)L x)` | true | none |
| Scope bullets (untouched statements cited: §6.1, §6.2) | the six roadmaps named | §6.12e, N4, §12.1, Delange, Newman, Wiener–Ikehara found on main with the stated subjects | resolve; none states the real theorem at abscissa `0` | none |

- Source locators checked against the text: 2 (Flajolet–Sedgewick, Theorem VI.13 at printed p. 435, `FlajoletSedgewick2009` lines 22212–22220: `α ≥ 0`, nonnegative coefficients, conclusion `n^α Λ(n)/Γ(α+1)`; the remark on monotone coefficients after (75), lines 22228–22230). None of the seeded sample's sections is changed or affected by the change.
- Library declarations opened at the pin: 11 (`TauCeti.laplaceTransform`, `Laplace/Representation.lean:75`; `RepresentsLaplaceOnIoi`, `:618`; `measure_compl_closedBall_le_sub_laplaceTransform_div`, `:171`; `Measure.ext_of_forall_laplaceTransform_natCast_eq`, `:713`; `RepresentsLaplaceOnIoi.unique`, `Bernstein/OpenHalfLine.lean:174`; `exists_representsLaplaceOnIoi_of_isCompletelyMonotoneOnIoi`, `:218`; `isCompletelyMonotoneOnIoi_of_tendsto`, `Limits.lean:68`; `RepresentsLaplaceOnIoi.isCompletelyMonotoneOnIoi` and the three Mathlib declarations by `#check`, `Real.integral_rpow_mul_exp_neg_mul_Ioi` at `Gamma/Basic.lean:465`). The pinned Mathlib has no file mentioning a Tauberian theorem; the pinned Tau Ceti has only the Newman and Wiener–Ikehara ones.
- Cross-roadmap citations resolved: 6 on main, all under "Not owned here", none a supplier; two open roadmaps named in the description (AnalyticCombinatoricsSingularityAnalysis, KestenStigumAndCriticalBranching) read at their heads: the first lists the theorem as outside its scope, the second only remarks that the libraries lack the continuity theorem.
- Dependency check: `depcheck: 19 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Record: the README at the merge base and the head have the same 8 layers; the change adds §6.4 and removes no item; the heading "Beyond this roadmap" lost a parenthesis, and no other roadmap links to its former anchor.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, 55 `sorry` warnings (51 before), no other warning or error. `#check @name` on the five new declarations: each elaborated type equals its README statement, no binder lost. One-tactic probe (`rfl`, `simp` with the definitions unfolded, `infer_instance`, `aesop`) on the four new theorems: none closes.
- Pull request text: title and description agree with the head (17 new Checks counted, 5 named declarations, 4 `sorry`, three imports, pins `2fd255d` and `1b1ccf4`, the heading change stated).

Overlap check: read LevyProcesses, SeriesOfIndependentRandomVariables, MartingaleCentralLimitTheorem (no Tauberian theorem, continuity theorem for Laplace transforms or regular variation in any), and NoncommutativeGeometry N4, AnalyticNumberTheoryPartII §6.12e, AnalyticCombinatoricsSingularityAnalysis, KestenStigumAndCriticalBranching; nothing shared: the two special cases stay with their roadmaps and are named in Scope, and this roadmap owns the general theorem.

Source independence: changed passages only: 2 passages compared with 1 source (Flajolet–Sedgewick), none shared; Korevaar and Resnick could not be read; largest share Klenke, 37 of about 145 source mentions, not read; the change adds a section to Layer 6 and adds, removes or reorders no layer, so the arrangement was not compared.

Research link: §6.4 is Karamata's Tauberian theorem as in Korevaar 2004 (Ch. IV) and the Hardy–Littlewood–Karamata theorem of Flajolet–Sedgewick 2009 (Theorem VI.13); it serves renewal theory with infinite mean (Resnick 2007, §7.3) and the stable-domain theory of Layer 7. Rests on the README's sources and its renewal example; Flajolet–Sedgewick read.

## Not verifiable

- Every locator into Korevaar, *Tauberian Theory* (Springer, paywalled): §IV.7, (7.2), Theorems IV.7.1, IV.8.1, I.15.3, I.7.4, (8.3), Remarks I.15.4, Proposition IV.4.1, Definition IV.2.1, and those of "Beyond this roadmap". The statements themselves were recomputed.
- Resnick, (7.56) p. 245 and (7.65) p. 246 (Springer, paywalled).
- The description of the Lean project CKMA at commit f2c08ab in "Prior formalization".

## Source issues

- none

## For the human reviewers

- Not tested: Korevaar 2004 carries 15 of the roughly 20 locators the change adds and could not be read; the wording of §6.4 was compared with Flajolet–Sedgewick only.
- Not tested: Klenke, the source with the largest share overall, remains unread, as in the earlier reviews.
- Licence: the README says CKMA (commit f2c08ab, `CKMA.karamata_tauberian`) proves the headline for `c = 1` on another carrier; `tendsto_laplaceTransform_div_iff` was not compared with that file.
