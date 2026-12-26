# Review of HausdorffSummability (pull request #4669 at 152ec9e)
**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route was found false. Every target was recomputed from the literal definitions (exact rational arithmetic for the Checks, and each route read as a proof), and `Suggested.lean` elaborates with `sorry` as the only warning. There are three small corrections and one format note, none blocking. Hardy's *Divergent Series* carries every source locator and could not be read from a legal place, so no theorem number, page, wording or table-of-contents comparison was made against it; that and the status of the scan the README links are left to the human reviewers.

## C01 — The credit to lean-DLMF points at the wrong Check of 3.4

In the related-work bullet of Scope (README line 555) the regularity of Cesàro summation of order `α ≥ 0` is said to be what "the third Check of 3.4 states in moment form". The Checks of 3.4 are, in order: the three non-regular sequences; `cesaroSeq k` as the moments of `k (1 − x)^{k−1}`; the Euler sequence `(q + 1)⁻ⁿ`. The Cesàro statement is the second, so a reader following the pointer lands on the Euler methods. Write "the second Check of 3.4".

## C02 — The sentence on complex forms covers complex sequences, not complex matrices

Scope (README lines 536–538) says that a real matrix acts on the real and imaginary parts of a complex sequence separately, "so every statement here gives its complex form at once". That gives the statements for complex `s` under a real matrix. The complex forms of 1.1, 1.2, 3.3 and 3.4 are about complex matrices and complex `μ` (the outside proofs credited a few lines below are stated that way, and the preceding bullet lists complex generating sequences as not treated), and those need one more step: for `A = B + iC` with `B`, `C` real, `A` is conservative or regular exactly when the pair `B`, `C` satisfies the real conditions, since `Σ|A m n|` is bounded iff `Σ|B m n|` and `Σ|C m n|` are, and columns and row sums split; likewise `hausdorffMatrix` is linear in `μ`. Either say this (the complex-matrix forms follow by splitting the matrix, and are not stated), or state Layer 1 over `ℝ` and `ℂ` together (the route of 1.1 is unchanged, with a unimodular factor in place of the sign), which is what a later user of Silverman–Toeplitz for a complex method would look for here.

## C03 — `metadata.toml` does not say the roadmap is core

The file has only `topic = "math.CA"`. The roadmap is classical analysis, one of the core areas the repository's README lists under "Filing a roadmap", and its supplier HankelFormsAndRealMomentProblems, with the same topic, carries `core = true`. Without the key, workers that choose among core roadmaps pass this one over. Add the line `core = true` after the topic.

## N01 — The citation of the supplier's section carries no section sign

The `*Needs:*` line of 3.3 (README line 341) and the Dependencies of Layer 3 (line 384) write `HankelFormsAndRealMomentProblems 3.3`; the house form on those lines is `HankelFormsAndRealMomentProblems §3.3`. The repository's citation reader does read the present form as the supplier's section (tried on both lines, with this roadmap's own 3.3 present), so no edge is lost; the sign keeps it so if a list is added later.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Kojima–Schur | `A = 0`; shift; `(−1)ᵐ` in column 0; `m·I`; full lower triangle of 1s | conservative with all three conditions; norms 1, columns → 0, sums 1; column 0 oscillates; row sums `m`; sums `m + 1` | holds, both directions read; the summability clause gives absolute rows directly from `s = 1` | none |
| 1.2 Silverman–Toeplitz | arithmetic mean; `e₀`-row matrix; `2·I` | norms 1, columns `1/(m+1) → 0`, sums 1; column 0 → 1 (not regular); row sums 2 | holds | none |
| 2.1 product law | `μ = (n²−3)/(n+2)`, `ν = 2⁻ⁿ`, `s = (−1)ⁿ n`, `m ≤ 8`; `μ = 1` | `δδs = s`; `H(μ)s = δ(μ·δs)`; `H(μ)H(ν)s = H(μν)s` exactly; row sums all `−3/2 = μ 0` | holds | none |
| 2.2 commutant | `μ = 1` with unit at `(1,0)`; `A = 0`; Euler `2⁻ⁿ` row 3 | identity commutes with non-Hausdorff `A` (diagonal 0, `A ≠ 0`); `ν = 0`; entries `1/8, 3/8, 3/8, 1/8` | holds; injectivity needed | none |
| 2.3 Cesàro = Hausdorff, `k > −1` | `k = −9/10, −1/2, 0, 1/3, 1, 2, 5/2, 5`, `m ≤ 8`; `k = −1` row 0; `k = 0` row 3; `k = 2` row 2 | all entries equal exactly; `s₀` against `0`; `(0,0,0,1)`; `(1/2, 1/3, 1/6)` on both sides | holds; `k > −1` needed | none |
| 3.1 bounded rows | `μ = (−1)ⁿ`; `1/(n+1)`; route's `ρ` recursion | row norms `1, 3, 9, 27, 81`; norms 1; `ρ_{n,p,m+1} = ρ_{n+1,p,m} + ρ_{n,p+1,m}` checked by Pascal | holds | none |
| 3.2 columns | `δ₀`; Lebesgue; `δ₀ + δ₁` | column 0 constantly 1; `1/(m+1) → 0`; column 0 `= (2, 1, 1, 1, 1)` → 1 = mass at 0 | holds | none |
| 3.3 conservative | `μ = 0`; `(1,0,0,…)`; `2ⁿ` | zero measure represents 0; transform constant `s₀`; row norms `1, 3, 9, 27, 81` | holds | none |
| 3.4 regular | `(1,0,0,…)`; `(2,2,…)`; `(2,1,1,…)`; `cesaroSeq k`; `(q+1)⁻ⁿ` | mass 1 at 0; `μ 0 = 2`; column 0 → 1 and sums 2; `k·B(n+1,k) = cesaroSeq k n`; point mass at `1/(q+1)` | holds | none |
| 4.1 inclusion, `μ n ≠ 0` only | `μ' = μ`; `μ' = 0`; `μ = μ' = (1,0,…)`; `μ = 2ⁿ` (not conservative) | quotient 1 = `δ₁`; left side fails at `l = 1`, right fails (`μ 0 ≠ 1`); left true, quotient `(1,0,…)` not regular; `H(μ)H(μ⁻¹) = H(1) = id` still holds | holds; hypothesis needed | none |
| 4.2 rational sequences | `(a,b) = (1,3), (2,1), (1/3,1)`, `n < 6` | `(a/b)(n+b)/(n+a) = a/b + (1−a/b)·a/(n+a)` exactly; `(1, 2/3, 5/9)`; `ρ₀ = 1` | holds | none |
| 4.3 Mercer | `α = 2/7`; `α = −1`, `s = −m`; `α = 1` | `1/μₙ = (1/α)(n+1)/(n+1/α)` exactly; left side `0, 0, 0, 0, 0` with `s` divergent; trivial | holds; `α > 0` needed | none |
| 4.4 Knopp–Schnee | `k ≤ 5`, `n < 8`; `k = 0, 1` | `(n+1)⁻ᵏ / cesaroSeq k n = Π_{j=2}^{k} (n+j)/(j(n+1))` exactly; both means equal | holds | none |
| 4.5 Cesàro orders | `j = 0, k = 1`; `j = 1, k = 2`; general `j < k` | `1/(n+1)`; `2/(n+2) = ∫ xⁿ·2x`; `B(n+j+1, k−j)/B(j+1, k−j)` equals the Gamma quotient | holds | none |
| `Represents`, `IsCompletelyMonotoneSeq` | compared with the supplier's file on main | bodies identical character for character | same object | none |
| `IsRegularMomentSeq` | `(1,0,0,…)` wrong-model test | any pair with difference `δ₀` has `ν₁{0} − ν₂{0} = 1`, excluded by the mass clause | determines its object | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | HankelFormsAndRealMomentProblems 3.3 | yes, on main | yes: completely monotone iff represented by a measure carried by `[0, 1]`, both directions, no further hypothesis | definitions of 1.2 and 3.3 there are the ones copied |

- Source locators checked against the text: 0 of 14 (Hardy not readable from a legal place).
- Library declarations opened at the pin: 16 (`banach_steinhaus`, `ContinuousLinearMap.opNorm_le_bound`, `tsum_eq_sum`, `Nat.choose_mul`, `Int.alternating_sum_range_choose`, `Real.Gamma_add_one`, `Real.Gamma_pos_of_pos`, `Real.Gamma_zero`, `Ring.choose_eq_smul`, `Complex.Gamma_mul_Gamma_eq_betaIntegral`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `integral_rpow`, `Filter.Tendsto.cesaro`, `ZeroAtInftyContinuousMap`, `Measure.dirac`, `Measure.withDensity`); the hypotheses the supplier contracts quote agree.
- Cross-roadmap citations resolved on main: 5 (HankelFormsAndRealMomentProblems 1.2, 3.2, 3.3; AnalyticNumberTheoryPartIII Layer 12; BorelSummabilityAndResurgence).
- Automatic checks: all passed. Dependency check output: `depcheck: 152 roadmaps, 783 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning. Elaborated types of all 29 declarations compared with the README statements: no binder lost, generality equal (real sequences and matrices on both sides).
- One-tactic probe on a scratch copy (`rfl`, `simp`, `simp_all`, `infer_instance`): none of the 14 theorems closed. No padding found.
- Duplication: the pinned Mathlib and Tau Ceti have no summability matrices, Hausdorff means, Cesàro means of order `k` or completely monotone sequences (only `Filter.Tendsto.cesaro`, which the README cites); no roadmap on main or open states Silverman–Toeplitz, Kojima–Schur, Hausdorff means, the inclusion theorem, Mercer or Knopp–Schnee.
- Filed text: none found.

Overlap check: read HankelFormsAndRealMomentProblems (main), AnalyticNumberTheoryPartIII (main), BorelSummabilityAndResurgence (main); nothing shared. Hausdorff's moment theorem and determinacy are HankelFormsAndRealMomentProblems', cited; the Hardy–Landau Tauberian theorem is AnalyticNumberTheoryPartIII's, cited as a boundary.

Downstream use: Hausdorff's theorem on regular methods, 4 clauses: real `μ` → Conventions; regular matrix method → `IsRegularMethod` (Conventions, 1.2); Hausdorff matrix → `hausdorffMatrix` (Conventions); signed measure on `[0,1]` with no mass at 0 and mass 1 → `IsRegularMomentSeq` over the supplier's `Represents`.
Downstream use: the inclusion theorem, 4 clauses: `μ n ≠ 0` → hypothesis of 4.1; "sums to the same value" → convergence of `hausdorffMean`; pointwise quotient → Conventions (Division); regular moment sequence → `IsRegularMomentSeq`.
Downstream use: Knopp–Schnee, 3 clauses: natural `k` → binder; Cesàro mean of order `k` → `cesaroMean` (binomial form, 2.3); Hölder mean → `holderMean` (iterated `arithMean`). All three are stated in `Suggested.lean` and elaborate.

Source independence: 0 passages compared with 1 source (the text could not be read); largest share Hardy, *Divergent Series*, 14 of 14 target locators; contents not compared (table of contents not readable). By the README's own locators Layers 2 to 4 cite Hardy's Theorems 196 to 210 in increasing order; the `*Needs:*` lines (3.1 on 2.1; 3.3 on 3.1 and 3.2; 3.4 on 3.3; 4.1 on 3.4; 4.3 and 4.4 on 4.1 and 4.2) force that order.

Research link: The headline targets are Hausdorff's theorems on summability methods and moment sequences (Hausdorff, Math. Z. 9, 1921) and their classical consequences as in Hardy (1949), built on the Hausdorff moment theorem of HankelFormsAndRealMomentProblems; rests on the README's references and that roadmap on main.

Scope: mainstream mathematics — classical analysis (summability theory); headline targets carried by G. H. Hardy, Divergent Series, Clarendon Press, Oxford, 1949 (reprinted as AMS Chelsea vol. 334), publisher confirmed from catalogue listings, not from the book; no statement is the pull request author's own; lowest rung is Mathlib plus one roadmap on main.

## Filed text

Filed text: none found.

## Not verifiable

- Every Hardy locator (Theorems 1, 2, 43, 49, 51, 196–202, 204–210, §§5.4, 11.7, 11.8, 11.11, and their pages): the sources service refuses the scan the README names (its host is in no licence class) and no other legal copy was found; the statements were checked as mathematics, not against the book.
- That Hardy's Theorem 209 assumes both methods regular, and that Hardy uses the terms "moment constant" and "regular moment constant": same reason.
- Wording and arrangement against Hardy: same reason; the publisher's contents page refused the request.
- The section check: unavailable in this checkout.
- The outside Lean developments credited in Scope (names, files, commits): not opened.

## Source issues

- none

## For the human reviewers

- Not tested: Hardy, *Divergent Series* (1949) carries all 14 target locators and could not be read legally; wording and arrangement were not compared with it. Layers 2–4 cite its Theorems 196–210 in increasing order.
- Licence: the README's References link a scan of the 1949 book on archive.org (item dli.ernet.285939); its copyright status was not settled.
- Licence: `Suggested.lean` was not compared with the outside Lean proofs of Kojima–Schur and Silverman–Toeplitz that Scope credits (google-deepmind/formal-papers and others); the definitions here differ in form (real matrices as `ℕ → ℕ → ℝ`).
